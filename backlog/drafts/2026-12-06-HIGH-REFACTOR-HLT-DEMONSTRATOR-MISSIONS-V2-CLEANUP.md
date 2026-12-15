---
status: draft
resume: false
priority: HIGH
type: refactor
system_domain: AI_MANAGER
mvp_alignment: HLT_DEMONSTRATOR_PREPARATION
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

```
You are **Implementation Agent**.

Project: galaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/current/2026-12-06-HIGH-REFACTOR-HLT-DEMONSTRATOR-MISSIONS-V2-CLEANUP.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/current/2026-12-06-HIGH-REFACTOR-HLT-DEMONSTRATOR-MISSIONS-V2-CLEANUP.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/current/2026-12-06-HIGH-REFACTOR-HLT-DEMONSTRATOR-MISSIONS-V2-CLEANUP.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/current/2026-12-06-HIGH-REFACTOR-HLT-DEMONSTRATOR-MISSIONS-V2-CLEANUP.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/current/2026-12-06-HIGH-REFACTOR-HLT-DEMONSTRATOR-MISSIONS-V2-CLEANUP.md \
              projects/galaxyGame/tasks/active/2026-12-06-HIGH-REFACTOR-HLT-DEMONSTRATOR-MISSIONS-V2-CLEANUP.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-06-HIGH-REFACTOR-HLT-DEMONSTRATOR-MISSIONS-V2-CLEANUP.md
       test ! -e projects/galaxyGame/tasks/backlog/current/2026-12-06-HIGH-REFACTOR-HLT-DEMONSTRATOR-MISSIONS-V2-CLEANUP.md && test -f projects/galaxyGame/tasks/active/2026-12-06-HIGH-REFACTOR-HLT-DEMONSTRATOR-MISSIONS-V2-CLEANUP.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/galaxyGame/tasks -name "2026-12-06-HIGH-REFACTOR-HLT-DEMONSTRATOR-MISSIONS-V2-CLEANUP.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md
  4. Read the project wiki/design pages linked by this task before acting. They hold durable design intent and technical context.
  5. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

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

## 🟡 DRAFT STATUS NOTE

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting independent review and the human's final review. It has NOT yet been approved for promotion or dispatch.

**Current State**: In `tasks/drafts/` (committed only when the human directs)  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to `tasks/backlog/current/`  
**Do NOT dispatch implementation** until the designated checker has completed the authorized final pass and the task is in its approved backlog location with `status: backlog`. Approval does not itself dispatch or move the task to `active/`; it remains in backlog until the human dispatches it.

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

---

## 📝 HUMAN DRAFT REVIEW CHECKLIST (before authorizing the final readiness check)

**Applies only while `status: draft`. This records the human's substantive review; it does not direct the human to move the file. The final checker performs the authorized promotion after the human sends the final-pass handoff.**

After review agent has returned assessment:

- [ ] Acceptance Criteria are clear and measurable (no ambiguity)
- [ ] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [ ] Dependencies listed and verified against status.md (all prerequisites exist)
- [ ] No contradictions in the task specification
- [ ] Architecture aligns with current codebase patterns (review agent verified)
- [ ] Review agent disposition is GO (not REVISE or STOP)

**Once satisfied:** Send the revised task to the designated final checker with final-pass handoff. That handoff authorizes promotion on PASS. Do not perform a separate manual move or require a second approval after PASS.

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

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, report the exact gap, and leave the task in `tasks/drafts/` with `status: draft`. If all items pass, promote under the authorization already conveyed by the human's final-pass handoff; do not request another approval.

**Task is NOT READY for promotion or implementation dispatch until all checkboxes are completed.**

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

## Context

HLT Demonstrator mission data (`missions_v2/`) requires cleanup and architectural realignment following the proven pattern established by Luna Precursor mission. The intent is preparatory—fix the JSON structure now so when Claude completes blueprint and operational data updates, the demonstration mission will be ready for rake validation and testing.

**Relevant Architecture Docs** — read before starting:
- [luna_mission.rake](../../../galaxy_game/lib/tasks/luna_mission.rake) — proven mission execution pattern
- [lunar_precursor_mission_validation.rake](../../../galaxy_game/lib/tasks/lunar_precursor_mission_validation.rake) — phase-level validation pattern
- `missions_v2/` directory structure in [v2_migration_package_README.md](../../../data/json-data/templates/missions/v2/v2_migration_package_README.md)

---

## Critical Information for This Task

### Architecture Gotchas (Critical to understand BEFORE starting)

⚠️ **GOTCHA 1 — Templates vs. Missions Layers**
- ❌ Wrong: Putting mission-specific task files in `missions_v2/tasks/` (they become mission-private duplicates)
- ❌ Wrong: Storing mission implementations in `templates/missions/v2/` (templates are for schema + reference examples only)
- ✅ Right: Generic, reusable tasks stay in `missions_v2/tasks/`; mission-specific configs live in `missions_v2/profiles/`, `missions_v2/manifests/`, `missions_v2/phases/`, and `missions_v2/mission_plans/`
- Why: Clean separation enables generic tasks to be building blocks for multiple missions; reusability across Luna Precursor, HLT Demonstrator, and future missions

⚠️ **GOTCHA 2 — Phase task_ref Paths**
- ❌ Wrong: Pointing phase task_refs to deleted or mission-specific task files
- ✅ Right: All phase task_refs must resolve to existing generic tasks in `missions_v2/tasks/`
- Why: Broken references cause TaskExecutionEngineV2 to fail during mission validation

⚠️ **GOTCHA 3 — Mk1 Satellite Task Hardcoding**
- ❌ Wrong: Parameterizing the Mk1 satellite task (satellite_platform, orbit_type parameters) so it can be "reused" for different satellites
- ✅ Right: Hardcode mk1_small_satellite and low_lunar_orbit directly in the task; Mk1 is a one-time mission for now
- Why: Mk1 is not intended as a cross-mission building block at this stage; hardcoding keeps it simple. If future missions need parameterized satellite deployment, create a new generic task at that time.

⚠️ **GOTCHA 4 — Task Alias: tasks_v2/ Points to missions_v2/tasks/**
- Phase files use `task_ref: "tasks_v2/[filename].json"` as a shorthand
- At runtime, TaskExecutionEngineV2 resolves `tasks_v2/` to the full path `data/json-data/missions_v2/tasks/`
- When creating task_refs, use `tasks_v2/task_name.json` format (not the full path)

---

### Schema Vocabulary (Reference for Verification)

The following identifiers appear in task files and must match TaskExecutionEngineV2 vocabulary:

**Action Types** (in task effects):
- `deploy_unit` — place a unit on the surface/in orbit
- `set_unit_state` — set operational state of a unit

**Unit State Values** (completion criteria):
- `orbital_active` — satellite is in orbit and operational

**Unit Identifiers** (must exist in inventory/blueprints):
- `mk1_small_satellite` — Mk1 GCC mining/comms satellite (schema identifier — blueprint verification deferred)
- `mk1_comm_array` — Mk1 communications array (schema identifier — blueprint verification deferred)
- `surface_relay` — lunar surface relay unit (schema identifier — blueprint verification deferred)
- `surface_relay_unit` — alias for surface relay (schema identifier — blueprint verification deferred)
- `car_300_lunar_deployment_robot_mk1` — CAR-300 robot (schema identifier — blueprint verification deferred)

> **Note**: Verification that these identifiers are defined in the blueprint system is deferred to Step 4-5 rake validation (pending Claude's blueprint work). This task only verifies JSON structure, task references, and proper layering.

---

## Problem Statement

Qwen created HLT Demonstrator mission data incorrectly:

1. **7 mission-specific task files in generic location** — `missions_v2/tasks/hlt_prototype_*.json`
   - These duplicate existing generic tasks (e.g., `hlt_prototype_landing_pad_v2.json` duplicates `task_surface_preparation_unit_operations.json`)
   - Mission-private implementations should not be generic task definitions
   
2. **Mission folder in templates** — `templates/missions/v2/hlt_prototype_demonstration/` (already deleted by human)
   - Templates folder holds schema definitions + reference examples only
   - Mission implementations belong in `missions_v2/profiles/`, `missions_v2/manifests/`, `missions_v2/phases/`, and `missions_v2/mission_plans/`

3. **Missing new generic task** — No `task_deploy_mk1_satellite.json` exists
   - Mk1 satellite deployment is genuinely new (not oversized existing satellite)
   - Needs to be a generic task following pattern of existing tasks; hardcoded for Mk1-only operation now
   - Reusability for other missions is deferred to future work

4. **Phase task_refs pointing to deleted files** — HLT phase files reference non-existent mission-specific tasks
   - 3 phase files need fixes: `landing_prep_v2.json`, `satellite_deploy_v2.json`, `robot_deploy_v2.json`
   - All task_refs must resolve to actual generic task files

---

## Files Involved

### Primary Files — you will edit/create these

| File | Purpose | Action |
|---|---|---|
| `data/json-data/missions_v2/tasks/task_deploy_mk1_satellite.json` | New generic task for Mk1 satellite deployment | CREATE |
| `data/json-data/missions_v2/phases/landing_prep_v2.json` | Phase with landing pad + RTG + tank deployment | UPDATE task_refs |
| `data/json-data/missions_v2/phases/satellite_deploy_v2.json` | Phase with Mk1 satellite + comms deployment | UPDATE task_refs |
| `data/json-data/missions_v2/phases/robot_deploy_v2.json` | Phase with robot + surface relay deployment | UPDATE task_refs |

### Files to delete

| File | Reason |
|---|---|
| `data/json-data/missions_v2/tasks/hlt_prototype_landing_pad_v2.json` | Mission-specific duplicate of `task_surface_preparation_unit_operations.json` |
| `data/json-data/missions_v2/tasks/hlt_prototype_deploy_rtg_power_grid_v2.json` | Mission-specific duplicate of `task_activate_basic_power_sources.json` |
| `data/json-data/missions_v2/tasks/hlt_prototype_deploy_inflatable_tank_farm_v2.json` | Mission-specific duplicate of `task_inflatable_tank_deployment.json` |
| `data/json-data/missions_v2/tasks/hlt_prototype_deploy_mk1_satellite_v2.json` | Mission-specific; will be replaced by new generic `task_deploy_mk1_satellite.json` |
| `data/json-data/missions_v2/tasks/hlt_prototype_activate_comms_relay_v2.json` | Mission-specific duplicate of `task_deploy_comms_equipment.json` |
| `data/json-data/missions_v2/tasks/hlt_prototype_activate_surface_comms_relay_v2.json` | Mission-specific duplicate of `task_deploy_comms_equipment.json` |
| `data/json-data/missions_v2/tasks/hlt_prototype_deploy_robot_package_v2.json` | Mission-specific duplicate of `task_deploy_car_robots.json` |

### Reference Files — read but do not edit

| File | Why You Need It |
|---|---|
| `data/json-data/missions_v2/tasks/task_deploy_car_robots.json` | Pattern for new Mk1 satellite task |
| `data/json-data/missions_v2/tasks/task_deploy_comms_equipment.json` | Existing generic task referenced in phases |
| `data/json-data/missions_v2/tasks/task_surface_preparation_unit_operations.json` | Existing generic task referenced in phases |
| `data/json-data/missions_v2/tasks/task_activate_basic_power_sources.json` | Existing generic task referenced in phases |
| `data/json-data/missions_v2/tasks/task_inflatable_tank_deployment.json` | Existing generic task referenced in phases |
| `data/json-data/missions_v2/profiles/hlt_prototype_demonstration/hlt_prototype_profile_v2.json` | HLT mission parameters (KEEP as-is) |
| `data/json-data/missions_v2/manifests/hlt_prototype_manifest_v2.json` | HLT cargo manifest (KEEP as-is) |
| `data/json-data/missions_v2/mission_plans/hlt_prototype_mission_plan_v2.json` | HLT mission orchestration (KEEP as-is) |

---

## Implementation Steps

### Step 0 — Move task file to active/ and update status (MANDATORY FIRST STEP)

Done by agent at dispatch per Agent Dispatch Interface above.

---

### Step 1 — Verify No Orphaned References to 7 Files Being Deleted

Before deleting any files, grep the entire galaxyGame repo to confirm no other files reference the 7 task files or their task_id values:

```bash
cd /Users/tam0013/Documents/git/galaxyGame

