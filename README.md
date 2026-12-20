# CI/CD Pipeline Labs

> Turning a small Python application into a fully automated, containerized, multi-registry, production-deployed software delivery pipeline — stage by stage, publicly documented from day one.

**Type:** Practical learning project + professional portfolio
**Duration:** ~4–6 weeks remain (route v2.2 incl. the Phase 16 lab, 5 sessions/week, ~2 h each; core through Phase 15 ~3–4 weeks)
**Language:** English (public documentation)

---

## Current Status — 2026-12-19

- **Completed:** Phases 0–11 (operational). Deploy Journal product + CI/CD v2 with
  multi-arch images (`amd64` + `arm64`); owned Hetzner server adopted in Terraform
  (`infra/`, zero incremental cost) and hardened with Ansible (`ansible/`: `deploy` user,
  2 GB swap, SSH keys-only, fail2ban, UFW, reboot window done).
- **Running now:** Repo2 (Deploy Journal) isolated in `/opt/repo2` on the owned Hetzner
  server — Compose project `repo2`, image `1de8efc4` (latest automatic CD deploy,
  journal id 9; this traceability push deploys its own commit next), bound to
  `127.0.0.1:8001` on the host (SSH tunnel) and public over
  HTTPS at `repo2.<server-ip>.sslip.io` via the shared Caddy (Phase 13 Session 1),
  journal entries id 1–9 (id 8 = 2026-12-20 rollback drill); production `caja-chica-bot` untouched.
- **Phase 12: Deployment: immutable tag, CD over SSH, rollback** (core complete):
  **CD over SSH validated end-to-end** (2026-12-19) — every push to `develop` runs the
  `deploy` job: run **#179** (`e50f0e8d`, journal id 5) and run **#180** (`ad354e14`,
  journal id 6) updated `/opt/repo2` automatically; **rollback drill practiced
  2026-12-20** — broken tag failed healthcheck, rollback to the previous tag,
  **recovery in 54.8 s** (journal id 8), runbook in `docs/runbook-rollback.md`.
- **Current — Phase 13: Production Hardening** (in progress): **Session 1 done
  2026-12-20** — Repo2 public over HTTPS (`repo2.<server-ip>.sslip.io`, free sslip.io
  hostname + Let's Encrypt via the existing production Caddy; verified end-to-end);
  **Session 2 done 2026-12-20** (force-recreate persistence proof — journal intact;
  `json-file` log limits `10m`×`3`; secrets scopes/rotation in
  `docs/runbook-secrets.md`); **Session 3 done 2026-12-20** (nightly encrypted
  `pg_dump` cron + retention 7, restore drill 3.6 s, off-server copy sha-verified;
  scheduled R2/Drive remote pending the student's free account). Next: Phase 14
  (observability & alerting).
- **Then:** Phase 13 hardening (HTTPS, backups + restore), Phase 14 observability,
  Phase 15 portfolio, Phase 16 Kubernetes/GitOps lab (post-core lab).
- **Deferred by student decision:** concept comprehension review — finish the project
  first, then review together.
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
11. The server is **hardened**: Nginx, HTTPS with a free hostname, persistence,
    backups with a tested restore (Phase 13).
12. The system is **observed**: Uptime Kuma, Prometheus, Grafana, and a real
    Telegram alert that reaches the phone (Phase 14, ADR-0011).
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
│   ├── execution-plan.md         # ⭐ THE status file — phases, checklists, current state
│   ├── session-log.md            # Daily diary (reverse-chronological)
│   ├── environment.md            # Local environment (Windows host, Docker Desktop, C:\Repo2)
│   ├── adr/                      # Architecture Decision Records
│   └── stages/                   # One document per stage
├── Dockerfile                    # Deploy Journal image (digest-pinned base, non-root)
├── docker-compose.yml            # Local app (IMAGE_TAG, default local) + PostgreSQL stack
├── pyproject.toml                # Black (88) / Ruff (E4,E7,E9,F) / MyPy config
├── requirements.txt             # Runtime dependencies (pinned)
├── requirements-dev.txt         # Dev dependencies (pinned)
├── schema.sql                    # PostgreSQL baseline (Phase 9 Session 1)
├── screenshots/                  # Evidence, one folder per stage
├── scripts/                      # Scripts created during stages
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
| 13 | Hardening: Nginx, HTTPS, backups | 🔄 Current — Sessions 1–3 complete 2026-12-20 (HTTPS; persistence/logs/secrets; nightly encrypted backups + restore drill 3.6 s); scheduled off-site remote pending a free account, then Phase 14 |
| 14 | Observability & Alerting | ⬜ Pending |
| 15 | Portfolio & Interview Packaging | ⬜ Pending |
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

1. Read [`docs/execution-plan.md`](docs/execution-plan.md) → **Current Status** (**Phase 12 — Deployment: immutable tag, CD over SSH, rollback**, route v2.2).
2. Read [`docs/stages/stage-12-deployment-cd-rollback.md`](docs/stages/stage-12-deployment-cd-rollback.md) and [`docs/adr/0009-iac-terraform-ansible.md`](docs/adr/0009-iac-terraform-ansible.md) / [`docs/adr/0005-zero-cost-cloud-strategy.md`](docs/adr/0005-zero-cost-cloud-strategy.md).
3. **Current state (2026-12-20):** Phases 0–11 complete (operational) — Deploy Journal (FastAPI + PostgreSQL + timeline, 93,75 % coverage), CI/CD v2 (lint/test/security/docker, Trivy, gitleaks, Dependabot, pre-commit, smoke test), multi-arch images (`amd64` + `arm64`) in 3 registries (`v1.0.1`, `v1.1.0`, plus per-commit SHA tags); owned Hetzner server adopted in `infra/` (Terraform, `import`, clean `plan`, zero incremental cost) and hardened with `ansible/` (`deploy` user, 2 GB swap, SSH keys-only, fail2ban, UFW active, reboot window done); Repo2 runs isolated in `/opt/repo2` (project `repo2`, image `b5feecd5`, `postgres:16`, healthy, `127.0.0.1:8001` only via private SSH tunnel, journal ids 1–8) with production `caja-chica-bot` untouched. **Phase 12 core complete — CD over SSH validated end-to-end** (`deploy` job in `ci.yml`, dedicated deploy key, GitHub secrets; run #179 → `e50f0e8d`, journal id 5; run #180 → `ad354e14`, journal id 6; `b5feecd5` id 7; every push to `develop` auto-deploys); **rollback drill practiced 2026-12-20** (broken local tag failed healthcheck → rollback to `b5feecd5` → recovered in 54.8 s, journal id 8; runbook `docs/runbook-rollback.md`); **Phase 13 Session 1 done 2026-12-20** (public HTTPS via the existing production Caddy + free sslip.io hostname, Let's Encrypt verified end-to-end); Phase 13 Session 2 done 2026-12-20 (persistence proof by force-recreate — journal intact at 8 entries; log limits `json-file` `10m`×`3` on both Repo2 services; secrets scopes/rotation in `docs/runbook-secrets.md`); Phase 13 Session 3 done 2026-12-20 (nightly encrypted `pg_dump` cron retention 7 + restore drill 3.6 s + off-server copy sha-verified; scheduled R2/Drive remote pending the student's free account — see `docs/runbook-backups.md`); next: Phase 14 observability.

---

## Author

**Erick Perez** — Aspiring DevOps Engineer building hands-on experience with CI/CD,
containers, Linux, automation, cloud infrastructure, and software delivery pipelines.
