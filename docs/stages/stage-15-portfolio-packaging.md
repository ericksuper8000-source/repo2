# Stage 15 — Portfolio & Interview Packaging

> **Phase:** Phase 15 — Portfolio (route v2.2)
> **Estimated duration:** 2–3 sessions
> **Status:** 🔄 In progress — **Session 1 (README v2 & repository polish) complete
> 2026-12-20**; Sessions 2–3 (curation; evidence/video/rehearsal) pending.
> Repo renamed to `ci-cd-pipeline-labs`; release **v1.2.0** published with GitHub
> Releases for all four tags. Evidence: GitHub Releases page, tagged commit
> `b5277e0`, CI runs 50663935754 (develop) + 50664638522 (tag v1.2.0).
> **Prerequisites:** Stages 09–14 complete. ADR-0014 (public curation).
> The Kubernetes/GitOps lab (ADR-0019) is **Phase 16**, after this portfolio v1;
> its evidence folds into a final portfolio update there.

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
- [x] Remove `nuevo.py`; rename repo to `ci-cd-pipeline-labs` — `nuevo.py` deleted in
      `b5277e0`; GitHub repo renamed via API (`ericksuper8000-source/proyecto1` →
      `ericksuper8000-source/ci-cd-pipeline-labs`, GitHub redirects preserved),
      `git remote` URL + `docs/environment.md`/`AGENTS.md` updated; GitLab mirror
      decision deferred to Session 2 per ADR-0014.

### Session 2 — Curation (ADR-0014)

- [ ] Move internal docs out of the public repo: `AGENTS.md`, `session-log.md`,
      `mentor-constitution.md`, session instructions, internal delivery-story notes
      (private repo or excluded folder)
- [ ] Resolve the GitLab decision: public curated mirror (recommended) or stop calling
      it public — record in session log
- [ ] Verify no secrets/keys in history (gitleaks clean) — evidence

### Session 3 — Evidence, demo, rehearsal

- [ ] Real screenshots/GIF/video: pipeline green, registries, `terraform plan`, HTTPS
      padlock, Grafana dashboards, alert received, restore drill
- [ ] Final architecture diagram + 5-minute walkthrough video (Loom-style, free)
- [ ] Interview rehearsal: walk the repo phase by phase; answer every ADR question and
      every learning-roadmap competency; mentor rival pass
- [ ] Kubernetes stretch scheduled as Phase 16 (ADR-0019): Minikube multi-node
      → Hetzner k3s lab with timed failure drills; evidence lands in the final
      portfolio update at Phase 16 close-out

### Close-out

- [ ] Final portfolio review with the mentor (rival pass)
- [ ] Execution plan Phase 15 checkboxes + Current Status updated
- [ ] Memory folder synced to `C:\Repo2`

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

- [ ] Public README v2 live on GitHub
- [ ] Releases + tags + LICENSE + CHANGELOG
- [ ] Demo video link
- [ ] gitleaks clean report
- [ ] Session log + execution plan updated; memory folder synced

> 🏁 **Project complete.** The portfolio is a curated repo, a live demo, and a student
> who can defend every decision.
