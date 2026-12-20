# Rollback Runbook — Repo2 (Deploy Journal)

> **Scope:** only the isolated Repo2 stack on the owned Hetzner server —
> `/opt/repo2`, Compose project `repo2`, bound to `127.0.0.1:8001`.
> **Never** apply these steps to production `caja-chica-bot` (`/opt/caja-chica-bot`).
> **Never** deploy `:latest` to the server: always pin the immutable 8-char commit SHA tag.
> Proven by drill: Stage 12 Session 3, 2026-12-20 — recovery in **54.8 s**
> (evidence: `screenshots/stage-12/session-3/01-rollback-drill.txt`, journal id 8).

When to use: the CD `deploy` job reports a failed healthcheck, or a manual
deploy leaves `/health` unhealthy. The automated job already rolls back on
its own (`.github/workflows/ci.yml`, `deploy` job); this runbook is the manual
equivalent when you run the deploy by hand or the job dies mid-way.

Run every command below **as the `deploy` user** inside `/opt/repo2`
(so `.env` keeps its `deploy:deploy` ownership and mode `600`).

## Step 1 — Identify the current (bad) tag and the previous good tag

```bash
cd /opt/repo2
grep '^IMAGE_TAG=' .env                                  # currently pinned (bad) tag
docker compose -p repo2 ps                              # app/db state
curl -fsS http://127.0.0.1:8001/health || echo "UNHEALTHY"   # expect failure right now
curl -fsS 'http://127.0.0.1:8001/api/deployments?limit=5'   # last `success` entry = previous good tag
```

The previous good tag (`PREV`) is the `version` of the most recent journal
entry with `status: success` whose tag is not the bad one. In the 2026-12-20
drill that was `b5feecd5` (journal id 7, `github-actions`).

## Step 2 — Restore the previous tag and redeploy it (measure the time)

Start a timer at the `sed` (`date +%s`), then:

```bash
PREV=<previous-good-8-char-sha>                         # from Step 1, e.g. b5feecd5
sed -i "s/^IMAGE_TAG=.*/IMAGE_TAG=${PREV}/" .env
docker compose -p repo2 pull app
docker compose -p repo2 up -d app
```

This is the same one-line change the deploy job makes and undoes: the server
never builds anything, it only pulls the pinned image and recreates `app`.
`postgres:16` (`repo2-db-1`) is not touched.

## Step 3 — Verify health, confirm production untouched, record in the journal

```bash
for i in $(seq 1 12); do
  curl -fsS --max-time 3 http://127.0.0.1:8001/health && break
  sleep 3
done
docker compose -p repo2 ps                              # repo2-app-1 healthy on ${PREV}
curl -fsS https://cajachicacr.com/health                # production caja-chica-bot still healthy (read-only check)

KEY=$(grep '^API_KEY=' .env | cut -d= -f2-)             # server-side only; never print it
curl -s -X POST -H "X-API-Key: ${KEY}" -H 'Content-Type: application/json' \
  -d "{\"version\":\"<bad-tag>\",\"environment_id\":2,\"status\":\"rollback\",\"message\":\"Rolled back to ${PREV} in <seconds>s after failed healthcheck\",\"deployed_by\":\"<you-or-github-actions>\"}" \
  http://127.0.0.1:8001/api/deployments
```

Record the recovery time (tag switch → first healthy `/health`) in the
journal message. Drill baseline (2026-12-20): healthcheck failure detected
at **38.6 s** (12 tries × 3 s, the deploy job's loop), fully recovered at
**54.8 s**.

## Notes

- **Pull failure vs health failure:** if `pull` fails (tag does not exist),
  restore `IMAGE_TAG=${PREV}` before running `up -d` — the deploy job does
  exactly this. If the image pulls but `/health` never answers, Steps 2–3
  above are the rollback.
- `docker compose up -d` succeeding is **not** the end of a rollback: the
  rollback is done only when `curl /health` returns
  `{"status":"ok","database":"ok"}`.
- If the rollback itself does not become healthy, stop: do not improvise on
  the production stack. Capture `docker compose -p repo2 ps` and
  `docker compose -p repo2 logs --tail=50 app`, and investigate from there.
- Related: `docs/stages/stage-12-deployment-cd-rollback.md` (Session 3 drill),
  ADR-0013 (release strategy), ADR-0015 (Deploy Journal).
