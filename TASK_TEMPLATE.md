# Task File Template

# ⚠️ VALIDATION REQUIREMENT:
# Every task file MUST include the "Agent Dispatch Interface" section immediately after YAML frontmatter.
# If this section is missing or incomplete, the task is NOT READY FOR DISPATCH.
# This is the critical contract between human and agent — it cannot be optional or skipped.
#
# BUILD-TIME VALIDATION (required before a draft is presented for review):
# The task author must copy the complete canonical Agent Dispatch Interface below,
# fill only the documented project/path substitutions, and verify that it appears
# immediately after YAML frontmatter. Compare the full block against this template;
# checking only for the heading is insufficient. Record "Agent Dispatch Interface:
# PASS" in the task-build handoff only after verifying every required line and Step 0.
# If absent, shortened, paraphrased, misplaced, or containing unresolved placeholders,
# record FAIL, correct it, and do not present the task as built or ready for review.
# Reviewers must independently repeat this check. A reviewer GO cannot waive a FAIL.

# ⚠️ TASK CREATION WORKFLOW:
# NEW TASKS START IN projects/[project]/tasks/backlog/drafts/ WITH status: draft.
# After independent review + human final review, the human sends the revised task to the
# designated final checker with the final-pass prompt. That handoff authorizes promotion on PASS.
# The checker verifies readiness and paths, then performs git mv to backlog/current/ by default;
# Qwen is eligible but is not a mandatory choice. See Rule 12 in rules/GUARDRAILS.md.
# Use a workstream/phase folder only when its README.md defines purpose, dependencies,
# dispatch order, and deployment/release sequence.

# Copy this file, rename it to describe the task, fill in all sections.
# Delete these instruction comments before saving.
# For NEW TASKS: Place in projects/[project]/tasks/backlog/drafts/ with status: draft.
# For PROMOTION: After the human reviews the revised task, sending it to the designated final checker with the final-pass prompt authorizes promotion on PASS. The checker verifies readiness and paths, then performs git mv to tasks/backlog/current/ by default; no second approval is required. Prefer a checker other than the creator/reviewers when practical; Qwen is eligible, not mandatory.
# If it belongs to a documented sequence, use that existing workstream/phase folder instead.
# Draft-path lifecycle: while a task is status: draft, its Task path and Step 0 paths may still identify its actual location under tasks/backlog/drafts/. Do not move it or rewrite those paths during independent review. After the human sends the revised task to the designated final checker with the final-pass prompt, the checker updates every path reference (Task path, Step 0 source/destination and verification commands, draft status note, footer, and workstream context) to the approved post-promotion backlog location, verifies the edits, then performs git mv and changes status to backlog. Reviewers must not treat draft-location paths as a defect or require premature path rewrites.
# Such a folder requires README.md defining purpose, scope, prerequisites, dispatch order,
# and deployment/release sequence/checkpoints. Do not create a folder for one standalone task.
# Preserve an established project-specific layout when its README/SESSION_GUIDANCE documents it.
#
# FILENAME CONVENTION — mandatory for all task files:
#   YYYY-MM-DD-PRIORITY-TYPE-DESCRIPTIVE-NAME.md
#
#   YYYY-MM-DD  = date the task was created (not assigned, not completed)
#   PRIORITY    = CRITICAL | HIGH | MEDIUM | LOW
#   TYPE        = bug-fix | feature | refactor | architecture | data | documentation | maintenance | infrastructure | research
#   research    = bounded investigation and evidence synthesis; implementation is excluded unless the task explicitly authorizes it.
#   NAME        = kebab-case, descriptive, no spaces
#
#   Examples:
#     2026-03-29-HIGH-REFACTOR-WORMHOLE-EXPANSION-SERVICE.md
#     2026-03-27-MEDIUM-FEATURE-FINANCIAL-TRANSACTION-MODEL.md
#     2026-03-30-LOW-DOCUMENTATION-BACKLOG-AUDIT-AND-RENAME.md
#
#   Why this matters:
#     - Date = recency signal. Stale tasks predate architecture decisions.
#     - Priority = triage at a glance without opening the file.
#     - No date prefix = task must be reviewed before assignment, may be obsolete.
#
# PROJECT WIKI AND TASK SIZING:
#   Read rules/WIKI.md and the relevant established project wiki pages before planning
#   or implementation. Consult workflows/task-review/README.md for the recommended review process and rules/ORCHESTRATION.md when coordinating subagents. Update the canonical wiki with verified, durable knowledge from
#   authorized work; link to it rather than duplicating background in tasks. Keep tasks
#   thin: one bounded objective, explicit scope/files and exclusions, real dependencies,
#   verified entry points, measurable acceptance criteria, targeted verification, and handoff.
#   Each implementation task must be independently executable and verifiable by one agent
#   without requiring another agent to pair with it. Organize larger features/areas together
#   in a workstream folder with a clear README (goal, scope, architecture/context, dependencies,
#   task sequence, integration/verification gates, release checkpoints). Grouping tasks in a
#   workstream does NOT mean dispatching them together: dispatch one bounded task at a time,
#   review the result, then proceed. Split oversized tasks rather than assigning a large feature
#   as one Qwen/local-agent job. Do not create parallel/ad hoc docs.
#   See rules/WIKI.md for documentation placement, maintenance, and legacy-app guidance.
#   For meaningful application implementation updates (code, dependencies, runtime,
#   configuration, integrations, data/import behavior, security, or operations), create
#   a dated engineering-history summary in docs/changes/ as standard closeout, including
#   for WVU maintenance work with no formal release. This is not release notes and does
#   not imply deployment or promotion. Index it from docs/changes/README.md and
#   docs/wiki/README.md; update current wiki facts separately. Mark not applicable for
#   planning/review-only work, routine mechanical fixes, or trivial wording changes.
#   Follow rules/CHANGE_LOG.md; do not preserve scratch investigation artifacts.
#   Keep approved work in backlog until the human dispatches it; active/ means work
#   has actually started. Split a goal only when distinct deliverables or dependencies
#   make separate tasks clearer. Agent/model selection is capability- and access-based,
#   not fixed to Qwen or any provider. See TASK_MODERNIZATION_AND_RETIREMENT.md.
#
# DISPATCH INTERFACE STRATEGY (CRITICAL):

