# CI/CD Pipeline Labs

> Turning a small Python application into a fully automated, containerized, multi-registry, production-deployed software delivery pipeline — stage by stage, publicly documented from day one.

**Type:** Practical learning project + professional portfolio
**Route:** v2.2 — Phases 0–14 complete (operational scope),
Phase 15 Portfolio next, Phase 16 pending
**Language:** English (public documentation)

---

## Current Status — 2026-12-20

- **Completed:** Phases 0–14 (operational scope).
  Deploy Journal product (FastAPI + PostgreSQL + timeline)
  + CI/CD v2 (lint/test/security/docker, Trivy, gitleaks, Dependabot, pre-commit, smoke
  test) publishing multi-arch images (`amd64` + `arm64`) to 3 registries; owned Hetzner
  server adopted in Terraform (`infra/`, zero incremental cost) and hardened with
  Ansible (`ansible/`: `deploy` user, 2 GB swap, SSH keys-only, fail2ban, UFW, reboot
  window done); CD over SSH with healthcheck, rollback drilled (54.8 s) and runbook;
  hardening: public HTTPS, persistence + log limits + secrets runbook, nightly
  encrypted `pg_dump` with retention 7 and a tested restore (3.6 s), plus an
  **automated off-site copy** to the workstation E: drive (Windows Scheduled Task
  `Repo2 Offsite Backup Pull`, daily 09:00 + at logon, sha256-verified, retention 7,
  `scripts/pull-backup-offsite.sh`; cloud R2/Drive optional via the ready
  `RCLONE_REMOTE` hook — `docs/runbook-backups.md`).
- **Running now (Repo2, `/opt/repo2`, Compose project `repo2`):**
  - app `erickdev8/mi-app:d1f25e3f` (latest automatic CD deploy, journal id 15) +
    `postgres:16`; bound `127.0.0.1:8001` on the host (SSH tunnel) and public over
    **HTTPS** at `repo2.<server-ip>.sslip.io` via the shared Caddy; journal entries
    id 1–15 (id 8 = rollback drill); production `caja-chica-bot` untouched.
  - **Observability (Phase 14):** Uptime Kuma `2.5.13` on loopback `8002` — monitor of
    the public `/health` every 60 s, UP — with public status page
    `status.repo2.<server-ip>.sslip.io/status/repo2`; metrics stack
    `cadvisor` + `node-exporter` → `prometheus` (15 s scrape, 7 d retention) →
    `alertmanager` → `grafana` (provisioned datasource + 2 dashboards), host ports
    loopback-only (`9090`, `9093`, `3000`); `blackbox-exporter` probe of the app
    `/health`, **4 alert rules** (`Repo2AppDown`, `Repo2DiskHigh`, `Repo2CpuHigh`,
    `Repo2ContainerRestartLoop`) → **email alerts** (Gmail SMTP; channel swapped
    from Telegram by student decision) — **alert drill done**: firing email at
    +95 s, resolved email at +154.7 s; logs runbook `docs/runbook-logs.md` (Loki
    consciously deferred); dashboard/status/alert-rule screenshots in
    `screenshots/stage-14/session-4/`.
- **Phase 14: Observability & Alerting** — ✅ **COMPLETE (2026-12-20)**.
- **Next — Phase 15: Portfolio & Interview packaging** (ADR-0014): public README v2
  + architecture diagram, LICENSE/CHANGELOG/releases, curation, evidence pack,
  walkthrough video, interview rehearsal. Then Phase 16 Kubernetes/GitOps lab
  (post-core lab, ADR-0019).
- **Deferred / pending decisions:** concept comprehension review (student decision:
  finish the project first). Optional future upgrade: cloud off-site backup
  (R2/Drive via rclone — hook ready).
- **Runbooks:** [`docs/runbook-rollback.md`](docs/runbook-rollback.md) ·
  [`docs/runbook-secrets.md`](docs/runbook-secrets.md) ·
  [`docs/runbook-backups.md`](docs/runbook-backups.md) ·
  [`docs/runbook-logs.md`](docs/runbook-logs.md) ·
  [`monitoring/README.md`](monitoring/README.md).
