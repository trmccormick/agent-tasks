# Agent-Tasks — Workflow and Planning Closeout — 2026-12-16

## Work recorded
The 2026-12-16 work covered shared Git branching/integration guidance, task-specific branch setup, disposable development-data boundaries, ACDA workflow alignment, review guidance, and project planning records.

Notable changes in the GitHub main history include:
- Cross-project Git branching and hotfix guidance, indexed from the wiki.
- Main/develop release-flow guidance and corresponding task-template alignment.
- ACDA task-specific branch and development VM/PR workflow corrections.
- Review package and reviewer-access guidance cleanup.
- Developer onboarding project scaffold and three draft tasks.
- ActiveFedora fork-maintenance project and deferred minimal security-triage scope.
- ACDA Rails 7 audit draft corrections, including Agent Dispatch Interface and review records.

The final-promotion procedure was also updated to require content curation: preserve implementation-relevant conclusions, remove reviewer-only narrative from promoted tasks, and retain audit evidence in existing review records.

## Subagent policy
A read-only subagent policy/testing record exists (commit `9e15ccab3c`). In the current WVU inventory work, Haiku appeared to be following bounded delegation. The active investigation should provide actual invocation and result evidence, not just announce intended delegation.

## Next actions
- Reconcile the local agent-tasks clone with GitHub main before further local edits; local and remote states were not proven synchronized in this session.
- Continue the all-`hydra*` repository inventory and create/update the appropriate recurring WVU Hydra maintenance project without duplicating Folklife or ActiveFedora work.
- Review workflow changes for consistency with the canonical docs; do not expand into unrelated cleanup.

## State
This is a planning closeout, not a claim that every local working tree is clean or synchronized. The GalaxyGame promotion commit reported by the owner was local and unpushed; GitHub workflow-documentation commits are separate.

## Changes and commits
Many commits were made directly to agent-tasks `main` on 2026-12-16. Representative commits include `e49aaa5a52` (branching/hotfix guidance), `7d776c70d2` (main/develop workflow), `05f1ec9660` (developer onboarding project), `cfc33c544d` (ActiveFedora project), and `1e90656d5b` (ACDA audit dispatch-interface correction).
