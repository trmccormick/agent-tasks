---
status: draft
resume: false
creator: ChatGPT (delegated draft editor)
priority: HIGH
type: architecture
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: false
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**Dispatch-interface substitutions for this draft:** The canonical `TASK_TEMPLATE.md` placeholders are filled as follows: `[project_name] = GalaxyGame`; `[project] = galaxyGame`; `[BACKLOG_FOLDER] = drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction`; `[FILENAME] = 2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE`. This existing workstream folder is used instead of the default `current` folder because its README defines the workstream's review and dispatch sequence. Keep the actual `drafts/` location in the Task and Step 0 source paths throughout independent review. Do not execute Step 0 while this task is a draft. After Tracy sends the revised task to the designated final checker with the canonical final-pass prompt, that checker must update every location-dependent reference to the approved post-promotion workstream path, verify the result, and promote the task under the canonical workflow. The only machine-specific substitution at eventual agent dispatch is replacing `<agent-tasks>` with the absolute path of that machine's agent-tasks clone. Do not otherwise edit the canonical dispatch block.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md \
              projects/galaxyGame/tasks/active/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md && test -f projects/galaxyGame/tasks/active/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read <project-repo>/docs/wiki/README.md first; it is the required project wiki and documentation index. Follow relevant links into docs/wiki/ and other docs/ material before acting. The project repository's root README.md must link to this index.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/galaxyGame/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Record the evidence required by the task and update it at the specified checkpoints. For routine low-risk work where no report is required, provide a concise evidence-based handoff at closeout. Never create a report solely to satisfy a generic template when the task and guardrails do not require one.
  In chat, provide only the report path and concise status; do not paste the report or raw command output.

