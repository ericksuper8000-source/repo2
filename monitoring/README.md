# monitoring/ — Observability stack configs (Phase 14, ADR-0011)

Self-hosted, zero-cost observability for Repo2 on the owned Hetzner server.
The container **definitions live in the root `docker-compose.yml`** (single Compose
stack, per ADR-0011); this folder holds every file those containers mount, versioned
in Git.

```
monitoring/
├── prometheus/
│   ├── prometheus.yml      # scrape jobs: prometheus, cadvisor, node, alertmanager, blackbox
│   └── alerts.yml          # alert rules: Repo2AppDown, Repo2DiskHigh, Repo2CpuHigh, Repo2ContainerRestartLoop
├── alertmanager/
│   └── alertmanager.yml    # routes every alert to the email receiver (Gmail SMTP)
├── blackbox/
│   └── blackbox.yml        # http_2xx probe module for the "app down" alert
└── grafana/
    ├── provisioning/
    │   ├── datasources/prometheus.yml   # Prometheus datasource (uid: prometheus)
    │   └── dashboards/dashboards.yml    # provider → /var/lib/grafana/dashboards
    └── dashboards/
        ├── node-overview.json           # CPU, RAM, disk, load, uptime
        └── containers-overview.json     # CPU/RAM per container, restarts, uptime
```

## Services (root `docker-compose.yml`)

| Service | Image (pinned) | Host port | Role |
|---|---|---|---|
| `cadvisor` | `gcr.io/cadvisor/cadvisor:v0.55.1` | none (internal `:8080`) | container CPU/RAM/start metrics (reads Docker + cgroups) |
| `node-exporter` | `prom/node-exporter:v1.13.1` | none (internal `:9100`) | host CPU, memory, filesystem, load |
| `prometheus` | `prom/prometheus:v3.17.0` | `127.0.0.1:9090` | scrapes every 15 s, evaluates alert rules, 7 d / 512 MB retention, volume `prometheus_data` |
| `alertmanager` | `prom/alertmanager:v0.35.1` | `127.0.0.1:9093` | groups/routes alerts → email receiver (Gmail SMTP) |
| `blackbox-exporter` | `prom/blackbox-exporter:v0.30.0` | none (internal `:9115`) | synthetic HTTP probe of `http://repo2-app-1:8000/health` for `Repo2AppDown` |
| `grafana` | `grafana/grafana:13.3.3` | `127.0.0.1:3000` | provisioned dashboards; admin password via `GRAFANA_ADMIN_PASSWORD` |

All services join the default Compose network of project `repo2`
(`repo2_default`): Prometheus reaches `cadvisor:8080`, `node-exporter:9100`,
`alertmanager:9093`, `blackbox-exporter:9115` and `repo2-app-1:8000`; Grafana reaches
`prometheus:9090`. Every service uses `json-file` log limits `10m`×`3` and a
`mem_limit` sized for the 4 GB VPS.

## Alerting (Session 3, 2026-12-20)

- **Channel decision:** ADR-0011 originally named a Telegram bot; the student chose
  **email** (free Gmail SMTP, no new account/app) — zero-cost rule unchanged.
  Sender and recipient: `ericksuper80@gmail.com`. The Gmail **app password** is NOT in
  this folder's tracked files: the server has
  `/opt/repo2/monitoring/alertmanager/smtp_password` (gitignored, one line, 16 chars,
  owner `deploy`, group `65534` = container's `nobody`, mode **640**) and
  `alertmanager.yml` reads it via `smtp_auth_password_file`. Local runs: create the
  same file under `monitoring/alertmanager/smtp_password` (gitignored).
- **Rules** (`prometheus/alerts.yml`): `Repo2AppDown` (`probe_success{job="blackbox"} == 0`
  for 1 m, critical), `Repo2DiskHigh` (root disk > 80% for 5 m), `Repo2CpuHigh` (CPU busy
  > 90% for 5 m), `Repo2ContainerRestartLoop` (`changes(container_start_time_seconds{name=~"repo2-.+"}[15m]) > 1`).
- **Routing** (`alertmanager/alertmanager.yml`): single `email` receiver, `group_by
  [alertname]`, `group_wait 10s`, `group_interval 1m`, `repeat_interval 4h`,
  `send_resolved: true`. Gmail SMTP `smtp.gmail.com:587` with STARTTLS.
- **Drill (2026-12-20, evidence `screenshots/stage-14/session-3/03-alert-drill.txt`):**
  `docker stop repo2-app-1` → rule firing at **+84.1 s** → firing email at **+95.0 s**
  → app restarted (healthy at **+100.9 s**) → alert resolved at **+116.0 s** → resolved
  email at **+154.7 s**.

## How to verify (from the server, or via SSH tunnel for the UIs)

```bash
curl -s http://127.0.0.1:9090/api/v1/targets   # 5 jobs, all "up"
curl -s http://127.0.0.1:9090/api/v1/rules     # 4 rules loaded
curl -s http://127.0.0.1:9093/-/ready
curl -s http://127.0.0.1:3000/api/health
# UI: ssh -L 3000:127.0.0.1:3000 -L 9090:127.0.0.1:9090 -L 9093:127.0.0.1:9093 deploy@<server>
```

Apply a changed config: copy files to `/opt/repo2/monitoring/`. **Note:** single-file
bind mounts pin the old inode when a file is replaced (tar copy), so recreate the
affected service (`docker compose -p repo2 up -d --force-recreate prometheus`)
instead of relying on `/-/reload` after replacing the file; Alertmanager can reload
with `POST /-/reload` only if the file was edited in place. Validate first:
`docker run --rm --entrypoint promtool -v .../prometheus.yml:/etc/prometheus/prometheus.yml:ro -v .../alerts.yml:/etc/prometheus/alerts.yml:ro prom/prometheus:v3.17.0 check config /etc/prometheus/prometheus.yml`
and the same idea with `amtool check-config` for Alertmanager.

## Notes

- `GRAFANA_ADMIN_PASSWORD` and `SMTP_PASSWORD` live only in the server
  `/opt/repo2/.env` (mode 600) and the workstation gitignored `.env` — never in Git,
  never printed.
- The dashboards are intentionally small and ours (no external dashboard IDs):
  datasource `uid: prometheus` is provided by the same folder.
- Loki (log aggregation) is consciously deferred (ADR-0011); logs stay in
  `json-file` with rotation limits and the where-to-look runbook (Session 4).
