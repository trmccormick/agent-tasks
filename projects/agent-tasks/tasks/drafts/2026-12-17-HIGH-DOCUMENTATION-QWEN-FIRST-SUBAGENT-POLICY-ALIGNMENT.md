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
Task: <agent-tasks>/projects/agent-tasks/tasks/backlog/current/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-SUBAGENT-POLICY-ALIGNMENT.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/agent-tasks/tasks/backlog/current/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-SUBAGENT-POLICY-ALIGNMENT.md
       git ls-files --error-unmatch projects/agent-tasks/tasks/backlog/current/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-SUBAGENT-POLICY-ALIGNMENT.md
     If the source is not tracked, stage the source first:
       git add projects/agent-tasks/tasks/backlog/current/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-SUBAGENT-POLICY-ALIGNMENT.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/agent-tasks/tasks/backlog/current/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-SUBAGENT-POLICY-ALIGNMENT.md \
              projects/agent-tasks/tasks/active/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-SUBAGENT-POLICY-ALIGNMENT.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/agent-tasks/tasks/active/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-SUBAGENT-POLICY-ALIGNMENT.md
       test ! -e projects/agent-tasks/tasks/backlog/current/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-SUBAGENT-POLICY-ALIGNMENT.md && test -f projects/agent-tasks/tasks/active/2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-SUBAGENT-POLICY-ALIGNMENT.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/agent-tasks/tasks -name "2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-SUBAGENT-POLICY-ALIGNMENT.md"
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

# TASK: Align the Qwen-first guidance with the read-only subagent policy and correct the Qwen description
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
`rules/SUBAGENT_POLICY.md` (provisional, 2026-12-14) limits subagents to read-only investigation and says implementation, task lifecycle moves and test execution are not authorized for subagents; implementation and testing run in a direct, human-approved session started from an approved task file. Commit `ea21e82e` added to `MODEL_SELECTION_GUIDE.md` a list of work that "defaults to Qwen", including test execution and mechanical file edits, without saying which execution surface applies. It also described the Qwen implementation agent as "Qwen 2.5-32B", which does not match the models in use (Qwen 3.6 27B and 35B, per `projects/agent-tasks/summaries/2026-12-12-PREMIUM-AGENT-OLLAMA-ORCHESTRATION-EXPERIMENTS.md`), and it left unclear that the model a dispatch actually used must be confirmed outside the agent's own report.

This task edits one file only. It does not change `rules/SUBAGENT_POLICY.md`.

---

## Problem Statement
A reader can conclude that subagents may run tests and edit files, which the current policy forbids; and the Qwen description names a model that is not in use and treats an agent's self-report as the record of which model ran.

**Current behavior**: the Qwen-default list does not distinguish subagent from direct-session work; the Qwen model line names an outdated model; transparency wording relies on the agent recording the model.
**Expected behavior**: each category states its execution surface consistent with `rules/SUBAGENT_POLICY.md`; the model line is accurate and notes how to confirm the model externally.

---

## Files Involved

### Primary Files — you will edit this
| File | Purpose | Key Section |
|---|---|---|
| `MODEL_SELECTION_GUIDE.md` | Model and agent selection guidance | "Qwen-First Execution Strategy" and the "Implementation Agent (Qwen)" role entry |

### Reference Files — read but do not edit
| File | Why You Need It |
|---|---|
| `rules/SUBAGENT_POLICY.md` | Defines what subagents may do; wording added must agree with it |
| `projects/agent-tasks/summaries/2026-12-12-PREMIUM-AGENT-OLLAMA-ORCHESTRATION-EXPERIMENTS.md` | Records the Qwen 3.6 tags and why self-reported identity is not evidence |

### Migration
- [x] No migration needed

---

## Implementation Steps

### Step 0 — Move task file to active/ and update status
Follow Step 0 of the Agent Dispatch Interface above exactly. Paste the `find` output (exactly one result, at the `active/` path) before continuing.

### Step 1 — State the execution surface under the Qwen-default list
In `MODEL_SELECTION_GUIDE.md`, immediately after the list under "Work Categories That Default to Qwen", add this paragraph exactly:

```
**Execution surface.** Repository exploration, file analysis, comparative analysis, git-history inspection, technical research and read-only checks may be dispatched as read-only subagents under `rules/SUBAGENT_POLICY.md` (provisional). Mechanical file edits, test execution, implementation and any change to the workspace or git state are not subagent work: they run in a direct Qwen session started by the human from an approved task file.
```

### Step 2 — Correct the Qwen model line
In the "Implementation Agent (Qwen)" role entry, replace the line beginning `- **Model Identifier**:` with:

```
- **Model Identifier**: Qwen 3.6 (27B or 35B, depending on host); record the actual Ollama tag used.
```

### Step 3 — Make confirmation external
In the same entry, replace the line beginning `- **Provider/Runtime**:` with:

```
- **Provider/Runtime**: Local Ollama. Which model and host actually ran a dispatch is confirmed from outside the agent (for example `ollama ps` on the inference host, or the Copilot usage meter); an agent's own statement of its model is Reported, not Verified. Record unconfirmed runs as "unconfirmed".
```

Leave the `- **Execution Transparency**:` line as is.

### Step 4 — Verify
```bash
git diff --stat
grep -n "Execution surface" MODEL_SELECTION_GUIDE.md
grep -c "Qwen 2.5-32B" MODEL_SELECTION_GUIDE.md
git diff --quiet -- rules/SUBAGENT_POLICY.md && echo UNCHANGED
```
Expected: exactly one file changed; one `Execution surface` match; the count prints `0`; `UNCHANGED` prints.

### Step 5 — Evidence and review request
Save a short evidence note (diff stat and command output) as Markdown in `projects/agent-tasks/summaries/`. In chat give only the path and a one-line status, then stop for reviewer assessment.

---


## 🔴 REVIEW GATE — STOP BEFORE COMMITTING (MANDATORY)
You MAY NOT commit, push, or mark any step complete until a reviewer has issued GO and the human has explicitly authorized commit and, separately, push. See TASK_TEMPLATE.md and REVIEW_AGENT_GUIDE.md. Save evidence in the evidence note; in chat give only its path and a one-line status.

---

## Acceptance Criteria
- [ ] The execution-surface paragraph is present, verbatim, and agrees with `rules/SUBAGENT_POLICY.md`
- [ ] The Qwen model and provider lines are replaced as specified; "Qwen 2.5-32B" no longer appears
- [ ] Exactly one file changed; `rules/SUBAGENT_POLICY.md` unchanged

---

## Stop Conditions — escalate to the human immediately if:
- A listed file differs materially from what this task describes (for example the section to edit is missing or already changed)
- The edit would require changing a file or section not listed under Primary Files
- Two passages in different documents conflict in a way this task does not resolve
- Same check fails after two attempts

---

## Documentation
- [x] No doc changes needed beyond the one file above

## Dependencies
**Blocked by**: none
**Blocks**: none
**Related tasks**: 2026-12-17-HIGH-DOCUMENTATION-QWEN-FIRST-GUIDANCE-REACHABLE-FROM-STARTUP (touches different files; either order)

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
