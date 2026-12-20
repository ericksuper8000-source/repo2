# Changelog

All notable changes to this project are documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/)
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- Route v2.3 (ADR-0020): Project 1 closes on the Compose stack; the Kubernetes/GitOps
  lab is deferred to a separate future project. Remaining phases: deep mastery &
  interview defense, professional-practices lab (resilience, load, incident response
  on the existing stack) and final portfolio/publication.
- Repository name aligned with GitLab: GitHub repo renamed `ci-cd-pipeline-labs` →
  `repo2` (GitHub redirects preserved); README badges/links updated.

## [1.2.0] - 2026-12-20

Production release: CD over SSH, hardening, observability and portfolio packaging.

### Added

- **CD over SSH** (`deploy` job in `.github/workflows/ci.yml`): push-only on `develop`
  and `v*` tags; SSH as `deploy` with a dedicated key, immutable short-SHA image tag,
  `docker compose pull app` + `up -d`, `/health` loop, journal record, rollback to the
  previous tag on failure. Proven by real auto-deploys and a practiced **rollback drill**
  (recovery 54.8 s, `docs/runbook-rollback.md`).
- **Hardening:** public HTTPS via a shared Caddy reverse proxy + free `sslip.io`
  hostname + Let's Encrypt (auto-renewal); persistence proof by container
  force-recreate; `json-file` log rotation `10m`×`3`; secrets inventory and rotation
  runbook (`docs/runbook-secrets.md`); nightly encrypted `pg_dump` with retention 7,
  a timed **restore drill** (3.6 s) and an automated off-site pull to the workstation
  (`docs/runbook-backups.md`).
- **Observability & alerting:** Uptime Kuma with a public status page; cAdvisor,
  node-exporter, Prometheus, Alertmanager, Grafana with two provisioned dashboards and
  a blackbox `/health` probe; four Prometheus alert rules (`Repo2AppDown`,
  `Repo2DiskHigh`, `Repo2CpuHigh`, `Repo2ContainerRestartLoop`) delivered by email
  (Gmail SMTP) with a completed alert drill (firing email 95 s, resolved email
  154.7 s); logs runbook (`docs/runbook-logs.md`).
- **Portfolio polish:** README v2 with architecture diagram, quickstart and operations;
  MIT `LICENSE`; this `CHANGELOG`; semantic tags and GitHub Releases; repository renamed
  to `ci-cd-pipeline-labs`; the `nuevo.py` practice file removed.
- Terraform adoption of the owned Hetzner VPS and an idempotent Ansible hardening
  playbook (deploy user, swap, SSH keys-only, fail2ban, UFW).

### Changed

- README rewritten for portfolio presentation (the previous status-style README was
  replaced).
- Grafana "Container starts in last 24h" restart-signal panel changed from an empty
  stat panel to a range `timeseries` panel.

### Removed

- `nuevo.py` — local practice file, previously kept as documented noise.

## [1.1.0] - 2026-12-18

- Multi-architecture images (`linux/amd64` + `linux/arm64`) built with Buildx + QEMU and
  pushed as one manifest list to the three registries; manifest verified with
  `docker manifest inspect`.
- `latest` published only on `v*` tags; per-commit short-SHA tags always published.
- `smoke-test` job: pull the published image and check `/health` on tags.

## [1.0.1] - 2026-12-18

- CI/CD v2 hardening: Trivy image scan (fail on fixable HIGH/CRITICAL), gitleaks
  secret scan over full history, Dependabot (pip, docker, actions), pre-commit hooks,
  pip cache, `permissions:`, `concurrency`, `timeout-minutes`.
- Dockerfile rewritten for the real app: digest-pinned base, non-root user, HEALTHCHECK,
  EXPOSE 8000, uvicorn command; Compose stack with PostgreSQL 16 and named volume.
- 45 tests + PostgreSQL service container in CI and a coverage gate (≥ 80 %).

## [1.0.0] - 2026-12-18

- Deploy Journal product (FastAPI + PostgreSQL + public timeline + `/health` + API
  endpoints protected by `X-API-Key`), CI pipeline on GitHub Actions and GitLab CI,
  container image published to Docker Hub, GHCR and GitLab Container Registry.

[Unreleased]: https://github.com/ericksuper8000-source/repo2/compare/v1.2.0...HEAD
[1.2.0]: https://github.com/ericksuper8000-source/repo2/releases/tag/v1.2.0
[1.1.0]: https://github.com/ericksuper8000-source/repo2/releases/tag/v1.1.0
[1.0.1]: https://github.com/ericksuper8000-source/repo2/releases/tag/v1.0.1
[1.0.0]: https://github.com/ericksuper8000-source/repo2/releases/tag/v1.0.0
