# SESSION LOG

## Daily Diary — reverse chronological order

**Project:** CI/CD Pipeline Labs

---

## How to Write an Entry

Append every entry at the **top** of this file (under this header). One entry per session.
Keep it honest and specific: this log is the **permanent memory** that any AI (and you)
uses to resume work instantly. The mentor reviews the latest entry at the start of every
session and consults the per-concept question bank to avoid exact duplication.

### Template — v4 (2026-10-21 — current)

A session has three blocks: **review (3–5 concepts) → practice (one objective) → documentation**.
Use the v3 concept cycle inside the review: one concept per row, canonical explanation +
example/analogy, explicit connection, "todo claro" gate, one verification question, verdict
(solid/partial/fragile). **No general summary and no full delivery-story dump.** Log what was
built, what was learned, what was confusing, tomorrow's review queue, and actual timings.
Commit/push only if the student explicitly asks. See the Session 06 entry (2026-10-21) for
the canonical concept explanations; Session 07 for the v4 process definition.

### Template — v2 (historical, superseded by v3)

```markdown
## YYYY-MM-DD — Session NN

**Phase / Stage:** Phase X — <phase name> · Stage NN — <stage title>

**Daily recap (start of day) — per-topic log (1–2 blocks, spiral repetition):**

> General journey summary given: <1 sentence — where we started → where we are>

| # | Block/Topic | Summary + Analogy given by mentor | Comprehension check | Evaluation Qs (varied, 1 at a time) + Your answers + Verdict | Your Qs for this topic | Topic verdict |
|---|---|---|---|---|---|---|
| 1 | Block B — Ruff vs Flake8 vs Black | "Ruff=fast guard, Flake8=style police, Black=formatter..." | ¿Entendido? → Asimilado ✅ (or Needed re-explanation → re-explained with X) | Q1: ¿Por qué Black usa --check en CI? → "para no modificar..." → ✅ correct / Q2: ... → ⚠️ gap → rephrased Q2b → ✅ | "¿y Bandit?" → explained: scans secrets... | ✅ |
| 2 | Block E — .dockerignore vs .gitignore | ".gitignore=qué no va a Git, .dockerignore=qué no va al contexto de build..." | Asimilado ✅ | Q1: ¿Qué pasa si .venv va a la imagen? → ... → ✅ | None | ✅ |

**Recap meta:** Topics repeated intentionally for retention; exact question repeated only if flagged `refuerzo útil ⏰`. All Qs above added to permanent bank.
**Recap timing:** 12 min — Blocks B,E (or Actual duration)

**Work session (today's build — feeds future recaps):**
- **What we built / did:** <stage checklist items, commands with why>
- **Concepts newly learned / deepened:** <tool purpose + how it intervenes in flow + failure mode>
- **Commands / tools used:** <command> — why (e.g., `docker build` — creates immutable layers)
- **Decisions made:** <ADR link if any>
- **Errors encountered:** <error> → <hypothesis> → <investigation> → <resolution>
- **Evidence:** screenshots/stage-NN/...

**Questions still open (for next recap rotation):**
- <question> (if none, write "None")

**Next session (target):**
- **Recap next:** <next blocks in rotation, e.g., Block F (registries) + Block C (Git) — with varied Qs, no exact repeat>
- **Work next:** <exact next checkbox, e.g., Phase 9 — generate id_ed25519_vps>

**Question bank update:** Added Qs: [list Q ids / hashes] — Last exact repeat: <none / Q X flagged refuerzo útil>

**Commit / push:** `docs(stage-08): ...` — pushed to GitHub ✅ GitLab ✅
```

**Rules for the log (v4):**
- **3–5 concepts per session** (hard cap 40 min), not the whole map. Never log a general
  summary dump; log **concept by concept**.
- One row/step per concept: explanation/analogy, connection, comprehension check, student's
  questions, **one verification Q&A**, and verdict (solid/partial/fragile) are mandatory.
- Question wording must differ unless marked `refuerzo útil ⏰`; consult the bank first.
- The `Work session` section is **also permanent memory** — its concepts become future review
  topics. Include what was learned, what was confusing, evidence, and tomorrow's review queue.
- Record actual review/practice/documentation timings when they differ from the standard.
- Commit/push are logged only when they actually happen; sync-only is the default.

---

## Entries

---

## 2026-12-20 — Stage 15 Session 1 COMPLETE: README v2 portfolio, MIT LICENSE, CHANGELOG, v1.2.0 tag + GitHub Releases, repo renamed `ci-cd-pipeline-labs`

**Phase / Stage:** Phase 15 — Portfolio & Interview Packaging · Stage 15 Session 1 —
**done**. Executed by the AI agent at the student's explicit request ("quiero que
hagas todo esto"). **Student decision recorded:** publish the real live-demo URLs in
the public README (server IP now public there; the rest of the repo docs keep
`<server-ip>`).

- **README v2 (English, portfolio front page):** one-liner; badges (CI Pipeline master
  workflow, latest release, MIT license); **mermaid architecture diagram** (pipeline →
  3 registries → VPS: Caddy/TLS, app, PostgreSQL, observability, backups/off-site,
  email alerts); stack table; **quickstart** (clone, `.env`, local placeholder for
  `monitoring/alertmanager/smtp_password`, `docker compose up -d --build`,
  `curl /health`, timeline + `/docs`, observability UIs; venv + `pytest -q`;
  PostgreSQL tests in CI); "ship a change" walkthrough; operations table linking the
  four runbooks + monitoring README; **live demo section with real URLs**
  (`https://repo2.167.233.75.207.sslip.io/`, `/docs`, `/health`, status page
  `https://status.repo2.167.233.75.207.sslip.io/status/repo2`); repository layout;
  docs links; status; license.
- **`LICENSE`** MIT (© 2026 Erick Perez); **`CHANGELOG.md`** (Keep a Changelog +
  SemVer): v1.0.0, v1.0.1, v1.1.0, v1.2.0 (2026-12-20: CD over SSH + rollback,
  hardening, observability + alerts, portfolio).
- **`nuevo.py` removed** (`git rm`), **GitHub repo renamed** `proyecto1` →
  **`ci-cd-pipeline-labs`** via API (redirects preserved); `git remote` URL updated
  and `docs/environment.md`/`AGENTS.md` references updated. GitLab mirror
  name/visibility decision stays for Session 2 (ADR-0014).
- **Commit `b5277e0`** pushed to `github` (new URL) + `gitlab` develop; local gates
  before commit: pytest 45 passed/5 skipped, flake8/black/ruff/mypy clean. CI run
  **50663935754 = success** → deploy journal **id 17** (`IMAGE_TAG=b5277e0c`);
  `master` fast-forwarded `f76f624→b5277e0` on both remotes.
- **Tag + releases:** annotated tag **`v1.2.0`** on `b5277e0` pushed to both remotes;
  tag run **50664638522 = success** incl. **`smoke-test`** (`latest` republished to 3
  registries) → deploy journal **id 18** (same SHA). **GitHub Releases created** for
  **v1.0.0, v1.0.1, v1.1.0, v1.2.0** (v1.2.0 marked latest) — `ericksuper8000-source/
  ci-cd-pipeline-labs/releases`.
- **Docs updated locally:** README (v2), LICENSE, CHANGELOG, stage-15 (Session 1
  ticked), execution-plan (Phase 15 current, Session 1 complete, next Session 2),
  environment (repo name/URL, latest image/journal), AGENTS, stages/README, this
  entry; memory folder synced.
- **Next:** Stage 15 Session 2 — curation (ADR-0014): move internal AI docs
  (`AGENTS.md`, `session-log.md`, `mentor-constitution.md`, session instructions,
  internal delivery-story notes) out of the public repo; resolve the GitLab
  public/private decision; gitleaks-clean evidence.

---

## 2026-12-20 — Pushed: develop `d1f25e3` to both remotes, CI/CD run 50660905233 green (deploy journal id 15), promoted to `master`

**Phase / Stage:** publication of the Phase 13 off-site close (automated backup pull
to workstation E:, docs, reference answers), at the student's explicit request
("sube el código a los repos, corre las pruebas y pásalo a master"). Branch
discipline kept: committed on `develop` first; `master` advanced by fast-forward.

- **Local gates before commit:** `pytest -q` → **45 passed, 5 skipped**; `flake8`,
  `black --check`, `ruff check`, `mypy` → all clean; staged diff checked (no
  `.env`/keys/smtp_password, no server IP, no SMTP secret). Remote freshness verified
  (`git fetch` ×2: all refs at `071f493`, ancestor checks true).
- **Commit `d1f25e3`** ("docs(stage-13): close off-site backup gap …", 10 files:
  `scripts/pull-backup-offsite.sh`, `runbook-backups.md`, stage-13 report +
  reference answers, ADR-0018 addendum, execution-plan, README, AGENTS, environment,
  stages index, session-log) pushed to **`github` and `gitlab`** (`develop`).
- **GitHub Actions run 50660905233 = success**: `lint`, `test`, `security`, `docker`,
  **`deploy`** green (`smoke-test` skipped by design). CD auto-deployed image
  `d1f25e3f` to `/opt/repo2` → journal **id 15** (`success`, `github-actions`); 9
  repo2 containers up, local + public `/health` ok, production healthy.
- **`master` promotion:** `git push <remote> develop:master` fast-forward
  (`071f493→d1f25e3`) on **both** remotes; local `master` updated; six refs verified
  at `d1f25e3`, content parity diffs empty.
- This traceability commit (current image/journal references updated: `d1f25e3f`,
  journal ids 1–15) is pushed the same way (`develop` + `master`, both remotes); its
  own push auto-deploys its tag next (expected journal id 16).

---

## 2026-12-20 — Phase 13 pending CLOSED: automated off-site backup pull to workstation E: (Scheduled Task) — no accounts, no C: storage

**Phase / Stage:** Phase 13 — Hardening · off-site backup follow-up (student asked
"busca la manera más simple, sin mucha complicación… pero no lo hagas en el disco C").
Local `develop` only, nothing pushed; no server-side infrastructure change.

- **What was done:** created `scripts/pull-backup-offsite.sh` (WSL, workstation side):
  SSH `mi-vps` → list newest `/opt/repo2/backups/daily/deploy_journal-*.sql.gz.enc`
  → SCP to **`E:\Datos\IA\CICD - Project\backups\`** (disk **E:**; C: holds only the
  ~2 KB script text inside the repo) → sha256 compared with the server copy (mismatch
  = error, no OK line) → retention newest 7 on the PC → log line
  `OK file=… bytes=… sha256=… kept=… dest=E:` in `offsite-pull.log`.
- **Scheduled Task:** `Repo2 Offsite Backup Pull` registered for the current user
  (non-admin) with triggers **daily 09:00** + **at logon**, `StartWhenAvailable`
  (catch-up if missed), 10-min execution limit; action
  `wsl.exe -u root -- bash /mnt/c/Repo2/scripts/pull-backup-offsite.sh`.
- **Verified:** direct run exit 0 (`OK … sha256=cb2e9c5d… kept=1 dest=E:`); run via
  Task Scheduler → `LastTaskResult=0`, next run 2026-12-21 09:00; log appended a
  new OK line; manual copy from earlier already matched sha256.
- **Result:** Phase 13 now ✅ **complete (operational scope)** — the last pending
  item of Phase 13 is closed; cloud R2/Drive stays an optional upgrade via the ready
  `RCLONE_REMOTE` hook in `scripts/pg-backup.sh`. Also fixed two stale Phase 13
  checkboxes (Watchtower-only-local rule and Document+evidence) + stale status line.
- **Docs updated locally (uncommitted):** `docs/runbook-backups.md` (off-site section
  rewritten + failure-check row), `docs/stages/stage-13-hardening-https-backups.md`
  (status ✅, off-site item ticked, report + Mentor Questions reference answers,
  evidence ticks), `docs/adr/0018-database-operation-model.md` (addendum: off-site
  copy shape), `README.md` (no pending sub-item; Phase 13 ✅; off-site automated;
  scripts list), `AGENTS.md`, `docs/environment.md`, `docs/stages/README.md`,
  `docs/execution-plan.md` (Phase 13 ✅, General Status Backups, repo-state note).
  Memory folder synced.
- **Next:** Phase 15 Session 1 — Portfolio & Interview packaging.

---

## 2026-12-20 — Pushed: develop `36cac7e` to both remotes, CI/CD run 50658217616 green (deploy journal id 13), promoted to `master`

**Phase / Stage:** publication of Phase 14 Sessions 3–4 work (email alerts + drill,
logs runbook, Phase 14 close, screenshots, README/doc refresh), at the student's
explicit request ("actualiza todos los archivos de memoria… sube el código de develop
a los repos externos, corre las pruebas unitarias y pasa el código a master"). Branch
discipline kept: committed on `develop` first; `master` advanced by fast-forward only.

- **Memory/README verified first:** 82 files hash-compared with
  `E:\Datos\IA\CICD - Project` → 0 drift; fixed one residual README sentence
  ("Sessions 1–3" → "Sessions 1–4") and re-synced.
- **Local gates before commit:** `pytest -q` → **45 passed, 5 skipped**; `flake8`,
  `black --check`, `ruff check`, `mypy` → all clean. Remote freshness verified first
  (`git fetch` ×2: all refs at `f4578e9`, ancestor checks true). Staged diff checked:
  no `.env`/keys/smtp_password, no server IP, no SMTP secret in any staged text.
- **Commit `36cac7e`** ("docs(stage-14): complete sessions 3-4 …", 25 files: alerts
  rules/blackbox/alertmanager email, dashboard fix, runbook-logs, session-3/4
  evidence incl. 4 PNG screenshots, docs) pushed to **`github` and `gitlab`**
  (`develop`).
- **GitHub Actions run 50658217616 = success**: `lint`, `test`, `security`, `docker`,
  **`deploy`** green (`smoke-test` skipped by design). CD auto-deployed image
  `36cac7e9` to `/opt/repo2` → journal **id 13** (`success`, `github-actions`);
  server verified: 9 repo2 containers up, local + public `/health` ok, production
  `caja-chica-bot` healthy.
- **`master` promotion:** `git push <remote> develop:master` fast-forward
  (`f4578e9→36cac7e`) on **both** remotes; local `master` updated; six refs verified
  at `36cac7e`, content parity diffs empty.
- The traceability commit `071f493` (current image/journal references updated to
  `36cac7e9`, journal ids 1–13) was then pushed the same way (`develop` + `master`,
  both remotes): GitHub Actions run **50658971987 = success** (lint/test/security/
  docker/**deploy**) → CD auto-deployed `071f493a`, journal **id 14**
  (`github-actions`); all six refs at `071f493`, parity diffs empty.

---

## 2026-12-20 — Stage 14 Session 4 COMPLETE → PHASE 14 CLOSED: logs runbook, Loki deferred, real dashboard/status/rules screenshots, report + close-out

**Phase / Stage:** Phase 14 — Observability & Alerting · Stage 14 Session 4 —
**done; Phase 14 complete**. Executed by the AI agent at the student's request
("completa este siguiente paso"). **Local `develop` only, nothing pushed.** No
infrastructure change on the server except copying the fixed containers dashboard
JSON. Evidence: `docs/runbook-logs.md` + `screenshots/stage-14/session-4/`
(`01-grafana-node-overview.png`, `02-grafana-containers-overview.png`,
`03-status-page.png`, `04-prometheus-alert-rules.png`).

- **Log strategy runbook** (`docs/runbook-logs.md`): where logs live (Docker
  `json-file`, rotated 10m×3 per Repo2 container ≈30 MB; journald for docker/ssh/
  fail2ban/kernel; `backup.log`; journal API; Prometheus 7 d / 512 MB metrics);
  safe read-only commands (Repo2 via `compose -p repo2 logs`, production
  `caja-chica-bot` logs read-only, Caddy grep by `repo2.`/`status.repo2.`, docker
  events, journalctl); symptom → first place → next table (health down, deploy,
  rollback, HTTPS/cert, alert-not-received incl. smtp secret readability, disk,
  backup failures, restart loop, SSH/fail2ban); rotation/retention; etiquette
  (never paste secrets/IPs; Caddy logs contain visitor IPs). **Loki consciously
  deferred** as stretch goal (what it would add, why deferred on a 4 GB VPS,
  how it would fit under `monitoring/loki/` + Grafana datasource).
- **Real screenshots** (portfolio evidence) captured with **headless Chrome via
  playwright-core** installed in a temp folder, driving an SSH tunnel
  (`-L 13000:127.0.0.1:3000 -L 19090:127.0.0.1:9090`) from WSL; Grafana login with
  admin password read from the local gitignored `.env` (never printed); kiosk mode,
  last 1 h. Tunnel killed and confirmed closed afterwards. Captured: Grafana node
  overview (CPU busy, memory %, root disk 54.6 %, load avg, node uptime, memory
  total vs used, disk free), Grafana containers overview (CPU cores & memory working
  set per container, restart signal, container uptime, 14 running containers),
  **Uptime Kuma public status page** (*All Systems Operational*, 98.1 % with the
  drill dip visible in red), **Prometheus Alerts page** (repo2-availability →
  Repo2AppDown; repo2-resources → Repo2DiskHigh/Repo2CpuHigh/Repo2ContainerRestartLoop,
  all inactive). No browser chrome → server IP not shown.
- **Defect found while capturing and fixed:** the `stat` panel "Container starts in
  last 24h (restart signal)" rendered empty (Grafana's instant-vector response is
  one frame per series with a `Value` field; the stat panel showed nothing).
  Converted panel id 3 to a `timeseries` panel (range query
  `changes(container_start_time_seconds{name!=""}[24h])`, stepAfter) in
  `monitoring/grafana/dashboards/containers-overview.json`; JSON validated, copied
  to `/opt/repo2/monitoring/grafana/dashboards/` as `deploy` (directory bind mount →
  Grafana provider refreshed it within 30 s), re-captured. The dashboard grid still
  renders 5 panels (title unchanged).
- **Close-out:** stage-14 status ✅ Complete; Session 4 checklist ticked; report
  filled (What I did / How it works / Commands / Problems / Lessons) and **Mentor
  Questions reference answers recorded** (student's own comprehension review stays
  deferred per standing decision); evidence list complete; execution-plan Phase 14
  checklist 100 % and Phase 14 ✅, **Current phase → Phase 15 — Portfolio &
  Interview packaging (next)**; General Status Observability ✅; README / AGENTS /
  environment / `docs/stages/README.md` updated; runbook list in README now includes
  `runbook-logs.md`; memory folder synced (hash-compared).
- **Pending from earlier (unchanged):** scheduled off-site backup remote (student's
  free R2/Drive account); student inbox screenshot of the drill emails (optional).
- **Next session:** **Phase 15 Session 1 — Portfolio & Interview packaging**
  (ADR-0014): public README v2 (one-liner, mermaid architecture diagram, stack,
  quickstart, operations, demo link, CI badges), LICENSE (MIT), CHANGELOG, git tags +
  GitHub Releases, curation (move internal AI docs out of the public repo/remove
  `nuevo.py`/rename repo/resolve GitLab public-private), evidence pack, 5-min
  walkthrough video, interview rehearsal.

---

## 2026-12-20 — Stage 14 Session 3 COMPLETE: alert rules + blackbox probe + email receiver (Gmail SMTP, adapted from Telegram) + ALERT DRILL (firing email +95.0 s, resolved +154.7 s)

**Phase / Stage:** Phase 14 — Observability & Alerting · Stage 14 Session 3 —
**alerts + drill done**. Executed over SSH by the AI agent at the student's request;
**channel adapted from Telegram to email** by explicit student decision (no Telegram
account, avoid over-complicating, free). **Local `develop` only, nothing pushed**
(no push was authorized). Evidence: `screenshots/stage-14/session-3/`
(`01-email-receiver-and-rules.txt`, `02-email-channel-test.txt`,
`03-alert-drill.txt`; server IP redacted, no secret values).

- **Secret handling (Gmail app password):** student created the Google app password
  and pasted it into the local gitignored `C:\Repo2\.env` (`SMTP_PASSWORD=`); validated
  by properties only (16 lowercase letters after removing Google's display spaces),
  real SMTP login test → `235`, test email sent to `ericksuper80@gmail.com`
  (`[Repo2] Prueba de correo de alertas...`); copied to `/opt/repo2/.env`
  (`deploy:deploy` 600) and to the server-only secret file
  `/opt/repo2/monitoring/alertmanager/smtp_password` (gitignored in repo via
  `.gitignore`). Values never printed.
- **Alertmanager email receiver** (`monitoring/alertmanager/alertmanager.yml`):
  `smtp.gmail.com:587`, `smtp_from`/`smtp_auth_username` = `ericksuper80@gmail.com`,
  `smtp_auth_password_file: /etc/alertmanager/secrets/smtp_password`,
  `smtp_require_tls: true`; route → receiver `email` (`send_resolved: true`,
  `group_wait 10s`, `group_interval 1m`, `repeat_interval 4h`). Config validated with
  a throwaway `amtool check-config`.
- **Alert rules** (`monitoring/prometheus/alerts.yml`, `promtool check rules` →
  **4 rules found**): `Repo2AppDown` (`probe_success{job="blackbox"} == 0`, for 1m,
  critical), `Repo2DiskHigh` (root disk > 80 % for 5m), `Repo2CpuHigh` (CPU busy
  > 90 % for 5m), `Repo2ContainerRestartLoop`
  (`changes(container_start_time_seconds{name=~"repo2-.+"}[15m]) > 1`).
- **blackbox-exporter** added (`prom/blackbox-exporter:v0.30.0`, 64m, internal 9115)
  + `monitoring/blackbox/blackbox.yml` (http_2xx module) + Prometheus job `blackbox`
  probing `http://repo2-app-1:8000/health` (no server IP in versioned config; public
  HTTPS path stays with Uptime Kuma). Repo + server compose updated (server backup
  `docker-compose.yml.bak-20261220-stage14s3`, `config -q` valid). 5/5 targets `up`,
  `probe_success=1`.
- **Two real gotchas found and fixed (documented honestly):**
  1. Alertmanager container runs as `nobody` (65534) → `permission denied` reading the
     600 secret file; fixed with `chown deploy:65534` + `chmod 640` (world still
     denied). The failed notification was retried by Alertmanager and delivered
     (`Notify success attempts=9`).
  2. Replacing a single bind-mounted file via tar changes the inode: the running
     Prometheus container kept reading the old (empty) config/rules → `0 rules found`
     / no blackbox target. Fixed by `force-recreate prometheus` after validating the
     new files with a throwaway `promtool` (4 rules). Alertmanager had already been
     recreated by compose because its mount list changed.
- **Email channel test:** `amtool alert add` → notifications metric 3→5 (firing +
  resolved delivered for the clean proof alert); normal successful notifications log
  at debug level (metrics are the evidence).
- **ALERT DRILL** (`03-alert-drill.txt`): stopped `repo2-app-1` as `deploy` at
  17:28:31 UTC (trap guaranteed recovery; production untouched) → rule `pending` at
  ~+30 s → **firing at +84.1 s** → **firing email at +95.0 s** (notifications 5→6) →
  app restarted (`compose up -d app`) → **`/health` OK at +100.9 s** (~95 s outage) →
  **alert resolved at +116.0 s** → **resolved email at +154.7 s** (6→7). Final state:
  app healthy, journal intact (12 deployments), production `cajachicacr.com/health`
  healthy, 9 repo2 containers up.
- **Docs updated locally on `develop` (uncommitted, not pushed):** repo compose,
  `monitoring/` (prometheus.yml, alerts.yml, alertmanager.yml, blackbox.yml, README),
  `.gitignore` (smtp_password), stage-14 (Session 3), ADR-0011 addendum
  (Telegram → email), `runbook-secrets.md` (items 10–11 + rotation §6),
  execution-plan (Current Status, Phase 14 checklist/status, General Status,
  repo-state note), this entry, environment.md, README, AGENTS.md. Memory synced.
- **Next session:** Phase 14 Session 4 — log strategy runbook (where to look for
  what), Loki consciously deferred, dashboards/alert evidence close → Phase 15
  portfolio. Pending: scheduled off-site backup remote (student's free R2/Drive
  account); student inbox confirmation/screenshot of the drill emails.

---

## 2026-12-20 — Pushed: develop `61bf503` to both remotes, CI/CD run 50651851527 green (deploy journal id 11), promoted to `master`

**Phase / Stage:** publication of Phase 14 Sessions 1–2 work (Uptime Kuma + metrics
stack + dashboards + README refresh), at the student's explicit request ("sube esto
a los repos, corre las pruebas y pasa todo a master"). Branch discipline kept:
committed on `develop` first; `master` advanced by fast-forward only.

- **Local gates before commit:** `pytest -q` → **45 passed, 5 skipped**; `flake8`,
  `black --check`, `ruff check`, `mypy` → all clean. Remote freshness verified first
  (`git fetch` ×2: all refs at `72f04545`, ancestor checks true). No secrets or
  server IP in staged files (`git diff --cached` checks clean).
- **Commit `61bf503`** ("docs(stage-14): complete sessions 1-2 …", 25 files: monitoring/
  configs + dashboards, repo compose, README, docs, evidence) pushed to **`github`
  and `gitlab`** (`develop`).
- **GitHub Actions run 50651851527 = success**: `lint`, `test`, `security`, `docker`,
  **`deploy`** green (`smoke-test` skipped by design on non-tag pushes). CD
  auto-deployed image `61bf5039` to `/opt/repo2` → journal **id 11** (`success`,
  `github-actions`); server verified healthy locally and over public HTTPS; all 8
  repo2 containers healthy (monitoring stack untouched); production `caja-chica-bot`
  healthy.
- **`master` promotion:** `git push <remote> develop:master` fast-forward
  (`72f0454→61bf503`) on **both** remotes; local `master` updated. All six refs
  (local + remote × develop/master) at `61bf503`; content parity diffs empty.
- This traceability commit is pushed the same way (`develop` + `master`, both
  remotes); its own push auto-deploys its tag next (expected journal id 12).

---

## 2026-12-20 — Stage 14 Session 2 COMPLETE: metrics stack (cAdvisor + node-exporter + Prometheus + Alertmanager + Grafana) + 2 provisioned dashboards; README & docs refreshed

**Phase / Stage:** Phase 14 — Observability & Alerting · Stage 14 Session 2 —
**metrics & dashboards done**. Executed over SSH by the AI agent at the student's
explicit request ("hazlo"); student also asked to update the documentation and the
README (it was outdated). **Local `develop` only, nothing pushed** (no push was
authorized for this step). Evidence: `screenshots/stage-14/session-2/`
(`01-metrics-stack.txt`, `02-promql-verification.txt`,
`03-panels-validation.txt`; server IP redacted).

- **Pre-state:** server 3.7 GiB RAM (2.5 GiB available), disk 45% (20G free), repo2
  stack at `72f04545` healthy, production healthy.
- **Images chosen & verified multi-arch (amd64+arm64):** `gcr.io/cadvisor/cadvisor:v0.55.1`
  (Docker Hub google/cadvisor is stale/amd64-only), `prom/node-exporter:v1.13.1`,
  `prom/prometheus:v3.17.0`, `prom/alertmanager:v0.35.1`, `grafana/grafana:13.3.3`.
- **Repo configs (new, versioned):** `monitoring/prometheus/prometheus.yml` (4 jobs:
  prometheus, cadvisor, node, alertmanager; 15 s scrape; alerting → alertmanager:9093;
  `rule_files: alerts.yml`), `monitoring/prometheus/alerts.yml` (valid empty rules
  placeholder for Session 3), `monitoring/alertmanager/alertmanager.yml` (catch-all
  receiver for now), `monitoring/grafana/provisioning/datasources/prometheus.yml`
  (uid `prometheus`), `.../dashboards/dashboards.yml` (provider → folder Repo2),
  `monitoring/grafana/dashboards/node-overview.json` (7 panels) and
  `containers-overview.json` (5 panels), `monitoring/README.md`. Root
  `docker-compose.yml` gained the 5 services + 3 volumes (single stack per ADR-0011).
- **Server apply:** `monitoring/` copied to `/opt/repo2/monitoring` as `deploy`
  (tar pipe); compose backed up (`docker-compose.yml.bak-20261220-stage14s2`), 5
  services + 3 volumes inserted (diff = additions only), `config -q` valid, images
  pulled, `up -d` → `cadvisor`, `node-exporter`, `prometheus`, `alertmanager`,
  `grafana` started; existing app/db/kuma untouched. `GRAFANA_ADMIN_PASSWORD`
  provisioned to server + workstation `.env` (never printed; `.env` still
  `deploy:deploy` 600).
- **Verification:** Prometheus ready; 4/4 targets `up`; `count(up)`=4;
  node metrics (CPU busy %, memory %, root disk %, disk free bytes, boot time) and
  container metrics (13 real containers: 8 repo2 + 5 caja-chica-bot) all return data;
  Alertmanager `/-/ready` OK; Grafana `/api/health` OK v13.3.3; provisioned datasource
  healthy through Grafana; 2 dashboards in folder Repo2; **all 15/15 panel queries**
  validated through Grafana's datasource proxy. **Memory headroom tuned:** cAdvisor
  limit 256m→384m, Grafana 512m→768m (only those two recreated; Grafana healthy
  again). Host after: ~1.6 GiB used, ~2.1 GiB available. Production
  `cajachicacr.com/health` healthy before/after; repo2 `/health` ok.
- **Notes / honest gotchas:** the first `docker compose pull` log was verbose
  (layer progress lines); `diff --stat` is unsupported on the server's busybox diff
  (evidence only, harmless); the "weird names" in `/api/v1/label/name/values`
  (`0`, `1`, `Ubuntu`…) come from other cAdvisor metric families and do NOT appear in
  the panel queries (dashboards filter `name!=""`); the 2 extra series in the
  "starts in last 24h" panel right after the limit tune were stale series of the
  recreated cadvisor/grafana containers (Prometheus staleness resolves them).
- **Docs updated locally on `develop` (uncommitted, not pushed):** repo
  `docker-compose.yml`, `monitoring/` (new), stage-14 (Session 2 items), execution-plan
  (Current Status, Phase 14 checklist/status, General Status table, repo-state note,
  Last completed item), this entry, environment.md, AGENTS.md and a **full README
  refresh** (status date → 2026-12-20, current running state incl. observability stack,
  corrected story items 11–12, repository layout with monitoring/ + runbooks +
  scripts/pg-backup.sh, phase map, First Steps). Memory folder synced.
- **Next session:** Phase 14 Session 3 — Telegram bot token (student's own bot,
  secret), Prometheus alert rules (app down, disk > 80 %, CPU > 90 %, container
  restart loop), Alertmanager → Telegram receiver, and the **alert drill** (stop the
  app → alert on the phone → evidence). Remaining pending decision: free R2/Drive
  account for the scheduled off-site backup remote.

---

## 2026-12-20 — Stage 14 Session 1 COMPLETE: Uptime Kuma 2.5.13 (headless provisioning), /health every 60 s, public status page live

