# Secrets & Rotation Runbook — Repo2 / owned Hetzner server

> Scope: every credential this project uses, where it lives, what it can do,
> and how to rotate it. **Values never appear in this repo, in logs, or in chat.**
> This file names secrets and their scopes only. Related hardening evidence:
> Stage 13 Session 2 (2026-12-20) — server `.env` verified `deploy:deploy` 600,
> no secret files tracked by git (`git ls-files` clean), gitleaks scans the full
> history in CI (ADR-0013). Rollback procedures: [`runbook-rollback.md`](runbook-rollback.md).

## General rules

- Real `.env` files are gitignored (`.env`, `.env.*` except `.env.example`);
  `*.key`/`*.pem`, Terraform state and Docker volumes are never committed.
- `.env.example` contains only non-secret local defaults (`deploy`/`change-me`).
- Generate secrets on the machine that will use them; paste them only into the
  target secret store (server `.env` 600, GitHub repo secrets, password manager).
  Never echo a value into a terminal log, CI output, or a commit.
- **If a secret leaks: rotate first, clean up second.** Revoke/replace the exposed
  credential, then check history (`gitleaks`, CI `security` job) before assuming
  the repo is clean. Rewriting published history is a coordination decision.

## Inventory (names and scopes only — never values)

| # | Secret (name only) | Lives where | Scope — what it CAN do |
|---|---|---|---|
| 1 | Journal `API_KEY` | Server `/opt/repo2/.env` (600, `deploy`) | Only `POST /api/deployments` (`X-API-Key`). Cannot read (GETs are public), cannot touch the server. |
| 2 | PostgreSQL `POSTGRES_USER/PASSWORD/DB` | Server `/opt/repo2/.env`; initialized into the `repo2_postgres_data` volume on first boot | Authenticate to Repo2's PostgreSQL on the internal Docker network only. No published port. |
| 3 | Deploy SSH key `repo2-cd-github-actions` (`DEPLOY_SSH_KEY`, plus `DEPLOY_HOST`/`DEPLOY_USER` vars) | GitHub repo secrets; public key in server `deploy` `authorized_keys` | SSH as `deploy` (docker group) — can pull/up Repo2 via Compose and read its `.env` (the CD job does both). Powerful on the host: treat as highly sensitive. `deploy` has no sudo and no password login. |
| 4 | Personal SSH key (`id_ed25519`) | Workstation `~/.ssh/`; public key on server for `root` (and `deploy`, via Ansible) | Full server administration (root, key-only; root login is `prohibit-password`). |
| 5 | Docker Hub PAT (`DOCKER_TOKEN`, user in `DOCKER_USERNAME`) | GitHub repo secrets | Publish `erickdev8/mi-app` images (write to that repo per ADR-0013). |
| 6 | GitLab registry token (`GITLAB_TOKEN`) | GitHub repo secrets | Push the image to `registry.gitlab.com/ericksuper80-group/repo2` (`write_registry`). |
| 7 | `GITHUB_TOKEN` (automatic) | Provided by GitHub Actions per run; the `docker` job requests `packages: write` | Push to GHCR for that run only; expires with the run. Nothing to rotate manually. |
| 8 | Hetzner API token (`TF_VAR_hcloud_token`) | Local workstation `C:\Repo2\.env` (gitignored) only | **Read-only** (verified: reads HTTP 200, writes rejected 403). Terraform in `infra/` can `plan`/`import` but cannot modify or destroy (`prevent_destroy` too). |
| 9 | GitLab SSH key (`id_ed25519_gitlab`) + GitHub HTTPS credential | Workstation `~/.ssh/` / credential manager | Push code to the `gitlab`/`github` remotes. The HTTPS token for GitHub is managed by the OS credential helper. |
| 10 | Alert email `SMTP_PASSWORD` (Google **app password**, 16 chars) | Server `/opt/repo2/.env` (600) **and** `/opt/repo2/monitoring/alertmanager/smtp_password` (`deploy:nogroup`, 640, mounted read-only into Alertmanager); workstation gitignored `C:\Repo2\.env`. Gitignored (`monitoring/alertmanager/smtp_password`). | Send email as `ericksuper80@gmail.com` through Gmail SMTP (only the Alertmanager receiver uses it). Cannot read the mailbox or change the Google account; revocable in Google Account → Security → App passwords. |
| 11 | Grafana admin `GRAFANA_ADMIN_PASSWORD` + Uptime Kuma admin `KUMA_ADMIN_PASSWORD` | Server `/opt/repo2/.env` (600); workstation gitignored `.env` | Local admin logins of Grafana (loopback `3000`) and Uptime Kuma (loopback `8002`; the status page itself is public). |

