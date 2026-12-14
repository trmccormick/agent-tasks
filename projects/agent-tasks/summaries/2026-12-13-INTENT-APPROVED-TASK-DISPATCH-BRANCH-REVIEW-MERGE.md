# Intent: Approved Task Dispatch, Branch Execution, Independent Review, and Human Merge Approval

**Date**: 2026-12-13  
**Status**: INTENT RECORDED — workflow review and tuning required; not yet authoritative policy  
**Scope**: Shared agent-tasks workflow, with application-repository execution illustrated by GalaxyGame

## Purpose

Record the intended end-to-end workflow so it can be reviewed and tuned against the existing repository guidance, templates, task lifecycle, and available agent tooling. The goal is one model-independent process that can be operated by a Qwen planning agent or a premium planning agent such as Haiku.

This is an intent record, not authorization to change templates, governance, branch policy, or application code.

## Intended workflow

### 1. Task creation and approval

- A task is drafted using the existing task-creation process.
- The task receives the required review before it is approved.
- Only after approval is it promoted into the project's `tasks/backlog/current/` queue.
- Presence in `backlog/current/` means approved and eligible for dispatch; it does not mean work has already started.
- The task file remains the execution contract: scope, constraints, dependencies, acceptance criteria, verification, and handoff requirements should be recorded there.

### 2. Planning-agent dispatch

- A planning agent (Qwen, Haiku, or another suitable agent) selects an approved task from `backlog/current/`.
- The planner checks readiness and current repository state, then owns execution coordination.
- It decomposes the task into bounded action items, identifies dependencies, and determines which items can safely run concurrently.
- It dispatches independent sections to suitable subagents where supported; dependent actions wait for prerequisites.
- The planner retains responsibility for integration, evidence, correction/re-dispatch, and the overall task outcome. Subagents do not independently control task lifecycle or approval gates.

### 3. Branch-based implementation

- For application-repository work, the execution agent creates a dedicated working branch from the current `main` (after checking repository state and applicable project branch conventions).
- Implementation and validation happen on that branch, not directly on `main`.
- Subagents work within explicit file/scope boundaries and coordinate through the planner to avoid conflicting edits.
- The planner integrates changes, resolves conflicts, runs the required verification, and prepares a reviewable branch/PR.
- This branch-based application workflow must not be misapplied to the `agent-tasks` repository itself, whose separately recorded intent/policy is main-only.

### 4. Independent review and revision loop

- When the planner considers the task complete, it records a review handoff in the project's `NEEDS_REVIEW.md` or another designated review-routing location.
- The handoff identifies the task, working branch, PR or review reference, acceptance criteria, implementation summary, verification evidence, known limitations, and specific review questions.
- A reviewer independent of the implementation work examines the result. Reviewers may be selected from available web-aware/premium agents or other suitable agents based on the work's subject and review needs; the workflow should not bind review permanently to one model.
- If review requests changes or rejects the work, the findings return to the planning agent. The planner assigns corrections, updates the branch, reruns relevant verification, and submits the revised work for another independent review.
- Review approval means the work is acceptable for the human merge decision; it does not itself authorize merging.

### 5. Human merge approval and closeout

- After independent review approval, the planner presents the branch/PR and review evidence for the user's explicit merge decision.
- No agent or subagent merges to `main` without that explicit authorization.
- After the authorized merge is completed and verified, the task is formally closed and moved to the appropriate `tasks/completed/YYYY-MM/` location with its lifecycle status and completion evidence updated.
- A task is not complete merely because implementation or review has finished if the required merge and closeout have not occurred.

## Core authority boundaries

| Decision/action | Intended owner |
|---|---|
| Create task and approve it for execution | Human-controlled review/approval process |
| Promote approved task to `backlog/current/` | Authorized task workflow/final checker |
| Select and dispatch approved task | Planning agent |
| Decompose, delegate, coordinate, integrate, and verify | Planning agent |
| Execute bounded work packages | Assigned implementation agents/subagents |
| Independently review completed branch | Reviewer not responsible for implementation |
| Request changes and return work for correction | Independent reviewer |
| Authorize merge to `main` | Human |
| Perform merge only after authorization | Authorized agent/operator |
| Verify merge and formally close task | Planning agent under lifecycle rules |

