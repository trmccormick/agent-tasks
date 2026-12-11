---
status: draft
priority: HIGH
type: architecture
system_domain: CONSTRUCTION / ISRU / MANUFACTURING
mvp_alignment: LUNA_SETTLEMENT_INFRASTRUCTURE
local_worker_safe: true
---

# TASK: Regolith Construction System — Intent Recovery and Readiness Review

**Created:** 2026-12-11  
**Status:** DRAFT — read-only review; not dispatched  
**Scope:** Recover the original tank-protection implementation intent, audit the existing shell-printing and related construction systems, reconcile historical tasks and architecture notes, and recommend the actual next scope.

## Owner-confirmed context

The original shell-printing system was built to meet an early need: print a protective regolith shell around deployed inflatable tanks. That implementation was intentionally narrow, with the expectation that the capability could expand later.

The current discussion establishes a broader direction to investigate, not a claim that all of it is already implemented:

- Shell thickness should be a construction parameter, not just a fixed tank recipe.
- Thickness should influence material demand, resulting physical mass, and construction effort/time.
- The selected construction properties should be captured at build time and persist on the resulting physical asset.
- The broader capability may eventually support protective shells/enclosures around habitats and facilities, not just tanks.
- Different section thicknesses, reinforcement, material composition, and shielding performance are possible future capabilities to evaluate.
- A printed outer protective shell is distinct from the tank or habitat's pressure boundary and distinct from a facility's own structural building envelope.
- Regolith printing should reuse existing feedstock, printer, construction-job, and inventory systems where they fit. Do not create a competing universal printer or construction model without evidence.

The owner also suggested that configurable thickness may have been planned in the original design or partly implemented already. The task is to establish exactly what exists.

## Work rules

- Read-only. Do not edit application code, tests, blueprints, operational data, schemas, or existing architecture/wiki files.
- Do not dispatch implementation work or create a feature branch.
- Do not infer current behavior from old task completion reports alone; verify the current default-branch code and tests.
- Distinguish **owner-confirmed intent**, **historical plan**, **current implementation**, **test coverage**, **runtime-verified behavior**, and **unresolved proposal**.
- Do not turn a speculative radiation or structural calculation into an engineering fact. Research credible sources only where needed to evaluate candidate approaches; record uncertainty and game-scale simplifications.
- Do not assume every 3D printer supports every shell, panel, beam, wall, or facility geometry.
- Preserve the original tank-protection use case as a valid first application; do not characterize its narrow scope as an architectural failure.

## Historical task and document recovery

Search and reconcile at least the following material. Follow links and references where necessary; search for additional related tasks and summaries rather than treating this list as exhaustive.

### Prior agent-tasks records

- `projects/galaxyGame/tasks/completed/2026-08/2026-08-03-HIGH-BUGFIX-SHELL-PRINTING-THICKNESS-USes-CONSTRUCTION-TIME-SHIELDING.md`
- `projects/galaxyGame/summaries/2026-08-06-SHELL-PRINTING-THICKNESS-SYNTHESIS.md`
- `projects/galaxyGame/tasks/completed/2026-08/2026-08-06-MEDIUM-BUGFIX-SHELL-PRINTING-SERVICE-PREEXISTING-TEST-FAILURES.md`
- `projects/galaxyGame/tasks/completed/2026-05/2026-05-27-HIGH-REFACTOR-LEGACY-JOB-MODEL-MIGRATION.md`
- Search other completed, review, on-hold, deprecated, and draft tasks for shell printing, seal printing, thickness, regolith construction, tank enclosure, shielding, construction jobs, and printer generations.
- Check related summaries and session handoffs for decisions that supersede earlier task assumptions.

### GalaxyGame architecture and wiki sources

