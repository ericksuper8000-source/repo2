# Stage 14 — Observability & Alerting

> **Phase:** Phase 14 — Observability (route v2)
> **Estimated duration:** 4–5 sessions
> **Status:** ✅ **Complete (2026-12-20)** — Sessions 1–4 done on the owned server:
> Uptime Kuma + public status page; metrics stack + Grafana dashboards; alert rules +
> email channel + alert drill (channel adapted from Telegram to Gmail SMTP by student
> decision); logs runbook, Loki deferred, dashboard/status/alert-rule screenshots.
> Evidence: `screenshots/stage-14/session-1/00-pre-state.txt` … `05-public-status.txt`,
> `session-2/01-metrics-stack.txt` … `03-panels-validation.txt`,
> `session-3/01-email-receiver-and-rules.txt` … `03-alert-drill.txt`,
> `session-4/01-grafana-node-overview.png`, `02-grafana-containers-overview.png`,
> `03-status-page.png`, `04-prometheus-alert-rules.png`
> (server IP redacted; status host = `status.repo2.<server-ip>.sslip.io`).
> Configs: [`monitoring/README.md`](../../monitoring/README.md) · logs:
> [`docs/runbook-logs.md`](../runbook-logs.md).
> **Prerequisites:** Stage 13 complete (HTTPS + `/health` public). ADR-0011.

---

## Objective

Prove the system is watched: availability checks, metrics, dashboards, and a **real
alert that reaches the student's phone** — all self-hosted and free.

## Scenario (real world)

*"It's 3 a.m. The service is down. How do you find out before the users do?"*

## Concepts (why first)

- **Uptime vs metrics vs alerts (ADR-0011):** Uptime Kuma answers "is it reachable?";
  Prometheus/cAdvisor answer "how is it behaving?" (CPU, RAM, disk, containers);
  Alertmanager turns thresholds into notifications; Grafana makes it human-readable.
- **The alert path:** Prometheus evaluates rules every 15 s (blackbox probe of the
  app `/health`, host disk/CPU, container restarts) → Alertmanager groups/routes →
  **email receiver** (Gmail SMTP — the student's free, no-new-app choice; ADR-0011
  originally named a Telegram bot) → inbox on the phone. Uptime Kuma separately checks
  the public `/health` every 60 s with its status page.
- **Why self-hosted:** every component is free software that runs in the same compose
  stack (ADR-0005/0011). Grafana Cloud free tier is the documented fallback.
- **ARM check:** each monitoring image must support arm64 (official images do — verify,
  ADR-0010).
- **Drill, not config:** a monitoring stack with no proven alert is decoration. We stop
  the app and the phone must ring.

## Checklist

### Session 1 — Uptime

- [x] Uptime Kuma container: checks `/health` every 60 s; public status page —
      service `uptime-kuma` (image pinned `louislam/uptime-kuma:2.5.13`, multi-arch
      amd64/arm64 verified on Docker Hub) added to server + repo Compose with
      `json-file` limits `10m`×`3` and named volume `uptime_kuma_data`; bound
      **loopback only** on the server (`127.0.0.1:8002:3001`). Provisioned headlessly
      (no browser): SQLite via `POST /setup-database`, first admin via socket
      `setup` (password dual-stored in server/workstation `.env`, never printed;
      temporary `/tmp` Python libs removed after), monitor #1
      `Repo2 — /health (public HTTPS)` interval **60 s**, first heartbeat **UP**
      (476 ms). Public face: new Caddy site `status.repo2.<server-ip>.sslip.io`
      (existing production Caddy, backup `Caddyfile.bak-20261220-stage14s1`,
      `validate` + graceful reload) → `repo2-uptime-kuma-1:3001`; status page slug
      `repo2` (title *Repo2 — Deploy Journal*, group `Services` = monitor 1) with
      its own Let's Encrypt cert (verify 0). Verified externally from the
      workstation: page 200 + heartbeat API `status=1`.
- [ ] (Optional) status page linked from the README as live demo evidence —
      deferred: the sslip URL embeds the server IP, which this repo keeps redacted;
      link it when a clean domain (Phase 15 curation) exists.

### Session 2 — Metrics & dashboards

