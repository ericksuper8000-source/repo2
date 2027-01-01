# Deploy Journal image (Stage 09 Session 5).
# Base is pinned by digest: the multi-arch index resolves amd64/arm64 to fixed bytes.
FROM python:3.15-slim@sha256:0f67aa500f18586fe4e9bb124c4431661e28e5254fddab76027fc8b8fc751b8a

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# Security patches available in Debian between base-image rebuilds.
# upgrade only touches installed packages; lists are cleaned to stay slim.
RUN apt-get update \
 && apt-get upgrade -y --no-install-recommends \
 && rm -rf /var/lib/apt/lists/*

# Dependencies first: a code-only change reuses the pip layer (lasaña/caché).
COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip setuptools wheel \
 && pip install --no-cache-dir -r requirements.txt

# Application package (docs/tests are excluded by .dockerignore).
COPY app/ ./app/

# Least privilege: do not run as root inside the container.
RUN useradd --create-home --shell /bin/sh appuser \
 && chown -R appuser:appuser /app
USER appuser

EXPOSE 8000

# Liveness probe: /health returns 200 only when PostgreSQL is reachable.
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8000/health', timeout=2)"

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
