# ENVIRONMENT — Local Development Setup

**Phase:** Phase 0 — Planning (environment reference)
**Objective:** Document the local environment where the project lives, so every stage can
assume a verified baseline instead of unknown state.

**Last verified:** 2026-12-20 (latest, after Phase 14 Sessions 1–3): owned Hetzner
server (3.7 GiB RAM, 38 GB disk ~53% used) runs the `repo2` Compose stack in
`/opt/repo2` — app `erickdev8/mi-app:b5277e0c` (journal ids 1–18) + `postgres:16`,
Uptime Kuma `2.5.13` (loopback `8002`, public status page via shared Caddy) and the
metrics/alerting stack (cAdvisor, node-exporter, Prometheus `9090`, Alertmanager
`9093`, Grafana `3000`, blackbox-exporter — loopback-only host ports; 4 alert rules →
email via Gmail SMTP; alert drill done). Repo2 is public over HTTPS at
`repo2.<server-ip>.sslip.io`; production `caja-chica-bot` healthy (14 containers
total: 9 repo2 + 5 caja-chica-bot; the shared Caddy is one of the 5). Phase 14
complete 2026-12-20: alert email channel + alert drill + `docs/runbook-logs.md`
(Loki deferred) + portfolio screenshots in `screenshots/stage-14/session-4/`. 2026-12-19:
server hardened via Ansible (`deploy` user,
2 GB swap, SSH keys-only, fail2ban, UFW active) and reboot window done. Earlier same
day (Phase 10 Session 0): server inventoried live by SSH —
`ubuntu-4gb-fsn1-1`, CX23, 2 vCPU / 4 GB RAM / 40 GB disk, `x86_64`, Ubuntu 26.04.1 LTS,
one node; provider gate resolved to this owned server (no incremental cost); Terraform
CLI verified (`E:\Datos\tools\terraform\terraform.exe` → v1.17.2); `infra/` created and
the owned server adopted (`import` ID 165029892; `plan` = `No changes`).
Previous verification 2026-12-18 (Session 8): Docker 29.9.3 + Compose v5.7.1 running the
published `erickdev8/mi-app:e0374c6c` locally with PostgreSQL 16; Buildx/QEMU
multi-arch used in CI; Trivy v0.77.0 and gitleaks v8.30.1 verified locally; pre-commit
4.7.0 pinned in `requirements-dev.txt`. Minikube 1.39.0, kubectl client 1.36.1,
Helm 4.3.2 and the host (≈16 GB RAM / 12 logical processors) re-verified 2026-12-16.
The local Compose stack was started on 2026-12-18 for the Session 8 demo
(`http://localhost:8000/`); at end of day it was stopped with `docker compose down`
(named volume `repo2_postgres_data` preserved with deployment id 2) and Docker
Desktop was stopped (`docker desktop stop`) to free RAM.
Previous baseline: 2026-10-29 (audit + route v2.1, documentation-only) — docs updated to
route v2.1 (ADR-0015/0016) and synced between this folder and `C:\Repo2`; those v2.1
docs were committed afterwards (see current repo state in `execution-plan.md`).
✅ Drift fixed that day: memory `requirements.txt` now matches the repo
(`pytest==9.0.3`); `.dockerignore` normalized to the repo version.
✅ Repo state then: route v2 docs committed as `ec181df` on `develop` (pushed to both
remotes); `master` `ee5983e` (github) / `d13e8c4` (gitlab, content-identical).
⚠️ `nuevo.py` stays until Phase 15, where ADR-0014 removes it from the public repo.
⚠️ The GitLab repo is currently **private** — ADR-0014 pending decision (make public and
curated, or stop calling it a public mirror).

---

## Host Machine

- **OS:** Windows (10/11) — `C:\Users\XPC`
- **Shell (Git):** Git Bash (also used for Git operations)
- **Terminal:** VS Code integrated terminal / PowerShell / Git Bash

## Tools Installed

