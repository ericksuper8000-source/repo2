# Stages

## Index & Evidence Rules

**Project:** CI/CD Pipeline Labs

---

## Index

| Stage | Title | Phase | Status |
|---|---|---|---|
| 08 | [SSH & Remote Connections](stage-08-ssh-remote-connection.md) | 8 | ✅ Complete (2026-08-25) |
| 09 | [Deploy Journal: product, FastAPI, PostgreSQL & CI/CD v2](stage-09-deploy-journal.md) | 9 | ✅ Complete (2026-12-18 — Sessions 1–8; demo loop recorded as deployment id 2) |
| 10 | [VPS Provisioning with Terraform + cloud-init](stage-10-vps-provisioning.md) | 10 | ✅ Complete (operational, 2026-12-19) — owned Hetzner adopted in Terraform; Repo2 isolated stack deployed/redeployed in `/opt/repo2` (`1a1f0c55`, `127.0.0.1:8001`) |
| 11 | [Linux Administration + Ansible](stage-11-linux-admin-ansible.md) | 11 | ✅ Complete (operational scope, 2026-12-19) — baseline + Ansible hardening (deploy user, swap, SSH keys-only, fail2ban, UFW) + reboot window; Mentor Questions deferred |
| 12 | [Deployment: immutable tag, CD, rollback](stage-12-deployment-cd-rollback.md) | 12 | ✅ Complete (core, 2026-12-20) — CD over SSH validated (runs #179/#180+; journal ids 5–7, 9–11); rollback drill 54.8 s (id 8); runbook `runbook-rollback.md` |
| 13 | [Hardening: Nginx, HTTPS, backups](stage-13-hardening-https-backups.md) | 13 | ✅ Complete (operational scope, 2026-12-20) — HTTPS via shared Caddy + sslip.io/Let's Encrypt; persistence/logs/secrets; nightly encrypted backups + restore drill 3.6 s; off-site copy automated (Scheduled Task → workstation E:, sha256-verified; cloud R2/Drive optional) |
| 14 | [Observability & Alerting](stage-14-observability-alerting.md) | 14 | ✅ Complete (2026-12-20) — Sessions 1–4: Uptime Kuma + public status page; metrics stack + 2 Grafana dashboards; 4 alert rules + blackbox probe + email alerts (Telegram swapped by decision) + alert drill (+95 s firing email); `runbook-logs.md`; Loki deferred; screenshots |
| 15 | [Portfolio & Interview Packaging](stage-15-portfolio-packaging.md) | 15 | ✅ Complete — Portfolio v1 (2026-12-20): Sessions 1–2 done (README v2, MIT LICENSE, CHANGELOG, tags + GitHub Releases v1.0.0–v1.2.0, repo renamed `repo2` — aligned with GitLab, was `ci-cd-pipeline-labs` —, curation ADR-0014); Session 3 evidence/video/rehearsal re-scoped into Phases 17–19 (ADR-0020) |

> **Route v2.1 (2026-10-29):** product-first (ADR-0015/0016) — Stage 09 builds the
> product (Deploy Journal) before any infrastructure; Stage 10 provisions the server
> sized from that product. **Route v2.2 (2026-12-16, ADR-0019)** had added a
> post-core Kubernetes/GitOps lab after Stage 15. **Route v2.3 (2026-12-20,
> ADR-0020):** the Kubernetes/GitOps lab is removed from this project and deferred
> to a separate future project (Project 2); Project 1 closes on the Compose stack —
> after Portfolio v1 its final phases are Deep Mastery & Interview Defense,
> Professional Practices Lab (resilience/load/incident response on the existing
> stack) and Final Portfolio & Publication. Stage documents are kept in sync with
> the project's internal execution plan (working copy kept outside this public
> repository).
>
> **Public repository note (curation, ADR-0014 — 2026-12-20):** the internal working
> documents (execution plan, session log, mentor manual, environment notes, learning
> roadmap, project specification and delivery story) are kept outside this public
> repository in the student's memory folder. ADRs, stage reports, runbooks and
> monitoring docs stay public as the engineering record; historical references to
> internal files inside old stage reports point to that private working copy.

---

## Evidence Rules

Every stage produces **evidence** — proof that the work happened and can be reproduced.

### Screenshots

- One folder per stage: `screenshots/stage-08/`, `screenshots/stage-09/`, …
- Name files descriptively: `01-ssh-connect.png`, `02-keygen-output.png`, …
- Capture what matters (commands + output), not the whole screen.

### Command logs

- Save meaningful command output as text files under `screenshots/stage-NN/` when a
  screenshot is not practical.

### Reproducibility

- Another person must be able to follow the stage document and get the same result.
- Include every command with a one-line "why".

---

## Definition of Done (applies to every stage)

A stage is complete when **all** are true:

- [ ] All checklist items in the stage document are ticked.
- [ ] The **Report** section at the bottom of the stage is filled by the student.
- [ ] Evidence exists in `screenshots/stage-NN/`.
- [ ] ADR written if a meaningful decision was made.
- [ ] `session-log.md` has a new entry.
- [ ] `execution-plan.md` checkboxes + Current Status updated.
- [ ] Memory folder synced to `C:\Repo2`, committed and pushed to **both** GitHub and GitLab.
- [ ] The student can explain the stage back to the mentor (mentor validation passed).

---

## Stage Template

Every stage file follows `_template.md`. The template guarantees consistency, which makes
the repository easy to read for an interviewer and easy to resume for an AI.