# File names to check
grep -r "hlt_prototype_landing_pad_v2.json" --include="*.json" --include="*.md" --include="*.rb" . 2>/dev/null | grep -v "node_modules" || echo "No matches found"
grep -r "hlt_prototype_deploy_rtg_power_grid_v2.json" --include="*.json" --include="*.md" --include="*.rb" . 2>/dev/null | grep -v "node_modules" || echo "No matches found"
grep -r "hlt_prototype_deploy_inflatable_tank_farm_v2.json" --include="*.json" --include="*.md" --include="*.rb" . 2>/dev/null | grep -v "node_modules" || echo "No matches found"
grep -r "hlt_prototype_deploy_mk1_satellite_v2.json" --include="*.json" --include="*.md" --include="*.rb" . 2>/dev/null | grep -v "node_modules" || echo "No matches found"
grep -r "hlt_prototype_activate_comms_relay_v2.json" --include="*.json" --include="*.md" --include="*.rb" . 2>/dev/null | grep -v "node_modules" || echo "No matches found"
grep -r "hlt_prototype_activate_surface_comms_relay_v2.json" --include="*.json" --include="*.md" --include="*.rb" . 2>/dev/null | grep -v "node_modules" || echo "No matches found"
grep -r "hlt_prototype_deploy_robot_package_v2.json" --include="*.json" --include="*.md" --include="*.rb" . 2>/dev/null | grep -v "node_modules" || echo "No matches found"