**Phase / Stage:** Phase 14 — Observability & Alerting · Stage 14 Session 1 —
**Uptime Kuma done**. Executed over SSH by the AI agent at the student's request
("hazlo" = the Phase 14 option; the alternative R2 account creation needs the
student's own account and was left as a pending decision), **local `develop`
only, nothing pushed** (no push was authorized for this step).
Evidence: `screenshots/stage-14/session-1/00-pre-state.txt` (pre), `01-kuma-deploy.txt`
(deploy; initial 302 wait explained below), `02-provision.txt` (DB setup),
`03-libs-introspect.txt` (API introspection), `04-provision.txt` (admin+monitor+
status page), `05-public-status.txt` (public route) — server IP redacted throughout.

- **Deploy (loopback first, nothing public until admin exists):** service
  `uptime-kuma` added to server `/opt/repo2/docker-compose.yml` (backup
  `…bak-20261220-stage14s1`, diff = new service + volume only, `config -q` valid)
  and to the repo compose identically: image pinned `louislam/uptime-kuma:2.5.13`
  (stable; amd64/arm64 verified on Docker Hub), `127.0.0.1:8002:3001`, named volume
  `repo2_uptime_kuma_data`, `json-file` limits `10m`×`3`, `TZ=UTC`. Only the new
  service was started (`up -d uptime-kuma`); first-boot 302s go to `/setup-database`
  (waiting-for-user-action state — expected, container healthy).
- **Headless provisioning (the interesting part):** the frontend bundle was
  inspected on the server to learn the exact setup calls instead of guessing:
  `GET /setup-database-info` → `POST /setup-database {"dbConfig":{"type":"sqlite"}}`
  (ok, server reinitializes) → socket `emit("setup", username, password)` creates
  the first admin → `login` → monitor via `uptime-kuma-api2` 2.11.2 `MonitorBuilder`.
  Python tooling had to be bootstrapped into `/tmp/kuma-libs` (no pip/venv on the
  server; **temporary libs and venv attempts fully removed afterwards** — the
  server's package state was never modified). Admin password (`admin` user)
  dual-stored in server + workstation gitignored `.env` files, never printed.
- **Monitor:** #1 `Repo2 — /health (public HTTPS)`, interval **60 s**, URL = the
  public HTTPS `/health` (validates Caddy+TLS+app end-to-end). First heartbeat
  **UP, 476 ms** at 15:54:04 UTC.
- **Status page:** slug `repo2`, title *Repo2 — Deploy Journal*, group `Services`
  = [monitor 1] (via `addStatusPage` + `save_status_page`).
- **Public route:** new site `status.repo2.<server-ip>.sslip.io` appended to the
  production `Caddyfile` (backup `Caddyfile.bak-20261220-stage14s1`, sha matched,
  `caddy validate` OK, graceful reload, no recreate) → `repo2-uptime-kuma-1:3001`.
  DNS verified first (sslip accepts the extra `status.` label). Cert: Let's
  Encrypt YE2, `Verify return code: 0`. Public page 200 (title present),
  heartbeat API `status=1`, dashboard root 302 (login). **Verified externally**
  from the workstation: page 200 + `ssl_verify_result=0` + heartbeat UP.
  Security note: the dashboard login is reachable on this subdomain (strong
  generated password, first-user creation done before exposure); the dashboard
  itself remains primarily a loopback/`8002` service on the host.
- **Docs updated locally on `develop` (uncommitted, not pushed):** repo
  `docker-compose.yml` (kuma service + volume), stage-14 (Session 1 items),
  execution-plan (Current Status, Phase 14 checklist/status, repo-state note,
  General Status), this entry, environment.md, README, AGENTS.md. Memory synced.
- **Next session:** Phase 14 Session 2 — cAdvisor + Prometheus + Alertmanager in
  the Repo2 stack, Grafana dashboards, configs versioned in `monitoring/`.
  (Optional Session 1 leftover, deferred: link the status page from the README —
  the sslip URL embeds the server IP, which the repo keeps redacted.)

---

## 2026-12-20 — Pushed: develop `1de8efc` to both remotes, CI/CD run 50643945824 green (deploy journal id 9), promoted to `master`

**Phase / Stage:** publication of today's work (Stage 12 Session 3 + Stage 13
Sessions 1–3), at the student's explicit request ("guarda los cambios de develop,
sube a los repos, corre las pruebas y pasa a master"). Branch discipline kept:
all work was committed on `develop` first; `master` advanced by fast-forward only.

- **Local tests/gates before commit:** `pytest -q` → **45 passed, 5 skipped**
  (DB tests skip locally, run in CI); `flake8`, `black --check`, `ruff check`,
  `mypy` → all clean. Remote freshness verified first (`git fetch` ×2, all refs at
  `b5feecd5`, ancestor checks true — per AGENTS hygiene rules).
- **Commit `1de8efc`** ("docs(stage-13): complete sessions 1-3 …", 19 files, staged
  list checked: no `.env`/keys/dumps) pushed to **`github` and `gitlab`** (`develop`).
- **GitHub Actions run 50643945824 = success**: `lint`, `test`, `security`, `docker`,
  **`deploy`** green (`smoke-test` skipped by design on non-tag pushes). The CD job
  auto-deployed image `1de8efc4` to `/opt/repo2` → journal **id 9** (`success`,
  `github-actions`); server verified healthy locally and over public HTTPS,
  production `caja-chica-bot` untouched.
- **`master` promotion:** `git push <remote> develop:master` fast-forward
  (`b5feecd→1de8efc`) on **both** remotes; local `master` updated to match.
  Post-push verification: all six refs (local + remote × develop/master) at
  `1de8efc`; content diffs `github/master..gitlab/master` and `develop..master` empty.
- This traceability commit is pushed the same way (`develop` + `master`, both
  remotes); its own push auto-deploys its tag next (expected journal id 10).

---

## 2026-12-20 — Stage 13 Session 3 COMPLETE (scheduled off-site pending): nightly encrypted pg_dump cron + retention, restore drill 3.6 s, off-server copy sha-verified

**Phase / Stage:** Phase 13 — Production Hardening · Stage 13 Session 3 — **backups
done except the scheduled off-site remote**. Executed over SSH by the AI agent at the
student's explicit request ("hazlo"), **local `develop` only, nothing pushed**;
documentation updated and memory synced the same day (per instruction).
Evidence: `screenshots/stage-13/session-3/00-pre-state.txt` +
`01-backup-restore-drill.txt` (server IP redacted). Procedure:
[`docs/runbook-backups.md`](runbook-backups.md); job source: `scripts/pg-backup.sh`.

- **Pre-state:** cron active, no `deploy` crontab yet; `pg_dump` 16.16 in `repo2-db-1`;
  disk 38% used (23G free); stats = 8 deployments. **No rclone binary/config and no
  R2/Drive account exists** on server or workstation (checked names/presence only).
- **Encryption passphrase:** `BACKUP_PASSPHRASE` generated and stored in server
  `/opt/repo2/.env` (still `deploy:deploy` 600) **and** the workstation gitignored
  `C:\Repo2\.env`, without the value ever being printed (status-only checks).
  This dual storage is what makes off-server restore possible if the server dies.
- **Job installed:** `/opt/repo2/backups/` (700) + `daily/` (700) + `pg-backup.sh`
  (700, installed from repo `scripts/pg-backup.sh`) + `backup.log` (600);
  crontab (idempotent): `15 3 * * * …pg-backup.sh >> …/backup.log 2>&1`.
  Chain: `pg_dump | gzip -9 | openssl enc -aes-256-cbc -pbkdf2 -salt` (passphrase via
  env, never echoed) → atomic `mv` into place → **retention: newest 7 kept** →
  optional `rclone copy` when `RCLONE_REMOTE` is set (currently empty).
- **First manual run:** OK — `deploy_journal-20261220-152609.sql.gz.enc`, 1,632 bytes,
  mode 600, sha256 `cb2e9c5d…` (full hash in evidence).
- **Restore drill (timed, throwaway):** fresh `postgres:16` container
  `repo2-restore-drill` (no ports) → ready → decrypt+`gunzip`+`psql ON_ERROR_STOP=1`
  exit 0 (42 log lines) → **deployments=8, environments=2,
  id8=`brokendrill1/rollback`** → container removed. **3.6 s** from throwaway start
  to verified (tiny DB; excludes provisioning a new host). Live DB and production
  untouched; final checks: local+public Repo2 `/health` ok, stats still 8,
  `cajachicacr.com/health` healthy.
- **Off-site:** today's encrypted dump copied to the workstation memory folder
  `E:\Datos\IA\CICD - Project\backups\` via SCP; server and local sha256 identical
  (`OFFSERVER_COPY_MATCH=OK`). **Scheduled remote still pending** — ADR-0018's
  R2/Drive-via-rclone target needs the student's own free-tier account (cannot be
  created here); the job hook is ready and the exact enablement steps are in
  `runbook-backups.md`. Until then RPO is met by the nightly job + manual copies.
- **Repo hygiene:** `.gitignore` extended (`backups/`, `*.sql.gz`, `*.sql.gz.enc`,
  `*.dump`) so dumps can never be committed by accident.
- **Docs updated locally on `develop` (uncommitted, not pushed):** new
  `scripts/pg-backup.sh` + `docs/runbook-backups.md`, `.gitignore`, stage-13
  (Session 3 items; scheduled off-site left explicitly pending), execution-plan
  (Current Status, Phase 13 checklist/status, repo-state note), this entry,
  environment.md, README, AGENTS.md. Memory folder synced (hashes verified).
- **Next session:** Phase 14 Session 1 — observability (Uptime Kuma `/health` every
  60 s, ADR-0011), or first the pending student decision: create the free
  R2/Drive account so the scheduled off-site remote can be switched on.

---

## 2026-12-20 — Stage 13 Session 2 COMPLETE: persistence proof (force-recreate, journal intact) + log limits 10m×3 + secrets runbook

**Phase / Stage:** Phase 13 — Production Hardening · Stage 13 Session 2 — **done**.
Executed over SSH by the AI agent at the student's explicit request ("haz todo esto
desde la rama develop"); **local `develop` only, nothing pushed**. Scope was Repo2
on the owned Hetzner server only — production `caja-chica-bot` untouched
(adaptation noted where the generic checklist said "all services").
Evidence: `screenshots/stage-13/session-2/00-pre-state.txt` (pre snapshot + baseline:
logging unbounded) and `01-persistence-log-limits.txt` (apply + verification; IP redacted).

- **Pre-state:** volume `repo2_postgres_data` present; `/api/stats` → 8 deployments
  (all `prod`, last = id 8 rollback drill); id 8 body captured; disk 38% used;
  server `.env` = `deploy:deploy` mode 600; baseline logging on both Repo2
  containers = `json-file` with **no** max-size/max-file.
- **Persistence + logging (one combined, backed-up change):** server compose backed
  up to `/opt/repo2/docker-compose.yml.bak-20261220-stage13s2`; `logging: json-file`
  with `max-size: "10m"`, `max-file: "3"` inserted under **both** Repo2 services
  (diff vs backup = +10 lines only, comments/ownership preserved, run as `deploy`);
  `docker compose -p repo2 config -q` → valid; then
  `docker compose -p repo2 up -d --force-recreate` (recreate is required for new log
  config and doubles as the persistence drill). Healthy on the 2nd local probe;
  **stats 8 → 8** with id 8 and `last_deployment_at` unchanged — data lives in the
  named volume, not the container. `docker inspect` confirms
  `max-size=10m max-file=3` effective on `repo2-app-1` and `repo2-db-1`.
  Repo `docker-compose.yml` updated identically (local stack).
- **Secrets hygiene:** server `.env` re-verified `deploy:deploy` 600 after the
  recreate; `git ls-files` shows **no** tracked `.env`/keys/certs/tfstate;
  `.env.example` holds placeholders only. Full inventory (9 credentials: journal
  `API_KEY`, PostgreSQL password, deploy SSH key, personal SSH keys, Docker Hub PAT,
  GitLab registry token, auto `GITHUB_TOKEN`, read-only Hetzner token, GitLab/GitHub
  code keys) with scopes + step-by-step rotation and post-rotation checks documented
  in **`docs/runbook-secrets.md`** — including two load-bearing warnings found during
  the audit: (1) changing the PostgreSQL password in `.env` alone breaks auth against
  the volume-initialized password (must `ALTER ROLE` in-DB first, never delete the
  volume); (2) re-running the Ansible `user` tag (`authorized_key exclusive: true`
  with only the personal key) would remove the CD deploy key from
  `deploy:authorized_keys` and break CD.
- **Production safety:** `cajachicacr.com/health` healthy before and after; public
  Repo2 HTTPS `/health` ok and `/` → 200 after the recreate through the shared Caddy.
  Log limits were **not** applied to the production stack (would require recreating
  production containers — separate maintenance decision, recorded as adaptation).
- **Docs updated locally on `develop` (uncommitted, not pushed):** server-side compose
  + repo `docker-compose.yml`, stage-13 (Session 2 items), execution-plan (Current
  Status, Phase 13 checklist/status, repo-state note), this entry, environment.md,
  README, AGENTS.md, new `docs/runbook-secrets.md`. Memory folder synced (hashes).
- **Next session:** Phase 13 Session 3 — daily `pg_dump` job + retention, off-site
  copy to a free target (Cloudflare R2 / Drive via rclone), restore drill into a
  fresh PostgreSQL with verification evidence.

---

## 2026-12-20 — Extended close: full reverse-proxy Q&A (ports, certificates, routing logic, scale/HA, container replicas) + final verification; memory synced

**Phase / Stage:** Phase 13 (conceptual consolidation after Session 1). **No infrastructure
changes in this block** — read-only verifications only (external `curl`, `docker ps`,
prod `/health`). Practical record for today remains in the three entries below
(Stage 12 Session 3 drill, Stage 13 Session 1 HTTPS, first end-of-day Q&A). This entry
documents the extended concept Q&A that followed, in the order it was taught
(simple/no-code first, then technical), because it is the student's learning record
for the reverse-proxy model now running on the server. Student instructions still in
force: branch `develop` only, **no push without explicit request** (obeyed).
Final verification at documentation time: external `https://repo2.<server-ip>.sslip.io/health`
→ ok, `/` → 200, `ssl_verify_result=0`; production `cajachicacr.com/health` → healthy;
`repo2-app-1` (`b5feecd5`, healthy), `repo2-db-1` healthy, `caja-chica-bot-caddy-1`
(`caddy:2-alpine`, host 80/443->80/443, up 20 h).

- **URL without a port:** `https://…` implies port **443** (as `http://` implies 80); an
  explicit port is written only for non-standard ones. Full traffic path taught:
  browser → DNS (sslip.io name → server IP) → Internet → server **IP:443** → Docker
  publishing → **Caddy container** (TLS termination) → shared Docker network
  `repo2_default` → **`repo2-app-1:8000`** (inside the app container) → response back
  through Caddy (re-encrypted). The host loopback `127.0.0.1:8001` is a separate path
  (SSH tunnel / CD healthcheck), **not** part of the public route.
- **"Two apps cannot listen on the same port" — refined rule:** not in the same
  network namespace / same IP:port. Public **443** on this host has exactly **one**
  owner — the Caddy container (Docker `docker-proxy` forwards host 80/443 to it);
  caja-chica-bot never owned host 443. Internal **8000** repeats legally because each
  container has its own network namespace/IP: prod `app:8000` on
  `caja-chica-bot_internal` vs `repo2-app-1:8000` on `repo2_default`. Analogy used:
  one street doorbell (host 443) wired to a concierge desk; flat/office numbers (8000)
  may repeat across buildings/networks.
- **Standard pattern confirmed:** a single reverse proxy (Caddy/Nginx/Traefik/HAProxy,
  or a cloud LB / Kubernetes Ingress-Gateway — same role) is the only public entry on
  80/443; backends live in private networks with no published ports; routing is mainly
  by **hostname** (preferred over path routing and over per-app public ports).
  Analogies: building concierge / hotel front desk / telephone switchboard.
- **What Caddy actually keys on (the student's exact doubt):** *not* the caller's IP
  and not the destination IP (identical for every site on this server) — it keys on
  the **name the browser announces**: in HTTPS the **SNI** name in the initial
  handshake (before encryption, also used to select the certificate), and consistently
  the **Host** header inside the request; on port 80 the Host header (today it only
  answers `308` to HTTPS). DNS resolves name → this server's IP beforehand; Caddy then
  consults its site table (the `Caddyfile`) and dials the internal upstream by
  container name (Docker DNS → container IP on the right network).
- **Certificates, exactly:** a certificate is a *public*, CA-signed identity document
  for one exact name (subject/SAN, issuer — here Let's Encrypt, validity dates, public
  key). It contains no secret. The matching **private key** never leaves the server
  (Caddy data volume); trust comes from the browser proving the server possesses it
  during the TLS handshake, plus chain/name/expiry verification against pre-trusted
  roots. One server holds **many** certs (one per name; wildcard SANs possible);
  Caddy selects by SNI, obtained them automatically (ACME) and auto-renews. A wrong/
  unknown-name cert would fail browser verification even if encryption worked.
  Evidence on this server: issuer `Let's Encrypt YE2`, `Verify return code: 0`, external
  `ssl_verify_result=0`.
- **Routing logic as it looks (simplified from the real `Caddyfile`):**
  `cajachicacr.com { reverse_proxy app:8000 }` and
  `repo2.<server-ip>.sslip.io { reverse_proxy repo2-app-1:8000 }` — pseudocode:
  on SNI/Host match → present that name's cert → forward HTTP (plaintext, private
  network) to that upstream → return the response inside TLS; no match → no site.
  In the real config the prod site additionally splits `/health` and the WhatsApp
  webhook handles, all to the same `app:8000`; Repo2's block forwards every path.
- **Scale to ~1.000 apps (student's scenario, clarified):** the scalable shape is
  **one (or a few) proxy container(s) publishing host 443 + N backend app containers
  with no Caddy and no host ports**, config directory growing per hostname. Host
  `docker-proxy` is a dumb fixed L4 rule created at container start
  (host:443 → that Caddy container:443); it does not inspect names and never "chooses"
  an app per request — Caddy does. Per-app Caddy/Nginx containers are possible only as
  an *inner* layer behind the central entry (double proxy) or each on its own public
  port/IP; 1.000 of them cannot each own host 443. Practical limits are resources
  (CPU/RAM/bandwidth/DB, TLS handshake cost, file descriptors), config/cert volume
  (Let's Encrypt weekly per-domain issuance limits → wildcard certs at scale), and
  operating one config that must be validated/reloaded carefully — not a fixed route
  count (CDNs/LBs run this pattern at millions of hostnames, distributed).
- **Avoiding the single-point-of-failure in real life (curiosity question):** duplicate
  the reception point — several proxy instances on **different machines** behind a
  load balancer / health-checked DNS (anycast/CDN edge at large scale), app replicas
  behind them, deploy config safely (`validate` → graceful reload → rollbackable,
  Git-versioned), monitoring + auto-restart, draining on shutdown. Small projects
  consciously accept one proxy with restart policy + backup + rehearsed restore.
- **Container-replication nuance (final student synthesis, confirmed with this fix):**
  an image is a template; every container from it is an independent copy. On **one**
  host only one container can own the public socket (`0.0.0.0:443`) at a time — a second
  Caddy copy there is internal/standby (swap needs orchestration) and protects only
  against process failure (recreated from image+config in seconds), not host failure.
  True parallel replicas live on **other servers**, each publishing its own 443 behind
  the LB/DNS. "Several Caddys/Nginxes" in one fleet can also mean heterogeneous proxy
  software per machine, or different image *versions* as separate containers — only
  one of them owns a given host's 443. Ideal greenfield = dedicated proxy container
  (config as code, certs in its volume, networks planned); ours is the same pattern
  adapted by reusing the production stack's Caddy (runtime network connect; limitation
  documented in stage-13).
- **Student's final restated model (validated):** many apps may share the same internal
  port number; containerize Caddy as the single reception point publishing the server's
  443 and directing by name to the correct container; because it is an independent
  container built from an image, the reception point is replicable (on other hosts)
  when it fails. Next practical step remains **Phase 13 Session 2** (persistence, log
  limits, secrets). Memory synced after this entry (hash-compared, 0 drift); nothing
  committed or pushed.

---

## 2026-12-20 — End of day: concept Q&A + production-safety & public-access verification; memory synced; local `develop` unpushed

**Phase / Stage:** Phase 12/13 close-out for the day. Today's practical entries are
separate above (Stage 12 Session 3 rollback drill; Stage 13 Session 1 reverse proxy +
HTTPS). This entry records the rest of today's work: read-only connectivity
verification at session start, the concept explanations/Q&A at the student's request,
and two live verifications (production untouched; public URL reachable). Student
instructions in force all day: **work on branch `develop`; never push to GitHub/GitLab
without an explicit request** — obeyed (no push performed; today's docs are local
uncommitted changes on `develop`). Review format: simple no-code explanations first,
then technical follow-ups; formal comprehension review remains deferred by student
decision until the project finishes.

- **Session-start connectivity (read-only):** `git fetch github` + `git fetch gitlab`
  OK, local `develop` = `master` = both remotes at `b5feecd5` (content parity clean);
  SSH to Hetzner via the WSL alias `mi-vps` (`root` in WSL `/root/.ssh`; no such alias
  in the Windows config, IP kept out of the repo). Server `ubuntu-4gb-fsn1-1`,
  Repo2 healthy on `b5feecd5` (journal id 7), production healthy.
- **Concept Q&A (explained simply first, per student request):**
  1. *Rollback drill, no-code version:* "video-game save point" analogy — install a
     deliberately broken version on the test stack, pulse-check every 3 s, restore the
     previous good tag, back to healthy in 54.8 s total; production never touched.
  2. *Rollback tool/flow/how:* the real mechanism is the **`deploy` job in
     `.github/workflows/ci.yml`** (GitHub Actions), last stage of the flow after
     publish: SSH as `deploy` → save `PREV` → set new SHA `IMAGE_TAG` → `pull app` +
     `up -d` → `/health` loop 12 × 3 s → on failure restore `PREV`, pull/up again,
     journal `rollback`, pipeline red; on success journal `success`. Docker/Compose
     only executes the desired tag; the rollback decision lives in the job script.
     Today's drill was a manual SSH replica of that logic (local broken image).
  3. *Next step explained simply:* "front door with a padlock" — free public hostname +
     reverse proxy (porter) in front + HTTPS encryption; app stays internal.
     Student approved execution ("sí claro, hazlo").
  4. *Production-safety question ("does this harm caja-chica-bot?"):* re-verified live —
     prod `/health` ok, all 5 prod containers up 19 h (nothing restarted/recreated),
     Caddy `ip_forward=1` read-only check. Answer documented honestly: Phase 13 S1
     touched production only via (a) the additive, backed-up, validated `Caddyfile`
     site block with graceful reload and (b) the runtime network connect; no changes
     to prod code/compose/`.env`/DB/Redis/volumes. Caveats recorded in stage-13:
     runtime-only network attachment (lost if the prod stack is recreated — only
     Repo2's public access drops, prod unaffected) and the theoretical shared-network
     bridging surface of one container on both networks; fully reversible
     (restore Caddyfile backup + reload, optionally disconnect).
  5. *Public-access question:* student asked whether the project is reachable by URL —
     verified externally from WSL (outside the server): `https://repo2.<server-ip>.sslip.io/health`
     → ok, `/` → 200, certificate valid (`ssl_verify_result=0`). Full IP-bearing URL
     exists only in this chat and the server `Caddyfile`; repo/docs keep `<server-ip>`.
- **Final state at close (verified):** Repo2 `b5feecd5` healthy locally and over
  public HTTPS, journal ids 1–8, `.env` `deploy:deploy` 600; production
  `caja-chica-bot` healthy (5 containers + Caddy, 19 h uptime); local `develop`
  holds today's drill/Stage-13 docs **uncommitted and unpushed** per instruction.
- **Memory sync:** `C:\Repo2` ↔ `E:\Datos\IA\CICD - Project` hash-compared
  (docs + AGENTS/README + stage-12/13 screenshots, 46 files, 0 drift after syncing
  this entry and the execution-plan note).
- **Next session:** Phase 13 Session 2 — persistence (volume-survival proof), log
  rotation limits, secrets hygiene/scopes documentation. Pending student decision
  whenever they ask: commit/push today's local `develop` changes (pushing to
  `develop` would also trigger a new CD auto-deploy of the docs commit's image).

---

## 2026-12-20 — Stage 13 Session 1 COMPLETE: Repo2 public over HTTPS via the existing production Caddy (sslip.io + Let's Encrypt)

**Phase / Stage:** Phase 13 — Production Hardening · Stage 13 Session 1 — **reverse
proxy + HTTPS done**. Executed over SSH by the AI agent at the student's explicit
request, **local branch `develop` only, nothing pushed** (student instruction:
no uploads to the repos without asking). Review block deferred per the standing
student decision. Evidence: `screenshots/stage-13/session-1/01-reverse-proxy-https.txt`
(server IP redacted to `<server-ip>`).

- **Inventory first (read-only):** production Caddy is the container
  `caja-chica-bot-caddy-1` (`caddy:2-alpine`, host 80/443, config
  `/opt/caja-chica-bot/Caddyfile` bind-mounted to `/etc/caddy/Caddyfile`, certs in the
  `caddy_data` volume); it sat only on `caja-chica-bot_internal`, Repo2 only on
  `repo2_default`. No host Caddy binary/service. No DuckDNS account/token exists in
  the local files.
- **Design choice (owned-server adaptation):** reuse that Caddy instead of adding a
  second Nginx (would conflict on 80/443). Free hostname **sslip.io**
  (`repo2.<server-ip>.sslip.io`, resolves to the server IP, no account; the IP stays
  out of the repo). Additive site block appended to the production `Caddyfile`:
  `reverse_proxy repo2-app-1:8000` + the same security headers as the production site.
- **Safety sequence:** pre-checks (prod + Repo2 healthy, DNS resolves, site absent) →
  backup `/opt/caja-chica-bot/Caddyfile.bak-20261220-stage13` (sha256 matched) →
  append block → `caddy validate` OK (only a pre-existing fmt warning at line 6) →
  runtime `docker network connect repo2_default caja-chica-bot-caddy-1` →
  graceful `caddy reload` (container **not** recreated; still the same uptime).
  Auto-restore paths were wired for validate/reload failures; none triggered.
- **Result:** Let's Encrypt certificate issued automatically ~15 s after reload
  (issuer `YE2`, openssl `Verify return code: 0`); `https://repo2.<server-ip>.sslip.io/health`
  → `{"status":"ok","database":"ok"}`, `/` → 200, `http://…` → `308` to HTTPS.
  Verified again **externally from WSL** (outside the server): `/health` ok,
  root 200, `ssl_verify_result=0`. Production `https://cajachicacr.com/health`
  healthy before/after at every step. This closes the last open Phase 12 item
  (public `/health`, now over HTTPS).
- **Known limitation (documented in stage-13):** the `repo2_default` attachment is
  runtime-only (production compose intentionally untouched). If the production Caddy
  container is recreated, re-run the `network connect` one-liner; undo path = restore
  the Caddyfile backup + reload.
- **Docs updated locally on `develop` (uncommitted, not pushed):** stage-13
  (Session 1 items + limitation), execution-plan (Current Status, Phase 12 last item
  ticked, Phase 13 checklist/status, repo-state note), this entry, environment.md,
  README, AGENTS.md. Memory folder synced for these files (hashes verified).
- **Next session:** Phase 13 Session 2 — persistence (volume-survival proof), log
  rotation limits on all Repo2 services, secrets hygiene/scopes documentation.
  Review queue (when the deferred comprehension review resumes): reverse proxy vs
  direct exposure, why hostname is required for Let's Encrypt, TLS termination point.

---

## 2026-12-20 — Stage 12 Session 3 COMPLETE: rollback drill (recovery 54.8 s, journal id 8) + runbook written

**Phase / Stage:** Phase 12 — Deployment · Stage 12 Session 3 — **drill + runbook done**.
Executed over SSH by the AI agent at the student's explicit request (`hazlo`) on the
isolated Repo2 stack only (`/opt/repo2`, project `repo2`); production
`caja-chica-bot` not touched. Review block deferred per the standing student decision
(comprehension review after the project finishes). Evidence:
`screenshots/stage-12/session-3/01-rollback-drill.txt`.

- **Connectivity pre-check (read-only):** `git fetch github` + `git fetch gitlab` OK;
  local `develop` = `master` = both remotes at `b5feecd5`, diff empty. SSH via WSL
  alias `mi-vps` (`root` in WSL; Windows `~/.ssh/config` has no such alias) →
  `ubuntu-4gb-fsn1-1` Ubuntu 26.04.1. Live journal check: id 7 = `b5feecd5` success
  (`github-actions`, its 2026-12-19 CD auto-deploy — newer than the `ad354e14` the
  2026-12-19 docs closed with).
- **Drill method:** local-only broken image `erickdev8/mi-app:brokendrill1`
  (`FROM mi-app:b5feecd5` + `CMD sleep infinity`), built on the server, **never
  pushed to any registry**. As `deploy` in `/opt/repo2`: `IMAGE_TAG` →
  `brokendrill1` (14:27:41 UTC) → `docker compose -p repo2 up -d app` → deploy-job
  health loop (12 × 3 s) → **failed at 38.6 s** → restore `b5feecd5` → `pull app`
  + `up -d` → healthy on 2nd recovery attempt. **Total recovery 54.8 s.**
- **Journal:** entry **id 8** (`version: brokendrill1`, `status: rollback`,
  `environment_id: 2`, `deployed_by: rollback-drill`, message with measured time).
  Deviations from the job documented in the stage doc (local image ⇒ no registry
  pull for the broken tag; recovery loop until healthy instead of fixed sleep;
  entry recorded after verified recovery so it carries the measured time).
- **Post-state verified independently:** `IMAGE_TAG=b5feecd5`, `.env`
  `deploy:deploy` 600, `repo2-app-1`/`repo2-db-1` healthy, `/health` ok,
  production `https://cajachicacr.com/health` healthy (7 containers), broken image
  deleted locally. Reboot drill **not repeated** (already proven in Stage 11
  close-out on this shared host; execution-plan Phase 12 checklist already ticked).
- **Runbook written:** `docs/runbook-rollback.md` (3 steps: identify PREV from the
  journal → restore tag + `pull`/`up -d` as `deploy` → verify `/health`, prod, and
  record the `rollback` journal entry; exact commands).
- **Docs updated:** stage-12 (Session 3 section + checklists), execution-plan
  (Current Status, Phase 12 checklist/status, repo-state note), README, AGENTS.md
  status line. **No commit/push** (not requested; sync-only preference).
- **Next session:** Phase 13 Session 1 — Nginx/Caddy reverse proxy + free
  hostname/HTTPS for Repo2 (includes pending public-IP `/health` check), then
  backups + restore drill. Review queue: deferred comprehension review per student
  decision; candidate concepts when resumed: rollback branches (pull vs health),
  immutable tag vs `:latest` on the server.

---

## 2026-12-19 — End of day: CD over SSH validated twice (runs #179 + #180), repo synced, next rollback drill

**Phase / Stage:** Phase 12 — Deployment · Stage 12 Session 1 complete. End of day on
`develop` + `master` synced with both remotes.

- **Run #179** (`e50f0e8`, develop `e50f0e8d`): **success** — lint/test/security/docker/
  **deploy**; first automatic deploy → `/opt/repo2` `e50f0e8d`, journal **id 5**.
- **Run #180** (`ad354e1`, develop `ad354e14`, traceability docs): **success** — incl.
  **deploy**; second automatic deploy → `/opt/repo2` **`ad354e14`**, journal **id 6**
  (`deployed_by: github-actions`); production healthy. Confirms every push to `develop`
  auto-deploys its own image tag.
- **State at close:** server `/opt/repo2` running `ad354e14` healthy (only
  `127.0.0.1:8001`), journal ids 1–6; production `caja-chica-bot` healthy; local =
  `github` = `gitlab`, `develop` = `master` = `ad354e1`; docs + README + AGENTS +
  screenshots verified in sync with the memory folder; working tree clean.
- **Next session:** Stage 12 Session 3 — rollback drill + runbook (deliberately broken
  tag → healthcheck fails → automatic rollback; measure recovery time); then Stage 13
  (HTTPS for Repo2 / backups).

---

## 2026-12-19 — Stage 12 Session 1 COMPLETE: first automatic CD deploy via push (run #179, e50f0e8d, journal id 5)

**Phase / Stage:** Phase 12 — Deployment · Stage 12 Session 1 — **validated end-to-end**.
Student authorized the push. Evidence:
`screenshots/stage-12/session-1/02-first-auto-deploy.txt`.

- Pushed `e50f0e8` (CD over SSH implementation) to `develop` (`0b62cf5..e50f0e8`) on
  `github` + `gitlab`.
- GitHub Actions run **#179** (`50533294869`, develop `e50f0e8d`) = **success**:
  `lint`, `test`, `security`, `docker`, **`deploy`** green; `smoke-test` skipped (no tag).
  Multi-arch image `erickdev8/mi-app:e50f0e8d` published.
- **Automatic deploy (no manual step):** the `deploy` job SSH'd as `deploy` with the
  deploy key → `/opt/repo2` `IMAGE_TAG=e50f0e8d` → `docker compose -p repo2 pull app` +
  `up -d` → health loop OK → journal recorded **id 5** (`e50f0e8d`, prod, success,
  `deployed_by: github-actions`).
- Verified: `repo2-app-1` healthy on `erickdev8/mi-app:e50f0e8d`; `repo2-db-1` healthy;
  `GET 127.0.0.1:8001/health` → `{"status":"ok","database":"ok"}`; production
  `cajachicacr.com/health` healthy; 5 `caja-chica-bot` containers untouched.
- `master` fast-forwarded to `e50f0e8` and pushed to both remotes; this traceability docs
  commit is pushed to `develop` + `master` the same way.

**Next single step:** Stage 12 Session 3 — rollback drill + runbook (deploy a broken tag
→ healthcheck fails → automatic rollback; record recovery time); `curl` public health in
Phase 13.

---

## 2026-12-19 — Stage 12 Session 1: CD over SSH implemented (deploy job + secrets + simulated deploy)

**Phase / Stage:** Phase 12 — Deployment · Stage 12 Session 1 (in progress). Work on
`develop` only; **no push to `github`/`gitlab`** (waiting for student authorization).
Evidence: `screenshots/stage-12/session-1/01-cd-ssh-setup.txt`.

- **Server prep:** `ansible/site.yml` new task (tag `repo2`): `/opt/repo2` owned by
  `deploy:deploy` recursively (`.env` stays 600). Check `changed=1`, apply `changed=1`,
  run 2 `changed=0`; verified `deploy` can run `docker compose -p repo2 ps`.
- **Deploy key:** dedicated ed25519 key (`repo2-cd-github-actions`) generated in WSL;
  public key added to `/home/deploy/.ssh/authorized_keys` (2 keys: personal + CD); SSH
  login as `deploy` with the CD key tested (`CD-KEY-OK`, docker compose works).
- **Workflow `.github/workflows/ci.yml`:** new job `deploy` (`needs: [docker,
  smoke-test]`; `if: always() && github.event_name == 'push' && needs.docker.result ==
  'success' && (needs['smoke-test'].result == 'success' || needs['smoke-test'].result ==
  'skipped')`) — never from PRs; runs on push to `develop` and release tags. Steps:
  install SSH key from `secrets.DEPLOY_SSH_KEY` + `ssh-keyscan secrets.DEPLOY_HOST` →
  `ssh deploy@host` runs a remote script: save `PREV=IMAGE_TAG` → set new short-SHA tag →
  `docker compose -p repo2 pull app` (restore `PREV` if pull fails) → `up -d` → health
  loop (12×3 s `curl 127.0.0.1:8001/health`) → record in journal (`success` or
  `rollback`, `deployed_by: github-actions`) → on failure restore `PREV`, pull + `up -d`,
  record `rollback`, exit 1. YAML parsed OK; remote script `bash -n` OK.
- **GitHub repo secrets:** created via API (values never printed): `DEPLOY_HOST`,
  `DEPLOY_USER`, `DEPLOY_SSH_KEY` → HTTP 201 each; existing secrets unchanged.
- **Simulated run of the same remote script** (CD key, current develop head image
  `0b62cf5b`): `Deploy: 1a1f0c55 -> 0b62cf5b` → pulled → `repo2-app-1` recreated healthy
  → health ok → `Deploy OK: 0b62cf5b` → journal **id 4** (`0b62cf5b`, prod, success,
  `deployed_by: github-actions`); production healthy.
- **Pending:** commit + push to `develop` (requires student authorization) to run the
  real pipeline `deploy` job end-to-end; rollback drill = Session 3.

**Next single step:** push the Stage 12 changes to `develop` (with authorization) and
watch the `deploy` job in the GitHub Actions run; verify image tag + journal entry.

**Commit / push:** local commit on `develop` only; no external push.

---

## 2026-12-19 — Stage 11 close-out: UFW enabled + reboot window; Stage 11 complete (operational)

**Phase / Stage:** Phase 11 — Linux Server Administration + Ansible · Stage 11 Session 2
follow-up + close-out. Student approved the 3 pending items ("ok adelante"). Work on
`develop` only; **no push to `github`/`gitlab`**. Evidence:
`screenshots/stage-11/session-2/02-ufw-and-reboot.txt`.

- **UFW added to `ansible/site.yml`** (tag `ufw`; README updated): default deny incoming,
  default allow outgoing, allow 22/80/443 before enabling, then `ufw --force enable`.
  `--check` OK (commands skipped in sim). Apply: `changed=4 failed=0` → `ufw status
  verbose`: **active**, default deny incoming / allow outgoing, 22+80+443 ALLOW IN
  (v4+v6). Second run: **`changed=0`** (idempotent). Verified after UFW: external
  `https://cajachicacr.com/health` healthy, Repo2 `/health` ok, SSH root + `deploy` OK.
- **Reboot window:** production + Repo2 services all `restart: unless-stopped`, docker
  enabled. `systemctl reboot` at 13:19:52 local → SSH reconnect 13:20:52 (**~60 s**),
  uptime 1 min. All **7 containers back up** (repo2-app-1, repo2-db-1, caja-chica-bot-app-1
  healthy; caddy, redis, worker, beat up; redis healthy). `repo2 /health` →
  `{"status":"ok","database":"ok"}`; production `cajachicacr.com/health` healthy (also
  from the PC). UFW active, swap 2G active, `reboot-required` **cleared**, `sshd -T` →
  `passwordauthentication no` / `permitrootlogin prohibit-password`, fail2ban active +
  enabled, `deploy` login works.
- **Root login:** kept `prohibit-password` (recommended; disabling it would first require
  giving `deploy` sudo — not done).
- **Status:** Stage 11 **complete on operational scope** (remaining Mentor Questions /
  comprehension answers stay deferred by student decision; fresh-server destroy/recreate
  drill not applicable to the owned production server).

**Next single step:** Stage 12 — CD over SSH: add the `deploy` job to GitHub Actions
(scoped deploy key; SSH → update `IMAGE_TAG` → `docker compose -p repo2 pull app` + `up -d`
→ `curl /health` → rollback to previous tag on failure) so a push to `develop` deploys
automatically. Needs GitHub repo secrets created by the student (I will guide).

**Commit / push:** local docs commit on `develop` only; no external push.

---

## 2026-12-19 — Repo2 redeploy: image 1a1f0c55 (develop/master 1a1f0c5) on /opt/repo2

**Phase / Stage:** Phase 10 — Session 2 follow-up · student asked to deploy the updated
image. Work on `develop` only; **no push to `github`/`gitlab`**. Evidence:
`screenshots/stage-10/session-2/03-repo2-redeploy-1a1f0c55.txt`.

- Source: `develop` = `master` = `1a1f0c5` on local + `github` + `gitlab`; GitHub Actions
  run #175 green; image `erickdev8/mi-app:1a1f0c55` multi-arch (amd64 + arm64).
- Deploy on `/opt/repo2`: `.env` `IMAGE_TAG` `59bb6ca2` → `1a1f0c55` (mode 600 preserved;
  secrets never printed); `docker compose -p repo2 config --quiet` OK → `pull app` →
  `up -d` (`repo2-app-1` recreated, `repo2-db-1` stayed up). Both **(healthy)**;
  published only on `127.0.0.1:8001`.
- `GET /health` → `{"status":"ok","database":"ok"}`; journal: `POST /api/deployments`
  with `X-API-Key` → **201**, deployment **id 3** (`1a1f0c55`, prod, success); list
  shows ids 3, 2, 1.
- Production untouched: 5 `caja-chica-bot-*` containers unchanged, 80/443 Caddy,
  `cajachicacr.com/health` healthy.

**Commit / push:** local docs commit on `develop` only; no external push.

---

## 2026-12-19 — Stage 11 Session 2: safe hardening applied with Ansible (deploy user, swap, SSH keys-only, fail2ban)

**Phase / Stage:** Phase 11 — Linux Server Administration + Ansible · Stage 11 Session 2
(owned-server adaptation). Student approved the safe first cut. Work on `develop` only;
**no push to `github`/`gitlab`**. Evidence:
`screenshots/stage-11/session-2/01-ansible-hardening.txt`.

**Scope applied (explicit approval):** non-root `deploy` user (docker group, key-only),
2 GB swapfile (persisted), SSH hardening (`PasswordAuthentication no`, keys only),
`fail2ban` sshd jail. **NOT touched** (need separate approval): UFW, apt upgrade/reboot
(`reboot-required` remains), root login (kept `prohibit-password`), `/opt/caja-chica-bot`,
`/opt/repo2`, containers.

**Control node (WSL):** Ansible cannot run natively on Windows → WSL Ubuntu 24.04 as root,
`ansible-core 2.16.3` installed with apt. The Windows key is passphrase-protected (works
via Windows agent), so a dedicated WSL key `/root/.ssh/id_ed25519_repo2` was generated and
its public key authorized on server root (`authorized_keys` now 2 keys, mode 600); WSL
`/root/.ssh/config` has alias `mi-vps` (HostName = server IP, kept out of the repo).
`ansible -m ping all` → `pong`. Note: `/mnt/c` is world-writable for Ansible, so the
playbook is run from a copy at `/root/repo2-ansible`.

**Repo artifacts:** `ansible/ansible.cfg`, `ansible/inventory.ini` (host alias `mi-vps`,
no IP), `ansible/site.yml` (tags: `user`, `swap`, `ssh`, `fail2ban`),
`ansible/files/deploy_authorized_key.pub` (public key, not a secret), `ansible/README.md`.

**Runs:**
- `ansible-playbook site.yml --check --diff` (dry run, **no changes**): `changed=5 failed=0`
  — previewed deploy user, swapfile, `/etc/fstab` swap line, SSH drop-in, fail2ban package.
- Apply run 1: `ok=18 changed=12 failed=0`.
- Apply run 2 (idempotency): `ok=14 changed=0 failed=0` — second run changed nothing.

**Verified after apply:**
- `sshd -T`: `passwordauthentication no`, `pubkeyauthentication yes`,
  `permitrootlogin prohibit-password`, `kbdinteractiveauthentication no`,
  `permitemptypasswords no`; drop-in `/etc/ssh/sshd_config.d/99-repo2-hardening.conf`.
- `fail2ban`: active + enabled; jail `sshd` active (2 currently banned, 3 total).
- `deploy` user: uid 1000, groups `deploy` + `docker`; `/home/deploy` 750, `.ssh` 700,
  `authorized_keys` 600; SSH login as `deploy` with key works and `docker ps` works.
- Swap: `/swapfile` 2G active (600 root:root) + `/etc/fstab` line; RAM 2.4 GiB available.
- Repo2 `/health` → `{"status":"ok","database":"ok"}`; production
  `cajachicacr.com/health` → healthy; all 7 containers unchanged/healthy.

**Next single step:** decide the remaining hardening items (UFW, reboot window for the
`reboot-required` updates, optional root-login disable after deploy user) — separate
explicit approval; then Stage 12 — CD over SSH (auto-deploy `/opt/repo2` from the
pipeline) or close-out of Stage 11.

**Commit / push:** local docs commit on `develop` only; no external push.

---

## 2026-12-19 — Stage 11 Session 1: read-only Linux baseline on the owned server

**Phase / Stage:** Phase 11 — Linux Server Administration + Ansible · Stage 11 Session 1
(owned-server adaptation) — **read-only baseline, no changes made**. Work on `develop`
only; **no push to `github`/`gitlab`**. Evidence:
`screenshots/stage-11/session-1/01-linux-baseline.txt`.

**Read-only SSH inventory (only reads; temp script removed after run):**

| Area | Finding |
|---|---|
| OS / kernel / uptime | Ubuntu 26.04.1 LTS (`resolute`), kernel `7.0.0-30-generic`, `x86_64`, up 102 days; **`/var/run/reboot-required` present (YES)** |
| Resources | 3.7 GiB RAM (2.4 GiB available), **swap 0**, disk 38G / 25G available (31% used) |
| Users / permissions | **no regular user** (UID ≥ 1000); root only; `passwd -S root` → `L` (password locked); sudo group empty; `/home` empty; **no `app` user** |
| unattended-upgrades | installed `2.12ubuntu9`, **enabled + active**; apt-daily timers enabled+active; `20auto-upgrades` both `1`; allowed origins distro + security + ESM; next runs 21:43 / 06:43 UTC |
| SSH effective (`sshd -T`) | port 22; `permitrootlogin prohibit-password`; `pubkeyauthentication yes`; **`passwordauthentication yes`** (gap); `kbdinteractiveauthentication no`; `permitemptypasswords no`; `maxauthtries 6`; `sshd_config.d/` empty; root `authorized_keys`: 1 `ssh-ed25519` key, perms `700`/`600` |
| Firewall | `ufw` installed but **inactive**; `iptables` INPUT policy ACCEPT (1 rule; 29 total incl. Docker); nftables has Docker NAT (80/443→Caddy; `127.0.0.1:8001`→repo2 app). Public listeners: 22, 80, 443 (+ loopback 8001, DNS 53) |
| Docker | 29.8.0, Compose v5.5.1; `/usr/bin/docker` from **`docker-ce-cli` via apt** (`download.docker.com/linux/ubuntu resolute stable`), **not snap**; docker enabled+active |
| Compose projects | `caja-chica-bot running(5)` (`/opt/caja-chica-bot/docker-compose.prod.yml`); `repo2 running(2)` (`/opt/repo2/docker-compose.yml`) — both healthy |
| Other | `cloud-init-hotplugd.service` failed (pre-existing, observation only) |

**Observations / gaps (documented, NOT changed):** SSH password auth still enabled;
ufw inactive (host protection relies on Hetzner Cloud firewall); root-only user (no
deploy user); reboot-required marker present (no reboot — production); no swap; failed
cloud-init-hotplugd unit. **No production change applied.**

**Next single step:** turn these findings into a small hardening plan and get explicit
approval before touching production (SSH password auth off, ufw/firewall, deploy user,
reboot window); then encode it in the `ansible/` playbook and run it in check mode
first.

**Commit / push:** local docs commit on `develop` only; no external push.

---

## 2026-12-19 — Push + redeploy: develop/master at 59bb6ca, CI green, repo2 updated to 59bb6ca2

**Phase / Stage:** Phase 10 — VPS Provisioning · Stage 10 Session 2 follow-up. Student
requested: push develop, run tests, deploy, leave code on `develop` + `master`.

- Local tests: `py -3.11 -m pytest -q` → **45 passed, 5 skipped**.
- `develop` pushed to `github` + `gitlab` (`0fe49d9..59bb6ca`, commits `ea874a4` Repo2
  isolated stack docs/evidence + `59bb6ca` CURRENT STATUS consolidation). `master`
  fast-forwarded to `59bb6ca` and pushed to both remotes. Both branches + both remotes at
  **`59bb6ca`**.
- GitHub Actions run **`50521021881`** (develop @ `59bb6ca2`) = **success** (lint, test,
  security, docker; smoke-test skipped — no tag). Multi-arch image
  `erickdev8/mi-app:59bb6ca2` published (Docker Hub: linux/amd64 + linux/arm64).
- **Deployed on `/opt/repo2`:** `.env` `IMAGE_TAG` `0fe49d99` → `59bb6ca2` (mode 600
  preserved; secrets never printed); `docker compose -p repo2 config --quiet` OK →
  `pull app` → `up -d` (only `repo2-app-1` recreated; db stayed up) →
  `repo2-app-1` **healthy** on `erickdev8/mi-app:59bb6ca2`, `repo2-db-1` healthy,
  published only on `127.0.0.1:8001`. `GET /health` → `{"status":"ok","database":"ok"}`.
  Journal: `POST /api/deployments` with `X-API-Key` → **201**, deployment **id 2**
  (`59bb6ca2`, prod, success). Production untouched (`cajachicacr.com/health` healthy).
- Evidence: `screenshots/stage-10/session-2/02-repo2-redeploy-59bb6ca.txt`.
- Traceability docs commit pushed to `develop` + fast-forwarded to `master` the same way
  (this entry).

**Commit / push:** pushed to `github` + `gitlab` on `develop` and `master` (student
requested this push).

---

## 2026-12-19 — Repo2 isolated stack deployed on the owned server (`/opt/repo2`, 127.0.0.1:8001)

**Phase / Stage:** Phase 10 — VPS Provisioning with Terraform + cloud-init · Stage 10
Session 2 (owned-server path) — **isolated Repo2 deployment**. Work on `develop` only;
**no push to `github`/`gitlab`** (student asked to hold it); no secret shown.

**What was done (following the local Hetzner guide, option A — SSH tunnel):**
- Phase 0 read-only preflight: production healthy (`cajachicacr.com/health` ok), 2.5 GiB
  RAM / 26 GB disk free, only 22/80/443 public, `/opt/repo2` empty.
- Files created in `/opt/repo2` (own directory; nothing in `/opt/caja-chica-bot` touched):
  `docker-compose.yml` (`name: repo2`; app `erickdev8/mi-app:${IMAGE_TAG}`; port
  **`127.0.0.1:8001:8000`**; `postgres:16` internal only; own volume `postgres_data`;
  `schema.sql` mounted into initdb; `depends_on` healthy), `schema.sql` (copy of repo),
  `README.md` (ops notes, placeholders, no IP), `.env` (**chmod 600**, root:root; fresh
  random `POSTGRES_PASSWORD` + `API_KEY` generated server-side with `openssl rand`; never
  printed; `IMAGE_TAG=0fe49d99`).
- Deploy: `docker compose -p repo2 config --quiet` OK → `pull app` (image
  `erickdev8/mi-app:0fe49d99`, immutable SHA tag) → `up -d` → network
  **`repo2_default`**, volume **`repo2_postgres_data`**, containers **`repo2-db-1`** and
  **`repo2-app-1`** both **(healthy)**.
- Verification: `GET 127.0.0.1:8001/health` → `{"status":"ok","database":"ok"}`; `GET /`
  → 200; `GET /api/deployments` → `[]`; `POST /api/deployments` with `X-API-Key` → **201**
  (deployment **id 1**, version `0fe49d99`, environment `prod`, status `success`,
  message "first isolated deploy in /opt/repo2 (127.0.0.1:8001)"); POST valid payload
  **without key → 401**; `/api/stats` reflects 1/100 %. Listener only
  **`127.0.0.1:8001`** (`ss -tlnp`), never `0.0.0.0`.
- Isolation / exposure check from the PC: public `IP:8001/health` → curl exit 7 (no
  answer); SSH tunnel `ssh -L 8001:127.0.0.1:8001 root@<server> -N` →
  `http://localhost:8001/health` → **HTTP 200**. Production: 5 `caja-chica-bot-*`
  containers unchanged, 80/443 still Caddy, `cajachicacr.com/health` healthy.
- Evidence: `screenshots/stage-10/session-2/01-repo2-isolated-compose.txt`.

**Decisions made:** option A (private `127.0.0.1:8001` + SSH tunnel), image pinned to
immutable tag `0fe49d99`, fresh server-side secrets in `/opt/repo2/.env` (600), own
Compose project/network/volume; 80/443/Caddy/production untouched; no new billable
resource (ADR-0005).

**Next single step:** Stage 11 Session 1 (owned-server adaptation) — read-only Linux
baseline over SSH (unattended-upgrades, users, sshd config, ufw/iptables, Docker apt
origin) before changing anything; then the Ansible bootstrap, scoped so production is
never disrupted.

**Commit / push:** local docs commit on `develop` only; **no external push** (held per
student instruction).

---

## 2026-12-19 — Repo integration: develop + master pushed to both remotes, CI green, image published

**Phase / Stage:** Phase 10 — VPS Provisioning with Terraform + cloud-init · Stage 10
Session 0 closed, Session 1 complete. First external push of the day (student request);
still on `develop` for future work.

- Local tests: `py -3.11 -m pytest -q` → **45 passed, 5 skipped** (run on `develop` and
  again on `master` after the merge).
- `develop` pushed to `github` + `gitlab` (`ce6ed86..6005873`).
- `github/master` had advanced with 3 Dependabot merges from 2026-12-18 (#78
  `python:3.15-slim` digest-pinned; #79 `actions/checkout@v7`; #80
  `actions/setup-python@v7`). Pulled into local `master` (fast-forward to `6ebd53c`),
  then `develop` merged into `master` = `ad30a57`; pushed to `github`
  (`6ebd53c..ad30a57`) and `gitlab` (`eae9fc2..ad30a57`). `develop` was then
  fast-forwarded to `ad30a57` so both branches share the Dependabot bumps.
- GitHub Actions run `50518215794` (push to `develop` @ `6005873`) = **success**:
  lint, test, security, docker green; smoke-test skipped (branch push, no release tag).
- Image: `erickdev8/mi-app:6005873d` (8-char short SHA) published multi-arch; Docker
  Hub confirms `linux/amd64` + `linux/arm64` (updated 2026-12-19T17:39Z). No release tag
  created (app code unchanged today).
- Traceability: this docs commit pushed to `develop` + `master` the same way; both
  remotes end at the same SHAs and `git diff develop master` = 0 (content parity).

---

## 2026-12-19 — Session 0 close-out + Session 1 start: comprehension deferred, Read-only token confirmed, quotas recorded

**Phase / Stage:** Phase 10 — VPS Provisioning with Terraform + cloud-init · Stage 10
Session 0 **closed**; Session 1 **complete** (cost alert set). `develop` only; no merge to
`master`, no push to `github`/`gitlab`; no secret shown.

**Decision (student, 2026-12-19):** the six Terraform comprehension answers are **deferred**
— the student's plan is to finish the project to 100 % first and then review/understand it
together. Not a blocker for the build; the questions stay in the session-log for later.

**Read-only token write-rejection check (done, safe):**
- Write attempt: `DELETE /v1/servers/999999999` (nonexistent ID) → **HTTP 403
  `forbidden`** (permission denied). Nothing existed or was deleted; with a Read & Write
  token it would have been 404.
- Read: `GET /v1/servers/165029892` → **HTTP 200** — `ubuntu-4gb-fsn1-1`, `running`,
  `cx23`. So the token reads but cannot write: guardrail #1 confirmed; `prevent_destroy`
  is guardrail #2. Evidence: `screenshots/stage-10/session-0/03-token-readonly-check.txt`.

**Session 1 — Account & quotas (adapted to the owned Hetzner path):**
- No new cloud account or trial: the owned Hetzner project `caja-chica-bot` already exists
  (Oracle card path not used). Live limits recorded: **1 server** CX23 #165029892 in
  `fsn1` (2 vCPU / 4 GB / 40 GB, `x86_64`, Ubuntu 26.04.1 LTS), **$6.49/month already
  paid before this project**; no new billable resource created; Read-only token blocks
  any write from Terraform.
- **Budget/cost alert (done):** the student set the per-project email cost alert in
  **Console → Usage** (`console.hetzner.com/usage`) — a notification, not a hard cap
  (Hetzner has no usage/cost API). Screenshot moved from Desktop `Usage.png` to
  `screenshots/stage-10/session-1/01-hetzner-usage-cost-alert.png`
  (1085×583 PNG). Session 1 complete.

**Next single step:** build the isolated Repo2 Compose project in `/opt/repo2` bound to
`127.0.0.1:8001` (never 80/443, never `/opt/caja-chica-bot`).

**Commit / push:** local docs commit on `develop` only; no external push.

---

## 2026-12-19 — End of day: Phase 10 Session 0 complete (owned Hetzner adopted) + presentation update

**Phase / Stage:** Phase 10 — VPS Provisioning with Terraform + cloud-init · Stage 10
Session 0 — **complete** (functionally; optional write-rejection check + student's six
verification answers remain). Whole day on `develop` only: **no merge to `master`, no
push to `github`/`gitlab`**; no secret shown in chat/docs.

**Today's local commits (develop):**

| Commit | Scope |
|---|---|
| `0e772d2` | docs(stage-10): record Hetzner inventory and Session 0 progress — provider gate resolved, read-only SSH preflight, `/opt/repo2` created, 5 concepts (ports/internet), evidence 01 |
| `cb35c2c` | docs(stage-10): close Terraform vocabulary and ADR reading gate — ADR-0009/0005/0016 read in full, CLI v1.17.2 verified, provider/resource/state/plan/apply/destroy, evidence in session-log |
| `7036188` | feat(stage-10): adopt owned Hetzner server with Terraform — `infra/`, `import` 165029892, `plan` = `No changes`, evidence 02 |
| this commit | docs: end-of-day consolidation of the whole 2026-12-19 (this entry + stale-status fixes) |

**Presentation (Desktop, not part of the repo):**
- `C:\Users\XPC\Desktop\Mapa DevOps de un HTML a Kubernetes.pptx` — added **4 slides** to
  the FUNDAMENTOS block, right after slide 4 and before "LAS SEIS RUTAS" (now slides 5–8;
  30 → 34 slides): **127.0.0.1 vs 0.0.0.0**, **Publicado vs interno**, **¿Por qué 80 y 443
  a la vez?**, **El túnel SSH: una ventana privada**. Same style (colors/Aptos/rounded
  cards). The original 30 slides and their notes were verified text-identical (nothing
  deleted); original backup kept in temp (`Mapa DevOps - ORIGINAL (backup).pptx`).
  Public IP never written in the slides (`root@servidor` placeholder).

**Secrets handling (no value ever shown):**
- Hetzner Cloud API token created with **Read-only** permission (`Read`, GET only) in the
  `caja-chica-bot` project. Stored only in `C:\Repo2\.env` as `TF_VAR_hcloud_token=...`
  (`.env` is gitignored, line 26). Validated: 1 line, marker replaced, 64 alphanumeric
  chars, no quotes/spaces, not staged. `infra/terraform.tfstate` and `infra/.terraform/`
  ignored by `infra/.gitignore`. The Read-only token is the first guardrail; the second
  is `prevent_destroy = true` in `hcloud_server.owned`. A write-rejection test is still
  optional/pending (not run).

**State at end of day (verified):**
- `terraform fmt -check` clean; `init` (provider `hetznercloud/hcloud` v1.72.0);
  `validate` valid; `plan` before import = `+ create` (stopped, **no apply**); `import`
  → successful; final `plan` = `No changes. Your infrastructure matches the
  configuration.` No billable VM created; production `caja-chica-bot` untouched.
- `develop` = `7036188` (plus this docs commit) → **ahead** of `github/develop` and
  `gitlab/develop` (both still `ce6ed86`). Local `master` and both remote `master`s remain
  at `eae9fc2` (2026-12-18 state). No push was done.
- Memory folder `E:\Datos\IA\CICD - Project` synced; memory-only files preserved.

**Pending for next session (in order):**
1. Student's own answers to the six Terraform verification questions (session-log,
   2026-12-19 continuation).
2. Optional read-only-safe write-rejection check (confirm Hetzner rejects a write with
   the token) — read-only-safe, no change.
3. **Stage 10 Session 1:** record budget/quotas, then the isolated Repo2 Compose project in
   `/opt/repo2` bound to `127.0.0.1:8001` (never 80/443, never `/opt/caja-chica-bot`).

**Never:** `apply` with `+ create` (billable VM), `destroy` on the owned server.

**Commit / push:** local commit on `develop` only; no external push.

---

## 2026-12-19 — Phase 10 Session 0 (continuation 2): `infra/` created, server adopted

**Phase / Stage:** Phase 10 — VPS Provisioning with Terraform + cloud-init · Stage 10
Session 0 — **in progress**. Work on `develop` only: no merge to `master`, no push to
`github`/`gitlab`. No secret shown in chat/docs.

**Work session (single step completed):**
- The Hetzner Cloud API token was created with **Read-only** permission in the console
  (GET only; user setup): it can read/import/plan but cannot change or delete anything,
  so even a wrong `apply` would be rejected by Hetzner. (An actual write-rejection call
  is still an optional pending check — not run today.) Loaded from the root `.env` as `TF_VAR_hcloud_token`
  into the process environment only; `.env` is ignored (`.gitignore` line 26),
  `infra/terraform.tfstate` and `infra/.terraform/` are ignored by `infra/.gitignore`.
- Created `infra/` with: `versions.tf` (pin `hetznercloud/hcloud` ~> 1.45, provider
  token from the sensitive variable, `required_version >= 1.5`), `main.tf`
  (`data "hcloud_server" "owned"` + one `resource "hcloud_server" "owned"` with
  `prevent_destroy = true` and `ignore_changes` for production-managed attributes),
  `outputs.tf` (id/name/status read-only), `.gitignore` (state/cache/token never
  committed).
- `terraform fmt -check` → clean. `terraform init` → installed provider v1.72.0 and
  wrote `.terraform.lock.hcl`. `terraform validate` → valid.
- **First `plan` (before import)** correctly proposed `+ create` — one new billable
  VM. That was the red flag; **no `apply` was run**.
- `terraform import hcloud_server.owned 165029892` → successful (writes local state
  only; does not touch the cloud).
- **Second `plan` (after import)** → `No changes. Your infrastructure matches the
  configuration.` Success criterion met: the owned VM is adopted, nothing created or
  deleted; `caja-chica-bot` untouched.
- Evidence: `screenshots/stage-10/session-0/02-terraform-adopt.txt` (full outputs,
  token never printed).

**Decisions made:** the Read-only token is the primary safety net; `prevent_destroy`
is the second. The `data` source verifies the real server exists before adoption.
The `ignore_changes` list keeps the production-managed attributes out of `plan`.

**Next single step:** verify the Read-only token really rejects a write (optional
read-only-safe check), then move to Stage 10 Session 1: budget/quotas record and/or
define the isolated Repo2 Compose project in `/opt/repo2` at `127.0.0.1:8001` —
still no 80/443, never touching `/opt/caja-chica-bot`. The six student verification
answers from the previous entry also remain pending.

**Commit / push:** local commit on `develop` only; no external push.

---

## 2026-12-19 — Phase 10 Session 0 (continuation): Terraform vocabulary closed

**Phase / Stage:** Phase 10 — VPS Provisioning with Terraform + cloud-init · Stage 10
Session 0 (provider decision gate) — **in progress**. Work on `develop` only: no merge to
`master`, no push to `github`/`gitlab`.

**Review (six Terraform terms, v4 cycle — read from ADR-0009, ADR-0005, ADR-0016 in full):**

| # | Concept | Canonical explanation / analogy | Connection | Comprehension check + verification Q&A | Verdict |
|---|---|---|---|---|---|
| 1 | Provider | Plugin that translates HCL into calls to the provider's **API**. Terraform acts **from outside**: it never SSHes into the machine to create it. Translator between your recipe (HCL) and the company's control panel. | ADR-0009 split: Terraform → Hetzner Cloud API; Ansible → inside over SSH in Phase 11. Chosen provider: `hetznercloud/hcloud`. | "¿Terraform entra por SSH?" → No: habla con la API; el 22 es para administrar/Ansible. Q: "Si el proveedor es Hetzner, ¿con qué habla Terraform?" → con la API de Hetzner Cloud, no con el puerto 22. | 📖 Explained — student verification pending |
| 2 | Resource | An object Terraform manages, declared in HCL (`resource "hcloud_server" "repo2" {...}`). The block describes the **desired** object; the real one may already exist. The form describes the piece; the state is the receipt. | ADR-0005/0009: to adopt the owned server we declare a resource and use `terraform import`, not `apply` creating a second VM. | "¿Declarar un resource crea el servidor?" → No, solo lo describe; quien actúa es `apply`. Q: "¿Cómo adoptamos el servidor que ya existe sin crear otro?" → `terraform import` vincula el resource al ID real. | 📖 Explained — student verification pending |
| 3 | State | `terraform.tfstate`: Terraform's memory, the map between HCL resource names and real provider IDs. Without it Terraform does not know the server exists. Local JSON; normally not committed (IDs, team setups use a remote backend). The receipts folder. | `import` writes the owned server into state; that is why `plan` afterwards should say "no changes" if HCL matches reality. | "¿Si borro el state, Terraform sabe que el servidor existe?" → No: deja de gestionarlo (no lo borra). Q: "¿Si state y realidad difieren?" → `plan` propone update/replace. | 📖 Explained — student verification pending |
| 4 | `plan` | Read-only dry run: compares HCL + state vs reality through the API and prints a diff (`+ create`, `~ update`, `- destroy`). Changes nothing, costs nothing. Check the map before moving furniture. | ADR-0005 gate: never `apply` without reviewing `plan`; this is how we prove no second billable VM appears. | "¿`plan` modifica algo?" → No. Q: "¿Qué dice `plan` si el resource importado coincide con la realidad?" → "No changes". | 📖 Explained — student verification pending |
| 5 | `apply` | Executes the plan: makes API calls until reality matches the desired state. Creates/updates/deletes. This is where a new billable VM would appear if we got it wrong. Actually moving the furniture. | On the owned server, after `import`, `apply` should be a no-op; any `+ create` is a red flag to stop. | "¿`apply` es automáticamente reversible?" → No: se confía en revisar `plan` y en el state. Q: "¿Cuándo podríamos crear una VM cobrable por error?" → si `apply` ve un resource que no está en el state (sin importar). | 📖 Explained — student verification pending |
| 6 | `destroy` | Removes the resource from state and asks the provider to delete the **real** object. Returning the keys and cancelling the service. | ADR-0005: **not** part of this project's happy path on the owned server — deleting that resource could delete the VM hosting caja-chica-bot. Practice `destroy` only in an isolated lab, never on the owned server. | "¿Vamos a correr `destroy` sobre el servidor de Hetzner?" → No. Q: "¿Qué borra `destroy`: el state o el recurso real?" → ambos. | 📖 Explained — student verification pending |

**Work session (today's single step completed):**
- Read ADR-0009 (IaC split), ADR-0005 (zero cost) and ADR-0016 (product-first) **in full**.
  Key chain: product first → stack → infra sized from the product; Terraform manages from
  outside via API, Ansible configures inside via SSH; $0 incremental cost is absolute.
- Verified Terraform CLI already installed locally:
  `E:\Datos\tools\terraform\terraform.exe` → `Terraform v1.17.2 on windows_amd64`
  (upstream announces 1.17.3; not installed — no need, no cost). `terraform -version`
  checked. No `infra/` directory exists yet.
- Closed the vocabulary: provider / resource / state / `plan` / `apply` / `destroy` as
  tabled above. Terraform is installed; the pending mental step is the student's own
  verification answers (the Q column), not more reading.

**Decisions made:** none new — this step only closed the Session 0 theory gate. The
`infra/` module must still **adopt** the server (`terraform import`, then `plan` = no
changes) and must never create a second billable VM (ADR-0005).

**Next single step:** writing `infra/`: pin the `hetznercloud/hcloud` provider plus one
`resource "hcloud_server"` for the owned server, import it by ID, and verify `terraform
plan` shows **no changes** before doing anything else. No `apply` that creates, no
`destroy` on the production server.

**Commit / push:** local documentation commit on `develop` only; no external push.

---

## 2026-12-19 — Phase 10 Session 0 (in progress): owned Hetzner verified, provider gate resolved

**Phase / Stage:** Phase 10 — VPS Provisioning with Terraform + cloud-init · Stage 10
Session 0 (provider decision gate) — **in progress**, not complete. Work stayed on
`develop` and in local files only: no merge to `master`, no push to `github`/`gitlab`.

**Review (concepts explained one at a time, v4 cycle):**

| # | Concept | Canonical explanation / analogy | Connection | Comprehension check + student question | Verification Q&A | Verdict |
|---|---|---|---|---|---|---|
| 1 | Terraform vs Ansible | Terraform is IaC **from outside**: it talks to the provider/API, not into the machine; Ansible is configuration **from inside** over SSH. Building-block analogy: Terraform prepares the plot, Ansible furnishes the house. | ADR-0009 split; avoids buying a second server. | "So Terraform adopts/manages the existing server as code?" → yes, and `plan` is shown before `apply`; no billable change without approval (ADR-0005). | Q: "Does Terraform SSH into the server?" → No, it talks to Hetzner; Ansible enters via SSH later. | ✅ Solid (student restated it correctly) |
| 2 | Published vs internal container ports · `127.0.0.1` vs `0.0.0.0` | IP = building number, port = extension. `127.0.0.1` answers only calls born inside; `0.0.0.0` answers calls from inside and from the street. `0.0.0.0:80->80/tcp` is published; bare `8000/tcp` is internal. | Explains why Caddy is the only public entry and why Repo2 will use `127.0.0.1:8001`. | "Would `167.233.75.207:8001` reach the app?" → No: nothing listens there from outside, and the firewall only allows 22/80/443. | Q: "If Caddy were on `127.0.0.1:80`, who could reach it?" → Only processes inside the server, e.g. `curl` over SSH or an SSH tunnel. | ✅ Solid (student corrected his own assumption) |
| 3 | Why Caddy listens on 80 **and** 443 | 80 = HTTP (redirect + Let's Encrypt HTTP-01 renewal), 443 = HTTPS with the padlock. Same program, two doors; Nginx does the same explicitly, Caddy automates it. | Production bot uses Caddy, not Nginx; ports 80/443 must not be reused. | "Is assigning two ports to the public proxy normal?" → Yes, it is the de facto web standard. | Q: "Why keep 80 open if everything is HTTPS?" → Redirect + certificate renewal. | ✅ Solid |
| 4 | Free HTTPS vs paid certificates | HTTPS is the protocol; the expiring item is the **certificate**. Let's Encrypt gives free domain-validated certs (90-day, auto-renewed); paid OV/EV or managed support is what hosts sell. | Caddy already renews `cajachicacr.com` at $0; ADR-0005 stays intact. | "Was I sold a cat for a hare for years?" → Nuanced: before 2016 it was genuinely paid; today many hosts sell convenience, not encryption. | Q: "What still legitimately costs money?" → Identity-verifying certs and managed installation/support. | ✅ Solid |
| 5 | SSH tunnel as a private window | SSH (22) is the technician's door; `-L 8001:127.0.0.1:8001` carries a connection from the PC's `localhost:8001` through 22 to the server's internal 8001. The app does not listen on 22. | Planned private access for Repo2 (option A of the local Hetzner guide). | "Does Repo2 connect to port 22?" → No; we use 22 to administer, the app listens on 8001. | Q: "What do you open in the browser?" → `http://localhost:8001`, not the public IP. | ✅ Solid |

**Work session (today's build):**
- Confirmed SSH access from this PC to the owned Hetzner server with the existing
  `C:\Users\XPC\.ssh\id_ed25519` key (`ssh -o BatchMode=yes ... "echo OK; hostname; whoami"`
  → `OK / ubuntu-4gb-fsn1-1 / root`). Read the local guide
  `C:\Users\XPC\Desktop\HETZNER - GUIA DE CONEXION Y DESPLIEGUE SEGURO.md` (no secrets in it)
  and the Desktop transcription `Imagen3.odt` of the Hetzner dashboard screenshot
  (`Imagen.png` could not be read directly by the model; the transcription was used).
- Dashboard facts: project `caja-chica-bot`, server `ubuntu-4gb-fsn1-1`, plan **CX23**
  (#165029892), 2 vCPU / 4 GB RAM / 40 GB disk, Falkenstein (fsn1), IPv4 + IPv6,
  $6.49/month already being paid, **one** server, no extra resource created.
- Read-only live preflight over SSH: `uname -m` → `x86_64`; `/etc/os-release` →
  Ubuntu **26.04.1 LTS**; `nproc` → 2; `free -h` → 3.7 GiB total / **2.5 GiB available**;
  `df -h /` → 38 GB / **26 GB free**; `docker ps` → 5 healthy `caja-chica-bot-*`
  containers (app, worker, beat, Caddy, Redis); `ss -tlnp` → only 22, 80, 443 public
  (plus local 53); `curl https://cajachicacr.com/health` → `{"redis":"ok","celery":"ok","status":"healthy"}`.
- **Decision resolved:** the owned Hetzner server is the Phase 10 provider path
  (ADR-0005/0009: no incremental cost). Oracle Always Free remains the fallback.
  Single-node inventory also fixes the Phase 16 HA-honesty outcome (ADR-0019).
- **Only server change:** created the isolated app directory `/opt/repo2`
  (`mkdir -p /opt/repo2`; verified empty). Nothing in `/opt/caja-chica-bot`,
  no Caddyfile, `.env.production`, volume, network or port was touched.
- Evidence: `screenshots/stage-10/session-0/01-hetzner-preflight.txt` (full output,
  public IP intentionally omitted from repo docs).

**Decisions made:** Hetzner = chosen provider; no new billable resource without explicit
student approval; Repo2 will be isolated in `/opt/repo2`, initially private via a tunnel
(`127.0.0.1:8001`), never publishing 80/443.

**Next single step (Session 0 continues):** install the free Terraform CLI
(`terraform -version`) and read ADR-0009/0005 before writing `infra/`. Terraform must
**adopt** the existing server; it must not create a second billable VM.

**Commit / push:** local documentation commit on `develop` only, as requested — no
external push, no merge to `master`.

---

## 2026-12-18 — End of day: local stack stopped, Docker Desktop stopped

**Phase / Stage:** Phase 9 complete (Stage 09 closed after Session 8) · end-of-day cleanup.

**What was done:**
- `docker compose down` in `C:\Repo2`: `repo2-app-1` (published
  `erickdev8/mi-app:e0374c6c`) and `repo2-db-1` (`postgres:16`) stopped and
  removed; network `repo2_default` removed. The named volume
  `repo2_postgres_data` is **preserved** (deployment id 2 remains in the journal).
- `docker desktop stop`: Docker Desktop stopped to free RAM; daemon no longer
  responds (`docker info` fails as expected).
- Documentation synced (stage 09 local-state note, execution-plan opening
  checklist + repo state, environment.md, session-log) and memory folder synced.

**Next session opening checklist (before any Docker work):**
1. `docker desktop start` → `docker info` (daemon reachable)
2. `cd C:\Repo2` → `docker compose up -d` → `docker compose ps` (both healthy)
3. `curl localhost:8000/health` → `{"status":"ok","database":"ok"}`

**Next work:** Phase 10 — VPS Provisioning with Terraform + cloud-init, Session 0
provider decision gate (verify owned Hetzner server specs/arch/OS, install
Terraform CLI, read ADR-0009/0005).

**Commit / push:** `46c4812` (docs) on `develop`, merged to `master` (`afcdbaa`),
pushed to GitHub + GitLab; GitHub Actions run #168 green (lint/test/security/docker;
smoke-test skipped — no release tag).

---

## 2026-12-18 — Stage 09 Session 8 COMPLETE: product demo evidence (the deployment loop)

**Phase / Stage:** Phase 9 — Deploy Journal · Stage 09 Session 8 (product demo evidence) — **Phase 9 complete**.

**What was done (on `develop`):**
- Added optional `IMAGE_TAG` support to `docker-compose.yml`
  (`image: erickdev8/mi-app:${IMAGE_TAG:-local}`, local build still the default) and
  `.env.example` (`IMAGE_TAG=local`); local `.env` (gitignored) set to
  `IMAGE_TAG=e0374c6c` with a generated `API_KEY`.
- Pulled the published multi-arch image `erickdev8/mi-app:e0374c6c` (release
  `v1.1.0`, manifest `sha256:235effa4…`, `amd64` variant `sha256:5e7cc446…`),
  started the stack with `docker compose up -d --no-build`: `repo2-app-1` and
  `repo2-db-1` both `(healthy)`; `GET /health` → 200 `{"status":"ok","database":"ok"}`.
- Closed the loop: `POST /api/deployments` with `X-API-Key` → **201** deployment
  `id 2` (`e0374c6c`, `dev`, `success`, `local-compose-demo`); unauthenticated POST
  → **401**; `GET /api/deployments`, `/api/deployments/2`, `/api/stats`
  (`total_deployments=1`, `success_rate=100.0`) and the timeline `/` show it.
- Evidence saved in `screenshots/stage-09/session-8/` (`01`–`08`, `10`–`12`):
  compose/image inspect, health, POST auth check, deployments/stats, timeline
  HTML + PNG screenshot, manifest list, GitHub run #163 log, `/docs` Swagger UI
  screenshot + OpenAPI paths, runs #156/#157/#162/#163 summary.
- Documentation closed: `docs/stages/stage-09-deploy-journal.md` (status complete,
  Session 8 checkboxes, Mentor Questions reference answers, evidence, local state),
  `docs/execution-plan.md` (Phase 9 complete, current status → Phase 10),
  `docs/stages/README.md`, `README.md`, `docs/environment.md`,
  `docs/project-specification.md`, `docs/delivery-story.md` (v3.4),
  `docs/learning-roadmap.md`, `docs/adr/0015-application-deploy-journal.md`
  (implementation evidence).

**Mentor Questions:** reference answers recorded in the Session 8 stage document
(product-first derivation; `/health` consumers and 503 on DB failure; write-only
`X-API-Key` storage; Black 88 vs Flake8 79/E203/W503 harmony; smoke test vs build;
arm64 for the ARM VPS path; Trivy/Dependabot/gitleaks/pre-commit roles).

**Commit / push:** `933cd27` (Compose `IMAGE_TAG`) + `d631f89` (docs + evidence)
on `develop`, merged to `master` (`e2a39be`), pushed to GitHub + GitLab (no new
release tag: no product image change).

**Local state:** stack left running for the demo at close, then **stopped at end of
day** (`docker compose down`; `repo2_postgres_data` volume preserved with deployment
id 2; Docker Desktop stopped).

**Next:** Phase 10 — VPS Provisioning with Terraform + cloud-init, Session 0
provider decision gate (verify the owned Hetzner server specs/arch/OS, install
Terraform CLI, read ADR-0009/0005).

---

## 2026-12-18 — Documentation refresh: Sessions 6 & 7 reflected across the repo

**Phase / Stage:** Phase 9 — Deploy Journal · documentation close for Sessions 6–7.

**What was updated (on `develop`):**
- `README.md`: story/status now show CI/CD v2 + multi-arch (`amd64` + `arm64`);
  repository layout includes `.github/`, `.trivyignore`, `.pre-commit-config.yaml`,
  `Dockerfile`, `docker-compose.yml` and tests; First Steps points to Session 8.
- `docs/environment.md`: tools re-verified (Buildx/QEMU, Trivy v0.77.0, gitleaks
  v8.30.1, pre-commit 4.7.0), Dockerfile/Compose descriptions refreshed, owned Hetzner
  server recorded, PostgreSQL current, multi-arch manifest assumption added.
- `docs/delivery-story.md`: v3.2 (CI/CD v2 + supply chain) and v3.3 (multi-arch
  buildx/QEMU) canonical explanations; scope updated through Phase 9 Session 7.
- `docs/adr/0010-multi-arch-images.md` + `docs/adr/0013-cicd-v2-hardening-release.md`:
  implementation evidence with runs #156/#157/#162/#163, tags `v1.0.1`/`v1.1.0` and
  manifest digests.
- `docs/learning-roadmap.md`: Phase 9 questions for the release flow and the
  `--load`/Trivy vs multi-arch `--push` distinction.
- `docs/project-specification.md`: initial state = Phases 1–8 complete, Phase 9
  Sessions 1–7 complete; VPS path = owned Hetzner server.
- `docs/stages/stage-09-deploy-journal.md` + `docs/execution-plan.md`: evidence
  checkboxes and repo state synced; memory folder `E:\Datos\IA\CICD - Project` synced.

**Commit / push:** docs commit on `develop`, merged to `master`, pushed to both remotes
(no code changes, no new tag).

**Next:** Stage 09 Session 8 — Product demo evidence.

---

## 2026-12-18 — Stage 09 Session 7 COMPLETE: multi-arch images (amd64 + arm64) + tag v1.1.0 verified

**Phase / Stage:** Phase 9 — Deploy Journal · Stage 09 Session 7 (Multi-arch & publish, ADR-0010) — complete.

**What was done (on `develop`):**
- `.github/workflows/ci.yml` `docker` job now uses `docker/setup-qemu-action@v3` +
  `docker/setup-buildx-action@v3`.
- Gate preserved: build `linux/amd64` with buildx `--load` locally, run Trivy on
  that local image (fail HIGH/CRITICAL as before), then publish.
- Multi-arch publish: `docker buildx build --platform linux/amd64,linux/arm64
  --push` with SHA tags to Docker Hub, GHCR and GitLab Registry; on `v*` tags
  adds `latest` tags too. Replaces the old `docker build`/`docker tag`/`docker push`
  steps (a multi-arch manifest cannot be `--load`ed into the local daemon).
- Added verification step: `docker manifest inspect erickdev8/mi-app:${SHA::8}`
  in CI after push. `smoke-test` unchanged (pulls the amd64 variant on the runner,
  `/health` → 200). `Dockerfile` unchanged (base image is already multi-arch).

**Commits / push:**
- `27c2754` ci: build and publish multi-arch images (develop, pushed to github +
  gitlab) → merged to `master` (`e0374c6`), pushed to both remotes.
- Annotated tag `v1.1.0` on `e0374c6`, pushed to github + gitlab (`42ba1bb` tag object).

**Verified live via GitHub API:**
- Run #162 (`develop`, `27c2754`) → **success**: lint/test/security/docker; docker
  ran QEMU + Buildx, Trivy, multi-arch push, manifest inspect.
- Run #163 (tag `v1.1.0`, `e0374c6`) → **success, all 5 jobs**: docker pushed
  SHA + `latest` multi-arch, `smoke-test` passed (`/health` → 200, Postgres service).
- `docker manifest inspect erickdev8/mi-app:e0374c6c` and `:latest` → same
  manifest-list digest `sha256:235effa4…` with:
  - `linux/amd64` → `sha256:5e7cc4462f71e6b65e6244a0634525d73ef80001a4b589684bf6b85256883ce3`
  - `linux/arm64` → `sha256:7da80ffbf8fcbaacc0d7582a28e3cfa3fc86b8a75c6c0a5b8dfdd9b9573bc7b6`
  - plus buildx provenance attestations (`unknown/unknown`, normal expected output).
- Docker Hub API confirms `latest` and `e0374c6c` share the same digest.
- GitLab remains validation-only/private (no live API token here); pushed to both remotes.

**Next session:** Stage 09 Session 8 — Product demo evidence: timeline page with a
recorded deployment (screenshot/GIF), pipeline deploys image locally via compose
and records a deployment (the loop), Mentor Questions answered; then Stage 10.

---

## 2026-12-18 — Stage 09 Session 6 COMPLETE: CI/CD v2 hardening + tag v1.0.1 verified

**Phase / Stage:** Phase 9 — Deploy Journal · Stage 09 Session 6 (CI/CD v2, ADR-0013) — complete.

**What was done (all changes on `develop`, then merged to `master`):**
- CI hardening: top-level `permissions: contents: read` (docker adds `packages:
  write`), `concurrency` per ref, `timeout-minutes` on every job, `setup-python`
  `cache: "pip"`.
- `docker` job now runs on push to `develop` + `v*` tags (never PRs): builds once,
  scans with Trivy, pushes immutable SHA tag to the 3 registries; `latest` only on
  `v*` tags (annotated release tag flow).
- `smoke-test` runs on tags after `docker`: PostgreSQL 16 service + `schema.sql`,
  pulls the SHA image, runs it with `--network host`, curls `/health` → HTTP 200.
- Supply chain: `aquasecurity/trivy-action@v0.36.0` (fails fixable HIGH/CRITICAL;
  `ignore-unfixed: true` + documented `.trivyignore`), Dependabot weekly
  (github-actions/pip/docker), gitleaks v8.30.1 full-history scan in `security`,
  local `.pre-commit-config.yaml` (black/flake8/ruff/mypy/bandit/pip-audit).
- `Dockerfile`: `apt-get upgrade` for Debian security patches + upgrade
  pip/setuptools/wheel (fixed image HIGHs found by Trivy).

**Commits / push:**
- `244774e` ci hardening → `3b3aa80` fix Trivy action ref (`@v0.36.0`) → `3eec4b6`
  Dockerfile patches + `.trivyignore`; pushed to `develop` on github + gitlab.
- Merged `develop` → `master` (`53fb9bd`), pushed to both remotes; annotated tag
  `v1.0.1` on `53fb9bd` pushed to both remotes.

**Verified live via GitHub API:**
- Run #154 fail: Trivy action ref `0.36.0` not found (correct tag is `v0.36.0`).
- Run #155 fail: Trivy image scan — 60 Debian HIGHs in base (most unfixed; fixed
  ones patched via apt upgrade) + 3 Python HIGHs; fixed by upgrading
  pip/setuptools/wheel and documenting CVE-2025-47273 (pip `_vendor/vendor.txt`
  lists vendored setuptools 70.3.0 metadata; installed setuptools is 84.2.1).
- Run #156 on `develop` (`3eec4b6`) → **success**: lint/test/security/docker all
  green; docker built, Trivy scanned, pushed SHA tags to Docker Hub, GHCR, GitLab.
- Run #157 on tag `v1.0.1` (`53fb9bd`) → **success**: all 5 jobs green —
  `docker` pushed SHA + `latest`; `smoke-test` passed (`curl /health` → 200 with
  postgres service).
- GitLab pipeline not queryable live (private repo, no token/CLI here); its
  validation-only config was restored and pushed.

**Next session:** Stage 09 Session 7 — Multi-arch & publish (ADR-0010): buildx +
QEMU `linux/amd64,linux/arm64` manifest pushed to the 3 registries +
`docker manifest inspect` evidence; then Session 8 product demo evidence.

---

## 2026-12-18 — Stage 09 Session 6: CI/CD v2 (ADR-0013) + pipeline incident fix

**Phase / Stage:** Phase 9 — Deploy Journal · Stage 09 Session 6 (CI/CD v2).

**What was done:**
- Session 6 changes: `docker` job gated to release tags, `smoke-test` job
  (run image + curl `/health`), `tags: ["v*"]` trigger so the gated jobs can run.
- **Incident:** after the first Session 6 push, GitHub runs failed with **0 jobs**
  (immediate failure = workflow validation error, not a job failure). Root causes:
  1. `if: github.ref startsWith 'refs/tags/v'` — invalid expression syntax; GitHub
     uses function form `startsWith(github.ref, 'refs/tags/v')`.
  2. `cache:` at job level — not a valid GitHub Actions job key; caching is configured
     in `actions/setup-python` with `cache: "pip"`.
- GitLab pipeline failed too: `permissions:` is not a valid GitLab CI job keyword
  (config error), and the `smoke_test` job ran `docker build/run` on `python:3.11`
  which has no Docker. Per ADR-0007 GitLab stays **validation-only**: the job and
  stage were removed; the smoke test lives in GitHub Actions only.
- `smoke-test` (GitHub) fixed to depend on `docker`, adds a `postgres:16` service,
  applies `schema.sql`, and runs the image with `--network host` so `/health` → 200.
- Fixed in commit `fdd3bac` (from `develop`): pushed to GitHub + GitLab, merged to
  `master` (`5710ac3`) and pushed to both remotes.
- **Verified live via GitHub API:** run #152 on `develop` → **success**
  (lint ✅, test ✅ with coverage gate, security ✅; docker and smoke-test correctly
  skipped on a branch push).

**Errors encountered:** workflow validation failure → 0 jobs → inspected runs/jobs
via the GitHub API → identified invalid `if` expression + invalid `cache` key →
rewrote workflow with valid syntax → run #152 green.

**Evidence:** run #152 (https://github.com/ericksuper8000-source/proyecto1/actions/runs/50405694432).

**Next session:** verify the tag path end-to-end (create/re-push a `v*` tag after the
fix so `docker` + `smoke-test` run), then Stage 09 Session 7 (multi-arch & publish).

**Commit / push:** `fix(ci): repair GitHub workflow syntax and restore GitLab
validation-only pipeline` (`fdd3bac`) — pushed to GitHub ✅ GitLab ✅ (merged to `master`).

---

## 2026-12-17 — End of day: local stack stopped, restart required next session

**Phase / Stage:** Phase 9 — Deploy Journal · close of the day after Session 5.

**What was done:**
- Ran `docker compose down` in `C:\Repo2` to free RAM: the `app` and `db`
  containers and the `repo2_default` network were removed. The named volume
  `postgres_data` is **preserved** (the schema was applied on the first empty
  volume; the database currently has no deployment rows).
- `docker compose ps` now shows no running containers. Docker Desktop itself
  was left running; only the project stack was stopped.

**⚠️ First action of the next session (before the v4 review and Session 6):**
1. If Docker Desktop is not running: `docker desktop start`, then confirm with
   `docker info`.
2. `cd C:\Repo2`
3. `docker compose up -d`
4. Verify `docker compose ps` → `app` and `db` `(healthy)` and
   `curl localhost:8000/health` → `{"status":"ok","database":"ok"}`.

Only after that check passes should the session continue with the concept review
and Stage 09 Session 6 (CI/CD v2, ADR-0013).

**Commit / push:** documentation-only update; no commit/push requested.

---

## 2026-12-17 — Stage 09 Session 5 (complete): Dockerfile v2 + Compose with PostgreSQL

**Phase / Stage:** Phase 9 — Deploy Journal · Stage 09 Session 5 (container & local stack).
Branch: `develop` (documents/code updated locally; runtime verified in Docker).

**What was done:**
- Rewrote `Dockerfile`: base pinned to the multi-arch digest
  `python:3.11-slim@sha256:7032841967d…`, deps before code, `COPY app/`,
  non-root `appuser`, `EXPOSE 8000`, `HEALTHCHECK` on `GET /health`, and
  `CMD uvicorn app.main:app --host 0.0.0.0 --port 8000`. It now packages the
  real app instead of the toy `Principal.py`.
- Rewrote `docker-compose.yml` as `app` + `postgres:16`: named volume
  `postgres_data`, `schema.sql` mounted into `docker-entrypoint-initdb.d`
  (applied only on an empty volume), DB port **not** published, `depends_on` with
  `service_healthy`, and `DATABASE_URL`/`API_KEY` from the environment.
  Watchtower was removed: local builds use `build: .` and production CD is
  pipeline-driven (ADR-0013).
- Updated `.env.example` with `POSTGRES_*`, `DATABASE_URL` (host `db`) and
  `API_KEY`; `.env` stays gitignored.

**Verification:**
- `docker compose config` → renders both services, volumes, healthcheck and
  network correctly. YAML parses; `pytest --cov=app --cov-fail-under=80` still
  passes (45 passed, 5 skipped, 93,75 %).
- After `docker desktop start` + `docker info`, `docker compose up -d` ran
  cleanly. `docker compose ps`: `app` and `db` **Up (healthy)**.
  `curl localhost:8000/health` → **200** `{"status":"ok","database":"ok"}`.
- Real write-path smoke test: `POST /api/deployments` with `X-API-Key` created
  a row; list, stats and the timeline page reflected it. The smoke row was then
  deleted and the orphaned `watchtower` container from the old toy stack was
  removed (`docker rm -f watchtower`), leaving a clean two-service stack.

**Next:** Session 6 — CI/CD v2 (ADR-0013).

**Commit / push:** not committed/pushed in this documentation update.

---

## 2026-12-17 — Stage 09 Session 3 (close): 80 % coverage gate + integration into master

**Phase / Stage:** Phase 9 — Deploy Journal · Stage 09 Session 3 (coverage gate close).
Branches at close: `develop` = `a9c11d6`; `master` = `81cf890`.

**What was done:**
- Added `pytest-cov==7.1.0` to `requirements-dev.txt` and changed the `test` job
  in both pipelines to run
  `pytest --cov=app --cov-report=term-missing --cov-fail-under=80`.
- Added 11 fake-DB unit tests (patched `psycopg.connect`) so the DB helper paths
  in `app/main.py` are covered locally too, not only in CI.
- Added `.coverage` to `.gitignore`.
- Pushed `develop` (`b4875ea..a9c11d6`) to GitHub and GitLab, then merged it into
  `master` (`80b1a5b..81cf890`) and pushed `master` to both remotes.
  `git diff develop master` = 0 (identical content).

**Verification:**
- `pytest --cov=app --cov-fail-under=80` → **45 passed, 5 skipped**, coverage
  **93,75 %** (app/main.py 92 %, app/schemas.py 100 %) — gate reached.
- Black, Flake8, Ruff, MyPy, Bandit, pip-audit → clean; both CI YAMLs parse.

**Exact current state:** Phase 9, Stage 09 — Session 3 complete. Next: Session 5
(Dockerfile v2 + `docker-compose.yml` with app + PostgreSQL), then Sessions 6–8.

**Commit / push:** `a9c11d6` on `develop` and merge `81cf890` on `master`, both
pushed to GitHub and GitLab.

---

## 2026-12-17 — Stage 09 Session 3 (part 2): API tests + PostgreSQL service container

**Phase / Stage:** Phase 9 — Deploy Journal · Stage 09 Session 3 (API tests and DB integration).
Branch: `develop`.

**What was done:**
- Added 13 API tests with `TestClient` (httpx) to `test_app.py`: no-DB paths
  (`/health`, list, detail, stats → 503), timeline page → 503, `POST` auth
  (401 without/wrong key, 503 with key but no DB), validation (422) and public
  `/docs` + `/openapi.json`.
- Added a `postgres:16` service container to the `test` job in both pipelines:
  GitHub Actions on `localhost:5432` with `pg_isready` healthcheck, GitLab CI
  with the `postgres` alias and a 30 s readiness loop. `schema.sql` is applied
  before `pytest`; `DATABASE_URL` and `API_KEY` are job variables.
- Added 5 real-DB integration tests (health 200, create/list/detail, stats,
  timeline page, invalid environment 422) with a `db_client` fixture that
  truncates `deployments` before each test and skips locally when `DATABASE_URL`
  is absent.

**Verification:**
- `py -3.11 -m pytest -q -rs` → **34 passed, 5 skipped** locally (the 5 DB tests
  need the CI service container).
- `black --check .`, `flake8 .`, `ruff check .`, `bandit` (with `test_app.py`
  excluded), `mypy .` → clean. Both CI YAMLs parse correctly.

**Still open in Session 3:** coverage gate ≥ 80 % on app code (`pytest-cov`).

**Commit / push:** included in the `develop` commit pushed to both remotes.

---

## 2026-12-17 — Integration: develop → master on both remotes (state verified)

**Phase / Stage:** Phase 9 — Deploy Journal · Stage 09 (integration close of the unit-test block).
Branches: `develop` = `a50685b`; `master` = `a518bed`. Active branch: `develop`.

**What happened:**
- `develop` was merged into the repository's main branch `master` (this repo uses
  `master`, not `main`).
- The two divergent mirrored `master` histories were reconciled first: `d8cd970`
  merged `github/master` (`2070099`) into the local `master` that was at GitLab's
  `673f1b0`; then `a518bed` merged `develop` (`a50685b`) into `master`.
- Pushed `master` to both remotes: GitHub `2070099..a518bed`, GitLab
  `673f1b0..a518bed`. Both now report `a518bed` for `master`.
- `develop` stays at `a50685b` and is the active branch. `git diff develop master`
  = 0, so the content is identical; the SHA differs only because of the two
  master-side merge commits.

**Validation on the integrated tree:** `pytest -q` → 21 passed with Python 3.11
(same as CI); Black, Flake8, Ruff and Bandit clean; MyPy clean; pip-audit found
no known vulnerabilities.

**Exact current state:** Phase 9, Stage 09 — Session 3 first block (unit tests)
done. Still pending: API tests with `TestClient`, PostgreSQL service container
in CI, coverage gate ≥ 80 % on app code, then Sessions 5–8.

**Commit / push:** the integration commits `d8cd970` and `a518bed` were pushed to
both remotes. This documentation update is local-only until an explicit
commit/push request.

---

## 2026-12-17 — Stage 09 Session 3 (part 1): unit tests for Deploy Journal

**Phase / Stage:** Phase 9 — Deploy Journal · Stage 09 Session 3 (unit tests, first block).
Branch at close: `develop` (committed and pushed to `github` and `gitlab` on explicit student request).

**What was done:**
- Created `test_app.py` with **17 unit tests** for the pure logic and API contracts:
  `_success_rate` (normal, all-success, zero-total, rounding), the no-DB helpers
  `_database_ok` / `_fetch_deployments` with `DATABASE_URL` removed via
  `monkeypatch`, `HealthResponse`, `DeploymentResponse`, `StatsResponse`, and
  `DeploymentCreate` validation (invalid status, empty/overlong version,
  `environment_id=0`, empty `deployed_by`).
- Added `./test_app.py` to the Bandit exclusion in `.github/workflows/ci.yml` and
  `.gitlab-ci.yml`, mirroring the existing exclusion for `test_principal.py`
  (pytest `assert` statements in test files are intentional).
- Documented the work in `docs/stages/stage-09-deploy-journal.md` (checklist,
  report, commands, evidence) and updated `docs/execution-plan.md`.

**Verification:**
- `python -m pytest -q` → **21 passed** (17 new + 4 existing toy tests).
- `black --check .`, `flake8 .`, `ruff check .` → clean.
- `bandit -r . -x "./__pycache__,./test_principal.py,./test_app.py"` → clean.
- `mypy --ignore-missing-imports .` → clean locally; CI installs `psycopg` from
  `requirements.txt`, so the pipeline runs plain `mypy .`.

**Still open in Session 3:** API tests with `TestClient` (httpx), the PostgreSQL
service container in CI, and the coverage gate ≥ 80 % on app code.

**Commit / push:** committed on `develop` and pushed to both remotes (the
sync-only preference was explicitly overridden by the student for this session).

---

## 2026-12-17 — Memory sync complete; next step: Stage 09 Session 3 (tests)

**Phase / Stage:** Phase 9 — Deploy Journal · Stage 09 (memory close).
Branch at close: `develop` = `fa1ab45`; `master` = `2070099` (github) /
`673f1b0` (gitlab) — different SHAs, identical content (mirror divergence
is expected; parity is content-based).

**What happened:**
- Memory folder (`E:\Datos\IA\CICD - Project`) synchronized with the repo:
  all 69 repo files copied; verified byte-identical (sha256) for every file.
  Only 3 legacy files remain extra in `_archive/` (not in the repo).
- Repo doc updates for today recorded: session-log entry for the
  develop→master merge; execution-plan Current Status / Last completed item /
  Last session / Repo state updated.
- Caches (`.mypy_cache`, `.pytest_cache`, `.ruff_cache`, `__pycache__/`)
  removed from the repo.

**Next objective (for tomorrow):** Stage 09 Session 3 — write the unit tests
of the Deploy Journal app (`app/main.py`, `app/schemas.py`,
`app/templates/index.html`) using the installed deps (pytest, httpx).
Current `pytest` only collects the 4 toy tests of `test_principal.py`.

---

## 2026-12-17 — develop → master merge on both remotes (github + gitlab)

**Phase / Stage:** Phase 9 — Deploy Journal · Stage 09 (merge/close of the session: production → develop → master on both mirrors).
Branch at close: `develop` at `fa1ab45`; `master` at `2070099` (github) / `673f1b0` (gitlab) — different SHAs, identical content (mirror divergence is expected; parity is content-based).

**What happened:**
- After the CI fix push (`5b5bbe3`) and the docs correction commit (`fa1ab45`), the GitHub PR #77 (develop → master) was merged: github `master` = `8b757f7`, then develop was merged into master again to include `fa1ab45`: github `master` = `2070099`.
- The GitLab MR (develop → master) was merged: gitlab `master` = `dba8b9c`, then develop was merged into master again to include `fa1ab45`: gitlab `master` = `673f1b0`.
- Verified: `git diff develop github/master` = empty; `git diff develop gitlab/master` = empty; `git diff github/master gitlab/master` = empty.
- Local branches: `develop` at `fa1ab45`; `master` at `673f1b0` (gitlab state).

**Verification of parity (all empty diffs):**
- `git diff develop github/master`
- `git diff develop gitlab/master`
- `git diff github/master gitlab/master`

---

## 2026-12-17 — CI fix: lint job must install runtime dependencies (MyPy import resolution)

**Phase / Stage:** Phase 9 — Deploy Journal · Stage 09 (CI repair, after the merge of `production` → `develop`).
Branch at close: `develop` at `5b5bbe3` (committed and pushed to github + gitlab).

**What was wrong:** the CI runs for `01cf10c` (push run + PR #77 on GitHub; the GitLab mirror pipeline is equivalent) failed: job `lint` failed at step "Ejecutar MyPy"; `test`, `security` passed; `docker` skipped (`needs: [lint, test, security]`). The lint job installed only `requirements-dev.txt`, but `mypy .` must resolve the imports in `app/main.py` (`fastapi`, `pydantic`, `jinja2`, `psycopg`). With `--ignore-missing-imports`, mypy found no other errors in the 6 source files, so the only lint failure was the missing imports.

**Fix:** `.github/workflows/ci.yml` and `.gitlab-ci.yml` — the lint job install step now runs `pip install -r requirements.txt -r requirements-dev.txt` (same as the test job).

**Verification (clean venv, only the requirements files installed):**
- `flake8 .` → clean; `black --check .` → 6 files unchanged; `ruff check .` → all passed; `mypy .` → no issues in 6 source files.
- `pytest` → 4 passed (`test_principal.py`); `bandit -r . -x "./__pycache__,./test_principal.py"` → no issues; `pip-audit -r requirements.txt -r requirements-dev.txt` → no known vulnerabilities.

**Docs updated:** `docs/stages/stage-09-deploy-journal.md` (row in "Commands I used"; problem row; `mypy app` → `mypy .` correction).

**Next:** the CI re-run after the push is green (GitHub push run + PR run: lint, test, security, docker all success). Open item: the `docker` job builds the image from the old root `Dockerfile` (toy app `Principal.py`), not the Deploy Journal app (`app/`) — that is Session 5 ("Dockerfile v2"). GitLab MR #78 exists but could not be inspected (project not accessible via API/web).

---

## 2026-12-16 — Stage 09 Session 4: stack & tooling (requirements, pyproject, .flake8, .env.example)

**Phase / Stage:** Phase 9 — Deploy Journal · Stage 09 (Session 4).
Branch at close: `production` (local). No commit/push.

**What was built:**
- `requirements.txt` (runtime, pinned): `fastapi==0.168.1`, `uvicorn==0.58.0`,
  `psycopg[binary]==3.3.10`, `jinja2==3.1.6`, `pydantic==2.14.4`.
- `requirements-dev.txt` (pinned): pytest 9.2.0, httpx 0.29.0, coverage 7.18.0,
  ruff 0.17.7, black 26.12.0, flake8 7.5.0, mypy 2.5.0, bandit 1.9.4,
  pip-audit 2.10.1, pre-commit 4.7.0; gitleaks noted as a Go binary (not pip).
- `pyproject.toml`: Black line-length 88; Ruff line-length 88 + explicit
  selection `E4,E7,E9,F`; MyPy `python_version = "3.11"`. Full type-hint
  annotation of the app code remains a follow-up (mypy passes as
  configured).
- `.flake8`: `max-line-length = 88`, `extend-ignore = E203,W503` (flake8 does
  not read pyproject.toml without a plugin).
- `.env.example`: `DATABASE_URL` + `API_KEY` (documented as secret).
- `.github/workflows/ci.yml` y `.gitlab-ci.yml` corregidos por el cambio de
  `requirements.txt`: jobs `lint`/`security` instalan desde `requirements-dev.txt`;
  job `test` instala `requirements.txt -r requirements-dev.txt`;
  `pip-audit` audita ambos archivos (`-r requirements.txt -r requirements-dev.txt`).
- `docs/environment.md`: árbol "Current key files" actualizado (app/, requirements-dev.txt, pyproject.toml, .flake8, .env.example, schema.sql).
- `README.md`: árbol "Repository Layout" actualizado; "First Steps" ahora apunta a Session 3.
- Caches locales (`.mypy_cache`, `.pytest_cache`, `.ruff_cache`, `__pycache__/` raíz y de `app/`) eliminados.

**Verification:**
- Installed everything: `pip install -r requirements.txt -r requirements-dev.txt`.
- `import app.main` OK with real fastapi/pydantic/psycopg/jinja2; routes:
  `/`, `/health`, `/api/deployments`, `/api/deployments/{id}`, `/api/stats`,
  `POST /api/deployments`, `/docs`, `/openapi.json`, `/redoc`.
- TestClient smoke (sin `DATABASE_URL`): `/health`, `/api/deployments`,
  `/api/deployments/1`, `/api/stats` → 503 `{"status":"error","database":"error"}`;
  POST sin key o con key equivocada → 401; GET `/` → 503 HTML con
  "The deployment journal is unavailable."; POST con key correcta pero sin
  base → 503; validaciones Pydantic/limit/path → 422 (status inválido,
  version vacío, limit=0, limit=999, id=0); `/openapi.json` → 200 con todos
  los paths.
- Tools: `black --check .` (6 files unchanged), `flake8 .` (clean),
  `ruff check .` (clean, selección E4,E7,E9,F) y `mypy app` (clean);
  mypy pasó tras añadir un guard `totals is None` en `_fetch_stats`.

**Decisions:**
- Runtime includes pydantic (importado directamente en `app/schemas.py`) y
  jinja2 (necesario por `fastapi.templating`); psycopg se instala como
  `psycopg[binary]` para incluir el adaptador C.
- Ruff: selección explícita `E4,E7,E9,F` (las reglas BLE001/SIM117 quedan
  fuera a propósito: el `except Exception` en los helpers de BD es el patrón
  deliberado degrade-a-503; el `with` anidado es una preferencia de estilo).
- Flake8: config en `.flake8` (flake8 no lee pyproject.toml sin plugin).
- `.env.example` queda versionado (`.gitignore` lo desbloquea con
  `!.env.example`); `.env` sigue ignorado.

**Errors / open items:** mypy reportó `totals` como `dict | None` en
`_fetch_stats` (indexing sin guard) → añadido `if totals is None: return None`.
Ejecución contra PostgreSQL sigue pendiente (Session 5).

**Docs updated:** `docs/stages/stage-09-deploy-journal.md` (Session 4
checklist + report + tabla de comandos), `docs/execution-plan.md`
(Current Status, casilla Phase 9 Session 4 anotada), `.github/workflows/ci.yml`,
`.gitlab-ci.yml`, `docs/environment.md`, `README.md`.

**Next:** Session 3 (tests) — ahora factible con las deps instaladas;
Session 5 ejecuta `schema.sql` y la API contra PostgreSQL.

**Commit / push:** none (explicit-request rule).

---

## 2026-12-16 — Stage 09 Session 2: API contract (health, list, create, detail, stats, timeline page)

**Phase / Stage:** Phase 9 — Deploy Journal · Stage 09 (Session 2, API contract).
Branch at close: `production` (local). No commit/push.

**What was built (micro-steps, one endpoint at a time):**
- `GET /health` — public; returns app + DB status; when the DB is unavailable it
  returns 503 with `{"status":"error","database":"error"}`.
- `GET /api/deployments` — public list, newest first; `?limit=` (default 50,
  1–200); 503 with the error model when the DB is unavailable.
- `POST /api/deployments` — the only write; requires `X-API-Key` (compared with
  `hmac.compare_digest` against the server secret); Pydantic `DeploymentCreate`
  validates `version` (1–64), `environment_id` (≥1), `status` ∈
  {success, failed, rollback}, `deployed_by` (1–100), `message` optional;
  nonexistent environment → 422; wrong/missing key → 401; success → 201 with
  the created row (id + created_at auto).
- `GET /api/deployments/{id}` — public detail; 404 if the id does not exist;
  503 if the DB is unavailable.
- `GET /api/stats` — total, success rate (%), last deployment, per-environment
  breakdown (LEFT JOIN so dev/prod appear even at zero); total 0 → rate 0
  (no division by zero).
- `GET /` — public timeline page; server-rendered HTML via Jinja2 template
  `app/templates/index.html` (no frontend framework); reuses `_fetch_deployments`
  (same JOIN/order as the list) with limit 200 (max of the list endpoint); the
  template renders the list (version, environment, status, message, author,
  date), the empty message, or the unavailable message with HTTP 503 when the
  DB is down.

**Files:** `app/main.py`, `app/schemas.py` (HealthResponse, DeploymentResponse,
DeploymentCreate, PerEnvironmentStats, StatsResponse), `app/templates/index.html`
(new), plus the existing `schema.sql`.

**Verification (honest scope):** FastAPI/Pydantic/psycopg/jinja2 are not
installed yet (Session 4 deps). Syntax checked with `py -3.11 -m py_compile`;
logic tested with stub modules (fake fastapi/pydantic/psycopg/fastapi.templating)
covering: 503 paths for every endpoint, 401 (no/wrong key), 422 (nonexistent
environment), 404 (missing id), 201 (created row), stats with data/empty, and
the timeline route's three render contexts (database_error + 503, deployments
list, empty list). Template render checked with a temporary jinja2 3.1.6
install (then removed) for the four cases: database_error, data, empty list,
message=None.

**Decisions:** the timeline page renders the Jinja2 template even when the
DB is down, passing `database_error=True` and HTTP status 503 (the template
has an explicit unavailable branch); the page reuses `_fetch_deployments`
(same JOIN/order as the list) with limit 200 (max of the list endpoint).

**Errors / open items:** Jinja2 import kept lazy (`_get_templates`) so
`import app.main` still works without jinja2; known SQL type drift vs
ADR-0017 (`IDENTITY`/`TIMESTAMP`/ENUM vs `BIGSERIAL`/`TIMESTAMPTZ`/`CHECK`)
remains, to align before Session 5. Real PostgreSQL execution still pending
(Session 4 deps + Session 5 compose init).

**Docs updated:** `docs/stages/stage-09-deploy-journal.md` (Session 2
checklist + report), `docs/execution-plan.md` (Current Status + Phase 9
Session 2 annotation).

**Next:** Stage 09 Session 3 (tests) once deps install (Session 4); Session 5
executes `schema.sql` and the real API against PostgreSQL.

**Commit / push:** none (explicit-request rule).

---

## 2026-12-16 — Route v2.2: Phase 16 Kubernetes/GitOps lab approved and documented (ADR-0019)

**Phase / Stage:** Phase 9 (current) · future Phase 16 (post-core lab). Documentation
session — no cluster built, no server touched. Branch: `production`, no commit/push.

**Student request:** practice Kubernetes via Minikube → own Hetzner server aiming at
HA, resilience, load balancing, moving production between servers and responding to
service/server failure — *if* it is possible with this small project — and update the
most correct path. Approved the mentor's prior proposal (segregated post-core lab).

**Review performed (all documentation + current state):** `AGENTS.md`,
`project-specification.md`, `learning-roadmap.md`, `mentor-constitution.md`,
`execution-plan.md` (Current Status post-Session-1 update), `environment.md`,
`delivery-story.md`, `session-log.md` (latest entries), stages index/template/09/10/15,
ADRs 0005/0008/0009/0010/0011/0014/0015/0016/0017/0018 + ADR index/template, `README.md`.
Local tool inventory (read-only): Minikube 1.39.0 (`E:\Datos\minikube\bin`),
kubectl client 1.36.1, Helm 4.3.2, Docker 29.9.3; Docker daemon stopped at check
time, existing Minikube profile stopped; host ≈16 GB RAM / 12 logical processors.
Hetzner specs/node-count are **not yet verified** (student states he owns a server;
Stage 10 Session 0 gate remains).

**Key correction recorded:** HA between servers needs ≥2 schedulable nodes with
capacity. One Hetzner node + Minikube on the PC are two separate clusters, not HA
production. Multi-node Minikube (≥2 workers) *simulates* node loss for free;
single-node Hetzner k3s practises real pod/service resilience only. Extra nodes =
explicit pre-approval (ADR-0005). PostgreSQL remains the hard stateful part
(ADR-0018 discipline preserved; operator evaluated in-lab, Session 3).

**Decision — ADR-0019 (Accepted):** add **Phase 16** after Phase 15; Phases 9–15
unchanged (Compose stays production). Sequence: Session 0 inventory/honesty gate →
multi-node Minikube → Deployment/Service/probes/HPA → data lab → Ingress → Helm →
ArgoCD Application self-heal → ApplicationSet → timed drills (pod/service/node,
bad rollout) → Hetzner k3s replication from the same Git source → inter-server
practice or labelled simulation → **measured** promotion decision vs Compose.
Supersedes only the K8s "never install" scope rule, only inside this lab.

**Docs updated:** ADR-0019 + index; new `stage-16-kubernetes-gitops-lab.md` +
stages index; `AGENTS.md` (route v2.2, zero-cost list, Block H, Technology
Introduction Rule); `execution-plan.md` (Current Status, Phase 7 note, Phase 16
section, Priority Action #16, timeline ~35–48 sessions); `project-specification.md`
(scope in/out, resources, roadmap, competencies); `learning-roadmap.md` (Phase 16
competencies + tracker); `mentor-constitution.md` (structural layer + success);
`environment.md` (tool inventory); `stage-15` (stretch → Phase 16 pointer);
`README.md` (story/phase map); `delivery-story.md` (changelog v3.1 only — no
unvalidated K8s content added, per its own rule).

**Not done today:** no Minikube cluster started, nothing installed on Hetzner,
no manifests/charts created (they are Phase 16 Session 1+ deliverables).

**Next review queue:** unchanged — smoke-test gate first, then varied re-check of
image/container/volume/data, then one older rotation concept (Block H Kubernetes
conceptual comparison stays the bridge to Phase 16).

**Next practical objective:** unchanged — Stage 09 Session 2 (API contract).
Phase 16 does **not** move up the queue; it starts after Phases 9–14.

**Commit / push:** none (explicit-request rule). All files above + `schema.sql`
remain uncommitted on `production` until the student asks.

---

## 2026-12-16 — Stage 09 Session 1 part 1: schema.sql baseline + database foundations (ADR-0018)

**Phase / Stage:** Phase 9 — Deploy Journal · Stage 09 (in progress, Session 1 part 1).
Branch at close: `production` (local, created **from `develop`**). No commit/push.

**Daily recap (start of day) — per-concept log:**

- **Concept 6 — Smoke test (canonical, from 2026-11-04):** re-explained with the saved
  analogy (cocinar = build, probar el plato = smoke test; Concept 5 container →
  Concept 6 ¿arranca y responde? → pipeline publishes only if alive; today there is
  no HTTP server, so no smoke test exists until `/health` in Session 2).
  Comprehension gate asked; the student diverted to repo/branch/database questions
  before answering. **Verdict: ⏳ pending gate — not validated today.**
- **Concept: data model `environments` / `deployments`:** archivador/menu analogy
  (environments = only valid places `dev`=1/`prod`=2; deployments = one history row
  pointing to that number). Student questions: ¿dónde están las carpetas? (answer:
  nowhere yet — defined in ADR-0015 lines 51–65, no `.sql` existed), ¿`deployments`
  es una API? (no: table = archive, API = later door/endpoints). **Verdict: ✅** =
  student restated it in his own words ("schema.sql es como un plano, un recetario…
  para replicar la base de datos").
- **Concept: `schema.sql` (structure vs data):** verification Q asked (volume lost →
  what returns / what doesn't / why Git?). Answer: structure returns via schema,
  data lives apart — correct core; **gap:** why Git (explained: transport to
  laptop/CI/VPS + survives a dead disk + reviewed as code). **Verdict: ⚠️ partial →
  gap explained.**
- **Concept: runtime layers (image / container / volume / S3) + moving data:**
  student asked how 500 existing clients would "get into the container". Taught:
  image = engine software without data; container = engine running; volume = the
  persistent disk that holds rows; S3/R2 = backup files, never the live DB.
  Moving data = dump/restore (`pg_dump`/`pg_restore`), volume reuse if already
  Docker-born, or export/import — schema alone only creates empty shelves.
  Student's restated order (container connects later to a separate local DB) was
  **inverted/incorrect** → corrected sequence (image → container+volume → schema
  creates tables inside on first init → app connects after); student accepted the
  corrected order ("sí"). Professional standard taught: managed DB preferred at
  scale, logical replication for zero-downtime migration, dump/restore for small
  windows, 3-2-1 + PITR + tested restore drills, least privilege/TLS/private
  network. **Verdict: ⚠️ partial, corrected; re-verify with a varied scenario next
  session (`refuerzo útil ⏰`).**
- **Feedback:** mentor's exact-status dump overwhelmed ("no entiendo"); student
  asked for *one unique easy step* — session adapted to micro-steps
  (environments → seed → deployments → indexes), one at a time.

**Work session (today's build):**

- **Bootstrap:** read `AGENTS.md`, `delivery-story.md`, `execution-plan.md`, latest
  session-log entry, `stage-09-deploy-journal.md`.
- **Git/branches:** `git fetch github` ✅ + `git fetch gitlab` ✅ (no BatchMode);
  `develop=df7bbe7=github/develop=gitlab/develop`, content parity `git diff`=0 vs
  both `master`s (`gitlab/master` `d13e8c4..dab81a0` on this fetch). Created
  `production` from `master` by mistake of interpretation → student corrected:
  *"las ramas de cambios siempre deben crearse desde develop"* (identical content
  ≠ identical role) → deleted and recreated `production` from `develop`
  (`df7bbe7`), local only, no push.
- **Built:** `schema.sql` in 4 micro-steps — `environments` table
  (`id` IDENTITY PK, `name` VARCHAR(50) NOT NULL UNIQUE); seed
  `INSERT ('dev'), ('prod')` (ids are auto-generated); ENUM type
  `deployment_status` + `deployments` table (`version` NOT NULL,
  `environment_id` FK NOT NULL, `status`, optional `message`, `deployed_by`
  NOT NULL, `created_at` DEFAULT CURRENT_TIMESTAMP); indexes
  `idx_deployments_environment_id`, `idx_deployments_created_at`.
  **Not executed against PostgreSQL yet** (compose init = Session 5).
- **Decisions:** **ADR-0018** (accepted 2026-12-16) — versioned baseline on empty
  volume, official postgres:16 image + named volume + internal-only networking,
  least-privilege app role & secrets off-Git, nightly encrypted `pg_dump`
  off-server (Phase 13, R2/Drive) with timed restore drill; RPO ~24 h accepted;
  no HA/replication/managed DB in MVP. Docs updated: this entry,
  `stage-09` report/checklist, `execution-plan` Current Status, ADR index.
- **Errors:** (1) mentor opened `schema.sql` in VS Code **unrequested** while VS
  Code was updating; the window was replaced. Recovered by read-only inspection
  of VS Code `workspaceStorage` (last workspace `C:\Repo`, 4 editors), reopening
  it, then reopening the file with `code -r` — verified 5 serialized editors.
  Permanent rule reinforced: never open GUI apps without an explicit request.
  (2) Type drift noted, unresolved: file uses `IDENTITY`/`TIMESTAMP`/ENUM vs
  ADR-0017 `BIGSERIAL`/`TIMESTAMPTZ`/`CHECK` — align before Session 5 execution.
- **Evidence:** `schema.sql` (21→24 lines, untracked `??`), `git status` on
  `production`, fetch outputs above, VS Code `state.vscdb` editor list (5 tabs).
  No screenshots (text session).

**Questions still open:** smoke-test gate (above); schema-type alignment vs
ADR-0017; Session 4 stack/migration-tool decision; Phase 13 backup target +
retention values.

**Next review queue (3–5, fragile first):** smoke test gate (finish Concept 6) →
varied scenario re-check `imagen/contenedor/volumen/datos` (`refuerzo útil ⏰`) →
one older concept from 2026-11-04 queue (registries / runners / Compose).

**Next practical objective:** Stage 09 Session 2 — API contract design
(FastAPI endpoints incl. `GET /health` with DB check, list/detail/stats,
writes behind `X-API-Key`). Session 1's compose-init execution test remains
pending evidence for Session 5.

**Commit / push:** none (explicit-request rule). Pending when the student asks:
`schema.sql`, ADR-0018 + index, stage-09 + execution-plan + this entry.

---

## 2026-11-04 — Session close (repaso día nuevo — Bloques A–H)

**Phase / Stage:** Phase 9 — Deploy Journal · Stage 09 (pending) — review only; no code changed.

**Type:** Review session (día nuevo). No practical work, no checkboxes, no commit/push.

**Concepts reviewed (canonical explanations saved verbatim in this log):**
1. Producto define el stack (ADR-0016)
2. Modelo de datos del Deploy Journal
3. API del Deploy Journal
4. Conexión PostgreSQL ↔ FastAPI
5. El contenedor (Docker): Dockerfile, compose, .dockerignore, CI job
6. Smoke test / healthcheck
7. Pytest y tipos de pruebas
8. Ruff (linter)
9. Flake8 (linter clásico)
10. Black (formateador)
11. MyPy (tipos)
12. Bandit (seguridad del código)
13. pip-audit (dependencias)
14. Runners y pipelines
15. Imágenes y Docker Desktop
16. Registries
17. Compose y Watchtower
18. VPS/SSH
19. YAML
20. .gitignore vs .dockerignore + secretos
21. Git y repos

**Feedback / confusion:** the session started with confusion about the review order; the
student corrected it (concepts had been skipped) and asked for the format
"qué hace → analogía → ejemplo → conexión", with canonical explanations saved verbatim.
All 21 concepts now use that format.

**Next review queue (3–5, v4):** fragile first → new → dependencies → older. Suggested:
Concepto 6 (smoke test), Concepto 16 (registries), Concepto 14 (runners),
Concepto 17 (Compose/Watchtower), Concepto 2 (data model) — with varied questions.

**Next practical objective:** Stage 09 — Session 1: PostgreSQL data model
(`environments`, `deployments`) + `schema.sql` + explain each column/index/FK.

**Pending documentation:** none. MySQL→PostgreSQL sync completed 2026-11-04 —
`stage-09` title/objective/Sessions 3 & 5/prerequisites; `delivery-story`,
`project-specification`, `learning-roadmap`, `AGENTS.md`, `README.md`, `docs/stages/*`,
ADR-0008/0009/0010/0015/0016, `execution-plan`, `stages/README`. ADR-0012 stays as
Superseded; session-log keeps historical MySQL entries.

**Commit / push:** none (explicit-request rule).

---

## 2026-11-04 — Repaso (día nuevo) — Concepto 21: Git y repos (explicación canónica)

**Phase / Stage:** Phase 9 (planificación) — revisión de conceptos; sin cambios de código.

**Nota:** El estudiante pidió guardar esta explicación **exactamente así** como memoria
canónica del Concepto 21. Se reproduce verbatim y se reutilizará **idéntica** en futuros
repasos.

## 🧠 Concepto 21 — Git y repos (commit, push, ramas, PR)

### 0. La idea en una frase
Git es el **álbum de fotos del proyecto**: `commit` **sella** una foto local; `push` la **envía** al edificio central (GitHub/GitLab).

### 1. Las 3 zonas de Git
- **Working tree:** tus archivos tal como están.
- **Staging (`git add`):** lo que entrará en la próxima foto.
- **Repositorio (`git commit`):** la foto **sellada** (snapshot).
- `git status` muestra tracked/staged/untracked.
- **Commit es local**; `push` es otro paso.

### 2. `commit` vs `push`
- **commit:** sella la foto **localmente**.
- **push:** envía los commits al **remoto**.
- `push` **no** sube cambios sin commitear ni archivos ignorados.

### 3. Los remotos del proyecto
- **github** (`proyecto1`): pipeline completo + publicación.
- **gitlab** (`repo2`): espejo, **solo validación**.
- **No hay `origin`** → push explícito a cada uno.
- `develop` = rama de trabajo; `master` = estable/showcase.

### 4. Flujo normal
- `status` → `add` lo que corresponde → `commit` → `fetch github` → `push github develop`.
- El push dispara el workflow (`on.push.develop`) → lint/test/security.
- **Local = ensayo; CI remoto = veredicto oficial.**

### 5. Espejo (mirror)
- `git push gitlab develop` **por separado**.
- Git **no** hace push automático a todos los remotos.

### 6. PR y ramas
- **PR develop → master** también dispara CI.
- Push de una **feature branch** sola **no** dispara este workflow.
- **Push directo a master no está en `on`** → evitarlo.
- **Merge después de verde.**

### 7. Errores comunes
- **Non-fast-forward rechazado** → fetch/integrar; **nunca** `--force` en ramas compartidas.
- `pull` = fetch + integrar; `fetch` solo descarga refs.
- GitHub por HTTPS/token; GitLab por SSH; **nada de secretos en el YAML**.

### 8. Analogía
- **commit** = sellar y etiquetar el paquete.
- **push** = entregarlo al edificio central.
- **pipeline** = los inspectores deciden si llega a la fábrica.

### 9. Conexión
- Código → **commit** → **push** → **runner ejecuta YAML** → gate → build → publish.
- Complementa: Concepto 19 (YAML), Concepto 14 (runners).

---

## 2026-11-04 — Repaso (día nuevo) — Concepto 20: .gitignore vs .dockerignore + secretos (explicación canónica)

**Phase / Stage:** Phase 9 (planificación) — revisión de conceptos; sin cambios de código.

**Nota:** El estudiante pidió guardar esta explicación **exactamente así** como memoria
canónica del Concepto 20. Se reproduce verbatim y se reutilizará **idéntica** en futuros
repasos.

## 🧠 Concepto 20 — `.gitignore` vs `.dockerignore` vs `.gitattributes` (+ `.env`/secrets)

### 0. La idea en una frase
`.gitignore` decide **qué NO va a Git**; `.dockerignore` decide **qué NO entra al build de Docker**; `.gitattributes` controla **finales de línea**, no ignora; `.env` guarda **secretos reales** (y se ignora).

### 1. `.gitignore` — el álbum de fotos
- Excluye archivos **no rastreados** de Git; **no los borra**.
- Un archivo ya trackeado sigue en Git → `git rm --cached <file>` + commit.
- `git check-ignore -v` muestra qué regla lo ignora.
- **Analogía:** Git es el **álbum de fotos**; `.gitignore` es la **lista de qué no fotografiar** (basura temporal, perecederos, documentos privados).

### 2. Reglas del proyecto (`.gitignore`)
- `_archive/`, cachés de Python (`__pycache__/`, `*.py[cod]`, `.pytest_cache/`, `.mypy_cache/`, `.ruff_cache/`).
- `.venv/`/`venv/`, basura de SO/editor.
- `*.key`, `*.pem`, `.env`, `.env.*` (con `!.env.example`), `*.log`.
- Patrones de arriba a abajo; `!` **niega**.

### 3. Qué SÍ se commitea
- Código, tests, `requirements.txt`, `Dockerfile`, CI, `.gitignore`, `.gitattributes`, docs, `.env.example`.
- **Nunca:** virtualenvs, cachés, logs, `.env` real, claves, estado local de Docker.

### 4. `.gitignore` NO es barrera de seguridad
- Un secreto commiteado **queda en el historial**.
- Si pasa: **rotar** la clave y eliminarla.

### 5. `.dockerignore` — la caja de envío
- Filtra el **contexto de build** antes de que el daemon lo vea.
- **No borra** archivos, **no** cambia Git, **no** altera la imagen por sí solo.
- `COPY` decide qué entra a la imagen.
- **Analogía:** `.gitignore` cuida el **álbum**; `.dockerignore` cuida la **caja de envío** al taller.

### 6. Reglas del proyecto (`.dockerignore`)
- Excluye `.git`, cachés/venvs, logs, basura de SO/editor, claves/`.env`, `_archive/`, `docs/`, `screenshots/`, `scripts/`, `CICD.txt`.
- **Debe conservar** `requirements.txt` y `Principal.py`.
- Los tests pueden estar en el contexto, pero este Dockerfile **no los copia**.

### 7. `.gitattributes`
- Controla **finales de línea** (LF/CRLF), **no** ignores.
- No es un `.gitignore`.

### 8. `.env` y secretos
- **`.env` real** → ignorado (nunca a Git).
- **`.env.example`** → commiteado, documenta las variables (sin valores reales).
- `X-API-Key` se documenta como **secreto**; el valor real vive en `.env`/CI.

### 9. Conexión
- Código → `.gitignore` (qué no va a Git) → `.dockerignore` (qué no va a la imagen) → build → pipeline.
- Complementa: Concepto 15 (imágenes), Concepto 14 (runner).

---

## 2026-11-04 — Repaso (día nuevo) — Concepto 19: YAML, el manual del pipeline (explicación canónica)

**Phase / Stage:** Phase 9 (planificación) — revisión de conceptos; sin cambios de código.

**Nota:** El estudiante pidió guardar esta explicación **exactamente así** como memoria
canónica del Concepto 19. Se reproduce verbatim y se reutilizará **idéntica** en futuros
repasos.

## 🧠 Concepto 19 — YAML (el manual del pipeline)

### 0. La idea en una frase
**YAML** es el **manual de instrucciones escrito** del pipeline: declara **qué** hacer y en **qué orden**; **no ejecuta nada** por sí mismo.

### 1. ¿Qué es YAML?
- Lenguaje de **declaración de datos/configuración** (no de programación).
- Se lee como una lista de "clave: valor".
- **No ejecuta:** solo describe; el **runner** lo ejecuta.

### 2. Sintaxis básica (con ejemplos)
- **Indentación con 2 espacios** (nada de tabs) → marca la jerarquía.
- `clave: valor` → pares.
- `- elemento` → listas.
- Comillas: `"3.11"` (para que no sea número) y strings con `:`.
- Ejemplo:
```yaml
on:
  push:
    branches: ["develop"]
jobs:
  lint:
    runs-on: ubuntu-latest
    steps:
      - run: ruff check .
```

### 3. ¿Por qué lo leen los pipelines?
- GitHub Actions y GitLab CI **leen YAML** para saber qué ejecutar.
- **YAML = orden de trabajo; runner = taller.**
- Vive en **Git** → versionado, revisado, con historial.

### 4. Ejemplo en tu proyecto (GitHub)
- `on:` push develop + PR master (push directo a master **no** incluido).
- `jobs:` lint/test/security/docker.
- `runs-on: ubuntu-latest`.
- `steps:` con `uses:` y `run:`.
- `needs:` → docker espera lint/test/security.

### 5. Ejemplo en tu proyecto (GitLab)
- `stages:` lint → test → security.
- Jobs con `stage`/`image`/`script`.
- Mismo stage = **paralelo**; siguiente stage **espera**.
- **Solo valida**; publica solo GitHub (ADR-0007).

### 6. Errores típicos
- **Tabs** en vez de espacios → YAML roto.
- **Mala indentación** → jerarquía equivocada.
- Olvidar comillas en `"3.11"` → lo interpreta como número.
- Olvidar `needs:` → el job arranca sin esperar (publica roto en GitHub).

### 7. Analogía
- **YAML = orden de trabajo del taller:** estaciones, tareas y orden; el **runner** es el taller que la ejecuta.

### 8. Conexión
- Código → push → **YAML** (plan) → **runner** ejecuta → jobs → build → publish.
- Complementa: Concepto 14 (runners/pipelines).

---

## 2026-11-04 — Repaso (día nuevo) — Concepto 18: El servidor VPS/SSH (explicación canónica)

**Phase / Stage:** Phase 9 (planificación) — revisión de conceptos; sin cambios de código.

**Nota:** El estudiante pidió guardar esta explicación **exactamente así** como memoria
canónica del Concepto 18. Se reproduce verbatim y se reutilizará **idéntica** en futuros
repasos.

## 🧠 Concepto 18 — El servidor (VPS/SSH)

### 0. La idea en una frase
El **VPS** es una **casa en otra ciudad** (servidor Linux 24/7); **SSH** es la **puerta blindada con intercomunicador** para administrarla a distancia.

### 1. ¿Qué es un VPS?
- **Máquina virtual persistente** en un datacenter (IP propia, 24/7).
- **No es un contenedor:** es el **servidor** donde corren los contenedores.
- Plan: **Oracle Always Free** (Fase 9/10).

### 2. ¿Qué es SSH?
- Canal **cifrado** de control remoto: cliente `ssh` ↔ `sshd` en el **puerto 22**.
- Da una **terminal remota**, no GUI.
- Secuencia: IP → puerto 22 → host key → aviso `known_hosts` (primera vez) → túnel cifrado → autenticación → shell remota.

### 3. Claves SSH (lo más importante)
- **Pública** = candado que pones en el servidor.
- **Privada** = llave que **nunca sale** de tu máquina.
- **Una llave por puerta:** GitHub, GitLab, VPS (`id_ed25519_vps`); alias `mi-vps` en `~/.ssh/config`.
- Nunca compartir/commitear la privada. Primer aviso = normal; **fingerprint cambiado** después = alerta.

### 4. Detalles clave
- Es **headless** (sin GUI): todo por terminal.
- Cerrar SSH **no apaga** el servidor ni los contenedores.
- El VPS **pulla** la imagen, **nunca construye**; Compose la ejecuta.

### 5. Seguridad (Fase 10)
- Endurecer SSH: **solo claves**, sin root, sin password.
- El VPS fija el **tag del commit** (no `latest`).
- Local `latest` + Watchtower = simulación; VPS = **CD real**.

### 6. Analogía completa
- **VPS = casa en otra ciudad** sin recepcionista.
- **SSH = puerta blindada con intercomunicador.**
- **Clave pública = candado** en la puerta; **privada = llave en tu bolsillo**; una llave por puerta.

### 7. Conexión
- Push → gate → registry → **VPS pull** → Compose → contenedor.
- **SSH es la puerta de administración.**
- Complementa: Concepto 16 (registries), Concepto 17 (Compose).

---

## 2026-11-04 — Repaso (día nuevo) — Concepto 17: Compose y Watchtower (explicación canónica)

**Phase / Stage:** Phase 9 (planificación) — revisión de conceptos; sin cambios de código.

**Nota:** El estudiante pidió guardar esta explicación **exactamente así** como memoria
canónica del Concepto 17. Se reproduce verbatim y se reutilizará **idéntica** en futuros
repasos.

## 🧠 Concepto 17 — Compose y Watchtower

### 0. La idea en una frase
**Compose** es el **director de orquesta** que declara qué servicios deben correr; **Watchtower** es el **vigilante nocturno** que cambia la caja cuando aparece una nueva.

### 1. ¿Qué es Compose?
- Declara el **estado deseado** de varios contenedores en `docker-compose.yml`.
- El **Engine** es quien ejecuta.
- Aquí **no** hay `build:` → Compose **pulla** imágenes.

### 2. Los servicios del proyecto
- **app:** `erickdev8/mi-app:latest`, nombre fijo, `restart: always` (la app imprime en bucle cada 5s).
- **watchtower:** `containrrr/watchtower:1.7.1` (pinneada), `restart: always`, socket de Docker, API 1.41, `--interval 30`.

### 3. Comandos clave
- `docker compose up -d` → levanta.
- `docker compose ps` → estado.
- `docker compose logs -f app` → logs.
- `docker compose down` → quita contenedores/red (no imágenes).
- **Compose NO vigila el registry.**

### 4. ¿Qué es Watchtower?
- Cada **30 s** comprueba si hay imagen nueva.
- Si la hay: **para, elimina, pull, recrea** el contenedor.
- **Nunca reconstruye** (no hace build).
- En local usa `latest` a propósito → **simulación de CD** (ADR-0004); en el VPS se fija el **tag del commit**.

### 5. Socket de Docker (seguridad)
- Montar `/var/run/docker.sock` da **poder total** sobre Docker.
- Por eso Watchtower es **solo local**, nunca en producción.
- **Analogía:** darle al vigilante la **llave maestra** del edificio.

### 6. Watchtower vs CD real
- **Watchtower = CD de mentira:** cambia ciego, sin aprobación, sin healthcheck.
- **CD real:** el pipeline ordena al VPS (`ssh ... "docker compose pull && up -d"`), con **versión fijada** y solo si lint+test pasaron.

### 7. Analogía completa
- **Compose = director de orquesta** (dice qué suena).
- **Engine = los músicos** (ejecutan).
- **Watchtower = vigilante nocturno** que cambia la caja por una nueva **sin reconstruirla**.

### 8. Conexión
- Build → registry → **Compose** levanta app+watchtower → **Watchtower** actualiza.
- Complementa: Concepto 16 (registries), Concepto 15 (imágenes).

---

## 2026-11-04 — Repaso (día nuevo) — Concepto 16: Registries (explicación canónica)

**Phase / Stage:** Phase 9 (planificación) — revisión de conceptos; sin cambios de código.

**Nota:** El estudiante pidió guardar esta explicación **exactamente así** como memoria
canónica del Concepto 16. Se reproduce verbatim y se reutilizará **idéntica** en futuros
repasos.

## 🧠 Concepto 16 — Registries (las bodegas de imágenes)

### 0. La idea en una frase
Un **registry** es una **bodega permanente de imágenes**: allí viven las cajas selladas para que cualquier máquina las pueda **pull**.

### 1. ¿Qué es un registry?
- Almacén de **imágenes y capas** Docker (**no** código fuente).
- **Nombre:** `registry/namespace/repo:tag`.
- Sin registry → **Docker Hub** por defecto.

### 2. Los 3 registries del proyecto
- **Docker Hub:** `erickdev8/mi-app` (consumo).
- **GHCR:** `ghcr.io/ericksuper8000-source/mi-app`.
- **GitLab Registry:** `registry.gitlab.com/ericksuper80-group/repo2`.
- Misma imagen en los 3 → **redundancia**. **Solo GitHub Actions publica** (ADR-0007); GitLab valida.

### 3. El trabajo del job `docker`
- Login en los 3 con tokens (`--password-stdin`).
- Build **una vez**.
- Tag del **SHA del commit** + `latest`.
- `docker tag` a cada nombre + `docker push` a cada uno.
- **El tag es un alias, no una copia.**

### 4. Tags: SHA vs latest
- **SHA (8 caracteres):** número de serie pintado en la caja → identidad del contenido, viaja con la imagen, permite **rollback**.
- **`latest`:** el **letrero del estante** ("lo último que llegó") → no dice nada del contenido; **mutable**.
- **Drift silencioso:** si cada registry tiene un `latest` distinto, **nada falla**… y corres software que no probaste. Por eso un push fallido debe poner el pipeline **rojo**.

### 5. Seguridad
- **Tokens**, no passwords; secrets fuera del YAML/repo; **rotar** si se filtran.
- El tag del commit **rastrea** la imagen hasta el código; `latest` mutable; **digest** inmutable.

### 6. Analogía
- **Bodega de cajas selladas:** dirección + etiqueta; `latest` = estante de novedades; tag SHA = número de lote.
- **Git guarda recetas; el registry guarda cajas.**

### 7. Conexión
- Build → imagen → **push a 3 registries** → el VPS hace **pull** → contenedor.
- Complementa: Concepto 15 (imagen), Concepto 14 (runner efímero).

---

## 2026-11-04 — Repaso (día nuevo) — Concepto 15: Imágenes y Docker Desktop (explicación canónica)

**Phase / Stage:** Phase 9 (planificación) — revisión de conceptos; sin cambios de código.

**Nota:** El estudiante pidió guardar esta explicación **exactamente así** como memoria
canónica del Concepto 15. Se reproduce verbatim y se reutilizará **idéntica** en futuros
repasos.

## 🧠 Concepto 15 — Imágenes y Docker Desktop

### 0. La idea en una frase
Una **imagen** es una **caja sellada** con todo lo necesario para correr la app; **Docker Desktop** es el **edificio** del PC donde se construye y se abre esa caja.

### 1. El problema que resuelven los contenedores
- "En mi máquina funciona" → pero **no en el servidor**.
- La imagen incluye **SO base + Python + dependencias + código** → **portabilidad** real.

### 2. ¿Cómo se crea una imagen? (build)
- `Dockerfile` = **receta**.
- `docker build -t mi-app:latest .` = **construye** la imagen.
- El `.` = **contexto de build** (qué archivos ve Docker); `.dockerignore` filtra lo que no entra.

### 3. Capas (la lasaña)
- Cada `FROM`/`COPY`/`RUN` = **capa congelada**.
- Cambias una capa → se reconstruye esa y las siguientes; las anteriores se **reutilizan** (caché).
- Por eso `COPY requirements.txt` + `RUN pip install` va **antes** de `COPY Principal.py`.

### 4. Imagen vs contenedor
- **Imagen** = molde **inmutable** (caja sellada).
- **Contenedor** = instancia **en ejecución** (caja abierta y corriendo).
- `docker rm` borra el **contenedor**; la imagen sigue. `docker rmi` borra la **imagen**.

### 5. Docker Desktop
- = **Engine** (motor que ejecuta) + **Compose** (orquestador) + **BuildKit** (constructor).
- **Analogía:** el **edificio en tu PC**: taller (BuildKit), bodega (imágenes) y sala de máquinas (Engine).

### 6. ¿Dónde vive la imagen?
- En el **disco de tu PC** (Docker Desktop).
- En el **runner de CI** es **efímero** → por eso hay que **push** al registry.
- En el **VPS** persiste tras `pull`.

### 7. Ejemplo con tu `Dockerfile`
- `FROM python:3.11-slim` → base.
- `COPY requirements.txt` + `RUN pip install` → **deps primero** (caché).
- `COPY Principal.py` → código.
- `CMD ["python", "Principal.py"]` → arranque.
- `docker build -t mi-app:latest .` → imagen.

### 8. Conexión
- Dockerfile → **build** → imagen → contenedor → **smoke test** → push a registries.
- Complementa: Concepto 5 (contenedor), Concepto 14 (runner).

---

## 2026-11-04 — Repaso (día nuevo) — Concepto 14: Runners y pipelines (explicación canónica)

**Phase / Stage:** Phase 9 (planificación) — revisión de conceptos; sin cambios de código.

**Nota:** El estudiante pidió guardar esta explicación **exactamente así** como memoria
canónica del Concepto 14. Se reproduce verbatim y se reutilizará **idéntica** en futuros
repasos.

## 🧠 Concepto 14 — Runners y pipelines

### 0. La idea en una frase
El **pipeline** es la **línea de montaje** automática; el **runner** es el **operario/máquina** que la ejecuta; el **YAML** es el **manual de la línea**.

### 1. ¿Qué es un pipeline?
- Secuencia automatizada de etapas: `lint → test → security → build → publish → deploy`.
- Se dispara por **eventos**: push, pull request, tags.
- Objetivo: que **cada cambio** pase por los mismos controles, sin depender de la memoria humana.

### 2. ¿Qué es un runner?
- La **máquina/agente** que ejecuta los pasos del YAML.
- **GitHub Actions:** runner alojado (`ubuntu-latest`) o self-hosted.
- **GitLab:** GitLab Runner.
- **Analogía:** el **taller** donde se ejecuta la orden de trabajo.

### 3. Piezas del YAML (con ejemplos)
- `on:` → **disparadores** (push a develop, PR a master).
- `jobs:` → **trabajos** (lint, test, security, docker).
- `runs-on:` → **qué runner** (`ubuntu-latest`).
- `steps:` → **pasos** (`uses:` reutiliza actions; `run:` ejecuta comandos).
- `needs:` → **dependencias** entre jobs (docker espera lint+test+security).

### 4. Detalle clave: runner nuevo por job
- Cada job arranca en un **runner limpio**.
- Por eso cada job repite `checkout` + instalar dependencias.
- **Analogía:** cada estación de la línea recibe una **mesa limpia**.

### 5. GitHub vs GitLab
- **GitHub:** jobs en **paralelo por defecto**; `needs` crea la dependencia explícita.
- **GitLab:** **stages secuenciales por defecto** (lint → test → security); jobs del mismo stage en paralelo.
- En este proyecto: **GitHub publica**; **GitLab solo valida** (ADR-0007).

### 6. Ejemplo en tu proyecto (`ci.yml`)
- `on: push develop` + `pull_request master`.
- Jobs `lint`, `test`, `security` en **paralelo**.
- `docker` con `needs: [lint, test, security]` → build → tag → push a 3 registries.
- Cada job: `checkout` + `setup-python` + instalar + ejecutar.

### 7. Analogía completa
- **Pipeline = línea de montaje del restaurante:** estaciones (lint, test, security, build), un **runner** en cada estación y el **YAML = manual de la línea**.
- Si una estación falla, el plato **no avanza** (docker no corre).

### 8. Conexión
- Código → push → **runner ejecuta el YAML** → lint/test/security → build → smoke → publish.
- Complementa: Conceptos 8–13 son las herramientas que corren **dentro** de los jobs.

---

## 2026-11-04 — Repaso (día nuevo) — Concepto 13: pip-audit, seguridad de dependencias (explicación canónica)

**Phase / Stage:** Phase 9 (planificación) — revisión de conceptos; sin cambios de código.

**Nota:** El estudiante pidió guardar esta explicación **exactamente así** como memoria
canónica del Concepto 13. Se reproduce verbatim y se reutilizará **idéntica** en futuros
repasos.

## 🧠 Concepto 13 — pip-audit (seguridad de dependencias)

### 0. La idea en una frase
pip-audit es el **inspector de retiradas de proveedores**: revisa tus **dependencias** buscando **vulnerabilidades conocidas**.

### 1. ¿Qué es pip-audit?
- **Auditor de seguridad de dependencias** de Python.
- Lee `requirements.txt`, resuelve dependencias **transitivas** y las compara con bases de vulnerabilidades (**PyPI Advisory Database / OSV**).
- **No** escanea tu código → eso es **Bandit**.

### 2. Qué detecta (con ejemplos)
- **CVEs conocidos** en paquetes Python (ej.: una versión de `pytest` con un fallo conocido).
- Incluye **dependencias transitivas** (las que traen tus dependencias).
- En tu repo: `pip-audit -r requirements.txt` audita también las de `pytest`.

### 3. Qué NO hace (límites)
- ❌ No escanea tu código → **Bandit**.
- ❌ No detecta malware desconocido ni **zero-days**.
- ❌ No audita el **SO**, la **imagen base de Docker** ni las **GitHub Actions**.
- ❌ No garantiza seguridad total.

### 4. Analogía
- El **inspector de retiradas de proveedores**: revisa si algún **ingrediente** tiene una alerta sanitaria conocida.
- **Bandit** revisa **cómo cocinas**; **pip-audit** revisa **qué ingredientes usas**.

### 5. Ejemplo en tu proyecto
- `ci.yml` → job `security`: `pip-audit -r requirements.txt`.
- `requirements.txt` **no es un lock file** → los resultados pueden cambiar según versiones transitivas.
- Si hay vulnerabilidad conocida → `security` rojo → `docker` **bloqueado** (por `needs`).
- Se instala ad hoc en CI; sin config/ignores aquí.

### 6. Matices importantes
- Un **lock file** mejora la **reproducibilidad**, no la seguridad.
- También se auditan **dependencias de desarrollo**.
- Proyectos reales usan `--ignore-vuln` justificado y `--fix`.

### 7. Conexión
- Dependencias → **pip-audit** (seguridad) → gate → build → smoke → pipeline.
- **Diferencia clave:** Bandit escanea **tu código**; pip-audit escanea **tus dependencias**.
- Complementa: Pytest (comportamiento), Ruff/Flake8 (lint), Black (formato), MyPy (tipos), Bandit (seguridad del código).

---

## 2026-11-04 — Repaso (día nuevo) — Concepto 12: Bandit, el inspector de seguridad (explicación canónica)

**Phase / Stage:** Phase 9 (planificación) — revisión de conceptos; sin cambios de código.

**Nota:** El estudiante pidió guardar esta explicación **exactamente así** como memoria
canónica del Concepto 12. Se reproduce verbatim y se reutilizará **idéntica** en futuros
repasos.

## 🧠 Concepto 12 — Bandit (el inspector de seguridad)

### 0. La idea en una frase
Bandit es el **inspector de higiene** del código: lee sin ejecutar y busca **patrones peligrosos** de seguridad.

### 1. ¿Qué es Bandit?
- **SAST** (Static Application Security Testing) para Python.
- Lee el código **sin ejecutarlo** y busca **patrones de riesgo**.
- No es test, ni formateador, ni type checker, ni auditor de dependencias.

### 2. Qué detecta (con ejemplos)
- **Secretos/passwords hardcodeados.**
- **`eval`/`exec`** (ejecutan strings como código → peligro).
- **`pickle` inseguro** y **`yaml.load`** (sin `safe_load`).
- **`subprocess(shell=True)` / `os.system`** (inyección de comandos).
- **`tempfile.mktemp`** y **criptografía débil**.
- **`assert` en producción** (se elimina con `-O` → no valides con `assert` en prod).
- Hallazgos con **severidad/confianza** → requieren **triaje**.

### 3. Qué NO hace (límites)
- ❌ No detecta CVEs en dependencias → **pip-audit**.
- ❌ No ejecuta el programa ni prueba lógica → **Pytest**.
- ❌ No revisa estilo/tipos → **Ruff/Flake8/MyPy**.
- ❌ No sustituye el diseño seguro ni la revisión humana.
- ⚠️ Puede dar **falsos positivos/negativos**.

### 4. Analogía
- El **inspector de higiene** de la cocina: detecta pollo crudo junto a la ensalada o limpiadores cerca de la comida; no prueba el plato (tests) ni revisa proveedores (pip-audit).

### 5. Ejemplo en tu proyecto
- `ci.yml` → job `security`: `bandit -r . -x "./__pycache__,./test_principal.py"`.
- **Excluye tests** porque usan `assert` a propósito; `assert` en producción es inseguro (se elimina con `-O`).
- Sin config de Bandit → **defaults**.

### 6. Severidad y triaje
- Cada hallazgo trae **severidad** (LOW/MEDIUM/HIGH) y **confianza**.
- No todo hallazgo se "arregla": hay que **evaluarlo** (¿es real? ¿es aceptable?).
- Proyectos reales ponen **umbrales** y justifican `# nosec`.

### 7. Conexión
- Código → **Bandit** (seguridad) → gate → build → smoke → pipeline.
- **Diferencia clave:** Bandit escanea **tu código**; pip-audit escanea **tus dependencias**.
- Complementa: Pytest (comportamiento), Ruff/Flake8 (lint), Black (formato), MyPy (tipos), pip-audit (dependencias).

---

## 2026-11-04 — Repaso (día nuevo) — Concepto 11: MyPy, el inspector de tipos (explicación canónica)

**Phase / Stage:** Phase 9 (planificación) — revisión de conceptos; sin cambios de código.

**Nota:** El estudiante pidió guardar esta explicación **exactamente así** como memoria
canónica del Concepto 11. Se reproduce verbatim y se reutilizará **idéntica** en futuros
repasos.

## 🧠 Concepto 11 — MyPy (el inspector de tipos)

### 0. La idea en una frase
MyPy es el **inspector de unidades de medida** del código: sin ejecutarlo, comprueba que los **tipos** cuadren (que no mezcles gramos con litros).

### 1. ¿Qué son los tipos y qué hace MyPy?
- Los **type hints** son anotaciones: `def suma(a: int, b: int) -> int`.
- MyPy lee esas anotaciones y verifica **coherencia** **sin ejecutar** el código.
- No es test, ni formateador, ni herramienta de seguridad.

### 2. Qué detecta (con ejemplos)
- **Tipos de argumentos/retorno incorrectos:** `suma("2", 3)` → error.
- **`Optional` sin comprobar `None`:** usar `x.upper()` cuando `x: str | None`.
- **Contenedores/atributos incompatibles** y **overrides** incorrectos.
- En Python las anotaciones **no se aplican en runtime** → MyPy es la **red de seguridad estática**.

### 3. Qué NO hace (límites)
- ❌ No ejecuta tests → **Pytest**.
- ❌ No formatea → **Black**.
- ❌ No lint de estilo → **Ruff/Flake8** (aunque comparte el job).
- ❌ No escanea seguridad → **Bandit**.
- ❌ No audita dependencias → **pip-audit**.
- ❌ No detecta división por cero ni lógica.

### 4. Analogía
- El **inspector de medidas** de la cocina: comprueba gramos vs litros **antes de cocinar**; no prueba el plato (tests) ni la higiene (Bandit).

### 5. Ejemplo en tu proyecto
- `Principal.py` y `test_principal.py` **no tienen anotaciones** → `mypy .` corre, pero con **cobertura limitada** (muchos `Any`; MyPy por defecto no revisa a fondo funciones sin tipos).
- Anotar funciones es una **deuda/mejora**: permitiría detectar `suma("2", 3)`.
- Se instala ad hoc en CI; sin config de MyPy aquí.

### 6. Ejemplo en tu pipeline
- `ci.yml` → job `lint`: **último paso** (`flake8 .` → `black --check .` → `ruff check .` → `mypy .`).
- Si falla → `lint` rojo → `docker` **bloqueado** (por `needs`).

### 7. Conexión
- Código → **MyPy** (tipos) → gate → build → smoke → pipeline.
- Complementa: Pytest (comportamiento), Ruff/Flake8 (lint/estilo), Black (formato), Bandit (seguridad), pip-audit (dependencias).
- **Diferencia clave:** los tests comprueban **valores** en ejecución; MyPy comprueba **coherencia de tipos** antes de ejecutar.

---

## 2026-11-04 — Repaso (día nuevo) — Concepto 10: Black, el formateador (explicación canónica)

**Phase / Stage:** Phase 9 (planificación) — revisión de conceptos; sin cambios de código.

**Nota:** El estudiante pidió guardar esta explicación **exactamente así** como memoria
canónica del Concepto 10. Se reproduce verbatim y se reutilizará **idéntica** en futuros
repasos.

## 🧠 Concepto 10 — Black (el formateador)

### 0. La idea en una frase
Black es el **planchador** del código: no opina ni avisa, **reescribe** todo con un formato único y consistente.

### 1. ¿Qué es Black?
- **Formateador**, no linter.
- Reescribe los archivos a un estilo **único, opinionado y determinista** (mismo código → mismo formato siempre).
- Normaliza **comillas, espacios, paréntesis, saltos de línea** y longitud (**88 columnas** por defecto).
- **No cambia la lógica**, no renombra variables, no ordena imports ni corrige errores.

### 2. Local vs CI (muy importante)
- **Local:** `black .` → **reescribe** los archivos.
- **CI:** `black --check .` → **solo verifica**; si falla, corres Black local, revisas el diff, commit y push.

### 3. Qué NO hace (límites)
- ❌ No ejecuta tests → **Pytest**.
- ❌ No revisa tipos → **MyPy**.
- ❌ No escanea seguridad → **Bandit**.
- ❌ No audita dependencias → **pip-audit**.
- ❌ No detecta errores lógicos → **Ruff/Flake8** (solo formato).

### 4. Analogía
- El **planchador/tipógrafo** del código: deja la presentación **impecable y consistente**, pero no juzga si la receta es buena (tests) o segura (Bandit).

### 5. Ejemplo en tu pipeline
- `ci.yml` → job `lint`: `flake8 .` → `black --check .` → `ruff check .` → `mypy .`.
- Si falla → `lint` rojo → `docker` **bloqueado** (por `needs`).
- Sin config de Black → **defaults** (88 columnas).

### 6. Black vs Flake8 (contraste clave)
- **Flake8 reporta; Black reescribe.**
- Flake8 (79 columnas) vs Black (88) → en proyectos reales se **alinean**.
- Black solapa con `ruff format`, pero aquí Ruff se usa **solo como linter**.

### 7. Conexión
- Código → **Black** (formato) → gate → build → smoke → pipeline.
- Complementa: Pytest (comportamiento), Ruff/Flake8 (lint), MyPy (tipos), Bandit (seguridad), pip-audit (dependencias).

---

## 2026-11-04 — Repaso (día nuevo) — Concepto 9: Flake8 (explicación canónica)

**Phase / Stage:** Phase 9 (planificación) — revisión de conceptos; sin cambios de código.

**Nota:** El estudiante pidió guardar esta explicación **exactamente así** como memoria
canónica del Concepto 9. Se reproduce verbatim y se reutilizará **idéntica** en futuros
repasos.

## 🧠 Concepto 9 — Flake8 (el linter clásico)

### 0. La idea en una frase
Flake8 es el **corrector de estilo** del código: lee sin ejecutar y **reporta** problemas de estilo y errores comunes, **sin reescribir** nada.

### 1. ¿Qué es Flake8?
- Linter estático de Python.
- Combina **3 herramientas**: **PyFlakes** (errores lógicos simples), **pycodestyle** (estilo PEP 8) y **mccabe** (complejidad).
- **Reporta, no corrige** (eso lo hace Black).

### 2. Qué detecta (con ejemplos)
- **Líneas largas** (>79 por defecto).
- **Espaciado/indentación** y líneas en blanco mal puestas.
- **Imports sin usar** y **nombres indefinidos**.
- **Comparaciones raras** con `None` (ej.: `== None`).
- **`except` vacío o demasiado amplio**.
- **Complejidad excesiva** (mccabe: funciones con demasiados caminos).
- En tu repo: sin `.flake8`/`setup.cfg`/`tox.ini` → **config por defecto**.

### 3. Qué NO hace (límites)
- ❌ No ejecuta tests → **Pytest**.
- ❌ No revisa tipos → **MyPy**.
- ❌ No escanea secretos → **Bandit**.
- ❌ No audita dependencias → **pip-audit**.
- ❌ No formatea/corrige → **Black**.

### 4. Analogía
- El **corrector de estilo** (proofreader) de la receta: revisa que sea **legible y consistente**; **no** prueba el plato (Pytest) ni la higiene (Bandit).

### 5. Ejemplo en tu pipeline
- `ci.yml` → job `lint`: `flake8 .` (antes de Black/Ruff/MyPy).
- Si falla → `lint` rojo → `docker` **bloqueado** (por `needs`).
- Se instala ad hoc en CI (`pip install flake8 black ruff mypy`), **no** en `requirements.txt`.

### 6. Flake8 vs Ruff vs Black
- **Flake8:** reporta estilo + errores simples + complejidad.
- **Ruff:** reporta (rápido, moderno) → **solapa mucho** con Flake8.
- **Black:** **reescribe** el formato.
- **Contraste clave:** Flake8 **reporta**, Black **reescribe**.
- Aquí se usan los tres para aprender; en un proyecto real podrías consolidar Flake8+Ruff.

### 7. Conexión
- Código → **Flake8** (lint) → gate → build → smoke → pipeline.
- Complementa: Pytest (comportamiento), Black (formato), MyPy (tipos), Bandit (seguridad), pip-audit (dependencias).

---

## 2026-11-04 — Repaso (día nuevo) — Concepto 8: Ruff, el linter (explicación canónica)

**Phase / Stage:** Phase 9 (planificación) — revisión de conceptos; sin cambios de código.

**Nota:** El estudiante pidió guardar esta explicación **exactamente así** como memoria
canónica del Concepto 8. Se reproduce verbatim y se reutilizará **idéntica** en futuros
repasos.

## 🧠 Concepto 8 — Ruff (el linter)

### 0. La idea en una frase
Un **linter** es el **detector de pelusas** del código: lee el código **sin ejecutarlo** y avisa de errores, rarezas y cosas sospechosas antes de que lleguen al pipeline.

### 1. ¿Qué es un linter?
- Herramienta de **análisis estático**: lee el código fuente y lo revisa **sin ejecutarlo**.
- No prueba comportamiento: solo señala **patrones problemáticos**.
- **Analogía:** el **inspector de la cocina** que, sin probar la comida, avisa de ingredientes sin etiqueta o cuchillos fuera de sitio.

### 2. ¿Qué es Ruff?
- Linter de Python escrito en **Rust** → **muy rápido**.
- **Comando:** `ruff check .` (revisa todo el proyecto).
- En tu proyecto: se ejecuta en el job `lint` del CI.
- Sin `pyproject.toml`/`ruff.toml` → usa sus **reglas por defecto**.

### 3. Qué detecta (con ejemplos)
- **Imports sin usar:** `import os` que nunca se usa → `F401`.
- **Variables sin usar:** `x = 5` que nunca se lee.
- **Nombres indefinidos:** usar `variable_inexistente` → `F821`.
- **Comparaciones sospechosas:** `== None` (mejor `is None`), `== True`.
- **`except` demasiado amplio:** `except:` que se traga todos los errores.
- **Código muerto** y **f-strings sin placeholders** (`f"hola"` sin `{}`).
- En tu repo: marcó un **import** en `test_principal.py`.

### 4. Qué NO hace (límites)
- ❌ No ejecuta tests → eso es **Pytest**.
- ❌ No formatea → eso es **Black** (`ruff format` existe, pero aquí no se usa para eso).
- ❌ No revisa tipos → eso es **MyPy**.
- ❌ No escanea seguridad → eso es **Bandit**.
- ❌ No audita dependencias → eso es **pip-audit**.

### 5. Analogía completa
- **Ruff = inspector rápido con checklist:** detecta lo obvio (ingredientes sin usar, utensilios mal puestos, etiquetas faltantes).
- **No** prueba el plato (Pytest), **no** revisa la presentación (Black), **no** comprueba medidas (MyPy), **no** revisa higiene (Bandit), **no** audita proveedores (pip-audit).

### 6. Ejemplo en tu pipeline
- `ci.yml` → job `lint`: `flake8 .` → `black --check .` → `ruff check .` → `mypy .`.
- Si `ruff check .` falla → `lint` rojo → el job `docker` **no corre** (por `needs: [lint, test, security]`).
- Se instala ad hoc en CI (`pip install flake8 black ruff mypy`), **no** está en `requirements.txt`.

### 7. Ruff vs Flake8
- Ambos son linters y **solapan** mucho.
- **Ruff:** Rust → muy rápido, moderna.
- **Flake8:** Python → más lento, clásico (PyFlakes + pycodestyle + mccabe).
- Aquí se usan **ambos** para aprender; en un proyecto real se podría consolidar en uno.

### 8. Conexión
- Código → **Ruff** (lint) → gate → build → smoke → pipeline.
- Complementa: Pytest (comportamiento), Black (formato), MyPy (tipos), Bandit (seguridad), pip-audit (dependencias).

---

## 2026-11-04 — Repaso (día nuevo) — Concepto 7: Pytest y tipos de pruebas (explicación canónica)

**Phase / Stage:** Phase 9 (planificación) — revisión de conceptos; sin cambios de código.

**Nota:** El estudiante pidió guardar esta explicación **exactamente así** como memoria
canónica del Concepto 7. Se reproduce verbatim y se reutilizará **idéntica** en futuros
repasos.

## 🧠 Concepto 7 — Pytest y los tipos de pruebas

### 0. La idea en una frase
Un **test** es una **pregunta automática** que le haces al código: *"¿haces lo que prometiste?"* — y que se puede repetir mil veces sin cansarse.

### 1. ¿Qué es un test?
- Es **código que ejecuta tu código** y **compara** el resultado con el esperado.
- Coincide → **PASS ✅**. No coincide → **FAIL ❌**.
- **Analogía:** el **control de calidad** de un restaurante: no basta con cocinar; hay que **probar** antes de servir.

### 2. Los tipos de pruebas (cada una con analogía + ejemplo)

**a) Unitarias** — prueban **una función aislada**
- Analogía: probar **un ingrediente** solo (¿la sal es sal?).
- Ejemplo: `assert suma(2, 3) == 5` · `assert es_par(4) is True`.
- Rápidas, muchas, **sin BD ni red**.

**b) Integración** — prueban **varias piezas juntas**
- Analogía: probar **la salsa con la pasta** (¿se mezclan bien?).
- Ejemplo: FastAPI + PostgreSQL → `POST /api/deployments` y verificar que **se guardó en la BD**.
- Más lentas; necesitan BD (por eso el **service container de PostgreSQL** en CI, Fase 9).

**c) End-to-end (E2E)** — el **flujo completo**, como el usuario
- Analogía: pedir el **menú completo** como cliente, de la entrada al postre.
- Ejemplo: abrir navegador → crear deployment → verlo en el timeline.
- Lentas y frágiles; **pocas**.

**d) API** — prueban los **endpoints** (contrato)
- Analogía: probar que el **mesero entiende el pedido** y responde lo correcto.
- Ejemplo: `GET /health` → `200`; `POST /api/deployments` sin API key → `401`.

**e) Carga** — ¿aguanta **muchos usuarios**?
- Analogía: ver si la cocina aguanta un **banquete de 500 personas**.
- Herramientas: k6/Locust (futuro; no ahora).

**f) Seguridad** — ¿hay **agujeros**?
- Analogía: el **inspector de higiene**.
- Ejemplo: Bandit (código) y pip-audit (dependencias) — conceptos más adelante.

**g) Smoke** — ya visto (Concepto 6): ¿el **contenedor** arranca y responde?

