# EXECUTION PLAN

## Sequential Execution State & Checklists

**Project:** CI/CD Pipeline Labs
**Version:** 1.0 (2026 revision)
**Status:** In Progress

---

## How to Use This File

This is the **single source of truth** for project status. It does not contain theory or
stages — it tells you exactly where the project is and what to do next.

- **Every day starts with the v4 review block** (3–5 concepts, see `AGENTS.md` — Daily Work
  Session v4), then reads the **Current Status** block below.
- **Every session ends** by updating the **Current Status** block, ticking completed
  checkboxes, and syncing the memory folder with `C:\Repo2`.
- A phase or stage is only marked complete when it is **understood, documented, evidenced,
  and synchronized** (see Definition of Done in `AGENTS.md`). Commit/push only on request.
- Any AI agent joining the project reads this file first (see `AGENTS.md`).

---

## 📌 CURRENT STATUS

> **This block is updated at the end of every session.**

- **Route:** **v2.1** (2026-10-29, product-first) — phases renumbered per **ADR-0016**;
  **ADR-0015** defines the product (Deploy Journal). Full index: `docs/adr/README.md`.
  Phases 0–8 are unchanged. **Extension v2.2 (2026-12-16, ADR-0019):** adds
  **Phase 16 — Kubernetes/GitOps Lab** after Phase 15 (Minikube multi-node →
  Hetzner k3s, timed failure drills, measured promotion decision). Phases 9–15
  are unchanged; the Compose production path stays in charge until Phase 16
  drills earn promotion. HA honesty: ≥2 real nodes required for inter-server
  HA claims; single-node Hetzner = Minikube simulation, labelled as such.
- **Current phase:** **Phase 15 — Portfolio & Interview packaging** (current, in
  progress — **Session 1 complete 2026-12-20**; Sessions 2–3 pending; route v2.2).
  **Phases 0–14 COMPLETE (operational scope, 2026-12-20)** — including the automated
  off-site backup pull to the workstation (E:). Stage:
  `docs/stages/stage-15-portfolio-packaging.md`.
- **Current stage / task:** **Stage 15 Session 1 — README v2 & repository polish
  COMPLETE (2026-12-20):** README v2 portfolio front page (one-liner, CI/release/
  license badges, mermaid architecture diagram, stack table, quickstart, ship-a-change
  walkthrough, operations table, real live-demo + status-page URLs published by
  student decision, repository layout, docs links); MIT `LICENSE` (© 2026 Erick
  Perez); `CHANGELOG.md` (Keep a Changelog; v1.0.0 → v1.2.0); `nuevo.py` removed;
  GitHub repo renamed `proyecto1` → **`ci-cd-pipeline-labs`** (redirects preserved;
  remote + docs updated); annotated tag **`v1.2.0`** on `master` (`b5277e0`) pushed
  to both remotes; **GitHub Releases created for v1.0.0, v1.0.1, v1.1.0, v1.2.0**
  (v1.2.0 latest). Commits: `b5277e0` (develop → CI run 50663935754 success →
  deploy journal **id 17**; promoted to master) + tag `v1.2.0` → tag run
  **50664638522 success** incl. `smoke-test` + deploy journal **id 18**.
  **Next:** Stage 15 Session 2 — curation (ADR-0014): move internal AI docs out of
  the public repo (`AGENTS.md`, `session-log.md`, mentor-constitution, session
  instructions, internal delivery-story notes), resolve the GitLab public/private
  decision, gitleaks-clean evidence.
  **Previous records — Stage 14 Session 4 — Phase 14 CLOSED (2026-12-20):**
  `docs/runbook-logs.md` (log strategy per symptom incl. shared Caddy + backup log;
  rotation `json-file` 10m×3; retention; etiquette; **Loki consciously deferred** as
  stretch goal); 4 real portfolio screenshots captured with headless Chrome over an
  SSH tunnel (`screenshots/stage-14/session-4/01-grafana-node-overview.png`,
  `02-grafana-containers-overview.png`, `03-status-page.png` — shows the drill dip,
  `04-prometheus-alert-rules.png`); restart-signal panel fixed (empty `stat` →
  `timeseries` `changes(container_start_time_seconds[24h])`, dashboard JSON updated
  in repo + copied to server); stage-14 report + Mentor Questions reference answers
  recorded; Phase 14 checklist fully ticked.
  **Earlier records — Stage 14 Session 3 — alerts + drill COMPLETE
  (2026-12-20, channel adapted from Telegram to email by student decision):**
  Gmail SMTP receiver in `alertmanager.yml` (`smtp.gmail.com:587`, app password in
  server-only `monitoring/alertmanager/smtp_password` `deploy:nogroup` 640, read via
  `smtp_auth_password_file`; `send_resolved`, group_wait 10s); 4 Prometheus rules
  (`Repo2AppDown`, `Repo2DiskHigh`, `Repo2CpuHigh`, `Repo2ContainerRestartLoop`)
  + `blackbox-exporter:v0.30.0` probing `http://repo2-app-1:8000/health`
  (5/5 targets up, probe_success=1, 4 rules loaded); compose backup
  `docker-compose.yml.bak-20261220-stage14s3`. **Email channel test:** direct SMTP
  test OK (`235`), amtool alert proof → notifications metric 3→5 (firing + resolved
  delivered). **Alert drill:** `docker stop repo2-app-1` → firing at **+84.1 s** →
  firing email at **+95.0 s** → app healthy again at **+100.9 s** → resolved at
  **+116.0 s** → resolved email at **+154.7 s**; journal intact (12); repo2 +
  production healthy after. Gotchas fixed: Alertmanager container runs as `nobody`
  (secret file 640 group 65534), single-file bind mounts need service recreate after
  file replacement (Prometheus force-recreated; validated with throwaway
  `promtool`). Evidence `screenshots/stage-14/session-3/01-email-receiver-and-rules.txt`,
  `02-email-channel-test.txt`, `03-alert-drill.txt`; ADR-0011 addendum.
  **Previous records — Stage 14 Session 2 — metrics & dashboards COMPLETE
  (2026-12-20):** cAdvisor `v0.55.1`, node-exporter `v1.13.1`, Prometheus `v3.17.0`,
  Alertmanager `v0.35.1`, Grafana `13.3.3` added to `/opt/repo2` compose (backup
  `docker-compose.yml.bak-20261220-stage14s2`, `config -q` valid; loopback-only host
  ports 9090/9093/3000; named volumes `prometheus_data`, `alertmanager_data`,
  `grafana_data`; log limits `10m`×`3`; mem limits 384m/64m/512m/128m/768m). All 4
  Prometheus scrape jobs `up` (prometheus, cadvisor, node, alertmanager); 13 real
  containers seen; Grafana provisioned (datasource `prometheus`, dashboards
  `Repo2 — Node overview` 7 panels + `Repo2 — Containers overview` 5 panels; all
  **15/15** panel queries return data via Grafana API); configs versioned in
  `monitoring/`. Production healthy throughout. Evidence
  `screenshots/stage-14/session-2/01-metrics-stack.txt`,
  `02-promql-verification.txt`, `03-panels-validation.txt`.
  **Previous records — Stage 12 Session 3 — rollback drill + runbook COMPLETE
  (2026-12-20):** deliberately broken local tag `brokendrill1` (never pushed to a
  registry) deployed as `deploy` in `/opt/repo2` → healthcheck failed after
  **38.6 s** → rollback to previous tag `b5feecd5` → `/health` ok; **total recovery
  54.8 s**; journal **id 8** (`rollback`, `deployed_by: rollback-drill`); runbook
  `docs/runbook-rollback.md`; evidence `screenshots/stage-12/session-3/01-rollback-drill.txt`;
  production `caja-chica-bot` untouched. Server now runs `b5feecd5` (journal id 7 =
  its CD success auto-deploy from the 2026-12-19 push, verified live 2026-12-20).
  **Phase 13 Session 1 complete (2026-12-20):** Repo2 is now public over HTTPS —
  site block added to the existing production Caddy (host 80/443, backup +
  `caddy validate` + graceful reload, no recreate), free sslip.io hostname
  `repo2.<server-ip>.sslip.io` → `repo2-app-1:8000` over shared network
  `repo2_default`, Let's Encrypt certificate (Caddy auto-renewal), HTTP→HTTPS 308;
  verified server-side **and** externally (`ssl_verify_result=0`); production
  healthy throughout. Evidence `screenshots/stage-13/session-1/01-reverse-proxy-https.txt`
  (IP redacted). This also closes the last Phase 12 item (public `/health`).
  **Phase 13 Session 2 complete (2026-12-20):** persistence proven by force-recreating
  both Repo2 containers (journal intact, 8 deployments before/after, id 8 unchanged);
  `json-file` log limits `10m`×`3` added to both Repo2 services (server compose
  backed up + validated; repo compose updated; effective config verified by inspect);
  server `.env` re-verified `deploy:deploy` 600, no tracked secret files, scopes +
  rotation documented in `docs/runbook-secrets.md`. Production untouched/healthy.
  Evidence `screenshots/stage-13/session-2/00-pre-state.txt` + `01-persistence-log-limits.txt`.
  **Phase 13 Session 3 complete (2026-12-20, scheduled off-site pending account —
  closed later the same day: automated pull to workstation E:, see later note):**
  nightly encrypted `pg_dump` cron as `deploy` (03:15, retention 7, AES-256/pbkdf2;
  source `scripts/pg-backup.sh`, procedure `docs/runbook-backups.md`); first dump
  verified (1,632 bytes, sha recorded); **restore drill 3.6 s** into a throwaway
  PostgreSQL (8 deployments / 2 environments / id 8 verified, container removed);
  today's dump copied off-server to the workstation (sha matched). Scheduled
  rclone→R2/Drive remote still pending the student's account (`RCLONE_REMOTE` hook
  ready; no rclone/accounts exist yet). Evidence `screenshots/stage-13/session-3/`.
  **Phase 14 Session 1 complete (2026-12-20):** Uptime Kuma `2.5.13` deployed on
  loopback (`127.0.0.1:8002`, named volume, log limits), provisioned headlessly
  (SQLite + first admin via socket API; password dual-stored server/workstation
  `.env`, never printed); monitor #1 checks the **public** `/health` every **60 s**
  (first heartbeat UP, 476 ms); public status page at
  `status.repo2.<server-ip>.sslip.io/status/repo2` via the shared Caddy (backup +
  validate + graceful reload, LE cert verify 0), verified externally. Production
  healthy throughout. Evidence `screenshots/stage-14/session-1/00-pre-state.txt` …
  `05-public-status.txt`.
