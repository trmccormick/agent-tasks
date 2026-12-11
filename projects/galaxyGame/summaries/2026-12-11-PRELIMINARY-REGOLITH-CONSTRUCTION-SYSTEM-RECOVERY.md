# Preliminary Recovery: Regolith Construction and Printed Enclosures

**Date:** 2026-12-11  
**Status:** Preliminary repository review — not a completed runtime audit  
**Workstream:** `tasks/drafts/regolith-construction-system/`

## Purpose

Record the first historical-task and current-code findings so the dedicated read-only review can focus on unresolved behavior rather than rediscovering the original intent. This is not an implementation specification and does not certify runtime behavior.

## Owner-confirmed intent

The initial shell-printing capability was built for an early practical need: printing a protective regolith shell over deployed inflatable tanks. Its narrow initial scope was deliberate; the design intent was to expand the construction capability later.

The broader direction under investigation includes configurable construction thickness, thickness-dependent material demand and construction effort, persistence of the actual built properties, and possible reuse for habitat/facility protective enclosures. Variable section thickness, general building shells, and quantified radiation shielding remain open questions—not established features.

## Historical record map

| Record | What it establishes | Current disposition |
|---|---|---|
| GalaxyGame `docs/architecture/systems/job_system_mechanics_spec.md` (2026-04-21) | Defines shell/seal printing as geometry-driven `ConstructionJob` work, not manufacturing an inventory item. Describes target thickness as a player/NPC construction choice, a blueprint default, and an input to protection/material volume. | Important historical architecture contract; compare carefully with current model/service/worker code. |
| GalaxyGame Phase 8/8b tasks (2026-04-21/23) | Added shell/seal job types and geometry columns to `ConstructionJob`, migrated shell/seal services and game-loop queries, and retired standalone `ShellPrintingJob`/`SealPrintingJob` models and tables. | Completed implementation history; useful design and schema details migrated to the wiki. |
| Phase 8b shell/seal service migration (2026-04-22/23) | Migrated shell/seal service creation to `ConstructionJob` and retired standalone job-model direction. | Completed migration history; current callers still need tracing. |
| Inflatable tank shell status tracking task (2026-06-27; stored under completed but front matter still says active) | Added a simple shell status/thickness marker to tank deployment state; the associated synthesis proposed `shell.status` and a fixed `thickness_cm: 2.0`. | Historical first-use tracking. Status metadata is not proof that the physical construction job completed. |
| Shell thickness / construction-time shielding task (2026-08-03; completed folder) | Introduced pressure-band thickness logic, a magnetosphere adjustment, and a minimum thickness floor. | Implemented in current service in broadly this form; numerical model is coarse game logic, not a validated radiation model. |
| Shell thickness synthesis (2026-08-06) | Recorded the intended thickness adjustment and test work. | Historical synthesis; its “ready to implement” status conflicts with later completed-folder placement and current code. |
| Shell service test-failure task (2026-08-06; completed folder) and synthesis (2026-08-09) | Addressed skipped service tests and checked target-unit/material-composition data flow. | Current service specs now contain active examples; verify current test execution independently. |
| May 1–3 unification proposals (cancelled) and May 27–28 legacy-job migration | Early proposals to move construction types/columns into `Job` and drop `ConstructionJob` were cancelled after review. The later legacy-job migration moved small manufacturing/processing jobs to `Job` while explicitly retaining `ConstructionJob` as the permanent progress-tracked model for surface construction. | Cancelled proposals are superseded; the completed migration confirms the permanent separation. |

Searches also found related Luna/worldhouse and regolith-production drafts. Those concern site preparation, panels/I-beams, segment covering, and settlement expansion; they should not automatically be folded into the tank-shell workflow.

The related GalaxyGame task search also recovered the April Phase 8/8b implementation records and the May 1–3 job-unification proposal sequence. The April work established the original schema/service migration. The May unification tasks that proposed moving construction columns/types into `Job` and dropping `ConstructionJob` were explicitly cancelled; the later May 27–28 migration reaffirmed the permanent separation. The useful architectural decision is now in the wiki. The two April implementation tasks, four cancelled May planning tasks, and three obsolete pre-migration ShellPrintingJob/factory tasks have been removed from the GalaxyGame working tree after migration; their prior revisions remain in Git history. The separate May 1 `HIGH-PURGE-CONSTRUCTIONJOB-REFERENCES-FOR-JOB-UNIFICATION` task was not removed because its adjusted scope is a broader audit of potentially incorrect model usages, not the cancelled merge plan. The generic April 4 ConstructionJob factory task remains outside this shell-specific cleanup.

