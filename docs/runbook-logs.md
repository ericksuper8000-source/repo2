# Logs Runbook — Repo2 stack (Phase 14 Session 4, ADR-0011)

> Where to look for what on the owned Hetzner server, which commands are safe (read-only),
> how logs are rotated, and why centralized log aggregation (Loki) is consciously deferred.
> Server IP is never written here. Related: [`monitoring/README.md`](../monitoring/README.md),
> [`runbook-rollback.md`](runbook-rollback.md), [`runbook-backups.md`](runbook-backups.md).

## Where logs live

- **Container logs** — Docker `json-file` driver (stdout/stderr of each container), rotated
  per container: `max-size: 10m`, `max-file: 3` (≈ 30 MB max per container; older lines are
  discarded when a file rotates). Applied to **all Repo2 services** (Stage 13 Session 2 +
  Phase 14 additions). The production `caja-chica-bot` containers are intentionally not
  capped yet (separate maintenance decision — see Stage 13 Session 2 adaptation).
- **Host/service logs** — systemd journal (`journalctl`) for Docker engine, SSH, fail2ban
  and the kernel.
- **Application data** — the Deploy Journal itself records deployment events (`GET
  /api/deployments`, `GET /api/stats`), not HTTP access logs.
- **Backup job output** — `/opt/repo2/backups/backup.log` (one `OK … sha256=…` line per
  nightly run; cron stderr also lands there).
- **Metrics** — Prometheus (15 s scrape, **7 days / 512 MB** retention) and Grafana; use
  these for "what happened over time" questions rather than logs.

There is **no central log store** (Loki deferred, see below): each container's log is its
own rotated file. Log into the server as `root` via the WSL alias `mi-vps` and read as
`deploy` for the Repo2 project.

## Safe read-only commands

```bash
# Repo2 (run as deploy from /opt/repo2)
runuser -u deploy -- bash -c 'cd /opt/repo2 && docker compose -p repo2 ps'
runuser -u deploy -- bash -c 'cd /opt/repo2 && docker compose -p repo2 logs --tail=100 app'
runuser -u deploy -- bash -c 'cd /opt/repo2 && docker compose -p repo2 logs --since 30m --tail=200 db'
runuser -u deploy -- docker logs --since 10m repo2-alertmanager-1
runuser -u deploy -- docker logs --since 2026-12-20T17:28:00Z --until 2026-12-20T17:31:00Z repo2-app-1

# Production stack logs — READ-ONLY look only (never edit/restart caja-chica-bot)
docker logs --tail=50 caja-chica-bot-caddy-1
docker logs --since 15m caja-chica-bot-app-1 2>&1 | tail -50
docker logs --since 15m caja-chica-bot-caddy-1 2>&1 | grep -E 'repo2\.|status\.repo2\.' | tail -30

# Host / engine / security
journalctl -u docker --since "1 hour ago" -n 100 --no-pager
journalctl -u ssh --since "1 hour ago" -n 50 --no-pager
journalctl -u fail2ban --since "24 hours ago" -n 50 --no-pager
ufw status verbose
docker events --since 1h --filter type=container --format '{{.Time}} {{.Actor.Attributes.name}} {{.Action}}'

# Health, rules and alert state (the "is it really broken?" checks)
curl -fsS http://127.0.0.1:8001/health
curl -fsS 'http://127.0.0.1:9090/api/v1/rules'
curl -fsS 'http://127.0.0.1:9093/api/v2/alerts'
tail -20 /opt/repo2/backups/backup.log
```

Service names in project `repo2`: `app`, `db`, `uptime-kuma`, `cadvisor`,
`node-exporter`, `prometheus`, `alertmanager`, `blackbox-exporter`, `grafana`.

## Where to look for what

