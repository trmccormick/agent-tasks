---
status: draft
resume: false
priority: HIGH
type: architecture
system_domain: AI_MANAGER
mvp_alignment: Luna operational benchmark
local_worker_safe: true
last_updated: 2026-12-09
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `GalaxyGame`, `galaxyGame`, `current` and `02-strategy-state-contract.md` when drafting the task. Use `current` as the default `current`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/current/02-strategy-state-contract.md.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/current/02-strategy-state-contract.md.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/current/02-strategy-state-contract.md.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/current/02-strategy-state-contract.md.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/current/02-strategy-state-contract.md.md \
              projects/galaxyGame/tasks/active/02-strategy-state-contract.md.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/02-strategy-state-contract.md.md
       test ! -e projects/galaxyGame/tasks/backlog/current/02-strategy-state-contract.md.md && test -f projects/galaxyGame/tasks/active/02-strategy-state-contract.md.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/galaxyGame/tasks -name "02-strategy-state-contract.md.md"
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

# Align the AI Manager decision-state contract

## Objective

Make the state supplied by `StateAnalyzer` match the inputs consumed by `StrategySelector` and `MissionScorer`, so strategic options are derived from real settlement/world state rather than test-only hashes or missing values.

The current source review found that `StateAnalyzer#analyze_state` returns inventory, unfilled buy orders, surface storage, power availability, and cost analysis. The selector also expects resource needs, scouting opportunities, expansion readiness, infrastructure needs, and capability values. Current selector specs stub those extra fields.

## Required work

1. Trace each field consumed by `StrategySelector`, `MissionScorer`, and the selected action handlers.
2. For each field, identify its authoritative model/service/data source and whether the calculation already exists elsewhere.
3. Define the smallest consistent state contract. Do not invent resource thresholds, readiness values, capability scores, or hardcoded resource lists to make the types line up.
4. Decide which metrics belong in `StateAnalyzer` and which should be delegated to existing domain services.
5. Make missing/unavailable data explicit and safe. A missing capability value must not cause an invalid numeric comparison or silently make an infeasible action viable.
6. Verify mission scoring and dependency sequencing against actual state. The current dependency update helper is a placeholder, and the fallback can select an option despite unmet constraints; determine the intended safe behavior before changing it.
7. Keep expansion and infrastructure execution separate from scoring. Their current selector handlers log and return success without invoking authoritative work; do not count that as completed execution.
8. Add tests using the real analyzer output and representative settlement fixtures, alongside focused tests for unavailable data and unmet prerequisites.

## Acceptance criteria

- [ ] Every selector/scorer input has a documented source and type.
- [ ] The real StateAnalyzer output satisfies the agreed selector contract.
- [ ] Missing or unavailable data is handled explicitly and safely.
- [ ] Decision tests do not rely exclusively on stubbing the analyzer with fabricated fields.
- [ ] Dependency and infeasibility behavior is truthful; no action is selected as executable when required inputs are missing.
- [ ] No duplicate acquisition, scouting, expansion, or construction logic is introduced.
- [ ] Wiki implementation status is updated from test/code evidence.

## Boundaries

- Do not add arbitrary scoring weights or operational thresholds without owner-approved rationale.
- Do not implement a general AI/LLM planner in this task.
- Do not implement expansion or construction effects here; create separate drafts if the current authoritative service path is missing.
- Do not change mission task schemas as a shortcut for the state-contract problem.

## Dependencies

**Blocked by:** None for investigation.
**Blocks:** Any implementation that relies on a settled StateAnalyzer/StrategySelector/MissionScorer contract.
**Related:** Draft 01 can be investigated in parallel. Draft 03 consumes strategic decisions but should not be expanded into this contract task.

## Draft review notes

- Keep all operational thresholds, scoring weights, and domain-source ownership explicit as verified, owner-approved, or unresolved. Do not turn missing data into invented defaults.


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
