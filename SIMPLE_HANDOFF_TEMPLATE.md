# Simple Handoff Template
**Use this for straightforward task assignments — copy and paste into chat**

⚠️ **CRITICAL**: Do NOT expand this template. Keep exactly this format. All extra information belongs IN the task file, not in the handoff.

⚠️ **PREREQUISITE**: Task file MUST be in an approved backlog folder with `status: backlog` before using this template. The default is `tasks/backlog/current/`; a documented workstream/phase folder may be used when its README defines the task sequence.  
If task is in `tasks/backlog/drafts/` with `status: draft`, it is NOT ready for dispatch. The task must first complete the recommended review workflow in `workflows/task-review/REVIEW_WORKFLOW.md` and mandatory human approval/final-readiness gates in `rules/GUARDRAILS.md`, then be promoted to `tasks/backlog/current/` by default or the applicable documented workstream/phase folder. The human separately dispatches the approved task.

Only then use this handoff template.

---

`<agent-tasks>` means `~/Documents/git/agent-tasks` on all three MacBooks. Use that path directly; do not replace it with a username-specific `/Users/...` path. Verify the checkout and task file exist before dispatch. If either is missing, stop and report the exact path. Fill the bracketed fields.

```
You are the [ROLE: Research/Architecture | Implementation | Planning | Review] Agent.

Project: [project_name]

Task file (backlog): <agent-tasks>/projects/[project_name]/tasks/backlog/[BACKLOG_FOLDER]/[TASKFILE].md

Read the task's required Git Branch Setup section. Every implementation task uses its own feature branch: verify the exact Starting/base branch named in the task, create the task feature branch from it, and verify the starting commit before editing. Do not implement directly on the base branch and do not assume `main` or `develop`. If the task's starting branch is missing or ambiguous, stop and ask. If the task belongs to a workstream/phase, also read its README for sequencing and integration guidance; the phase does not replace per-task branch creation.

READ FIRST:
1) <agent-tasks>/README.md
2) <agent-tasks>/rules/GUARDRAILS.md
3) <agent-tasks>/rules/WIKI.md
4) If you are assigned as a reviewer, read `<agent-tasks>/workflows/task-review/REVIEW_WORKFLOW.md`; if you are assigned to coordinate subagents, read `<agent-tasks>/rules/ORCHESTRATION.md`.
5) Read the task file in full, then move it to active/ and update status to active.

If the task, project guidance, risk, or human handoff requires a pre-implementation synthesis, create it at the specified location and wait at the specified checkpoint. Otherwise proceed within the task's authorization; do not add a universal synthesis gate.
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
...wait only when the task or project guidance defines an approval checkpoint.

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
If synthesis is required by the task or project guidance, create the report. Do not add a universal synthesis requirement. Also:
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
5. **Synthesis is conditional** — create a STATUS SYNTHESIS REPORT only when required by the task, project guidance, risk, or human handoff; follow its specified checkpoint.

---

## Example

```
You are the Implementation Agent.

Project: example_project

Task file (backlog): <agent-tasks>/projects/example_project/tasks/backlog/2026-06-28-HIGH-FEATURE-EXAMPLE.md

READ FIRST:
1) <agent-tasks>/README.md
2) <agent-tasks>/rules/GUARDRAILS.md
3) <agent-tasks>/rules/WIKI.md
4) Read the task file above in full, then move it to active/ and update status to active.

If the task, project guidance, risk, or human handoff requires a pre-implementation synthesis, create it at the specified location and wait at the specified checkpoint. Otherwise proceed within the task's authorization; do not add a universal synthesis gate.
```
