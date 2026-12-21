# Hydra ORCID

Project workspace for the WVU Hydra ORCID application (openreg.lib.wvu.edu).

## Project boundaries

- This directory is the independent project-tracking home for the ORCID application.
- The application repository has its own documentation and wiki under `docs/`; preserve that material there. Do not duplicate the application wiki in this tracking directory.
- Shared WVU Hydra backend/runtime/setup knowledge remains in [WVU Hydra Maintenance](../wvu_hydra_maintenance/README.md). Reference that material rather than copying it.
- ORCID-specific architecture, operational differences, verified configuration, task history, reviews, handoffs, and status belong here.
- The project directory is `hydra-orcid`; the GitHub application repository remains `hydra_orcid` for now. The proposed repository rename is deferred until current application updates have been tested and Tracy explicitly approves it. A GitHub rename does not change a running VM checkout or process; after approval, update and verify VM `origin` URLs and any deployment automation that embeds the old URL.

## Project files

- [Session guidance](SESSION_GUIDANCE.md) — project-specific startup instructions and boundaries.
- [Current status](status.md) — current task and migration/rename state.
- `wiki/` — durable ORCID-specific knowledge; link to the application repository's `docs/wiki/` where appropriate instead of duplicating it.
- `tasks/` — ORCID-specific task lifecycle and history.
- `summaries/` and `handoffs/` — dated evidence, review, and session records.

## Scope

ORCID is a legacy WVU Hydra Head maintained as needed for service continuity and migration support to WVU Knapsack (Hyku). ORCID is metadata-only. Preserve its existing JSON metadata behavior; do not add media, binary-file, or content-processing workflows. Keep maintenance bounded; do not import architecture or dependencies from sibling applications without evidence that ORCID requires them.


## Branch workflow

ORCID follows the shared WVU Hydra branch workflow:

- `main`: stable, release-ready Rails 7 baseline.
- `develop`: ongoing integration branch; task-specific feature branches start from its verified tip.
- `rails5-deprecated`: preserved Rails 5 history, not a development target.

Reviewed feature branches merge into `develop`. Test the integrated state on `develop`; promote to `main` only after the integrated state is tested and release-ready. ORCID's agreed branch normalization has been completed and the local/remote branch names and upstream tracking were verified: the former Rails 5 `main` is now `rails5-deprecated`, `rails7_upgrade` was promoted to `main`, and the existing feature branch was renamed `develop`.
