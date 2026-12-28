---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: HIGH
type: research
system_domain: AI_MANAGER
mvp_alignment: OTHER
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**Path convention:** `<agent-tasks>` is the literal shorthand for `~/Documents/git/agent-tasks` on all three MacBooks. Do not substitute a username-specific absolute path or replace the tilde with `/Users/...`. Verify the checkout exists before dispatch; if absent, stop and report the exact expected path. Fill `GalaxyGame`, `galaxyGame`, `drafts/missions-v2-profile-loading` and `2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md` when drafting the task. Use `current` as the default `drafts/missions-v2-profile-loading`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, make only those bracketed task/project substitutions. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md \
              projects/galaxyGame/tasks/active/2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md && test -f projects/galaxyGame/tasks/active/2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts/missions-v2-profile-loading is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read <project-repo>/docs/wiki/README.md first; it is the required project wiki and documentation index. Follow relevant links into docs/wiki/ and other docs/ material before acting. The project repository's root README.md must link to this index.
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

# TASK: Establish the source-backed V2 mission authoring schema
**Status**: BACKLOG
**Priority**: HIGH
**Type**: research
**Created**: 2026-12-25
**Last Updated**: 2026-12-28

## Agent Assignment (Human-filled, not seen by agents)

**Assigned To**: Unassigned — human selects after approval
**Why This Agent**: Read-only source/data investigation; actual local checkout access is required.
**Local attempts before cloud**: Not specified.
**Supervision Level**: Watched carefully on first dispatch.

## Prerequisites — READ FIRST (Sequential Order)

1. Read `~/Documents/git/agent-tasks/README.md` and `~/Documents/git/agent-tasks/rules/GUARDRAILS.md`.
2. Read `~/Documents/git/agent-tasks/rules/WIKI.md`, `rules/TASK_REVIEW.md`, and the relevant GalaxyGame wiki pages listed below.
3. Read `projects/galaxyGame/README.md`, `projects/galaxyGame/SESSION_GUIDANCE.md`, and `projects/galaxyGame/tasks/backlog/drafts/missions-v2-profile-loading/README.md`.
4. Read this task in full before beginning the investigation.

This task is read-only research. No application execution, tests, Rake, migrations, or data mutation are authorized.

## Context

Recent V2 mission work exposed uncertainty about how mission profiles, mission plans, phases, manifests, and task definitions are authored and connected. This investigation establishes what current source, validation code, fixtures, templates, wiki statements, and available local mission data actually support. It informs later owner decisions and narrowly scoped EngineV2 tasks; it does not choose policy or implement loaders.

**Relevant Architecture Docs** — read before starting:
- `docs/wiki/README.md` — canonical GalaxyGame documentation index.
- `docs/wiki/ui/07_mission_profiles_tasks_and_execution.md` — mission profiles, tasks, and execution.
- `docs/wiki/services/ai_manager.md` — AI Manager architecture and responsibilities.
- `projects/galaxyGame/tasks/backlog/drafts/missions-v2-profile-loading/README.md` — this workstream's intended sequence and explicitly provisional schema hypothesis.

## Critical Information for This Task

### Read-only and data-preservation boundary

- Do not edit application source, specs, wiki pages, templates, mission JSON, local data, or other task files.
- The only permitted task-work outputs are the required summary report and the normal task lifecycle move/status update performed by dispatch Step 0.
- Do not normalize, move, rewrite, back up, copy into Git, stage, or commit ignored/untracked files under application `data/`.
- Do not copy large or sensitive local mission-data contents into the report; record paths, relevant keys, and minimal evidence only.
- Do not infer runtime behavior from static declarations or from tests/fixtures alone.

### Permitted read-only inspection

The following inspection is permitted where needed:
- Git metadata/state: `git rev-parse --show-toplevel`, `git rev-parse HEAD`, `git branch --show-current`, `git status --short --untracked-files=all --ignored`, `git ls-files`, `git check-ignore -v`, and read-only `git diff`.
- File inventory/content: `ls`, `find`, `file`, `grep`, `sed`, `cat`, and equivalent read-only file viewing.
- Record exact commands and relevant outputs in the summary report. Do not run shell commands that execute application code or mutate files.

Explicitly prohibited: Rake, Rails commands/console, RSpec, tests, seeds, migrations, Bundler/application boot, Docker lifecycle commands, generators, formatters, scripts that execute application code, and all writes to application source/data/spec/wiki/template files.

## Problem Statement

The current authoring contract is not yet established from one coherent evidence chain. It is unclear which file owns mission identity and plan selection, how phase documents and task references are represented, how manifests participate, whether inline phases/direct task references remain supported, and how the reusable task library differs from mission-facing task files. These questions must be answered from static evidence without inventing a schema or deciding migration policy.

