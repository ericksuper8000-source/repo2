# ADR-0019 — Post-Core Kubernetes/GitOps Lab (Phase 16: Minikube → Hetzner k3s)

**Status:** Superseded by [ADR-0020](0020-project-1-closure-compose-and-future-k8s-project.md) (2026-12-20) — the Kubernetes/GitOps lab is removed from Project 1 and deferred to a separate future project (Project 2). The technical charter below is kept as the starting reference for that future project.
**Date:** 2026-12-16
**Context:** Student decision (2026-12-16) after completing the database
foundations discussion (ADR-0018). Extends route v2.1 (ADR-0016) with a
segregated post-core lab. **Supersedes only** the "Kubernetes: conceptual
only, never install" scope rule in `project-specification.md` / `AGENTS.md`,
and only for Phase 16 under the prerequisites below. ADR-0016's product-first
derivation and the Phases 9–15 Compose production path remain governing.

---

## Decision

1. **Add Phase 16 — Kubernetes/GitOps Lab, after Phase 15 (Portfolio v1).**
   Phases 9–15 are unchanged: the production path stays Docker Compose on the
   VPS (Terraform → Ansible → CD → hardening → observability). The lab starts
   only with Phases 9–14 complete (product proven in Compose production).
2. **Sequence: local first, server second, same Git source.**
   Minikube on the student's PC with a **multi-node** profile (control-plane +
   ≥2 workers; tools verified installed 2026-12-16: Minikube 1.39.0, kubectl
   1.36.1, Helm, Docker — daemon/resource sizing is a Session 0 check), then
   replication of the *same* Helm chart + GitOps definitions to **k3s** on the
   student's already-owned Hetzner server (Stage 10 provider gate: an owned
   server is preferred when it fits, ADR-0009).
3. **Practice objectives (all free software):** declarative manifests →
   Helm chart with per-environment values → ArgoCD Application sync/self-heal
   → ApplicationSet generating the local/prod applications → Ingress +
   Service load balancing → probes, replicas, HPA, PodDisruptionBudgets,
   anti-affinity, rolling updates/rollback → failure drills (delete pod /
   service / Deployment, cordon+drain a node, delete a whole worker node,
   kill the control plane's workloads) with timed evidence.
4. **HA honesty clause.** Real inter-server HA and "move production between
   servers" require **≥2 schedulable nodes with capacity**. Minikube
   multi-node can *simulate* node loss for free. On Hetzner, that practice is
   real only if the Session 0 inventory finds ≥2 owned nodes (or the student
   explicitly pre-approves an additional server under ADR-0005 — no silent
   spend). With exactly one Hetzner node, Phase 16 on Hetzner is single-node
   k3s: service/pod resilience, rollouts and GitOps drills are real; node
   loss and inter-server failover are **simulated in Minikube and labelled
   as such**, never documented as production HA.
5. **PostgreSQL in the lab stays subordinate to ADR-0018.** Stateless app
   resilience drills run first (external/single-instance DB is acceptable in
   Minikube). Stateful experiments (StatefulSet, or a CloudNativePG-style HA
   cluster inside multi-node Minikube) are evaluated as a lab exercise with
   the same backup/restore discipline; promoting any of it to production
   needs its own decision and a tested rollback to the Compose path.
6. **Promotion is earned by measurement, not hype.** The Compose production
   path is replaced only if Phase 16 drills beat it on pre-agreed criteria
   (deploy/sync time, recovery time, failed requests during drills, restore
   success) without unacceptable operational complexity. Otherwise the lab
   remains portfolio evidence and Compose stays production — a valid outcome.

## Context & Problem

The student owns a Hetzner server and has Minikube/kubectl/Helm installed,
and wants small-project practice of real-production behaviours Kubernetes is
known for: self-healing, load balancing, scheduling across nodes, GitOps
reconciliation and failure response. Done as the main route now, that would
violate ADR-0016 (no product requirement at this scale needs a scheduler;
one app + PostgreSQL on one VPS) and would place the hardest stateful
problem (PostgreSQL under K8s) before the Linux/Compose/backup fundamentals
it depends on. Done after the core route, segregated as a lab with honest
node-count limits, it teaches the same production behaviours at $0.

## Alternatives Considered

- **Kubernetes/GitOps as the main production path now** — rejected:
  resume-driven scope inversion (ADR-0016), skips the Compose/Linux/backup
  learning ladder, and a single node cannot deliver the HA being claimed.
- **Keep Kubernetes purely conceptual** — rejected by student decision: the
  prior rule is superseded *for the lab only*; conceptual Block H
  comparisons in Phases 0–15 reviews remain unchanged.
- **Docker Swarm** — rejected: smaller market/future signal than
  K8s+Helm+ArgoCD, and it teaches neither GitOps reconciliation nor
  Ingress/ApplicationSets the student asked for.
- **Managed Kubernetes (GKE/EKS/AKS)** — rejected under ADR-0005: cost, and
  it hides exactly the control-plane operations the lab exists to practice.
- **Claim HA from one Hetzner node + local Minikube** — rejected as
  dishonest: two unrelated clusters are not one HA production system.

## Why This Option

- **Fundamentals first, then the cluster:** Compose production (Phases
  9–14) proves product, persistence, backup and observability before
  declarative orchestration is layered on the same Git source.
- **Free node-loss simulation:** multi-node Minikube on the student's PC
  (16 GB RAM class host; profile sized at lab Session 0) makes drain/delete
  drills real without buying servers.
- **One source, two clusters:** the same chart/ApplicationSet definitions
  generate the local and Hetzner applications — the GitOps pattern itself
  (Git as desired state, ArgoCD reconciling drift) is the lesson, and it
  ports between clusters by construction.
- **Measured promotion:** timed drills produce interview-grade evidence
  ("recovery took N seconds, zero failed requests") instead of tool names.

## Consequences

- New stage: `docs/stages/stage-16-kubernetes-gitops-lab.md` (~8–10 sessions,
  heavy-infra days). Planned repo areas (created in Phase 16, not before):
  `charts/deploy-journal/`, `gitops/argocd/`, environment values per cluster.
- Work happens on feature branches from `develop` (e.g.
  `feature/k8s-gitops-lab`) per repo hygiene; secrets never enter Git
  (plain manifests carry only dummy/placeholder secrets; real ones are
  injected per-cluster outside Git).
- Phase 16 Session 0 is a hard gate: inventory PC resources + Hetzner
  specs/node count/architecture, pin versions, record the HA-honesty
  outcome (real vs simulated) before any cluster is built.
- `delivery-story.md` gains Kubernetes content only as each lab concept is
  validated in session (existing append rule is unchanged).
- Phase 15 (Portfolio v1) precedes the lab; completing Phase 16 requires a
  final portfolio-evidence update (README diagrams/demo) as its close-out.

## If It Disappeared

Kubernetes would return to conceptual-only (Block H): the student would
understand *why* schedulers exist but would have no hands-on evidence of
self-healing, GitOps reconciliation or node-failure drills — the exact
production behaviours this project would then be unable to claim.