## Consolidation and retirement

The useful content from the six focused June/August task and synthesis files has been migrated into the GalaxyGame wiki and this recovery synthesis. Those six fragmented files have now been removed from the active repository tree; their prior revisions remain recoverable through Git history.

The consolidated historical record is:

- **June tank status tracking:** simple, additive `operational_data['shell']` marker at the mission deployment stage (`intact`, `2.0 cm)); intentionally no continuous degradation simulation and no gas-type branching.
- **August construction-time thickness:** pressure-band thickness plus binary magnetosphere adjustment, minimum 100 mm, stored in `ConstructionJob.target_thickness_mm`; historical dependency expected a more continuous magnetosphere-strength model, but current service inspection found the boolean input.
- **August service/spec corrections:** target association uses `ConstructionJob.target_unit`; material composition is carried through calculation, availability, consumption, and job metadata. These fixes did not implement thickness-scaled geometry/material quantities.
- **April job architecture:** shell/seal printing belongs to geometry-driven `ConstructionJob` work rather than ordinary inventory manufacturing.

The ongoing source of truth is now deliberately small:
1. GalaxyGame wiki page — durable owner-confirmed intent and recovered history.
2. This synthesis — consolidated historical evidence and preliminary code observations.
3. One draft review task — the remaining read-only investigation.

Do not recreate separate tasks or summaries for the already-completed June/August work. Add a new task only if the consolidated review identifies a distinct, necessary next action.

## Preliminary current-code findings

These are source observations from the current default branch, not runtime-verified outcomes.

### 1. Two tank-shell representations exist

- `AIManager::TaskExecutionEngineV2#advance_deployment_stages_from_effect` advances the deployment stage and, when the next stage is `print_shell`, initializes `operational_data['shell']` with `status: intact` and `thickness_cm: 2.0`.
- `Manufacturing::ShellPrintingService#enclose_inflatable` separately validates the tank and printer, calculates thickness, calculates/consumes materials, and creates a `ConstructionJob`.

No connection between the mission-stage marker and successful completion of the physical construction job was visible in the inspected method. The review must establish whether both paths are active and whether this is an intentional lightweight mission abstraction or duplicated authority.

### 2. Thickness is partly implemented, but not as the full documented model

- The service calculates thickness from atmospheric-pressure bands, adjusts for the boolean `has_magnetosphere`, and applies a 100 mm minimum.
- The public `enclose_inflatable` entry point does not accept a player/NPC thickness override.
- `ConstructionJob.target_thickness_mm` stores the calculated value.
- `Units::BaseUnit#target_thickness_mm` can read a value from operational data or loaded unit info, but the inspected service does not use that accessor as a construction-request override.

### 3. Material and result geometry are inconsistent with the intended model

- `calculate_shell_materials` reads fixed `shell_requirements.material_requirements` from tank operational data or its blueprint. The `target_thickness` argument does not scale those quantities.
- Production time uses target thickness and tank volume; volume is a proxy, not a measured surface geometry calculation.
- `complete_job` records `enclosed`, `shell_printed_at`, and `shell_materials` on the tank, but does not persist the job's actual `target_thickness_mm` there.
- The separate deployment-stage path writes a fixed 2.0 cm shell thickness. That can diverge from the service's 100–150 mm range and is not visibly linked to the construction job.

### 4. Construction-job lifecycle requires focused verification

- `ConstructionJob#start!` is currently a stub that only changes status to `in_progress`.
- The inspected `ConstructionJob` model does not define `advance!` or `process_tick`.
- `GameService#process_manufacturing_jobs` queries shell jobs already in `in_progress`, then contains a `start!` check for `pending` jobs inside that filtered collection; that pending branch cannot be reached by this query.
- The same loop calls `process_tick`, which was not defined on the inspected model.
- The `Game` model contains a separate shell-job loop that only calls `process_tick` when the job responds to it.

The canonical mechanics spec describes a worker calling `advance!`, while the current inspected model/loops do not match that description. Search all workers, concerns, callbacks, and alternate game-loop entry points before concluding the active path is broken.

### 5. Printer architecture is not yet reconciled

The repository has separate references for:
- 3D-printed fabricators that produce supported structural components such as panels and I-beams.
- Regolith shell printing as a tank-enclosure construction operation.
- Construction/covering services for worldhouse segments, panels, skylights, and sealing.

`docs/architecture/isru/README.md` links to `docs/architecture/units/regolith_shell_printers.md`, but that target was not found on the current default branch. `docs/architecture/isru/3d_printing.md` primarily documents the 3D-printed fabricator chain and remains incomplete. Do not assume these printer families are interchangeable.

## Documentation migration and disposition

The GalaxyGame wiki page `docs/wiki/infrastructure/regolith_construction_and_printed_enclosures.md` already exists and records the owner-confirmed durable direction, explicitly distinguishing current tank-shell scope from future capabilities. It also labels variable section thickness, general facility shells, and radiation-performance calculations as open questions.

Recommended disposition:

- **Keep as durable intent:** the new wiki page. It is the canonical place for owner-confirmed design direction.
- **Keep as technical reference pending reconciliation:** `job_system_mechanics_spec.md`. It contains the intended geometry-driven job contract, but its worker/lifecycle statements conflict with the currently inspected code.
- **Keep separate:** `construction_system.md` and worldhouse/covering references. They describe structural panels, segments, and enclosure workflows; compare for shared primitives without merging by assumption.
- **Keep separate:** `initial_3d_printer.md` and `isru/3d_printing.md` for the component-fabrication chain. Resolve the missing shell-printer reference only after checking the actual unit blueprints/data.
- **Preserve as history:** completed task files and dated syntheses. Do not rewrite past reports to make them appear consistent with current architecture.
- **Do not create yet:** new general shell blueprints, a universal printer abstraction, facility shielding upgrades, or a broad construction framework.

The only current workstream task should be the read-only recovery/readiness review. Findings should be recorded in this synthesis or the review handoff; do not create a separate task for every incidental gap.

## Smallest useful next review

The next reviewer should trace one real tank-shell request from mission/task entry and/or service entry through printer validation, feedstock selection, material calculation and consumption, construction-job creation, lifecycle progression, completion, and persisted tank state. Identify which path is authoritative and whether the mission-stage marker is merely an orchestration shortcut.

Only after that trace should the owner decide whether the next development step is:
1. completing/fixing the existing tank-shell lifecycle and result persistence;
2. aligning material quantity with selected thickness and actual geometry; or
3. extracting a reusable construction-geometry capability for additional enclosure applications.

Do not begin general facility construction until the first-use workflow is coherent and the actual reuse boundary is known.

## Source links

- [GalaxyGame shell-printing wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/regolith_construction_and_printed_enclosures.md)
- [Job system mechanics spec](https://github.com/trmccormick/galaxyGame/blob/main/docs/architecture/systems/job_system_mechanics_spec.md)
- [ShellPrintingService](https://github.com/trmccormick/galaxyGame/blob/main/galaxy_game/app/services/manufacturing/shell_printing_service.rb)
- [ConstructionJob](https://github.com/trmccormick/galaxyGame/blob/main/galaxy_game/app/models/construction_job.rb)
- [TaskExecutionEngineV2](https://github.com/trmccormick/galaxyGame/blob/main/galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb)
- [GameService](https://github.com/trmccormick/galaxyGame/blob/main/galaxy_game/app/services/game_service.rb)
- [Agent task: shell thickness using construction-time shielding](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/completed/2026-08/2026-08-03-HIGH-BUGFIX-SHELL-PRINTING-THICKNESS-USes-CONSTRUCTION-TIME-SHIELDING.md)
- [Agent synthesis: shell printing thickness](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/summaries/2026-08-06-SHELL-PRINTING-THICKNESS-SYNTHESIS.md)