**Current behavior**: The task and workstream README identify several candidate formats and consumers, but explicitly treat the expected structure as a hypothesis pending source-backed investigation.

**Expected behavior**: A concise, evidence-linked account of the actual formats and reference relationships, with unsupported, legacy, alternative, and unresolved cases kept distinct.

## Files Involved

### Primary Files — inspect only; do not edit

| File or location | Purpose |
|---|---|
| `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb` | EngineV2 task/profile/phase loading and execution entry points |
| `galaxy_game/config/initializers/game_data_paths.rb` | Data-root and collection path constants |
| `galaxy_game/lib/tasks/luna_mission.rake` | Existing mission preparation/loading caller; inspect statically only |
| Relevant schema/validator code | Actual validation constraints and accepted shapes |
| Relevant RSpec fixtures/specs | Test-supported formats and reference expectations; read only |
| `docs/wiki/ui/07_mission_profiles_tasks_and_execution.md` | Active mission authoring/execution guidance |
| `docs/wiki/services/ai_manager.md` | AI Manager context and ownership guidance |
| Local `data/json-data/missions_v2/` | Actual templates, profiles, plans, manifests, phases, and mission-facing tasks, if present |

### Reference Files — read only

- `projects/galaxyGame/SESSION_GUIDANCE.md`
- `projects/galaxyGame/tasks/backlog/drafts/missions-v2-profile-loading/README.md`
- Relevant dated handoffs that explain prior format decisions.

### Migration

- [x] No migration needed.
- This is a read-only research task; no schema or database changes are authorized.

## Implementation Steps — Read-only Investigation

Complete the following in order. Step 0 is performed only through the canonical Agent Dispatch Interface above.

### Step 0 — Task lifecycle

Complete the canonical dispatch Step 0 exactly. Do not move or edit any application-repository data.

### Step 1 — Establish evidence boundary and inventory

Record the application checkout root, branch, source commit, and working-tree state using permitted read-only Git commands. Inventory actual templates and representative local V2 files, including ignored/untracked files where visible. For every local data item, record provenance as one of: `tracked`, `ignored`, `untracked`, or `absent`. Do not assume a path exists.

### Step 2 — Inspect implementation and validation evidence

Read the named EngineV2 service, data-path constants, Luna Rake task, relevant validators/schemas, fixtures, and focused specs. Record exact paths and symbols. Do not execute any code or tests.

### Step 3 — Build the file-type ownership/schema matrix

For each of profile, mission plan, phase, manifest, and task, record:
- Whether it exists as a separate file type in the inspected evidence, or is absent/not evidenced.
- Purpose/ownership, required and optional keys, value types, metadata/version conventions.
- Reference fields and accepted shapes.
- Collection root/path rules and actual consumers.
- Evidence source type and confidence classification.

Do not force every conceptual type to exist as a separate file.

### Step 4 — Trace a representative reference chain

Choose one available current mission/profile chain that maximizes useful reference coverage (profile → mission plan → phase definitions → task references/task definitions, including manifest references where present). Record the exact selection and why it is representative. If no complete chain exists, trace as far as evidence allows and mark missing links. Do not choose only a convenient complete example while ignoring visible format variation.

For each link use:
- `VERIFIED`: directly observed by static inspection of the named source or data. This does not mean runtime execution was verified.
- `REPORTED`: stated by wiki, handoff, prior report, or other documentation but not confirmed by direct source/data inspection.
- `UNRESOLVED`: evidence is absent, ambiguous, contradictory, or insufficient.

For every material claim, also tag the source type: `code`, `spec/fixture`, `template/example`, `wiki`, `handoff`, or `local data`.

### Step 5 — Classify format variants

Classify inline `phases` and direct profile-level `task_ref` entries against the file-based mission-plan/phase-document format. Use only these classifications where evidence supports them:
- `SUPPORTED`: current source/validator behavior explicitly accepts or consumes the form.
- `LEGACY COMPATIBILITY`: a distinct older form remains explicitly recognized/consumed.
- `ALTERNATIVE`: a separate form is explicitly supported for a distinct path/use.
- `UNSUPPORTED`: inspected code/validators explicitly reject or do not consume the form in the relevant path.
- `UNRESOLVED`: evidence does not justify one of the above.

Do not infer support solely from an example or wiki statement. Do not declare a migration or deprecation policy.

### Step 6 — Distinguish task collections

Keep the reusable `missions/tasks_v2` library separate from mission-facing `missions_v2/tasks`. Trace their constants, path roots, and consumers. Do not treat them as synonyms or assume one is a subset of the other without evidence.

### Step 7 — Record task-input and interpolation evidence

