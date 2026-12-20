# Stage 14 — Observability & Alerting

> **Phase:** Phase 14 — Observability (route v2)
> **Estimated duration:** 4–5 sessions
> **Status:** 🔄 In progress — Sessions 1–2 (Uptime Kuma + public status page;
> metrics stack + Grafana dashboards) done 2026-12-20 on the owned server;
> Sessions 3–4 (alerts/Telegram drill, logs & close) pending. Evidence:
> `screenshots/stage-14/session-1/00-pre-state.txt` … `05-public-status.txt` and
> `screenshots/stage-14/session-2/01-metrics-stack.txt` … `03-panels-validation.txt`
> (server IP redacted; status host = `status.repo2.<server-ip>.sslip.io`).
> Configs: [`monitoring/README.md`](../../monitoring/README.md).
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
- **The alert path:** Uptime Kuma checks `/health` every 60 s → on failure it notifies
  → Telegram bot (free API) → phone. Grafana Alerting can also fire on metrics
  thresholds (disk > 80 %, CPU > 90 %).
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
      running with a catch-all receiver (Telegram added in Session 3); log limits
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

- [ ] Telegram bot token (free); test message
- [ ] Alert rules: app down; disk > 80 %; CPU > 90 %; container restart loop
- [ ] **Alert drill:** stop the app → alert arrives on the phone → evidence (screenshot
      of the message + timestamps)

### Session 4 — Logs & close

- [ ] Log strategy documented: where to look for what (app, db, nginx, containers)
- [ ] Loki consciously deferred (ADR-0011) — written as a stretch goal
- [ ] Dashboard + alert screenshots as portfolio evidence

### Close-out

- [ ] Mentor Questions answered; evidence; session log; execution-plan updated
- [ ] Memory folder synced to `C:\Repo2`

---

## Mentor Questions

1. What question does each tool answer: Uptime Kuma, cAdvisor, Prometheus, Grafana,
   Alertmanager?
2. Trace the path of the alert from a failed `/health` to your phone.
3. Why is the drill the real deliverable of this stage?
4. Why is Loki deferred, and what would it add later?

## Report (student fills after the session)

### What I did

### How it works / why

### Commands I used

| Command | Why I used it |
|---|---|
| `docker compose up -d` (monitoring stack) | Start the observability services |
| `docker stop mi_app_container` | Trigger the alert drill |
| `curl http://localhost:9090/…` | Verify Prometheus scrapes |

### Problems encountered

| Problem | Investigation | Solution |
|---|---|---|
| … | … | … |

### Lessons learned / self-explanation

> In your own words: what "observable" means now, compared to "it answers to curl".

### Evidence

- [x] Uptime Kuma status page (public URL `status.repo2.<server-ip>.sslip.io/status/repo2`;
      evidence `screenshots/stage-14/session-1/05-public-status.txt` + heartbeat API)
- [x] Grafana dashboards provisioned + verified via API (Session 2, 2026-12-20);
      visual screenshots via SSH tunnel / alert screenshots pending Session 4
- [ ] Alert drill: phone screenshot + timeline
- [ ] Session log + execution plan updated; memory folder synced

> 🚀 **Next:** Stage 15 — Portfolio & Interview packaging.