# Task IDs to check (if any are referenced independently)
grep -r "landing_pad_v2" --include="*.json" --include="*.md" --include="*.rb" . 2>/dev/null | grep -v "node_modules" || echo "No matches found"
grep -r "deploy_rtg_power_grid_v2" --include="*.json" --include="*.md" --include="*.rb" . 2>/dev/null | grep -v "node_modules" || echo "No matches found"
grep -r "deploy_inflatable_tank_farm_v2" --include="*.json" --include="*.md" --include="*.rb" . 2>/dev/null | grep -v "node_modules" || echo "No matches found"
grep -r "deploy_mk1_satellite_v2" --include="*.json" --include="*.md" --include="*.rb" . 2>/dev/null | grep -v "node_modules" || echo "No matches found"
grep -r "activate_comms_relay_v2" --include="*.json" --include="*.md" --include="*.rb" . 2>/dev/null | grep -v "node_modules" || echo "No matches found"
grep -r "activate_surface_comms_relay_v2" --include="*.json" --include="*.md" --include="*.rb" . 2>/dev/null | grep -v "node_modules" || echo "No matches found"
grep -r "deploy_robot_package_v2" --include="*.json" --include="*.md" --include="*.rb" . 2>/dev/null | grep -v "node_modules" || echo "No matches found"
```

**Expected result**: Each grep returns "No matches found". If any file references are found (other than comments in this task file itself), **DO NOT PROCEED** to Step 2. Report the matches to the human and await guidance.

**Record**: Output of all grep commands in the synthesis report.

---

### Step 2 — Verify Deleted Files Are Truly Duplicates (Diff Check)

For each of the 7 files, diff against its matching generic counterpart to confirm no unique HLT-specific data or parameters are being lost:

```bash
cd /Users/tam0013/Documents/git/galaxyGame