- **Live detail / evidence:** [`docs/execution-plan.md`](docs/execution-plan.md) and
  `screenshots/`.

---

## The Story

This is the repository of a **DevOps Junior candidate** learning the *complete software
delivery lifecycle* by building it with his own hands. It does not start with a finished
product — it starts with a simple Python script and a question: *"how does code actually
reach a user in a modern company?"*

Then, stage by stage, the story unfolds:

1. First, a **simple Python application** with tests is written (Phase 1).
2. **Code quality tools** are added — not because they are trendy, but because a
   professional pipeline never ships broken code (Phase 2).
3. **Git** versions everything from day one, mirrored on **GitHub and GitLab** (Phase 3).
4. **CI/CD pipelines** automate linting, testing, and building on *both* platforms
   (Phase 4).
5. **Docker** turns the code into a portable image (Phase 5).
6. The same image is published to **three registries** — Docker Hub, GHCR, and GitLab
   Container Registry (Phase 6).
7. **Docker Compose + Watchtower** simulate continuous deployment locally (Phase 7).
8. The **product** comes first (ADR-0015/0016): **Deploy Journal** — a deployment-history
   service with FastAPI + PostgreSQL, a `/health` endpoint and a public timeline; the
   pipeline is derived from it (Phase 9). The pipeline is then hardened (**CI/CD v2**:
   Trivy, gitleaks, Dependabot, pre-commit, smoke test) and publishes **multi-arch
   images** (`linux/amd64` + `linux/arm64`) to the three registries (ADR-0010/0013).
   A published image is deployed locally via Compose and recorded in the journal —
   the timeline shows the deployment, closing the loop.
9. Then the first real server is managed **from code**: the owned Hetzner VPS is
   **adopted** with **Terraform** (`infra/`, no new billable machine), hardened with
   **Ansible** (`ansible/`: deploy user, swap, SSH keys-only, fail2ban, UFW) and hosts
   the product isolated in `/opt/repo2` (Phases 10 & 11, ADR-0009) — at **zero
   incremental cost**.
10. The pipeline deploys with an **immutable tag over SSH**, with healthcheck and a
    practiced **rollback** (Phase 12).
