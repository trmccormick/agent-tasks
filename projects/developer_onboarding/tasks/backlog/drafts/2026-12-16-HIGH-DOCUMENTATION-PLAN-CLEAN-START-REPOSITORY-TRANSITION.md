---
status: draft
resume: false
priority: HIGH
type: documentation
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: WVU Developer Onboarding
Task: <agent-tasks>/projects/developer_onboarding/tasks/backlog/drafts/2026-12-16-HIGH-DOCUMENTATION-PLAN-CLEAN-START-REPOSITORY-TRANSITION.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/developer_onboarding/tasks/backlog/drafts/2026-12-16-HIGH-DOCUMENTATION-PLAN-CLEAN-START-REPOSITORY-TRANSITION.md
       git ls-files --error-unmatch projects/developer_onboarding/tasks/backlog/drafts/2026-12-16-HIGH-DOCUMENTATION-PLAN-CLEAN-START-REPOSITORY-TRANSITION.md
     If the source is not tracked, stage the source first:
       git add projects/developer_onboarding/tasks/backlog/drafts/2026-12-16-HIGH-DOCUMENTATION-PLAN-CLEAN-START-REPOSITORY-TRANSITION.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/developer_onboarding/tasks/backlog/drafts/2026-12-16-HIGH-DOCUMENTATION-PLAN-CLEAN-START-REPOSITORY-TRANSITION.md \
              projects/developer_onboarding/tasks/active/2026-12-16-HIGH-DOCUMENTATION-PLAN-CLEAN-START-REPOSITORY-TRANSITION.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/developer_onboarding/tasks/active/2026-12-16-HIGH-DOCUMENTATION-PLAN-CLEAN-START-REPOSITORY-TRANSITION.md
       test ! -e projects/developer_onboarding/tasks/backlog/drafts/2026-12-16-HIGH-DOCUMENTATION-PLAN-CLEAN-START-REPOSITORY-TRANSITION.md && test -f projects/developer_onboarding/tasks/active/2026-12-16-HIGH-DOCUMENTATION-PLAN-CLEAN-START-REPOSITORY-TRANSITION.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from draft to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/developer_onboarding/tasks -name "2026-12-16-HIGH-DOCUMENTATION-PLAN-CLEAN-START-REPOSITORY-TRANSITION.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/developer_onboarding/README.md
  3. <agent-tasks>/projects/developer_onboarding/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read the project wiki/design pages linked by this task before acting. They hold durable design intent and technical context.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/developer_onboarding/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Record the evidence required by the task and update it at the specified checkpoints. For routine low-risk work where no report is required, provide a concise evidence-based handoff at closeout. Never create a report solely to satisfy a generic template when the task and guardrails do not require one.
  In chat, provide only the report path and concise status; do not paste the report or raw command output.

Closeout: follow SESSION_CLOSEOUT.md only.
```

**IMPORTANT: Do not modify or abbreviate the text above.**
Copy it exactly as-is when dispatching this task to an agent.
This is the startup contract — every element is required.

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the sections below.
The dispatch interface above is ONLY the bootstrap instructions.


## Objective

After the read-only legacy repository audit is reviewed, prepare a concrete, owner-reviewable plan for transitioning the public WVU Libraries developer onboarding repository to a clean, current `main` branch while preserving the original repository history and retaining only verified useful material in the new onboarding content.

**Source repository:** https://github.com/wvulibraries/developer_onboarding

## Context and sequencing

This task is intentionally blocked until the initial read-only audit is completed and its findings are reviewed by the project owner:

- [Read-only audit of legacy developer onboarding](2026-12-16-HIGH-READ-ONLY-AUDIT-LEGACY-DEVELOPER-ONBOARDING.md)

The owner's current direction is a clean restart: establish new onboarding content on a new `main` branch, preserve the old content/history in an archival branch, and selectively carry forward material only when it is still useful and verified. This task plans that transition; it does not execute it.

## Scope

Prepare a transition proposal that covers:

1. Verified current repository state, default branch, branch protections, tags, history, contributors, licensing, and repository settings relevant to the transition.
2. A preservation strategy for the existing default branch and its full history, including a clearly named archival branch (proposed name: `archive/legacy-master`, subject to checking branch naming and existing refs).
3. A clean-start strategy for the new `main` branch, including whether an orphan branch is appropriate and the implications for commit history, attribution, licensing, and GitHub settings.
4. A content-selection matrix mapping each legacy file/resource to retain, rewrite, link, archive-only, or exclude, with evidence and rationale.
5. A proposed initial documentation structure and ownership/update expectations.
6. A safe, ordered execution and verification checklist, including rollback/recovery considerations and confirmation of the resulting GitHub default branch and protections.
7. A list of decisions that require explicit owner or WVU Libraries approval.

## Boundaries

- Read-only inspection and planning only.
- Do not create, rename, delete, or force-update branches.
- Do not change the GitHub default branch, branch protections, repository settings, visibility, or collaborators.
- Do not modify, commit, or push any content to the public source repository.
- Do not rewrite history or discard legacy material.
- Do not assume all legacy content should be copied forward.
- Do not create implementation tasks until the owner reviews and approves the transition proposal.
- Preserve the original source repository's state during this task.

## Deliverables

Create `projects/developer_onboarding/summaries/2026-12-16-REPOSITORY-TRANSITION-PLAN.md` containing:

- Current-state evidence and refs/SHAs inspected.
- Proposed archival branch and clean-main strategy.
- File-by-file content disposition linked to the audit.
- Proposed new documentation layout.
- Execution sequence, verification steps, risks, and recovery approach.
- Explicit decisions/permissions required before execution.

## Acceptance criteria

- [ ] The proposal is based on the completed and owner-reviewed audit.
- [ ] Existing history and useful institutional knowledge have a preservation path.
- [ ] The proposed new `main` is cleanly distinguished from the legacy archive.
- [ ] Every proposed carry-forward item has evidence and a reason.
- [ ] Licensing, attribution, contributor history, and repository settings are considered.
- [ ] Execution and recovery steps are concrete and independently verifiable.
- [ ] No source repository state was changed.
- [ ] No implementation task was created and no branch/default-branch transition was performed.

## Dependencies

**Blocked by:** Completion and owner review of `2026-12-16-HIGH-READ-ONLY-AUDIT-LEGACY-DEVELOPER-ONBOARDING.md`.  
**Blocks:** Any task that creates the new public `main`, archival branch, or changes repository defaults.  
**Related:** Junior developer onboarding and training plan.

## Progress / Resume

- **Done so far:** Draft created as future planning work.
- **Next step:** Wait for the initial audit and owner review.
- **Last verified fact:** The source repository's historical default branch is `master`; initial project notes identify other topic branches that require audit.
- **Owning session:** Project setup.
