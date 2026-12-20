# ADR-0018 — Database Operation Model: Versioned Baseline, Private Volume, Tested Backups

**Status:** Accepted
**Date:** 2026-12-16
**Context:** Phase 9 · Stage 09 Session 1 (Deploy Journal data model) and the
scale-to-production path in Phases 12–13. Complements ADR-0015 (data model) and
ADR-0017 (PostgreSQL) under the zero-cost rule (ADR-0005).

---

## Decision

Operate the Deploy Journal database proportionally to its size and cost
constraints, as **database-as-code with tested recovery**:

1. `schema.sql` (versioned in Git) is the baseline definition of structure,
   rules and seed rows. It is applied by Compose init only when the PostgreSQL
   volume is empty (local Session 5, CI service container Session 3, VPS
   Phase 12). It never stores live data and recreating from it restores
   structure + seeds, not deployment history.
2. Runtime: the official PostgreSQL 16 image, a named persistent volume, and
   no database port published on the host. Only the app on the internal
   Compose network can reach it. The app uses a least-privilege role, not the
   bootstrap superuser; database secrets live only in the server `.env`
   (never in Git or an image).
3. Recovery: scheduled, encrypted `pg_dump` backups copied off-server to a
   free-tier object store (Cloudflare R2 / Google Drive via rclone, Phase 13),
   with rotation/retention and an alert on failure. A timed **restore drill**
   on a clean environment is required evidence. Accepted targets for this MVP:
   RPO up to ~24 h (last daily backup) and RTO measured by the drill.
4. No HA, replication or managed database service in the MVP. If the schema
   must change after real data exists, adopt small versioned migrations suited
   to the Session 4 stack decision instead of re-running the baseline blindly.

## Context & Problem

`schema.sql` defines *structure*; the rows live in the PostgreSQL volume.
Confusing the two leads to the false belief that re-running the schema
restores data, or that object storage (S3/R2) can replace a live database.
The project needs one reproducible way to recreate the same database on a
laptop, in CI and on a single free VPS — and a recovery story that is tested,
without paying for enterprise HA that a one-VPS journal cannot justify.

## Alternatives Considered

- **Managed PostgreSQL (RDS / CloudSQL)** — strongest operational default in
  large organisations, but paid and hides the self-hosted operations this
  learning project exists to practice. Kept as the documented future path.
- **HA / replication (Patroni, Kubernetes operator, read replicas)** —
  disproportionate for one free VPS and a small, partially rebuildable
  deployment-history dataset; high operational burden for the risk removed.
- **Create tables by hand in a GUI** — non-reproducible, drifts between
  laptop/CI/VPS, and disappears with the machine. Rejected.
- **Treat S3/R2 as the live database** — category error: object storage holds
  backup files; a running PostgreSQL engine over a persistent volume serves
  the live data.
- **Re-run `schema.sql` for every change** — fails on existing objects and
  cannot alter them; post-deploy schema evolution needs migrations.

## Why This Option

It applies the same principles enterprises use — reproducible IaC-style
definition, private network placement, least privilege, off-site backups and
*tested* restores — scaled to zero cost and one small operator. Every element
traces to a named risk (total loss of history, credential leak, silent drift
between environments), per ADR-0016, and produces concrete portfolio
evidence: fresh-init in CI, `/health`, backup logs, and a restore-drill timing.

## Consequences

- Session 5 (Phase 9) implements: Compose `postgres` service from the pinned
  official image, named volume, internal-only reachability, `pg_isready`
  healthcheck, init application of `schema.sql` on an empty volume.
- Phase 12 (server) adds the server `.env` (`chmod 600`), the same Compose
  shape on the VPS, and the immutable app tag; the database is never exposed.
- Phase 13 adds nightly encrypted dumps off-server, retention, failure
  alerting, and the timed restore drill (counts + `/health` verified).
- Accepted risks: one VPS remains a single point of failure; up to ~24 h of
  journal entries can be lost in a disaster; dump files are sensitive
  operational history and must stay encrypted and out of Git/images.
- Open follow-up, not decided here: ORM/migration tooling (Session 4 stack
  derivation) and the exact object-storage target/retention values (Phase 13).

## Addendum — off-site copy shape (2026-12-20, student decision)

The scheduled off-site copy is implemented **without a cloud account**: a Windows
Scheduled Task on the student's workstation (`Repo2 Offsite Backup Pull`, daily 09:00
+ at logon, catch-up if missed) pulls the newest encrypted dump from the server to
`E:\Datos\IA\CICD - Project\backups\` (`scripts/pull-backup-offsite.sh`), verifies its
sha256 against the server copy and keeps the newest 7. Zero cost, zero new accounts;
the workstation on disk E: is the off-site target. The free-tier object store
(Cloudflare R2 / Google Drive via rclone) remains an optional upgrade — the
`RCLONE_REMOTE` hook stays ready in `scripts/pg-backup.sh`. RPO of the off-site copy
is ≤ ~24 h while the PC is turned on daily.

## If It Disappeared

The database would return to a manually created, single-machine artifact:
recreating it elsewhere would depend on memory, environments would drift,
and a lost volume would mean lost history with no tested way back —
exactly the failure this ADR exists to prevent.
