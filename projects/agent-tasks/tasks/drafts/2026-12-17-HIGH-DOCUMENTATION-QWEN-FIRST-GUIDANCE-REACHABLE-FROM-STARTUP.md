---
status: draft
resume: false
priority: HIGH
type: documentation
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
created: 2026-12-17
last_updated: 2026-12-17
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```

You are **Implementation Agent**.

Project: agent-tasks
Task: <agent-tasks>/projects/agent-tasks/tasks/backlog/current/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-GUIDANCE-REACHABLE-FROM-STARTUP.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/agent-tasks/tasks/backlog/current/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-GUIDANCE-REACHABLE-FROM-STARTUP.md
       git ls-files --error-unmatch projects/agent-tasks/tasks/backlog/current/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-GUIDANCE-REACHABLE-FROM-STARTUP.md
     If the source is not tracked, stage the source first:
       git add projects/agent-tasks/tasks/backlog/current/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-GUIDANCE-REACHABLE-FROM-STARTUP.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/agent-tasks/tasks/backlog/current/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-GUIDANCE-REACHABLE-FROM-STARTUP.md \
              projects/agent-tasks/tasks/active/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-GUIDANCE-REACHABLE-FROM-STARTUP.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/agent-tasks/tasks/active/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-GUIDANCE-REACHABLE-FROM-STARTUP.md
       test ! -e projects/agent-tasks/tasks/backlog/current/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-GUIDANCE-REACHABLE-FROM-STARTUP.md && test -f projects/agent-tasks/tasks/active/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-GUIDANCE-REACHABLE-FROM-STARTUP.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/agent-tasks/tasks -name "2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-GUIDANCE-REACHABLE-FROM-STARTUP.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/agent-tasks/README.md
  3. <agent-tasks>/projects/agent-tasks/SESSION_GUIDANCE.md (if the project has one)
  4. If current is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read the project wiki/design pages linked by this task before acting. They hold durable design intent and technical context.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/agent-tasks/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Record the evidence required by the task and update it at the specified checkpoints. For routine low-risk work where no report is required, provide a concise evidence-based handoff at closeout. Never create a report solely to satisfy a generic template when the task and guardrails do not require one.
  In chat, provide only the report path and concise status; do not paste the report or raw command output.

Closeout: follow SESSION_CLOSEOUT.md only.
```

**IMPORTANT: Do not modify or abbreviate the text above.**

---

## 🟡 DRAFT STATUS NOTE

In draft; awaiting independent review and the human's final review. Not approved for promotion or dispatch. Paths in the dispatch block name the post-promotion location (`tasks/backlog/current/`); the draft file currently lives in `projects/agent-tasks/tasks/drafts/`. The final checker updates paths on promotion per TASK_TEMPLATE.md.

---

# TASK: Make the Qwen-first delegation guidance reachable from current startup documents
**Status**: DRAFT
**Priority**: HIGH
**Type**: documentation
**Created**: 2026-12-17
**Last Updated**: 2026-12-17

---

## Agent Assignment (Human-filled, not seen by agents)
**Assigned To**: [human to select]
**Supervision Level**: watched carefully (first dispatch)

---

## Context
Commit `ea21e82e` added Qwen-first delegation guidance (`MODEL_SELECTION_GUIDE.md` § "Qwen-First Execution Strategy"), a new `DISPATCH_QUALITY_STANDARD.md`, and a new "Delegation Strategy: Qwen-First Execution" section in `PLANNER_ROLE_BOUNDARIES.md`. Two reachability problems follow:
1. `PLANNER_ROLE_BOUNDARIES.md` carries a banner at the top: "Historical role reference — not current authority". Policy placed in that file is, by its own banner, not to be followed.
2. `DISPATCH_QUALITY_STANDARD.md` is referenced only from `PLANNER_ROLE_BOUNDARIES.md` and `REVIEW_AGENT_GUIDE.md`; no current startup document points to it.

This task fixes reachability only. It does not change what the guidance says, and it does not change `rules/SUBAGENT_POLICY.md` (a separate task covers the subagent read-only wording).

---

## Problem Statement
Orchestrating agents will not see the new guidance, because the only startup documents that list what to read do not mention it, and the one place that does state it is marked not-authoritative.

**Current behavior**: the delegation section lives in a file marked historical; the dispatch standard is unreferenced from startup documents.
**Expected behavior**: current startup documents point to the existing guidance with one short line each, and the historical file points to the same guidance instead of restating it.

---

## Files Involved

### Primary Files — you will edit these
| File | Purpose | Key Section |
|---|---|---|
| `PLANNER_ROLE_BOUNDARIES.md` | Historical role reference | The section titled "Delegation Strategy: Qwen-First Execution" |
| `prompts/PREMIUM_AGENT_SUBAGENT_ORCHESTRATION_START.md` | Generic premium orchestrator startup prompt | "## 5. Manage premium usage responsibly" |
| `PLANNING_AGENT_SESSION_START.md` | Planning session start | "## Optional — Investigation subagents" |

### Reference Files — read but do not edit
| File | Why You Need It |
|---|---|
| `MODEL_SELECTION_GUIDE.md` | Holds the Qwen-First Execution Strategy section being pointed to |
| `DISPATCH_QUALITY_STANDARD.md` | The dispatch package standard being pointed to |
| `rules/SUBAGENT_POLICY.md` | Must remain unchanged; the pointer text must not contradict it |

### Migration
- [x] No migration needed

---

