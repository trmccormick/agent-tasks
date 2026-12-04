# Simple Handoff Template
**Use this for straightforward task assignments — copy and paste into chat**

⚠️ **CRITICAL**: Do NOT expand this template. Keep exactly this format. All extra information belongs IN the task file, not in the handoff.

⚠️ **PREREQUISITE**: Task file MUST be in an approved backlog folder with `status: backlog` before using this template. The default is `tasks/backlog/current/`; a documented workstream/phase folder may be used when its README defines the task sequence.  
If task is in `tasks/backlog/drafts/` with `status: draft`, it is NOT ready for dispatch. Human must first:
1. Get review agent assessment from git
2. Approve move to `tasks/backlog/current/` by default, or to the applicable documented workstream/phase folder  
3. Change YAML status: draft → backlog

Only then use this handoff template.

---

Before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root), and fill the bracketed fields.

```
You are the [ROLE: Research/Architecture | Implementation | Planning | Review] Agent.

Project: [project_name]

Task file (backlog): <agent-tasks>/projects/[project_name]/tasks/backlog/[BACKLOG_FOLDER]/[TASKFILE].md

If `[BACKLOG_FOLDER]` is a workstream/phase folder, read its `README.md` and follow its dispatch order before moving the task to active. If it is a phase, also use the exact feature branch recorded there; all tasks in that phase share that branch. For a standalone task in `current/`, follow the project's normal development branch (normally `develop`) and its local verification → push → development-VM review → PR-to-`main` path. For a phase, stay on its recorded feature branch; the phase README defines whether review happens by switching the VM to that branch or by integrating it into `develop` for final polish.

READ FIRST:
1) <agent-tasks>/README.md
2) <agent-tasks>/rules/GUARDRAILS.md
3) The task file above, then move it to active/ and update status to active.

REQUIRED: Create the STATUS SYNTHESIS REPORT in the task file before making any changes, then wait for human approval.
```

---

## ⚠️ ANTI-PATTERNS — DO NOT DO THIS

**❌ DO NOT add extra context:**
```
...task file above, then move it to active/ and update status to active.

⚠️ Note: This task involves the cryo port integration, which has known issues...
```
→ Context belongs in task file, not handoff

**❌ DO NOT add implementation hints:**
```
...wait for human approval.

Here's what you'll likely need to do:
- First read the strategy_selector.rb file
- Check the terraform variables...
```
→ Implementation details belong in task file synthesis template

**❌ DO NOT add prerequisite explanation:**
```
...rules/GUARDRAILS.md

This task builds on previous work where we implemented...
```
→ Prerequisite context belongs in task file "Prerequisites" section

**❌ DO NOT "save time" by adding extra bulletpoints:**
```
REQUIRED: Create STATUS SYNTHESIS REPORT. Also:
- Verify Docker is running
- Check that database is migrated
- Run targeted RSpec only
```
→ All these belong in GUARDRAILS.md or task file; handoff stays minimal

---

## When to Use This Template

✅ **Use SIMPLE_HANDOFF_TEMPLATE when:**
- Task scope is clear and well-defined in the task file
- No additional context needed beyond the task file
- Agent role is straightforward (Research, Implementation, Review, Planning)
- Handoff fits in one screen without scrolling

❌ **Use HANDOFF_TEMPLATE.md (advanced) when:**
- Task requires multi-step coordination or sequencing
- Complex architectural decisions or gotchas not covered in task file
- Multiple prerequisite files or external context needed
- Risk of confusion about scope or approach

---

## Template Fields

| Field | Example | Notes |
|-------|---------|-------|
| `[ROLE]` | Research/Architecture, Implementation, Planning, Review | Must match a role in README.md |
| `[project_name]` | galaxy_game, samvera_hyku, wvulibraries_acda_portal | Project folder name |
| `[BACKLOG_FOLDER]` | `current` (default), or an established phase/workstream folder | Use `current` unless a folder README defines a coordinated sequence |
| `[TASKFILE]` | 2026-06-26-HIGH-RESEARCH-STRATEGY-SELECTOR-ESCALATION.md | Full filename with date prefix |

---

## Critical Rules

1. **No extra information** — Agent reads full context from task file and README
2. **No duplication** — Everything except role/project/path goes IN the task file
3. **Concise** — Fits on one screen (mobile-friendly)
4. **Copy-paste ready** — Works across chat sessions without editing
5. **Synthesis gate mandatory** — Agent saves STATUS SYNTHESIS REPORT as MD file to summaries folder before doing work and waits for approval

---

## Example

```
You are the Implementation Agent.

Project: galaxy_game

Task file (backlog): <agent-tasks>/projects/galaxy_game/tasks/backlog/2026-06-28-HIGH-FEATURE-CYCLER-HITCHHIKER-OPTIMIZATION.md

READ FIRST:
1) <agent-tasks>/README.md
2) <agent-tasks>/rules/GUARDRAILS.md
3) The task file above, then move it to active/ and update status to active.

REQUIRED: Create the STATUS SYNTHESIS REPORT in the task file before making any changes, then wait for human approval.
```
