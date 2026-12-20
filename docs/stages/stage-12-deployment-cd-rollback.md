# Stage 12 — Deployment: immutable tag, CD over SSH, rollback

> **Phase:** Phase 12 — Deployment (route v2)
> **Estimated duration:** 2–3 sessions
> **Status:** ✅ **Core complete — Session 1 CD over SSH validated end-to-end
> (2026-12-19)** (run #179 `e50f0e8d` id 5, run #180 `ad354e14` id 6, plus run for
> `b5feecd5` id 7) **and Session 3 rollback drill practiced (2026-12-20): broken tag
> failed healthcheck, automatic-style rollback to `b5feecd5`, recovery in 54.8 s,
> journal id 8 (`rollback`)** — see runbook [`docs/runbook-rollback.md`](../runbook-rollback.md).
> Remaining item (`curl` public IP `/health`) arrives with HTTPS in Phase 13. Next:
> Stage 13 — hardening: Nginx, HTTPS, backups.
> **Prerequisites:** Stages 09–11 complete (Stage 10 and Stage 11 operational
> 2026-12-19). ADR-0013 (release strategy).

> **⚠️ Owned-server adaptation (2026-12-19):** `/opt/repo2` already hosts the isolated
> Compose project `repo2` (`docker-compose.yml`, `schema.sql`, `.env` 600 owned by
> `deploy`, bound only `127.0.0.1:8001`, currently image `ad354e14`, journal ids 1–6) and
> the non-root `deploy` SSH user exists (docker group, key-only). The CD job: SSH as
> `deploy` with a dedicated key → set `IMAGE_TAG` to the commit SHA tag →
> `docker compose -p repo2 pull app` + `up -d` → `curl /health` → rollback to the
> previous tag on failure (and records success/rollback in the journal). Secrets
> `DEPLOY_HOST`, `DEPLOY_USER`, `DEPLOY_SSH_KEY` already set in the GitHub repo. No
> change to 80/443 or production `caja-chica-bot`.

---

## Session 1 — CD over SSH implementation (2026-12-19, in progress)

Evidence: `screenshots/stage-12/session-1/01-cd-ssh-setup.txt`.

- **Server prep:** `ansible/site.yml` tag `repo2` → `/opt/repo2` owned by
  `deploy:deploy` recursively (`.env` stays 600); check `changed=1`, apply `changed=1`,
  run 2 `changed=0`; `deploy` can run `docker compose -p repo2 ps`.
- **Deploy key:** dedicated ed25519 `repo2-cd-github-actions`; public key authorized in
  `/home/deploy/.ssh/authorized_keys` (2 keys: personal + CD); SSH login tested.
- **Workflow:** new `deploy` job in `.github/workflows/ci.yml` — `needs: [docker,
  smoke-test]`, `if: always() && github.event_name == 'push' && needs.docker.result ==
  'success' && (needs['smoke-test'].result == 'success' || needs['smoke-test'].result ==
  'skipped')` (never PRs; runs on push to `develop` + release tags). Steps: install SSH
  key from `secrets.DEPLOY_SSH_KEY` + `ssh-keyscan secrets.DEPLOY_HOST` → `ssh
  deploy@host` runs the remote script: save `PREV`, write new short-SHA `IMAGE_TAG`,
  `pull app` (restore `PREV` if pull fails), `up -d`, health loop 12×3 s, journal record
  `success`/`rollback` (`deployed_by: github-actions`), rollback on failure + exit 1.
  YAML validated; remote script `bash -n` OK.
- **Secrets:** `DEPLOY_HOST`, `DEPLOY_USER`, `DEPLOY_SSH_KEY` created via API (HTTP 201;
  values never printed); existing secrets unchanged.
- **Simulated run** of the same remote script with the CD key and image `0b62cf5b`:
  `Deploy: 1a1f0c55 -> 0b62cf5b` → healthy → `Deploy OK: 0b62cf5b` → journal **id 4**
  (`deployed_by: github-actions`); production healthy.