### 3. Pytest — el "ejecutor" de pruebas
- **Qué hace:** descubre archivos `test_*.py`, ejecuta funciones `test_*`, compara con `assert` y reporta PASS/FAIL.
- **Analogía:** el **degustador** que recorre la cocina probando cada plato de la lista.
- **Comando:** `pytest` (local) · job `test` en CI.
- **Extras:** `fixtures` (preparar datos), `parametrize` (mismo test con varios datos), `-v`, `coverage`.

### 4. Ejemplo real: `test_principal.py`
- **4 tests** para 3 funciones: `suma`, `division`, `es_par` (ej.: `10 / 2 == 5`, `4 es par`).
- **No** prueba división por cero ni el `while True`.
- **Analogía:** el degustador probó 4 platos, pero no probó el horno encendido 24/7.

### 5. La pirámide de pruebas
- **Muchas** unitarias → **menos** integración → **pocas** E2E.
- **Analogía:** muchos ingredientes probados, pocas salsas combinadas, pocos menús completos.
- **Por qué:** unitarias son rápidas/baratas; E2E lentas/frágiles.

### 6. Coverage (cobertura)
- % del código que ejecutan los tests. **Es un mapa, no una meta:** 100 % no garantiza buenos tests.
- **Plan Fase 9:** gate ≥ 80 %.