| Symptom / question | First place | Then / note |
|---|---|---|
| Public `/health` down / 502 / 503 | `repo2-app-1` logs (`compose logs app`) | `/health` body says `database:error` → check `db` logs; Caddy logs show the upstream error |
| App error after a deploy | GitHub Actions run log (build/test/deploy jobs) | `IMAGE_TAG` in `/opt/repo2/.env`; journal `GET /api/deployments?limit=5`; `runbook-rollback.md` if rollback is needed |
| Rollback healthcheck failure | app logs around the deploy + journal `rollback` entry | the deploy job's health loop is 12×3 s |
| HTTPS / certificate / redirect issue | `caja-chica-bot-caddy-1` logs (`grep repo2.`) | `curl -svI https://repo2.<server-ip>.sslip.io/health`; Caddy auto-renews certs |
| Is the app really monitored? | Prometheus UI/API targets & rules (`5/5 up`, 4 rules) | `probe_success{job="blackbox"}`; blackbox-exporter logs |
| Alert did not arrive by email | `docker logs repo2-alertmanager-1 --since 30m \| grep -iE 'notify\|smtp\|email'` | `curl 127.0.0.1:9093/metrics \| grep alertmanager_notifications`; email receiver settings in `monitoring/alertmanager/alertmanager.yml`; secret file `monitoring/alertmanager/smtp_password` must be readable (640, group `nobody`) |
| Disk filling up | `df -h /` | `docker system df`; `/opt/repo2/backups/daily/` (retention 7 dumps); Prometheus volume `repo2_prometheus_data` (512 MB cap); log rotation bounds each container |
| Nightly backup failed | `tail -20 /opt/repo2/backups/backup.log` | `crontab -l` as `deploy`; `systemctl is-active cron`; run `pg-backup.sh` manually (`runbook-backups.md`) |
| Container restarting / crash loop | `docker inspect -f '{{.RestartCount}}' <name>`, `docker events` | alert rule `Repo2ContainerRestartLoop` (changes > 1 in 15 m); Recent start times also in the Grafana Containers dashboard |
| Uptime/availability history | Uptime Kuma status page (public) + Grafana dashboards | Prometheus 7-day metrics window; alert email timeline in `screenshots/stage-14/session-3/03-alert-drill.txt` |
| Suspicious SSH access | `journalctl -u ssh` + `journalctl -u fail2ban` | `ufw status verbose`; fail2ban sshd jail (5 retries / 10 m / 1 h ban) |

## Rotation, retention and limits

- **Container logs:** `json-file`, `max-size: 10m`, `max-file: 3` per Repo2 service
  (set in `docker-compose.yml` and the server copy). When the active file reaches 10 MB
  it rotates; the 4th file is removed. **Old incident output is lost after rotation** —
  copy important excerpts into `screenshots/` (redacted) or a ticket if they matter.
- **Metrics:** Prometheus keeps 7 days or 512 MB, whichever comes first
  (`--storage.tsdb.retention.*`). Historical *metrics* exist for a week; historical *logs*
  only until they rotate.
- **Backups:** newest 7 encrypted dumps on the server (`/opt/repo2/backups/daily/`).
- **Production `caja-chica-bot`:** logs are not capped by this project (no change to the
  production stack was approved). Treat their logs as read-only and short-lived.

## Loki — consciously deferred (ADR-0011)

Loki is **not installed**. It remains a documented stretch goal, not an omission by
accident:

- **What it would add:** shipping every container's logs to one store, querying all
  services/time ranges from one place with LogQL (e.g. "all 5xx across app and Caddy
  between 17:25 and 17:40"), labels by service/host, retention policies, and correlating
  log lines with Prometheus metrics in the same Grafana dashboards.
- **Why deferred now:** the server has 4 GB RAM already shared with production and the
  monitoring stack (~2.1 GiB available); Loki + an agent (Alloy/Promtail) would add
  memory/disk pressure and another moving part for a single-node practice project where
  `docker compose logs` + the table above answer the questions. ADR-0011 explicitly keeps
  the scope at `json-file` rotation + this runbook.
- **How it would fit later:** `loki` + `alloy` (or `promtail`) services in Compose,
  configs under `monitoring/loki/`, a provisioned Grafana datasource, then log panels in
  the existing dashboards.

## Etiquette (safe evidence)

- Never paste `.env` values, tokens or app passwords into a ticket/chat/screenshot; the
  server `.env` is `deploy:deploy` 600 and `smtp_password` is `deploy:nogroup` 640.
- Redact the server IP (`<server-ip>`) in anything committed to the repo — the sslip
  hostnames embed it.
- Caddy access logs contain visitors' IP addresses; quote only the lines you need.
- Reproduce command output into `screenshots/stage-NN/…` only after redaction.