- `docs/architecture/systems/job_system_mechanics_spec.md`
- `docs/architecture/isru/README.md`
- `docs/architecture/isru/3d_printing.md`
- `docs/architecture/simulation/construction_system.md`
- `docs/architecture/operations/isru_operations.md`
- `docs/architecture/operations/work_camp_to_settlement_flow.md`
- `docs/architecture/systems/LUNA_ISRU_GAS_PROCESSING_AND_SKIMMER_OPERATIONS.md`
- `docs/architecture/ai_manager/RESUPPLY_AND_ESCALATION_ARCHITECTURE.md`
- `docs/wiki/infrastructure/regolith_construction_and_printed_enclosures.md`
- `docs/wiki/infrastructure/worldhouse_engineering.md`
- `docs/wiki/infrastructure/settlement_infrastructure.md`

The wiki page above is a new initial migration of owner intent from the historical sources and current discussion. Verify it against the evidence and report corrections; do not rewrite it without owner review.

## Current implementation starting evidence — verify, do not assume

Initial repository inspection found the following in the current default branch:

1. `Manufacturing::ShellPrintingService` exposes a tank-specific `enclose_inflatable` workflow and backward-compatible `print_shell` alias.
2. The service validates that the inflatable tank is deployed, operational, and not already enclosed; it validates that the printer is operational and has regolith processing capability.
3. It calculates target thickness using atmospheric-pressure bands, applies a fixed adjustment when `has_magnetosphere` is true, and applies a 100 mm minimum floor. If the settlement has no celestial body, it defaults to 120 mm.
4. `ConstructionJob.target_thickness_mm` exists and the service persists it on a shell-printing job.
5. Production time uses target thickness and tank volume.
6. The current `calculate_shell_materials` iterates the tank's configured `shell_requirements.material_requirements`. The inspected implementation does not use `target_thickness` to scale the material quantities. This appears inconsistent with the geometry-driven job-system specification; confirm with focused code tracing/tests.
7. `ConstructionJob` has shell/seal job types and fields for target thickness, target unit/inflatable, regolith source settlement, target values, and result data. Its `start!` implementation is currently a stub that changes status. Verify actual job progression and completion methods elsewhere.
8. The service creates jobs with `status: :pending`. The inspected `GameService#process_manufacturing_jobs` query selects shell-printing jobs with `status: :in_progress` before checking whether to start pending jobs. This is an apparent lifecycle mismatch; trace all active callers/workers and determine whether this is an actual runtime blocker or a stale/unused path.
9. The service completion path marks the target unit's operational data as enclosed and records shell materials. Verify whether physical result properties, thickness, and material composition are persisted consistently.
10. Two tests were historically skipped and a follow-up task addressed the exposed issues. Verify current test status and current code rather than relying on the historical report.

These are initial observations from repository inspection, not a completed runtime audit.

## Audit areas

### A. Original tank-shell use case

Trace the full path:
- Tank blueprint and operational data shell requirements.
- Tank deployment/operational state prerequisites.
- Printer blueprint and operational data, including Mk1–Mk3 generations.
- Printer capability validation and available feedstock.
- Material qualification, composition, inventory lookup, and consumption.
- Construction-job creation, queueing, progress, pause/resume, and completion.
- Resulting tank state and retained physical properties.

Establish which behavior is actually exercised by current RSpec/integration tests and which is only described in documentation.

### B. Thickness and geometry model

Establish:
- Where default thickness originates.
- Whether the player/AI can override thickness at job submission.
- Whether any validation constrains allowed thickness.
- Whether target thickness affects material quantity, mass, production time, and completed-asset properties.
- Whether dimensions are actual geometry inputs or volume is being used as a proxy.
- Whether the model supports anything other than a uniform shell around an inflatable.
- Whether the construction-time environmental inputs are correct, current, and persisted as historical build conditions.

Do not assume the existing pressure/magnetosphere formula is a validated radiation model. Determine what it represents in current game mechanics and identify whether it needs to be retained, revised, or replaced after owner review.

### C. Printer and construction system boundaries

Compare the existing:
- 3D-printed fabricator chain (panels/I-beams and other defined component outputs).
- Regolith shell printer Mk1–Mk3 chain.
- ConstructionJob and related construction/covering services.
- Existing worldhouse, segment, shell, cover, and seal structures.

