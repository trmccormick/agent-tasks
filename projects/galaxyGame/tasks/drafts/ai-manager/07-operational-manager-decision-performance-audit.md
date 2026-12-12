---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: AI_MANAGER
mvp_alignment: AI_MANAGER_LUNA_SETTLEMENT
local_worker_safe: true
---


## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `GalaxyGame`, `galaxyGame`, `current` and `07-operational-manager-decision-performance-audit` when drafting the task. Use `current` as the default `current`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/current/07-operational-manager-decision-performance-audit.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/current/07-operational-manager-decision-performance-audit.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/current/07-operational-manager-decision-performance-audit.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/current/07-operational-manager-decision-performance-audit.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/current/07-operational-manager-decision-performance-audit.md \
              projects/galaxyGame/tasks/active/07-operational-manager-decision-performance-audit.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/07-operational-manager-decision-performance-audit.md
       test ! -e projects/galaxyGame/tasks/backlog/current/07-operational-manager-decision-performance-audit.md && test -f projects/galaxyGame/tasks/active/07-operational-manager-decision-performance-audit.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/galaxyGame/tasks -name "07-operational-manager-decision-performance-audit.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If current is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read the project wiki/design pages linked by this task before acting. They hold durable design intent and technical context.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/galaxyGame/summaries/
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

# TASK: Audit OperationalManager decision invocation and performance feedback

## 🟡 DRAFT STATUS NOTE

This task is in draft status in the established `tasks/drafts/ai-manager/` workstream and awaits independent review and human final review. It has NOT been approved for promotion or dispatch.

**Current State**: `tasks/drafts/ai-manager/`  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → promotion on PASS to `tasks/backlog/current/`.  
**Do NOT dispatch** until the designated final checker has completed the authorized final pass and the task is in its approved backlog location with `status: backlog`.

## 📝 HUMAN DRAFT REVIEW CHECKLIST

- [ ] Scope is bounded and does not duplicate the active newer-Manager runtime review.
- [ ] Evidence requirements and no-edit boundaries are clear.
- [ ] Source presence, invocation, persisted decisions, evaluated outcomes, and successful operations remain distinct.
- [ ] Agent Dispatch Interface matches the canonical template and has no unresolved placeholders.


## Prerequisites — READ FIRST

1. `rules/GUARDRAILS.md`
2. `projects/galaxyGame/README.md`
3. `projects/galaxyGame/SESSION_GUIDANCE.md`
4. `projects/galaxyGame/status.md`
5. `projects/galaxyGame/tasks/drafts/ai-manager/README.md`
6. GalaxyGame `docs/wiki/services/ai_manager.md`, especially the 2026-12-12 clarification and legacy OperationalManager section.
7. The completed 2026-12-09 newer-Manager runtime lifecycle review.

## Context

The newer `AIManager::Manager#advance_time` path and older `AIManager::OperationalManager` decision path are distinct. Supplied performance records show persisted decisions from discrete batches, but their exact invocation source and missing outcome provenance have not yet been established.

This is a read-only audit of the older decision/performance path. Do not infer that the game must run continuously for a Rake, script, console, or test invocation to create records. Do not reopen or implement newer Manager runtime wiring.

## Critical Information for This Task

- Inspect the authorized GalaxyGame checkout and record branch, HEAD, and worktree state.
- Trace actual callers of `OperationalManager#make_decision`, `record_decision_outcome`, and `tune_behavior`. Classify production application, Rake, integration script, spec, and manual entry points separately.
- Trace `PerformanceTracker#record_decision`, `record_outcome`, `get_adapted_decision_recommendation`, and persistence. Record exact paths, serialization behavior, history limits, and caller ownership.
- Identify which invocation path could produce the supplied `performance_*.json` records. Do not claim a match unless code and record shape support it.
- Explain why supplied records contain null outcomes/scores and empty lessons only if source proves the reason; otherwise leave it unresolved.
- Compare the tracker writer path with the current `analyze_performance` Rake reader path.
- Separate synthetic adaptation examples from ordinary decision evaluation. Adaptation metadata or a recommendation is not proof of execution or learning.
- Do not edit application code, wiki, JSON, tests, Rake tasks, or configuration. Do not run the application, Rake, specs, database operations, or Sidekiq.

## Optional: Status Synthesis / Evidence Report (Required)

Create `projects/galaxyGame/summaries/YYYY-MM-DD-AUDIT-AI-MANAGER-OPERATIONAL-DECISION-PERFORMANCE.md` containing repository state, a caller table, decision/outcome lifecycle, writer/reader path map, record-shape interpretation, unresolved provenance, and minimal follow-up recommendations.

## REVIEW GATE — STOP BEFORE COMMITTING

Read-only review only. No code, data, test, Rake, configuration, or wiki edits. Do not commit or push. Stop if resolving a question requires executing a task or mutating a database; report the required separately authorized verification.

## Acceptance Criteria

1. All identified decision, outcome, and tuning callers are classified by execution context.
2. Older OperationalManager and newer Manager instance lifecycle are distinguished.
3. Decision persistence and outcome feedback are evidenced from source.
4. Performance file path discrepancies and provenance limits are explicit.
5. No unsupported claim is made that the AI Manager is either continuously active or wholly unused.
6. Findings are path-specific and suitable for independent Grok/Qwen comparison.

## Stop Conditions

Stop before any source/data/test/Rake/config/wiki edit. Stop if runtime execution or external deployment access is required. If current checkout differs materially from the wiki revision, report the difference rather than silently reconciling it.