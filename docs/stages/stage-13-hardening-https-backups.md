# Stage 13 — Production Hardening: Nginx, HTTPS, persistence, backups

> **Phase:** Phase 13 — Hardening (route v2)
> **Estimated duration:** 5–7 sessions
> **Status:** 🔄 In progress — Sessions 1–2 done and **Session 3 (backups + restore
> drill) done 2026-12-20 except the scheduled off-site remote** (pending a student
> free-tier account decision; manual off-server copy proven). Evidence:
> `screenshots/stage-13/session-1/01-reverse-proxy-https.txt`,
> `screenshots/stage-13/session-2/00-pre-state.txt` + `01-persistence-log-limits.txt`,
> `screenshots/stage-13/session-3/00-pre-state.txt` + `01-backup-restore-drill.txt`
> (server IP redacted). Runbooks: [`runbook-backups.md`](../runbook-backups.md),
> [`runbook-secrets.md`](../runbook-secrets.md), [`runbook-rollback.md`](../runbook-rollback.md).
> **Prerequisites:** Stage 12 (deploy + CD + rollback working). ADR-0005 (zero cost),
> ADR-0017 (PostgreSQL), ADR-0013 (secrets & rotation).

---

## Objective

Move from "it runs" to "it runs like production": reverse proxy, HTTPS with a **free**
hostname, persistence, log limits, secrets hygiene, and a backup with a **practiced
restore**.

## Scenario (real world)

*"The app works. Now a stranger on the internet will use it. Encrypt the traffic, keep
the data safe, and prove we can recover the database if the server dies tonight."*

## Concepts (why first)

- **Reverse proxy:** the app binds to 127.0.0.1:8000; only Nginx faces the internet on
  80/443. The app is not directly exposed, and TLS is handled in one place.
- **HTTPS with a free hostname:** Let's Encrypt cannot issue free certificates for bare
  IPs. DuckDNS (free subdomain) or sslip.io/nip.io (DNS aliases for IPs) give a valid
  name at $0 (ADR-0005). Auto-renewal = cron/systemd timer + renewal hook.
- **Persistence:** PostgreSQL data in a named volume; containers are ephemeral, data is not.
- **Log limits:** `json-file` with max-size/max-file — otherwise a busy app fills the
  disk and takes the server down.
- **Secrets:** `.env` chmod 600; token scopes documented; rotation procedure written
  (ADR-0013).
- **Backups:** daily `pg_dump` (scheduled container/cron) + off-site copy to a free
  target (Cloudflare R2 free 10 GB / Google Drive 15 GB via rclone). A backup that was
  never restored is not a backup — **drill it**.

## Checklist

### Session 1 — Reverse proxy & HTTPS

- [x] Reverse proxy (or Caddy) facing the internet on 80/443; app bound to loopback —
      **owned-server adaptation:** the production Caddy container
      (`caja-chica-bot-caddy-1`, `caddy:2-alpine`) already owns host 80/443, so a second
      Nginx would conflict; instead a new site block was added to its `Caddyfile`:
      `repo2.<server-ip>.sslip.io → reverse_proxy repo2-app-1:8000`. App stays bound to
      `127.0.0.1:8001` on the host (8000 inside the container) and is reachable from Caddy
      over the shared Docker network `repo2_default` (runtime `docker network connect`;
      see limitation below). Backup before edit:
      `/opt/caja-chica-bot/Caddyfile.bak-20261220-stage13`; `caddy validate` passed before
      the graceful `caddy reload` (production container not recreated).
- [x] Free hostname pointing at the server IP — **sslip.io** (`repo2.<server-ip>.sslip.io`,
      no account needed; the server IP stays out of this repo, as everywhere else)
- [x] Let's Encrypt certificate + auto-renewal; `curl https://…` evidence — Caddy obtained
      the certificate automatically at reload (issuer `Let's Encrypt YE2`,
      `Verify return code: 0 (ok)`), HTTP→HTTPS `308` redirect works, public
      `GET /health` returns `{"status":"ok","database":"ok"}` and `/` returns 200
      (verified from the server **and** externally from WSL, `ssl_verify_result=0`).
      Auto-renewal is built into Caddy (no cron needed — adaptation of the generic
      checklist assumption). An SSL Labs-style rating screenshot was not taken;
      openssl/curl verification is the evidence. **This also closes the last open
      Phase 12 item** (public-IP `/health`, now over HTTPS).
- ⚠️ **Persistence limitation (documented honestly):** the `repo2_default` attachment of
  the production Caddy container is a runtime `docker network connect`, not persisted in
  the production compose file (intentionally not edited/recreated). If the
  `caja-chica-bot` stack is recreated, re-run:
  `docker network connect repo2_default caja-chica-bot-caddy-1`. To undo Session 1:
  restore the `Caddyfile` backup above and `caddy reload`.

