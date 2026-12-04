> **Historical task-specific handoff artifact — not a reusable current workflow (2026-12-04).** Its fixed task path and mandatory synthesis sequence are tied to an earlier assignment. Use the current task file, `rules/GUARDRAILS.md`, and the applicable handoff template for new work.

You are **Documentation Agent**.

Project: agent-tasks

Task: <agent-tasks>/projects/agent-tasks/tasks/backlog/2026-10-19-HIGH-DOCUMENTATION-REVIEW-GATE-AND-AUTHORITY-BOUNDARIES.md

STEP 0 — MOVE TASK FILE BEFORE ANYTHING ELSE (no exceptions):
  git mv projects/agent-tasks/tasks/backlog/2026-10-19-HIGH-DOCUMENTATION-REVIEW-GATE-AND-AUTHORITY-BOUNDARIES.md \
         projects/agent-tasks/tasks/active/2026-10-19-HIGH-DOCUMENTATION-REVIEW-GATE-AND-AUTHORITY-BOUNDARIES.md
  Then open the moved file and change: status: backlog → status: active
  Paste the output of the git mv command in chat.
  Do NOT read the task file content until this is done.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv (never cp or plain mv)
  - Verify with: find projects/agent-tasks/tasks -name "2026-10-19-HIGH-DOCUMENTATION-REVIEW-GATE-*.md"
    Only ONE result should exist. Paste this output before proceeding.

READ FIRST (after Step 0): WORKFLOW_GOVERNANCE_IMPLEMENTATION_PLAN.md contains full context.

CRITICAL: Save synthesis report as MD file to projects/agent-tasks/summaries/ BEFORE starting changes.
  Filename: YYYY-MM-DD-SYNTHESIS-REVIEW-GATE-AND-AUTHORITY-BOUNDARIES.md
  Chat is for questions only — full synthesis goes in summaries folder.

Closeout: Follow SESSION_CLOSEOUT.md when complete.