# DISPATCH INTERFACE STRATEGY (CRITICAL):
#   The "Agent Dispatch Interface" section (immediately after YAML) is NOT optional scaffolding.
#   It is the CONTRACT between human and agent.
#   - Human fills it out completely BEFORE task is ready for dispatch
#   - Agent receives this exact text as their startup instructions
#   - If this section is missing or incomplete, the task is NOT READY
#   - Human must complete readiness checklist (above) before sending this to any agent
#   
#   The dispatch interface is a complete startup contract. Keep it limited to bootstrap and lifecycle instructions; do not put task-specific research or implementation details in it. The required template example below is intentionally longer than 2-4 lines and is the canonical form. It must contain:
#     - Agent role and project name
#     - Path to task file location
#     - Step 0 instructions (move task to active/, update status)
#     - Reference to any task-specific synthesis or pre-implementation check that is actually required
#   DO NOT put implementation details in the dispatch interface.
#   All that belongs in the task file sections below.
#   The interface is ONLY the startup contract.

# CREATOR / REVIEW INDEPENDENCE:
# Set creator to the person or agent that authored the task. The creator owns task
# maintenance and incorporates revisions requested by reviewers, but must not serve
# as an independent reviewer of that task. If another person makes substantive task
# revisions, track that during coordination and exclude them from that review round;
# a separate reviser field is not required at this time.
---
status: draft | backlog
resume: false
creator: "[person or agent who created the task]"
priority: HIGH
type: bug-fix # bug-fix | feature | refactor | architecture | data | documentation | maintenance | infrastructure | research
system_domain: AI_MANAGER | MANUFACTURING | TERRA_SIM | CONTROLLERS | UNITS | OTHER
mvp_alignment: [project-specific value defined in the project README] | OTHER
local_worker_safe: true | false
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**Path convention:** `<agent-tasks>` is the literal shorthand for `~/Documents/git/agent-tasks` on all three MacBooks. Do not substitute a username-specific absolute path or replace the tilde with `/Users/...`. Verify the checkout exists before dispatch; if absent, stop and report the exact expected path. Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, make only those bracketed task/project substitutions. Change nothing else.