11. The server is **hardened**: reverse proxy + HTTPS with a free hostname (sslip.io
    + Let's Encrypt, reusing the production Caddy), persistence proven, log rotation
    limits, secrets scopes/rotation runbook, and encrypted backups with a tested
    restore (Phase 13).
12. The system is **observed**: Uptime Kuma with a public status page, cAdvisor +
    node-exporter → Prometheus → Alertmanager → Grafana dashboards, blackbox probe +
    alert rules, and a real alert email that reaches the phone (Phase 14, ADR-0011;
    channel swapped from Telegram to Gmail SMTP by student decision).
13. The repository ends as a curated, demo-able, interview-ready portfolio
    (Phase 15, ADR-0014).
14. **After the portfolio**, a segregated Kubernetes/GitOps lab (Phase 16,
    ADR-0019) practices Minikube multi-node → Helm → ArgoCD/ApplicationSets →
    Ingress with timed failure drills, then replicates the same Git source to
    k3s on the owned Hetzner server — honest about node-count limits, and
    promoted only if measured drills beat the Compose production path.

Every step is documented with evidence, screenshots, and the reasoning behind each
decision. This is not a tutorial; it is a complete engineering journey.

Every session begins with a **concept-by-concept review**: one concept at a time, with an
example, an analogy, its connection to previous concepts, and a space for questions before
advancing, so understanding is real — not memorized.

---

## Why This Project Exists

This project is not about memorizing YAML. It is about building **technical judgment** —
the ability to explain why each pipeline stage exists, how the components communicate
(Git → Pipeline → Build → Registry → Server), and how to diagnose a problem when
something breaks.

The goal is that after finishing, when asked *"Why do you run Black in CI?"*, *"What is
the difference between CI and CD?"*, *"Why three registries?"*, or *"How does the image
get from the registry to the server?"*, the answer comes from real understanding, not
from a copied tutorial.

---

## Cost Policy

The project is built to cost **$0**. All tools, cloud services, and domains are free-tier
or free. The student has no income during the project, so any expense must be justified,
discussed with the mentor, and explicitly approved before it happens. Cloud provider
strategy is documented in [`docs/adr/0005-zero-cost-cloud-strategy.md`](docs/adr/0005-zero-cost-cloud-strategy.md).

---

## Repository Layout

```
.
├── AGENTS.md                     # Operating manual for any AI mentor working on this repo
├── .env.example                  # Environment template (DATABASE_URL + API_KEY)
├── .flake8                       # Flake8 config (max-line-length 88, E203/W503 ignored)
├── .github/workflows/ci.yml     # GitHub Actions pipeline (CI/CD v2, multi-arch)
├── .github/dependabot.yml       # Weekly updates: github-actions, pip, docker
├── .pre-commit-config.yaml       # Local pre-commit hooks
├── .trivyignore                  # Documented Trivy exceptions (CVE-2025-47273)
├── ansible/                      # Stage 11: inventory + site.yml (safe hardening, idempotent)
├── app/                          # Deploy Journal app (main.py, schemas.py, templates/)
├── infra/                        # Stage 10: Terraform module adopting the owned Hetzner server
├── docs/
│   ├── project-specification.md  # Vision, scope, success criteria
│   ├── mentor-constitution.md    # Pedagogical & technical principles of the mentor
│   ├── learning-roadmap.md       # Competency map — "you are done when you can..."
│   ├── delivery-story.md         # Living delivery story (review source material)
│   ├── execution-plan.md         # ⭐ THE status file — phases, checklists, current state
│   ├── session-log.md            # Daily diary (reverse-chronological)
│   ├── environment.md            # Local environment (Windows host, Docker Desktop, C:\Repo2)
│   ├── runbook-rollback.md       # Stage 12: rollback runbook (3 steps, practiced drill)
│   ├── runbook-secrets.md        # Stage 13: secrets inventory, scopes, rotation steps
│   ├── runbook-backups.md        # Stage 13: backup job + restore drill procedure
│   ├── runbook-logs.md           # Phase 14: where-to-look log strategy (Loki deferred)
│   ├── adr/                      # Architecture Decision Records (0001–0019)
│   └── stages/                   # One document per stage
├── monitoring/                   # Phase 14: Prometheus + Alertmanager + Grafana configs,
│                                 #   provisioning and dashboards (see its README.md)
├── Dockerfile                    # Deploy Journal image (digest-pinned base, non-root)
├── docker-compose.yml            # Repo2 stack: app (IMAGE_TAG) + PostgreSQL + Uptime Kuma
│                                 #   + metrics stack (cAdvisor/node-exporter/Prometheus/
│                                 #   Alertmanager/Grafana); local dev builds the image
├── pyproject.toml                # Black (88) / Ruff (E4,E7,E9,F) / MyPy config
├── requirements.txt              # Runtime dependencies (pinned)
├── requirements-dev.txt          # Dev dependencies (pinned)
├── schema.sql                    # PostgreSQL baseline (Phase 9 Session 1)
├── screenshots/                  # Evidence, one folder per stage
├── scripts/
│   ├── pg-backup.sh              # Stage 13: nightly encrypted pg_dump job (server source of truth)
│   └── pull-backup-offsite.sh    # Stage 13: workstation off-site pull (Windows Scheduled Task)
├── test_app.py                   # Deploy Journal API/unit tests
├── test_principal.py             # Original Python tests
└── .gitignore
```

> The **code itself lives in `C:\Repo2`** (the real repository, mirrored to GitHub and
> GitLab). This folder is the **memory/planning** folder and stays in sync with it.

---

## Phase Map

> **Route v2.1 (2026-10-29):** product-first (ADR-0015/0016) — the product (Deploy
> Journal) is built in Phase 9 before any infrastructure; Phase 10 provisions the VPS
> sized from it. **v2.2 (2026-12-16, ADR-0019)** adds Phase 16 (Kubernetes/GitOps
> lab) after Phase 15. See `docs/execution-plan.md` and the Priority Action List.

| Phase | Topic | Status |
|---|---|---|
| 0 | Planning & Documentation Architecture | ✅ Complete |
| 1 | Application Development (Python) | ✅ Complete |
| 2 | Code Quality & Automated Testing | ✅ Complete |
| 3 | Version Control & Repositories | ✅ Complete |
| 4 | CI/CD Pipelines | ✅ Complete |
| 5 | Containerization | ✅ Complete |
| 6 | Registries & Image Publishing | ✅ Complete |
| 7 | Orchestration & CD Simulation | ✅ Complete |
| 8 | SSH & Remote Connections | ✅ Complete |
| 9 | Deploy Journal: product + FastAPI + PostgreSQL + CI/CD v2 | ✅ Complete |
| 10 | VPS Provisioning with Terraform + cloud-init | ✅ Complete (operational, 2026-12-19) |
| 11 | Linux Administration + Ansible | ✅ Complete (operational, 2026-12-19) |
| 12 | Deployment: immutable tag, CD, rollback | ✅ Complete (core) — CD over SSH validated (runs #179/#180 + `b5feecd5`, journal ids 5–7); rollback drill 2026-12-20 (recovery 54.8 s, id 8); public-IP `/health` arrives with Phase 13 HTTPS |
| 13 | Hardening: Nginx, HTTPS, backups | ✅ Complete (operational scope, 2026-12-20) — HTTPS via shared Caddy; persistence/logs/secrets; nightly encrypted backups + restore drill 3.6 s; **off-site copy automated** (Scheduled Task → workstation E:, sha256-verified, daily + logon, retention 7); cloud R2/Drive optional via ready hook |
| 14 | Observability & Alerting | ✅ Complete (2026-12-20) — Uptime Kuma + public status page; cAdvisor/node-exporter/Prometheus/Alertmanager/Grafana + blackbox probe + 2 dashboards; 4 alert rules + email alerts + alert drill; logs runbook; screenshots |
| 15 | Portfolio & Interview Packaging | 🔄 Current — next (README v2, curation, evidence pack, walkthrough, interview rehearsal) |
| 16 | Kubernetes/GitOps Lab (Minikube → Hetzner k3s) | ⬜ Pending (post-core) |

> **Live status:** see [`docs/execution-plan.md`](docs/execution-plan.md) — the single
> source of truth for what is done and what is next.

---

## How This Repository Is Maintained

- **Single source of truth:** [`docs/execution-plan.md`](docs/execution-plan.md) stores
  the current phase, the current stage, and every checkbox. It is updated at the end of
  every session.
- **Daily session v4:** review 3–5 concepts (one at a time, with canonical explanation,
  analogy, connection, questions, and verification), then one practical objective, then
  documentation. Standard day: 2 h; hard maximum: 2.5 h; 5 days/week plus a short weekly
  consolidation (see [`AGENTS.md`](AGENTS.md)).
- **AI-friendly:** Any AI agent that joins the project follows the bootstrap protocol in
  [`AGENTS.md`](AGENTS.md), which guarantees instant recall of what exists, what is done,
  and what is next.
- **Definition of Done:** a session is finished only when it is understood, documented,
  evidenced, and the memory folder is synchronized with `C:\Repo2`.
- **Mirrored repositories:** the project lives in `C:\Repo2` and is mirrored to GitHub and
  GitLab. Commit/push only when the student explicitly asks; the current preference is
  sync-only.
- **Zero cost:** the whole project runs on free-tier services (see Cost Policy).

---

## First Steps

1. Read [`docs/execution-plan.md`](docs/execution-plan.md) → **Current Status**
   (**Phase 15 — Portfolio & Interview packaging**, route v2.2; Phase 14 complete).
2. Read [`docs/stages/stage-15-portfolio-packaging.md`](docs/stages/stage-15-portfolio-packaging.md),
   [`docs/adr/0014-public-repo-curation.md`](docs/adr/0014-public-repo-curation.md) and
   [`docs/adr/0006-english-documentation.md`](docs/adr/0006-english-documentation.md).
3. **Current state (2026-12-20):** Phases 0–11 complete (operational) — Deploy Journal
   (FastAPI + PostgreSQL + timeline, 93,75 % coverage), CI/CD v2 (lint/test/security/
   docker, Trivy, gitleaks, Dependabot, pre-commit, smoke test), multi-arch images
   (`amd64` + `arm64`) in 3 registries (`v1.0.1`, `v1.1.0`, plus per-commit SHA tags);
   owned Hetzner server adopted in `infra/` (Terraform, `import`, clean `plan`, zero
   incremental cost) and hardened with `ansible/` (`deploy` user, 2 GB swap, SSH
   keys-only, fail2ban, UFW active, reboot window done); Repo2 runs isolated in
   `/opt/repo2` (project `repo2`, image `d1f25e3f`, `postgres:16`, healthy,
   `127.0.0.1:8001` via SSH tunnel, journal ids 1–15) with production
   `caja-chica-bot` untouched. **Phase 12 core complete** — CD over SSH validated
   (`deploy` job in `ci.yml`, dedicated deploy key, GitHub secrets; pushes `e50f0e8`
   → id 5, `ad354e1` → id 6, `b5feecd` → id 7, `1de8efc` → id 9, `72f0454` → id 10,
   `61bf503` → id 11, `36cac7e` → id 13, `071f493` → id 14, `d1f25e3` → id 15; every push to `develop` auto-deploys) and **rollback drill practiced 2026-12-20**
   (recovery 54.8 s, journal id 8; `docs/runbook-rollback.md`). **Phase 13 Sessions
   1–3 done 2026-12-20** — public HTTPS via the shared Caddy + free sslip.io hostname
   (Let's Encrypt verified); persistence proof by force-recreate, log limits
   `10m`×`3`, secrets scopes/rotation (`docs/runbook-secrets.md`); nightly encrypted
   `pg_dump` (cron retention 7), restore drill 3.6 s, **off-site copy automated** to
   the workstation E: drive (Windows Scheduled Task, daily 09:00 + logon, sha256
   verified, retention 7, `scripts/pull-backup-offsite.sh`; `docs/runbook-backups.md`;
   cloud R2/Drive optional via ready `RCLONE_REMOTE` hook). **Phase 14 Sessions 1–4 done 2026-12-20** — Uptime Kuma
   `2.5.13` (loopback `8002`, monitor `/health` every 60 s UP, public status page
   `status.repo2.<server-ip>.sslip.io/status/repo2`); metrics stack `cadvisor` +
   `node-exporter` → `prometheus` (15 s scrape, 7 d retention) → `alertmanager` →
   `grafana` (provisioned datasource + `Repo2 — Node overview` and
   `Repo2 — Containers overview` dashboards); 4 alert rules + `blackbox-exporter`
   probe → **email alerts** (Gmail SMTP; swapped from Telegram by student decision)
   with the **alert drill** done (firing email +95 s, resolved email +154.7 s);
   all configs versioned in `monitoring/`; `docs/runbook-logs.md` (log strategy,
   Loki deferred) and portfolio screenshots in `screenshots/stage-14/session-4/`.
   **Phase 14 complete. Next:** Phase 15 Session 1 — portfolio & interview packaging
   (README v2, curation, evidence pack).

---

## Author

**Erick Perez** — Aspiring DevOps Engineer building hands-on experience with CI/CD,
containers, Linux, automation, cloud infrastructure, and software delivery pipelines.