# hlt_prototype_landing_pad_v2.json vs task_surface_preparation_unit_operations.json
diff -u <(jq '.tasks[0] | {name, description, effects}' data/json-data/missions_v2/tasks/hlt_prototype_landing_pad_v2.json 2>/dev/null || echo "File or format error") \
         <(jq '.tasks[0] | {name, description, effects}' data/json-data/missions_v2/tasks/task_surface_preparation_unit_operations.json 2>/dev/null || echo "File or format error")

# hlt_prototype_deploy_rtg_power_grid_v2.json vs task_activate_basic_power_sources.json
diff -u <(jq '.tasks[0] | {name, description, effects}' data/json-data/missions_v2/tasks/hlt_prototype_deploy_rtg_power_grid_v2.json 2>/dev/null || echo "File or format error") \
         <(jq '.tasks[0] | {name, description, effects}' data/json-data/missions_v2/tasks/task_activate_basic_power_sources.json 2>/dev/null || echo "File or format error")

# hlt_prototype_deploy_inflatable_tank_farm_v2.json vs task_inflatable_tank_deployment.json
diff -u <(jq '.tasks[0] | {name, description, effects}' data/json-data/missions_v2/tasks/hlt_prototype_deploy_inflatable_tank_farm_v2.json 2>/dev/null || echo "File or format error") \
         <(jq '.tasks[0] | {name, description, effects}' data/json-data/missions_v2/tasks/task_inflatable_tank_deployment.json 2>/dev/null || echo "File or format error")