- [x] cAdvisor (container metrics) + Prometheus (scrape) + Alertmanager — **plus
      node-exporter** for the node-level dashboard (CPU/RAM/disk/load). Images pinned:
      `gcr.io/cadvisor/cadvisor:v0.55.1`, `prom/node-exporter:v1.13.1`,
      `prom/prometheus:v3.17.0`, `prom/alertmanager:v0.35.1` (amd64+arm64 verified on
      their registries). Added to `/opt/repo2` compose (backup
      `docker-compose.yml.bak-20261220-stage14s2`, `config -q` valid) and to the repo
      compose; loopback-only host ports 9090/9093/3000; named volumes
      `prometheus_data`, `alertmanager_data`, `grafana_data`; Prometheus retention
      **7 d / 512 MB**, scrape every **15 s**, `--web.enable-lifecycle`; Alertmanager
      running with a catch-all receiver (email receiver added in Session 3); log limits
      `10m`×`3`; memory limits tuned for the 4 GB VPS (cadvisor 384m, node-exporter
      64m, prometheus 512m, alertmanager 128m, grafana 768m). **Verified:** 4/4
      Prometheus targets `up` (prometheus, cadvisor, node, alertmanager); 13 real
      containers seen (8 repo2 + 5 caja-chica-bot); `alerts.yml` is a valid empty rule
      file (rules arrive in Session 3).
- [x] Grafana dashboards: node + containers (CPU/RAM/disk/restarts) — Grafana
      `13.3.3` with provisioned datasource `prometheus` (uid `prometheus`) and two
      versioned dashboards: **`Repo2 — Node overview`** (CPU busy %, memory used %,
      root disk used %, load average 1/5/15 m, node uptime, memory total vs used,
      root disk free) and **`Repo2 — Containers overview`** (CPU cores per container,
      memory working set per container, container starts in last 24 h = restart
      signal via `changes(container_start_time_seconds[24h])`, container uptime,
      running containers). All **15/15** panel queries validated as returning data
      through Grafana's datasource proxy; admin password (`admin`) in server +
      workstation gitignored `.env`, never printed; sign-up/analytics/update checks
      disabled.
- [x] Configs versioned in `monitoring/` — `prometheus/prometheus.yml`,
      `prometheus/alerts.yml`, `alertmanager/alertmanager.yml`,
      `grafana/provisioning/{datasources,dashboards}/*.yml`,
      `grafana/dashboards/{node-overview,containers-overview}.json`, plus
      `monitoring/README.md` (the compose service definitions live in the root
      `docker-compose.yml` — single Compose stack per ADR-0011). Copied to
      `/opt/repo2/monitoring/` on the server (owned by `deploy`).

### Session 3 — Alerts

- [x] **Channel (adapted by student decision: email instead of Telegram)** — Gmail
      SMTP `smtp.gmail.com:587` (STARTTLS) with a Google **app password**
      (`SMTP_PASSWORD`, 16 chars; student generated it and pasted it into the local
      gitignored `.env`; never printed). Stored in `/opt/repo2/.env` (600) and mirrored
      as the server-only secret file `monitoring/alertmanager/smtp_password`
      (`deploy:nogroup` 640 — the Alertmanager container runs as `nobody` and needed
      read access; caught when the first notify failed with *permission denied*).
      `alertmanager.yml` reads it with `smtp_auth_password_file` (secret not in Git);
      receiver `email` → `ericksuper80@gmail.com`, `send_resolved: true`,
      `group_wait 10s`, `group_interval 1m`, `repeat_interval 4h`. **Test message:**
      direct SMTP login/send (`235` OK, test email sent) and amtool alert proof
      (notifications metric 3→5 = firing + resolved delivered; the first attempt
      failed on file permissions and was retried successfully after the fix).
- [x] Alert rules (`monitoring/prometheus/alerts.yml`, validated with `promtool
      check rules` → 4 rules): `Repo2AppDown` (`probe_success{job="blackbox"} == 0`
      for 1 m, critical) via new `blackbox-exporter:v0.30.0` probing
      `http://repo2-app-1:8000/health`; `Repo2DiskHigh` (root disk > 80 % for 5 m);
      `Repo2CpuHigh` (CPU busy > 90 % for 5 m); `Repo2ContainerRestartLoop`
      (`changes(container_start_time_seconds{name=~"repo2-.+"}[15m]) > 1`).
      Gotcha fixed: single-file bind mounts pin the old inode after a tar copy, so
      Prometheus was **force-recreated** (config valid via throwaway `promtool`);
      5/5 scrape targets up afterwards including `blackbox` (probe_success=1).
- [x] **Alert drill (2026-12-20, evidence `screenshots/stage-14/session-3/03-alert-drill.txt`):**
      `docker stop repo2-app-1` as `deploy` at 17:28:31 UTC → rule `pending` → **firing
      at +84.1 s** → **firing email sent at +95.0 s** (notifications 5→6) → app
      restarted (`compose up -d app`) → **`/health` OK at +100.9 s** (≈95 s outage) →
      **alert resolved at +116.0 s** → **resolved email at +154.7 s** (6→7).
      Journal untouched (12 deployments), repo2 + production healthy after; `trap`
      guaranteed app recovery. Student inbox confirmation pending (phone screenshot).

### Session 4 — Logs & close