Record task input/parameter declarations and where mission-specific values appear to be stored (profile, plan, phase, manifest, target/context, or task). You may cite existing interpolation sites read-only to show where they occur. Do not analyze or design generic substitution semantics, implement substitution, or infer runtime behavior from declarative fields.

### Step 8 — Compare authoring examples and documentation

Compare actual templates/examples with code-enforced behavior. Identify duplicated content, unsupported or unconsumed fields, ambiguous references, and examples that cannot be resolved. Preserve intentional variation where supported. Record wiki/template disagreements as findings; do not stop merely because a mismatch exists.

### Step 9 — Identify owner decisions and bounded follow-ups

List decisions source evidence cannot settle, including profile/manifest ownership and legacy compatibility policy. Identify the smallest justified documentation/template follow-up boundary and candidate engineering follow-ups without creating tasks or changing design.

## Acceptance Criteria

- [ ] Every material schema/reference claim cites an exact path, symbol, key, fixture, spec, template, wiki statement, handoff, or local data item and includes an evidence class/source-type tag.
- [ ] Profile, mission plan, phase, manifest, and task responsibilities/reference shapes are distinguished; absent separate file types are explicitly allowed.
- [ ] One representative chain is named, its selection rationale is recorded, and each link is classified VERIFIED, REPORTED, or UNRESOLVED.
- [ ] Inline and file-based structures are classified using the defined values without inventing migration policy.
- [ ] The two task collections are distinguished by their actual constants/path roots and consumers.
- [ ] Declarative task inputs are distinguished from existing interpolation sites; no runtime substitution behavior is claimed without runtime evidence.
- [ ] Every inspected local mission-data item is marked tracked, ignored, untracked, or absent; unavailable/ambiguous evidence is explicit.
- [ ] Owner decisions and the smallest justified follow-up boundary are recorded; no follow-up task is created.
- [ ] The report exists at `projects/galaxyGame/summaries/2026-12-25-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md` and contains every required report item.
- [ ] The report records checkout root, branch, source commit, and working-tree state.
- [ ] No application source, specs, wiki, templates, mission data, or other task files are changed. The only permitted task-work changes are the task lifecycle move/status update required by Step 0 and creation of the specified report. No application commands or tests are run.

## Stop Conditions

- If a required local file or data set is absent or ambiguous, record the precise gap and continue with a partial report where the remaining investigation is still possible.
- If source, wiki, or template claims conflict, record the conflict and its evidence. Stop only the affected line of inquiry if the conflict prevents further tracing; still produce a partial report.
- If a question can only be answered by running application code, tests, Rake, Rails, migrations, seeds, or other prohibited commands, mark it UNRESOLVED and continue with the static investigation.
- Stop the affected line of inquiry if continuing would require mutating, copying, normalizing, staging, or otherwise altering ignored/untracked application data.
- Stop and report if the work would expand into loader implementation, parameter substitution design/implementation, DAG scheduling, effect dispatch, mission redesign, or another excluded task.
- In all stop cases, preserve the evidence already collected and write a partial report with the exact reason and remaining gaps. Do not broaden scope to force completion.

## Documentation

- [x] No documentation/wiki/template changes are authorized in this task.
- Record any justified documentation/template corrections as recommendations only. A separate owner-approved task may be created later.

## Dependencies

**Blocked by**: none.

**Blocks**:
- `2026-12-25-HIGH-FIX-ENGINE-V2-LOAD-PROFILE-AND-MISSION-PLAN.md` — profile/plan loader should follow the evidence-backed authoring contract.
- `2026-12-25-HIGH-RESEARCH-MISSIONS-V2-PROFILE-DATA-INVENTORY.md` — the local profile inventory follows schema findings and owner decisions.

**Related / coordination only**:
- `2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-ORDERED-PHASES.md`
- `2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-PHASE-TASK-REFERENCES.md`
- `2026-12-24-HIGH-FIX-ENGINE-V2-GENERIC-TASK-PARAMETERS.md`

The older broad authoring-contract and profile-data-correction parent maps are non-dispatchable and are not dependencies for this task.

## Git Branch Setup

Not applicable. This is read-only research; do not create or switch application branches, commit, push, merge, or deploy. Record the inspected application checkout branch and commit in the report.

## Workstream / Phase Context

**Phase folder**: `projects/galaxyGame/tasks/backlog/drafts/missions-v2-profile-loading/`
**Phase README**: `projects/galaxyGame/tasks/backlog/drafts/missions-v2-profile-loading/README.md`
**Phase integration branch**: none — planning/research only.
**Position in phase sequence**: 1 — schema evidence, before owner contract decisions and downstream loader/inventory tasks.

## Development and Review Path

