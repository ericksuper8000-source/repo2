# Stage 13 — Production Hardening: Nginx, HTTPS, persistence, backups

> **Phase:** Phase 13 — Hardening (route v2)
> **Estimated duration:** 5–7 sessions
> **Status:** ✅ **Complete (operational scope, 2026-12-20)** — Sessions 1–3 done:
> HTTPS via the shared Caddy; persistence/logs/secrets; nightly encrypted backups +
> restore drill 3.6 s; **scheduled off-site copy automated** to the workstation E:
> drive via Windows Task Scheduler (`Repo2 Offsite Backup Pull`, daily 09:00 + at
> logon, sha256-verified, retention 7; `scripts/pull-backup-offsite.sh`); cloud
> R2/Drive remains an optional upgrade through the ready `RCLONE_REMOTE` hook.
> Evidence:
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
- [x] Off-site copy — **automated pull to the workstation on E:** (student chose the
      simplest zero-account option, 2026-12-20): Windows Scheduled Task
      `Repo2 Offsite Backup Pull` (daily 09:00 + at logon, catch-up if missed) runs
      `wsl.exe -u root -- bash /mnt/c/Repo2/scripts/pull-backup-offsite.sh`, which
      pulls the newest encrypted dump to `E:\Datos\IA\CICD - Project\backups\`
      (disk E:, **not** C:), compares sha256 with the server, keeps the newest 7 and
      logs `OK …` in `offsite-pull.log`. Verified: direct run exit 0;
      Task Scheduler run `LastTaskResult=0`, next 2026-12-21 09:00; manual off-server
      copy of 2026-12-20 earlier sha-verified. Cloud R2/Drive remains an optional
      upgrade: `RCLONE_REMOTE` hook still ready in `scripts/pg-backup.sh`.
- [x] **Restore drill:** fresh throwaway `postgres:16` container (no ports) →
      decrypt + restore today's dump (`psql` exit 0) → verified **8 deployments,
      2 environments, id 8 = `brokendrill1/rollback`** → container removed.
      **Timed RTO: 3.6 s** (throwaway start → verified). Procedure =
      [`docs/runbook-backups.md`](../runbook-backups.md); production and the live
      Repo2 DB untouched throughout (healthy before/after).

### Close-out

- [x] Mentor Questions answered (reference answers below; student's own review
      deferred per standing decision); evidence; session log; execution-plan updated
      (Phase 13 ✅ complete)
- [x] Memory folder synced to `C:\Repo2`

---

## Mentor Questions

1. Why is the app never exposed directly to the internet?
   - **Reference answer:** the app binds only `127.0.0.1:8001` on the host; the only
     public listener is the reverse proxy (shared Caddy on 80/443), which forwards
     by hostname (`repo2.<server-ip>.sslip.io` → `repo2-app-1:8000`) and terminates
     TLS. One small, audited entry point; the app has no direct public port, and TLS
     is configured in one place.
2. Why do we need a hostname for HTTPS, and how do we get one for $0?
   - **Reference answer:** Let's Encrypt issues certificates for **names**, not bare
     IPs (the browser verifies the name in the certificate matches the URL). Free
     option used: **sslip.io** — `repo2.<server-ip>.sslip.io` resolves to the server
     IP with no account; Caddy requests/renews the Let's Encrypt certificate
     automatically (issuer YE2, verify 0). Alternatives: DuckDNS/nip.io.
3. What happens to the PostgreSQL data if the container is deleted — and why?
   - **Reference answer:** nothing is lost: the data lives in the named Docker
     volume `repo2_postgres_data`, not in the container layer. Proven by
     `docker compose -p repo2 up -d --force-recreate`: both containers were
     recreated and the journal stayed identical (8 deployments before/after, id 8
     intact). Only deleting the volume itself would destroy the data.
4. Why do log rotation limits protect the whole server?
   - **Reference answer:** without limits a noisy container's `json-file` log grows
     until the disk is full, and a full disk takes down **everything** on the VPS
     (app, DB, Docker, SSH tooling). `max-size: 10m` × `max-file: 3` caps each Repo2
     container at ~30 MB so one service cannot fill the shared disk.
5. What does the restore drill prove that the backup alone does not?
   - **Reference answer:** a backup file only proves a file exists. The drill proved
     the whole chain works: decrypt with the stored passphrase → restore into a fresh
     PostgreSQL → counts/rows match (8 deployments, 2 environments, id 8) → in
     **3.6 s**. It validates the dump is readable, complete and restorable before an
     emergency needs it.

## Report (recorded from the executed sessions, 2026-12-20)

### What I did

- **S1:** added a site block for Repo2 to the shared Caddy (backup + validate +
  graceful reload, no recreate), attached Caddy to `repo2_default` at runtime; free
  sslip.io hostname + Let's Encrypt certificate; verified public HTTPS `/health` and
  `/` (200) internally and externally (`ssl_verify_result=0`).
- **S2:** force-recreate persistence proof (journal intact), `json-file` log limits
  `10m`×`3` on both Repo2 services, secrets hygiene verified (`.env` 600, no tracked
  secrets) + `docs/runbook-secrets.md`.
- **S3:** nightly encrypted `pg_dump` cron (03:15, retention 7, AES-256/pbkdf2),
  restore drill 3.6 s, manual off-server copy sha-verified, and the **automated
  off-site pull to the workstation E: drive** (Windows Scheduled Task + script),
  closing the last Phase 13 item.

### How it works / why

Reverse proxy + TLS in one place, loopback-only app, named volume for data, log
rotation to protect the disk, least-visibility secrets with rotation runbook, and
backups that are encrypted, retained, copied off the server automatically and
**restore-tested**. Together they turn "it runs" into "it can be trusted by strangers".

### Commands I used

| Command | Why I used it |
|---|---|
| `curl https://repo2.<server-ip>.sslip.io/health` | Verify HTTPS end-to-end (server + external) |
| `docker exec caja-chica-bot-caddy-1 caddy validate --config /etc/caddy/Caddyfile` | Validate the shared proxy config before reload |
| `docker exec caja-chica-bot-caddy-1 caddy reload --config /etc/caddy/Caddyfile` | Apply the new site without recreating production's Caddy |
| `docker compose -p repo2 up -d --force-recreate` | Prove named-volume persistence while applying log limits |
| `/opt/repo2/backups/pg-backup.sh` (cron 03:15) | Create the nightly encrypted dump |
| `openssl enc -d … \| gunzip -c \| docker exec -i repo2-restore-drill psql …` | Restore the dump into a throwaway DB (drill) |
| `Register-ScheduledTask "Repo2 Offsite Backup Pull" …` | Schedule the off-site pull (daily 09:00 + logon) |
| `Start-ScheduledTask "Repo2 Offsite Backup Pull"` + `Get-ScheduledTaskInfo` | Prove the task runs (`LastTaskResult=0`) |