### Session 2 — Persistence, logs, secrets

- [x] Named volume for PostgreSQL; verify data survives container recreation —
      volume `repo2_postgres_data` (pre-existing) proven 2026-12-20: stats before
      **8 deployments** → `docker compose -p repo2 up -d --force-recreate` (both
      containers, needed to apply the logging limits below) → stats after **8**,
      deployment id 8 intact byte-for-byte, same `last_deployment_at`.
- [x] Log rotation limits on all services (`json-file`, max-size/max-file) —
      `max-size: "10m"`, `max-file: "3"` added to **both Repo2 services** (server
      `/opt/repo2/docker-compose.yml` with backup
      `docker-compose.yml.bak-20261220-stage13s2` + `config -q` validated, and the
      repo `docker-compose.yml`); verified effective via `docker inspect`
      (`json-file max-size=10m max-file=3` on `repo2-app-1` and `repo2-db-1`).
      *Owned-server adaptation:* the production `caja-chica-bot` services were
      intentionally **not** touched (separate stack; applying limits there means
      recreating production containers — its own maintenance decision).
- [x] `.env` chmod 600; token scopes + rotation steps documented in the runbook —
      verified `/opt/repo2/.env` = `deploy:deploy` mode `600` before/after, no
      secret files tracked by git; scopes/rotation for all 9 credentials documented
      (names only, no values) in [`docs/runbook-secrets.md`](../runbook-secrets.md),
      including the Ansible-`exclusive`-or-CD-key warning and the PostgreSQL
      password/volume caveat. Production stayed healthy throughout (public HTTPS
      and `cajachicacr.com/health` verified after the recreate).

### Session 3 — Backups & restore drill

- [x] Daily `pg_dump` job (cron/container) with retention — cron as `deploy` at
      **03:15 daily** running `/opt/repo2/backups/pg-backup.sh` (source:
      `scripts/pg-backup.sh` in this repo): `pg_dump | gzip | openssl AES-256-CBC
      (pbkdf2/salt)` to `backups/daily/deploy_journal-*.sql.gz.enc` (600, `deploy`),
      **retention: newest 7**, failures land in `backups/backup.log`. First manual
      run verified: 1,632 bytes, sha256 recorded in evidence. The encryption
      passphrase (`BACKUP_PASSPHRASE`) was provisioned to the server `.env` (600)
      and the workstation gitignored `.env` without ever being printed.
- [ ] Off-site copy (rclone → R2/Drive free tier) — **manual off-server copy done**
      2026-12-20 (today's encrypted dump copied to the workstation memory
      `backups/` folder, sha256 identical to the server copy); **scheduled remote
      pending**: no rclone/account exists on server or workstation (checked), and
      creating a Cloudflare/Google account for the student is out of scope here.
      The script already has the hook (`RCLONE_REMOTE`); setting it + `rclone`
      config is the remaining student-credential step (see runbook-backups.md).
- [x] **Restore drill:** fresh throwaway `postgres:16` container (no ports) →
      decrypt + restore today's dump (`psql` exit 0) → verified **8 deployments,
      2 environments, id 8 = `brokendrill1/rollback`** → container removed.
      **Timed RTO: 3.6 s** (throwaway start → verified). Procedure =
      [`docs/runbook-backups.md`](../runbook-backups.md); production and the live
      Repo2 DB untouched throughout (healthy before/after).

### Close-out

- [ ] Mentor Questions answered; evidence; session log; execution-plan updated
- [ ] Memory folder synced to `C:\Repo2`

---

## Mentor Questions

1. Why is the app never exposed directly to the internet?
2. Why do we need a hostname for HTTPS, and how do we get one for $0?
3. What happens to the PostgreSQL data if the container is deleted — and why?
4. Why do log rotation limits protect the whole server?
5. What does the restore drill prove that the backup alone does not?

## Report (student fills after the session)

### What I did

### How it works / why

### Commands I used

| Command | Why I used it |
|---|---|
| `curl https://…/health` | Verify HTTPS end-to-end |
| `docker exec db pg_dump …` | Create the backup |
| `docker compose down && up -d` | Prove the volume survives recreation |

### Problems encountered

| Problem | Investigation | Solution |
|---|---|---|
| … | … | … |

### Lessons learned / self-explanation

> In your own words: the three things that turn "it runs" into "it can be trusted by
> strangers".

### Evidence

- [ ] HTTPS certificate + rating screenshot
- [ ] Volume persistence demo
- [x] Backup job + restore drill (evidence in `screenshots/stage-13/session-3/`);
      scheduled off-site remote pending account (manual copy proven)
- [ ] Session log + execution plan updated; memory folder synced

> 🚀 **Next:** Stage 14 — Observability & Alerting.