### 7. Conexión
- Código → **Pytest** (unitarias/integración) → gate → build → **smoke test** (Concepto 6) → pipeline.
- **Diferencia clave:** Pytest prueba **funciones**; el smoke test prueba el **contenedor**; Bandit/pip-audit prueban **seguridad**.

---

## 2026-11-04 — Repaso (día nuevo) — Concepto 6: smoke test (explicación canónica)

**Phase / Stage:** Phase 9 (planificación) — revisión de conceptos; sin cambios de código.

**Nota:** El estudiante pidió guardar esta explicación **exactamente así** como memoria
canónica del Concepto 6. Se reproduce verbatim.

## Por qué está en este punto del orden

El orden que seguimos es el **flujo real de una app**: producto → datos → API → conexión BD → contenedor → **¿lo empaquetado funciona?** → pipeline. El smoke test es justo la pregunta que aparece **después de construir el contenedor** (Concepto 5) y **antes de publicarlo**. Por eso va aquí: **no se publica lo que no arranca**.

Y en tu repo aún no existe porque falta el Deploy Journal (Fase 9), que trae el endpoint `/health`. Te lo explico como **pieza planificada**, no como algo presente.

## Concepto 6 — Smoke test, desde cero

### 1. Qué es (y de dónde viene el nombre)
- **Smoke test** = "prueba de humo". Viene de la electrónica: al encender un equipo por primera vez, si sale humo, no sigas probando.
- En software: es la **prueba mínima** que responde una sola pregunta: **"¿arranca y responde?"**. No prueba todas las funciones; prueba que está **vivo**.

