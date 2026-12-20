# ADR-0020 — Re-scope route v2.3: Project 1 closes on the Compose stack; Kubernetes/GitOps moves to a future separate project

**Status:** Accepted
**Date:** 2026-12-20
**Context:** Phase 15 (Portfolio v1) Sessions 1–2 complete; before starting Phase 16
(Kubernetes/GitOps lab, ADR-0019) the student asked the mentor to challenge whether
adding Kubernetes, Helm, ArgoCD and ApplicationSets to this project was relevant or
over-engineering, and whether it would be better to consolidate what already exists
first and keep those technologies for a separate project later. Complements ADR-0014
(public curation), ADR-0016 (product-first) and supersedes the placement of ADR-0019.

---

## Decision

1. **Project 1 (CI/CD Pipeline Labs — Deploy Journal) closes on the Docker Compose
   production path.** Phases 0–14 are complete; Portfolio v1 (Phase 15 Sessions 1–2:
   README v2, MIT licence, CHANGELOG, releases, curation) is published. The
   Kubernetes/Helm/ArgoCD/ApplicationSet/k3s lab (Phase 16 of route v2.2) is
   **removed from Project 1's scope**; it becomes a **separate future project
   (Project 2 — Kubernetes & GitOps Lab)** with its own repository.
2. **Route v2.3 — final phases of Project 1:**
   - **Phase 17 — Deep Mastery & Interview Defense:** concept-by-concept review of the
     whole delivery flow, every ADR, the deferred comprehension answers (Terraform,
     Mentor Questions), troubleshooting scenarios and mock interviews — so the student
     can defend every piece and turn it into articles.
   - **Phase 18 — Professional Practices Lab:** real professional practice on the
     existing stack — load and capacity (k6), failure injection (resources, dependencies,
     deployments, secrets), incident response, blameless postmortems and a Game Day.
     Destructive drills run on local/isolated copies first; the shared production host
     is never put at risk and `caja-chica-bot` is never touched.
   - **Phase 19 — Final Portfolio, Publication & Interview Readiness:** README
     refresh, final release, evidence pack, 5-minute walkthrough video, blog/LinkedIn
     article drafts and the final rival pass.
   Phase 15 Session 3 (evidence/video/rehearsal) is folded into Phases 17–19.
3. **Project 2 (future, separate repository):** Kubernetes & GitOps Lab reusing the
   Deploy Journal image/schema as workload; local-first on multi-node Minikube
   (Deployment/Service/probes → Helm → ArgoCD Application + ApplicationSet → Ingress →
   timed resilience drills); k3s on Hetzner only on dedicated, measured capacity with
   explicit approval (never on the shared production server as it stands today).
   ADR-0019's technical charter is the starting reference for that project.
4. **Phase 16 stage document is removed from this repository's public stage index**;
   its charter is preserved in the student's internal memory folder
   (`future-project-2/`). ADR-0019 is marked **Superseded** (placement only).
5. **Nothing about the running production path changes:** Compose, CD over SSH,
   Caddy HTTPS, observability, alerts, backups and the off-site pull stay as built.
   Zero-cost rule unchanged (ADR-0005).

## Context & Problem

After building the complete delivery lifecycle on Docker Compose, the project was
about to start an 8–10-session Kubernetes/GitOps lab inside the same repository. A
senior review surfaced four facts:

- **No product need:** one small app + PostgreSQL on one owned 4 GB VPS is served
  correctly by Compose; Kubernetes adds no requirement here and would contradict
  ADR-0016's product-first principle ("no tool without a justification").
- **Production risk:** the owned server is shared with the production
  `caja-chica-bot` (2 vCPU / 4 GB, Caddy owning ports 80/443, ~2.1 GiB free). A k3s
  control plane + ArgoCD + workloads there is tight and can disturb production; on
  one node most "HA" value would be simulated in Minikube anyway (ADR-0019 §4).
- **Learning depth over breadth:** the student's goal is to understand and defend
  every stage, piece of software and decision, and to write professional articles.
  Fifteen+ advanced Kubernetes concepts before consolidating the existing stack
  invites tutorial-copying, not mastery.
- **Portfolio coherence:** a clear story — "Compose in production, CI/CD over SSH,
  hardening, observability, backups, measured professional practices" — is stronger
  than mixing in a half-explored second platform.

## Alternatives Considered

- **Proceed with Phase 16 inside this repository** — rejected: over-complicates the
  product story, risks the shared production host, competes for learning time with
  mastery and practices.
- **Use Kubernetes as the main production path** — rejected: no requirement at this
  scale (ADR-0016; one node cannot honestly claim HA).
- **Drop Kubernetes forever** — rejected: it is valuable for the student's career;
  it simply belongs in a dedicated project with a narrower, local-first scope.
- **Defer the whole decision until after more building** — rejected: the roadmap must
  reflect intent before spending sessions; a decision record keeps the reasoning.

## Why This Option

- Keeps each project honest and teachable: Project 1's thesis is the complete
  delivery lifecycle on a Compose stack; Project 2's thesis will be declarative
  orchestration and GitOps.
- Protects production: no k3s on the shared Hetzner host in this project.
- Maximises interview and article value per hour: depth on what exists (Phases 17–18)
  before breadth (future Project 2).
- Preserves all past work: ADR-0019 and the Stage 16 charter are kept (superseded /
  internal) as the starting reference for the future project.

## Consequences

- `docs/stages/stage-16-kubernetes-gitops-lab.md` is removed from the public stage
  index; `docs/adr/0019-…` stays as a superseded ADR; this ADR is added to the index.
- The execution plan (internal memory) now lists Phases 17–19 as the final phases of
  Project 1; deferred comprehension answers move into Phase 17.
- README/CHANGELOG reflect the re-scope; the public repository stays curated and
  Compose-only.
- Project 1 is considered **finished** when Phase 19 is closed: mastery demonstrated,
  professional practices evidenced (with fixes), final portfolio/release/video and
  article drafts published.

## If It Disappeared

The project would risk resuming scope creep (resume-driven Kubernetes on a single
shared VPS), spending its remaining momentum on breadth instead of the depth the
student actually needs for interviews and articles, and leaving the Compose story
diluted by an unfinished second platform.
