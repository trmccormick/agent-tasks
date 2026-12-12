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

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `GalaxyGame`, `galaxyGame`, `current` and `08-ai-manager-teaching-and-pattern-knowledge-flow-audit` when drafting the task. Use `current` as the default `current`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/current/08-ai-manager-teaching-and-pattern-knowledge-flow-audit.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/current/08-ai-manager-teaching-and-pattern-knowledge-flow-audit.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/current/08-ai-manager-teaching-and-pattern-knowledge-flow-audit.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/current/08-ai-manager-teaching-and-pattern-knowledge-flow-audit.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/current/08-ai-manager-teaching-and-pattern-knowledge-flow-audit.md \
              projects/galaxyGame/tasks/active/08-ai-manager-teaching-and-pattern-knowledge-flow-audit.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/08-ai-manager-teaching-and-pattern-knowledge-flow-audit.md
       test ! -e projects/galaxyGame/tasks/backlog/current/08-ai-manager-teaching-and-pattern-knowledge-flow-audit.md && test -f projects/galaxyGame/tasks/active/08-ai-manager-teaching-and-pattern-knowledge-flow-audit.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/galaxyGame/tasks -name "08-ai-manager-teaching-and-pattern-knowledge-flow-audit.md"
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

# TASK: Audit AI Manager teaching and pattern knowledge flow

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
6. GalaxyGame `docs/wiki/services/ai_manager.md`, especially the 2026-12-12 teaching, analysis, and pattern-file section.

## Context

The AI Manager has several historical knowledge-preparation paths: mission-profile extraction, predefined test scenarios, teaching Rake exercises, system analyses, settlement-pattern JSON, terraforming-pattern JSON, and performance/adaptation records. They are not necessarily one connected training pipeline. This task establishes the actual current writer-to-reader flow; it does not redesign or implement training.

## Critical Information for This Task

Inspect at minimum:
- `mission_profile_analyzer.rb`, `test_scenario_extractor.rb`, `pattern_loader.rb`, `operational_manager.rb`, and `terraforming_manager.rb`.
- `ai_manager.rake`, `ai_manager_teaching.rake`, `ai_manager_tuning.rake`, and `ai_manager_sol_test.rake`.
- Relevant integration scripts and focused specs.
- Relevant JSON under `data/json-data/ai-manager/`, legacy mission paths, and settlement-pattern directories when present in the authorized checkout.

For each knowledge artifact or pipeline, identify source/input, reader/analyzer, writer/output path/schema, runtime consumer/call path, data classification, and whether the content demonstrably affects a decision or domain operation.

Reconcile these specific leads against current source:
- The 2026-01-19 `training_results.json` report (10 patterns; 3 trained, 5 failed, 2 updated; `direct_mission_profile_analysis`) versus current MissionProfileAnalyzer code and results writer.
- Mars/Luna `system_analyses.json` versus the settlement-pattern JSON.
- Mars and Venus settlement patterns, including Venus foothold, atmospheric elevator, and forge patterns.
- `terraforming_patterns.json`, its teaching-task writer, PatternLoader reader, and TerraformingManager consumers.
- `AI_MISSION_PATTERNS_PATH` versus `AI_SETTLEMENT_PATTERNS_PATH`.
- TestScenarioExtractor implementation versus comments/docs claiming RSpec mock extraction.
- Which TerraformingManager paths consume loaded patterns and which fall back to thresholds or commented-out pattern calls.

Do not assume named files are present in the tracked checkout merely because they were supplied in conversation. If absent, record that and do not search another machine or alter local user data. Do not claim model-weight training unless source explicitly proves it.

## Optional: Status Synthesis / Evidence Report (Required)

Create `projects/galaxyGame/summaries/YYYY-MM-DD-AUDIT-AI-MANAGER-KNOWLEDGE-FLOW.md` with repository state, a producer → artifact → reader → consumer table, artifact classifications, active versus disconnected consumers, historical-report/source discrepancies, and minimal follow-up recommendations.

## REVIEW GATE — STOP BEFORE COMMITTING

Read-only review only. Do not edit code, Rake tasks, specs, JSON, blueprints, mission data, configuration, or wiki. Do not run application tasks or tests, invoke Sidekiq, or mutate a database. No commits or pushes.

## Acceptance Criteria

1. Each named knowledge source has a documented writer/reader path or explicit not-found/not-verified status.
2. Teaching, extraction, analysis, validation, synthetic scenarios, and measured performance are not conflated.
3. Loaded patterns are distinguished from patterns actually consumed by runtime decision paths.
4. Current source versus historical report fields/claims is explicit.
5. Findings include current source paths and line ranges; historical docs remain historical.
6. No implementation or architecture decision is made by the audit.

## Stop Conditions

Stop before any code, data, Rake, test, configuration, or wiki edit. Stop if runtime execution or untracked local data is required. If source contradicts the wiki, report exact evidence and a narrow correction proposal; do not edit the wiki.