### 2. Qué hace exactamente
- Toma la **imagen ya construida**, la corre en un contenedor y le pregunta: "¿estás bien?".
- En una API: hace una petición HTTP a un endpoint de salud (`/health`) y espera `200 OK`.
- Si responde → la imagen es desplegable → el pipeline puede publicar.
- Si no responde → el pipeline **falla y no publica nada**.

### 3. Analogía
- **Cocinar** (build) vs **probar el plato** (smoke test) antes de servirlo. Si el plato está malo, no sale a la mesa (no se publica).

### 4. Ejemplo con tu proyecto
- **Hoy:** `Principal.py` es un script en bucle que imprime; **no hay servidor HTTP** → no hay nada que pueda responder por HTTP. Por eso no hay smoke test.
- **En Fase 9 (Deploy Journal):** la app FastAPI tendrá `GET /health` (responde `{"status":"ok"}` y comprueba la BD).
- El smoke test en CI sería: **build → `docker run` → `curl /health` → 200 → push**. Si falla, no publica.

### 5. Diferencia con los tests que YA tienes
- `test_principal.py`: **tests unitarios** → prueban funciones (suma, división, es_par) **sin contenedor**.
- **Smoke test:** prueba el **contenedor completo en ejecución** → "¿la imagen arranca y responde?".
- Son complementarios, no lo mismo.

