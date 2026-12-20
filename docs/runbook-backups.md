# Backup & Restore Runbook — Repo2 PostgreSQL (ADR-0018)

> Daily encrypted `pg_dump` + tested restore. Zero cost (ADR-0005).
> Targets (ADR-0018): **RPO ≤ ~24 h** (last nightly dump), **RTO measured by drill**
> (2026-12-20 drill: **3.6 s** from throwaway-container start to verified counts).
> Evidence: `screenshots/stage-13/session-3/00-pre-state.txt` + `01-backup-restore-drill.txt`.

## What runs automatically

- **Job:** cron as user `deploy`, daily **03:15** —
  `15 3 * * * /opt/repo2/backups/pg-backup.sh >> /opt/repo2/backups/backup.log 2>&1`
- **Source of truth:** [`scripts/pg-backup.sh`](../scripts/pg-backup.sh) in this repo
  (the installed server copy is identical).
- **Chain:** `pg_dump` (inside `repo2-db-1`) → `gzip -9` → `openssl enc -aes-256-cbc
  -pbkdf2 -salt`, passphrase from `BACKUP_PASSPHRASE` in `/opt/repo2/.env`
  (mode 600; mirrored only in the workstation's gitignored local `.env`).
  The value is never printed to logs or chat.
- **Files:** `/opt/repo2/backups/daily/deploy_journal-YYYYMMDD-HHMMSS.sql.gz.enc`,
  mode `600`, owner `deploy`; directory mode `700`. **Retention: newest 7 kept**
  (older dumps deleted by the job itself). Job output is appended to
  `/opt/repo2/backups/backup.log` (one `OK … bytes=… sha256=…` line per run).

## Manual backup (any time)

```bash
runuser -u deploy -- /opt/repo2/backups/pg-backup.sh   # on the server, or:
# as deploy: omitting runuser, just run the script from /opt/repo2
/opt/repo2/backups/pg-backup.sh
```

Verify afterwards: newest file exists in `backups/daily/`, size > 0, and a matching
`OK` line (with sha256) appears in `backups/backup.log`.

## Restore drill (tested procedure — fresh throwaway database)

This is the exact method proven 2026-12-20. It never touches the live
`repo2-db-1` or its volume. Run as `deploy` on the server from `/opt/repo2`:

```bash
cd /opt/repo2
LATEST=$(ls -t backups/daily/deploy_journal-*.sql.gz.enc | head -1)

# 1. Throwaway PostgreSQL (no host port published)
docker rm -f repo2-restore-drill 2>/dev/null || true
docker run -d --name repo2-restore-drill \
  -e POSTGRES_USER=deploy -e POSTGRES_PASSWORD=drill-throwaway-only \
  -e POSTGRES_DB=deploy_journal_restore postgres:16

# 2. Wait until ready
until docker exec repo2-restore-drill pg_isready -U deploy -d deploy_journal_restore; do sleep 2; done

# 3. Decrypt + restore (passphrase read from .env into the shell env, never printed)
set -a; . ./.env; set +a
openssl enc -d -aes-256-cbc -pbkdf2 -pass env:BACKUP_PASSPHRASE -in "$LATEST" \
  | gunzip -c \
  | docker exec -i repo2-restore-drill psql -v ON_ERROR_STOP=1 -U deploy -d deploy_journal_restore

# 4. Verify counts/content against the live stats (2026-12-20 drill: 8 deployments, 2 environments, id 8 = brokendrill1/rollback)
docker exec repo2-restore-drill psql -At -U deploy -d deploy_journal_restore \
  -c "SELECT 'deployments='||count(*) FROM deployments;"
docker exec repo2-restore-drill psql -At -U deploy -d deploy_journal_restore \
  -c "SELECT 'environments='||count(*) FROM environments;"

# 5. Clean up the throwaway container
docker rm -f repo2-restore-drill
```

Restoring **into the live** database is a deliberate, separate operation (it
replaces current journal data): stop `app`, take a fresh dump of the current
state first, restore into `repo2-db-1` only with the same decrypt-pipe method,
then verify `/health` + `/api/stats` before restarting traffic. Never delete
the `repo2_postgres_data` volume as a "shortcut" (see `runbook-secrets.md`).

## Off-site copies — active: automated pull to the workstation (E:), 2026-12-20

- **What runs:** Windows Scheduled Task **`Repo2 Offsite Backup Pull`** on the
  workstation executes
  `wsl.exe -u root -- bash /mnt/c/Repo2/scripts/pull-backup-offsite.sh`
  **daily at 09:00** and **at logon**, with *start as soon as possible after a missed
  start*. The script SSHes as `mi-vps`, pulls the newest encrypted dump to
  **`E:\Datos\IA\CICD - Project\backups\`** (disk **E:** — backup data is kept off
  disk C:), compares its sha256 with the server copy (mismatch = error, no `OK`
  line), keeps the newest **7** files there and appends
  `OK file=… bytes=… sha256=… kept=… dest=E:` to `offsite-pull.log`. Zero accounts,
  zero cost.
- **Why this shape:** ADR-0018 wanted the copy off the server. The student chose the
  simplest zero-account target (the workstation, E: drive) over a cloud account. A
  cloud copy stays an optional upgrade: `scripts/pg-backup.sh` keeps the
  `RCLONE_REMOTE` hook — with a free R2/Drive account + rclone on the server, set
  `RCLONE_REMOTE` (e.g. `r2:repo2-backups`) in the cron and verify with
  `rclone ls <remote>:repo2-backups`.
- **Verified 2026-12-20:** direct run `exit 0`; run through Task Scheduler
  `LastTaskResult=0` (next run 2026-12-21 09:00); log line
  `OK file=deploy_journal-20261220-152609.sql.gz.enc bytes=1632 sha256=cb2e9c5d… kept=1 dest=E:`;
  the file on E: already existed from the earlier manual copy (same sha256,
  `OFFSERVER_COPY_MATCH=OK`).
- **Honest limit:** the pull runs only when the PC is on; if it was off, the next
  logon catches up (the dump on the server keeps updating nightly). RPO of the
  off-site copy stays ≤ ~24 h as long as the PC is turned on at least once a day.
- **Check from PowerShell:**
  `Get-ScheduledTaskInfo -TaskName "Repo2 Offsite Backup Pull"` (`LastTaskResult` 0 = OK)
  and `Get-Content "E:\Datos\IA\CICD - Project\backups\offsite-pull.log" -Tail 5`.
  Manual run: `wsl -u root -- bash /mnt/c/Repo2/scripts/pull-backup-offsite.sh`.
- Dumps must never be committed to git or baked into images (`.gitignore` covers
  `backups/`, `*.sql.gz`, `*.sql.gz.enc`, `*.dump`).

## Failure checks

| Symptom | Check |
|---|---|
| No new dump today | `crontab -l` (as `deploy`), `systemctl is-active cron`, tail `backups/backup.log` |
| Job line without `OK` | Run the script manually as `deploy`; fix the cause (disk space `df -h /` first) |
| Off-site copy missing/old on E: | PowerShell `Get-ScheduledTaskInfo -TaskName "Repo2 Offsite Backup Pull"` (LastTaskResult), tail `backups\offsite-pull.log`, run `wsl -u root -- bash /mnt/c/Repo2/scripts/pull-backup-offsite.sh` manually |
| Restore decrypt fails | Wrong/missing `BACKUP_PASSPHRASE` — it must match the one used at dump time (server `.env` + workstation `.env`) |
| Drill counts differ | Compare against live `/api/stats` taken at dump time; a dump legitimately lags the live DB by up to 24 h (RPO) |