## Model independence

The workflow should describe roles and interfaces, not hard-code Qwen, Haiku, Claude, or any other model as the permanent owner of a role. A capable planning agent should be able to use the same approved task queue, task contract, action breakdown, handoff format, review routing, and approval gates.

The actual ability to dispatch subagents, run independent work concurrently, preserve results, recover from failures, and operate branches/PRs must be validated in the available execution environment. Do not document unproven capabilities as guarantees.

## Questions for workflow review

1. Does the existing task lifecycle cleanly distinguish task creation/review, approval/promotion to `backlog/current/`, active dispatch, review, merge approval, and completed closeout?
2. What exact event and evidence move a task from `backlog/current/` to `active/`?
3. Where should branch/PR review handoffs be recorded: project `NEEDS_REVIEW.md`, a dedicated review queue, or both only when justified?
4. What minimum information must the planner provide for an independent reviewer to review without reconstructing the session?
5. How should reviewers record APPROVED versus CHANGES REQUESTED, and how should revisions be routed back to the planner?
6. How should the workflow prevent the implementing planner/subagents from self-approving?
7. What is the safest branch/PR ownership model when several subagents contribute to one task?
8. How should the workflow handle blocked tasks, failed subagents, lost handoffs, and abandoned branches?
9. Which lifecycle actions can be performed automatically after explicit task approval, and which still require human authorization?
10. Can the same workflow be used by Qwen and Haiku without model-specific task formats or hidden assumptions?

## Constraints

- This record captures intent only. Review and recommend the smallest necessary workflow/template changes before implementation.
- Do not modify application code, task templates, lifecycle policy, branch protections, or session-closeout guidance under this record.
- Do not weaken existing human approval gates.
- Do not authorize automatic merge, direct-to-main application changes, or self-review.
- Preserve the `agent-tasks` repository's separate main-only branch rule.
- Treat concurrency, retry/recovery, and agent/tool permissions as capabilities to verify, not assumptions.

## Current conclusion

The desired system is an approved-task queue feeding a model-independent planning agent. The planner dispatches and coordinates branch-based implementation, submits completed work for independent review, handles requested corrections, and then waits for explicit human merge approval. Formal task closeout follows verified merge. The existing workflow must be reviewed and tuned to support this intent without introducing a parallel or unnecessarily complex process.


## Initial orchestration-test evidence (2026-12-13)

Qwen's second read-only subagent verification test produced a saved report at `~/scratch/qwen_test2.md` (5,367 bytes, 105 lines, according to Qwen). The report states:

- Explore was dispatched twice for the directory/documentation investigation. Both large results (reported as approximately 9 KB) were written to transient files and were not directly readable by the planning session.
- Qwen then performed independent terminal verification sequentially; no concurrency was attempted.
- The reported recursive Markdown counts were 112 files under `tasks/drafts/` and 1 file under `tasks/backlog/drafts/`.
- Qwen identified a discrepancy between the template's `backlog/drafts/` convention and GalaxyGame's substantial `tasks/drafts/` tree, while noting both locations contain files and appear to be used.
- Qwen reports it independently verified the findings and synthesized the discrepancy.

**Interpretation for workflow review**: This is evidence of subagent dispatch, independent main-session verification, and synthesis, but not proof that the subagent's large raw result was successfully handed back. The transient-output limitation and sequential-only execution remain open tooling questions. The test did not establish concurrent dispatch, task decomposition from an approved implementation task, branch-based execution, review routing, retry/correction loops, or end-to-end task completion. Treat Qwen's counts and conclusions as reported test evidence pending independent repository review; do not treat this experiment as validation of the full orchestration workflow.