### 6. Conexión
- **Concepto 5** (contenedor) → **Concepto 6** (¿funciona?) → pipeline (publicar solo si está vivo).

---

## 2026-10-29 — Route v2.1: product-first + Deploy Journal (documentation only)

**Phase / Stage:** Route redefinition — no code changed.

**Student principle (drives this session):** *"The pipeline is not defined by the
technologies I want to use, but by the viability and functionality of the product; the
stack defines dependencies and tools; the pipeline revolves around the product."*

**Decisions taken:**
- **ADR-0015 — Product defined:** **Deploy Journal** — records every deployment
  (version, environment, status, message, author), public timeline, stats, `/health`
  with DB check, writes protected by `X-API-Key`. Stack: Python + FastAPI + MySQL 8.
- **ADR-0016 — Product-first engineering & phase order v2.1:** derivation chain
  (product → behaviors/data → API → stack → tests → tooling → container → pipeline →
  infrastructure → operations → portfolio) plus a traceability matrix. No pipeline
  element without a product requirement or named risk.
- **Renumbering:** Phase 9 = Deploy Journal (product) · Phase 10 = VPS with Terraform
  (sized from the product) · 11 Linux+Ansible · 12 Deploy+CD+rollback · 13 Hardening ·
  14 Observability · 15 Portfolio. Stage files renamed: `stage-09-deploy-journal.md`,
  `stage-10-vps-provisioning.md`; older ADR phase references updated.
- Pipeline additions derived from the product: **MySQL service container in CI** (API
  tests), **smoke test** (`curl /health` on the image), **CD writes to the journal**
  after deploy (Phase 12).

**Why:** route v2 provisioned infrastructure before the product's final shape was
known, and coupled progress to Oracle account friction. v2.1 makes every later phase
consume the previous phase's output — nothing is built twice.

**Files updated:** execution-plan, spec, roadmap, stages index + stage 09/10, README,
environment, AGENTS (Route v2.1), ADR index + ADR-0008/0009/0012/0013 references;
new ADR-0015/0016; delivery-story changelog.

**Next session:** Stage 09 Session 1 — data model (`environments`, `deployments`) derived
from the product requirements.

**Commit / push:** none (documentation-only; sync to `C:\Repo2` pending the student's
request).

---

## 2026-10-29 — Audit session (technical rival review — route v2, documentation only)

**Phase / Stage:** All — full audit of `C:\Repo2` (HEAD `86ca138`) and the memory folder.
No code changed, no commit/push (sync-only rule).

**What happened:**
- Full technical audit as "rival técnico" (critical review, not mentor mode). Verdict:
  **4.5/10** as a junior portfolio today; **8.5/10** when route v2 is completed.
- Findings C1–C12 recorded (multi-arch ARM blocker, PR publishing `:latest`, toy app
  deployed too late, Flake8/Black conflict, unpinned CI tools, public README not ready,
  memory↔repo drift, docs contradicting code, no smoke test, CI hygiene, security gaps,
  noise files).
- **Route v2 defined** (this is the core of the session):
  - Phases reordered: 9 Terraform+cloud-init → 10 FastAPI+MySQL → 11 Linux+Ansible →
    12 Deploy+CD+rollback → 13 Hardening+HTTPS+backups → 14 Observability → 15 Portfolio.
  - New ADRs **0008–0014** (reorder, IaC, multi-arch, observability, MySQL 8, CI/CD v2,
    public curation).
  - Priority Action List (15 actions) added to `execution-plan.md`.
- **Drift fixed:** memory `requirements.txt` → `pytest==9.0.3` (matches repo);
  `.dockerignore` normalized; memory and `C:\Repo2` docs synced (uncommitted).

**Decisions taken by the mentor (student validates next session):**
1. Provider: Oracle Always Free by default (card for verification, no charge); owned
   Hetzner preferred if it exists (ADR-0009).
2. Database: MySQL 8 (ADR-0012) — replaces the old PostgreSQL references.
3. GitLab mirror: currently private; make public curated or drop the "public mirror"
   claim (ADR-0014).
4. CI/CD v2 rules: PR gating, pinned tools, smoke test, Trivy/Dependabot/gitleaks,
   immutable tags + rollback (ADR-0013).

**Pending for next session:**
- Read ADR-0009 → provider decision → Stage 09 Session 0 (install Terraform, first
  `plan`).
- Student validates MySQL 8 and the GitLab decision.

**Question bank update:** none (no concept review this session).

**Commit / push:** none (documentation-only; sync to `C:\Repo2` done, uncommitted).

---

## 2026-10-21 — Session 07 (Process definition — daily session model v4)

**Phase / Stage:** Phase 9 — VPS Provisioning · Stage 09 — Pending (documentation only)

**Session type:** Definition and documentation of the new daily session model. No concepts
reviewed, no practical work, no Stage 09 checkboxes marked.

**Decision — time budget (student delegated the decision):**
- Standard day: **120 min** → 5 open + 30 review + 70 practice + 15 documentation.
- Heavy day (new infrastructure): **150 min max** → 5 + 35 + 90 + 20.
- Minimum day: **45–60 min** → 15 review of 2 concepts + 25–35 practice + 5–10 docs.
- **5 days/week** + 45–60 min weekly consolidation. No daily 3-hour routine.

**Daily contract v4:**
1. **Review (3–5 concepts, hard cap 40 min):** fragile yesterday → new yesterday → today's
   dependencies → one older concept from the rotation map. One concept at a time, canonical
   explanation + analogy, connection, "todo claro" gate, then one verification question
   (purpose + connection + failure mode). Verdict: **solid / partial / fragile**.
   Partial → reinforce the gap; fragile → re-teach with another analogy, requeue tomorrow,
   and do not unlock dependent practical work until reinforced.
2. **Bridge concept:** if a missing prerequisite appears, create a short bridge explanation
   or schedule a new canonical concept; log it.
3. **Practice (one objective):** next execution-plan checkbox; state why, plan, evidence and
   safe stop; student executes, mentor guides; no full solutions. Blocked >10–15 min → hint;
   still blocked → document and stop safely.
4. **Documentation:** stage report, session-log, execution-plan, ADR if needed, evidence,
   tomorrow's review queue and exact next objective. Sync memory ↔ `C:\Repo2`.
5. **Close:** student explains one thing and names one doubt; unresolved items go first next day.
6. **Commit/push only on explicit request.** Default remains sync-only. At the close of
   this session the student explicitly requested a commit and push, so `86ca138` was sent
   to both remotes from `develop`.

**Why not all 18 concepts daily:** the 18/18 pass was a one-time baseline. Repeating it would
consume 2.5–3 h, leave no practice time, and turn the session into a lecture. Retrieval works
better with spaced rotation plus deliberate return of fragile items.

**Canonical material:** concepts 1–18 remain in the Session 06 entry and `delivery-story.md`;
v4 reuses those explanations instead of inventing new ones.

**Files updated:** `AGENTS.md`, `INSTRUCCIONES SESION DIARIA - IA.txt`,
`docs/execution-plan.md`, `docs/environment.md`, `docs/session-log.md`, `README.md`.

**Evidence:** documentation diff; no code or infrastructure changes except documentation.

**Questions still open:** none about the model. Pending decision: evaluate Block F before
Stage 09, or begin Stage 09 directly.

**Next session (target):**
- **Review next:** first v4 queue, proposed: Registries (Block F — never formally evaluated),
  Compose/Watchtower, SSH/VPS, Dockerfile/.dockerignore. Confirm at session start.
- **Work next:** Block F evaluation, then Stage 09 first checkbox (Oracle Cloud account).

**Question bank update:** no new technical questions; process questions defined for review.

**Commit / push:** `86ca138 docs: complete concept review and v4 session model` — from
`develop` to GitHub and GitLab; both remote `master` refs contain it. Working tree clean.

---

## 2026-10-21 — Session 06 (Review-only — v3 interactive format + Concepts 1–18)

**Phase / Stage:** Phase 9 — VPS Provisioning · Stage 09 — Pending (review-only; no new work)

**Session type:** Return after a long break. The student explicitly requested no new topics,
only recap/explanation/quizzes. The student defined the new **v3 interactive format** and
asked for it to be documented permanently. No Stage 09 checkboxes marked.

**Recap log (v3 — one concept at a time):**

| # | Concept | Explanation + analogy | Connection to previous | Student check / questions | Verdict |
|---|---|---|---|---|---|
| 1 | Código fuente (`Principal.py`) | "El código es el guion de la obra; la app ejecutándose es la obra en escena." Explained the three functions and the loop; code is the only real value. | Foundation; no previous concept. Next: dependencies. | "Lo entendí." Student insight: all infrastructure is born from the code; without knowing the app you cannot define dependencies, tests, tools or pipeline. Mentor confirmed and added the professional nuance (generic stages universal, implementation app-specific; company templates are parameterized). | ✅ |
| 2 | Dependencias (`requirements.txt`) | "El código es la receta; `requirements.txt` es la lista de compra con marca y versión exactas; el pipeline es la cocina que compra esa lista antes de cocinar." `requirements.txt` lists **Python packages**, not the Python version; here only `pytest==9.0.3`. `==` pins the exact version. Python 3.11 is defined in `setup-python`, the GitLab image and `FROM python:3.11-slim`. | Code → dependencies: `Principal.py` uses only stdlib; `test_principal.py` needs pytest; the test job installs the list, `pip-audit` audits it, and Docker installs it before copying code. | Student liked the salt analogy and asked what a more ambitious `requirements.txt` contains and which processes it affects. Mentor explained runtime vs dev, version specifiers, transitive deps/lock files, markers, extras, private indexes/hashes, composition; local install, CI tests, security, Docker cache/image, runtime/deploy, reproducibility, supply chain. Student: "es suficiente; no profundizar más." | ✅ |
| 3 | Tests (`test_principal.py` + pytest) | "El código es la receta; `requirements.txt` es la lista de compra; los tests son el catador que prueba el plato antes de que salga." 4 funciones con `assert`; pytest descubre `test_*`; el archivo no importa pytest. | Código → funciones; requirements → pytest; el job `test` ejecuta `pip install -r` + `pytest`; si falla, el job se pone rojo y `docker` no corre por `needs`. | Student asked if tests are a cornerstone, whether all serious projects have them, and if 20 `.py` files require 20 tests. Mentor: la práctica > el nombre del archivo; la mayoría de proyectos de producción tienen tests automatizados, pero no todos; los tests se escriben por comportamiento/riesgo, no por archivo; pirámide de tests; la cobertura es un mapa, no una meta; este proyecto tiene 4 casos básicos y huecos (bucle, división por cero). Student liked it and asked to preserve it. | ✅ (accepted) |
| 4 | Calidad y seguridad (puerta de 7 revisores) | "La cocina tiene inspectores: presentación, legibilidad, etiquetas, higiene y medidas; el plato sale solo si pasan todos." Roles: Ruff (lint rápido), Flake8 (estilo), Black (formato), MyPy (tipos), Pytest (comportamiento), Bandit (seguridad del código), pip-audit (vulnerabilidades de dependencias). | Tests prueban comportamiento; la puerta añade legibilidad, tipos, seguridad y salud de dependencias. GitHub corre `lint`/`test`/`security` en paralelo y `docker` necesita los tres; GitLab va `lint→test→security`. | Student asked to save the stage overview; mentor clarified that this is one concept and each tool will be taught separately. | ✅ (accepted) |
| 5 | Ruff | "Inspector rápido con checklist: ingredientes sin usar, envases sin etiqueta, cuchillos fuera de sitio." Linter estático en Rust; lee sin ejecutar; detecta imports/variables sin usar, nombres no definidos, comparaciones sospechosas, `except` amplios y código muerto. | Lee el código (C1); no ejecuta tests (C3); es el primer inspector de la puerta (C4); se instala en el job `lint`, no en `requirements.txt`. | Student liked it and asked to save it. | ✅ (accepted) |
| 6 | Flake8 | "Corrector de estilo del código: revisa que la receta esté escrita de forma legible y consistente." Linter estático; combina PyFlakes + pycodestyle + mccabe; reporta, no reescribe. | Lee el código (C1); complementa tests (C3); es otro inspector de la puerta (C4); se solapa con Ruff y contrasta con Black (informa vs reescribe). | Student liked it and asked to save it. | ✅ (accepted) |
| 7 | Black | "Planchador/maquetador del código: deja la presentación impecable y siempre igual." Formateador opinionated y determinista; reescribe comillas, espacios, paréntesis y saltos; 88 columnas por defecto. | Lee el código (C1); es otro inspector de la puerta (C4); contraste con Flake8 (informa vs reescribe); se solapa con `ruff format`, que aquí no se usa. | Student liked it and asked to save it. | ✅ (accepted) |
| 8 | MyPy | "Inspector de medidas/unidades: verifica que las recetas usen las mismas unidades antes de cocinar." Chequeador de tipos estático; lee anotaciones; detecta argumentos/retornos incompatibles, `Optional` sin `None`, contenedores/atributos; no ejecuta. | Código (C1); tests runtime vs estático (C3); gate (C4); tipos vs estilo/formato (C5–C7). | Student liked it and asked to save it. | ✅ (accepted) |
| 9 | Bandit | "Inspector de higiene de la cocina: revisa carne cruda junto a la ensalada, productos de limpieza cerca de la comida." Escáner de seguridad estático (SAST); lee el código sin ejecutarlo; busca secretos, `eval`/`exec`, `pickle`, `yaml.load`, `subprocess` con `shell=True`, `os.system`, `assert`, cripto débil; reporta severidad/confianza. | Código (C1); complementa tests (C3); es el inspector de seguridad de la puerta (C4); contrasta con calidad/tipos (C5–C8); pip-audit mirará dependencias. | Student liked it and asked to save it. | ✅ (accepted) |
| 10 | pip-audit | "Inspector de recalls del proveedor: comprueba si los ingredientes traen una alerta sanitaria conocida." Auditor de dependencias; resuelve `requirements.txt` (incluye transitivas) y compara con PyPI Advisory DB/OSV; detecta CVEs conocidos, no código, zero-days, SO, imagen base ni Actions. | Dependencias (C2); pytest y transitivas (C3); cierra el job `security` de la puerta (C4); Bandit mira el código (C9). | Student liked it and asked to save it. | ✅ (accepted) |
| 11 | Git/`.gitignore` | "Git es el álbum de fotos del proyecto; `.gitignore` es la lista de lo que no quieres fotografiar." Git guarda snapshots (working tree → staging → commits); `.gitignore` excluye archivos no trackeados, no los borra; si ya están trackeados, `git rm --cached`. | Código fuente (C1); dependencias (C2); cachés generadas por pytest/MyPy/Ruff (C3–C10); el push es otro tema. | Student liked it and asked to save it. | ✅ (accepted) |
| 12 | YAML/pipelines | "Orden de trabajo de un taller: estaciones, qué se hace en cada una y cuál debe terminar antes." YAML describe datos/configuración (indentación, `clave: valor`, listas con `-`); el pipeline declara eventos, jobs, runners y pasos; `needs`/stages ordenan; el runner ejecuta. | Materializa la puerta (C4); usa dependencias (C2), tests (C3) y herramientas (C5–C10); el YAML se versiona con Git (C11). | Student liked it and asked to save it. | ✅ (accepted) |
| 13 | Flujo del push | "El commit cierra y etiqueta el paquete; el push lo entrega en el edificio central; los inspectores lo abren." `commit` guarda local; `push` envía commits (no working tree) a `github`/`gitlab`; push a `develop` dispara CI; PR a `master` también; GitLab es espejo manual. | Git (C11); despierta YAML (C12); activa la puerta (C4); oficializa C2–C10. | Student liked it and asked to save it. | ✅ (accepted) |
| 14 | Docker/Dockerfile | "Receta → kit de comida sellado → kit abierto y funcionando." Dockerfile es la receta; imagen es el paquete inmutable (Python + deps + código); contenedor es la instancia en ejecución. `FROM`, `ENV`, `WORKDIR`, `COPY`, `RUN`, `CMD`; build cache por capas. | Código (C1) y dependencias (C2); el job `docker` corre tras la puerta (C4/C12/C13); `.dockerignore` y registries son temas aparte. | Student liked it and asked to save it. | ✅ (accepted) |
| 15 | `.dockerignore` | "`.gitignore` decide qué no va al álbum; `.dockerignore` decide qué no va en la caja de envío." Filtra el contexto de build; no borra archivos ni cambia Git; no entra en la imagen por sí solo, lo que entra lo decide `COPY`. | Complementa `.gitignore` (C11) y el Dockerfile/contexto (C14); protege secretos y acelera builds; requirements/código sí entran (C1–C2). | Student liked it and asked to save it. | ✅ (accepted) |
| 16 | Registries | "Almacén de kits de comida sellados; cada kit tiene dirección y etiqueta." Docker Hub, GHCR y GitLab Registry guardan imágenes, no código; login con token, build una vez, `tag` y `push` a cada uno; etiqueta por commit + `latest`. | Git (C11) guarda recetas, registry guarda imágenes; Dockerfile (C14), `.dockerignore` (C15), job tras la puerta (C4/C12/C13); VPS hará `pull`. | Student liked it and asked to save it. | ✅ (accepted) |
| 17 | Compose/Watchtower | "Compose es el director de orquesta; Watchtower es el vigilante nocturno." Compose declara servicios (`app`, `watchtower`) y Engine los monta; Watchtower revisa cada 30s, hace `pull` y recrea el contenedor (no reconstruye). | Dockerfile (C14) crea la imagen, registry (C16) la guarda, Compose la ejecuta; `latest` local simula CD; VPS fijará commit; SSH sigue. | Student liked it and asked to save it. | ✅ (accepted) |
| 18 | SSH/VPS | "El VPS es una casa remota sin recepcionista; SSH es la puerta blindada; la pública es el candado y la privada la llave del bolsillo." VPS = máquina Linux persistente con IP, sin GUI, no un contenedor. SSH = túnel cifrado cliente `ssh` ↔ `sshd` puerto 22; host key la primera vez; autenticación por llaves. | Cierra el recorrido: registry (C16) surte la imagen, Compose (C17) la corre en el VPS; SSH es la puerta de administración; push/gate (C4/C13) antes. | Student liked it and asked to save it. | ✅ (accepted) |

**Concept 2 — canonical explanation (2026-10-21, student-requested permanence):**
- **Correction:** `requirements.txt` does **not** install Python. It lists Python
  packages. The Python version is defined outside: GitHub Actions `python-version: "3.11"`,
  GitLab `image: python:3.11`, Docker `FROM python:3.11-slim`.
- **What it is here:** one line, `pytest==9.0.3`. The `==` pins the exact version; it is a
  test dependency, not a runtime dependency. The app uses only `time` from the stdlib.
- **Analogy to reuse:** the code is the recipe; `requirements.txt` is the shopping list
  with exact brand/version; the pipeline is the kitchen that buys that list before cooking.
  Without a pinned version, each kitchen uses a different salt and the dish changes;
  without the list, the kitchen does not know what to buy.