```
You are **Implementation Agent**.

Project: [project_name]
Task: <agent-tasks>/projects/[project]/tasks/backlog/[BACKLOG_FOLDER]/[FILENAME].md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/[project]/tasks/backlog/[BACKLOG_FOLDER]/[FILENAME].md
       git ls-files --error-unmatch projects/[project]/tasks/backlog/[BACKLOG_FOLDER]/[FILENAME].md
     If the source is not tracked, stage the source first:
       git add projects/[project]/tasks/backlog/[BACKLOG_FOLDER]/[FILENAME].md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/[project]/tasks/backlog/[BACKLOG_FOLDER]/[FILENAME].md \
              projects/[project]/tasks/active/[FILENAME].md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/[project]/tasks/active/[FILENAME].md
       test ! -e projects/[project]/tasks/backlog/[BACKLOG_FOLDER]/[FILENAME].md && test -f projects/[project]/tasks/active/[FILENAME].md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/[project]/tasks -name "[FILENAME].md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/[project]/README.md
  3. <agent-tasks>/projects/[project]/SESSION_GUIDANCE.md (if the project has one)
  4. If [BACKLOG_FOLDER] is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read <project-repo>/docs/wiki/README.md first; it is the required project wiki and documentation index. Follow relevant links into docs/wiki/ and other docs/ material before acting. The project repository's root README.md must link to this index.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/[project]/summaries/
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


---

## 🟡 DRAFT STATUS NOTE (for tasks in tasks/backlog/drafts/)

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting independent review and the human's final review. It has NOT yet been approved for promotion or dispatch.

**Current State**: In `tasks/backlog/drafts/` (committed only when the human directs)  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to `tasks/backlog/current/` by default, or to the applicable documented workstream/phase folder  
**Do NOT dispatch implementation** until the designated checker has completed the authorized final pass and the task is in its approved backlog location with `status: backlog`. Approval does not itself dispatch or move the task to `active/`; it remains in backlog until the human dispatches it.

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

## 📝 HUMAN DRAFT REVIEW CHECKLIST (before authorizing the final readiness check)

**Applies only while `status: draft`. This records the human's substantive review; it does not direct the human to move the file. The final checker performs the authorized promotion after the human sends the final-pass handoff.**

After review agent has returned assessment:

- [ ] Acceptance Criteria are clear and measurable (no ambiguity)
- [ ] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [ ] Dependencies listed and verified against status.md (all prerequisites exist)
- [ ] No contradictions in the task specification
- [ ] Architecture aligns with current codebase patterns (review agent verified)
- [ ] Review agent disposition is GO (not REVISE or STOP)

**Once satisfied:** Send the revised task to the designated final checker with `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`. That handoff authorizes promotion on PASS. Do not perform a separate manual move or require a second approval after PASS.

---

## 🔴 CRITICAL: Task Readiness Checklist (final repository verification before promotion; reconfirm before implementation dispatch)

**The checklist is completed by the designated final checker with repository access after the human's review and final-pass handoff, before the task moves out of drafts. The checker owns this verification record: do not leave a box unchecked merely because the author did not check it. Verify each item against direct evidence; correct safe in-scope defects and re-verify. Human authorization or reviewer GO does not itself prove an item passes. The human's handoff of the revised task for the final pass authorizes promotion if all checks pass; no second approval is required.**

- [ ] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [ ] All Step 0-N instructions are clear and actionable (not vague)
- [ ] A synthesis/evidence report template is provided only if this task's risk or workflow requires one; otherwise mark N/A
- [ ] No unresolved placeholders remain in any included task-specific steps
- [ ] All concrete paths claimed as existing files/directories are verified; investigation leads are labeled as unverified
- [ ] Relevant architecture constraints are linked to the project wiki and any task-specific gotchas are concise
- [ ] Acceptance criteria are measurable and proportionate to the task
- [ ] Dependencies and Blocked/Blocks relationships are stated only where they are real; otherwise mark none

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, report the exact gap, and leave the task in `backlog/drafts/` with `status: draft`. If all items pass, promote under the authorization already conveyed by the human's final-pass handoff; do not request another approval.

**Task is NOT READY for promotion or implementation dispatch until all checkboxes are completed.**

---


# TASK: [Short descriptive title]
**Status**: BACKLOG | ACTIVE | BLOCKED | COMPLETED
**Priority**: CRITICAL | HIGH | MEDIUM | LOW
**Type**: bug-fix | feature | refactor | architecture | data | documentation | maintenance | infrastructure | research
**Created**: YYYY-MM-DD
**Last Updated**: YYYY-MM-DD

---

## Agent Assignment (Human-filled, not seen by agents)

**Assigned To**: [agent/session selected by the human for this dispatch]
**Why This Agent**: [capabilities, access, context, urgency, availability, or cost considerations, if useful]
**Local attempts before cloud**: [optional; use only when relevant]
**Supervision Level**: [watched carefully | standard | autonomous OK]

**Supervision Legend**:
- Watched carefully = all agents on first dispatch of a task
- Standard = local Qwen (Copilot) on well-specified repeat task types
- Autonomous OK = not currently used — all tasks require human approval before commit

> **No fixed primary executor.** The human selects the agent/model and environment based on task requirements, actual access, capability, urgency, availability, cost, reliability, and coordination effort. A local or cloud agent may be suitable; repository verification requires actual repository access.

---

## Prerequisites — READ FIRST (Sequential Order)

1. **Workflow and universal rules**: `/path/to/agent-tasks/README.md` and `/path/to/agent-tasks/rules/GUARDRAILS.md`
2. **Knowledge and task-specific rules**: `/path/to/agent-tasks/rules/WIKI.md`, the relevant project wiki pages, and `/path/to/agent-tasks/workflows/task-review/REVIEW_WORKFLOW.md` or `rules/ORCHESTRATION.md` when applicable
3. **Project Guide**: `/path/to/agent-tasks/projects/[project]/README.md` and `SESSION_GUIDANCE.md` when present
4. **This Task File**: Read in full before moving it to active or taking action

> Follow the project's required startup sequence. Create a synthesis report only when the task, project guidance, risk, or human handoff requires it; follow the specified checkpoint.

---

## Context
[2-4 sentences explaining what this part of the system does and why this task exists.]

**Relevant Architecture Docs** — read before starting:
- `~/Documents/git/agent-tasks/rules/DECISIONS.md` — locked architectural decisions
- `~/Documents/git/agent-tasks/rules/GUARDRAILS.md` — execution rules
- `docs/[path]/[file].md` — [one line on what it covers]

> If a doc doesn't exist for this area, do not create one during this task.
> Flag the gap in your completion report instead.

---

## Critical Information for This Task

### Credentials (if needed)
| Field | Value | Notes |
|-------|-------|-------|
| Username/Email | `[email]` | [shared/unique/one-time] |
| Password | `[password]` | [scope — what systems can this access] |
| API Key | `[key]` | [environment — prod/staging/local] |
| URL/Endpoint | `https://[url]` | [usage — where to test] |

