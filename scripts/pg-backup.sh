#!/usr/bin/env bash
# Repo2 nightly encrypted pg_dump (ADR-0018, Stage 13 Session 3).
# Runs as `deploy` on the owned Hetzner server via cron (03:15 daily).
# Dump chain: pg_dump -> gzip -> openssl AES-256-CBC (pbkdf2, BACKUP_PASSPHRASE
# from /opt/repo2/.env, never printed). Retention: newest BACKUP_RETENTION files.
# Off-site: set RCLONE_REMOTE below (e.g. r2:repo2-backups) once a free-tier
# account exists; empty = local only (documented pending decision, Stage 13).
set -euo pipefail
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

REPO2_DIR="${REPO2_DIR:-/opt/repo2}"
BACKUP_DIR="${BACKUP_DIR:-$REPO2_DIR/backups/daily}"
RETENTION="${BACKUP_RETENTION:-7}"
RCLONE_REMOTE="${RCLONE_REMOTE:-}"

cd "$REPO2_DIR"
set -a
# shellcheck disable=SC1091
. ./.env
set +a
: "${POSTGRES_USER:?}" "${POSTGRES_PASSWORD:?}" "${POSTGRES_DB:?}" "${BACKUP_PASSPHRASE:?BACKUP_PASSPHRASE missing in .env}"

umask 077
mkdir -p "$BACKUP_DIR"
TS=$(date +%Y%m%d-%H%M%S)
OUT="$BACKUP_DIR/deploy_journal-$TS.sql.gz.enc"
TMP="$OUT.tmp"

docker compose -p repo2 exec -T -e PGPASSWORD="$POSTGRES_PASSWORD" db \
  pg_dump -U "$POSTGRES_USER" -d "$POSTGRES_DB" \
  | gzip -9 \
  | openssl enc -aes-256-cbc -pbkdf2 -salt -pass env:BACKUP_PASSPHRASE -out "$TMP"
mv "$TMP" "$OUT"
chmod 600 "$OUT"

SIZE=$(stat -c%s "$OUT")
SHA=$(sha256sum "$OUT" | cut -d' ' -f1)
echo "$(date -Is) OK file=$(basename "$OUT") bytes=$SIZE sha256=$SHA"

# Retention: keep only the newest RETENTION dumps.
ls -t "$BACKUP_DIR"/deploy_journal-*.sql.gz.enc | tail -n +$((RETENTION + 1)) \
  | xargs -r rm -f

if [ -n "$RCLONE_REMOTE" ] && command -v rclone >/dev/null 2>&1; then
  rclone copy "$OUT" "$RCLONE_REMOTE"
  echo "$(date -Is) OFFSITE OK remote=$RCLONE_REMOTE file=$(basename "$OUT")"
fi