| Tool | Purpose in this project |
|---|---|
| Visual Studio Code | Main editor |
| Git | Version control |
| Python 3.11 | The application runtime |
| Python 3.11 quality toolchain | flake8, black, ruff, mypy, bandit, pip-audit, pytest 9.0.3, pre-commit 4.7.0 (mirrors the CI jobs) |
| Docker Desktop (29.9.3) | Docker Engine + Compose + BuildKit on Windows |
| Docker Buildx + QEMU | Multi-arch images amd64+arm64 (CI: `docker/setup-qemu-action` + `setup-buildx-action`) — free (ADR-0010) |
| Trivy (v0.77.0 local) | Image CVE scan — fails fixable HIGH/CRITICAL in CI (ADR-0013) |
| gitleaks (v8.30.1 local) | Secret scan over the full git history (CI; Go binary) |
| pre-commit | Local gate from `.pre-commit-config.yaml` (black/flake8/ruff/mypy/bandit/pip-audit) |
| Minikube (1.39.0) | Local Kubernetes for the Phase 16 lab (multi-node profile; driver/resources sized at lab Session 0) |
| kubectl (client 1.36.1) | Kubernetes CLI (ships with Docker Desktop) |
| Helm (4.3.2) | Chart packaging for the Phase 16 lab |
| Git Bash | Git CLI and command convenience |
| Terraform CLI v1.17.2 (`E:\Datos\tools\terraform\terraform.exe`, verified 2026-12-19) | Provision the VPS from code — free (ADR-0009) |
| Ansible (`ansible-core 2.16.3` in WSL Ubuntu 24.04, verified 2026-12-19) | Reproducible server bootstrap — free (ADR-0009); control node runs in WSL (Windows host cannot run Ansible natively) |

> Verify with: `git --version`, `python --version`, `docker --version`,
> `docker compose version`.

## Repositories & Folders