> Credentials are pre-seeded. DO NOT create new users unless explicitly instructed.

### Architecture Gotchas (Critical to understand BEFORE starting)

⚠️ **GOTCHA 1**: [What NOT to do]
- ❌ Wrong: [example of wrong approach]
- ✅ Right: [example of correct approach]
- Why: [explanation]

⚠️ **GOTCHA 2**: [What NOT to do]
- ❌ Wrong: [example]
- ✅ Right: [example]
- Why: [explanation]

### Multi-Domain / Multi-Tenant Routing (if applicable)

| Domain/Route | Purpose | What Features Available | What NOT Available |
|---|---|---|---|
| Admin domain | System config, tenant creation | User management, settings | NO feature work, NO content repos |
| Tenant domain | Repository operations | Works, collections, batch edit | NO system config |

> If confused, ask: "Which domain am I supposed to be testing on?" If you're getting 404 or permission errors, you may be on the wrong domain.

---

## Optional: Status Synthesis / Evidence Report (when required by task or risk)

Use this report when the selected task, project guidance, risk level, or human handoff requires a written pre-implementation synthesis. It is not a universal gate. When required, create it after dispatch Step 0 and before the work it is intended to gate. Update it at the checkpoints specified by the task.

**Synthesis Report Template** (save as MD file; do not paste the report or raw command output into chat):
```markdown
## STATUS SYNTHESIS REPORT

**Task**: [name from filename]
**Status**: [backlog → active → completed]
**Date**: YYYY-MM-DD

### Stage 1 — Initial understanding and Step 0
[Record exact Step 0 Git commands/results, source/destination verification, YAML status, task objective, boundaries, unknowns, and planned evidence.]

### Stage 2 — Investigation findings (complete before implementation)
[Record verified source paths, investigation/reproduction evidence, root cause or unresolved status, proposed correction, exact edit paths, and test plan. Obtain a decision only when the task or applicable approval rules require one.]

### Stage 3 — Implementation and verification
[After implementation, append actual changes, exact test commands/results, runtime evidence, acceptance disposition, documentation updates, and remaining issues.]

### What I'm About to Do
[2-3 sentences: the goal, verification method, and success criteria]

### Files I'll Reference
| File | Purpose | Status |
|---|---|---|
| `path/to/file` | [description] | [not started / pending / done] |

### Prerequisites Completed
- ✅ Step 0: Task file moved to active/ with git mv (find output recorded in this report)
- ✅ Step 0: YAML status updated from backlog → active
- ✅ Read README.md EXECUTOR section
- ✅ Read project guide
- ✅ Read this task file
- ✅ Understand architecture gotchas above
- ✅ Know which domain/credentials to use

### Expected Outcomes
[Exact description of what "done" looks like]

### Critical Gotchas I Will Avoid
- ❌ [wrong approach] — instead ✅ [right approach]
- ❌ [wrong approach] — instead ✅ [right approach]

---

**SYNTHESIS COMPLETE.** Ready to proceed with [PRIORITY 1 / PRIORITY 2 / etc].
```