- **Where we are right now (running record — updated 2026-12-20):**
  - **Done:** Phases 0–14 complete (operational scope, 2026-12-20). Phase 9
    closed 2026-12-18 (Deploy Journal product, CI/CD v2, releases `v1.0.1`/`v1.1.0`,
    local demo deployment id 2); Phase 12 CD over SSH + rollback drill done
    2026-12-19/20; Phase 13 hardening (HTTPS, persistence, logs, secrets, backups +
    restore drill + automated off-site pull to workstation E:) done 2026-12-20;
    Phase 14 observability (Kuma, metrics stack, dashboards, alert rules + email
    alerts + drill, logs runbook) done 2026-12-20.
  - **Phase 10 / Stage 10 — operational on the owned Hetzner server**
    (`ubuntu-4gb-fsn1-1`, CX23, `x86_64`, Ubuntu 26.04.1 LTS, 1 node):
    - Session 0 closed — server inventoried by SSH and **adopted** in Terraform
      (`infra/`, `import` ID 165029892, `plan` = `No changes`, `prevent_destroy`,
      Read-only API token in gitignored root `.env`, write rejected 403).
    - Session 1 complete — quotas recorded (1 server, `$6.49/month` pre-existing, no new
      billable resource) and Hetzner **Usage cost alert** set.
    - **Repo2 isolated stack deployed** in `/opt/repo2`: Compose project `repo2`, own
      network `repo2_default`, own volume `repo2_postgres_data`, `.env` 600 (fresh
      server-side secrets), `erickdev8/mi-app:ad354e14` (latest auto-deploy; earlier
      `e50f0e8d`, `0b62cf5b`, `1a1f0c55`) + `postgres:16` **healthy**; published only on
      **`127.0.0.1:8001`** (private SSH tunnel); journal entries **id 1–6**; production
      `caja-chica-bot` untouched (5 containers, 80/443 Caddy, health ok).
    - Evidence: `screenshots/stage-10/session-0/` (01–03), `session-1/` (usage alert),
      `session-2/01-repo2-isolated-compose.txt`, `02-repo2-redeploy-59bb6ca.txt`,
      `03-repo2-redeploy-1a1f0c55.txt`; `screenshots/stage-12/session-1/` (01–02).
  - **Phase 11 / Stage 11 — ✅ complete (operational scope, 2026-12-19)** (evidence
    `screenshots/stage-11/session-1/01-linux-baseline.txt`,
    `session-2/01-ansible-hardening.txt`, `session-2/02-ufw-and-reboot.txt`):
    - Baseline: Ubuntu 26.04.1 LTS, kernel `7.0.0-30-generic`, up 102 days; 3.7 GiB RAM,
      swap 0 (before); only root; unattended-upgrades enabled+active; ufw inactive;
      Docker 29.8.0 from apt `docker-ce` (not snap).
    - **Applied via `ansible/site.yml`** (control node WSL Ubuntu 24.04, ansible-core
      2.16.3, host alias `mi-vps`; idempotent `changed=0` on 2nd run): non-root `deploy`
      user (docker group, key-only; login tested), 2 GB `/swapfile` + fstab, SSH hardening
      (`PasswordAuthentication no`, keys only; root `prohibit-password`), `fail2ban` sshd
      jail, **UFW active** (deny incoming, allow 22/80/443 v4+v6). **Reboot done**
      (13:19:52 → reconnect 13:20:52, ~60 s): all 7 containers back/healthy, Repo2 +
      production health ok, UFW/swap/fail2ban persisted, `reboot-required` cleared.
    - **Kept as recommended:** root login `prohibit-password` (disabling would need
      `deploy` sudo first). Deferred: Mentor Questions/comprehension, fresh-server
      destroy/recreate drill (not applicable to the owned production server).
  - **Phase 12 / Stage 12 — 🔄 in progress: Session 1 CD over SSH validated end-to-end
    (2026-12-19)** (evidence `screenshots/stage-12/session-1/01-cd-ssh-setup.txt` +
    `02-first-auto-deploy.txt`):
    - `ansible/site.yml` tag `repo2`: `/opt/repo2` owned by `deploy:deploy` (`.env` 600;
      `changed=0` on re-run).
    - Dedicated deploy key `repo2-cd-github-actions` authorized on server `deploy`; GitHub
      repo secrets set (values never printed): `DEPLOY_HOST`, `DEPLOY_USER`,
      `DEPLOY_SSH_KEY`.
    - `.github/workflows/ci.yml` `deploy` job (needs docker + smoke-test; push only,
      never PRs; develop + tags): SSH as `deploy` → set `IMAGE_TAG` → `docker compose -p
      repo2 pull app` + `up -d` → health loop → journal record (`success`/`rollback`,
      `deployed_by: github-actions`) → rollback to previous tag on failure.
    - **First real automatic deploy:** push `e50f0e8` → run **#179** success (lint/test/
      security/docker/**deploy**) → `/opt/repo2` `IMAGE_TAG=e50f0e8d`, `repo2-app-1`
      healthy, journal **id 5** (`github-actions`), production healthy. **Second auto-deploy
      (repeatability):** push `ad354e1` (traceability docs) → run **#180** success incl.
      `deploy` → `/opt/repo2` `ad354e14`, journal **id 6**; production healthy. Simulated
      run earlier: `0b62cf5b`, journal id 4. Every push to `develop` auto-deploys its own
      image tag.
  - **Session 3 complete (2026-12-20):** rollback drill executed over SSH as `deploy`
    (agent-run at the student's explicit request): broken local tag `brokendrill1`
    → healthcheck failed at 38.6 s → rollback to `b5feecd5` → healthy; **recovery
    54.8 s**, journal **id 8** (`rollback`); runbook `docs/runbook-rollback.md`;
    evidence `screenshots/stage-12/session-3/01-rollback-drill.txt`. Reboot drill
    not repeated (already proven Stage 11 on this shared host).
  - **Phase 13 Session 1 complete (2026-12-20):** public HTTPS for Repo2 via the
    existing production Caddy + sslip.io hostname (see Current Status); the pending
    public `/health` check is now done over HTTPS.
  - **Phase 13 Session 2 complete (2026-12-20):** force-recreate persistence proof
    (8 deployments intact), log limits `json-file 10m×3` on both Repo2 services,
    `.env` 600 re-verified, secrets scopes/rotation in `docs/runbook-secrets.md`.
  - **Phase 13 Session 3 complete (2026-12-20, off-site scheduled remote pending
    account):** nightly encrypted `pg_dump` cron 03:15 as `deploy` (retention 7,
    `scripts/pg-backup.sh`, `docs/runbook-backups.md`); first dump verified;
    restore drill into throwaway PostgreSQL in **3.6 s** (8 deployments, id 8
    verified); today's dump copied off-server (sha matched). Pending: R2/Drive
    scheduled remote needs the student's account (hook ready).
  - **Phase 14 Session 1 complete (2026-12-20):** Uptime Kuma deployed + provisioned
    headlessly; monitor `/health` every 60 s (UP); public status page live via Caddy
    (`status.repo2.<server-ip>.sslip.io/status/repo2`).
  - **Phase 14 Session 2 complete (2026-12-20):** metrics stack deployed
    (cAdvisor `v0.55.1`, node-exporter `v1.13.1`, Prometheus `v3.17.0`, Alertmanager
    `v0.35.1`, Grafana `13.3.3`; loopback ports 9090/9093/3000; volume/retention
    7 d / 512 MB); all 4 Prometheus targets `up`; Grafana provisioned with datasource
    `prometheus` + `Repo2 — Node overview` (7 panels) and
    `Repo2 — Containers overview` (5 panels), **15/15** panel queries with data;
    configs in `monitoring/`; memory limits tuned (cadvisor 384m, grafana 768m).
  - **Phase 14 Session 3 complete (2026-12-20):** email receiver (Gmail SMTP, app
    password server-only 640 group 65534 via `smtp_auth_password_file`); 4 alert
    rules + `blackbox-exporter:v0.30.0` probe (5/5 targets up, probe_success=1);
    email channel test OK (notifications 3→5); **alert drill** stop → firing +84.1 s
    → firing email +95.0 s → app healthy +100.9 s → resolved +116.0 s → resolved
    email +154.7 s; evidence `screenshots/stage-14/session-3/`. Telegram swapped for
    email by student decision (ADR-0011 addendum).
  - **Phase 14 Session 4 complete — Phase 14 CLOSED (2026-12-20):** `docs/runbook-logs.md`
    (log strategy: where to look per symptom, rotation 10m×3, Loki deferred as stretch
    goal); 4 real screenshots `screenshots/stage-14/session-4/` (Grafana node &
    containers, Uptime Kuma status page, Prometheus alert rules) captured with headless
    Chrome over an SSH tunnel; restart-signal panel fixed (stat → timeseries);
    stage-14 report + Mentor Questions reference answers; Phase 14 checklist 100%.
  - **Phase 15 Session 1 complete (2026-12-20):** README v2 (mermaid diagram,
    quickstart, stack, operations, real live-demo + status-page URLs published by
    student decision), MIT `LICENSE`, `CHANGELOG.md`, `nuevo.py` removed, GitHub repo
    renamed `ci-cd-pipeline-labs`, annotated tag `v1.2.0` + GitHub Releases for
    v1.0.0/v1.0.1/v1.1.0/v1.2.0 (latest); deploy journal ids 17–18.
  - **Next single step:** Phase 15 Session 2 — curation (ADR-0014): move internal AI
    docs out of the public repo, resolve GitLab public/private decision, gitleaks-clean
    evidence.
  - **Deferred (student decision 2026-12-19):** the six Terraform comprehension answers —
    finish the project first, then review together.
  - **Stage 10 close-out still open:** Mentor Questions/report (comprehension, same
    deferral); `id_ed25519_vps`/`mi-vps` alias only for a new provider (not needed on the
    owned server). (`unattended-upgrades` read-only check done in the Stage 11 baseline:
    enabled + active.)
- **Progress detail 2026-12-19** (full record in `docs/session-log.md`, `stage-10` and
  `stage-11`): owned Hetzner verified by read-only SSH preflight; ADR-0009/0005/0016
  read; Terraform v1.17.2; `infra/` created and server adopted (`plan` before import =
  `+ create` → stopped, no apply; after import = `No changes`); Read-only token write →
  403; quotas + Usage cost alert; 4 FUNDAMENTOS slides added to the Desktop presentation;
  repo integration pushed earlier (develop + master + Dependabot #78–80, CI runs
  `50518215794` and `50518793903` green, images `6005873d` and `0fe49d99` multi-arch
  published); develop+master pushed at `59bb6ca` and Repo2 redeployed to `59bb6ca2`
  (journal id 2); Stage 11 Session 1 read-only Linux baseline done; Stage 11 Session 2
  safe hardening applied with Ansible (`ansible/site.yml`: deploy user, 2 GB swap, SSH
  keys-only, fail2ban; dry-run + run 1 + idempotent run 2 `changed=0`); develop+master
  pushed at `1a1f0c5` (CI run #175 green) and Repo2 redeployed to `1a1f0c55` (journal
  id 3); UFW enabled (idempotent) + reboot window done (all services came back) →
  Stage 11 complete on operational scope; Stage 12 Session 1 — CD over SSH implemented
  locally (`deploy` job in `ci.yml`, `deploy` owns `/opt/repo2`, deploy key + GitHub
  secrets, simulated deploy `0b62cf5b` journal id 4; pending push); pushed 0b62cf5
  (README status, CI run #178 green).
- **Last completed item:** 2026-12-20 — **Stage 15 Session 1 — README v2 & repo
  polish**: README rewritten as a portfolio front page (one-liner, badges, mermaid
  architecture diagram, stack table, quickstart incl. local placeholder for the
  Alertmanager secret file, ship-a-change walkthrough, operations table, live demo +
  status page URLs now public by student decision, layout, docs links); MIT `LICENSE`;
  `CHANGELOG.md` (v1.0.0 → v1.2.0); `nuevo.py` removed; GitHub repo renamed
  `ci-cd-pipeline-labs` (remote URL + docs updated); annotated tag `v1.2.0` on
  `b5277e0`; GitHub Releases created for v1.0.0, v1.0.1, v1.1.0, v1.2.0 (latest);
  CI runs 50663935754 (develop) + 50664638522 (tag, incl. smoke-test) green, deploy
  journal ids 17–18. Previous same day — **Stage 14 Session 4 → Phase 14 COMPLETE**:
  `docs/runbook-logs.md` (log strategy per symptom, rotation/retention, safe commands,
  Loki deferred as stretch goal); portfolio screenshots
  `screenshots/stage-14/session-4/01-grafana-node-overview.png`,
  `02-grafana-containers-overview.png`, `03-status-page.png` (drill dip visible),
  `04-prometheus-alert-rules.png` captured with headless Chrome through an SSH tunnel;
  restart-signal panel fixed (stat→timeseries, repo + server dashboard JSON);
  stage-14 report + Mentor Questions reference answers; Phase 14 checklist 100%.
  Earlier same day — **Stage 14 Session 3 alerts + drill**
  (email channel adapted from Telegram): Gmail SMTP receiver in Alertmanager
  (`smtp.gmail.com:587`, secret file `smtp_password` `deploy:nogroup` 640),
  4 Prometheus alert rules (`Repo2AppDown`, `Repo2DiskHigh`, `Repo2CpuHigh`,
  `Repo2ContainerRestartLoop`) + `blackbox-exporter:v0.30.0` probe of
  `http://repo2-app-1:8000/health` (5/5 targets up, probe_success=1, promtool valid);
  email test OK; **alert drill**: firing +84.1 s, firing email +95.0 s, app healthy
  again +100.9 s, resolved +116.0 s, resolved email +154.7 s; evidence
  `screenshots/stage-14/session-3/01..03`; journal intact (12); production healthy.
  Earlier same day — **Stage 14 Session 2 metrics & dashboards**:
  cAdvisor v0.55.1 + node-exporter v1.13.1 → Prometheus v3.17.0 (15 s scrape, 7 d
  retention) → Alertmanager v0.35.1 → Grafana 13.3.3 (provisioned datasource +
  `Repo2 — Node overview` 7-panel and `Repo2 — Containers overview` 5-panel
  dashboards; all 4 scrape jobs up; 15/15 panel queries return data); loopback-only
  host ports 9090/9093/3000; configs versioned in `monitoring/`; evidence
  `screenshots/stage-14/session-2/`; production healthy throughout. Earlier same
  day — **Stage 14 Session 1 Uptime Kuma**: container
  `2.5.13` on loopback `8002` with named volume + log limits; headless provisioning
  (SQLite setup, first admin, monitor #1 `/health` every 60 s — first heartbeat UP
  476 ms, status page slug `repo2`); public route via existing Caddy
  (`status.repo2.<server-ip>.sslip.io`, LE verify 0), verified externally. Earlier
  same day — **Stage 13 Session 3 backups + restore drill**:
  nightly encrypted `pg_dump` cron 03:15 as `deploy` (retention 7,
  `scripts/pg-backup.sh`, `docs/runbook-backups.md`); first dump verified (1,632 B,
  sha256 in evidence); restore drill into throwaway PostgreSQL in **3.6 s**
  (8 deployments, id 8 verified, container removed); today's dump copied off-server
  to the workstation (sha matched). Scheduled rclone→R2/Drive remote **pending
  student account** (hook ready). Previous same day — **Stage 13 Session 2 persistence
  + log limits +
  secrets**: force-recreate of both Repo2 containers with journal intact (8→8
  deployments, id 8 unchanged); `json-file` limits `10m`×`3` effective on `repo2-app-1`
  + `repo2-db-1` (server compose backed up/validated, repo compose updated); `.env`
  `deploy:deploy` 600 re-verified, no tracked secrets, runbook
  `docs/runbook-secrets.md`; evidence `screenshots/stage-13/session-2/`; production
  healthy. Previous same day — **Stage 13 Session 1 reverse proxy + HTTPS**:
  Repo2 public at `https://repo2.<server-ip>.sslip.io` via the existing production
  Caddy (site block, backup, validate + graceful reload), Let's Encrypt cert
  (verify 0), HTTP→HTTPS 308, production healthy; evidence
  `screenshots/stage-13/session-1/01-reverse-proxy-https.txt`. Previous same day —
  **Stage 12 Session 3 rollback drill + runbook**:
  broken local tag `brokendrill1` failed healthcheck (38.6 s), rolled back to
  `b5feecd5`, **recovered in 54.8 s**, journal **id 8** (`rollback`,
  `deployed_by: rollback-drill`); runbook `docs/runbook-rollback.md`; evidence
  `screenshots/stage-12/session-3/01-rollback-drill.txt`; production untouched.
  Previous 2026-12-19 — **Stage 12 Session 1 — CD over SSH validated
  end-to-end**: push `e50f0e8` → run **#179** success incl. **`deploy`** → `/opt/repo2`
  `IMAGE_TAG=e50f0e8d`, `repo2-app-1` healthy, journal **id 5** (`github-actions`); push
  `ad354e1` → run **#180** success incl. **`deploy`** → `/opt/repo2` `ad354e14`, healthy,
  journal **id 6**; production healthy. Evidence:
  `screenshots/stage-12/session-1/01-cd-ssh-setup.txt` + `02-first-auto-deploy.txt`.
  Earlier same day: `ansible/site.yml` tag `repo2` (ownership), deploy key
  `repo2-cd-github-actions`, GitHub secrets `DEPLOY_HOST`/`DEPLOY_USER`/`DEPLOY_SSH_KEY`,
  `deploy` job in `.github/workflows/ci.yml` (pull + up -d + healthcheck + rollback +
  journal record), simulated deploy `0b62cf5b` healthy (journal id 4). Earlier same day:
  **Stage 11 close-out: UFW enabled + reboot
  window**: `ansible/site.yml` tag `ufw` (default deny incoming, allow outgoing, allow
  22/80/443; `changed=4`, run 2 `changed=0`); `reboot` at 13:19:52 → reconnect 13:20:52
  (~60 s) → all 7 containers healthy, Repo2 + production health ok, UFW active, swap
  active, `reboot-required` cleared, fail2ban active; root login kept `prohibit-password`.
  Evidence: `screenshots/stage-11/session-2/02-ufw-and-reboot.txt`. Earlier same day:
  **Repo2 redeployed to image `1a1f0c55`** (from
  `develop` = `master` = `1a1f0c5`, CI run #175 green, multi-arch): `/opt/repo2`
  `IMAGE_TAG` `59bb6ca2` → `1a1f0c55` (`.env` 600, secrets untouched), `pull app` +
  `up -d` → `repo2-app-1` healthy, `repo2-db-1` healthy, `/health` ok; journal
  deployment **id 3** (`1a1f0c55`, prod, success); production untouched. Evidence:
  `screenshots/stage-10/session-2/03-repo2-redeploy-1a1f0c55.txt`. Earlier same day:
  **Stage 11 Session 2 safe hardening applied via Ansible**: `ansible/` created
  (`ansible.cfg`, `inventory.ini`, `site.yml`, README, pub key); control node WSL
  Ubuntu 24.04 (`ansible-core 2.16.3`); dry-run `changed=5`; apply `changed=12`; run 2
  **`changed=0`**. Verified: `deploy` user (uid 1000, docker group, key-only, SSH login
  works), 2 GB `/swapfile` active + fstab, `sshd -T` → `passwordauthentication no` (keys
  only; root `prohibit-password`), fail2ban active + sshd jail; Repo2 + production
  healthy, 7 containers unchanged. NOT touched: UFW, apt upgrade/reboot, root login.
  Evidence: `screenshots/stage-11/session-2/01-ansible-hardening.txt`. Earlier same day:
  Stage 11 Session 1 read-only baseline
  (`screenshots/stage-11/session-1/01-linux-baseline.txt`). Earlier same day: **develop
  + master pushed and Repo2 redeployed**: `59bb6ca` on both branches + both remotes, CI
  run
  `50521021881` green, image `erickdev8/mi-app:59bb6ca2` (multi-arch) deployed on
  `/opt/repo2` → `repo2-app-1` healthy, `/health` ok, journal deployment **id 2**,
  production untouched (evidence
  `screenshots/stage-10/session-2/02-repo2-redeploy-59bb6ca.txt`). Earlier same day:
  Repo2 isolated stack first deployed (`0fe49d99`, journal id 1), Phase 10 Session 0
  closed + Session 1 complete (owned Hetzner adopted in Terraform, `infra/`, `import`
  ID 165029892, `plan` = `No changes`; Read-only token write → 403; quotas + Hetzner
  Usage cost alert); integrated and pushed earlier (see Repo state below). Previous
  2026-12-18 — Stage 09 **Phase 9 COMPLETE**: Session 8 product demo evidence
  (`e0374c6c` deployed locally via Compose, recorded in the
  journal as deployment id 2, timeline + `/docs` screenshots, Mentor Questions
  recorded, docs/execution-plan/memory synced). Previous 2026-12-18 — Stage 09
  Session 7 **complete**: multi-arch CI (`27c2754`, runs #162 develop + #163 tag
  v1.1.0 green; manifest list `linux/amd64` + `linux/arm64` verified via
  `docker manifest inspect`; latest + SHA pushed to 3 registries; smoke-test
  `/health` 200) merged to `master` (`e0374c6`) and tagged `v1.1.0`, pushed to both
  remotes. Previous 2026-12-18 — Stage 09
  Session 6 **complete**: CI/CD v2 hardening (`244774e`/`3b3aa80`/`3eec4b6`, runs
  #156 develop + #157 tag v1.0.1 all green; docker SHA+latest to 3 registries;
  smoke-test `/health` 200) merged to `master` (`53fb9bd`) and tagged `v1.0.1`,
  pushed to both remotes. Previous 2026-12-17 — Stage 09 Session 3 coverage gate
  (`pytest-cov` ≥ 80 %, reached 93,75 %; 45 passed, 5 skipped) + `develop`
  (`a9c11d6`) → `master` (`81cf890`) integration on both remotes; Previous
  2026-12-17 — Stage 09 Session 3 API tests + PostgreSQL service container in
  CI (34 passed, 5 DB tests skipped locally, run in CI);
  Previous 2026-12-17 — `develop` → `master` integration on both
  remotes (`master` = `a518bed`; content parity with `develop` verified);
  Previous 2026-12-17 — Stage 09 Session 3 unit tests (`test_app.py`: 17 tests;
  `pytest -q` 21 passed) + documentation; Previous 2026-12-17 — CI fix (lint job installs
  `requirements.txt -r requirements-dev.txt`) + `develop` merged into
  `master` on both remotes (github master `2070099`, gitlab master
  `673f1b0`; content parity verified); Previous: Session 4 stack & tooling
  (requirements, `pyproject.toml`, `.flake8`, `.env.example`), 2026-12-16;
  Session 2 API contract (all 6 endpoints + timeline page), stub-verified;
  Session 1 schema baseline + ADR-0018; 2026-11-04 PostgreSQL sync review
  (Concepts 1–21); 2026-10-29 route v2.1 documentation (ADR-0015/0016);
  Session 07 (2026-10-21).
- **Audit 2026-10-29 (technical rival review):** full review of `C:\Repo2` (HEAD
  `ec181df` at audit close) and this memory folder. Verdict: **4.5/10** as a junior
  portfolio today; **8.5/10** when the revised route is completed. Findings C1–C12 are
  embedded in this plan, in ADR-0008…0016 and in the Priority Action List below.
  **Documentation-only sessions:** no code changed.
- **Product (ADR-0015):** Deploy Journal — records every deployment (version,
  environment, status, message, author), public timeline, `/health` with DB check,
  writes protected by `X-APIKey`. Stack: Python + FastAPI + PostgreSQL + HTML page.
- **Pending student decisions (resolve and record in `session-log.md`):**
  1. **VPS provider — ✅ RESOLVED 2026-12-19:** the owned Hetzner server is the chosen
      path (preferred per ADR-0009/0005: no incremental cost). Verified live by SSH:
      CX23, 2 vCPU / 4 GB RAM / 40 GB disk, `x86_64`, Ubuntu 26.04.1 LTS, one node,
      production caja-chica-bot already running. Oracle Always Free stays the fallback.
      The one-node inventory also fixes the Phase 16 HA-honesty outcome (ADR-0019).
  2. **GitLab mirror** — make public with curation (ADR-0014) or stop calling it a
     public mirror (today it is private).
  3. **Secret scopes/rotation** — Docker Hub PAT, GitLab token, journal API key,
     deploy key (ADR-0013/0015).
- **Environment:** memory `requirements.txt` = repo; `.dockerignore` normalized;
  memory folder and `C:\Repo2` docs in sync (2026-12-19, after Repo2 isolated stack).
- **Blockers / open questions:** none blocking. Phase 9 is complete (product,
  jobs, `/health` → 200, deployment loop recorded: id 2). Known drift to resolve
  before the first real DB execution in a fresh volume: `schema.sql` uses
  `IDENTITY`/`TIMESTAMP`/ENUM while ADR-0017 mentions
  `BIGSERIAL`/`TIMESTAMPTZ`/`CHECK` (functionally equivalent; align
  consciously). **⚠️ Next-session opening checklist:** the local Compose stack is
  **stopped at end of day** (`docker compose down`, named volume
  `repo2_postgres_data` preserved with deployment id 2; Docker Desktop stopped to
  free RAM). Before the next Docker session: `docker desktop start` → `docker info`
  → `cd C:\Repo2` → `docker compose up -d` → `docker compose ps` →
  `curl localhost:8000/health` → 200. **Phase 10 Session 0 closed + Session 1 complete +
  Repo2 isolated stack deployed (2026-12-19):** owned Hetzner verified, Terraform
  v1.17.2 confirmed, `infra/` adopted (`import` + `plan` = `No changes`), quotas recorded,
  Hetzner Usage cost alert set; `/opt/repo2` project `repo2` runs
  `erickdev8/mi-app:1a1f0c55` (latest redeploy; from `1a1f0c5`, CI run #175 green) +
  `postgres:16` healthy on `127.0.0.1:8001` only (own network/volume; journal ids 1–3;
  evidence `screenshots/stage-10/session-2/01-repo2-isolated-compose.txt`,
  `02-repo2-redeploy-59bb6ca.txt`, `03-repo2-redeploy-1a1f0c55.txt`); **Stage 11
  complete (operational scope):** Ansible hardening (deploy user, swap, SSH keys-only,
  fail2ban, UFW) + reboot window done; root login kept `prohibit-password`. Next:
  **Stage 12 — CD over SSH**. No billable resource may be created or changed without
  explicit approval (ADR-0005).
- **Last session:** 2026-12-19 — Stage 11 close-out: UFW enabled (idempotent) + reboot
  window done (all 7 containers back/healthy, `reboot-required` cleared; evidence
  `screenshots/stage-11/session-2/02-ufw-and-reboot.txt`). Earlier same day: Repo2
  redeployed to `1a1f0c55` (`develop` = `master` = `1a1f0c5` on both remotes; CI run #175
  green; journal id 3); Stage 11 Session 2 safe hardening with Ansible; Session 1
  baseline; Repo2 first deployed (`0fe49d99`, id 1) and redeployed (`59bb6ca2`, id 2);
  Phase 10 Session 0 closed, Session 1 complete. Previous 2026-12-18 —
  Stage 09 Session 8 **complete** (product demo
  evidence): Compose `IMAGE_TAG` support (`docker-compose.yml`, `.env.example`);
  `e0374c6c` pulled from Docker Hub and run locally; `/health` 200; `POST
  /api/deployments` → 201 id 2; list/detail/stats/timeline show the row; `/docs`
  screenshot; Mentor Questions reference answers recorded; evidence in
  `screenshots/stage-09/session-8/`. Previous 2026-12-18 — Stage 09 Session 7 **complete**: multi-arch build
  & publish (`27c2754` → `master` `e0374c6`, annotated tag `v1.1.0`), runs #162
  (develop) and #163 (tag) green; `docker manifest inspect` shows `linux/amd64` +
  `linux/arm64` for `e0374c6c` and `latest`. Local Compose stack stopped, volume
  preserved. Previous 2026-12-18 — Stage 09 Session 6 **complete**: CI/CD v2
  hardening landed on `develop` (`244774e`, `3b3aa80`, `3eec4b6`), merged to
  `master` (`53fb9bd`), annotated tag `v1.0.1` pushed; GitHub run #157 on the tag
  passed all 5 jobs (docker SHA+latest, Trivy, smoke-test `/health` 200); run #156
  on `develop` passed docker. Previous 2026-12-17 — end of day: after completing Session 5, pushed
  `develop` (`070ef05`) and merged it into `master` (`4e4fb57`) on both remotes,
  then stopped the local stack with `docker compose down` (the `postgres_data`
  volume is preserved). Next session must restart the stack before Session 6.
  Previous 2026-12-17 — Stage 09 Session 5 **complete**: rewrote
  `Dockerfile` for the real app (digest-pinned base, non-root, HEALTHCHECK,
  EXPOSE 8000, uvicorn CMD) and `docker-compose.yml` (app + PostgreSQL, named
  volume, `schema.sql` init, internal DB), updated `.env.example`; after
  `docker desktop start`, `docker compose up -d` left both services healthy and
  `curl /health` → 200; real POST/list/stats/timeline smoke test passed, smoke
  row deleted and orphan Watchtower removed; Previous 2026-12-17 — Stage 09
  Session 3 close: added `pytest-cov`
  and the `--cov-fail-under=80` gate to both pipelines, fake-DB unit tests for
  local coverage, verified 93,75 % / 45 passed / 5 skipped, pushed `develop`
  (`a9c11d6`) and merged into `master` (`81cf890`) on both remotes; Previous
  2026-12-17 — Stage 09 Session 3 API tests + DB integration:
  added 13 `TestClient` tests and a `postgres:16` service container to both CI
  pipelines (`schema.sql` applied before `pytest`), plus 5 real-DB integration
  tests; verified `pytest -q` 34 passed / 5 skipped locally and all gates clean;
  Previous 2026-12-17 — integration close: reconciled the two mirrored
  `master` histories (`d8cd970`), merged `develop` into `master` (`a518bed`) and
  pushed to GitHub + GitLab; verified `git diff develop master` = 0 and all gates
  green on the merged tree (21 tests passed); active branch `develop`; Previous
  2026-12-17 — Stage 09 Session 3 unit tests: created
  `test_app.py` (17 tests for `_success_rate`, no-DB helpers and Pydantic
  contracts), excluded it from Bandit in both pipelines, verified `pytest -q`
  21 passed + Black/Flake8/Ruff/Bandit/MyPy clean; documented in stage 09 and
  session-log, then committed/pushed to both remotes; Previous 2026-12-17 —
  Stage 09 CI fix + develop→master merge on both remotes: the lint job in
  `.github/workflows/ci.yml` / `.gitlab-ci.yml`
  now installs `requirements.txt -r requirements-dev.txt` (mypy import
  resolution); CI green after the fix (lint/test/security/docker success on
  the GitHub push run and the PR run); `develop` (fa1ab45) merged into
  `master` on both remotes (github master `2070099`, gitlab master
  `673f1b0`).
- **Repo state (verified 2026-12-18, Stage 09 close):** Session 8 changes
  `develop` = `933cd27` (Compose `IMAGE_TAG`) + `d631f89` (docs/evidence close) →
  merged to `master` = `e2a39be`; this repo-state documentation follow-up is
  committed on `develop` and merged into `master` the same way; end-of-day cleanup
  docs `develop` = `46c4812` → `master` = `afcdbaa` (run #168 green). Release tag
  `v1.1.0` at `e0374c6` (product image `e0374c6c`; earlier `v1.0.1` at `53fb9bd`);
  pushed to `github` + `gitlab`. Active branch after integration: `master`. The
  local Compose stack was **stopped at end of day** (`docker compose down`,
  containers/network removed, named volume `repo2_postgres_data` preserved with
  deployment id 2; Docker Desktop stopped).
- **Repo state (verified 2026-12-19, integrated):** six commits on `develop` —
  `0e772d2` (Hetzner inventory + Session 0 progress), `cb35c2c` (Terraform vocabulary +
  ADR gate), `7036188` (`infra/` + owned server adopted, clean `plan`), `faf2fa4`
  (end-of-day consolidation), `f3c0a0c` (Session 0 close-out + Session 1 quotas),
  `6005873` (Hetzner Usage evidence + Session 1 close) — pushed to `github` + `gitlab`;
  local tests `py -3.11 -m pytest -q` → 45 passed, 5 skipped. `github/master` also had
  3 Dependabot merges from 2026-12-18 (#78 `python:3.15-slim`, #79
  `actions/checkout@v7`, #80 `actions/setup-python@v7`) — pulled, merged with `develop`
  (`master` = `ad30a57`), synced into `develop` and pushed to both remotes. GitHub
  Actions run `50518215794` (develop `6005873`) = **success** (lint/test/security/docker
  green; smoke-test skipped — no tag); multi-arch image `erickdev8/mi-app:6005873d`
  (linux/amd64 + linux/arm64) published. This traceability docs commit is pushed to
  `develop` + `master` the same way; `develop`/`master` content parity restored, both
  remotes at the same SHAs. The Desktop presentation `Mapa DevOps de un HTML a
  Kubernetes.pptx` gained 4 FUNDAMENTOS slides (30 → 34) — local file, not in the repo.
- **2026-12-19 follow-up pushed + deployed:** `ea874a4` (Repo2 isolated stack docs +
  evidence) and `59bb6ca` (CURRENT STATUS consolidation) pushed to `develop` +
  fast-forwarded to `master` on both remotes (`0fe49d9..59bb6ca`); tests `py -3.11 -m
  pytest -q` → 45 passed, 5 skipped. GitHub Actions run `50521021881` (develop
  `59bb6ca2`) = **success** (lint/test/security/docker; smoke-test skipped) → multi-arch
  image `erickdev8/mi-app:59bb6ca2` published. **Deployed on `/opt/repo2`:**
  `IMAGE_TAG=59bb6ca2` (`.env` 600), `pull app` + `up -d` → `repo2-app-1` healthy
  (recreated), `repo2-db-1` healthy, `/health` ok; journal deployment **id 2**
  (`59bb6ca2`, prod, success); production untouched. Evidence:
  `screenshots/stage-10/session-2/02-repo2-redeploy-59bb6ca.txt`. This traceability docs
  commit is pushed to `develop` + `master` the same way.
- **2026-12-19 Stage 11 push + master sync:** `39e089a` (Session 1 read-only baseline) and
  `5d0b175` (Session 2 safe hardening with Ansible) pushed to `develop` on `github` +
  `gitlab` (`3a7f989..5d0b175`); local tests `py -3.11 -m pytest -q` → 45 passed, 5
  skipped. GitHub Actions run **#174** (`50525316456`, develop `5d0b1750`) = **success**
  (lint/test/security/docker green; smoke-test skipped): the `test` job ran inside the
  repo with PostgreSQL 16 + coverage gate; multi-arch image `erickdev8/mi-app:5d0b1750`
  (amd64 + arm64) published. `master` fast-forwarded to `5d0b175` and pushed to both
  remotes. This traceability docs commit is pushed to `develop` + `master` the same way.
- **2026-12-19 later — deploy of updated image:** `1a1f0c5` (traceability docs) pushed to
  `develop` + fast-forwarded to `master` on both remotes; GitHub Actions run **#175**
  (`50526064691`, develop `1a1f0c55`) = **success** (lint/test/security/docker;
  smoke-test skipped); multi-arch image `erickdev8/mi-app:1a1f0c55` published and
  **deployed** on `/opt/repo2` (`IMAGE_TAG` `59bb6ca2` → `1a1f0c55`, `repo2-app-1`
  healthy, journal **id 3**, production untouched; evidence
  `screenshots/stage-10/session-2/03-repo2-redeploy-1a1f0c55.txt`). Then UFW + reboot
  closing Stage 11 (evidence `screenshots/stage-11/session-2/02-ufw-and-reboot.txt`).
  Pushed 2026-12-19: `d54bd7f` (deploy docs), `afed8d8` (UFW + reboot / Stage 11
  close-out) and `9d94ffd` (status refresh) → `develop` on `github` + `gitlab`; GitHub
  Actions run **#176** (`50530027737`, develop `9d94ffd9`) = **success**
  (lint/test/security/docker; smoke-test skipped); multi-arch image
  `erickdev8/mi-app:9d94ffd9` published. `master` fast-forwarded to `9d94ffd` and pushed
  to both remotes. This traceability docs commit is pushed to `develop` + `master` the
  same way.
- **2026-12-19 later — README refresh pushed:** `0b62cf5` (README current status) pushed
  to `develop` (`d7e941d..0b62cf5`) and fast-forwarded to `master` on both remotes;
  GitHub Actions run **#178** (`50531511680`, develop `0b62cf5b`) = **success**
  (lint/test/security/docker; smoke-test skipped); image `erickdev8/mi-app:0b62cf5b`
  published and used in the simulated CD deploy (journal id 4).
- **2026-12-19 later — Stage 12 Session 1 pushed + first automatic CD deploy:** `e50f0e8`
  (CD over SSH: `ansible/site.yml` tag `repo2`, deploy key `repo2-cd-github-actions`,
  GitHub secrets `DEPLOY_HOST`/`DEPLOY_USER`/`DEPLOY_SSH_KEY`, `deploy` job in
  `.github/workflows/ci.yml`, docs + evidence) pushed to `develop`
  (`0b62cf5..e50f0e8`). GitHub Actions run **#179** (`50533294869`, develop `e50f0e8d`)
  = **success**: lint/test/security/docker/**deploy** green; smoke-test skipped. The
  `deploy` job SSH'd as `deploy` → `/opt/repo2` `IMAGE_TAG=e50f0e8d` → `pull app` +
  `up -d` → health ok → journal **id 5** (`e50f0e8d`, prod, success,
  `deployed_by: github-actions`); production healthy. `master` fast-forwarded to
  `e50f0e8` and pushed to both remotes.
- **2026-12-19 end of day — traceability push + second auto-deploy:** `ad354e1` (docs
  recording run #179) pushed to `develop` + fast-forwarded to `master` on both remotes;
  GitHub Actions run **#180** (`50534075516`, develop `ad354e14`) = **success**
  (lint/test/security/docker/**deploy**; smoke-test skipped) → auto-deploy
  `/opt/repo2` `IMAGE_TAG=ad354e14`, `repo2-app-1` healthy, journal **id 6**
  (`ad354e14`, prod, success, `deployed_by: github-actions`); production healthy. Remote
  state at close: `develop` = `master` = `ad354e1` on `github` + `gitlab`. This
  end-of-day docs commit is pushed to `develop` + `master` the same way (and its own run
  auto-deploys its image tag too).
- **2026-12-20 — Stage 12 Session 3 drill (server verified live; docs updated locally,
  not committed/pushed — not requested):** server `/opt/repo2` runs `b5feecd5`
  (journal id 7 = its CD success from the 2026-12-19 push, verified by read-only
  `git fetch` + SSH on 2026-12-20; local `develop` = `master` = `b5feecd5` on both
  remotes, content parity clean). Rollback drill: broken local tag `brokendrill1`
  → healthcheck failed 38.6 s → rollback to `b5feecd5` → healthy in **54.8 s** total,
  journal **id 8** (`rollback`); runbook `docs/runbook-rollback.md`; evidence
  `screenshots/stage-12/session-3/01-rollback-drill.txt`; `.env` still
  `deploy:deploy` 600; production healthy (7 containers). Docs updated locally only.
- **2026-12-20 — Stage 13 Session 1 (server applied; docs local on `develop`, NOT pushed
  per student instruction):** existing production Caddy (`caja-chica-bot-caddy-1`, host
  80/443) gained the Repo2 site `repo2.<server-ip>.sslip.io → repo2-app-1:8000`
  (Caddyfile backup `/opt/caja-chica-bot/Caddyfile.bak-20261220-stage13`, validate OK,
  graceful reload, container not recreated, runtime network connect to `repo2_default`);
  Let's Encrypt certificate obtained automatically, HTTP→HTTPS 308, public `/health`
  ok verified server-side and externally; production `cajachicacr.com/health` healthy
  before/after. Limitation documented in stage-13: network attachment is runtime-only
  (re-run `docker network connect repo2_default caja-chica-bot-caddy-1` if the
  production Caddy container is ever recreated).
- **2026-12-20 end of day — Q&A + final verifications documented (local `develop` only,
  NOT pushed per student instruction):** concept Q&A done (rollback = `deploy` job
  logic/flow; proxy+HTTPS simple explanation; production-safety question answered with
  live re-verification — prod healthy, 19 h uptimes, `Caddyfile` additive/backed-up/
  validated/reloaded only, caveats recorded in stage-13); public URL access confirmed
  externally (`https://repo2.<server-ip>.sslip.io/health` ok, `/` 200, cert valid).
  Full record: session-log 2026-12-20 end-of-day entry. Memory folder
  `E:\Datos\IA\CICD - Project` synced with `C:\Repo2` (46 files hash-compared, 0 drift).
  Today's commits are **not** pushed — student must explicitly ask; note a future push
  to `develop` will auto-deploy that commit's image tag via CD.
- **2026-12-20 extended close (documentation only, no infra changes, nothing pushed):**
  extended reverse-proxy Q&A documented in session-log (implicit 443 in `https://` URLs;
  full path browser → DNS → host 443 → Caddy container → `repo2-app-1:8000`; shared
  443/8000 explained via single host-socket owner + per-network namespaces and
  SNI/Host routing — not caller/destination IP; certificates as public CA-signed
  per-name identity docs with server-only private keys, selected by SNI; routing-logic
  shape; scale to ~1.000 apps = one/few published proxy containers + private backends,
  limits are resources/certs/operations/SPOF not route count; HA = replicated proxies
  on other hosts behind LB/DNS + safe config deploys; image-vs-container replication:
  only one container owns a given host's 443, parallel replicas live on other hosts).
  Final verification at documentation time: public Repo2 `/health` ok + `/` 200 +
  `ssl_verify_result=0`, production healthy, Caddy up 20 h. Next practical step:
  Phase 13 Session 2 (completed below).
- **2026-12-20 — Stage 13 Session 2 (server applied to Repo2 only; docs local on
  `develop`, NOT pushed per student instruction):** server `/opt/repo2` compose backed
  up (`docker-compose.yml.bak-20261220-stage13s2`), `json-file` log limits `10m`×`3`
  inserted under both services (diff = +10 lines only), `docker compose config -q`
  valid, both Repo2 containers force-recreated (required for the new log config and
  serving as the persistence drill): stats **8 → 8** deployments, id 8 intact,
  `docker inspect` confirms `max-size=10m max-file=3` on `repo2-app-1` + `repo2-db-1`;
  public HTTPS + production `cajachicacr.com/health` healthy after. Repo
  `docker-compose.yml` updated identically. Secrets: server `.env` re-verified
  `deploy:deploy` 600, `git ls-files` shows no tracked secret files, scopes/rotation
  documented in `docs/runbook-secrets.md` (incl. Ansible-exclusive vs CD-key warning).
  Evidence `screenshots/stage-13/session-2/00-pre-state.txt` + `01-persistence-log-limits.txt`.
- **2026-12-20 — Stage 13 Session 3 (server job installed; docs local on `develop`,
  NOT pushed per student instruction):** nightly encrypted backup cron as `deploy`
  (`15 3 * * *` → `/opt/repo2/backups/pg-backup.sh`, source `scripts/pg-backup.sh`):
  `pg_dump | gzip | openssl AES-256-CBC/pbkdf2`, passphrase provisioned to server
  `.env` (600) + workstation gitignored `.env` without ever printing it; retention
  newest 7 in `backups/daily/` (600). First manual run OK (1,632 B,
  sha256 `cb2e9c5d…`). **Restore drill:** throwaway `postgres:16` → decrypt/restore
  exit 0 → deployments=8, environments=2, id8 `brokendrill1/rollback` → container
  removed; **3.6 s** start→verified. Today's dump copied off-server to the
  workstation memory `backups/` (sha256 matched). Scheduled rclone→R2/Drive remote
  **pending student account** (no rclone/accounts existed; hook ready). Production
  healthy before/after. Procedure: `docs/runbook-backups.md`; `.gitignore` now also
  excludes `backups/`, `*.sql.gz*`, `*.dump`. Evidence `screenshots/stage-13/session-3/`.
- **2026-12-20 — pushed + promoted (student-authorized):** commit `1de8efc` (today's
  Stage 12 S3 + Stage 13 S1–S3 work, 19 files) pushed to `github` + `gitlab`
  (`develop`); local gates first (pytest 45 passed/5 skipped, flake8/black/ruff/mypy
  clean). GitHub Actions run **50643945824 success** (lint/test/security/docker/
  **deploy**; smoke-test skipped by design) → CD auto-deploy `/opt/repo2`
  `IMAGE_TAG=1de8efc4`, journal **id 9** (`github-actions`), production healthy.
  `master` fast-forwarded `b5feecd→1de8efc` and pushed to both remotes
  (`develop:master`); all refs verified at `1de8efc`, content parity diffs empty.
  This traceability commit is pushed the same way (its tag auto-deploys next).
- **2026-12-20 — Stage 14 Session 1 (server applied to Repo2 only; docs local on
  `develop`, NOT pushed — no push was authorized for this step):** `uptime-kuma`
  service added to server compose (backup `docker-compose.yml.bak-20261220-stage14s1`,
  diff = service+volume only, `config -q` valid) + repo compose; image pinned
  `louislam/uptime-kuma:2.5.13` (amd64/arm64 on Docker Hub), loopback
  `127.0.0.1:8002:3001`, volume `repo2_uptime_kuma_data`, log limits `10m`×`3`.
  Headless provisioning: `POST /setup-database` (SQLite) → socket `setup`
  (admin `admin`, password dual-stored server/workstation `.env`, never printed;
  temp `/tmp` libs removed) → monitor #1 public `/health` every 60 s (first
  heartbeat UP 476 ms) → status page `repo2` (group `Services`=[1]). Public route:
  Caddyfile backup `Caddyfile.bak-20261220-stage14s1` + validate/graceful reload →
  `status.repo2.<server-ip>.sslip.io` (LE cert verify 0); page + heartbeat API
  verified externally; production healthy throughout. Evidence
  `screenshots/stage-14/session-1/00-pre-state.txt` … `05-public-status.txt`.
- **2026-12-20 — Stage 14 Session 2 (server applied to Repo2 only; docs local on
  `develop`, NOT pushed — no push was authorized for this step):** `monitoring/`
  copied to `/opt/repo2/monitoring` (prometheus.yml, alerts.yml placeholder,
  alertmanager.yml, Grafana provisioning + 2 dashboard JSONs, README); server compose
  backed up (`docker-compose.yml.bak-20261220-stage14s2`) and 5 services + 3 volumes
  inserted (config valid); images pulled and started: `cadvisor` v0.55.1,
  `node-exporter` v1.13.1, `prometheus` v3.17.0, `alertmanager` v0.35.1, `grafana`
  13.3.3 (all amd64+arm64 verified on their registries); loopback ports 9090/9093/3000;
  log limits `10m`×`3`; named volumes `prometheus_data`, `alertmanager_data`,
  `grafana_data`. `GRAFANA_ADMIN_PASSWORD` provisioned to server+workstation `.env`
  (never printed). Verification: 4/4 Prometheus targets up, 13 real containers
  (repo2 ×8 + caja-chica-bot ×5), node queries return CPU/RAM/disk/load/uptime,
  Grafana health OK + datasource health OK + both dashboards provisioned with
  **15/15** panel queries returning data; memory headroom tuned (cadvisor limit
  256m→384m, grafana 512m→768m, only those two recreated); production
  `cajachicacr.com/health` healthy throughout; host after: ~1.6 GiB used, 2.1 GiB
  available. Evidence `screenshots/stage-14/session-2/01-metrics-stack.txt` …
  `03-panels-validation.txt`. Repo compose (same 5 services + 3 volumes) and
  `monitoring/` added to the repo tree (local `develop`, uncommitted like the rest
  of the docs — nothing pushed).
- **2026-12-20 — pushed + promoted (student-authorized):** commit `61bf503` (Phase 14
  Sessions 1–2: monitoring configs + dashboards, repo compose, README refresh, docs,
  evidence; 25 files) pushed to `github` + `gitlab` (`develop`); local gates first
  (pytest 45 passed/5 skipped, flake8/black/ruff/mypy clean). GitHub Actions run
  **50651851527 success** (lint/test/security/docker/**deploy**; smoke-test skipped by
  design) → CD auto-deploy `/opt/repo2` `IMAGE_TAG=61bf5039`, journal **id 11**
  (`github-actions`), 8 repo2 containers healthy, production healthy. `master`
  fast-forwarded `72f0454→61bf503` and pushed to both remotes (`develop:master`);
  all refs verified at `61bf503`, content parity diffs empty. This traceability
  commit is pushed the same way (its tag auto-deploys next).
- **2026-12-20 — Stage 14 Session 3 (server applied to Repo2 only; docs local on
  `develop`, NOT pushed — no push was authorized for this step):** email receiver
  adapted from Telegram by student decision; Gmail app password validated (format
  16 + SMTP `235`) and stored server `.env` (600) + server-only secret file
  `monitoring/alertmanager/smtp_password` (`deploy:nogroup` 640, gitignored) read by
  `smtp_auth_password_file`; `alertmanager.yml` → email receiver
  (`ericksuper80@gmail.com`, `send_resolved`, group_wait 10s); `alerts.yml` 4 rules;
  new `blackbox-exporter:v0.30.0` + `monitoring/blackbox/blackbox.yml` + Prometheus
  job `blackbox`; repo + server compose updated (backup
  `docker-compose.yml.bak-20261220-stage14s3`, `config -q` valid; blackbox 64m).
  Gotchas fixed: Alertmanager (user `nobody`) could not read 600 secret →
  `deploy:nogroup` 640; single-file bind mounts pinned old inode after tar copy →
  Prometheus force-recreated (promtool validated throwaway, 4 rules found); 5/5
  targets up, probe_success=1. Email channel test: amtool proof → notifications
  metric 3→5; first retried notification succeeded after the permission fix.
  **Alert drill:** stop app → firing +84.1 s → firing email +95.0 s → app healthy
  again +100.9 s → resolved +116.0 s → resolved email +154.7 s; journal intact 12;
  production healthy. Evidence `screenshots/stage-14/session-3/01..03`; ADR-0011
  addendum; `monitoring/README.md`; `runbook-secrets.md` items 10–11.
- **2026-12-20 — Stage 14 Session 4 → Phase 14 CLOSED (docs + screenshots;
  local `develop`, NOT pushed):** `docs/runbook-logs.md` created (log strategy,
  rotation, symptom table, Loki deferred); 4 real screenshots captured with headless
  Chrome (playwright-core + installed Chrome, over an SSH tunnel from WSL; tunnel
  closed afterwards) into `screenshots/stage-14/session-4/` — Grafana node overview,
  Grafana containers overview, Uptime Kuma status page (drill dip visible),
  Prometheus alert rules; containers dashboard `restart signal` panel fixed (empty
  stat → timeseries) in repo JSON and copied to `/opt/repo2/monitoring/...` (Grafana
  provider picked it up); stage-14 report + Mentor Questions reference answers;
  execution-plan Phase 14 all ticked ✅; README/AGENTS/environment/stages index
  updated; memory synced. No infrastructure change on the server in this session
  besides the dashboard JSON copy.
- **2026-12-20 — pushed + promoted (student-authorized):** commit `36cac7e` (Phase 14
  Sessions 3–4: email alerts + drill evidence, logs runbook, Phase 14 close, dashboard
  fix, screenshots, docs; 25 files) pushed to `github` + `gitlab` (`develop`); memory
  verified 0 drift first (one README sentence fixed); local gates green (pytest 45
  passed/5 skipped, flake8/black/ruff/mypy clean); staged diff free of secrets/IPs.
  GitHub Actions run **50658217616 success** (lint/test/security/docker/**deploy**) →
  CD auto-deploy `/opt/repo2` `IMAGE_TAG=36cac7e9`, journal **id 13**
  (`github-actions`); 9 repo2 containers up, production healthy. `master`
  fast-forwarded `f4578e9→36cac7e` on both remotes; six refs verified at `36cac7e`,
  parity empty. The traceability commit `071f493` was then pushed the same way
  (`develop` + `master`, both remotes): GitHub Actions run **50658971987 success**
  → CD auto-deploy `/opt/repo2` `IMAGE_TAG=071f493a`, journal **id 14**
  (`github-actions`); all six refs at `071f493`, parity empty.
- **2026-12-20 — Phase 13 pending closed (student-requested, simplest option):**
  automated off-site backup pull without new accounts — Windows Scheduled Task
  `Repo2 Offsite Backup Pull` (daily 09:00 + at logon, `StartWhenAvailable`) runs
  `wsl.exe -u root -- bash /mnt/c/Repo2/scripts/pull-backup-offsite.sh`; destination
  `E:\Datos\IA\CICD - Project\backups\` (**E: drive — backup data kept off C:**);
  sha256 checked against the server, newest 7 kept, log `offsite-pull.log`. Verified:
  direct run exit 0, Task Scheduler run `LastTaskResult=0`, next run 2026-12-21
  09:00. Phase 13 now ✅ complete (operational scope); cloud R2/Drive optional via
  `RCLONE_REMOTE` hook. Docs updated (runbook-backups, stage-13 report + reference
  answers, ADR-0018 addendum, README/AGENTS/environment/stages index, session-log);
  memory synced. Local `develop`, NOT pushed.
- **2026-12-20 — pushed + promoted (student-authorized):** commit `d1f25e3` (Phase 13
  off-site close: `scripts/pull-backup-offsite.sh`, runbook-backups, stage-13 report,
  ADR-0018 addendum, docs; 10 files) pushed to `github` + `gitlab` (`develop`); local
  gates green before commit (pytest 45 passed/5 skipped; flake8/black/ruff/mypy
  clean); staged diff free of secrets/IPs. GitHub Actions run **50660905233 success**
  (lint/test/security/docker/**deploy**) → CD auto-deploy `/opt/repo2`
  `IMAGE_TAG=d1f25e3f`, journal **id 15** (`github-actions`); 9 repo2 containers up,
  production healthy. `master` fast-forwarded `071f493→d1f25e3` on both remotes; six
  refs verified at `d1f25e3`, parity empty. The traceability commit `f76f624` was pushed
  the same way → run 50661654412 success → deploy journal **id 16** (`f76f624d`); all
  six refs at `f76f624`.
- **2026-12-20 — Stage 15 Session 1 (README v2 + repo polish; pushed, promoted, tagged,
  released):** README rewritten as portfolio v2 (real live-demo + status-page URLs
  published by student decision), MIT `LICENSE`, `CHANGELOG.md` (v1.0.0→v1.2.0),
  `nuevo.py` removed, GitHub repo renamed `proyecto1` → **`ci-cd-pipeline-labs`**
  (redirects preserved; remote URL + docs updated). Commit `b5277e0` (6 files) pushed
  to `github` (new URL) + `gitlab` develop → run **50663935754 success** → deploy
  journal **id 17** (`IMAGE_TAG=b5277e0c`); `master` fast-forwarded `f76f624→b5277e0`
  on both remotes. Annotated tag **`v1.2.0`** pushed to both remotes → tag run
  **50664638522 success** (incl. `smoke-test`; `latest` republished) → deploy journal
  **id 18** (same SHA). GitHub Releases created for **v1.0.0, v1.0.1, v1.1.0, v1.2.0**
  (v1.2.0 = latest). This traceability commit is pushed the same way (expected
  journal id 19).

---

## General Status

| Item | State |
|---|---|
| Project | ☒ In progress (route v2.2 — product-first + Phase 16 lab) |
| Plan | ☒ Defined (execution-plan v2.1 + ADR-0001…0016) |
| Product | ☒ Defined and built — Deploy Journal (ADR-0015), MVP live locally |
| Zero-cost policy | ☒ Active (ADR-0005; free stack in ADR-0009/0011) |
| Version control | ☒ Active (GitHub + GitLab mirrored; GitLab private until ADR-0014 decision) |
| Application | ✅ Deploy Journal MVP complete (FastAPI + PostgreSQL + timeline, Phase 9) |
| Code quality | ☒ Active (Ruff, Flake8, Black, MyPy, Pytest; pyproject + pinned dev-tools in Phase 9) |
| CI/CD | ☒ Active (CI/CD v2 + multi-arch buildx/QEMU; runs #156/#157/#162/#163 green; ADR-0010/0013) |
| Docker | ☒ Active (multi-arch `amd64`+`arm64` images, Compose app+PostgreSQL, 3 registries) |
| CD simulation | ☒ Active (local Compose deploy of published image + journal write-back; Watchtower retired for product stack) |
| SSH | ✅ Complete (Phase 8) |
| VPS + IaC | 🔄 In progress (Phase 10 Session 0 closed + Session 1 complete: owned Hetzner adopted in Terraform `infra/`; clean `plan`, read-only token, `prevent_destroy`; repo2 isolated stack healthy in `/opt/repo2` on `127.0.0.1:8001`) |
| Observability | ✅ Complete (Phase 14 — ADR-0011; Sessions 1–4 done 2026-12-20): Uptime Kuma + public status page; cAdvisor/node-exporter/Prometheus/Alertmanager/Grafana + blackbox-exporter with 2 dashboards; 4 alert rules + email receiver (Gmail SMTP, Telegram swapped by decision) + **alert drill** (firing email +95 s, resolved +154.7 s); `docs/runbook-logs.md`; Loki deferred; screenshots in `screenshots/stage-14/session-4/` |
| Backups | ✅ Complete (Stage 13 S3, 2026-12-20: nightly encrypted `pg_dump`, retention 7, restore drill 3.6 s; **off-site copy automated** — Windows Scheduled Task pulls the encrypted dump to the workstation E: daily 09:00 + logon, sha256-verified, retention 7, `scripts/pull-backup-offsite.sh`; cloud R2/Drive optional via ready `RCLONE_REMOTE` hook) |
| Kubernetes/GitOps lab | ⬜ Planned (Phase 16 post-core stretch — ADR-0019; Minikube → Hetzner k3s) |

---

## Phase 0 — Planning & Documentation Architecture

**Objective:** Fully define the project before continuing the technical work.

- [x] Define the general objective
- [x] Define the methodology
- [x] Define the project philosophy
- [x] Define the mentor role
- [x] Define the student role
- [x] Create the Project Specification
- [x] Create the Execution Plan
- [x] Create the Learning Roadmap
- [x] Define the documentation strategy
- [x] Define the repository structure
- [x] Decide to version from day one (see ADR-0001)
- [x] Decide to mirror GitHub + GitLab (see ADR-0002)
- [x] Decide multi-registry publishing (see ADR-0003)
- [x] Decide Docker Compose early + Watchtower for CD simulation (see ADR-0004)
- [x] Adopt the zero-cost principle (see ADR-0005)
- [x] Decide public documentation in English (see ADR-0006)
- [x] Define the daily recap & validation ritual

**Status:** ✅ COMPLETE

---

## Phase 1 — Application Development

**Objective:** Have a real application to deliver. Without software, there is no delivery pipeline.

**Estimated duration:** Completed (2–3 months, prior work)

- [x] Python fundamentals: variables, conditionals, loops, functions
- [x] Python: classes, exceptions, regex, files, modules, decorators, type hints
- [x] Create the first application (`Principal.py`)
- [x] Application runs locally without errors
- [x] Structure the code so tests can import it (`test_principal.py`)
- [x] Run the app and verify it behaves as expected

**Status:** ✅ COMPLETE

> ⚠️ The application is intentionally **small**. The project's focus is the delivery
> lifecycle. The app evolves into FastAPI in Phase 13.

---

## Phase 2 — Code Quality & Automated Testing

**Objective:** Guarantee the code is correct and consistent **before** it is published. A professional pipeline never ships broken code. Exhaustive flow coverage includes security and ignore-files.

**Estimated duration:** Completed (1 week, prior work) — exhaustive tooling (Bandit/pip-audit, .gitignore/.dockerignore/YAML) reinforced via spiral recaps from now on.

- [x] Ruff — fast linting
- [x] Flake8 — Python best practices
- [x] Black — automatic formatting
- [x] MyPy — static type checking
- [x] Pytest — unit tests
- [x] Tests written for the core functions (`suma`, `division`, `es_par`)
- [x] All quality tools pass locally before pushing
- [x] `.gitignore` / `.gitattributes` — understood (what never goes to Git)
- [x] **Bandit** (static security) — practiced 2026-09-29: `bandit -r . -x` local + `security` job in both pipelines
- [x] **pip-audit** (dependency vulnerabilities) — practiced 2026-09-29: `pip-audit -r requirements.txt` local + `security` job in both pipelines (found PYSEC-2026-1845 → pytest pinned to 9.0.3)
- [x] **`.dockerignore`** — added (2026-09-08) + explained vs `.gitignore` in Block E recaps

**Status:** ✅ COMPLETE — Bandit + pip-audit integrated into both CI pipelines (audit session 2026-09-29)

> ✅ Note: Both pipelines now run Flake8 + Black + Ruff + MyPy (lint), Pytest (test), and
> Bandit + pip-audit (security) before the `docker` job — the optional improvement recorded
> earlier is done. CI mastery (YAML deep) remains part of Block A/B recaps.

---

## Phase 3 — Version Control & Repositories

**Objective:** Version the project from day one on two platforms (multi-platform practice + redundancy).

**Estimated duration:** Completed (2 weeks, prior work)

- [x] Git basics: commits, branches, merge, push
- [x] GitHub repository created (`proyecto1`)
- [x] GitLab repository created (`repo2`)
- [x] Branch strategy: `master` (stable) + `develop` (integration)
- [x] Remotes configured on both platforms
- [x] Feature-branch practice exercised (multiple `feature*` branches merged)
- [x] Push to both remotes verified

**Status:** ✅ COMPLETE

---

## Phase 4 — CI/CD Pipelines

**Objective:** Automate validation and build. Stop doing manually what the pipeline should do.

**Estimated duration:** Completed (1–2 weeks, prior work)

- [x] Understand the difference between CI and CD
- [x] GitHub Actions workflow: `.github/workflows/ci.yml`
  - [x] Triggers: push on `develop`, pull request on `master`
  - [x] Job `lint`: Flake8 + Black + Ruff + MyPy (added 2026-09-29)
  - [x] Job `test`: Pytest
  - [x] Job `security`: Bandit + pip-audit (added 2026-09-29)
  - [x] Job `docker`: needs `lint` + `test` + `security`, builds and pushes the image with 8 char commit tag + `latest` to the 3 registries
- [x] GitLab CI pipeline: `.gitlab-ci.yml` — **validation-only since 2026-09-29 (ADR-0007)**
  - [x] Stages: `lint`, `test`, `security` (ruff/mypy + security job added 2026-09-29)
  - [x] No publish job: GitLab is the storage mirror; the single publisher is GitHub Actions
- [x] Secrets management (DOCKER_USERNAME, DOCKER_TOKEN, GITLAB_TOKEN, GITHUB_TOKEN — no cross-platform PAT needed after ADR-0007)
- [x] Pipelines run green on both platforms

**Status:** ✅ COMPLETE

> 💡 Future improvement (Phase 12): split into CI + CD stages so a green pipeline also
> deploys to the server.

---

## Phase 5 — Containerization

**Objective:** Guarantee the application runs identically anywhere. Enter Docker.

**Estimated duration:** Completed (1–2 weeks, prior work)

- [x] Understand why Docker exists (portability problem)
- [x] Write the `Dockerfile` (python:3.11-slim)
- [x] `docker build` produces an image
- [x] Understand images: layers, immutability, build context
- [x] Run the image locally and verify behavior
- [x] Understand images vs containers

**Status:** ✅ COMPLETE

---

## Phase 6 — Registries & Image Publishing

**Objective:** Give images a permanent home so any server can download them.

**Estimated duration:** Completed (1 week, prior work)

- [x] Understand why local images are not enough
- [x] Publish to **Docker Hub** (`erickdev8/mi-app:latest`)
- [x] Publish to **GHCR** (`ghcr.io/ericksuper8000-source/mi-app:latest`)
- [x] Publish to **GitLab Container Registry** (`registry.gitlab.com/ericksuper80-group/repo2:latest`)
- [x] Publish the **same image** to the three registries from a single pipeline
- [x] Registry authentication (tokens vs passwords; `--password-stdin`)
- [x] `docker pull` the image back from a registry

**Status:** ✅ COMPLETE

---

## Phase 7 — Orchestration & CD Simulation

**Objective:** Describe the desired running state with Docker Compose and simulate continuous deployment with Watchtower. Deepen exhaustive understanding of how each piece intervenes.

**Estimated duration:** Completed (1 week, prior work)

- [x] Understand Compose vs Engine (Compose decides, Engine executes)
- [x] Write `docker-compose.yml`
  - [x] Service `app` with `restart: always`
  - [x] Service `watchtower` with Docker socket access
  - [x] Watchtower poll interval configured (30 s)
- [x] Run the stack with `docker compose up`
- [x] Watchtower detects a new image and recreates the container (CD simulation)
- [x] Understand container lifecycle and restart policies
- [x] Understand why persistence will matter in Phase 13 (volumes for the DB)
- [x] Understand exhaustive flow `build → image → registry → compose → engine → watchtower` and failure modes
- [ ] **Kubernetes (conceptual in this phase)** — understand what it solves when Compose is not enough (multi-host, scheduler); hands-on practice lives in Phase 16 (ADR-0019), never before the Phase 9–14 prerequisites

**Status:** ✅ COMPLETE (core) — Kubernetes conceptual added to Block G/H spiral recaps

---

## Phase 8 — SSH & Remote Connections ✅

**Objective:** Understand what it means to connect to a remote machine. **No VPS is created yet.** Every later command must make sense, not be copy-paste.

**Estimated duration:** 1–2 sessions (completed in Session 02)

**Stage document:** [`docs/stages/stage-08-ssh-remote-connection.md`](docs/stages/stage-08-ssh-remote-connection.md)

- [x] Understand what SSH is and what problem it solves
- [x] Understand what really happens when you run `ssh usuario@servidor`
- [x] Understand how authentication works (keys: private/public)
- [x] Understand why a server normally has no graphical interface
- [x] Understand who you control and what you are controlling over SSH
- [x] (Practice only, no VPS) Generate a local key pair and inspect it
- [x] Answer the Stage 08 mentor questions in your own words
- [x] Document the stage + evidence + update state

**Status:** ✅ COMPLETE

---

## Phase 9 — Deploy Journal: Product + FastAPI + PostgreSQL + CI/CD v2 (product-first)

**Objective:** Build the **product** first (ADR-0015) and let it define the stack,
dependencies, tooling and pipeline (ADR-0016): a small deployment-history service
(FastAPI + PostgreSQL) with `/health`, tests, container and the upgraded CI/CD v2 gates.
**Nothing touches a server in this phase.**

**Estimated duration:** 6–8 sessions

**Stage document:** [`docs/stages/stage-09-deploy-journal.md`](docs/stages/stage-09-deploy-journal.md)

**Product (ADR-0015):** Deploy Journal — records every deployment (version,
environment, status, message, author) and exposes a public timeline + stats. The
pipeline writes to it; that closes the loop.

- [x] **Session 1 — data model:** PostgreSQL schema (`environments`, `deployments`) derived
      from the product requirements; init script; explain every column and index
      *(defined 2026-12-16 in `schema.sql` + ADR-0018; applied via Compose init on the
      PostgreSQL volume — Session 5, 2026-12-17)*
- [x] **Session 2 — API contract:** FastAPI with `GET /health` (checks DB),
      `GET/POST /api/deployments`, `GET /api/deployments/{id}`, `GET /api/stats`;
      Pydantic validation; `X-API-Key` on writes; `GET /` timeline page
      *(implemented 2026-12-16; verified live via Compose 2026-12-17/18; `/docs`
      screenshot 2026-12-18)*
- [x] **Session 3 — tests:** unit tests (stats/logic) + API tests with `TestClient`;
      **PostgreSQL service container in CI**; coverage ≥ 80 % on app code
      *(completed 2026-12-17: 45 passed, 5 DB tests skipped locally / run in CI,
      93,75 % coverage; `develop` `a9c11d6` merged into `master` `81cf890`)*
- [x] **Session 4 — stack & tooling derivation:** `requirements.txt` (runtime) vs
      `requirements-dev.txt` (pinned); `pyproject.toml` harmonizing Black 88 /
      Flake8 88 + E203,W503 / Ruff / MyPy; type hints
      *(implemented 2026-12-16 in `requirements.txt`, `requirements-dev.txt`,
      `pyproject.toml`, `.flake8`, `.env.example`; deps installed and
      black/flake8/ruff/mypy pass)*
- [x] **Session 5 — container & local stack:** Dockerfile v2 (non-root, HEALTHCHECK,
      EXPOSE 8000, pinned digest); compose with app + PostgreSQL (named volume,
      `.env.example`); `docker compose up -d` → both services healthy and
      `curl /health` → 200 (2026-12-17)
- [x] **Session 6 — CI/CD v2 (ADR-0013):** docker job gated to push/tags; smoke-test
      job (run image + curl `/health`); pip cache, `permissions:`, `concurrency`,
      `timeout-minutes`; Trivy, Dependabot, gitleaks, pre-commit
      *(completed 2026-12-18: runs #156 develop + #157 tag `v1.0.1` green; merged
      to `master` `53fb9bd`; annotated tag `v1.0.1` pushed to both remotes)*
- [x] **Session 7 — multi-arch & publish:** buildx `linux/amd64,linux/arm64`;
      `docker manifest inspect`; push to the 3 registries from a tag
      *(completed 2026-12-18: runs #162 develop + #163 tag `v1.1.0` green; manifest
      `sha256:235effa4…` has `amd64` + `arm64`; merged to `master` `e0374c6`;
      annotated tag `v1.1.0` pushed to both remotes)*
- [x] **Session 8 — product demo evidence:** timeline page renders recorded
      deployments; screenshots/video of API + page
      *(completed 2026-12-18: published `e0374c6c` pulled + run via Compose,
      `/health` 200, `POST /api/deployments` → 201 id 2, timeline + `/docs`
      screenshots + API/manifest/CI logs in `screenshots/stage-09/session-8/`;
      Mentor Questions reference answers in the stage document)*
- [x] Document + evidence + update state

**Status:** ✅ COMPLETE (2026-12-18)

---

## Phase 10 — VPS Provisioning with Terraform + cloud-init (sized from the product)

**Objective:** Create the first real server **from code** — now that the final stack
(Deploy Journal + PostgreSQL + Nginx + monitoring, ADR-0015/0011) is known, size it correctly.
Manual console clicks are replaced by `terraform plan/apply` (ADR-0009).

**Estimated duration:** 3–4 sessions

**Stage document:** [`docs/stages/stage-10-vps-provisioning.md`](docs/stages/stage-10-vps-provisioning.md)

**Provider decision gate (Session 0, ADR-0009 + ADR-0005):**
- **Default:** Oracle Cloud Always Free (A1.Flex ARM, free forever). ⚠️ Oracle asks for a
  credit card for identity verification — **no charge**, but a card is required.
- **If a Hetzner VPS is already owned:** prefer it (no incremental cost, simpler
  Terraform provider). Record the decision in the session log.
- **✅ Resolved 2026-12-19:** owned Hetzner chosen — CX23, 2 vCPU / 4 GB RAM / 40 GB
  disk, `x86_64`, Ubuntu 26.04.1 LTS, one node, production bot already hosted. No
  incremental cost. Oracle remains the fallback. Read-only preflight and `/opt/repo2`
  isolation recorded in the stage document; evidence in
  `screenshots/stage-10/session-0/01-hetzner-preflight.txt`.

**SSH key strategy (decided in Stage 08):** third separate key pair `id_ed25519_vps`
for a new provider; the **owned Hetzner server** is reached with the existing
`C:\Users\XPC\.ssh\id_ed25519` key (verified 2026-12-19).

- [x] **Session 0 — provider decision (2026-12-19):** owned Hetzner chosen and verified;
      no billable resource created.
- [x] **Session 0 — Terraform theory (2026-12-19):** ADR-0009/0005/0016 read in full;
      CLI verified (`terraform -version` → v1.17.2 at `E:\Datos\tools\terraform\`);
      provider / resource / state / plan / apply / destroy explained (session-log).
- [x] **Session 0 — `infra/` adoption (2026-12-19):** provider + resource +
      `prevent_destroy` + `import` done; `plan` = `No changes` (evidence in
      `screenshots/stage-10/session-0/02-terraform-adopt.txt`).
- [x] **Session 0 — close-out (2026-12-19):** Read-only token rejects writes
      (`DELETE` → 403 `forbidden`, `GET` → 200; evidence 03). Student **deferred** the six
      comprehension answers until the project is finished (decision 2026-12-19).
- [x] **Session 1 — account & limits (2026-12-19, owned Hetzner):** no new account —
      project `caja-chica-bot`; 1 server CX23 #165029892 in `fsn1`; $6.49/month already
      paid (pre-existing); no new billable resource; Read-only token blocks writes.
- [x] **Session 1 — cost alert (2026-12-19):** Hetzner per-project email cost alert set
      in Console → Usage (`console.hetzner.com/usage`; notification, not a hard cap);
      evidence `screenshots/stage-10/session-1/01-hetzner-usage-cost-alert.png`.
      → **Session 1 complete.**
- [x] **Repo2 isolated stack in `/opt/repo2` (owned-server path, 2026-12-19):** Compose
      project `repo2` (own network `repo2_default`, own volume `repo2_postgres_data`,
      `.env` 600 with fresh secrets); `erickdev8/mi-app:59bb6ca2` + `postgres:16` healthy;
      only `127.0.0.1:8001:8000`; `/health` ok; POST with key → 201 (journal ids 1–2), no
      key → 401; public `IP:8001` unreachable, SSH tunnel 200; production untouched.
      Evidence: `screenshots/stage-10/session-2/01-repo2-isolated-compose.txt` and
      `02-repo2-redeploy-59bb6ca.txt` (push develop/master + redeploy `59bb6ca2`).
- [ ] Generate VPS key pair `id_ed25519_vps`; add to `~/.ssh/config` as `mi-vps` — only
      for a *new* provider; owned server uses existing `id_ed25519` (not needed now)
- [x] **Session 2 — `infra/` module (owned-server path, 2026-12-19):** provider + instance
      done by adoption (`infra/`, ID 165029892, `import`, `plan` = `No changes`); network,
      firewall and cloud-init belong to the pre-existing production server — not modified.
- [x] **Session 3 — first contact (read-only, 2026-12-19):** preflight evidence 01
      (`hostname`, `uname -m`, `/etc/os-release`, `nproc`, `free -h`, `df -h`, `ss -tlnp`,
      `docker ps`, `curl /health`).
- [ ] **NOT on the owned server — reproducibility drill:** `terraform destroy` +
      `terraform apply` is blocked by `prevent_destroy = true` and forbidden here (would
      delete the VM hosting `caja-chica-bot`); isolated lab / Oracle fallback only.
- [ ] Document + evidence + update state

**Status:** 🔄 In progress — Session 0 closed, Session 1 complete and Repo2 isolated
stack deployed + redeployed 2026-12-19 (owned Hetzner adopted in Terraform; Read-only
token rejects writes; quotas + Hetzner Usage cost alert; `/opt/repo2` project `repo2`
healthy on `127.0.0.1:8001`, image `59bb6ca2`, journal ids 1–2, production untouched).
Stage 11 complete (operational scope, 2026-12-19) → next: Stage 12 — CD over SSH.

---

## Phase 11 — Linux Server Administration + Ansible (route v2)

**Objective:** Administer the VPS like a professional — with a **reproducible
bootstrap**: everything done manually first, then encoded once in an idempotent Ansible
playbook (ADR-0009).

**Estimated duration:** 5–7 sessions

**Stage document:** [`docs/stages/stage-11-linux-admin-ansible.md`](docs/stages/stage-11-linux-admin-ansible.md)

- [x] **Session 1 — read-only Linux baseline (owned-server adaptation, 2026-12-19):**
      inventory over SSH with **no changes** saved in
      `screenshots/stage-11/session-1/01-linux-baseline.txt`: Ubuntu 26.04.1 LTS /
      kernel `7.0.0-30-generic`, up 102 days, **reboot-required marker**; 3.7 GiB RAM,
      **swap 0**, 25G disk free; **only root user** (password locked), no `app` user,
      sudo group empty; `unattended-upgrades` installed, **enabled + active**; SSH
      `permitrootlogin prohibit-password` but **`passwordauthentication yes`** (gap),
      `kbdinteractiveauthentication no`, 1 ed25519 key; **`ufw` inactive**, iptables
      INPUT ACCEPT, nftables Docker NAT (80/443→Caddy, 127.0.0.1:8001→repo2);
      Docker 29.8.0 / Compose v5.5.1 from **apt `docker-ce`** (not snap);
      `caja-chica-bot running(5)` + `repo2 running(2)` healthy; unit
      `cloud-init-hotplugd.service` failed (pre-existing).
- [x] **Session 2 — safe hardening applied with Ansible (owned-server adaptation,
      2026-12-19):** `ansible/` created (`ansible.cfg`, `inventory.ini` host alias
      `mi-vps`, `site.yml`, `README.md`, `files/deploy_authorized_key.pub`); control node
      WSL Ubuntu 24.04 (`ansible-core 2.16.3`); dry-run `changed=5 failed=0`; apply
      `ok=18 changed=12`; **run 2 `changed=0`** (idempotent). Verified: `deploy` user (uid
      1000, docker group, key-only, SSH login works), 2 GB `/swapfile` active + fstab,
      `sshd -T` → `passwordauthentication no` (keys only; root `prohibit-password`),
      fail2ban active + sshd jail (2 banned); Repo2 + production healthy. Evidence:
      `screenshots/stage-11/session-2/01-ansible-hardening.txt`.
- [x] **UFW + reboot window (2026-12-19):** UFW active (`default deny incoming`, allow
      outgoing, allow 22/80/443 v4+v6; `changed=4`, run 2 `changed=0`); reboot 13:19:52 →
      reconnect 13:20:52 (~60 s) → all 7 containers healthy, Repo2 + production ok,
      UFW/swap/fail2ban persisted, `reboot-required` cleared. Root login kept
      `prohibit-password` (not disabled). Evidence:
      `screenshots/stage-11/session-2/02-ufw-and-reboot.txt`.
- [ ] Update/upgrade the system; understand what `apt` does (no manual `apt upgrade` run;
      reboot cleared `reboot-required`; explanation deferred)
- [x] Users, groups, permissions: `deploy` user created (docker group, key-only, no sudo);
      filesystem tour / FHS still pending
- [x] Firewall (UFW): only 22/80/443 open ✓; fail2ban basics done ✓
- [x] SSH hardening: password login disabled (keys only), verified; root login kept
      `prohibit-password` (recommended; disabling root login needs `deploy` sudo first)
- [x] Docker Engine already installed from official apt repo (`docker-ce-cli`, not snap)
      + Compose plugin — observed 2026-12-19
- [x] `ansible/site.yml` covers the approved scope (user, swap, ssh, fail2ban, **ufw**);
      not included: apt upgrade, root-login-off, Docker install (not needed); run twice
      → `changed=0` ✓
- [x] Evidence: playbook output (check + apply runs) + before (baseline) / after state ✓
- [x] Document + evidence + update state (2026-12-19)

**Status:** ✅ **Complete (operational scope, 2026-12-19)** — Session 1 baseline,
Session 2 safe hardening via Ansible (deploy user, swap, SSH keys-only, fail2ban, UFW;
idempotent `changed=0`) and reboot window done; all persisted. Deferred: Mentor
Questions/comprehension; fresh-server destroy/recreate drill (not on owned production).
Next: Stage 12 — CD over SSH.

---

## Phase 12 — Deployment: immutable tag, CD over SSH, rollback

**Objective:** The pipeline delivers to the server — with a verified artifact, a
post-deploy healthcheck, and a proven way back (ADR-0013).

**Estimated duration:** 2–3 sessions

**Stage document:** [`docs/stages/stage-12-deployment-cd-rollback.md`](docs/stages/stage-12-deployment-cd-rollback.md)

- [x] Server holds the compose file in `/opt/repo2` (owned-server adaptation: isolated
      project `repo2`, owned by `deploy`, no re-clone needed)
- [x] `.env` on the server (chmod 600, owner `deploy`); secrets never in Git
- [x] Deploy with the **immutable SHA tag** (never `:latest` in prod); compose pins the tag
- [x] CD job in `.github/workflows/ci.yml` (`deploy`): SSH as `deploy` with a
      dedicated deploy key, `pull app && up -d`, healthcheck, journal record, rollback on
      failure; push-only (develop/tags, never PRs) — validated + ran for real 2026-12-19
- [x] Deploy key + server host/user stored as GitHub repo secrets (`DEPLOY_HOST`,
      `DEPLOY_USER`, `DEPLOY_SSH_KEY`) — 2026-12-19 (values never printed)
- [x] Simulated deploy with the CD key (`0b62cf5b`): healthy, journal id 4 — evidence
      `screenshots/stage-12/session-1/01-cd-ssh-setup.txt`
- [x] **First real pipeline deploy via `git push` to `develop`:** run **#179** (e50f0e8d)
      = success incl. `deploy` job → `/opt/repo2` `IMAGE_TAG=e50f0e8d`, `repo2-app-1`
      healthy, journal **id 5** (`github-actions`); evidence
      `screenshots/stage-12/session-1/02-first-auto-deploy.txt`
- [x] **Second auto-deploy (repeatability):** push `ad354e1` → run **#180** (ad354e14) =
      success incl. `deploy` → `/opt/repo2` `ad354e14`, journal **id 6**; every push to
      `develop` auto-deploys its own image tag
- [x] **Rollback runbook + one practiced drill:** broken tag `brokendrill1` →
      healthcheck failed (38.6 s) → previous tag `b5feecd5` redeployed → `/health`
      200; **recorded recovery time 54.8 s**, journal id 8 (`rollback`); runbook
      `docs/runbook-rollback.md` (Session 3, 2026-12-20)
- [x] Reboot drill: server restarts → app + db come back — done in Stage 11 close-out
      2026-12-19 (all 7 containers back/healthy; `screenshots/stage-11/session-2/02-ufw-and-reboot.txt`)
- [x] curl the public address → `/health` responds — done over HTTPS in Phase 13
      Session 1 (2026-12-20): `https://repo2.<server-ip>.sslip.io/health` → ok
- [x] Evidence: deploy log, healthcheck output, rollback timings
      (`screenshots/stage-12/session-3/01-rollback-drill.txt`)
- [x] Document + evidence + update state (2026-12-19, in progress)

**Status:** ✅ Core complete — Session 1 CD over SSH **validated end-to-end
(2026-12-19)** (run #179 → `e50f0e8d` id 5; run #180 → `ad354e14` id 6; `b5feecd5`
id 7) and **Session 3 rollback drill + runbook (2026-12-20)**: recovery **54.8 s**,
journal id 8. Remaining: public-IP `/health` (arrives with HTTPS, Phase 13).
Next: Phase 13.

---

## Phase 13 — Production Hardening: Nginx, HTTPS, persistence, backups

**Objective:** Move from "it runs" to "it runs like production" — on the **final** app
(ADR-0008).

**Estimated duration:** 5–7 sessions

**Stage document:** [`docs/stages/stage-13-hardening-https-backups.md`](docs/stages/stage-13-hardening-https-backups.md)

- [x] Reverse proxy: app bound to loopback (`127.0.0.1:8001` on the owned server);
      only 80/443 exposed — existing production Caddy reused with a new site block
      (`repo2.<server-ip>.sslip.io → repo2-app-1:8000` over shared network
      `repo2_default`; backup + `caddy validate` + graceful reload, 2026-12-20)
- [x] Domain: **free** hostname via sslip.io (zero-cost rule; IP kept out of repo) +
      Let's Encrypt certificate with Caddy-managed auto-renewal; verified by
      openssl (`Verify return code: 0`) and external curl — Session 1 complete;
      evidence `screenshots/stage-13/session-1/01-reverse-proxy-https.txt`
- [x] Persistence: named volume `repo2_postgres_data` proven by force-recreate
      (8 deployments intact); log rotation limits `json-file` `10m`×`3` on both
      Repo2 services (Session 2, 2026-12-20)
- [x] Secrets: `.env` chmod 600 re-verified (`deploy:deploy`); token scopes +
      rotation documented in `docs/runbook-secrets.md` (ADR-0013)
- [x] Backups done in Session 3 (2026-12-20): daily encrypted `pg_dump` cron 03:15
      with retention 7 + **restore drill (3.6 s, verified)**; **off-site copy
      automated** (student choice: simplest zero-account option) — Windows Scheduled
      Task `Repo2 Offsite Backup Pull` (daily 09:00 + at logon, catch-up) runs
      `scripts/pull-backup-offsite.sh` → pulls the newest encrypted dump to
      `E:\Datos\IA\CICD - Project\backups\` (disk E:, not C:), sha256 verified against
      the server, retention 7, log `offsite-pull.log`; verified 2026-12-20
      (`LastTaskResult=0`). Cloud R2/Drive remains optional via the ready
      `RCLONE_REMOTE` hook in `scripts/pg-backup.sh`
- [x] Watchtower stays a local CD simulation only; production redeploys are
      pipeline-driven (ADR-0013) — Watchtower retired for the product stack; CD
      only via the pipeline (verified in Phases 12–14)
- [x] Document + evidence + update state (2026-12-20, Sessions 1–3 documented +
      evidence; memory synced)

**Status:** ✅ **COMPLETE (operational scope, 2026-12-20)** — Sessions 1–3 done:
HTTPS via shared Caddy; persistence/logs/secrets; nightly encrypted backups +
restore drill 3.6 s; off-site copy automated (Scheduled Task → workstation E:,
sha-verified, daily + logon). Cloud R2/Drive optional via `RCLONE_REMOTE` hook.
Phase 14 complete; next: Phase 15.

---

## Phase 14 — Observability & Alerting (ADR-0011)

**Objective:** Prove the system is watched: metrics, dashboards, and a real alert that
reaches the student's phone.

**Estimated duration:** 4–5 sessions

**Stage document:** [`docs/stages/stage-14-observability-alerting.md`](docs/stages/stage-14-observability-alerting.md)

- [x] Uptime Kuma: checks on `/health` every 60 s; public status page
      (`status.repo2.<server-ip>.sslip.io/status/repo2`) — Session 1, 2026-12-20
- [x] cAdvisor + node-exporter + Prometheus + Alertmanager (containers, ARM images
      verified per ADR-0010) — Session 2, 2026-12-20: pinned `cadvisor:v0.55.1`,
      `node-exporter:v1.13.1`, `prometheus:v3.17.0`, `alertmanager:v0.35.1`;
      4/4 scrape jobs up; loopback-only host ports; 7 d / 512 MB retention
- [x] Grafana dashboards (node + containers) — versioned in `monitoring/` — Grafana
      `13.3.3` provisioned (datasource uid `prometheus` + dashboards `repo2-node`
      7 panels, `repo2-containers` 5 panels; 15/15 panel queries return data)
- [x] Alerts → **email (Gmail SMTP)** — channel swapped from Telegram by student
      decision (ADR-0011 addendum, zero cost kept): app down (`Repo2AppDown` via
      `blackbox-exporter` probe of `/health`), disk > 80 % (`Repo2DiskHigh`),
      CPU > 90 % (`Repo2CpuHigh`), container restart loop
      (`Repo2ContainerRestartLoop`) — Session 3, 2026-12-20
- [x] **Alert drill:** stop the app → alert email delivered → evidence logged —
      Session 3, 2026-12-20: `docker stop repo2-app-1` → firing +84.1 s → email
      +95.0 s → healthy again +100.9 s → resolved +116.0 s → resolved email
      +154.7 s (`screenshots/stage-14/session-3/03-alert-drill.txt`)
- [x] Log strategy documented (where to look for what); Loki deferred (ADR-0011) —
      Session 4, 2026-12-20: `docs/runbook-logs.md` (symptom → first place → next,
      safe read-only commands, rotation/retention, Loki stretch goal)
- [x] Dashboard + alert screenshots as portfolio evidence — Session 4, 2026-12-20:
      `screenshots/stage-14/session-4/01-grafana-node-overview.png`,
      `02-grafana-containers-overview.png`, `03-status-page.png`,
      `04-prometheus-alert-rules.png` (+ alert drill timeline in `session-3/03`)
- [x] Document + evidence + update state

**Status:** ✅ **COMPLETE (2026-12-20)** — Sessions 1–4 done: Uptime Kuma + public
status page; metrics stack + Grafana dashboards versioned in `monitoring/`; 4 alert
rules + blackbox probe + email receiver + alert drill (firing email +95 s, resolved
+154.7 s); logs runbook + Loki deferred; dashboard/status/rules screenshots; report +
Mentor Questions reference answers. Next: Phase 15 — portfolio & interview packaging.

---

## Phase 15 — Portfolio & Interview (ADR-0014)

**Objective:** Turn the work into a public, curated, demo-able story a stranger can
understand in 5 minutes — and that the student can defend.

**Estimated duration:** 2–3 sessions

**Stage document:** [`docs/stages/stage-15-portfolio-packaging.md`](docs/stages/stage-15-portfolio-packaging.md)

- [x] **Public README v2:** one-liner, mermaid architecture diagram, stack, quickstart,
      operations (deploy/rollback/backup/monitoring), demo link, CI badges — Session 1,
      2026-12-20: badges (CI master, release, license), quickstart with local
      placeholder for the Alertmanager secret file, real demo + status page URLs
      published by student decision, repository layout, docs links
- [x] `LICENSE` (MIT), `CHANGELOG.md`, git tags + GitHub Releases (semantic versions) —
      Session 1: MIT (© 2026 Erick Perez), Keep a Changelog v1.0.0→v1.2.0, annotated
      tag `v1.2.0` on master (`b5277e0`) + GitHub Releases for v1.0.0, v1.0.1, v1.1.0,
      v1.2.0 (latest); tag run 50664638522 green incl. smoke-test
- [ ] **Curation (ADR-0014):** move internal AI docs out of the public repo; resolve
      the GitLab public/private decision — **partly done in Session 1:** `nuevo.py`
      removed, repo renamed `ci-cd-pipeline-labs` (redirects preserved); remaining for
      Session 2
- [ ] Real evidence: screenshots/GIF/video (pipeline green, registries, `terraform
      plan`, HTTPS, dashboards, alert received, restore drill)
- [ ] Final architecture diagram + 5-minute walkthrough video
- [ ] Interview rehearsal: every ADR question + learning-roadmap competencies
- [ ] Kubernetes lab evidence scheduled as **Phase 16** (ADR-0019) and folded
      into the final portfolio update there — not done inside this phase
- [ ] Final portfolio review with the mentor (rival pass)

**Status:** 🔄 In progress — **Session 1 complete 2026-12-20** (README v2, MIT
LICENSE, CHANGELOG, tags + GitHub Releases v1.0.0–v1.2.0, `nuevo.py` removed, repo
renamed `ci-cd-pipeline-labs`). Next: Session 2 — curation (ADR-0014).

---

## Phase 16 — Kubernetes/GitOps Lab: Minikube → Hetzner k3s (post-core, ADR-0019)

**Objective:** Practice production-grade orchestration on the same Deploy
Journal — declarative manifests, Helm, ArgoCD GitOps (Application +
ApplicationSet), Ingress/load balancing, probes/HPA/PDB/anti-affinity, and
**timed failure drills** (pod/service loss, node drain/delete, bad rollout) —
first in multi-node Minikube, then replicated from the same Git source to
k3s on the owned Hetzner server. Compose (Phases 9–15) stays production
unless measured criteria earn promotion (ADR-0019).

**Estimated duration:** 8–10 sessions (heavy-infrastructure days)

**Stage document:** [`docs/stages/stage-16-kubernetes-gitops-lab.md`](docs/stages/stage-16-kubernetes-gitops-lab.md)

**HA honesty gate (applies to every claim in this phase):** inter-server HA
and "move production between servers" are real only with ≥2 schedulable
nodes with capacity. Minikube multi-node simulates node loss for free. On
Hetzner with exactly one node, the drills are single-node service
resilience; anything else is labelled simulation. Extra servers = explicit
pre-approval (ADR-0005), never silent spend.

- [ ] **Session 0 — gate:** branch `feature/k8s-gitops-lab` from `develop`;
      inventory PC (RAM/CPU/Docker resources) + tools pinned (Minikube,
      kubectl, Helm); Hetzner inventory (specs/arch/OS/existing services/
      node count); record real-vs-simulated HA outcome; $0 confirmed
- [ ] **Session 1 — Minikube multi-node:** dedicated profile (control-plane +
      ≥2 workers), namespaces, metrics-server; scheduler/worker concepts
- [ ] **Session 2 — workload:** Deployment (≥3 replicas, probes, resources,
      non-root, immutable image tag), Service balancing evidence, ConfigMap/
      Secret handling (dummies in Git only), rolling update/rollback, HPA
- [ ] **Session 3 — data lab:** single-instance PostgreSQL (StatefulSet/PVC)
      + schema init; `pg_dump`/restore drill inside the cluster (timed);
      operator (CloudNativePG) evaluated with resource evidence
- [ ] **Session 4 — Ingress:** ingress-nginx routing + TLS lab evidence;
      request distribution across replicas observed
- [ ] **Session 5 — Helm:** chart + per-environment values (local/prod),
      lint/template, install/upgrade/rollback by chart version
- [ ] **Session 6 — GitOps:** ArgoCD Application (pinned) sync/self-heal;
      drift drills (delete pod/service, edit Config) with timings
- [ ] **Session 7 — ApplicationSet + resilience drills:** one template →
      local Application (prod generator inert until Hetzner exists);
      PDB/anti-affinity spread; timed drills incl. cordon/drain and
      worker-node deletion; baseline vs Compose table
- [ ] **Session 8 — Hetzner k3s replication:** hardened install (existing
      services untouched, API never public), same ApplicationSet/chart,
      cert-manager TLS on the Phase 13 free hostname, secrets injected
      outside Git
- [ ] **Session 9 — inter-server practice + promotion decision:** ≥2 real
      nodes → drain/shutdown a node under traffic (timed); 1 node →
      Compose↔k3s migration rehearsal + Minikube node-loss mirror,
      labelled simulation. Apply ADR-0019 criteria; $0 cost audit
- [ ] Document + evidence + final portfolio update (Phase 15 refresh)

**Status:** ⬜ Pending (starts only after Phases 9–14 complete)

---

## Priority Action List (audit 2026-10-29)

The audit's 15 actions (mapped to their phase; each closes one documented
finding C1–C12), plus action 16 (student-requested Phase 16 lab, added by
ADR-0019 — not an audit finding).

| # | Action | Phase | Acceptance criterion |
|---|---|---|---|
| 1 | Multi-arch builds (buildx amd64+arm64) | 9 | `docker manifest inspect` shows both platforms (C1) |
| 2 | Gate docker job to push/tags; `:latest` only from releases | 9 | A PR publishes nothing (C2) |
| 3 | `pyproject.toml` with Black/Flake8/Ruff/MyPy coherent (88) | 9 | All four green with the same config (C4) |
| 4 | `requirements-dev.txt` pinned + pip-audit | 9 | Reproducible CI; fails on new CVE (C5) |
| 5 | Deploy Journal API + `/health` + API tests + smoke test | 9 | CI runs the image and curls 200 (C3, C9) |
| 6 | Terraform + cloud-init for the VPS | 10 | `terraform apply` creates the server from zero |
| 7 | Ansible playbook (idempotent bootstrap) | 11 | Two consecutive runs change nothing |
| 8 | CD over SSH: immutable tag + healthcheck + rollback | 12 | Rollback to previous tag in < 1 min, drilled |
| 9 | Nginx + free domain + HTTPS (auto-renew) | 13 | `curl https://…` valid certificate |
| 10 | Backups + restore drill | 13 | DB restored on a clean environment, evidenced |
| 11 | Observability + Telegram alert drill | 14 | Killing the app triggers a phone alert |
| 12 | Trivy + Dependabot + gitleaks + pre-commit | 9 | PR with CVE/secret fails (C11) |
| 13 | Public README v2 + diagram + demo + LICENSE + tags | 15 | A stranger runs the project in 5 min (C6) |
| 14 | Curation: internal docs out of public repo; remove `nuevo.py`; rename repo | 15 | Public repo reads like a product (C8, C12) |
| 15 | Secrets scopes/rotation documented; memory↔repo drift closed | 9/12 | Repo is the single source of truth (C7, C11) |
| 16 | Kubernetes/GitOps lab: Minikube multi-node → Hetzner k3s, timed failure drills (ADR-0019) | 16 | Pod/service/node-loss drills timed with failure counts; promotion decision measured vs Compose; HA labelled real vs simulated by node inventory |

---

## Timeline (route v2.2 — 5 sessions/week, ~2 h each + weekly consolidation)

| Phase | Topic | Sessions |
|---|---|---|
| 0–8 | Planning → SSH (completed) | ✅ prior work |
| 9 | Deploy Journal: product + FastAPI + PostgreSQL + CI/CD v2 | 6–8 |
| 10 | VPS Provisioning with Terraform + cloud-init | 3–4 |
| 11 | Linux administration + Ansible | 5–7 |
| 12 | Deployment: immutable tag, CD, rollback | 2–3 |
| 13 | Hardening: Nginx, HTTPS, backups | 5–7 |
| 14 | Observability & alerting | 4–5 |
| 15 | Portfolio & interview | 2–3 |
| 16 | Kubernetes/GitOps lab (Minikube multinode → Hetzner k3s, failure drills) | 8–10 |

> Total remaining ~ 35–48 sessions ~ 7–10 weeks at 5 sessions/week (Phase 16 is
> post-core stretch). Cadence may be adjusted; understanding is the only fixed
> requirement. Do not compress by skipping review or documentation.

---

## Session Workflow — v4 (Review + Practice + Documentation)

**Standard day: 2 hours. Heavy infrastructure day: 2.5 hours maximum. Five days/week,
plus one 45–60 minute weekly consolidation.**

| Block | Standard | Heavy |
|---|---|---|
| Open + objective | 5 min | 5 min |
| Interactive review | 30 min (3–5 concepts, cap 40) | 35 min |
| Practical work | 70 min | 90 min |
| Documentation + close | 15 min | 20 min |

**Block 1 — interactive review (3–5 concepts):**

1. **No general journey summary.** Start with the first concept in the queue.
2. Queue priority: fragile yesterday → new yesterday → today's dependencies → one older
   concept from the rotation map.
3. For **each concept**, use the v3 cycle (`AGENTS.md`):
   - canonical explanation + concrete example + analogy
   - explicit connection to previous concepts
   - *"¿Todo claro o necesitas otra explicación? ¿Preguntas?"* → wait
   - one verification question (purpose + connection + failure mode); evaluate as
     **solid / partial / fragile**
   - partial → reinforce the gap and rephrase; fragile → re-teach with another analogy,
     add to tomorrow's queue
4. **Hard cap 40 minutes.** If a concept remains fragile, reduce today's practical scope;
   do not let review consume the whole session.
5. Log each concept in `session-log.md` (explanation, connection, question, answer, verdict).

**Block 2 — practical work (one objective):**

6. Choose **one** unchecked item from the active stage and state the objective, why, expected
   evidence and safe stopping point (5 min).
7. The student executes; the mentor guides with questions/hints. No full solutions.
8. If blocked >10–15 min: hint; if still blocked: document and close at a safe point.
9. Evidence: command + output, screenshot, or diff. No evidence = not done.

**Block 3 — documentation & close:**

10. Fill the stage report and save evidence in `screenshots/stage-NN/`.
11. Append a session-log entry with: concepts reviewed + verdicts, what was done, what was
    learned, what was confusing, commands/decisions, and tomorrow's review queue (3–5).
12. Tick checkboxes, update **Current Status**, write an ADR if a real decision was made.
13. Sync memory folder ↔ `C:\Repo2`. **Commit/push only if the student explicitly asks.**
14. Close with one thing the student can explain and one doubt; unresolved items go first
    tomorrow. Define the exact next objective.

---

## Related Documents

- [`AGENTS.md`](../AGENTS.md) — AI operating manual & Definition of Done
- [`project-specification.md`](project-specification.md) — vision and scope
- [`mentor-constitution.md`](mentor-constitution.md) — mentoring principles
- [`learning-roadmap.md`](learning-roadmap.md) — competency map
- [`session-log.md`](session-log.md) — daily diary
- [`environment.md`](environment.md) — local environment preparation