- [x] Log strategy documented: where to look for what (app, db, nginx/Caddy,
      containers, host/engine, backup job, alert path) —
      [`docs/runbook-logs.md`](../runbook-logs.md): log locations, rotation
      (`json-file` 10m×3 per Repo2 container, production caja stack uncapped by
      decision), safe read-only commands, symptom → first place → next table,
      retention limits, etiquette (no secrets/IPs in evidence). Complements the
      where-to-look paths for the shared Caddy (repo2./status. hostnames) and
      `backup.log`.
- [x] Loki consciously deferred (ADR-0011) — written as a stretch goal in
      `runbook-logs.md`: what it would add (one searchable store, LogQL across
      services/time, correlation with metrics in Grafana), why deferred (4 GB VPS
      already running prod + monitoring; extra containers/memory; `json-file` +
      runbook suffice at this size) and how it would fit later (`loki` + alloy/
      promtail under `monitoring/loki/`, Grafana datasource).
- [x] Dashboard + alert screenshots as portfolio evidence — captured 2026-12-20 with
      headless Chrome over an SSH tunnel (Grafana on loopback `3000`, Prometheus
      `9090`, public status page; no browser chrome so no IP shown):
      `session-4/01-grafana-node-overview.png` (CPU/RAM/disk/load/uptime panels with
      live data), `02-grafana-containers-overview.png` (CPU & memory per container,
      restart-signal panel, uptime, 14 running containers),
      `03-status-page.png` (Uptime Kuma public page: *All Systems Operational*, 98.1 %
      with the drill dip visible), `04-prometheus-alert-rules.png` (4 rules loaded,
      inactive). While capturing, the restarts `stat` panel rendered empty →
      converted to a `timeseries` panel (`changes(...[24h])` over range), copied to
      `/opt/repo2/monitoring/..., re-captured (dashboard JSON updated in repo).
      Alert/phone screenshot: timeline text is the evidence; student's Gmail
      screenshot optional.

### Close-out

- [x] Mentor Questions answered (reference answers recorded below; the student's
      deferred comprehension review remains per the standing decision) + evidence +
      session log + execution-plan updated (Phase 14 ✅; next Phase 15)
- [x] Memory folder synced to `C:\Repo2` (hash-compared)

---

## Mentor Questions

1. What question does each tool answer: Uptime Kuma, cAdvisor, Prometheus, Grafana,
   Alertmanager?
   - **Reference answer (for the deferred review):** *Uptime Kuma* — "is the public
     URL reachable?" (synthetic `/health` check every 60 s + status page);
     *cAdvisor* — "how are the containers behaving?" (per-container CPU, memory,
     start time); *node-exporter* — "how is the host behaving?" (CPU, RAM, disk, load);
     *Prometheus* — the time-series database + rule evaluator that scrapes all of
     them every 15 s and decides when a condition like `probe_success == 0` is true;
     *Grafana* — the human-readable dashboards on top of Prometheus;
     *Alertmanager* — receives firing alerts from Prometheus, groups/waits/dedupes
     and delivers them to the email receiver. Each answers a different question; none
     replaces another.
2. Trace the path of the alert from a failed `/health` to your phone.
   - **Reference answer:** `/health` fails → Prometheus's `blackbox` probe (every 15 s
     → blackbox-exporter → `http://repo2-app-1:8000/health`) records
     `probe_success = 0` → rule `Repo2AppDown` goes `pending`, after `for: 1m` becomes
     `firing` → Alertmanager receives it, groups by `alertname`, waits `group_wait
     10s` → email receiver → Gmail SMTP (`smtp.gmail.com:587`, STARTTLS, app password
     read from the mounted secret file) → mail arrives at `ericksuper80@gmail.com`
     → phone notification. Resolution follows the reverse path (`probe_success = 1`
     → resolved; `send_resolved` sends the resolved email).
3. Why is the drill the real deliverable of this stage?
   - **Reference answer:** a configured alert is only a hope until it has been
     exercised. The drill (`docker stop repo2-app-1`) proved the whole chain with
     real timings — detection 84.1 s, email 95.0 s, recovery of alert 116.0 s,
     resolved email 154.7 s — and exposed real failures (secret unreadable by the
     container user; bind-mounted config not picked up until the container was
     recreated). Without the drill those defects would have stayed hidden until a
     real 3 a.m. incident.
4. Why is Loki deferred, and what would it add later?
   - **Reference answer:** it would centralise logs from every container into one
     searchable store (LogQL, retention, correlation with metrics in Grafana). It is
     deferred because the 4 GB server already hosts production + the monitoring stack
     (~2.1 GiB free) and for a single-node practice stack `docker compose logs` +
     `runbook-logs.md` cover the needs. It stays a stretch goal under
     `monitoring/loki/` (ADR-0011).