- **First real automatic deploy (push to `develop`, 2026-12-19):** `e50f0e8` pushed →
  GitHub Actions run **#179** (`50533294869`, develop `e50f0e8d`) = **success**:
  `lint`, `test`, `security`, `docker`, **`deploy`** green; `smoke-test` skipped. The
  `deploy` job (SSH as `deploy`) set `/opt/repo2` `IMAGE_TAG=e50f0e8d` → `pull app` +
  `up -d` → health loop ok → journal **id 5** (`e50f0e8d`, prod, success, `deployed_by:
  github-actions`). Server verified: `repo2-app-1` healthy on `erickdev8/mi-app:e50f0e8d`,
  `repo2-db-1` healthy, `GET /health` ok, production `cajachicacr.com/health` healthy.
  Evidence: `screenshots/stage-12/session-1/02-first-auto-deploy.txt`.
- **Second automatic deploy (repeatability, end of day):** traceability push `ad354e1` →
  run **#180** (`50534075516`, develop `ad354e14`) = **success** (lint/test/security/
  docker/**deploy**; smoke-test skipped) → `/opt/repo2` `IMAGE_TAG=ad354e14`, `repo2-app-1`
  healthy, journal **id 6** (`ad354e14`, prod, success, `deployed_by: github-actions`);
  production healthy. Confirms every push to `develop` auto-deploys its own image tag.
- **Pending at Session 1 close:** rollback drill + runbook (Session 3, completed
  2026-12-20 — see below); `curl` public IP health arrives in Phase 13 (HTTPS).

---

## Session 3 — Rollback drill + runbook (2026-12-20, executed by the AI agent at the student's explicit request)

Evidence: `screenshots/stage-12/session-3/01-rollback-drill.txt`.
Runbook: [`docs/runbook-rollback.md`](../runbook-rollback.md).

- **Broken artifact:** a **local-only** image `erickdev8/mi-app:brokendrill1`
  (`FROM erickdev8/mi-app:b5feecd5` + `CMD ["sleep", "infinity"]`) built on the
  server and **never pushed to any registry** — the stack's own image with a
  process that never answers on port 8000.
- **Execution (as `deploy` in `/opt/repo2`, mirroring the deploy job's
  health-fail branch in `.github/workflows/ci.yml`):** `IMAGE_TAG`
  `b5feecd5` → `brokendrill1` at 14:27:41 UTC → `docker compose -p repo2 up -d app`
  → health loop (12 tries × 3 s, same as the job) → **healthcheck failure
  detected after 38.6 s** → restore `IMAGE_TAG=b5feecd5` → `pull app` +
  `up -d` → `/health` ok on the 2nd recovery attempt → **total recovery time
  54.8 s** (tag switch → first healthy `/health`).
- **Journal:** entry **id 8** recorded (`version: brokendrill1`,
  `status: rollback`, `environment_id: 2`, `deployed_by: rollback-drill`,
  message includes the measured 54.8 s). Prior entry id 7 is the `b5feecd5`
  success auto-deploy from its 2026-12-19 push (`github-actions`).
- **Final state verified:** `/opt/repo2` `IMAGE_TAG=b5feecd5` (`.env` still
  `deploy:deploy` 600), `repo2-app-1` + `repo2-db-1` healthy,
  `GET /health` → `{"status":"ok","database":"ok"}`, production
  `caja-chica-bot` healthy (7 containers total), broken image deleted locally.
- **Documented deviations from the real deploy job:** (1) no registry `pull`
  for the broken tag — the image existed only locally, so `up -d` used it
  directly (the pull-failure branch is a different code path, covered by the
  runbook notes); (2) the recovery wait looped until `/health` was really ok
  instead of the job's fixed `sleep 5`; (3) the journal entry was recorded
  after verified recovery so it carries the measured time, with
  `deployed_by: rollback-drill` (executed manually over SSH, like the
  Session 1 simulated deploy, not by a GitHub Actions run).
- **Reboot drill:** not repeated — already proven in the Stage 11 close-out
  reboot window on this same shared server (2026-12-19, all 7 containers
  back/healthy); rebooting the production host again for Repo2 alone was not
  justified.

---

## Objective

Make the pipeline deliver to the server with a **verified, immutable artifact**, a
post-deploy healthcheck, and a **practiced rollback** — never by hand, never `:latest`.

## Scenario (real world)

*"Push a change. We want it on the server in minutes. And if it breaks, we want the
previous version back while you investigate — not after."*

## Concepts (why first)

- **Immutable tag:** the server pins the commit SHA tag. `:latest` is a pointer that
  moves without evidence; the SHA tag is what was tested and what can be rolled back.
- **Compose on the server, build in CI:** the server clones only the compose file and
  pulls the image — the server never compiles anything.
- **Scoped deploy key:** a dedicated SSH key, read-only, limited to this repository.
  If it leaks, it can only read one repo, never push code or touch other machines.
- **Post-deploy healthcheck:** deploy is not "done" when `up -d` returns; it is done
  when `curl /health` answers. The pipeline verifies what the user will hit.
- **Rollback:** redeploy the previous tag. Because deploys are one-line, rollback is
  one-line — but it must be *practiced* (drill with measured time).

## Checklist

### Session 1 — First deployment

- [x] Dedicated deploy key generated (`repo2-cd-github-actions`); public key authorized
      on server `deploy` user (owned-server adaptation: the key SSHes to the server, so
      it lives as GitHub Actions secret `DEPLOY_SSH_KEY` + `DEPLOY_HOST`/`DEPLOY_USER`)
- [x] Server holds the compose file in `/opt/repo2` (owned-server adaptation: already
      isolated; CD does not re-clone it)
- [x] `.env` on the server (chmod 600, owner `deploy`); secrets never in Git
- [x] Compose pins the immutable SHA tag (`IMAGE_TAG`)
- [x] `docker compose pull && up -d` → `curl /health` → 200 (simulated remote script
      2026-12-19: `0b62cf5b` healthy, journal id 4)

### Session 2 — CD over SSH

- [x] CD job in GitHub Actions (`deploy` in `.github/workflows/ci.yml`): SSH → pull →
      up -d → curl `/health` → rollback + journal record; runs on push to `develop` and
      on tags (not PRs) — **ran green in run #179 (2026-12-19)**
- [x] Deploy key + server host/user as CI secrets (`DEPLOY_HOST`, `DEPLOY_USER`,
      `DEPLOY_SSH_KEY` — created via API 2026-12-19, values never printed)
- [x] A real change deployed end-to-end via `git push`: run #179 (e50f0e8d) → deploy job
      success → journal id 5 (`github-actions`) — evidence
      `screenshots/stage-12/session-1/02-first-auto-deploy.txt`

### Session 3 — Rollback & reboot drills

- [x] **Rollback drill:** deliberately broken local tag `brokendrill1` → healthcheck
      failed (38.6 s) → previous tag `b5feecd5` redeployed → `/health` 200;
      **total recovery 54.8 s** (2026-12-20, journal id 8 `rollback`)
- [x] Write the rollback runbook (3 steps, exact commands) —
      [`docs/runbook-rollback.md`](../runbook-rollback.md)
- [x] **Reboot drill:** restart the server → app + db come back (`restart: always`) —
      done in Stage 11 close-out 2026-12-19, not repeated on the shared production host

### Close-out

- [ ] Mentor Questions answered; evidence; session log; execution-plan updated
- [ ] Memory folder synced to `C:\Repo2`

---

## Mentor Questions

1. Why does production never consume `:latest`?
2. What can a leaked deploy key do — and not do?
3. Why is `docker compose up -d` not the end of a deploy?
4. What makes rollback safe? How fast is yours (measured)?
5. Why does the server clone only the compose file?

## Report (student fills after the session)

### What I did

### How it works / why

### Commands I used

| Command | Why I used it |
|---|---|
| `docker compose pull && docker compose up -d` | Deploy the pinned tag |
| `curl <ip>/health` | Verify the deploy |
| `git log --oneline -3` | Identify the previous tag for rollback |

### Problems encountered

| Problem | Investigation | Solution |
|---|---|---|
| … | … | … |

### Lessons learned / self-explanation

> In your own words: the difference between "container started" and "service healthy",
> and why rollback is a drill, not a hope.

### Evidence

- [x] First deploy: `curl /health` → 200
- [x] CD job green from a real `git push`
- [x] Rollback drill timings + runbook — 54.8 s, journal id 8, `docs/runbook-rollback.md`
- [x] Reboot drill evidence — Stage 11 close-out (`screenshots/stage-11/session-2/02-ufw-and-reboot.txt`)
- [x] Session log + execution plan updated; memory folder synced (2026-12-20, hashes verified)

> 🚀 **Next:** Stage 13 — Hardening: Nginx, HTTPS, backups.