If this task requires the report, provide its path and a concise status update. Do not wait for an extra approval unless the task, project guidance, risk, or human handoff explicitly establishes that gate.

---

## 🔴 REVIEW GATE — STOP BEFORE COMMITTING (MANDATORY)

**You MAY NOT commit, push, or mark any task step as "complete" until BOTH of the following conditions are met:**

1. **Reviewer has issued a GO disposition** — a reviewer has assessed your work and disposed it as one of: `GO`, `REVISE`, or `STOP`. See REVIEW_AGENT_GUIDE.md for reviewer authority definitions.
2. **Human authorization** — Requires an explicit human message that authorizes commit (for example, 'commit it') and an explicit human message that authorizes push (for example, 'push it'). Authorization to commit does not imply authorization to push, and authorization to push does not imply authorization to commit.

Confirming a command in an agent's own approval prompt counts as authorization only after a reviewer GO is on record and the human explicitly authorizes that particular operation; before a GO, a click does not authorize commit or push.

### What This Means In Practice

| You CAN do | You CANNOT do |
|---|---|
| Implement changes per task instructions | Commit/push/mark-complete without both conditions above |
| Run tests and verify your changes locally | Assume reviewer GO is sufficient to proceed to commit |
| Create synthesis and evidence artifacts | Proceed to the next task step if review disposition is REVISE or STOP |
| Report results and request review | Override a reviewer's REVISE or STOP disposition |

### Review-Gate Workflow

1. **Complete all implementation and verification steps** listed below this section
2. **Create evidence artifacts** (test output, synthesis reports)
3. **STOP** — save all evidence in the synthesis/evidence report. In chat, provide only the report path and a concise update stating: *"Implementation and verification are complete. Requesting reviewer assessment."* Do not paste the report or raw command output into chat.
4. **Wait for reviewer disposition** (GO / REVISE / STOP)
5. If **REVISE**: address the listed issues, re-test, return to step 3
6. If **STOP**: do not proceed; await human guidance
7. If **GO**: wait for an explicit human message that authorizes commit. Push needs a separate, later human message that authorizes push.
8. Once **both** conditions are satisfied: proceed to Commit Instructions below