# hlt_prototype_activate_comms_relay_v2.json vs task_deploy_comms_equipment.json
diff -u <(jq '.tasks[0] | {name, description, effects}' data/json-data/missions_v2/tasks/hlt_prototype_activate_comms_relay_v2.json 2>/dev/null || echo "File or format error") \
         <(jq '.tasks[0] | {name, description, effects}' data/json-data/missions_v2/tasks/task_deploy_comms_equipment.json 2>/dev/null || echo "File or format error")

# hlt_prototype_activate_surface_comms_relay_v2.json vs task_deploy_comms_equipment.json
diff -u <(jq '.tasks[0] | {name, description, effects}' data/json-data/missions_v2/tasks/hlt_prototype_activate_surface_comms_relay_v2.json 2>/dev/null || echo "File or format error") \
         <(jq '.tasks[0] | {name, description, effects}' data/json-data/missions_v2/tasks/task_deploy_comms_equipment.json 2>/dev/null || echo "File or format error")

# hlt_prototype_deploy_robot_package_v2.json vs task_deploy_car_robots.json
diff -u <(jq '.tasks[0] | {name, description, effects}' data/json-data/missions_v2/tasks/hlt_prototype_deploy_robot_package_v2.json 2>/dev/null || echo "File or format error") \
         <(jq '.tasks[0] | {name, description, effects}' data/json-data/missions_v2/tasks/task_deploy_car_robots.json 2>/dev/null || echo "File or format error")

# hlt_prototype_deploy_mk1_satellite_v2.json has no generic yet — will be replaced by new task_deploy_mk1_satellite.json created in Step 3
```

**Expected result**: Each diff shows either no meaningful differences or only HLT-specific naming/metadata (not core logic). If unexpected data loss is found, **DO NOT PROCEED** to Step 2. Report to the human and await guidance.

**Record**: Output of all diff commands in the synthesis report.

---

### Step 3 — Delete 7 Mission-Specific Task Files

Delete from `data/json-data/missions_v2/tasks/`:

```bash
cd /Users/tam0013/Documents/git/galaxyGame

git rm data/json-data/missions_v2/tasks/hlt_prototype_landing_pad_v2.json
git rm data/json-data/missions_v2/tasks/hlt_prototype_deploy_rtg_power_grid_v2.json
git rm data/json-data/missions_v2/tasks/hlt_prototype_deploy_inflatable_tank_farm_v2.json
git rm data/json-data/missions_v2/tasks/hlt_prototype_deploy_mk1_satellite_v2.json
git rm data/json-data/missions_v2/tasks/hlt_prototype_activate_comms_relay_v2.json
git rm data/json-data/missions_v2/tasks/hlt_prototype_activate_surface_comms_relay_v2.json
git rm data/json-data/missions_v2/tasks/hlt_prototype_deploy_robot_package_v2.json
```

**Verify**: `git status` should show 7 deletions from `data/json-data/missions_v2/tasks/`

---

### Step 4 — Create New Generic Task: Mk1 Satellite Deployment

**File**: `data/json-data/missions_v2/tasks/task_deploy_mk1_satellite.json`

Pattern from existing: `data/json-data/missions_v2/tasks/task_deploy_car_robots.json`

**Content** (create new file with this JSON):

```json
{
  "metadata": {
    "template": "generic_repeatable_task",
    "description": "Deploy Mk1 GCC-mining/communications satellite into lunar orbit.",
    "intended_usage": "Reference in mission profiles for Mk1 satellite deployment.",
    "author": "Mission Architecture",
    "date_created": "2026-12-06"
  },
  "tasks": [
    {
      "task_id": "deploy_mk1_satellite",
      "name": "Deploy Mk1 GCC Satellite",
      "description": "Deploy Mk1 small satellite platform for GCC mining and communications relay into low lunar orbit.",
      "priority": 1,
      "effects": [
        {
          "action": "deploy_unit",
          "unit": "mk1_small_satellite",
          "unit_type": "mk1_small_satellite",
          "count": 1
        },
        {
          "action": "set_unit_state",
          "unit": "mk1_small_satellite",
          "state": "orbital_active"
        }
      ],
      "completion_criteria": {
        "type": "unit_state",
        "unit": "mk1_small_satellite",
        "state": "orbital_active"
      }
    }
  ]
}
```

**Verify**: File exists and validates as valid JSON.

---

### Step 5 — Fix Phase References (3 files)

Update task_refs in `data/json-data/missions_v2/phases/` to point to existing generic tasks:

#### File 1: `data/json-data/missions_v2/phases/landing_prep_v2.json`

Find the `"tasks"` array and replace with:

```json
"tasks": [
  {
    "task_ref": "tasks_v2/task_surface_preparation_unit_operations.json",
    "parameters": { "pad_count": 2 }
  },
  {
    "task_ref": "tasks_v2/task_activate_basic_power_sources.json",
    "parameters": { "rtg_count": 3 }
  },
  {
    "task_ref": "tasks_v2/task_inflatable_tank_deployment.json",
    "parameters": { "tank_count": 3 }
  }
]
```

#### File 2: `data/json-data/missions_v2/phases/satellite_deploy_v2.json`

Find the `"tasks"` array and replace with:

```json
"tasks": [
  {
    "task_ref": "tasks_v2/task_deploy_mk1_satellite.json"
  },
  {
    "task_ref": "tasks_v2/task_deploy_comms_equipment.json",
    "parameters": {
      "comms_type": "mk1_comm_array",
      "platform_type": "mk1_small_satellite"
    }
  }
]
```

**Note**: The Mk1 satellite task has no parameters; it is fully hardcoded to deploy mk1_small_satellite into low lunar orbit. Parameters are removed from the task_ref.

#### File 3: `data/json-data/missions_v2/phases/robot_deploy_v2.json`

Find the `"tasks"` array and replace with:

```json
"tasks": [
  {
    "task_ref": "tasks_v2/task_deploy_car_robots.json",
    "parameters": {
      "robot_unit": "car_300_lunar_deployment_robot_mk1",
      "robot_count": 2
    }
  },
  {
    "task_ref": "tasks_v2/task_deploy_comms_equipment.json",
    "parameters": {
      "comms_type": "surface_relay_unit",
      "platform_type": "surface_relay"
    }
  }
]
```

**Verify**: All task_refs resolve to existing files in `missions_v2/tasks/`. Run:

```bash
find data/json-data/missions_v2/tasks/ -name "task_deploy_mk1_satellite.json" -o -name "task_deploy_car_robots.json" -o -name "task_deploy_comms_equipment.json" -o -name "task_surface_preparation_unit_operations.json" -o -name "task_activate_basic_power_sources.json" -o -name "task_inflatable_tank_deployment.json"
```

All 6 files should exist. All 6 should be found in `missions_v2/tasks/` (not in `hlt_prototype_*` files).

---

## Acceptance Criteria (Objective Verification)

All criteria must be verifiable via script commands with specific exit codes:

```bash
cd /Users/tam0013/Documents/git/galaxyGame