## Rotation procedures

### 1. Journal `API_KEY`

1. On the server, generate a new value **inside** the server shell (never through
   chat/logs) and replace the `API_KEY=` line of `/opt/repo2/.env` as `deploy`
   (keep owner `deploy`, mode `600`).
2. Verify: `POST /api/deployments` with the new key → 201/recorded; without a key → 401.
3. Nothing else to update: the CD job reads the key from the server `.env` at
   deploy time, so the next deploy uses the new value automatically.
   (Local dev uses its own key from the local `.env`.)

### 2. PostgreSQL password

⚠️ Changing only `.env` is **not** enough: the password is baked into the data
volume at first initialization; the app would then fail to authenticate.

1. `ALTER ROLE` the user **inside** PostgreSQL (via `docker compose -p repo2 exec db psql`, as `deploy`)
   with the new password, entered interactively (not via shell history).
2. Update `POSTGRES_PASSWORD` in `/opt/repo2/.env` (server compose derives
   `DATABASE_URL` from these variables).
3. Recreate only `app` (`docker compose -p repo2 up -d app`) and verify `/health`.
4. Never delete/recreate the `repo2_postgres_data` volume to "rotate" — that destroys the journal.

### 3. Deploy SSH key (GitHub Actions CD)

1. Generate a new ed25519 key pair on the workstation; **append** the new public
   key to server `deploy` `authorized_keys` — ⚠️ never re-run the Ansible `user`
   tag blindly first: its `authorized_key` task is `exclusive: true` with only the
   personal key in `ansible/files/`, which would remove the CD key and break CD.
   Either add the CD public key to that file/playbook or re-append it after any
   `user`-tag run (and test CD on the next push).
2. Replace GitHub secret `DEPLOY_SSH_KEY` with the new private key.
3. Test: manual SSH login as `deploy` with the new key; then the next push's
   `deploy` job green.
4. Remove the old public key line from `authorized_keys`.

### 4. Personal SSH keys

Server (root/deploy): generate new pair, append public key, test login, remove old
line. GitLab: add new public key at gitlab.com → Preferences → SSH Keys, test
`ssh -T git@gitlab.com`, remove the old key. GitHub HTTPS: re-authenticate the
credential helper (`gh auth` / credential manager) with a fresh token; old tokens
are revoked in the GitHub token settings.

### 5. Registry tokens (Docker Hub PAT, GitLab token)

1. Create the replacement token with the **same minimal scope** (Docker Hub: PAT
   scoped to `erickdev8/mi-app`; GitLab: `write_registry` on the repo2 project).
2. Replace the GitHub repo secret (`DOCKER_TOKEN` / `GITLAB_TOKEN`).
3. Verify on the next workflow run that must publish (push to `develop` or a
   `v*` tag): `docker` job green and the manifest inspectable in all 3 registries.
4. Revoke the old token at the provider **after** the successful publish.

### 6. Alert email app password (`SMTP_PASSWORD`)

1. Google Account → Security → App passwords: create a new one (name e.g. `Repo2
   Alertas`), copy the 16 characters (spaces optional).
2. Put it in the workstation gitignored `.env` as `SMTP_PASSWORD=<16 chars>` and in
   the server `/opt/repo2/.env` (as `deploy`; never printed). Update the secret file
   the container reads: `grep '^SMTP_PASSWORD=' /opt/repo2/.env | cut -d= -f2- |
   tr -d '[:space:]' > /opt/repo2/monitoring/alertmanager/smtp_password`, keep
   `chown deploy:nogroup` / `chmod 640` (Alertmanager runs as `nobody`).
3. Verify: `amtool alert add ...` test alert → notification metric
   `alertmanager_notifications_total{integration="email"}` increments and the mail
   arrives; or `POST /-/reload` not needed (password is read at send time).
4. Revoke the old app password in the same Google page.

### 7. Hetzner API token (read-only)

1. In the Hetzner console (project `caja-chica-bot`) create a new **Read-only**
   token; put it in the local workstation `C:\Repo2\.env` as `TF_VAR_hcloud_token`.
2. Verify: `terraform -chdir=infra plan` → `No changes` (reads only).
3. Revoke the old token in the console. Never copy this token to the server.

## Verification checklist after any rotation

- [ ] `GET /health` returns `{"status":"ok","database":"ok"}` (local and public HTTPS)
- [ ] `POST /api/deployments` without key → 401; with the (new) key read from the server `.env` → 201
- [ ] SSH login with the intended key(s) works; old key no longer accepted (when revoked)
- [ ] `git status` clean of secret files; `screenshots`/evidence contain no values or IPs
- [ ] Next CI run green (especially `security` — gitleaks — and `deploy` after key changes)