> **This checkpoint is NOT optional.** It applies to all implementation tasks regardless of size or perceived risk. The reviewer does not commit directly; only the human authorizes commits.

---

## Problem Statement
[Exact description of what is wrong or missing.]

**Error output** (if applicable):
```
[paste exact error here]
```

**Current behavior**: [what happens now]
**Expected behavior**: [what should happen]

---

## Files Involved

### Primary Files — you will edit these
| File | Purpose | Key Method/Section |
|---|---|---|
| `app/models/[file].rb` | [what it does] | `#method_name` line ~N |
| `app/services/[file].rb` | [what it does] | `#method_name` line ~N |
| `spec/[path]/[file]_spec.rb` | [what it tests] | line ~N |

### Reference Files — read but do not edit
| File | Why You Need It |
|---|---|
| `spec/factories/[file].rb` | [e.g. factory structure for this model] |
| `data/json-data/[path]/[file].json` | [e.g. operational data structure] |

### Migration (if needed)
- [ ] No migration needed
- [ ] Migration needed: `[describe the schema change]`

**If migration needed: follow GUARDRAILS Rule 2 before proceeding.**

---

## Implementation Steps

> ⚠️ **BEFORE YOU START**: Read the task and complete Step 0. If this task requires a pre-implementation synthesis, complete it at the specified checkpoint before Step 1. Do not invent an additional approval gate.

All agents: follow these steps exactly in order.
- Do not skip steps or reorder them.
- Do not proceed to the next step if the current step has not produced a clean result.
- Debug prints OK for complex callbacks — add temporary `puts` statements, remove after verification.

### Step 0 — Move task file to active/ and update status (MANDATORY FIRST STEP)

After reading the task and confirming the dispatch, perform this lifecycle move before implementation. Do not move a task merely because it is approved; the human's dispatch authorizes the move.

```bash
# From inside agent-tasks repo root:
git mv projects/[project]/tasks/backlog/[BACKLOG_FOLDER]/[FILENAME].md \
       projects/[project]/tasks/active/[FILENAME].md
```

Then open the moved file and change the YAML status field:
```
status: backlog  →  status: active
```

Then verify only one copy exists:
```bash
find <agent-tasks>/projects/[project]/tasks \
     -name "[FILENAME].md"
```

**Paste the output of the find command in chat before proceeding.**
Expected: exactly one result, at the `active/` path.

> ❌ Do NOT proceed if two results appear — stop and report both paths to the human. Do not delete, move or overwrite either copy.
> ❌ Do NOT use cp or plain mv — always git mv for tracked files.

### Step 1 — [action]
[Exact description of what to do]

```ruby
# before
def example_method
  old_code
end

# after
def example_method
  new_code
end
```

### Step 2 — [action]
[Exact description]

### Step 3 — Verify

