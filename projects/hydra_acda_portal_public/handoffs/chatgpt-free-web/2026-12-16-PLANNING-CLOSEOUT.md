# ACDA Portal — Planning Closeout — 2026-12-16

## Work recorded
ACDA maintenance planning was reviewed in the context of the wider WVU Hydra portfolio. The current ACDA project status distinguishes the `develop` maintenance baseline from the separate `feature/postgres-migration` modernization branch.

The ACDA Dependabot task was promoted to `tasks/backlog/current/` (commit `6b0dad58`); it was approved but not yet dispatched. The Rails 7 gem audit remains a separate draft and received substantial workflow corrections on 2026-12-16, including explicit branch topology, task-specific branch setup, development VM/PR flow, review governance, and the required Agent Dispatch Interface.

## Important boundaries
- Do not conflate the Rails 7 maintenance baseline with the PostgreSQL/standalone Blacklight modernization branch.
- Fedora removal work already exists and should be reviewed rather than recreated.
- Bulkrax remains a separate unresolved strategic issue: investigate coordination on version 10, waiting for LaRita's version 11, or replacing the import service. Do not choose without evidence.
- ActiveFedora fork assessment is tracked separately in `projects/active_fedora/`.

## Next actions
Continue the Rails 7 audit through its existing review lifecycle. Keep the Bulkrax options as an investigation/decision item, and coordinate with the cross-Hydra inventory so shared maintenance findings are not duplicated.

## Changes and commits
The 2026-12-16 agent-tasks history contains the ACDA documentation and draft corrections. No ACDA application code or deployment was changed by this planning closeout.