## Report (recorded by the AI agent from the executed sessions, 2026-12-20)

### What I did

- **S1:** Uptime Kuma `2.5.13` on loopback `8002` (volume, 10m×3 logs), headless
  provisioning (SQLite + admin), monitor of public `/health` every 60 s, public status
  page `status.repo2.<server-ip>.sslip.io/status/repo2` via the shared Caddy.
- **S2:** cAdvisor + node-exporter + Prometheus + Alertmanager + Grafana, 2 provisioned
  dashboards (node / containers), configs in `monitoring/`, 15/15 panel queries with data.
- **S3:** 4 alert rules + `blackbox-exporter` probe; email receiver (Gmail SMTP, app
  password in server-only 640 secret file); channel test; **alert drill** with timings.
- **S4:** `runbook-logs.md` (strategy + Loki deferred), 4 real screenshots, Phase 14
  close-out (docs, memory sync, evidence); fixed the restart-signal panel (stat →
  timeseries).

### How it works / why

Observability is layered: Uptime Kuma answers availability for a human (status page),
Prometheus collects and evaluates measurements, Alertmanager turns rules into a message
that reaches the phone, Grafana makes the measurements readable, and logs remain the
drill-down tool documented per symptom. The alert channel is email (Gmail SMTP) instead
of Telegram by student decision; everything is free and self-hosted (ADR-0005/0011).

### Commands I used

| Command | Why I used it |
|---|---|
| `docker compose -p repo2 up -d` | Apply the stack services (kuma, metrics, blackbox) |
| `docker run --rm --entrypoint promtool … check config /etc/prometheus/prometheus.yml` | Validate Prometheus config + 4 rules before touching the running service |
| `docker run --rm --entrypoint amtool … check-config /etc/alertmanager/alertmanager.yml` | Validate the Alertmanager email config + secret mount |
| `docker exec repo2-alertmanager-1 amtool alert add …` | Proof alert through the email channel |
| `runuser -u deploy -- docker stop repo2-app-1` | Alert drill trigger |
| `runuser -u deploy -- bash -c 'cd /opt/repo2 && docker compose -p repo2 up -d app'` | Recover the app after the drill |
| `curl 127.0.0.1:9090/api/v1/targets`, `/api/v1/rules`, `127.0.0.1:9093/api/v2/alerts`, `127.0.0.1:9093/metrics` | Verify targets, rules and notifications |
| `docker compose -p repo2 logs --tail=100 app` | Log drill-down (`runbook-logs.md`) |

### Problems encountered

| Problem | Investigation | Solution |
|---|---|---|
| First email notify failed: `open /etc/alertmanager/secrets/smtp_password: permission denied` | Container runs as `nobody` (65534); file was `deploy:deploy` 600 | `chown deploy:65534` + `chmod 640` (world still denied); Alertmanager retry delivered |
| Prometheus still showed `0 rules` / no `blackbox` job after copying files | Single-file bind mounts pin the old inode when tar replaces the file | Validated with throwaway `promtool`, then `up -d --force-recreate prometheus` |
| `stat` panel "Container starts in last 24h" rendered empty in Grafana | Instant-vector query returns one frame per series; stat panel showed nothing | Converted to a `timeseries` panel (range query) — visible in `02-grafana-containers-overview.png` |

### Lessons learned / self-explanation

> *Recorded reference (student's own words pending the deferred review):* "observable"
> means that for every failure mode we know **which signal** fires (probe_success, CPU,
> disk, restart changes), **where** it goes (Prometheus rule → Alertmanager → email), how
> long it takes (measured in the drill) and **where to look next** (runbook-logs). "It
> answers to curl" only proves the happy path at one instant.

### Evidence

- [x] Uptime Kuma status page (public URL `status.repo2.<server-ip>.sslip.io/status/repo2`;
      evidence `screenshots/stage-14/session-1/05-public-status.txt` + heartbeat API +
      screenshot `session-4/03-status-page.png`)
- [x] Grafana dashboards: provisioned + API-verified (Session 2) and screenshots
      `session-4/01-grafana-node-overview.png`, `02-grafana-containers-overview.png`,
      Prometheus rules `04-prometheus-alert-rules.png`
- [x] Alert drill timeline + delivery evidence (`session-3/03-alert-drill.txt`):
      stop → firing +84.1 s → email +95.0 s → healthy +100.9 s → resolved +116.0 s →
      resolved email +154.7 s. Student's inbox screenshot optional to attach.
- [x] Logs runbook `docs/runbook-logs.md` and Loki deferral rationale
- [x] Session log + execution plan updated; memory folder synced (Session 4 close)

> 🚀 **Next:** Stage 15 — Portfolio & Interview packaging.