Closeout: follow SESSION_CLOSEOUT.md only.
```

## Task identity

**Exact task filename:** `2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md`

This is the authoritative AccessPoint model/lifecycle migration task for GalaxyGame and the prerequisite for the Worldhouse construction pipeline. It supersedes the earlier read-only investigation framing. The consolidated task specification is final; do not send it through another independent draft-review round.

# TASK: Complete the AccessPoint model and lava-tube entrance lifecycle migration

**Status:** Final consolidated implementation specification; awaiting Tracy's dispatch authorization.  
**Priority:** HIGH  
**Type:** architecture / refactor  
**Created:** 2026-12-20  
**Last Updated:** 2026-12-21

## Objective

Finish the intended migration away from the legacy `Structures::AccessPoint` model and complete the feature/structure boundary needed by Luna lava-tube construction.

This is not a task to add a missing enum column or preserve the legacy model. Do not make a narrow Rails enum workaround whose only effect is to keep the obsolete model alive. Complete the intended migration: natural geological openings remain geological features; engineered hardware and construction work are represented by structures, jobs, and services.

## Established architecture intent

1. **Natural opening:** `CelestialBodies::Features::AccessPoint` represents the natural geological opening associated with a lava tube. It belongs to the geological-feature domain and uses the feature model/table and feature lifecycle.
2. **Engineered assets:** Airlocks, hangars, seals, connector tunnels, supports, access-control hardware, and other constructed components are structures. They are created and managed through the existing structure/construction abstractions and associated with the relevant geological feature where appropriate.
3. **Construction work:** Survey, installation, sealing, repair, inspection, and commissioning are jobs/services or construction operations. They are not a second AccessPoint model.
4. **Legacy model:** `Structures::AccessPoint` and its `access_points` table are transitional legacy implementation and are to be retired after all live code consumers have been migrated.
5. **Lifecycle ownership:** Do not carry forward the legacy `conversion_status` enum as the new domain lifecycle. Use the geological feature's status for the feature's condition and the appropriate structure/construction state for engineered work. Verify the current state machine and transitions before changing them; do not invent statuses merely to match the old enum.
6. **No persisted-data migration:** GalaxyGame is in development and has no production AccessPoint records requiring conversion. This is a code/schema/architecture migration, not a persisted-data conversion or backfill project. Inspect factories, fixtures, seeds, and gitignored development JSON/operational data for stale references and reconcile only artifacts that actually exist.

## Required implementation work

### 1. Establish the actual source baseline

- Verify the local GalaxyGame checkout is on `upgrade/rails-8.2`; record HEAD and working-tree state.
- Read the project wiki index and the current Worldhouse Engineering design-intent page.
- Use Docker Compose from the repository for Rails/RSpec/Rake commands. Do not run host RSpec.
- Preserve all pre-existing work. Do not switch branches, reset, stash, clean, or discard changes.

### 2. Inventory every legacy consumer

Search the complete application repository and available gitignored development data for:

- `Structures::AccessPoint`, `access_points`, `conversion_status`, `access_type`, and legacy association names.
- Model associations and scopes in `Structures::Hangar`, `Manufacturing::Construction::HangarService`, and all other construction/installation services.
- AI Manager / ProductionManager queries and conditional construction-request paths.
- Jobs, service objects, callbacks, serializers, factories, specs, fixtures, seeds, JSON, blueprints, mission/task_v2 files, and operational-data references.
- Foreign keys, schema declarations, migrations, and any direct SQL/table access.

Classify each match as active code, obsolete code, test/development support, historical migration/documentation, or false positive. Do not delete historical migrations or unrelated architecture references indiscriminately.

### 3. Migrate code consumers to the intended boundary

- Update all live consumers to use `CelestialBodies::Features::AccessPoint` for the natural opening.
- Where consumers need engineered hardware, use the appropriate existing structure model and construction/job/service path. Do not substitute the feature record for an airlock, hangar, seal, connector tunnel, or other physical structure.
- Update associations, queries, scopes, service inputs/outputs, job references, factories, specs, and development JSON/operational-data references consistently.
- Correct the mismatch where a feature association is queried using the legacy `conversion_status` attribute/value.
- Replace legacy `access_type` assumptions with the appropriate feature attributes or structure/blueprint type, based on the actual domain responsibility.
- Preserve the intended operational flow while removing dependencies on the legacy model. If a consumer's responsibility is unclear, stop and report the exact decision needed rather than inventing a new domain object.

### 4. Retire the legacy model and schema

After the repository-wide consumer audit and migration:

- Remove `Structures::AccessPoint` and obsolete associations, scopes, services, callbacks, and compatibility code that exist solely for it.
- Remove the legacy `access_points` table through a new forward migration if it is still present in the checked-in schema. Do not rewrite historical migrations.
- Remove or update stale factory/spec/fixture/seed/JSON references found by the audit.
- Confirm no live application code references the legacy model, table, enum, or attributes.
- Do not add a `conversion_status` column or an enum workaround to the legacy model as an intermediate fix.

### 5. Verify the resulting lifecycle and construction path

- Verify natural openings can be created, associated with LavaTube, queried, surveyed, and transitioned through the intended feature lifecycle.
- Verify engineered structures can be associated with the relevant opening and created through the authoritative construction path.
- Verify Hangar and AI Manager/ProductionManager consumers use the correct feature/structure associations and state.
- Add or update focused specs for associations, services, construction requests, and removal of legacy behavior.
- Run relevant specs and the appropriate project test suite through the repository's Docker Compose workflow.
- Review schema/migration state and search again for legacy references after changes.

## Acceptance criteria

- [ ] The feature model is the sole authoritative model for natural geological AccessPoints.
- [ ] Built hardware and construction outputs are represented by the existing structure/construction architecture, not by a second AccessPoint model.
- [ ] All live code consumers of `Structures::AccessPoint` have been migrated or removed with an evidence-backed rationale.
- [ ] No live query or service uses the legacy `conversion_status` or `access_type` lifecycle/attributes.
- [ ] AI Manager/ProductionManager construction-request logic uses the correct feature and structure state.
- [ ] Hangar and construction services use the correct feature/structure associations.
- [ ] The legacy model and obsolete code are removed.
- [ ] The legacy `access_points` table is removed by a forward migration if present; historical migrations remain intact.
- [ ] Factories, specs, fixtures, seeds, and development JSON/operational-data references are reconciled where found.
- [ ] No persisted-data conversion, backfill, or production-data migration is introduced.
- [ ] Focused tests and relevant Docker Compose test suites pass.
- [ ] A final repository-wide search shows no live references to the legacy model/table/enum; any remaining historical references are explicitly classified.
- [ ] The Worldhouse wiki's architecture mapping and this implementation agree.

## Out of scope

- Reopening the decision to retire `Structures::AccessPoint`.
- Preserving the legacy model by adding a `conversion_status` column or explicit enum type.
- Inventing a new universal opening, access-control, or enclosure model.
- Redesigning the complete Worldhouse/atmosphere architecture.
- Completing the entire Worldhouse construction pipeline or TaskExecutionEngineV2 structure effect; those are separate coordinated tasks.
- Converting production/persisted AccessPoint data or creating a data backfill.
- Modifying unrelated Rails upgrade work except where the removal of the legacy model directly resolves its load-time compatibility issue.
- Commit or push without Tracy's separate explicit authorization.

## Dependencies and sequencing

**This task is the prerequisite** for:

- `2026-06-26-MEDIUM-FEATURE-IMPLEMENT-CONSTRUCT_STRUCTURE_EFFECT.md`
- `2026-06-20-HIGH-FEATURE-MEGA-STRUCTURE-CONSTRUCTION-PIPELINE.md)

**Related design authority:** `galaxyGame/docs/wiki/infrastructure/worldhouse_engineering.md`.

The focused Rails compatibility task `2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md` is not the architecture authority. Its narrow enum investigation must not override this migration direction. Reconcile its disposition after this migration is implemented; do not dispatch it as a competing fix to retain the legacy model.

## Implementation report

Record:

- application branch, HEAD, and initial/final working-tree state;
- complete legacy-consumer inventory and disposition;
- files changed and the reason for each migration/removal;
- migration/schema result;
- tests run through Docker Compose and results;
- final legacy-reference search, with historical-only matches classified;
- any unresolved issue that prevented full retirement.

No task review round is required after this consolidation. The next gate is Tracy's decision to dispatch the implementation task and handle the already-open Qwen session.