| Path | Role |
|---|---|
| `C:\Repo2` | **The real repository** — code + pipelines + all project files. Lives here. |
| `E:\Datos\IA\CICD - Project` | **Memory/planning folder** — documentation, session log, execution plan. Kept in sync with `C:\Repo2`. (Historically `C:\Users\XPC\Desktop\CICD - Project` — moved to `E:\Datos\IA\` on 2026-09-08) |
| `C:\Users\XPC\Desktop\HETZNER - GUIA DE CONEXION Y DESPLIEGUE SEGURO.md` | Local, non-secret guide: owned Hetzner connection, production `caja-chica-bot` inventory, safe hosting process (isolated dir/tunnel). Read 2026-12-19; not committed (Desktop). |
| `C:\Users\XPC\Desktop\Mapa DevOps de un HTML a Kubernetes.pptx` | Local reference presentation (13.33×7.5, 30 → 34 slides). 2026-12-19: 4 FUNDAMENTOS slides added (slides 5–8) on ports/internet: `127.0.0.1` vs `0.0.0.0`, published vs internal, why 80 + 443, SSH tunnel. Not committed (Desktop). |
| `C:\Users\XPC\Desktop\Linux VPS -BORRADOR` | Reference project (Linux DevOps Labs) — structure inspiration only. |
| `C:\Users\XPC\Desktop\Portafolio` | Personal portfolio materials. |

## The Real Repository (C:\Repo2)

Current key files:

```
C:\Repo2\
├── .env.example               # Environment template (DATABASE_URL, API_KEY secret, IMAGE_TAG=local)
├── .flake8                   # Flake8 config (max-line-length 88, E203/W503 ignored)
├── .github/workflows/ci.yml  # GitHub Actions pipeline (CI/CD v2, multi-arch)
├── .github/dependabot.yml    # Weekly updates: github-actions, pip, docker
├── .gitattributes             # Line-ending policy (LF normalization)
├── .gitlab-ci.yml             # GitLab CI pipeline (validation only)
├── .pre-commit-config.yaml    # Local pre-commit hooks
├── .trivyignore               # Documented Trivy exceptions (CVE-2025-47273)
├── AGENTS.md
├── README.md
├── app\                      # Deploy Journal app (main.py, schemas.py, templates/)
├── Dockerfile                 # Deploy Journal image (digest-pinned base, non-root)
├── ansible\                  # Stage 11: inventory + site.yml (safe hardening, idempotent)
├── docker-compose.yml         # Local app (image ${IMAGE_TAG:-local}) + PostgreSQL stack
├── infra\                     # Terraform: provider hcloud + adopted server (Stage 10)
├── pyproject.toml             # Black/Ruff/Mypy config
├── requirements.txt          # Runtime dependencies (pinned)
├── requirements-dev.txt      # Dev dependencies (pinned)
├── schema.sql                 # PostgreSQL baseline
├── test_app.py                # Deploy Journal tests
├── test_principal.py          # Original Python tests
└── .git/
```

Branches: `master` (stable) and `develop` (integration).
Remotes: `github` (https://github.com/ericksuper8000-source/ci-cd-pipeline-labs.git —
renamed from `proyecto1` on 2026-12-20, GitHub keeps redirects) and
`gitlab` (git@gitlab.com:ericksuper80-group/repo2.git).

## External Services (free tier)

| Service | Account / resource | Purpose |
|---|---|---|
| GitHub | `ericksuper8000-source` / repo `ci-cd-pipeline-labs` (renamed from `proyecto1`, 2026-12-20) | Hosting + Actions |
| GitLab | `ericksuper80-group` / repo `repo2` | Hosting + CI |
| Docker Hub | `erickdev8` / image `mi-app` | Registry 1 |
| GHCR | `ghcr.io/ericksuper8000-source/mi-app` | Registry 2 |
| GitLab Container Registry | `registry.gitlab.com/ericksuper80-group/repo2` | Registry 3 |
| Hetzner (owned, confirmed 2026-12-16, **verified 2026-12-19**) | `caja-chica-bot` project · `ubuntu-4gb-fsn1-1` · CX23 · 2 vCPU / 4 GB / 40 GB · `x86_64` · Ubuntu 26.04.1 LTS · 1 node | VPS (chosen path, zero incremental cost) |
| PostgreSQL | official `postgres:16` image, multi-arch (ADR-0017) | Database |
| DuckDNS / sslip.io / nip.io (planned) | free hostname (ADR-0005) | HTTPS in Phase 13 |
| Gmail SMTP (in use since 2026-12-20) | `ericksuper80@gmail.com` + Google app password (server-only `smtp_password` file, 640) | Alert emails from Alertmanager (ADR-0011 addendum: Telegram was the original plan, swapped to email by student decision) |
| Cloudflare R2 / Google Drive (planned) | free off-site backup target (ADR-0005) | Backups in Phase 13 |

## Owned Hetzner Server (verified 2026-12-19)

Read-only inventory (evidence: `screenshots/stage-10/session-0/01-hetzner-preflight.txt`):

| Item | Value |
|---|---|
| Project / server | `caja-chica-bot` / `ubuntu-4gb-fsn1-1` (one server, no second node) |
| Plan / location | CX23 (#165029892), Falkenstein (fsn1), already paid $6.49/month |
| Resources | 2 vCPU · 3.7 GiB RAM (2.5 GiB available) · 38 GB disk (26 GB free) · no swap |
| Architecture / OS | `x86_64` (amd64) · Ubuntu 26.04.1 LTS |
| Docker tooling | Docker 29.8.0, Compose v5.5.1 (per local guide) |
| Public ports | 22 (SSH), 80 + 443 (Caddy). App's 8000 and Redis 6379 are internal only |
| Production stack | `/opt/caja-chica-bot`: app, worker, beat, Caddy, Redis — all healthy; `https://cajachicacr.com/health` → healthy |
| Access | `ssh root@<public IP>` with `C:\Users\XPC\.ssh\id_ed25519` (key only; IP kept out of repo docs) |
| Repo2 isolation (deployed 2026-12-19) | `/opt/repo2` — Compose project `repo2`, own network `repo2_default`, own volume `repo2_postgres_data`, own `.env` (600, owner `deploy`, fresh server-side secrets); `erickdev8/mi-app:b5277e0c` (latest automatic CD deploy; earlier `d1f25e3f`, `f76f624d`, `071f493a`, `36cac7e9`, `f4578e96`, `61bf5039`, `72f04545`, `1de8efc4`, `b5feecd5`, `ad354e14`, `e50f0e8d`, `0b62cf5b`, `1a1f0c55`, `59bb6ca2`, `0fe49d99`) + `postgres:16` healthy; bound only `127.0.0.1:8001:8000` on the host (+ SSH tunnel) and public over HTTPS at `repo2.<server-ip>.sslip.io` via the shared production Caddy container (Stage 13 Session 1, 2026-12-20; runtime network connect to `repo2_default` — see stage-13 limitation); journal entries id 1–18; log limits `json-file` `10m`×`3` on both Repo2 services with force-recreate persistence proof (Stage 13 Session 2, 2026-12-20); nightly encrypted `pg_dump` cron 03:15 as `deploy` (retention 7, `/opt/repo2/backups/`, restore drill 3.6 s; **off-site copy automated** to the workstation E: drive — Windows Scheduled Task `Repo2 Offsite Backup Pull` daily 09:00 + logon running `scripts/pull-backup-offsite.sh`, sha256-verified, retention 7, log `E:\Datos\IA\CICD - Project\backups\offsite-pull.log`; cloud R2/Drive optional via ready `RCLONE_REMOTE` hook — Stage 13 Session 3 + off-site close, 2026-12-20); Uptime Kuma `2.5.13` on loopback `8002` + volume `uptime_kuma_data`, monitor of public `/health` every 60 s and public status page `status.repo2.<server-ip>.sslip.io/status/repo2` via the shared Caddy (Phase 14 Session 1, 2026-12-20); metrics stack `cadvisor:v0.55.1`, `node-exporter:v1.13.1`, `prometheus:v3.17.0` (loopback `9090`, 15 s scrape, 7 d / 512 MB retention), `alertmanager:v0.35.1` (loopback `9093`) and `grafana:13.3.3` (loopback `3000`, provisioned datasource + `Repo2 — Node overview` / `Repo2 — Containers overview` dashboards) with configs versioned in `monitoring/` (Phase 14 Session 2, 2026-12-20); `blackbox-exporter:v0.30.0` + 4 alert rules (`Repo2AppDown`, `Repo2DiskHigh`, `Repo2CpuHigh`, `Repo2ContainerRestartLoop`) + Alertmanager email receiver (Gmail SMTP, `smtp_password` 640 `deploy:nogroup`) + alert drill done (firing email +95 s, resolved +154.7 s; Phase 14 Session 3, 2026-12-20); evidence `screenshots/stage-10/session-2/` (01–03) + `stage-12/session-1/` + `stage-14/` |
| CD over SSH (Stage 12 Session 1, 2026-12-19) | `.github/workflows/ci.yml` job `deploy` (push-only, develop + tags; needs docker + smoke-test): SSH as `deploy` using dedicated key `repo2-cd-github-actions` → set `IMAGE_TAG` → `docker compose -p repo2 pull app` + `up -d` → health loop → journal record → rollback on failure. GitHub repo secrets set: `DEPLOY_HOST`, `DEPLOY_USER`, `DEPLOY_SSH_KEY` (values never shown). `/opt/repo2` owned by `deploy:deploy` (Ansible tag `repo2`). **Validated end-to-end:** run #179 (`e50f0e8` → `e50f0e8d`, journal id 5) and run #180 (`ad354e1` → `ad354e14`, journal id 6); every push to `develop` auto-deploys its image tag. Rollback drill pending (Session 3) |
| Terraform adoption (`infra/`, 2026-12-19) | `hcloud_server.owned` imported (ID 165029892); `plan` = `No changes`; `prevent_destroy = true`; provider `hetznercloud/hcloud` v1.72.0 (lock committed); Read-only token confirmed (write attempt → HTTP 403, GET → 200) |
| Local secrets / state (never committed) | root `.env` holds `TF_VAR_hcloud_token` (Read-only token; `.gitignore` line 26); `infra/terraform.tfstate` + `infra/.terraform/` ignored by `infra/.gitignore` |
| Host baseline + hardening (Stage 11, 2026-12-19) | Baseline (read-only): only `root`, `unattended-upgrades` enabled+active, `ufw` inactive, Docker 29.8.0 / Compose v5.5.1 from apt `docker-ce` (not snap), swap 0, `reboot-required` marker, `cloud-init-hotplugd.service` failed (pre-existing). **Applied via Ansible** (`ansible/site.yml`, idempotent `changed=0`): `deploy` user (docker group, key-only), 2 GB swap, SSH `passwordauthentication no` (root `prohibit-password`), fail2ban sshd jail active, **UFW active** (deny incoming, allow 22/80/443 v4+v6). **Reboot done** (13:19:52 → reconnect 13:20:52; all 7 containers back/healthy, `reboot-required` cleared). Evidence `screenshots/stage-11/session-1/01-linux-baseline.txt` + `session-2/01-ansible-hardening.txt` + `session-2/02-ufw-and-reboot.txt` |

Rules from the local guide remain in force: no `docker compose down/up`, Caddyfile edit,
`.env.production` read, `docker system prune -a`, `docker inspect` or `docker compose
config` on the production stack. Terraform adopted this server; no billable resource
may be created or changed without explicit approval (ADR-0005).

---

## Sync Rule

- **Real work and commits** happen in `C:\Repo2`.
- **Planning and AI memory** live in the Desktop folder `CICD - Project`.
- At the end of every session, the memory folder and `C:\Repo2` must show the **same**
  documentation state (the docs are copied into `C:\Repo2\docs/` and committed).

---

## Assumptions Being Eliminated

By the end of this setup, the following are **not assumed** — they are verified facts:

- The user can run Python, Git, and Docker locally.
- GitHub and GitLab pipelines run green.
- Images are published to the three registries as multi-arch manifests (`linux/amd64` + `linux/arm64`).
- The memory folder structure matches the real repository structure.

## Definition of Done (Phase 0 environment)

- [x] Tools verified (Git, Python, Docker Desktop).
- [x] Both remotes configured and working.
- [x] Both pipelines green on `develop`.
- [x] Images visible in the three registries.
- [x] Memory folder created and synced with `C:\Repo2`.
