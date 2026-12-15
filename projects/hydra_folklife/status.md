# Hydra Folklife — Project Status

**Last updated:** 2026-12-15  
**Project:** `hydra_folklife`  
**Project repository:** `trmccormick/agent-tasks`

> This is the project's current-state snapshot. Put detailed session narrative and evidence in dated handoffs/summaries; keep this file concise and update it when task state or the next action changes.

## Project purpose and scope

Hydra Folklife is a legacy WVU Hydra Head being maintained temporarily while collections transition to WVU Knapsack (Hyku). Keep work limited to necessary maintenance, security, runtime compatibility, and migration support. Avoid broad modernization or new architecture that will not help the transition.

## Current snapshot

- **Active implementation task:** None verified in `tasks/active/`.
- **Current priority:** Complete the review/readiness process for the narrowly scoped Ruby/runtime alignment draft; do not dispatch implementation until the required human approval and final-readiness gate are complete.
- **Ruby/runtime alignment task:** The 2026-12-15 review-history record identifies `tasks/backlog/drafts/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md` as `draft`. However, that exact task path returned NOT_FOUND when checked during creation of this status file. Treat the review-history record as historical evidence only; locate and verify the current task file and revision before any further review, promotion, or dispatch.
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

First reconcile the Ruby/runtime alignment task's current location and revision against its review-history record; the recorded draft path was not retrievable during this status update. Once the canonical task file is located, resume its required human review and designated repository-aware final-readiness workflow. Do not promote or dispatch until explicit approval.

## Project records

- Draft review history: `summaries/2026-12-15-DRAFT-REVIEW-HISTORY-RUBY-UPGRADE.md`
- Read-only comparison closeout: `summaries/2026-12-15-READ-ONLY-HYDRA-RUNTIME-COMPARISON-CLOSEOUT.md`
- Qwen planning/delegation experiment: `summaries/2026-12-14-QWEN-PLANNING-AGENT-AND-OLLAMA-DELEGATION-EXPERIMENT.md`

## Status maintenance

Update this file when the current task, lifecycle state, priority, blockers, or next action changes. Keep dated findings, review history, and session handoffs in their dedicated records; do not turn this snapshot into a running session transcript.
