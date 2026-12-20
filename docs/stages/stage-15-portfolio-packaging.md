# Stage 15 — Portfolio & Interview Packaging

> **Phase:** Phase 15 — Portfolio v1 (route v2.3)
> **Estimated duration:** 2–3 sessions
> **Status:** ✅ **Complete — Portfolio v1 (2026-12-20)** — **Session 1 (README v2 &
> repository polish)** and **Session 2 (curation, ADR-0014)** done. **Session 3
> (evidence/demo/rehearsal) was re-scoped by [ADR-0020](../adr/0020-project-1-closure-compose-and-future-k8s-project.md):**
> real evidence & final architecture/video → **Phase 19** (Final Portfolio,
> Publication); interview rehearsal → **Phase 17** (Deep Mastery & Interview
> Defense); professional practices evidence → **Phase 18** (Professional Practices
> Lab). The Kubernetes/GitOps lab moved to a future separate project (Project 2).
> Repo renamed `repo2` on GitHub (aligned with GitLab; was `ci-cd-pipeline-labs`); release **v1.2.0** with GitHub Releases for all
> four tags; internal AI/planning docs moved out of the public repo; gitleaks clean
> (419 commits, 0 leaks); GitLab stays a private backup/validation mirror. Evidence:
> GitHub Releases page, tagged commit `b5277e0`, CI runs 50663935754 (develop) +
> 50664638522 (tag v1.2.0), `screenshots/stage-15/session-2/01-gitleaks-full-history.txt`.
> **Prerequisites:** Stages 09–14 complete. ADR-0014 (public curation), ADR-0020
> (Project 1 closure / route v2.3).

---

## Objective

Turn the project into a **public, curated, demo-able story** that a stranger
understands in 5 minutes — and that the student can defend line by line.

## Scenario (real world)

A recruiter opens your GitHub profile with 30 other candidates. You have one minute
of their attention before they decide whether to invite you to a technical interview.

## Concepts (why first)

- **Curation (ADR-0014):** the public repo shows the product, not the kitchen. ADRs and
  stage reports stay public (they are the story); the AI session diary and operating
  manuals move to a private place.
- **The README is the demo:** one-liner, mermaid architecture diagram, stack, quickstart,
  operations runbook, live URL, CI badges. A stranger must be able to run it.
- **Evidence over claims:** screenshots/GIF/video of the real system (pipeline green,
  terraform plan, HTTPS, dashboards, alert received, restore drill).
- **Releases & tags:** semantic versions + GitHub Releases give the "product" signal;
  `CHANGELOG.md` tells the story over time.
- **The defense:** every "why" already exists in the ADRs (0001–0014) and the learning
  roadmap. The rehearsal is connecting them in one flow.

## Checklist

### Session 1 — Public README v2 & repository polish (2026-12-20, COMPLETE)

- [x] README v2 — rewritten in English as a portfolio front page: one-liner; CI
      Pipeline badge (`ci.yml?branch=master`), Release badge and MIT licence badge;
      **mermaid architecture diagram** (pipeline → 3 registries → VPS with Caddy/TLS,
      app, PostgreSQL, observability, backups/off-site, email alerts); stack table;
      **quickstart** (clone, `.env`, local placeholder for the Alertmanager secret
      file, `docker compose up -d --build`, `curl /health`, timeline + `/docs`,
      observability UIs; venv + `pytest -q`; PostgreSQL tests in CI); "ship a change"
      pipeline walkthrough; **operations table** linking all four runbooks +
      monitoring README; repository layout; documentation links; project status;
      license. **Live demo links published with real URLs by student decision**
      (app `https://repo2.<server-ip>.sslip.io/`, `/docs`, `/health`, public status
      page `https://status.repo2.<server-ip>.sslip.io/status/repo2`).
- [x] `LICENSE` (MIT, © 2026 Erick Perez) + `CHANGELOG.md` (Keep a Changelog +
      SemVer): v1.0.0 (2026-12-18 Deploy Journal first release), v1.0.1 (CI/CD v2
      hardening), v1.1.0 (multi-arch images), v1.2.0 (2026-12-20 production delivery:
      CD over SSH + rollback, hardening, observability + alerts, portfolio).
- [x] Git tags + **GitHub Releases for each tag** — annotated tags `v1.0.0`,
      `v1.0.1`, `v1.1.0` already in both remotes; new annotated tag **`v1.2.0`** on
      `master` (`b5277e0`) pushed to github + gitlab; GitHub Releases created for all
      four (v1.2.0 = latest). Tag pipeline run **50664638522 = success** incl.
      `smoke-test` (`latest` republished to 3 registries) → deploy journal id 18.
- [x] Remove `nuevo.py`; rename repo — `nuevo.py` deleted in `b5277e0`; GitHub repo
      renamed via API (`ericksuper8000-source/proyecto1` → `ci-cd-pipeline-labs`, then
      aligned with the GitLab project name as **`repo2`** on 2026-12-20 by student
      decision; GitHub redirects preserved), `git remote` URL +
      `docs/environment.md`/`AGENTS.md` updated; GitLab mirror decision resolved in
      Session 2 per ADR-0014 (private backup/validation mirror).