### Problems encountered

| Problem | Investigation | Solution |
|---|---|---|
| New Caddy site block could collide with the production stack on 80/443 | No second proxy possible; production Caddy owns the ports | Additive site block in the production Caddyfile + backup + `caddy validate` + graceful reload + runtime network connect (documented limitation) |
| Server has no pip/venv (used in later monitoring work) | `ensurepip` missing | n/a here — noted for Phase 14 (bootstrap libs into `/tmp`, removed after) |
| Scheduled off-site copy needed an external account | rclone/R2/Drive accounts absent | Student chose the simplest zero-account target: Windows Scheduled Task pulls the encrypted dump to E: (script + sha256 check + retention 7) |

### Lessons learned / self-explanation

> *Recorded reference (student's own words pending the deferred review):* security and
> recoverability are layers: the app is not exposed directly, TLS lives at the single
> entry point, data lives in a volume, logs are bounded, secrets are documented and
> rotatable, and a backup only counts once the **restore** and an **off-site copy**
> have been proven.

### Evidence

- [x] HTTPS certificate + verification: `screenshots/stage-13/session-1/01-reverse-proxy-https.txt`
      (Let's Encrypt YE2, openssl verify 0, external curl) — SSL-Labs-style rating not taken
- [x] Volume persistence demo: `screenshots/stage-13/session-2/01-persistence-log-limits.txt`
      (force-recreate, 8 deployments before/after) + log limits verified
- [x] Backup job + restore drill: `screenshots/stage-13/session-3/00-pre-state.txt`,
      `01-backup-restore-drill.txt`; off-site pull automated & verified 2026-12-20
      (`E:\Datos\IA\CICD - Project\backups\offsite-pull.log`, Task Scheduler `LastTaskResult=0`)
- [x] Session log + execution plan updated; memory folder synced

> 🚀 **Next:** Stage 14 — Observability & Alerting.