- **What a more ambitious file contains:** runtime deps; dev/test deps (often in
  `requirements-dev.txt`); version specifiers (`==`, `~=`, ranges); transitive deps and
  lock files; environment markers (`; sys_platform == "win32"`); extras
  (`uvicorn[standard]`); private indexes and hashes; composition (`-r`, `-c`).
- **Processes it affects:** local install/onboarding; CI test job (`pip install -r`);
  security (`pip-audit -r`, Dependabot/Renovate); Docker build (layer cache, image size,
  attack surface); runtime/deploy (what is inside the image); reproducibility/rollback;
  supply chain (pinned versions, hashes, private indexes).
- **Project-specific nuances:** quality/security tools (`flake8`, `black`, `ruff`, `mypy`,
  `bandit`) are installed ad hoc in CI, not pinned in `requirements.txt` — a reproducibility
  gap for a more ambitious project. The Dockerfile installs `pytest` into the runtime image;
  separating runtime/dev requirements or using a multi-stage build is a future optimization.
- **Status:** student said the explanation was sufficient and asked not to go deeper.
  Future reviews must reuse this explanation and the salt analogy, not replace them.

**Concept 3 — canonical explanation (2026-10-21, student-requested permanence):**
- **The cornerstone is the practice, not the filename:** automated, repeatable behavior
  verification. `test_*.py` is only pytest's discovery convention.
- **Do all serious projects have tests?** Most production projects have some automated
  tests, but "all" is too absolute. Prototypes, temporary scripts or exploratory notebooks
  may not; critical systems (money, auth, data, public APIs) normally do. Tests include
  unit, integration, end-to-end, API, load and security tests — not only `test_*.py`.
- **Why they matter:** only tests prove the program does what it promises. Ruff checks
  style, Black format, MyPy types, Bandit security — none proves `suma(2, 3) == 5`. Tests
  are a safety net for refactoring and make CI meaningful. Without tests, a green pipeline
  can publish wrong behavior.
- **20 source files ≠ 20 tests:** tests are written by behavior/risk, not by file count.
  A single test can cross several files; one file can need many cases. Examples: 20 source
  files → 8 test files with 150 cases; or 20 test files with 1 case each; or 5 integration
  files covering cross-file flows.
- **Test pyramid:** many unit tests (fast, isolated), fewer integration tests (several
  pieces together), few end-to-end tests (full flow, slow). Not every file needs a unit
  test: generated code, config, trivial wrappers and one-off scripts often do not.
- **Coverage caveat:** 100% coverage does not mean good tests. Coverage is a map to find
  gaps, not a goal by itself; assertions, edge cases and behavior matter more.
- **Project-specific:** `test_principal.py` has 4 cases for 3 functions. It does not test
  the `while True` loop or division by zero; it is a basic suite, not exhaustive. In a
  20-file project, organize tests by module or feature and add integration tests for flows
  that cross files.
- **Analogy to reuse:** code = recipe; `requirements.txt` = shopping list; tests = the
  taster/quality control at the kitchen pass. You do not need one taster per cook; you put
  checks at the critical points.
- **Connection:** code functions (Concept 1) → pytest dependency (Concept 2) → `test` job
  → a failed test stops `docker` via `needs`.
- **Status:** student liked the explanation and asked to preserve it; no further questions
  at this time. Reuse this explanation; do not expand unless the student asks.

**Concept 4 — canonical explanation (2026-10-21, student-requested permanence):**
- **Scope:** this is the **quality/security gate as one concept**, not the individual tools.
  Each tool will be taught separately (Ruff first, then Flake8, Black, MyPy, Bandit,
  pip-audit).
- **Why the gate exists:** tests prove behavior, not readability, formatting consistency,
  type safety, code security or dependency health. A program can pass tests and still be
  hard to maintain or dangerous to publish.
- **The 7 reviewers and their questions:**
  - **Ruff:** cheap lint errors (unused imports, undefined names, bad practices); in this
    repo it caught disordered imports in `test_principal.py`.
  - **Flake8:** PEP 8 style/readability (spaces, line length, naming).
  - **Black `--check`:** formatting consistency; CI only checks, does not modify.
  - **MyPy:** static type checking without running the program.
  - **Pytest:** behavior tests (already validated as Concept 3).
  - **Bandit:** code security (hardcoded secrets, dangerous calls); excludes tests.
  - **pip-audit:** known vulnerabilities in `requirements.txt`.
- **Quality vs security:** Ruff, Flake8, Black, MyPy and Pytest cover
  correctness/readability/types/behavior; Bandit and pip-audit cover security of code and
  dependencies.
- **Pipeline placement:** GitHub Actions has `lint`, `test` and `security` jobs in parallel;
  `docker` has `needs: [lint, test, security]`. GitLab runs `lint → test → security`. Any
  failure blocks image build/publish. That is the gate.
- **Analogy to reuse:** the kitchen pass with inspectors: presentation, recipe readability,
  ingredient labels/expiry, hygiene and measurements. The dish only leaves if all pass.
  Tests are the taster; the gate adds the inspectors.
- **Nuance:** Ruff/Flake8/Black overlap; a real project may consolidate them. No tool is
  infallible (false positives/negatives); tests and human review are still necessary.
- **Status:** student asked to save this explanation; no further questions at this time.
  Reuse it; teach the individual tools one at a time.

**Concept 5 — Ruff (canonical explanation, 2026-10-21, student-requested permanence):**
- **What it is:** a **static linter** written in Rust. It reads the code without executing
  it and is very fast. It is not a test runner, formatter, type checker, security scanner or
  dependency auditor.
- **What it catches:** unused imports and variables, undefined names, suspicious
  comparisons, overly broad `except`, dead code, f-strings without placeholders and other
  cheap hygiene errors. In this project it flagged an import issue in `test_principal.py`.
- **What it does not do:** run `pytest`, check types (MyPy), scan secrets/dangerous calls
  (Bandit), audit dependencies (pip-audit) or enforce formatting (Black). Ruff also offers
  `ruff format`, but this project does not use it for that.
- **Pipeline placement:** the `lint` job runs `ruff check .`. If Ruff fails, `lint` is red
  and `docker` does not run because of `needs`. Ruff is installed ad hoc in the job, not from
  `requirements.txt`.
- **Configuration:** this repo has no `pyproject.toml`/`ruff.toml`, so Ruff runs its default
  rules. Real projects configure selected/ignored rules, auto-fixes and per-file ignores.
- **Connection:** reads the code from Concept 1; complements tests (Concept 3); is the first
  inspector of the quality gate (Concept 4). It overlaps with Flake8; a real project may
  consolidate them.
- **Analogy to reuse:** the fast inspector with a checklist who catches obvious kitchen
  hazards (unused ingredients, unlabeled containers, knives left out), not the deep quality
  of the dish.
- **Status:** student liked the explanation and asked to save it. Reuse it; do not expand
  unless the student asks.

**Concept 6 — Flake8 (canonical explanation, 2026-10-21, student-requested permanence):**
- **What it is:** a **static Python linter** that reads code without executing it. It
  combines **PyFlakes** (simple logic errors such as unused imports or undefined names),
  **pycodestyle** (PEP 8 style: spaces, line length, indentation) and **mccabe** (complexity).
  It reports problems; it does **not** rewrite files.
- **What it catches:** lines too long, wrong spacing/indentation, misplaced blank lines,
  unused imports, undefined names, odd comparisons with `None`, empty/overly broad `except`,
  and unnecessarily complex code. With plugins it can check naming, security, etc.; this
  project runs it with default configuration (no `.flake8`, `setup.cfg` or `tox.ini`).
- **What it does not do:** run `pytest`, check types (MyPy), scan secrets/dangerous calls
  (Bandit), audit dependencies (pip-audit) or fix formatting (Black). It tells you something
  is wrong or unreadable; you decide how to fix it.
- **Pipeline placement:** the `lint` job runs `flake8 .` before Black, Ruff and MyPy. If it
  fails, the job stops and `docker` does not run via `needs`. Flake8 is installed ad hoc in
  the job, not from `requirements.txt`.
- **Connection:** reads code from Concept 1; complements tests (Concept 3); is another
  inspector of the quality gate (Concept 4). It overlaps heavily with Ruff; this project uses
  both for learning, but a real project may consolidate. Key contrast with Black: Flake8
  **reports**, Black **rewrites**.
- **Analogy to reuse:** the code style proofreader; it checks that the recipe is written
  legibly and consistently, not whether the dish tastes good (tests) or the ingredients are
  safe (Bandit).
- **Status:** student liked the explanation and asked to save it. Reuse it; do not expand
  unless the student asks.

**Concept 7 — Black (canonical explanation, 2026-10-21, student-requested permanence):**
- **What it is:** a **formatter**, not a linter. It rewrites the file to a single consistent
  format. It is opinionated (few options) and deterministic (same input → same output).
- **What it changes:** quotes, spacing, parentheses, line breaks and line length (88 columns
  by default). It normalizes presentation; it does not change logic, rename variables, sort
  imports or fix errors.
- **Local vs CI:** locally `black .` rewrites files. In CI `black --check .` does not modify
  anything; it only verifies the code is already formatted. If it fails, run Black locally,
  review the diff, commit and push again.
- **What it does not do:** run tests, check types (MyPy), scan secrets (Bandit), audit
  dependencies (pip-audit) or detect logic/lint issues (Ruff/Flake8).
- **Pipeline placement:** runs in the `lint` job after Flake8 and before Ruff/MyPy. Failure
  stops the job and `docker` does not run via `needs`. No Black configuration in this repo,
  so defaults apply.
- **Connection:** reads code (Concept 1); is another inspector of the quality gate
  (Concept 4); contrasts with Flake8 (Concept 6): Flake8 **reports**, Black **rewrites**.
  It overlaps with Ruff, which can format via `ruff format`, but here Ruff is only the linter.
  Black uses 88 columns and Flake8 defaults to 79; real projects align them to avoid conflict.
- **Analogy to reuse:** the code's ironer/typesetter: it makes the presentation impeccable
  and consistent, but does not decide whether the recipe is good (tests) or the ingredients
  are safe (Bandit).
- **Status:** student liked the explanation and asked to save it. Reuse it; do not expand
  unless the student asks.

**Concept 8 — MyPy (canonical explanation, 2026-10-21, student-requested permanence):**
- **What it is:** a **static type checker**. It reads type annotations and verifies
  consistency without executing the program. It is not a test, formatter or security tool.
- **What it catches:** wrong argument types for annotated functions, wrong return types,
  `Optional` used without checking `None`, incompatible list/dict element types, missing
  attributes and incompatible overrides.
- **What it does not catch:** logic errors, division by zero, tests, style, secrets,
  dependencies. Python does not enforce type hints at runtime; annotations are a promise
  MyPy checks before execution. `division(10, 0)` remains a runtime error, not a type error.
- **Project-specific:** `Principal.py` and `test_principal.py` have **no type annotations**.
  `mypy .` runs in CI, but without annotations its real coverage is limited: many functions
  are `Any` and default MyPy does not deeply check untyped definitions. This is a
  debt/improvement: annotating functions would let MyPy catch `suma("2", 3)` or a wrong
  return type.
- **Pipeline placement:** last step of the `lint` job, after Flake8, Black and Ruff. Failure
  turns `lint` red and `docker` does not run via `needs`. Installed ad hoc in CI, not from
  `requirements.txt`. No MyPy configuration in this repo; real projects configure strictness
  (`strict`, `disallow_untyped_defs`, etc.).
- **Connection:** reads code (Concept 1); complements runtime tests (Concept 3); is another
  inspector of the gate (Concept 4). Tests check real values; MyPy checks type coherence
  before running. Ruff/Flake8 check style/simple logic; Black formats; MyPy checks types.
- **Analogy to reuse:** the kitchen measurement/unit inspector: verifies that a recipe asking
  for 200 grams is not using 200 liters. It does not taste the dish (tests) or check hygiene
  (Bandit).
- **Status:** student liked the explanation and asked to save it. Reuse it; do not expand
  unless the student asks.

**Concept 9 — Bandit (canonical explanation, 2026-10-21, student-requested permanence):**
- **What it is:** a **static security scanner** for Python (SAST). It reads code without
  executing it and looks for dangerous patterns. It is not a test, formatter, type checker
  or dependency auditor.
- **What it finds:** hardcoded secrets/passwords, `eval`/`exec`, unsafe `pickle`
  deserialization, `yaml.load`, `subprocess` with `shell=True`, `os.system`,
  `tempfile.mktemp`, weak cryptography and `assert` in production code. Findings carry
  severity and confidence; not every finding is a real vulnerability, so triage is required.
- **Project-specific:** the `security` job runs
  `bandit -r . -x "./__pycache__,./test_principal.py"`. Tests are excluded because they use
  `assert` intentionally; Bandit flags `assert` because Python removes it under `-O`, so it
  is not a production safety control. No Bandit configuration in this repo; default rules.
- **What it does not do:** detect dependency CVEs (pip-audit), execute the program, test
  logic, check style/types or replace secure design and human review. It can produce false
  positives and false negatives.
- **Pipeline placement:** runs in the `security` job alongside pip-audit. Failure turns
  `security` red and `docker` does not run via `needs`. Installed ad hoc in CI, not from
  `requirements.txt`. Real projects adjust severity/confidence thresholds, skip specific
  checks and justify `# nosec` suppressions.
- **Connection:** reads code (Concept 1); complements tests (Concept 3); is the security
  inspector of the gate (Concept 4). Ruff/Flake8/Black/MyPy cover quality/style/format/types;
  Bandit covers dangerous practices inside the code. pip-audit covers dependencies.
- **Analogy to reuse:** the kitchen hygiene/food-safety inspector: checks raw chicken next to
  salad or cleaning products near food; does not taste the dish (tests) or check supplier
  recalls (pip-audit).
- **Status:** student liked the explanation and asked to save it. Reuse it; do not expand
  unless the student asks.

**Concept 10 — pip-audit (canonical explanation, 2026-10-21, student-requested permanence):**
- **What it is:** a **dependency security auditor**. It resolves `requirements.txt`, obtains
  exact versions including transitive dependencies, and compares them with known
  vulnerability databases (PyPI Advisory Database and OSV).
- **Project command:** `pip-audit -r requirements.txt` in the `security` job. It also audits
  pytest's transitive dependencies, not just the single direct pin. A known vulnerability
  turns `security` red and blocks `docker` via `needs`. No configuration or ignored
  vulnerabilities; installed ad hoc in CI.
- **What it finds:** known CVEs/advisories in installed or resolved Python packages.
- **What it does not do:** find errors in your code (Bandit), detect unknown malware or
  zero-days, audit the OS, Docker base image or GitHub Actions, or guarantee a package is
  safe. It only compares against known advisories.
- **Caveat:** `requirements.txt` is not a lock file. pip-audit resolves current versions, so
  results can change if transitive dependencies change. A lock file improves reproducibility
  but is not a security guarantee. Dev dependencies are audited too because they are attack
  surface in CI. Real projects use justified `--ignore-vuln` entries and may use `--fix`.
- **Connection:** dependencies (Concept 2); pytest/transitive deps (Concept 3); closes the
  gate's `security` job (Concept 4). Bandit scans code patterns; pip-audit scans third-party
  packages. Ruff/Flake8/Black/MyPy cover quality/style/format/types.
- **Analogy to reuse:** the supplier-recalls inspector: checks whether ingredients have a
  known health alert. Bandit checks how you cook; pip-audit checks what ingredients you use.
- **Status:** student liked the explanation and asked to save it. Reuse it; do not expand
  unless the student asks.

**Concept 11 — Git/`.gitignore` (canonical explanation, 2026-10-21, student-requested permanence):**
- **Git:** version-control system that records the project's history. Three zones:
  **working tree** (current files), **staging area** (what `git add` prepares) and
  **repository** (commits, snapshots). `git status` shows changes, staged files and untracked
  files. A commit is local; push is a separate topic.
- **`.gitignore`:** tells Git which **untracked** files not to track. It does not delete
  files. If a file is already tracked, adding it to `.gitignore` has no effect; use
  `git rm --cached <file>` and commit. `git check-ignore -v <file>` shows which rule matches.
- **Project rules:** `_archive/` (planning-only, not public repo), Python caches
  (`__pycache__/`, `*.py[cod]`, `.pytest_cache/`, `.mypy_cache/`, `.ruff_cache/`), local
  environments (`.venv/`, `venv/`), OS/editor cruft (`.DS_Store`, `Thumbs.db`, `.idea/`,
  `.vscode/`, `*.swp`, `*~`), sensitive material (`*.key`, `*.pem`, `.env`, `.env.*` with
  `!.env.example`) and `*.log`. Patterns apply top-down; `!` negates.
- **Commit:** source, tests, `requirements.txt`, `Dockerfile`, CI config, `.gitignore`,
  `.gitattributes`, docs and `.env.example`. **Do not commit:** virtualenvs, caches, logs,
  real `.env`/keys or local Docker state.
- **Security caveat:** `.gitignore` is not a security barrier. A secret already committed
  remains in history; rotating it and removing it from history is required. `.gitattributes`
  is separate: it controls line endings (`LF`/`CRLF`), not ignore rules.
- **Connection:** protects source (Concept 1) and dependencies (Concept 2); quality tools
  (Concepts 5–10) generate caches that should be ignored. YAML/push/Docker are separate.
- **Analogy to reuse:** Git is the project's photo album; `.gitignore` is the list of things
  you do not want to photograph: temporary trash, perishable food and private documents.
- **Status:** student liked the explanation and asked to save it. Reuse it; do not expand
  unless the student asks.

**Concept 12 — YAML/pipelines (canonical explanation, 2026-10-21, student-requested permanence):**
- **YAML:** text format for data/configuration; it declares, it does not execute. Indentation
  defines structure (two spaces, never tabs); `key: value`; `-` lists; quote ambiguous values
  such as `"3.11"` to avoid numeric parsing; quote strings containing `:`.
- **GitHub Actions structure:** `on` triggers (push to `develop`, pull request to `master`;
  a direct push to `master` does not match this `on`); `jobs` (`lint`, `test`, `security`,
  `docker`); `runs-on: ubuntu-latest`; `steps` with `uses:` (prebuilt actions) or `run:`
  (shell; `run: |` for multiple commands); `needs: [lint, test, security]` makes `docker`
  wait for all three.
- **Execution model:** each job starts on a fresh runner, so every job does its own
  `checkout` and installs what it needs. `lint`, `test` and `security` run in parallel;
  `docker` waits. A failed step fails its job; a failed required job blocks dependent jobs.
- **GitLab CI:** different schema, also YAML. `stages: lint → test → security`; each job has
  `stage`, `image` and `script`. Jobs in the same stage run in parallel; the next stage waits.
  Here each stage has one job, so it is sequential. This file is **validation-only**; image
  publishing happens only in GitHub Actions (ADR-0007).
- **YAML vs pipeline:** YAML is the work order/plan; the runner is the workshop that executes
  it. The YAML lives in Git, is reviewed and versioned as code. Tools from Concepts 5–10
  appear as commands inside steps.
- **Connection:** materializes the gate (Concept 4); installs dependencies (Concept 2), runs
  tests (Concept 3), and calls Ruff/Flake8/Black/MyPy/Bandit/pip-audit (Concepts 5–10); the
  YAML is tracked via Git (Concept 11). Push/registries are separate topics.
- **Analogy to reuse:** the workshop work order: stations, tasks and which station must finish
  first; the runner is the workshop.
- **Status:** student liked the explanation and asked to save it. Reuse it; do not expand
  unless the student asks.

**Concept 13 — Push flow (canonical explanation, 2026-10-21, student-requested permanence):**
- **Commit vs push:** `commit` stores a snapshot in the **local** repository; `push` sends
  those commits to a **remote**. It does not upload uncommitted working-tree changes or
  ignored files.
- **Project remotes:** `github` (GitHub `proyecto1`, main; full pipeline, image publishing)
  and `gitlab` (GitLab `repo2`, mirror/storage; validation-only). No `origin`; push explicitly
  to each remote. `develop` is the working branch; `master` is the stable/showcase branch.
- **Normal flow:** `git status` → `git add <intended files>` → `git commit` → `git fetch
  github` → `git push github develop`. The push triggers the GitHub workflow (`on: push:
  branches: ["develop"]`); `lint`/`test`/`security` run and `docker` runs only if all pass.
  Local checks are rehearsal; the official verdict is remote CI.
- **Mirror:** `git push gitlab develop` separately; Git does not auto-push to all remotes.
- **Branches/PR:** develop → pull request to master; `pull_request` toward master also
  triggers CI. A feature-branch push alone does not trigger this workflow; a direct push to
  master is not in the `on` and must be avoided. Merge to master only after green CI.
- **Practical:** rejected push (non-fast-forward) → fetch/integrate; do not `--force` shared
  branches. `pull` = fetch + integrate; `fetch` only downloads refs. GitHub uses HTTPS/token;
  GitLab uses SSH (`git@gitlab.com:...`); keys/secrets are not in the YAML. At the time of
  this concept, `C:\Repo2` had 8 modified docs **uncommitted**, so a push would not include
  them.
- **Connection:** Git (C11) stores; push wakes YAML (C12) and the gate (C4); only then
  C2–C10 run officially. Registries/Docker publishing are later.
- **Analogy to reuse:** commit seals/labels the package; push delivers it to the central
  building; the pipeline inspectors open it and decide whether it reaches the factory.
- **Status:** student liked the explanation and asked to save it. Reuse it; do not expand
  unless the student asks.

**Concept 14 — Docker/Dockerfile (canonical explanation, 2026-10-21, student-requested permanence):**
- **Three levels:** Dockerfile = recipe; image = immutable sealed package (Python, deps,
  code); container = running instance of the image. An image is the mold; a container is the
  piece running.
- **Project Dockerfile:** `FROM python:3.11-slim` (base with Python 3.11, not project deps);
  `ENV PYTHONDONTWRITEBYTECODE=1` avoids `__pycache__`; `ENV PYTHONUNBUFFERED=1` makes logs
  immediate; `WORKDIR /app`; `COPY requirements.txt .`; `RUN pip install --no-cache-dir ...`
  during build; `COPY Principal.py .`; `CMD ["python", "Principal.py"]` at container start.
- **Build vs run:** `docker build -t mi-app:latest .` creates the image; the `.` is the build
  context. `docker run --rm mi-app:latest` creates/starts a container; this app prints and
  exits, so the container stops; `--rm` removes it.
- **Layer cache:** changing `Principal.py` reuses the pip-install layer and only redoes the
  code copy. Changing `requirements.txt` invalidates pip install and later layers. That is why
  requirements are copied before code.
- **Project realities/debt:** the image installs pytest because it is in `requirements.txt`,
  although tests are not copied and `Principal.py` uses only stdlib; splitting prod/dev deps
  or multi-stage is an optimization. No `USER` → runs as root; no `EXPOSE` (no port); the
  `python:3.11-slim` tag can move (pin a digest for strict reproducibility); never bake
  secrets into the image.
- **Connection:** packages code (Concept 1) and dependencies (Concept 2); `docker` runs after
  the gate (Concepts 4/12/13); tests are not inside the image; `.dockerignore` and registries
  are separate topics.
- **Analogy to reuse:** Dockerfile = recipe; image = sealed meal kit with ingredients/tools;
  container = that kit opened and running in any Docker kitchen.
- **Status:** student liked the explanation and asked to save it. Reuse it; do not expand
  unless the student asks.

**Concept 15 — `.dockerignore` (canonical explanation, 2026-10-21, student-requested permanence):**
- **What it does:** filters the **build context** sent by `docker build ... .` before the
  daemon sees it. It does not delete local files, does not change Git tracking and does not
  by itself put/remove files in the image; `COPY` decides what enters the image.
- **Difference from `.gitignore`:** `.gitignore` controls what enters Git; `.dockerignore`
  controls what enters Docker's context. `.dockerignore` can exclude tracked files (e.g.,
  `docs/`); overlap exists but they are not interchangeable.
- **Project rules:** excludes `.git` metadata, Python caches/venvs, logs, OS/editor cruft,
  keys/`.env`, `_archive/`, `docs/`, `screenshots/`, `scripts/`, `CICD.txt`. It must not
  exclude `requirements.txt` or `Principal.py`. Tests may be in the context but this
  Dockerfile only copies the app file; with `COPY . .` they would enter.
- **Benefits:** smaller/faster context, fewer cache invalidations, less risk of secrets.
  Ignored files that change do not invalidate the build context. A secret already baked into
  an old layer is not fixed by adding it to `.dockerignore`; rebuild without it and rotate it.
- **Connection:** complements Git/`.gitignore` (Concept 11) and the Dockerfile/build context
  (Concept 14); code/deps must enter (Concepts 1–2); tests run in CI, not in the image.
  Registries are next.
- **Analogy to reuse:** `.gitignore` decides what stays out of the photo album;
  `.dockerignore` decides what stays out of the shipping box to the workshop.
- **Status:** student liked the explanation and asked to save it. Reuse it; do not expand
  unless the student asks.

**Concept 16 — Registries (canonical explanation, 2026-10-21, student-requested permanence):**
- **What it is:** a warehouse for Docker images (layers), not source code. Git moves text;
  the registry moves images. A name is `registry/namespace/repository:tag`; without registry,
  Docker assumes Docker Hub.
- **Project registries:** Docker Hub `erickdev8/mi-app` (consumption), GHCR
  `ghcr.io/ericksuper8000-source/mi-app` (GitHub backup), GitLab
  `registry.gitlab.com/ericksuper80-group/repo2` (GitLab backup). Same image in three places
  for redundancy. Only GitHub Actions publishes (ADR-0007); GitLab validates.
- **Job flow:** login to all three with `--password-stdin` and scoped tokens → build once →
  tag with `${GITHUB_SHA:0:8}` and `latest` → `docker tag` for each registry name → `docker
  push` to each. `docker tag` is an alias, not a copy.
- **Security:** use scoped tokens, not account passwords; secrets live in GitHub/GitLab;
  never in YAML/repo; rotate leaked tokens. `--password-stdin` avoids exposing them in
  processes/logs.
- **Tags:** commit tag traces image → code; `latest` is a mutable convention and gets
  overwritten; deploy by commit tag or immutable digest for precision.
- **Push/pull:** push uploads missing layers; pull downloads missing layers; shared layers
  are reused. A failed push fails the job; if another registry already received the image,
  state is partial and rerunning is effectively idempotent for the same tags.
- **Connection:** code in Git (C11/C13); image from Dockerfile (C14); context filtered by
  `.dockerignore` (C15); gate green before publishing (C4/C12). VPS/server will `docker pull`
  later.
- **Analogy to reuse:** registry = warehouse of sealed meal kits; each has an address and
  label; `latest` is “newest on the shelf”; commit tag is the batch number tracing the recipe.
  Git stores recipes; the registry stores kits.
- **Status:** student liked the explanation and asked to save it. Reuse it; do not expand
  unless the student asks.

**Concept 17 — Compose/Watchtower (canonical explanation, 2026-10-21, student-requested permanence):**
- **Compose:** declarative multi-container tool. `docker-compose.yml` declares `services`;
  Compose asks the Docker Engine to converge to that state. Compose decides, Engine executes.
  It does not build images here (no `build:`); it pulls them from the registry.
- **Project services:** `app` uses `erickdev8/mi-app:latest`, fixed container name,
  `restart: always` (the app loops printing every 5 seconds); `watchtower` uses pinned
  `containrrr/watchtower:1.7.1`, `restart: always`, mounts `/var/run/docker.sock` (powerful,
  sensitive access to Engine), `DOCKER_API_VERSION=1.41` and `command: --interval 30`.
- **Commands:** `docker compose up -d`, `ps`, `logs -f app`, `down`. `up` creates/starts;
  `down` removes containers/network, not images.
- **Watchtower/CD simulation:** every 30s it checks whether a watched container's image has a
  newer version; if so, stops, removes, pulls and recreates it with the same configuration.
  It does not rebuild. Compose does not watch the registry; Watchtower does.
- **`latest` local vs commit tag:** `app` uses `latest` deliberately only locally so
  Watchtower detects changes and simulates CD (ADR-0004). The VPS (Phase 11) will pin the
  commit tag for deterministic deployments. `latest` is not a production best practice.
- **Connection:** Dockerfile (C14) builds, registry (C16) stores, Compose runs, Watchtower
  updates; after gate/push (C4/C13). SSH/VPS is next.
- **Analogy to reuse:** Compose is the orchestra conductor reading the plan; Engine is the
  workshop; Watchtower is the night watchman who checks every 30s and swaps the old meal kit
  for the new one without rebuilding it.
- **Status:** student liked the explanation and asked to save it. Reuse it; do not expand
  unless the student asks.

**Concept 18 — SSH/VPS (canonical explanation, 2026-10-21, student-requested permanence):**
- **VPS:** a persistent Linux machine in a data center, with its own IP, running 24/7 and
  headless (no monitor/keyboard). It is a virtual machine, **not** a container; Docker runs
  containers inside it. Oracle Cloud Always Free is the planned provider (Phase 9).
- **SSH:** Secure Shell, an encrypted remote-control channel. Client `ssh` on the PC; server
  `sshd` listening on port **22**; gives a remote shell, not a GUI.
- **Connection sequence:** resolve IP → TCP to port 22 → server presents host key → client
  checks `known_hosts` (first time shows the authenticity warning) → encrypted tunnel →
  authentication (password or key) → remote shell; prompt shows the remote hostname.
- **Keys:** public key = padlock left on the server; private key = key that never leaves the
  local machine. Server sends a challenge only the private key can answer; the private key is
  never transmitted. One key per door: GitHub, GitLab and VPS (`id_ed25519_vps`); alias in
  `~/.ssh/config` (`mi-vps`). Never share/commit the private key.
- **First connection:** the warning is normal once; verify the fingerprint and accept; it is
  stored. A later unexplained fingerprint change is an alert (possible MITM). Never accept
  blindly.
- **Headless:** CLI is enough to install Docker, run containers, read logs. Closing SSH does
  not stop the server or containers.
- **Project:** the VPS pulls the image from the registry; it never builds. Compose runs it.
  Local uses `latest` for CD simulation; VPS will pin the commit tag. Phase 9 creates the
  Oracle account/VPS; Phase 10 hardens SSH (keys only, no root, no password).
- **Connection:** push (C13) → gate (C4) → registry (C16) → VPS pulls → Compose (C17) runs;
  SSH (C18) is the administration door.
- **Analogy to reuse:** VPS = house in another city with no receptionist; SSH = armored door
  with intercom; public key = padlock left on the door; private key = the only key in your
  pocket; one key per door.
- **Status:** student liked the explanation and asked to save it. Reuse it; do not expand
  unless the student asks.

**Student insight — permanent principle (documented 2026-10-21):**
- The code defines the stack; the stack defines dependencies, tests, build and pipeline.
  A pipeline cannot be designed without knowing the application. Analogy: you do not
  build the road before knowing whether cars or trains will use it.
- Documented in `AGENTS.md` → "Permanent Engineering Principles" and in
  `docs/delivery-story.md` → "Reglas de Oro" (v2.8).

**New review format — v3 (student decision, permanent):**
- One concept at a time, simple explanation + example/analogy.
- Explicit connection to previously validated concepts.
- Space for comprehension check and student questions; wait for "asimilado y sin
  preguntas" before advancing.
- No large general summaries and no full delivery-story dump; the story is source
  material, told incrementally.
- Optional quiz at the end, one question at a time.
- Mandatory before every work session, especially after a break.
- Documented in `AGENTS.md` (Daily Recap v3 + Session Flow Preference v3) and
  `docs/delivery-story.md` rule.

**Work session:** None — review only. No Stage 09 work.

**Repo state verified (2026-10-21, real `git fetch` to both remotes):**
- `develop` = `github/develop` = `gitlab/develop` = `fe37aa7` (contains the feature6/feature7 commits).
- `github/master` = `2fd2de9`; `gitlab/master` = `8cce10c`; both contain `fe37aa7`; `git diff` between all refs = 0.
- Local `master` = `1dc240a` (behind remotes, content identical); working tree was clean at
  verification time (the docs were synced later and remain uncommitted).
- The earlier `feature6` branch no longer exists locally; its content is on `develop`.

**Questions still open (next review concept):**
- **Review complete:** Concepts 1–18 validated/accepted. Next is **Block F formal
  evaluation** (registries), then **Stage 09** (Oracle Cloud account and VPS).
- Housekeeping: `E:\Datos\IA\CICD - Project\requirements.txt` still says `pytest==8.2.2`;
  the real repo uses `9.0.3`. Decide whether to update the memory-folder copy during sync.

**Next session (target):**
- **Review next:** none pending in the current v3 list; run Block F formal evaluation.
- **Work next:** Stage 09 Session 1 (Oracle Cloud account, Always Free quotas), with the VPS
  key `id_ed25519_vps` and `~/.ssh/config` alias `mi-vps`.

**Question bank update:** Concepts 1–18 validated/accepted; no evaluation question consumed
yet. Last exact repeat: none. Canonical Concept 2–18 explanations recorded above; reuse them.

**Commit / push:** Memory files updated locally in `E:\Datos\IA\CICD - Project`
(`AGENTS.md`, `README.md`, `docs/execution-plan.md`, `docs/session-log.md`,
`docs/delivery-story.md`, `docs/learning-roadmap.md`, `docs/environment.md`,
`INSTRUCCIONES SESION DIARIA - IA.txt`). **Synced to the `C:\Repo2` working tree on
2026-10-21** (student chose sync-only; includes the Concept 2–18 updates). **Not
committed/pushed yet** — pending explicit commit instruction.

---

## 2026-10-01 — Session 05 (Recap-only — Block D pipelines validated ✅, debt closed)

**Phase / Stage:** Phase 9 — VPS Provisioning · Stage 09 — Pending (recap-only session; Stage 09
still has **zero** checkboxes marked)

**Daily recap (start of day) — per-topic log (1 block, spiral repetition):**

> General journey summary given: script Python → 7 puertas de calidad/seguridad → Git
> espejado GitHub+GitLab → pipelines (GitHub fabrica y publica, GitLab solo valida) →
> Dockerfile con capas ordenadas → la misma imagen en 3 registries → Compose + Watchtower
> como ensayo local de CD → SSH validado (Stage 08 ✅) → hoy se cierra la deuda de Block D
> y después Phase 9 Stage 09.

| # | Block/Topic | Summary + Analogy given by mentor | Comprehension check | Evaluation Qs (varied, 1 at a time) + Your answers + Verdict | Your Qs for this topic | Topic verdict |
|---|---|---|---|---|---|---|
| 1 | **Block D — Pipelines** (`.github/workflows/ci.yml` job `docker` + `.gitlab-ci.yml`) | "El pipeline es el jefe robot que obedece una lista: la lista es el YAML (el papel), el runner es el obrero que la ejecuta. Un espacio mal puesto **tumba la lista** y no se contrata a nadie. En `ci.yml`: `lint`/`test`/`security` son cuadrillas en paralelo y `docker` solo entra si los 3 pasan (`needs` = freno). Cada trabajo va en fila: clonar → Python 3.11 → instalar → correr. En `.gitlab-ci.yml`: turnos, y un turno no arranca hasta que el anterior termina; nadie fabrica (ADR-0007)." + identidad de etiquetas: "el SHA es el **número de serie pintado en la caja**; `latest` es el **letrero de la repisa**, y cada almacén tiene el suyo" | "¿Lo entendiste o necesitas que lo explique diferente?" → "sí entendí continuemos" → Asimilado ✅ | **Q1:** "¿Por qué en `ci.yml` los 3 corren en paralelo y en `.gitlab-ci.yml` en serie? ¿Qué se pierde en cada lado?" → "prácticamente ambos hacen casi lo mismo pero con gramáticas diferentes, ambos evalúan en paralelo... GitLab solo valida y cuando la imagen es creada en GitHub la recibe y guarda en GitLab Registry" → ❌ **dos errores**: (a) GitLab NO corre en paralelo — los turnos son secuenciales por diseño; (b) GitLab NO recibe la imagen — no hay transferencia entre plataformas, son 3 `docker push` dentro del job `docker` de `ci.yml` → gap explicado (GH = paralelo por defecto + dependencia explícita; GL = secuencial por defecto + paralelo dentro del turno; y el coste/beneficio de cada uno) → **Q1b** rephrased (reloj): "si cada turno tarda 40s, ¿cuánto tarda el pipeline y por qué?" → "120 segundos, ya que no corren en paralelo, corren uno detrás del otro" → ✅ correcto | — | ✅ |
| | | | | **Q2:** "¿Por qué 8 caracteres del commit y no `v1` o la fecha? ¿Por qué el mismo texto en las 3 etiquetas?" → "eso no me lo explicaste en tu resumen" → ⚠️ **fallo del mentor** (dado por supuesto en vez de explicado) → explicación completa (identidad de contenido; `latest` es nombre móvil; `v1` es manual y miente; SHA inmutable + `git show`/`git checkout` para reproducir el bug; 8 = convención de `git log` y de `CI_COMMIT_SHORT_SHA`; conmutar de registro con una línea; **deriva silenciosa**) → **Q2b** rephrased (escenario Docker Hub → GHCR con `latest` distintos): "¿qué versión entra, qué descubres al comparar con lo que probaste, y por qué ningún pipeline se puso rojo?" → "no sé, explícame esto bien fácil y corto" → analogía de las **dos cajas selladas** (mismo aspecto, distinto número de serie; cada bodega con su propio letrero) + por qué nada falla (la mentira está en los nombres, no en los sistemas) → **Q2c** rephrased: "si el servidor pide `mi-app:1a2b3c4d` en vez de `:latest`, ¿qué te garantiza?" → "garantiza que el código corre en producción exactamente igual al código que probé" → ✅ correcto + matiz del mentor (son los **mismos bytes**, no "el mismo código" aproximado; cubre **dos** regresiones: la versión equivocada y la versión que ya no existe = **punto de retorno**; conecta con `restart: always` + Watchtower: el `latest` también puede hacer mentir al ensayo local) | — | ✅ |