### Session 2 — Curation (ADR-0014) (2026-12-20, COMPLETE)

- [x] Move internal docs out of the public repo — removed from the public git tree with
      `git rm` (the memory folder on `E:` is the working copy; copies verified
      hash-identical before removal): `AGENTS.md` (mentor operating manual),
      `docs/session-log.md` (daily diary), `docs/mentor-constitution.md`,
      `docs/delivery-story.md` (internal delivery-story notes), `docs/execution-plan.md`
      (status/planning), `docs/environment.md` (local environment reference),
      `docs/learning-roadmap.md` (competency map), `docs/project-specification.md`
      (learning project spec), `INSTRUCCIONES SESION DIARIA - IA.txt` (session
      instructions). **Kept public:** README v2, LICENSE, CHANGELOG, `docs/adr/`,
      `docs/stages/`, `docs/runbook-*.md`, `monitoring/README.md`, `scripts/README.md`,
      code/tests/Dockerfile/CI, `infra/`, `ansible/`, `monitoring/`, `screenshots/`.
      `docs/stages/README.md` notes that internal docs live outside the public mirror.
      Git history is **not** rewritten (ADR-0014: optional stretch; the old content is
      process noise, not secrets — gitleaks clean).
- [x] Resolve the GitLab decision — **GitLab stays a private backup/validation
      mirror** (confirmed private: GitLab API returns 404 unauthenticated; no API token
      available in this environment to flip visibility programmatically). The public
      curated portfolio lives on **GitHub** (`ericksuper8000-source/repo2`);
      no doc claims a public GitLab mirror (README v2 lists GitLab CI as validation
      mirror and GitLab Registry as the third image registry). Making GitLab public
      later is an optional manual step in GitLab → Settings → General → Visibility
      once its content is curated the same way. Recorded in session log + ADR-0014
      addendum.
- [x] Verify no secrets/keys in history (gitleaks clean) — **gitleaks 8.30.1** (same
      version as CI): `gitleaks git C:\Repo2 --no-banner --redact --exit-code 1` →
      exit 0, **419 commits scanned, ~1.40 MB, no leaks found**; evidence
      `screenshots/stage-15/session-2/01-gitleaks-full-history.txt`. The CI `security`
      job also scans the full history on every push (green on all runs above).

### Session 3 — Evidence, demo, rehearsal → RE-SCOPED (ADR-0020, 2026-12-20)

> **Not lost — moved.** This session's items now live in the final phases of route
> v2.3 (ADR-0020):
>
> - Real screenshots/GIF/video (pipeline green, registries, `terraform plan`, HTTPS,
>   Grafana dashboards, alert received, restore drill) + any practices-lab evidence
>   → **Phase 19 — Final Portfolio, Publication & Interview Readiness**
> - Final architecture diagram + 5-minute walkthrough video → **Phase 19**
> - Interview rehearsal (walk the repo phase by phase; every ADR question and
>   competency; mentor rival pass) → **Phase 17 — Deep Mastery & Interview Defense**
>   and the final rival pass in **Phase 19**
> - Resilience/load/failure evidence → **Phase 18 — Professional Practices Lab**
> - Kubernetes/GitOps lab (was scheduled as Phase 16) → **removed from Project 1**;
>   future separate **Project 2** (charter kept in internal memory
>   `future-project-2/`)

### Close-out (Portfolio v1 — 2026-12-20)

- [x] Execution plan (internal) updated: Phase 15 complete as Portfolio v1
- [x] Memory folder synchronized (internal working docs; public mirror curated)
- [→] Final portfolio review with the mentor (rival pass) — moved to **Phase 19**
      (ADR-0020)

---

## Mentor Questions

1. What should a stranger understand from your repo in the first minute?
2. Why do the internal AI docs leave the public repo (ADR-0014)?
3. What is the difference between a screenshot and evidence?
4. Defend: why three registries? why Terraform? why PostgreSQL? why rollback by tag?
5. What is the one sentence that describes the whole project?

## Report (student fills after the session)

### What I did

### How it works / why

### Lessons learned / self-explanation

> In your own words: what changed between the first commit and today, in one paragraph
> — that paragraph is your interview opening.

### Evidence

- [x] Public README v2 live on GitHub (`ericksuper8000-source/repo2`)
- [x] Releases + tags + LICENSE + CHANGELOG (v1.0.0, v1.0.1, v1.1.0, v1.2.0; MIT)
- [→] Demo video link — **moved to Phase 19** (after professional practices)
- [x] gitleaks clean report (`screenshots/stage-15/session-2/01-gitleaks-full-history.txt`)
- [x] Session log + execution plan updated; memory folder synced

> 🚀 **Portfolio v1 complete.** Route v2.3 (ADR-0020) next: **Phase 17 — Deep Mastery
> & Interview Defense → Phase 18 — Professional Practices Lab → Phase 19 — Final
> Portfolio, Publication & Interview Readiness.** Project 1 ends after Phase 19.