Determine where there is genuine reuse and where the capabilities have distinct outputs, geometry, interfaces, or process constraints. Verify whether the documented Regolith Shell Printers Mk1–Mk3 reference page actually exists; repair broken references only as a proposal, not in this read-only task.

### D. Potential expansion applications

Evaluate feasibility at a conceptual level, without designing new blueprints:
- Protective shell around inflatable tanks (existing initial application).
- Protective over-shell around an inflatable habitat.
- Regolith protective enclosure around an existing facility.
- Printed walls/roof or full facility shell.
- Local reinforcement and variable-thickness sections.
- Radiation protection, micrometeoroid/impact protection, thermal protection, and structural support as distinct performance requirements.

For each, say whether current code/data supports it, whether it is a plausible extension of the current system, or whether it likely needs a distinct construction workflow. Do not assume a facility shell is just a scaled-up tank shell.

### E. Wiki migration and architecture-document cleanup

The initial owner-intent migration is at:
`docs/wiki/infrastructure/regolith_construction_and_printed_enclosures.md`.

Review source documents and classify each as:
- Durable owner intent that belongs in the wiki.
- Current implementation contract that should remain a technical architecture/spec reference.
- Historical implementation record that should remain archived/completed.
- Duplicated, stale, or contradictory draft material that can be reduced to a short pointer.
- Unresolved idea that should remain explicitly marked open.

Prepare a cleanup proposal with exact paths and proposed action. Do not delete, rename, or rewrite source documents during this audit. In particular:
- Keep code-level job lifecycle details out of the general wiki unless they are stable architectural intent.
- Do not duplicate the same intent across multiple architecture files.
- Preserve completed task reports as history; do not rewrite their past claims.
- Correct broken links and obsolete statements only after confirming their intended replacement and owner approval.

## Required output

Create a concise synthesis in the agent-tasks summaries folder before any implementation task is drafted. Include:

1. **Original intent recovered** — what tank protection was meant to do and what expansion was anticipated.
2. **Historical task map** — task, status, outcome, dependencies, follow-ups, and any contradictions.
3. **Current code map** — exact files/classes/methods for request, validation, material calculation, job lifecycle, printer processing, completion, and persisted result.
4. **Verified vs unverified behavior** — distinguish tests, code paths, and actual runtime execution.
5. **Architecture gaps** — especially thickness-to-material calculation, geometry representation, persistent result properties, job lifecycle, and printer-generation limits.
6. **Application matrix** — tank / habitat / facility / general enclosure, with current support and likely extension effort.
7. **Wiki/document disposition** — exact list of source docs to retain, thin to pointers, archive, or update after approval.
8. **Smallest coherent next scope** — recommend what should be addressed first, what should be deferred, and what must not be built yet.
9. **Proposed task breakdown** — only after the evidence review; keep tasks thin and avoid inventing a large construction framework prematurely.

## Stop conditions

Stop and report rather than implement if:
- Historical documents conflict and the current owner intent cannot resolve them.
- The current job lifecycle has competing or unclear execution paths.
- A shared environmental or material model would need changes beyond the shell-printing scope.
- The correct boundary between shell printing, structural component fabrication, and facility construction is unclear.
- A new general geometry schema or construction abstraction appears necessary but is not already supported.

## Acceptance criteria

- [ ] Original tank-protection scope and intended expansion are accurately recovered.
- [ ] Relevant prior tasks, summaries, and source documents have been searched.
- [ ] Current implementation is traced end-to-end without relying on stale task reports.
- [ ] Thickness, material quantity, production time, and resulting physical properties are checked for consistency.
- [ ] ConstructionJob processing and completion lifecycle are verified.
- [ ] Printer generations and their actual supported outputs are identified.
- [ ] Candidate expansion applications are assessed without prematurely designing them.
- [ ] Wiki migration is reviewed and any needed corrections identified.
- [ ] A precise document cleanup/thinning proposal is produced without destructive edits.
- [ ] The smallest useful next development task is recommended.
- [ ] No code, test, schema, blueprint, operational-data, or existing-document changes are made as part of this review.