# Criterion 1: All 7 mission-specific task files deleted
# Expected: Returns 0 (zero matches)
git ls-files -- 'data/json-data/missions_v2/tasks/hlt_prototype_*.json' | wc -l | grep -q '^0$' && echo "PASS: No hlt_prototype_*.json files in git" || echo "FAIL: hlt_prototype_*.json files still exist"

# Criterion 2: New generic Mk1 task exists and is valid JSON
# Expected: Returns 0 (valid JSON, file exists)
test -f data/json-data/missions_v2/tasks/task_deploy_mk1_satellite.json && jq empty data/json-data/missions_v2/tasks/task_deploy_mk1_satellite.json && echo "PASS: Mk1 task file exists and is valid JSON" || echo "FAIL: Mk1 task missing or invalid"

# Criterion 3: All 3 phase files exist and are valid JSON
# Expected: Returns 0 (all 3 files valid)
(jq empty data/json-data/missions_v2/phases/landing_prep_v2.json && \
 jq empty data/json-data/missions_v2/phases/satellite_deploy_v2.json && \
 jq empty data/json-data/missions_v2/phases/robot_deploy_v2.json) && echo "PASS: All 3 phase files valid JSON" || echo "FAIL: Phase files missing or invalid"

# Criterion 4: All task_refs in phase files resolve to existing generic tasks
# Expected: Returns 0 (all 3 resolution scripts succeed)
(jq -r '.phases[]?.tasks[]?.task_ref' data/json-data/missions_v2/phases/landing_prep_v2.json | sed 's|tasks_v2/|data/json-data/missions_v2/tasks/|' | while read ref; do test -f "$ref" || { echo "FAIL: $ref not found"; exit 1; }; done) && \
(jq -r '.phases[]?.tasks[]?.task_ref' data/json-data/missions_v2/phases/satellite_deploy_v2.json | sed 's|tasks_v2/|data/json-data/missions_v2/tasks/|' | while read ref; do test -f "$ref" || { echo "FAIL: $ref not found"; exit 1; }; done) && \
(jq -r '.phases[]?.tasks[]?.task_ref' data/json-data/missions_v2/phases/robot_deploy_v2.json | sed 's|tasks_v2/|data/json-data/missions_v2/tasks/|' | while read ref; do test -f "$ref" || { echo "FAIL: $ref not found"; exit 1; }; done) && \
echo "PASS: All task_refs resolve successfully" || echo "FAIL: Broken task_refs found"