**Local verification**: static inspection only; no tests or application commands.
**Development/review environment**: actual GalaxyGame application checkout with read-only file/Git inspection.
**Review confirmation**: independent specification review, then Git-aware validation after an initial GO, followed by human review.
**PR target**: none; no code changes are authorized.

## Progress / Resume

- **Done so far:** Draft task and Perplexity initial review received; mandatory findings are being addressed.
- **Next step:** Obtain the next independent draft review; the root task template now explicitly supports `research`.
- **Last verified fact (with command):** Not yet dispatched; no application checkout inspected by this task.
- **Local-only commits:** N/A.
- **Owning session / window label:** Planning.

## Completion Report

Filled by the research agent after the investigation. This is a research report, not an implementation completion report.

**Completed by**: [agent name]
**Completion date**: YYYY-MM-DD
**Final test result**: N/A — no tests or application commands are authorized.
**Evidence basis**: Direct static inspection of the named checkout/files, with each claim classified and sourced.

### Required report contents

- Checkout root, branch, source commit, and working-tree state.
- Exact files, templates, fixtures, validators, and specs examined.
- Profile/plan/phase/manifest/task schema and ownership matrix.
- Representative reference chain, exact identifiers, selection rationale, evidence classes, and provenance.
- Inline-phase/direct-task-ref compatibility matrix.
- Separate responsibilities and consumers for the two task directories.
- Task-input declarations versus existing interpolation sites.
- Template/wiki mismatches, unresolved owner decisions, and bounded follow-up boundary.
- Missing/ignored/untracked/ambiguous local-data evidence and any partial-investigation stop reason.

### Issues discovered
Record unsupported fields, unresolved references, conflicting claims, and other findings not anticipated by the task.

### Follow-up tasks needed
List candidate follow-ups only. Do not create task files.

### Handoff Summary
Provide the report path, concise schema finding, unresolved owner decisions, and evidence gaps. Do not paste large command output into chat.

## 🔴 REVIEW GATE — STOP BEFORE COMMITTING (MANDATORY)

**This is a read-only research task. Do not mark the task complete, begin dependent work, or treat the research report as an approved authoring contract until BOTH conditions below are met:**

1. **Reviewer disposition** — an independent reviewer has assessed the completed report and issued a GO, REVISE, or STOP disposition under REVIEW_AGENT_GUIDE.md. A REVISE or STOP disposition means do not proceed to closeout or downstream work.
2. **Human authorization** — after a reviewer GO, the human explicitly authorizes task closeout and/or the next dependent workflow step. Reviewer GO alone is not authorization to mark the task complete or start dependent work.

This task authorizes no application implementation, application-file staging, commit, push, merge, or deployment. The only task-lifecycle Git operation described here is the Step 0 move/status update in the agent-tasks checkout. This review gate does not independently authorize committing or pushing that lifecycle change.

### What This Means In Practice

| You CAN do | You CANNOT do |
|---|---|
| Complete the bounded read-only investigation and save the required report | Mark the task complete before reviewer GO and human authorization |
| Preserve evidence and submit the report path for review | Treat the report as an approved authoring contract before review |
| Address reviewer-requested report corrections within this task's read-only scope | Begin blocked/dependent tasks after a REVISE or STOP disposition |
| Identify candidate follow-ups without creating or starting them | Edit application files, run application commands/tests, or commit/push application changes |

### Review-Gate Workflow

1. Complete the permitted static investigation and save the required report at the specified path.
2. Record evidence, unresolved questions, and any partial-investigation limits in the report.
3. **STOP** — submit only the report path and a concise handoff for independent review. Do not mark the task complete.
4. Wait for reviewer disposition (GO / REVISE / STOP).
5. If **REVISE**: make only in-scope corrections to the research report, update the evidence as needed, and resubmit for review.
6. If **STOP**: do not proceed; await human guidance.
7. If **GO**: wait for explicit human authorization before marking this task complete or beginning any dependent task.
8. No application commit or push follows from this task. Any later implementation must be separately authorized by its own task and applicable review/commit workflow.

> **This checkpoint is mandatory.** The research report is evidence for review, not approval of the schema or authorization for downstream implementation.

## Commit Instructions

Not applicable. No application files are to be edited, staged, committed, pushed, or merged. The agent-tasks Step 0 lifecycle operation is the only Git move authorized; it is not permission to commit or push. The report is created in the agent-tasks summaries directory as the required deliverable.

## Owner Confirmation Still Required Before Final Readiness

- `local_worker_safe: true` is retained as an existing human-set value; the owner should confirm it remains appropriate for this multi-source, local-data research before final readiness.

## Handoff Summary

HANDOFF SUMMARY: Read-only V2 mission authoring schema investigation | no application changes or tests | deliver evidence report and owner decisions; stop for review.