**Recap meta:** Tema D repetido a propósito — hoy se cerró **la deuda de evaluación que Session 04 dejó abierta**. Sin duplicación literal: no se repitió ni la pregunta de quitar `needs` ni la de "Pytest falla pero igual se publicó" (ambas consumidas en Session 03). Ángulos nuevos: (a) semántica paralelo-vs-serie entre plataformas, (b) identidad de etiqueta y deriva silenciosa.
> **⚠️ Corrección de nombres (regla permanente):** Session 04 registró "Block F — .yml pipelines", pero el mapa canónico de `AGENTS.md` asigna **Block D = Pipelines** y **Block F = Registries**. Hoy se usaron los nombres canónicos. **Block F (Registries) sigue sin evaluarse** — es el bloque de la próxima sesión.
> **⚠️ Registro de evaluación:** hoy respondiste en 2–3 palabras (Q1, Q2, Q2c). En futuras rondas el mentor pide explícitamente la mitad de "qué pasa si" antes de aceptar ✅.

**Recap timing:** ~20 min — 1 bloque (Block D), explicación profunda por el feedback del 2026-09-29. Sin trabajo de etapa (el estudiante cerró el día tras validar el tema: "no tengo preguntas, pero quiero terminar aquí por hoy").

**Work session (today's build — feeds future recaps):**
- **What we built / did:** nada de código. Sesión de repaso puro.
- **Concepts newly learned / deepened:** semántica de ordenamiento por plataforma (GitHub DAG con `needs` explícito vs GitLab turnos secuenciales); coste en tiempo de reloj de los turnos secuenciales; identidad de imagen por SHA vs `latest` móvil; **deriva silenciosa entre registries** (nada falla, todo verde, tres software distintos bajo el mismo nombre); SHA como punto de retorno y como garantía de "mismos bytes"; por qué el rojo del pipeline es la alarma que evita la deriva.
- **Commands / tools used:** ninguno.
- **Decisions made:** regla recordada — **`:latest` solo local; en el VPS siempre el SHA** (consistente con el comentario ya existente en `docker-compose.yml` y con ADR-0004/ADR-0007). Se agregaron 2 analogías nuevas a las Sticky Frames de `AGENTS.md` para futures recap.
- **Errors encountered:** ninguno técnico. Dos errores de comprensión detectados y corregidos (paralelismo en GitLab; "GitLab recibe la imagen") + un fallo del mentor (explicación dada por supuesta en el resumen).
- **Evidence:** N/A (recap-only).

**Questions still open (for next recap rotation):**
- **Block F — Registries** (canónico): *nunca evaluado*. Ángulos no preguntados todavía: verbos `tag`/`push`/`pull` sobre la misma imagen; `--password-stdin` (por qué el secreto no va en la línea de comandos); token vs contraseña; qué es un registry cuando el disco del runner muere.
- **Refuerzo (débil hoy):** semántica paralelo-vs-serie entre las dos plataformas; identidad de etiqueta / deriva `latest` vs SHA.

**Next session (target):**
- **Recap next:** **Block F (Registries)** — 1 bloque, preguntas variadas, reutilizando las analogías "bodegas / caja sellada / número de serie vs letrero".
- **Work next:** Phase 9 — Stage 09 **Session 1: cuenta Oracle Cloud (Always Free), cuotas, Always Free vs créditos de prueba**. Stage 09 sigue con 0 checkboxes marcados.
- **Housekeeping pendiente:** decidir si se descartan las variables `GHCR_USERNAME`/`GHCR_TOKEN` de GitLab CI — ADR-0007 las volvió innecesarias y la "Next session target" de `execution-plan.md` todavía las menciona.

**Question bank update:** Added Qs: D-Q1-parallel-vs-serial-platforms (❌ → corregido → **D-Q1b-wall-clock-timing** ✅), D-Q2-why-8char-commit-tag (⚠️ no explicado → explicación completa → **D-Q2b-silent-drift-hub-to-ghcr** ❌ → analogía dos cajas → **D-Q2c-sha-guarantee** ✅), D-Q3-block-letter-naming-correction. Last exact repeat: none.

**Post-cierre (2026-10-01) — auditoría del estado real del repo `C:\Repo2` (findings):**
> El estudiante dijo que el commit/push ya estaba hecho. **El mentor NO había hecho ningún
> commit ni push en la sesión** — solo edité 3 archivos markdown en la carpeta de memoria. Se
> auditó el repo en lugar de asumir, y aparecieron 4 hallazgos.
- **H1 — Los 7 commits de hoy (2026-10-01) no están documentados.** Tocan **solo `nuevo.py`**:
  `eb0c9ca` (add) → `99a1434` → `0968c30` → `ffe257c` → `0618ba0` → `c533b6e` → `dc41430`
  (format). No son progreso del proyecto y no tienen entrada en este log. Además sus mensajes
  (`feature3 commit 0` … `feature4 commit 1`) violan la convención de *conventional commits*
  del `AGENTS.md` → defecto de portafolio.
- **H2 — `nuevo.py`: NO era una regresión — decisión del estudiante (cerrado).** La Session 04 lo
  borró por higiene (`fd6c212`) y hoy volvió a entrar (`eb0c9ca` + 6 commits). El mentor lo
 Catalogado como regresión y recomendó borrarlo + `.gitignore`. **El estudiante decide lo contrario: es un
  archivo de práctica deliberado y se queda en el repo.** Verificado que el impacto es nulo: el
  `Dockerfile` hace `COPY Principal.py .`, así que **nunca entra en la imagen ni llega a producción**.
  Trade-off real y aceptado: pasa por las 7 puertas de CI en cada push (de ahí el commit
  `dc41430 fix: format nuevo.py to pass linting`). Corrección de perspectiva del mentor: el
  defecto nunca fue el archivo, fue que estaba **sin documentar y por accidente**. → regla
  reescrita en `AGENTS.md` (Repo Hygiene #1): la regla es *documentar*, no *ignorar*.
- **H3 — Estado de refs (VERIFICADO con `git fetch` real a los dos remotos):**
  `develop` = `dc41430` = `github/develop` = `gitlab/develop` ✅ · `master` = `f51df86` =
  `github/master` ✅ · `gitlab/master` = **`2ce2b11`** ✅. **Las 6 refs tienen contenido idéntico**
  (`git diff` = 0 en todos los pares) y `develop` es ancestro de todas. **Nada está
  desincronizado.**
  > **Los 68 commits de merge que "sobran" en `gitlab/master` son divergencia normal de espejo**:
  > GitLab crea un merge cada vez que subes `master` allí. Dos espejos pueden tener **historiales
  > distintos con contenido idéntico**. La única verificación válida es `git diff` entre refs = 0,
  > nunca "¿los SHA se ven iguales?".
  > **SSH a GitLab funciona:** `id_ed25519_gitlab` + el bloque `Host gitlab.com` de `~/.ssh/config`
  > → `Welcome to GitLab, @ericksuper80!`. Una llave por puerta, como en Stage 08.
- **H4 — Pipelines: RESUELTO.** El estudiante confirma que **todo está verde** (pruebas +
  lint + security) en `dc41430`, después del commit que formatea `nuevo.py`. Los 6 commits
  anteriores de esa serie pueden conservar runs rojos en el historial — irrelevante para
  producción (lo que despliega es HEAD) pero visible para quien lea la lista de runs como
  entrevistador.
- **⚠️ FALSO POSITIVO DEL MENTOR — 2ª vez, misma causa que el hallazgo F-01 de la Session 04.**
  Primero afirmé que el historial de la Session 04 faltaba del repo: **falso**, venía de mirar solo
  `git log -5` (sí están `1cdcb04`, `90a343d`, `17892b8`, `25a0c8d`…). Después afirmé que
  `gitlab/master` estaba stale y sin verificar, y culpé a la llave del estudiante: **también falso**,
  el remoto estaba en `2ce2b11` desde el principio. Causa raíz del segundo: el propio
  `GIT_SSH_COMMAND='ssh -o BatchMode=yes'` del mentor bloqueó el `fetch` —la confirmación de
  `AddKeysToAgent` requiere interacción, así que murió el diálogo y quedó un `publickey` falso— y
  luego el ref de seguimiento viejo se tomó como si fuera el remoto.
  **Reglas permanentes:** (a) *un remoto no se conoce hasta hacer `fetch`; un remote-tracking ref es
  la memoria de Git sobre el remoto, no el remoto*; (b) *nunca escribir el estado de un remoto en la
  documentación a partir de un ref de seguimiento*; (c) *no añadir `BatchMode` a un `fetch` de
  diagnóstico*, porque impide distinguir "llave rota" de "falta confirmación". → añadidas a
  `AGENTS.md` (Repo Hygiene #3 y #4).
- **Sync + commit + push (por instrucción del estudiante):** Copiados los archivos de memoria a
  `C:\Repo2/docs/` (incluido `docs/delivery-story.md` no rastreado). Commit `0b15177`:
  `docs(session-05): close Block D recap, repo audit + student decision on nuevo.py, sync delivery-story v1.0`
  (5 archivos: +343/−35). Push a `github/develop` ✅ y a `gitlab/develop` ✅. Los master remotos ya
  contenían `develop` (fusionado por el estudiante a `github/master`=`1dc240a`, `gitlab/master`=`74102e8`).
  `master` local actualizado por FF desde `github/master` sin reescribir historia. Verificación con
  `fetch` real: todas las refs con contenido idéntico (`git diff develop <cualquiera master/*>` = 0) y
  `develop` ancestro de todos los master. La divergencia de historia en `gitlab/master` (68 merges)
  es normal para espejos con push a master por ambos lados. Working tree limpio en `develop`.

**Commit / push:** memoria actualizada 2026-10-01 (este log, `execution-plan.md`, `environment.md`,
`AGENTS.md`). **Nada commiteado ni pusheado por el agente.** Último commit que toca
`docs/session-log.md` en `C:\Repo2` = `371303a` (2026-09-29). Pendiente: sync + commit + push a
GitHub y GitLab (lo hace el estudiante).

---

## 2026-09-29 — Session 04 (Professional audit + approved improvement plan executed)

**Phase / Stage:** Phase 9 — VPS Provisioning · Stage 09 — Pending (audit session, work deferred)
**Recap status:** BLOCK F evaluation NOT closed — session pivoted to audit after student
feedback. Carried to next session.

**Daily recap (start of day) — per-topic log:**

> General journey summary given: full CI/CD flow started review (Block F — `.yml` pipelines);
> student interrupted with feedback: explanations too superficial → methodology reset (now in
> AGENTS.md: deep explanations, one concept → one question → evaluate → doubts → advance).

| # | Block/Topic | Summary + Analogy given by mentor | Comprehension check | Evaluation Qs (varied, 1 at a time) + Your answers + Verdict | Your Qs for this topic | Topic verdict |
|---|---|---|---|---|---|---|
| 1 | Block F — .yml pipelines (deep review, part 1) | Deep explanation of pipeline YAML structure delivered (jobs/steps/needs vs stages), immediately followed by student's methodology feedback — no evaluation round reached today | Feedback given: "explicaciones muy superficiales… hazlo profundo" → mentor reset method + wrote rule to AGENTS.md | None — Block F evaluation pending (restart with varied Qs next session) | Student requested full-flow review before new work → session became the audit (real-world deep review of the whole flow) | ⏳ pending |

**Recap meta:** Topic F started but not evaluated; no exact question consumed today — safe to reuse varied F questions next session.
**Recap timing:** ~10 min (pivoted to audit by request)

**Work session (today's build — feeds future recaps):**
- **What we built / did:**
  1. Full professional audit requested via `C:\Users\XPC\Desktop\Auditoria.txt` (auditor role,
     7 areas) → report delivered with findings F-01…F-15 and improvement plan 1–7 (approved).
  2. Pre-verification: fresh `git fetch` of both remotes → **F-01 was a false positive** (audit
     diffed stale refs): `git diff github/master gitlab/master` = 0 lines, both merges today
     (`838b945` GitHub, `5d356a0` GitLab), develop identical (`5de8f4b`). No force-push needed.
     Lesson: always fetch before comparing remotes.
  3. Local validation of ALL gates with Python 3.11.9 (mirrors CI images): 7/7 green —
     `flake8=0`, `black --check=0`, `ruff=0`, `mypy=0`, `bandit=0`, `pip-audit=0`,
     `pytest=4 passed`.
  4. Fixed what validation found (BEFORE any push):
     - **ruff I001** unsorted imports in `test_principal.py` → imports reordered.
     - **pip-audit PYSEC-2026-1845**: pytest 8.2.2 vulnerable (fix 9.0.3) →
       `requirements.txt` pinned `pytest==9.0.3`.
     - **bandit B101** (assert in tests, Low) → tests excluded: `bandit -r . -x "./__pycache__,./test_principal.py"`.
  5. Rewrote `.github/workflows/ci.yml`: lint += ruff + mypy; new `security` job (bandit +
     pip-audit); `docker` needs `[lint, test, security]`; image tagged `${GITHUB_SHA:0:8}`
     (8 chars = GitLab `CI_COMMIT_SHORT_SHA`) + `latest`, pushed to all 3 registries.
  6. `.gitlab-ci.yml`: stages `lint/test/security` (flake8+black+ruff+mypy, pytest, bandit +
     pip-audit) — validation only. Initial alignment also pushed to the 3 registries with
     `--password-stdin` (F-03), then **re-scoped by student decision → ADR-0007**: GitLab
     is storage + validation, GitHub Actions is the single publisher (commit `17892b8`).
  7. `docker-compose.yml`: watchtower pinned `containrrr/watchtower:1.7.1` (tag verified via
     Docker Hub API, same digest as `latest`); app stays `:latest` **deliberately** with
     comment (Watchtower/ADR-0004 needs it locally; VPS will pin commit tag).
  8. Repo hygiene: `git rm nuevo.py`, untracked 2 `__pycache__/*.pyc` files.
  9. Docs synced: environment.md (pytest 9.0.3, nuevo.py removed, toolchain row),
     execution-plan Current Status + Phase 2/4 checkboxes, evidence files.
- **Concepts newly learned / deepened:** audit as a real full-flow review; `git fetch` before
  any cross-remote comparison (stale refs → false findings); why pins must have no known CVEs
  (pip-audit as CI gate); test files excluded from security scanners (B101 noise);
  cross-platform tag parity (`${GITHUB_SHA:0:8}` ↔ `CI_COMMIT_SHORT_SHA`); `--password-stdin`
  (no password in argv/process list); credentials needed by platform boundaries (GitLab→GHCR
  requires PAT in GitLab CI variables).
- **Commands / tools used:** `git fetch` + `git diff github/master gitlab/master` — prove F-01
  false; `py -3.11 -m flake8/black/ruff/mypy/bandit/pip_audit/pytest` — local mirror of CI;
  Docker Hub API — verify watchtower tag + evidence; GitHub API — verify runs 105–109 green.
- **Decisions made:** 8-char commit tags on both platforms for identical cross-registry tags;
  app image kept `:latest` only in local compose (commented, ADR-0004); security job blocks
  `docker` via `needs` (quality+security before publish); plan 1–7 approved by student;
  **ADR-0007** (student architecture clarification): build once → GitHub pushes to the 3
  registries, GitLab = validation-only storage mirror, **Docker Hub = the consumption
  registry** (compose/VPS pull), GHCR + GitLab Registry = archives/redundancy → no PAT /
  no GHCR variables needed; one concept taught: platform boundary (`GITHUB_TOKEN` only
  exists inside GitHub) → credentials flow follows ownership.
- **Errors encountered:** ruff I001 → fixed imports; pip-audit vuln in our own pin → upgraded
  pytest; bandit B101 in tests → excluded tests (not product code). All three caught locally,
  none reached CI.
- **Evidence:** `screenshots/audit-2026-09-29/01-github-actions-runs-2026-09-29.txt`,
  `02-dockerhub-tags-2026-09-29.txt`, `03-master-sync-verified.txt`,
  `04-local-validation-2026-09-29.txt`

**Questions still open (for next recap rotation):**
- Block F evaluation round (varied Qs: needs vs stages, failure mode if docker runs without
  security, why 8-char tags must match across platforms, --password-stdin rationale).
- Student question pending from feedback flow: GitHub PAT + GitLab CI variables (next step).

**Next session (target):**
- **Recap next:** Block F (`.yml` pipelines, evaluation) + Block G failure modes — varied Qs, deep explanations, 1 question at a time
- **Work next:** Push audit commits (both remotes) → verify run 110+ green on GitHub and new GitLab pipeline green (requires student-created `GHCR_USERNAME`/`GHCR_TOKEN` GitLab variables) → then Phase 9 — Stage 09: Oracle Cloud account

**Question bank update:** Added Qs: F-eval-pending (restart F round), none consumed today — last exact repeat: none

**Post-cierre (mismo día) — incidente Git del estudiante + fix del mentor:**
- **Qué pasó:** el estudiante hizo dos PRs seguidos en GitHub (#67 → `90a343d`, #68 → `a23d1b6`),
  un MR en GitLab (`dbfa163`), y sincronizó `master` → `develop` (`0893f10`). Resultado:
  los dos `master` quedaron **sin** el commit final `1cdcb04` (docs de cierre) — 59 líneas
  detrás de `develop`. NADA perdido: árboles de ambos `master` idénticos entre sí, sin
  commits parásitos, sin PRs abiertos, working tree limpio.
- **Fix aplicado:** `github/master` fast-forward `f173cb1 → 0893f10` (ancestro directo);
  `gitlab/master` no podía ff (el merge del MR no está en `develop` → divergencia de
  historial normal en espejos) así que se creó el merge `a6f3a84` con el mismo árbol.
  Verificación final: `diff` entre los 6 refs = **0 líneas**.
- **Lección (para el banco):** **una sola PR basta** — la PR sigue la rama en vivo; si
  empujas más commits a `develop` la PR abierta los incluye sola. No abrir PR #2.
  `git merge --ff-only` cuando el target es ancestro; merge real cuando no (espejos).
- **Pipelines tras el fix:** ✅ **verde confirmado por el estudiante en GitHub Y GitLab**
  (incluidos los pipelines disparados por los pushes a `master` — lint/test/security).
  Sesión con cero pendientes.

**Commit / push:** 7 commits on `develop` 2026-09-29:
`fd6c212` chore(repo) hygiene · `48d5fbd` chore(deps) pytest 9.0.3 · `04c2726` fix(tests)
ruff I001 · `25a0c8d` ci: jobs/tags/3 registries alignment · `05a5256` fix(compose)
watchtower pin · `90a343d` docs(audit) Session 04 · `17892b8` ci(gitlab) validation-only
(ADR-0007) · plus this docs/ADR-0007 sync commit.
Pushed to GitHub ✅ → runs 110–113 all success (4 jobs green each; push + open PR events),
Docker Hub shows `90a343d1` + `latest`. Pushed to GitLab ✅ → pipeline green with
`lint`/`test`/`security`, no `docker` job — **confirmed by student in session**
(evidence `05-gitlab-pipeline-green-confirmed.txt`). Session closed, ADR-0007 architecture
in effect.

---

## 2026-09-10 — Session 03 (Recap-only Blocks D-E, complete ✅ — no work by student decision)

**Phase / Stage:** Phase 9 — VPS Provisioning · Stage 09 — Pending (recap-only session, work deferred by student)

**Daily recap (start of day) — per-topic log (2 blocks, spiral repetition):**

> General journey summary given: small Python script → quality (Ruff/Flake8/Black/MyPy+Pytest) → Git mirrored GitHub+GitLab → pipelines lint+test+build+push → Docker → same image to 3 registries → Compose+Watchtower local → SSH done (Stage 08 ✅) → now Phase 9 Stage 09 VPS.

| # | Block/Topic | Summary + Analogy given by mentor | Comprehension check | Evaluation Qs (varied, 1 at a time) + Your answers + Verdict | Your Qs for this topic | Topic verdict |
|---|---|---|---|---|---|---|
| 1 | Block D — Pipelines | "Pipeline=trabajador automático, runner es quien ejecuta el YAML. YAML=plano, runner=obrero. CI=revisa (lint+test), CD=publica (build+push). GH Actions=jobs+steps+needs, GitLab=stages+jobs+scripts. Secrets en CI, nunca en repo." | ¿Entendido? → First "creo que lo entendi" → Asimilado ✅ | Q1: "Si quitas needs del job docker, ¿qué pasa?" → student rejected as unclear ("¿qué es job docker? ¿docker.yml o ci.yml?") → mentor clarified: job `docker` inside `.github/workflows/ci.yml` (lint/test/docker), rephrased descriptively → A1: "docker section hace login, build, tag x3 hubs, lint valida antes" → ⚠️ partial (missed parallel/failure mode) → explained gap (parallel run, publishes broken) → Q1b rephrased: "Si Pytest falla en division pero igual se publicó, ¿qué le llega al VPS en pull?" → "runner lanza 3 jobs en paralelo, VPS tendría imagen rota" → ✅ correct | "¿qué es job docker? ¿te refieres a docker.yml o yml de github/gitlab? sé más descriptivo" → explained: no docker.yml, job `docker` in `ci.yml` + equivalent in `.gitlab-ci.yml` | ✅ |
| 2 | Block E — Containers + F/G distinction (student-requested) | First: "Dockerfile=receta, imagen=molde congelado inmutable, contenedor=plato vivo. FROM/WORKDIR/COPY/RUN/CMD order matters for cache. Build context + .dockerignore. Desktop=Engine+Compose+BuildKit. Compose decide, Engine ejecuta." Second angle (mudanza chain, liked): "Dockerfile=plano fábrica, pipeline YML=jefe robot, imagen=caja sellada, registries=3 bodegas, compose.yml=plano sala, compose=decorador, Engine=brazos, Watchtower=vigilante nocturno 30s mini-CD local, Desktop=edificio en PC, VPS flow=clone trae plano → Compose pide → Engine pull desde bodega → crea." + "Watchtower=mini-CD mentira vs CD real=pipeline SSH `pull && up -d`" + "Watchtower tonto (¿hay imagen nueva?) vs GitOps inteligente ArgoCD (¿Git==real? + healthcheck + rollback)" | ¿Entendido? → "explícalo diferente, distingue etapas y archivos (dockerfile, compose.yml, compose, engine, repos, yml general, watchtower, desktop, proceso VPS con GHCR/GitLab/Docker Hub)" → re-explained with mudanza chain → "a ver si entendí... ¿papel real watchtower? ¿no lo cumplen otros?" → explained vigilante vs una sola vez → "¿solo local o también VPS?" → explained local-only by decision, prod risk → "¿nunca servicio CD en VPS? ¿cómo lo hacen expertos?" → explained pipeline SSH push-based + GitOps pull-based → "creo que lo entendí bien" → Asimilado ✅ | Evaluation round for Block E deferred (deep Q&A consumed time cap, student validated via own explanation + targeted Qs). Next: 1-2 varied Qs on E (e.g., layers/cache order, .dockerignore vs .gitignore, Compose vs Engine failure mode) | Q1: "¿papel real watchtower si ya hay plano+compose+engine?" → vigilante vs una vez. Q2: "¿solo local o también en VPS?" → solo local por decisión, prod usa SSH. Q3: "¿nunca servicio CD en VPS? ¿cómo expertos sin watchtower?" → push-based SSH + pull-based GitOps. Q4: "guarda esto en memoria como adicional para resúmenes/prácticas futuras" → saved to AGENTS.md Sticky Frames 2026-09-10 | ✅ (understanding validated, evaluation Qs pending) |

**Recap meta:** Topics repeated intentionally (D pending from Session 01 closed today); exact question never repeated (Q1 rephrased descriptively per student feedback "sé más descriptivo"). All Qs below added to permanent bank. New analogies saved to AGENTS.md Sticky Frames as additional future recap material per student request (mudanza chain, mini-CD mentira vs CD real, tonto vs inteligente, lasaña/caché, efímeros vs inmutables, 3 discos, Git vs registry, biblioteca, mercado vs cocina, frescura vs estabilidad, verbos build/run).
**Recap timing:** ~60 min — Blocks D,E (over 15 min cap: extended deep-dive requested by student, all doubts resolved, recap-only session)

**Work session (today's build — feeds future recaps):**
- **What we built / did:** Recap-only by student decision ("No quiero trabajar hoy, solo repaso"). No Stage 09 work started. Closed Blocks D+E validation.
- **Concepts newly learned / deepened:** `needs` ordering prevents publishing broken images; full chain `Dockerfile → YML pipeline → image → 3 bodegas → compose.yml → compose → Engine → Watchtower local vs CD real SSH → VPS pull flow`; layers/cache order (deps first reuses `pip install`); images immutable persist local vs containers ephemeral (`rm` vs `rmi`); 3 disks (PC survives, runner destroyed → mandatory `push`, VPS like PC); Git repo (code, `git pull`) vs registry (images, `docker pull`); `pull` always contacts registry vs `up/run` uses local if present; pros do `pull` then `up` (fail fast, no downtime); local=`versión conocida buena` vs `pull`=cambio consciente; verbs build image / run container.
- **Commands / tools used:** None (recap + documentation). Reviewed `.github/workflows/ci.yml` read-only (jobs lint/test/docker: login+build+tag x3+push).
- **Decisions made:** Added 2026-09-10 Sticky Frames parts 1+2 to AGENTS.md (mudanza + watchtower + cache + persistence + pull/up) — part of this commit. Student asked all of today be reused in future summaries/practices.
- **Errors encountered:** Q1 phrasing unclear ("Si quitas needs...") → student feedback "sé más descriptivo, ¿docker.yml o ci.yml?" → rephrased with file+job names. Logged as permanent rule in AGENTS.md. Misconceptions corrected: order-inversion-breaks-image → explained cache-only; rm-deletes-image → explained rm vs rmi; pull-checks-local-first → corrected pull always contacts, up checks local; up-then-pull order → corrected pull-then-up.
- **Evidence:** N/A (recap-only)

**Questions still open (for next recap rotation):**
- None blocking. D+E validated ✅. Next rotation: Block F (registries auth `--password-stdin`, same image 3 tags, pull on server) + Block C (Git) with varied Qs.

**Next session (target):**
- **Recap next:** Block F (registries) + Block G (Compose/Watchtower failure modes) — with varied Qs, no exact repeat, reuse mudanza/biblioteca/mercado analogies
- **Work next:** Phase 9 — Stage 09 Session 1: create Oracle Cloud account, quotas, Always Free vs trial (deferred from today by student decision)

**Question bank update:** Added Qs: D-Q1-needs-removal-unclear, D-Q1b-descriptive-needs (file+job named), D-Q1c-broken-division-to-VPS-pull ✅, E-Q1-cache-order-inverted-Dockerfile (partial → rephrased E-Q1b-print-only-rebuild ✅), E-Q2-rm-deletes-image (❌ → corrected rm vs rmi → E-Q2b-build-or-run ✅), E-deep-watchtower-role, E-deep-local-vs-VPS, E-deep-experts-no-watchtower, E-deep-3-disks-runner-destroyed, E-deep-pull-vs-up-order, E-deep-local-vs-pull-frescura — Last exact repeat: none (all rephrased, never duplicated)

**Commit / push:** `docs(session-log,agents): close Session 03 recap-only D+E + save mudanza/watchtower/cache/pull-up analogies` — memory folder updated 2026-09-10, to be synced to `C:\Repo2` and pushed to GitHub + GitLab next work session

---

## 2026-08-25 — Session 02 (Stage 08 — SSH mental model + practice + Part C)

**Phase / Stage:** Phase 8 — SSH & Remote Connections · Stage 08 — COMPLETE ✅

**Daily recap (start of day):**
- Recap covered Blocks A-C (Phases 1-7). Passed ✅: general summary of the delivery
  cycle, quality tools, Git & branches.
- Reinforced: SSH concept (canal seguro, puerto 22), host authenticity warning (seguridad
  contra ataques hombre-en-el-medio), public vs private keys (cerradura/llave).

**Worked on:**
- Explained **what SSH is and what problem it solves** (secure tunnel for remote access).
- Explained **why the first connection shows a host authenticity warning** (host key
  verification, man-in-the-middle protection).
- Explained **public key vs private key authentication** (asymmetric cryptography, why it's
  more secure than passwords).
- Explained **why SSH is relevant to this project** (only way to reach the VPS, install
  Docker, clone repo, run compose, deploy).
- Explained **why servers have no GUI** (resources for processing, not peripherals).
- Explained **SSH daemon (sshd)** — the service that accepts connections on port 22.
- Explained **6-step SSH connection process** (DNS → TCP → key exchange → encryption → auth → shell).
- Updated **AGENTS.md** with new Student Session Rules (recap question categories, memory
  of explanations, 3 question categories, no questions on unregistered topics).
- **Practiced with ssh-keygen**: generated practice key pair, inspected both files
  (public and private), deleted them.
- **Fixed private key permissions** on Windows (changed to read-only for user).
- **Decided SSH key strategy for Phase 9**: create third separate key pair (`id_ed25519_vps`).
- **Answered all 7 Part C questions** with mentor validation — all correct.

**Concepts learned / reinforced:**
- SSH = secure shell, encrypted channel over untrusted network.
- Port 22 = the specific port SSH daemon listens on.
- SSH daemon (sshd) = service on server that accepts SSH connections.
- Host authenticity warning = first-time key exchange, man-in-the-middle protection.
- Private key stays on user's machine, never shared; public key goes to server.
- Key-based auth uses challenge-response: server encrypts with public key, private key
  decrypts without ever leaving the machine.
- 6-step connection: DNS → TCP port 22 → host key exchange → encryption negotiation → auth → shell.
- Servers have no GUI to save resources for processing.
- SSH is the only door into the VPS for all future phases (9-14).

**Commands / tools used:**
- `ssh-keygen -t ed25519 -C "practice@demo"` — generated practice key pair
- `cat ~/.ssh/id_ed25519_practice.pub` — inspected public key format
- `cat ~/.ssh/id_ed25519_practice` — inspected private key format
- `rm ~/.ssh/id_ed25519_practice*` — deleted practice keys
- `icacls` — fixed Windows permissions on private key

**Errors encountered:**
- `chmod` didn't work properly on Windows (Git Bash POSIX layer doesn't affect NTFS permissions). Solution: used `icacls` (Windows native tool).

**Questions still open:**
- Block D pending from Session 01 (relationship between GitHub `needs` and GitLab `stages`) — to be closed in next recap with varied Qs.

**Next session (target):**
- Phase 9 — VPS Provisioning: create Oracle Cloud Free Tier account, generate VPS key
  pair, provision Ubuntu server, connect for the first time.

**Commit / push:** `4b31242` — `docs(execution-plan): update Current Status` — pushed to GitHub ✅ GitLab ✅ (2026-09-08). Prior pending from 2026-08-25 resolved via `db953fa`/`4b31242`. `requirements.txt` pin fixed in next commit.

---

## 2026-08-11 — Session 01 (Recap method + first general recap)

**Phase / Stage:** Phase 8 (in progress) · Method change + recap only (no stage work)

**Daily recap (start of day):**
- First general recap run. Passed ✅: **Block A** (cycle + `requirements.txt` + YAML),
  **Block B** (quality tools), **Block C** (Git & branches). Partially covered ⚠️:
  **Block D** (pipeline + CI/CD definitions clear; the structure comparison `needs` vs
  `stages` left pending).
- Reinforced during the round: Python version lives in Dockerfile/setup-python, **not** in
  `requirements.txt`; flake8 is a **linter**, not a formatter; **CI = Continuous
  Integration** (Integración Continua); CD = Delivery / Deployment.

**Worked on:**
- Adopted the **general recap** covering the complete delivery flow (Block A→H) instead of
  only the recent stage. Recorded in `AGENTS.md` (*General Recap Map*) and `execution-plan.md`.
- Refined cadence with the student: recap capped at **~15 min/day** — full simple summary
  every day, **questions from only 1–2 blocks/day** (rotating Mon–Fri), never all 8.
- Saved **Sticky Frames** in `AGENTS.md` (the 4 analogies the student asked to keep in the
  summaries: runner executes the YAML, requirements = app's parts list, compose reads the
  local file then moves to the server, Watchtower = local mini-CD).
- Corrected memory-folder name references to `CICD - Project` and refreshed
  `environment.md` file list (added `.gitattributes`, removed nonexistent `Mapa CI-CD.txt`).
- Reviewed the real repo `C:\Repo2` (read-only): pipelines run Flake8 + Black + Pytest;
  GitHub Actions pushes to the 3 registries, GitLab CI only to Docker Hub. Repo is out of
  sync with the memory changes made today.

**Concepts learned / reinforced:**
- `requirements.txt` = the app's parts list · YAML = the plan, runner = the executor ·
  linter (Ruff/flake8) vs formatter (Black) · `--check` in CI · CI vs CD (Delivery vs
  Deployment) · professional compose flow is automated by a CD pipeline on the server.

**Commands / tools used:**
- None (recap + documentation only).

**Errors encountered:**
- None.

**Questions still open:**
- Block D pending: relationship between GitHub `needs` and GitLab `stages` — carried to next spiral cycle with varied Qs.

**Next session (target):**
- Recap: close **Block D** (pipeline structure `needs` vs `stages`), then **Block E**
  (containers).
- Then **Stage 08** — the SSH mental model (questions before any command, no VPS created).

**Commit / push:** `4b31242` — resolved via `db953fa`/`4b31242` (2026-09-08) — methodology v2 + path fixes. Original `Pending` from 2026-08-11 now synced.

---

## 2026-08-04 — Session 00 (Documentation Architecture)

**Phase / Stage:** Phase 0 — Planning · Created the memory/documentation architecture

**Daily recap (start of day):** N/A — first session with the new structure.

**Worked on:**
- Reviewed the 3 original draft files (Filosofia, Estado actual, Explicacion del proyecto)
  and the real repository (`C:\Repo2`) to capture the verified state of Phases 1–7.
- Moved the original drafts to `_archive/` to keep the root clean.
- Created the full documentation architecture following the Linux DevOps Labs template:
  `AGENTS.md`, `README.md`, `.gitignore`, `INSTRUCCIONES SESION DIARIA - IA.txt`,
  `docs/` (specification, mentor constitution, execution plan, learning roadmap,
  session log, environment, ADRs, stages).
- Recorded decisions as ADRs: 0001 version control from day one, 0002 mirror GitHub +
  GitLab, 0003 multi-registry publishing, 0004 Docker Compose early + Watchtower,
  0005 zero-cost cloud strategy, 0006 English documentation.
- Defined the remaining roadmap: Phase 8 (SSH) → Phase 9 (VPS) → Phase 10 (Linux) →
  Phase 11 (deploy) → Phase 12 (hardening) → Phase 13 (FastAPI) → Phase 14 (portfolio).

**Concepts learned / reinforced:**
- A portfolio is stronger when the repository shows the *evolution*, not just the result.
- An AI mentor can recall project state instantly if a single status file is maintained.
- Phases 1–7 are done; from now on every session starts with the recap ritual.

**Commands / tools used:**
- None (documentation/planning only).

**Errors encountered:**
- None.

**Questions still open:**
- Whether to add Ruff/MyPy to the current CI pipelines (recommended optional improvement).

**Next session (target):**
- Phase 8 — Stage 08: build the SSH mental model (what is SSH, what happens on connect,
  how authentication works) — **before** creating any VPS.

**Commit / push:** N/A — memory folder; will be synced to `C:\Repo2` and pushed in the
first commit of the stage-08 work.
