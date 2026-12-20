#!/usr/bin/env bash
# Off-site pull of the newest encrypted Repo2 DB dump — workstation side (WSL).
# Run by the Windows Scheduled Task "Repo2 Offsite Backup Pull" (daily 09:00 + at
# logon, catch-up if missed). Simple zero-account off-site: server -> this PC's E: drive.
# DEST is on E: (disk C: is kept free of backup data). Verifies sha256 against the
# server copy and keeps the newest OFFSITE_RETENTION files. Log: offsite-pull.log.
set -u
DEST="${OFFSITE_BACKUP_DIR:-/mnt/e/Datos/IA/CICD - Project/backups}"
REMOTE="${REPO2_SSH_HOST:-mi-vps}"
RETENTION="${OFFSITE_RETENTION:-7}"
LOG="$DEST/offsite-pull.log"
ts() { date -Is; }

mkdir -p "$DEST" || { echo "ERROR cannot create $DEST"; exit 2; }

LATEST=$(ssh -o ConnectTimeout=20 -o BatchMode=yes "$REMOTE" \
  "ls -t /opt/repo2/backups/daily/deploy_journal-*.sql.gz.enc 2>/dev/null | head -1") \
  || { echo "$(ts) ERROR ssh/list failed" >> "$LOG"; exit 3; }
if [ -z "$LATEST" ]; then
  echo "$(ts) ERROR no backup found on server" >> "$LOG"
  exit 4
fi
FNAME=$(basename "$LATEST")
DEST_FILE="$DEST/$FNAME"

if [ ! -f "$DEST_FILE" ]; then
  if ! scp -q -o ConnectTimeout=20 -o BatchMode=yes "$REMOTE:$LATEST" "$DEST_FILE.tmp"; then
    echo "$(ts) ERROR scp failed for $FNAME" >> "$LOG"
    rm -f "$DEST_FILE.tmp"
    exit 5
  fi
  mv "$DEST_FILE.tmp" "$DEST_FILE"
fi

RSHA=$(ssh -o ConnectTimeout=20 -o BatchMode=yes "$REMOTE" "sha256sum '$LATEST'" | cut -d' ' -f1)
LSHA=$(sha256sum "$DEST_FILE" | cut -d' ' -f1)
if [ -z "$RSHA" ] || [ "$RSHA" != "$LSHA" ]; then
  echo "$(ts) ERROR sha256 mismatch for $FNAME remote=${RSHA:-?} local=${LSHA:-?}" >> "$LOG"
  exit 6
fi

# Retention: keep only the newest RETENTION files in DEST.
( cd "$DEST" && ls -t deploy_journal-*.sql.gz.enc 2>/dev/null | tail -n +$((RETENTION + 1)) | while IFS= read -r old; do
    rm -f -- "$old"
    echo "$(ts) pruned old $old" >> "$LOG"
  done )

COUNT=$(ls "$DEST"/deploy_journal-*.sql.gz.enc 2>/dev/null | wc -l)
echo "$(ts) OK file=$FNAME bytes=$(stat -c%s "$DEST_FILE") sha256=$LSHA kept=$COUNT dest=E:" >> "$LOG"
exit 0
