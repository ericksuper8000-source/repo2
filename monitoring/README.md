# monitoring/ — Observability stack configs (Phase 14, ADR-0011)

Self-hosted, zero-cost observability for Repo2 on the owned Hetzner server.
The container **definitions live in the root `docker-compose.yml`** (single Compose
stack, per ADR-0011); this folder holds every file those containers mount, versioned
in Git.

```
monitoring/
├── prometheus/
│   ├── prometheus.yml      # scrape jobs: prometheus, cadvisor, node, alertmanager
│   └── alerts.yml          # alert rules (Session 3; valid empty file for now)
├── alertmanager/
│   └── alertmanager.yml    # routing/receivers (Session 3 adds Telegram)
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
| `prometheus` | `prom/prometheus:v3.17.0` | `127.0.0.1:9090` | scrapes every 15 s, 7 d / 512 MB retention, volume `prometheus_data` |
| `alertmanager` | `prom/alertmanager:v0.35.1` | `127.0.0.1:9093` | groups/routes alerts (receivers in Session 3) |
| `grafana` | `grafana/grafana:13.3.3` | `127.0.0.1:3000` | provisioned dashboards; admin password via `GRAFANA_ADMIN_PASSWORD` |

All services join the default Compose network of project `repo2`
(`repo2_default`): Prometheus reaches `cadvisor:8080`, `node-exporter:9100` and
`alertmanager:9093`; Grafana reaches `prometheus:9090`. Every service uses
`json-file` log limits `10m`×`3` and a `mem_limit` sized for the 4 GB VPS.

## How to verify (from the server, or via SSH tunnel for the UIs)

```bash
curl -s http://127.0.0.1:9090/api/v1/targets   # all jobs "up"
curl -s http://127.0.0.1:9090/api/v1/query?query=up
curl -s http://127.0.0.1:9093/-/ready
curl -s http://127.0.0.1:3000/api/health
# UI: ssh -L 3000:127.0.0.1:3000 -L 9090:127.0.0.1:9090 deploy@<server>
```

Apply a changed config: copy files to `/opt/repo2/monitoring/`, then
`docker compose -p repo2 up -d` (recreates only changed services) or reload
Prometheus without restart: `curl -X POST http://127.0.0.1:9090/-/reload`.

## Notes

- `GRAFANA_ADMIN_PASSWORD` lives only in the server `/opt/repo2/.env` (mode 600)
  and the workstation gitignored `.env` — never in Git, never printed.
- The dashboards are intentionally small and ours (no external dashboard IDs):
  datasource `uid: prometheus` is provided by the same folder.
- Loki (log aggregation) is consciously deferred (ADR-0011); logs stay in
  `json-file` with rotation limits and the where-to-look runbook (Session 4).