[Use the exact project-documented command(s) and environment from the project's SESSION_GUIDANCE.md. State the expected result and evidence to capture. Never assume Docker, Rails, RSpec, container names, working directories, or host commands; never fabricate test results.]

### Step 4 — Synthesis / Evidence Update (when required)

```
SYNTHESIS REPORT
Spec: [file:line]
Error: [exact message]
Expected: [value]
Got: [value]

ROOT CAUSE
[one paragraph]

PROPOSED FIX
[exact code change]

RISK
[any shared code affected]

READY TO APPLY? — waiting for approval
```

Do not commit until the user explicitly approves.

---

## Acceptance Criteria
- [ ] [specific measurable outcome]
- [ ] Targeted verification completed with recorded results
- [ ] Relevant regression checks completed where required by the task/project guidance
- [ ] Any broader validation requirement and its authorized owner are stated

---

## Stop Conditions — escalate to user immediately if:
- Fix causes new failures in specs you did not touch
- Same failure persists after two attempts
- Root cause is in a shared concern, base class, or factory used across many specs
- A database migration is needed that wasn't anticipated
- Any architectural decision is required
- Fix requires changing more files than the task specifies

---

## Commit Instructions

> ⚠️ **PRE-COMMIT CHECK**: Before running ANY of the commands below, confirm:
> - [ ] Reviewer has issued GO disposition (not just pending)
> - [ ] Human has explicitly authorized the command I am about to run (commit or push) in a message that names it
> - [ ] Both conditions documented in your completion report
>
> If either condition is unmet, DO NOT proceed. Wait for the missing authorization.

Run Git commands in the repository environment specified by the project's SESSION_GUIDANCE.md; do not assume Git runs inside or outside a container:
```bash
git add [specific files only — never git add .]
git commit -m "[type]: [spec/file name] — [brief description of root cause and fix]"
git push
```

**Task file move on completion:**
```bash
# Tracked file (already committed): use git mv
git mv projects/[project]/tasks/active/[FILENAME] projects/[project]/tasks/completed/[YYYY-MM]/[FILENAME]

# New/untracked file: stage the source first, then move with Git
git add projects/[project]/tasks/active/[FILENAME]
git mv projects/[project]/tasks/active/[FILENAME] projects/[project]/tasks/completed/[YYYY-MM]/[FILENAME]

git commit -m "chore: move [FILENAME] to completed/"
```

---

## Documentation
- [ ] No doc changes needed
- [ ] Update `docs/[path]/[file].md` — [what to update]
- [ ] Flag doc gap: [description] — do not create the doc, add to backlog instead

---

## Dependencies
**Blocked by**: [task file name or "none"]
**Blocks**: [task file name or "none"]
**Related tasks**: [task file name or "none"]

## Git Branch Setup (required for every implementation task)

**Task starting/base branch**: [exact existing branch verified for this task]

> Follow [`rules/BRANCH_LIFECYCLE.md`](rules/BRANCH_LIFECYCLE.md) for repositories established on the standardized version-transition workflow. Record the exact task base branch and SHA, integration target, release target, and whether this repository follows that workflow or a documented project-specific alternative. On the standardized workflow, task branches start from verified `develop`; reviewed task branches enter `develop` only after explicit human approval; promotion to `main` is a separate, explicitly authorized release decision. Do not normalize an unestablished repository or guess its base. Before any branch operation, inspect local/remote refs, checkout, working tree, histories, default branch/protections, and preserve existing work. Never reset, force-push, discard, or silently delete branches. If the correct base or represented version is unclear, stop and ask. Do not commit, push, merge, or deploy without the required authorization.

## Workstream / Phase Context (only when this task belongs to a documented phase)
**Phase folder**: [exact backlog phase folder, or "none"]
**Phase README**: [path to the phase README, or "none"]
**Phase integration branch**: [exact branch name, or "none"]
**Position in phase sequence**: [task order/dependency, or "standalone"]

## Development and Review Path
**Local verification**: [specific local check or test]
**Development/review environment**: [exact environment and how this task branch will be reviewed]
**Review confirmation**: [who verifies the result and what confirms it is resolved]
**PR target**: [exact target branch; must be explicit]

> Every task is implemented on its own feature branch from the task's named starting/base branch. The task/project guidance defines the review environment and integration target. These are planning instructions, not authorization to commit, push, switch shared environments, merge, or deploy.

---

## Progress / Resume

*Updated by the session whenever it stops before the task is finished (SESSION_CLOSEOUT.md section 2a).*

- **Done so far:**
- **Next step:**
- **Last verified fact (with command):**
- **Local-only commits (`git log --oneline origin/main..HEAD`):**
- **Owning session / window label:**

---

## Completion Report
*Filled in by the implementing agent after completion*

**Completed by**: [agent name]
**Completion date**: YYYY-MM-DD
**Final test result**: X examples, Y failures
**Evidence basis:** [direct verification / review of pasted evidence / reported by agent / human assertion] — [one-line source or note when not direct verification]

### What was changed
- `[file]` — [description of change]

### Issues discovered
[Any problems found during implementation that weren't in the original task]

### Follow-up tasks needed
[Any new backlog items identified — do not create the files, just list them here]

### Lessons learned
[What worked, what didn't, what future tasks in this area should know]

---

## Handoff Summary
*Filled in at end of session — one scannable line for next agent*

HANDOFF SUMMARY: [files updated] | [structural changes] | [next action needed]
