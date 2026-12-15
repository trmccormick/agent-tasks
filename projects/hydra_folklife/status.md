# Hydra Folklife — Project Status

**Last updated:** 2026-12-15  
**Project:** `hydra_folklife`  
**Project repository:** `trmccormick/agent-tasks`

> This is the project's current-state snapshot. Put detailed session narrative and evidence in dated handoffs/summaries; keep this file concise and update it when task state or the next action changes.

## Project purpose and scope

Hydra Folklife is a legacy WVU Hydra Head being maintained temporarily while collections transition to WVU Knapsack (Hyku). Keep work limited to necessary maintenance, security, runtime compatibility, and migration support. Avoid broad modernization or new architecture that will not help the transition.

## Current snapshot

- **Active implementation task:** None verified in `tasks/active/`.
- **Current priority:** Reconcile the Ruby/runtime task's lifecycle metadata and final-readiness evidence before any dispatch. Do not treat its location in `backlog/current/` as sufficient proof that it is ready to dispatch.
- **Ruby/runtime alignment task:** The current file is `tasks/backlog/current/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md` (blob `494dd7235a3357dd42aa7e4f8a02686ab89b22d1`). Commit `41c68d1becd22fad3ccb4c5f0437451edb366f75` renamed it from `backlog/drafts/` to `backlog/current/` with a commit message claiming final readiness was verified. However, the file still has YAML `status: draft`, retains draft-only instructions, and all eight final-readiness checklist boxes are unchecked. The review-history summary still describes the task as a draft in the old path and says no promotion occurred. These records conflict; promotion/readiness is not independently substantiated by the task contents. Do not dispatch.
- **Read-only runtime comparison:** Reported complete and now recorded under `tasks/completed/`. Its original direct placement in `backlog/current/` was a workflow error; the retrospective correction is documented rather than claiming an `active/` transition that did not occur.
- **Application repositories:** No Folklife application changes, commits, pushes, or deployments were made as part of the read-only comparison or its lifecycle reconciliation.

## Current work and decisions

### Ruby/runtime alignment

The draft concerns a limited runtime/dependency alignment for Folklife, informed by comparisons with Hydra-PEC, Hydra-WVCP, and Hydra Strother. The implementation scope is intentionally constrained and must follow the task's exact file list, safeguards, verification steps, and stop conditions.

Important established constraints:
- Folklife is a migration-maintenance target, not a broad modernization project.
- Review and readiness are separate from authorization to implement.
- Verify the actual Folklife repository state before making repository-specific claims or changes.
- Memcached removal is conditional on confirming there are no application, gem, environment, Compose, or runtime consumers.
- Preserve the established WVU ActiveFedora fork/reference specified in the task; do not reopen candidate discovery or modify the fork.
- Keep the stable Fedora 7 baseline. The planned local `7.1.0-SNAPSHOT` comparison is a follow-on validation after the planned stable-baseline updates, not production authorization.

### Read-only comparison closeout

- Task: `tasks/completed/2026-12-14-READ-ONLY-HYDRA-RUNTIME-SETUP-COMPARISON.md`
- Retrospective record: `summaries/2026-12-15-READ-ONLY-HYDRA-RUNTIME-COMPARISON-CLOSEOUT.md`
- Delegation experiment record: `summaries/2026-12-14-QWEN-PLANNING-AGENT-AND-OLLAMA-DELEGATION-EXPERIMENT.md`

The closeout records that Qwen reported completing the read-only comparison with local OllamaExecutor delegation. The full comparison report and raw subagent transcript were not retained in the durable record, so detailed repository-specific findings are not represented here as independently reverified.

## Next action

Reconcile the task's contradictory state: confirm whether a designated repository-aware final checker actually completed and recorded the readiness pass associated with commit `41c68d1`. If evidence exists, correct the task's stale frontmatter, draft-only sections, checklist, and review-history references consistently. If it does not, restore the task to the canonical draft location and resume the authorized final-readiness process. Do not dispatch implementation until the lifecycle state and readiness evidence agree.

## Project records

- Draft review history: `summaries/2026-12-15-DRAFT-REVIEW-HISTORY-RUBY-UPGRADE.md`
- Read-only comparison closeout: `summaries/2026-12-15-READ-ONLY-HYDRA-RUNTIME-COMPARISON-CLOSEOUT.md`
- Qwen planning/delegation experiment: `summaries/2026-12-14-QWEN-PLANNING-AGENT-AND-OLLAMA-DELEGATION-EXPERIMENT.md`

## Status maintenance

Update this file when the current task, lifecycle state, priority, blockers, or next action changes. Keep dated findings, review history, and session handoffs in their dedicated records; do not turn this snapshot into a running session transcript.
