# CI/CD Pipeline Labs — Deploy Journal

[![CI Pipeline](https://github.com/ericksuper8000-source/ci-cd-pipeline-labs/actions/workflows/ci.yml/badge.svg?branch=master)](https://github.com/ericksuper8000-source/ci-cd-pipeline-labs/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/ericksuper8000-source/ci-cd-pipeline-labs)](https://github.com/ericksuper8000-source/ci-cd-pipeline-labs/releases)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

> **Deploy Journal** — a small FastAPI + PostgreSQL deployment-history service, shipped
> through a complete, zero-cost CI/CD lifecycle: tests and quality gates → multi-arch
> images in three registries → CD over SSH → HTTPS → observability and alerting →
> encrypted, restore-tested backups.

**Live demo:** [Deploy Journal timeline](https://repo2.167.233.75.207.sslip.io/) ·
[API docs](https://repo2.167.233.75.207.sslip.io/docs) ·
[Health](https://repo2.167.233.75.207.sslip.io/health) ·
[Public status page](https://status.repo2.167.233.75.207.sslip.io/status/repo2)

---

## What is this?

**Deploy Journal** records every deployment of an application — version, environment,
status, message, author — and shows the history as a public timeline. It answers a real
question: *what is running in production right now, and how did it get there?*

The repository is the delivery system around that product: every change travels through
a pipeline (lint → tests → security → multi-arch build + image scan → three registries →
deploy over SSH with healthcheck and rollback), is served over HTTPS behind a reverse
proxy, is observed with metrics, dashboards, a status page and email alerts, and is
backed up nightly with an encrypted dump that has been restored in a timed drill.

Everything runs on **free software / free tiers** and one already-owned Hetzner VPS
(no incremental cost).

## Architecture

```mermaid
flowchart LR
    push["git push develop · PR to master · tag v*"]
    subgraph CI["GitHub Actions — CI/CD v2"]
        lint["lint: flake8 · black · ruff · mypy"]
        test["test: pytest + PostgreSQL 16 · coverage ≥ 80%"]
        sec["security: bandit · pip-audit · gitleaks"]
        docker["docker: buildx amd64 + arm64 · Trivy"]
        smoke["smoke-test: run image · curl /health"]
        deploy["deploy: SSH · pull · up -d · healthcheck · rollback"]
        lint --> docker
        test --> docker
        sec --> docker
        docker --> smoke
        docker --> deploy
    end
    regs[("3 registries: Docker Hub · GHCR · GitLab")]
    subgraph VPS["Owned Hetzner VPS — /opt/repo2"]
        caddy["Caddy :443 · Let's Encrypt"]
        app["Deploy Journal app (FastAPI)"]
        db[("PostgreSQL 16 · named volume")]
        obs["Observability: Uptime Kuma · Prometheus · Alertmanager · Grafana · cAdvisor · node-exporter · blackbox"]
        cron["cron 03:15: encrypted pg_dump · retention 7"]
        caddy --> app
        app --> db
        obs -.-> app
        cron --> db
    end
    offsite["Off-site copy: workstation E: · sha256-verified"]
    email["Alert email · Gmail SMTP"]
    users["Users"] -->|HTTPS| caddy
    push --> lint
    docker --> regs
    regs -->|docker pull| deploy
    deploy -->|SSH| app
    obs -->|alerts| email
    cron -->|pull| offsite
```

## Stack

| Layer | Tools |
|---|---|
| Application | Python, FastAPI, Uvicorn, Pydantic, Jinja2 |
| Data | PostgreSQL 16 (named volume), psycopg 3, `schema.sql` baseline, `/health` DB check |
| Quality & security | pytest + pytest-cov (≥ 80 %), Ruff, Flake8, Black, MyPy, Bandit, pip-audit, gitleaks, Trivy, pre-commit, Dependabot |
| CI/CD | GitHub Actions (build, publish, deploy), GitLab CI (validation mirror), Docker Buildx + QEMU (multi-arch `amd64` + `arm64`), Docker Hub + GHCR + GitLab Registry |
| Infrastructure | Terraform (`hetznercloud/hcloud`, adopted existing VPS, read-only token), Ansible (idempotent hardening), Docker Compose |
| Edge & TLS | Caddy reverse proxy, Let's Encrypt (auto-renewed), free `sslip.io` hostname |
| Observability | Uptime Kuma + public status page, Prometheus, Alertmanager, Grafana dashboards, cAdvisor, node-exporter, blackbox-exporter, email alerts (Gmail SMTP) |
| Reliability | immutable commit-SHA deploys (never `:latest` in production), healthcheck + automatic rollback + [rollback runbook](docs/runbook-rollback.md), nightly encrypted backups + restore drill ([backup runbook](docs/runbook-backups.md)) |

## Quickstart (run it locally)

```bash
git clone https://github.com/ericksuper8000-source/ci-cd-pipeline-labs.git
cd ci-cd-pipeline-labs
cp .env.example .env
# Alertmanager mounts a local password file; create a non-secret placeholder
printf 'local-dev-only\n' > monitoring/alertmanager/smtp_password

docker compose up -d --build
curl http://localhost:8000/health      # {"status":"ok","database":"ok"}
```

Open <http://localhost:8000/> for the timeline, <http://localhost:8000/docs> for the API
reference. The local stack also starts the observability stack (Grafana
<http://localhost:3000>, Prometheus <http://localhost:9090>, Uptime Kuma
<http://localhost:8002>) and Prometheus/Alertmanager are reachable only on loopback.

**Run the tests**

```bash
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt -r requirements-dev.txt
pytest -q
```

The PostgreSQL integration tests skip locally unless `DATABASE_URL` points to a
database; in CI they run against a `postgres:16` service container with a coverage gate
(≥ 80 %).

**Ship a change**

Push to `develop`: the pipeline runs lint, tests, security and the multi-arch build,
pushes immutable short-SHA images to the three registries, then the `deploy` job SSHes
to the server, pulls the image, runs `up -d`, waits for `/health` and records the
deployment in the journal — rolling back to the previous tag on failure. Pushing a
`v*` tag also publishes `latest` and runs the smoke test; pull requests to `master`
run the checks only.

## Operations

| Task | Where |
|---|---|
| Deploy | push to `develop` (automatic CD, immutable SHA tag, healthcheck, journal entry) |
| Rollback | [docs/runbook-rollback.md](docs/runbook-rollback.md) — 3-step runbook, drill measured **54.8 s** |
| Backups & restore | [docs/runbook-backups.md](docs/runbook-backups.md) — nightly encrypted `pg_dump`, restore drill **3.6 s**, automatic off-site pull |
| Secrets & rotation | [docs/runbook-secrets.md](docs/runbook-secrets.md) — inventory, scopes, rotation steps |
| Logs | [docs/runbook-logs.md](docs/runbook-logs.md) — where to look for what |
| Monitoring | [monitoring/README.md](monitoring/README.md) — Prometheus/Alertmanager/Grafana configs and dashboards as code |

Alerting: four Prometheus rules (`Repo2AppDown`, `Repo2DiskHigh`, `Repo2CpuHigh`,
`Repo2ContainerRestartLoop`) route through Alertmanager to email; the alert drill
delivered the firing email **95 s** after the app went down and the resolved email
**154.7 s** after the stop.

## Repository layout

```
app/                   Deploy Journal FastAPI application (main.py, schemas.py, templates/)
test_app.py            API / unit tests (pytest)
test_principal.py      Original Python function tests
Dockerfile             Digest-pinned base, non-root, HEALTHCHECK, EXPOSE 8000
docker-compose.yml     Full Repo2 stack: app + PostgreSQL + Uptime Kuma + metrics stack
.github/workflows/     GitHub Actions CI/CD (lint, test, security, docker, smoke-test, deploy)
.gitlab-ci.yml         GitLab CI validation mirror (lint, test, security)
monitoring/            Prometheus, Alertmanager, Grafana provisioning/dashboards, blackbox
infra/                 Terraform: adopted Hetzner server (read-only provider token, prevent_destroy)
ansible/               Idempotent server hardening (deploy user, swap, SSH keys-only, fail2ban, UFW)
scripts/               pg-backup.sh (nightly encrypted dump) · pull-backup-offsite.sh (off-site pull)
docs/                  ADRs (0001–0019), stage reports, runbooks
screenshots/           Evidence per stage (pipeline, HTTPS, dashboards, alert drill, backup drill)
```

## Documentation

- **Decisions:** [docs/adr/README.md](docs/adr/README.md) — architecture decision records (zero cost,
  product-first, Terraform/Ansible, multi-arch, CI/CD v2, PostgreSQL, observability, public curation).
- **Stage reports:** [docs/stages/README.md](docs/stages/README.md) — one document per stage, with
  evidence and lessons learned.
- **Runbooks:** rollback · backups · secrets · logs (links above).

## Project status

The production path is complete and running on Docker Compose: Deploy Journal product,
CI/CD v2, Terraform/Ansible server, CD over SSH with rollback, hardening (HTTPS,
persistence, log limits, secrets, backups + automated off-site copy), and observability
with alerting. Portfolio v1 is published — this README, MIT license, CHANGELOG, release
v1.2.0 and a curated repository.

The project closes on the Compose stack (ADR-0020, route v2.3). The remaining work is
depth, not new platforms: deep mastery & interview defense, a professional-practices
lab on this stack (load, failure injection, incident response on isolated copies) and
the final portfolio update with video and articles. A Kubernetes/GitOps lab
(Minikube → k3s) is intentionally deferred to a separate future project.

## License

[MIT](LICENSE) © 2026 Erick Perez