# Criterion 5: No orphaned references to deleted task files in repo
# Expected: Returns 0 (no matches, only expected Phase I references)
! grep -r "hlt_prototype_landing_pad_v2\|hlt_prototype_deploy_rtg_power_grid_v2\|hlt_prototype_deploy_inflatable_tank_farm_v2\|hlt_prototype_deploy_mk1_satellite_v2\|hlt_prototype_activate_comms_relay_v2\|hlt_prototype_activate_surface_comms_relay_v2\|hlt_prototype_deploy_robot_package_v2" --include="*.json" --include="*.md" --include="*.rb" . 2>/dev/null | grep -v "node_modules" | grep -v "agent-tasks" && echo "PASS: No orphaned references found" || echo "FAIL: Orphaned references exist"

# Criterion 6: Generic tasks are reusable
# Expected: Returns 0 (Mk1 task has no mission-specific metadata)
! jq '.tasks[0].name' data/json-data/missions_v2/tasks/task_deploy_mk1_satellite.json | grep -i "hlt\|demonstrator\|lunar_prototype" && echo "PASS: Mk1 task is generic (not HLT-specific)" || echo "FAIL: Mk1 task contains mission-specific naming"
```

**Run these criteria before requesting review.** All six checks must report PASS. If any report FAIL, halt immediately and report to the human before proceeding further.

---

## Stop Conditions (Do Not Proceed If Any Are True)

**STOP and report to the human immediately if any of these occur:**

1. **Orphaned references found in Step 1** — grep returns any file references to the 7 deleted tasks outside the expected phase files
   - Action: Report the files found and await human guidance before deleting
   
2. **Data loss detected in Step 2** — diff output shows unique HLT-specific parameters or logic being lost
   - Action: Report the diffs and await human guidance before deleting
   
3. **JSON validation fails** — Any task file or phase file fails `jq empty` validation
   - Action: Inspect the JSON syntax error and report to the human; do not proceed until fixed
   
4. **Task reference resolution fails** — Any task_ref in a phase file does not resolve to an existing task
   - Action: Verify the task_ref format matches `tasks_v2/[filename].json` and the file exists; report unresolved references to the human
   
5. **Mk1 task contains mission-specific naming** — The task name or metadata includes "hlt", "demonstrator", or "lunar_prototype"
   - Action: Rename to remove mission-specific identifiers or report why this is unavoidable
   
6. **Acceptance Criteria any fail** — Any of the 6 objective criteria report FAIL
   - Action: Halt, do not commit, report the failing criteria to the human

---

- None. This is preparatory cleanup independent of other ongoing work.
- Validation rake and test execution (deferred pending Claude's blueprint updates).

---

## Commit Instructions

After all 5 steps are complete, verified against Acceptance Criteria, and reviewer issues resolved:

```bash
cd /Users/tam0013/Documents/git/galaxyGame

git add data/json-data/missions_v2/tasks/task_deploy_mk1_satellite.json
git add data/json-data/missions_v2/phases/landing_prep_v2.json
git add data/json-data/missions_v2/phases/satellite_deploy_v2.json
git add data/json-data/missions_v2/phases/robot_deploy_v2.json

git commit -m "fix: HLT demonstrator — delete mission-specific tasks, create generic Mk1 satellite task, fix phase references"
```

---

## Why This Matters

**Before**: Mission data was tangled with generic infrastructure
- Templates folder had mission implementations (wrong layer)
- Task definitions were mission-specific duplicates
- Phases referenced non-existent task files

**After**: Clean separation follows proven pattern
- Generics in `missions_v2/tasks/` can be reused by any mission
- Missions are profiles + manifests + phases + mission_plans
- Demonstrator can be validated independently before scaling to full Precursor
- Mk1 satellite deployment task is a new generic building block (currently Mk1-only, extensible later)

---

**Status**: Draft — awaiting independent review  
**Ready for**: Review and verification