## Implementation Steps

### Step 0 — Move task file to active/ and update status
Follow Step 0 of the Agent Dispatch Interface above exactly. Paste the `find` output (exactly one result, at the `active/` path) before continuing.

### Step 1 — Replace the delegation section in the historical file with a pointer
In `PLANNER_ROLE_BOUNDARIES.md`, replace the body of the section "Delegation Strategy: Qwen-First Execution" with exactly:

```
Current delegation guidance is in `MODEL_SELECTION_GUIDE.md` (section "Qwen-First Execution Strategy") and dispatch package requirements are in `DISPATCH_QUALITY_STANDARD.md`. This file is a historical reference and does not restate them.
```

Keep the section heading. Do not edit the historical banner, the "Effective" line, or any other text in the file. (Decision recorded here for the reviewer: the section is replaced because the file's banner says it is not current authority; the reviewer may challenge this.)

### Step 2 — Point the premium startup prompt at the guidance
In `prompts/PREMIUM_AGENT_SUBAGENT_ORCHESTRATION_START.md`, at the end of section "## 5. Manage premium usage responsibly", add one paragraph:

```
Before dispatching, read `MODEL_SELECTION_GUIDE.md` (section "Qwen-First Execution Strategy") for which work defaults to local agents, and `DISPATCH_QUALITY_STANDARD.md` for the dispatch package fields. Subagent dispatches remain subject to `rules/SUBAGENT_POLICY.md`.
```

### Step 3 — Point the planning start document at the dispatch standard
In `PLANNING_AGENT_SESSION_START.md`, in the section "## Optional — Investigation subagents", add `DISPATCH_QUALITY_STANDARD.md` to the optional reading, alongside `rules/SUBAGENT_POLICY.md`, with the same condition (only sessions that will dispatch subagents). Do not add either file to mandatory reading.

### Step 4 — Verify
```bash
git diff --stat
grep -n "DISPATCH_QUALITY_STANDARD" PLANNER_ROLE_BOUNDARIES.md prompts/PREMIUM_AGENT_SUBAGENT_ORCHESTRATION_START.md PLANNING_AGENT_SESSION_START.md
grep -c "Qwen handles these activities by default" PLANNER_ROLE_BOUNDARIES.md
git diff --quiet -- rules/SUBAGENT_POLICY.md MODEL_SELECTION_GUIDE.md DISPATCH_QUALITY_STANDARD.md && echo UNCHANGED
```
Expected: exactly three files changed; the grep lists a match in each; the count line prints `0` (the activity list is gone from the historical file); `UNCHANGED` prints.

### Step 5 — Evidence and review request
Save a short evidence note (the diff stat and the command output above) as a Markdown file in `projects/agent-tasks/summaries/`. In chat give only the path and a one-line status, then stop for reviewer assessment.

---


## 🔴 REVIEW GATE — STOP BEFORE COMMITTING (MANDATORY)
You MAY NOT commit, push, or mark any step complete until a reviewer has issued GO and the human has explicitly authorized commit and, separately, push. See TASK_TEMPLATE.md and REVIEW_AGENT_GUIDE.md. Save evidence in the evidence note; in chat give only its path and a one-line status.

---

## Acceptance Criteria
- [ ] `PLANNER_ROLE_BOUNDARIES.md` no longer lists the Qwen-default activities and instead points to the two current documents; its banner is unchanged
- [ ] The premium startup prompt and the planning start document each point to the guidance with the wording above
- [ ] Neither file was added to mandatory reading
- [ ] `rules/SUBAGENT_POLICY.md`, `MODEL_SELECTION_GUIDE.md`, `DISPATCH_QUALITY_STANDARD.md` are unchanged
- [ ] Exactly three files changed

---

## Stop Conditions — escalate to the human immediately if:
- A listed file differs materially from what this task describes (for example the section to edit is missing or already changed)
- The edit would require changing a file or section not listed under Primary Files
- Two passages in different documents conflict in a way this task does not resolve
- Same check fails after two attempts

---

## Documentation
- [x] No doc changes needed beyond the three files above
- [ ] Flag gaps found; do not create new documents

## Dependencies
**Blocked by**: none
**Blocks**: none
**Related tasks**: 2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-SUBAGENT-POLICY-ALIGNMENT (touches different files; either order)

---

## Commit Instructions

Do not commit or push until a reviewer has issued GO and the human has explicitly authorized each operation in a message naming it. The agent-tasks repository stays on `main`; do not create branches. Stage specific files only (never `git add .`). Run git on the host only.

---

## Git Branch Setup and Development PR Path
Not applicable: this is a documentation task in the agent-tasks repository, which stays on `main`. No application repository is involved.

## Workstream / Phase Context
**Phase folder**: none
**Position in phase sequence**: standalone (see Dependencies)

## Development and Review Path
**Local verification**: the `grep` and `git diff --stat` checks in Step 3
**Review confirmation**: a reviewer other than the executing agent reads the diff and issues GO / REVISE / STOP
**PR target**: none (direct to `main` after authorization)

---

## Progress / Resume

- **Done so far:**
- **Next step:**
- **Last verified fact (with command):**
- **Local-only commits (`git log --oneline origin/main..HEAD`):**
- **Owning session / window label:**

---

## Completion Report
*Filled in by the executing agent*

**Completed by**:
**Completion date**:
**Evidence basis:**

### What was changed
### Issues discovered
### Follow-up tasks needed
### Lessons learned

---

## Handoff Summary
