# Hydra Folklife — Planning Closeout (2026-12-17)

## Scope
This is the Folklife-specific handoff. Cross-application inventory and sequencing belong in the sibling `projects/wvu_hydra_maintenance/handoffs/chatgpt-free-web/2026-12-17-PLANNING-CLOSEOUT.md`. ACDA and USSWV have their own project handoffs.

## Findings and decisions
- Folklife remains the reference implementation for the active legacy Hydra Head maintenance cohort. Comparisons include Hydra-PEC, Hydra-WVCP, Hydra Storer, and Hydra Strother.
- Today's runtime/Solr verification discussion identified a concrete classpath difference: the working PEC setup includes the Solr `extraction` and `analysis-extras` JARs under `WEB-INF/lib`; Folklife lacked those JARs. Treat this as the current diagnostic lead, not as proof that every staging/prod check has passed.
- The user directed that staging should match production. DevOps is responsible for building/deploying the updated branch and refreshing the Fedora images; the operational result is whether staging works or does not work. Do not invent a larger validation checklist or claim a deployment occurred.
- The runtime-alignment changes remain uncommitted for the user's inspection. Do not stage, commit, reset, clean, or overwrite them.
- Imports remain reported broken. Earlier project status records that the import script reached the user confirmation prompt after a Docker network fix, but that is not proof that a complete import of actual MFCS export data succeeds. Resolve the current import requirement before spending further effort: determine whether repair/preservation is necessary given MFCS retirement and the migration/preservation plan.
- Do not assume Fedora 7 compatibility investigation is needed: Fedora 7 is the intended drop-in replacement for the old Fedora 6 baseline. Keep the task limited to the approved runtime/dependency alignment and actual parity work.
- Memcached removal remains conditional. Confirm no gem, application, environment, Compose, cache, or runtime dependency before removing it.
- Preserve the specified WVU ActiveFedora fork/reference; do not reopen candidate discovery or modify the fork as part of Folklife work.

## Relevant repository/task context
- Application repository: `wvulibraries/hydra_folklife`.
- Reported working branch: `maintenance/ruby-3.4-runtime-alignment`; a project record reports HEAD `0a1db28` (reported historical snapshot, not rechecked in this session).
- Runtime-alignment task: `projects/hydra_folklife/tasks/backlog/current/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md` (verify live lifecycle location before dispatch; earlier project context also refers to the draft path).
- Prior completed read-only comparison: `projects/hydra_folklife/tasks/completed/2026-12-14-READ-ONLY-HYDRA-RUNTIME-SETUP-COMPARISON.md`.
- Prior comparison closeout: `projects/hydra_folklife/summaries/2026-12-15-READ-ONLY-HYDRA-RUNTIME-COMPARISON-CLOSEOUT.md`.

## Commits / uncommitted work
- No Folklife application commit or deployment was made by this planning session.
- User-reported runtime-alignment changes are intentionally uncommitted and must remain available for inspection. Exact local file list and local working-tree state were not available to this web planning session; verify them locally before any further edits.
- The earlier Docker networking fix is recorded in the project status as commit `10eab98`; it is historical work, not a commit made today.

## Next actions
1. DevOps: build/deploy the updated Folklife branch to staging and refresh Fedora images, then report whether staging works against the production-matching setup.
2. Tracy: inspect the uncommitted runtime-alignment changes before authorizing any commit.
3. Decide whether imports must be repaired at all given MFCS retirement and preservation/migration dependencies. If repair is required, scope it separately from Ruby/Solr alignment.
4. Keep any Memcached removal evidence-based and conditional.

## Blockers / limits
- Staging deployment and Fedora image refresh are pending DevOps.
- Imports remain reported broken; business necessity is not yet established.
- Local uncommitted files were not inspected in this session; preserve them.

## Lifecycle conflict discovered during closeout — STOP
A GitHub search and direct fetch found two copies of the Ruby/runtime-alignment task, with conflicting lifecycle metadata:
- `projects/hydra_folklife/tasks/active/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md` — blob `7d91e1e5c7c84860ab2ce0c4173c4022810129d5`, YAML `status: active`.
- `projects/hydra_folklife/tasks/backlog/current/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md` — blob `2603b4139d6ef1d31119f454bf4adcaca959adc5`, YAML `status: backlog`.

The files are nearly identical but not byte-identical (68,522 vs 68,523 bytes); both Progress / Resume blocks describe draft-only work and say to keep the task in `tasks/backlog/drafts/` pending human review/final-checker promotion. This is a duplicate-copy/lifecycle conflict. Per the task-file lifecycle guardrail, do not move, delete, overwrite, or promote either copy. The planning owner and Tracy must reconcile the canonical copy and lifecycle before dispatch. This supersedes any assumption in the older Folklife status snapshot that there is no active task or that the task is simply in current backlog.
