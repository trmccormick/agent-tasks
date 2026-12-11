# V2 mission profile loading and authoring cleanup

**Status:** Draft package — planning only; not approved for backlog promotion or dispatch.

## Purpose

Recent V2 mission work exposed a mismatch between the intended file-based mission structure, the profile/template guidance, and what `TaskExecutionEngineV2` currently loads. The Luna mission Rake contains a working example of some V2 profile/plan/phase resolution, but also contains mission-specific setup and hardcoded behavior that must not become generic engine behavior.

This workstream is also foundational to the AI Manager. The Manager is responsible for strategic choices and task direction; EngineV2 is the execution foundation that must carry those assignments through reusable mission/task definitions into domain services and deployed units. Those systems must produce persisted, observable outcomes and trustworthy operational feedback. The Manager's limited current wiring is therefore partly a downstream dependency: it needs a reliable engine and real domain capabilities to invoke and observe. This package establishes and verifies that foundation; it does not implement Manager strategy or runtime wiring.

This package separates the correction into three bounded tasks:

1. **Confirm and clarify the canonical V2 authoring contract.** Inspect the actual templates, current Luna files, engine, Rake, and wiki; then clarify the template/wiki so agents know what belongs in each file.
2. **Add generic V2 profile loading to `TaskExecutionEngineV2`.** Move only the reusable loading and reference-resolution responsibilities into the engine; do not copy Luna-specific execution setup.
3. **Audit and correct the mission V2 files created/tuned during the recent Haiku pass.** Preserve valid work, identify structural/semantic mismatches against the confirmed contract, and correct only supported findings.

## Intended structure to confirm

The expected separation is:

- **Profile:** mission identity, objective, target/context, constraints and references to the mission plan; not a container for duplicated phase/task definitions when using the file-based V2 structure.
- **Mission plan:** the mission's phase sequence/organization and references to phase definitions.
- **Phase:** a bounded stage that references reusable task definitions and expresses its own phase-level dependencies/conditions.
- **Manifest:** the mission's required hardware/resources/capabilities and other supported execution inputs, using the established manifest contract.
- **Task:** a reusable operation definition; mission-specific choices/configuration should reference or parameterize it rather than create near-duplicate mission-only task definitions.

This is a working hypothesis to verify against the current local templates, Luna fixtures, code, tests and active wiki before treating it as canonical. Do not impose a new schema based only on this summary.

The intended profile layout is one JSON file directly under `missions_v2/profiles/`. A subfolder containing only one profile JSON is not a supported or useful profile package and creates unnecessary path depth. The current Rake resolves a named profile directly from `MISSIONS_V2_PROFILES_PATH`; it does not recursively discover profile subfolders. The current local working tree shows this convention has drifted and must be corrected as part of the profile-data task, after checking references and preserving unrelated work. Separate mission plans, phases, manifests and task definitions remain in their own collection directories. The older root-level profile with inline `phases` must be classified against current code/tests; do not assume inline phases are the desired V2 contract.

## Work sequence and dependencies

The package now starts with a read-only reconciliation task so Qwen can harvest historical engine work and inspect the current code while Claude is unavailable. It does not authorize implementation.

- **Task 0 — TaskExecutionEngineV2/Rake readiness audit:** first, read-only and Qwen candidate. Reconcile historical tasks and summaries with current engine code, specs and Rake entry points. Include the LegacyPortAdapter / `register_to_bus` discrepancy recorded in `NEEDS_REVIEW.md`. Deliver a capability map, execution traceability matrix, AI Manager dependency map, and evidence-based task split. Stop for owner review.
- **Task 1 — Authoring contract/template:** establish the source-backed contract and update active wiki/template guidance. Use the audit findings to avoid documenting unsupported engine behavior as if it already works.
- **Task 2 — Engine loader:** depends on Task 1's confirmed contract. Implement only generic loading/resolution and focused tests.
- **Task 3 — Mission data correction:** depends on Task 1. Can proceed alongside Task 2 after the contract is approved, but validate against the engine's actual supported loader contract before declaring files runnable. Do not edit the owner's in-progress local blueprint/operational data.

After the audit and owner review, create or refine only the additional small implementation tasks supported by the evidence. Likely boundaries to assess are plan dependency execution, parameter interpolation, asset reservation/locking, bus registration/routing correctness, selected effect-handler correctness, and the Luna Rake integration/acceptance harness. These are not automatically approved tasks and must not be bundled into one engine rewrite.

Task 2 and Task 3 must coordinate their findings; neither should invent a competing schema. The data correction task must not be used to conceal loader defects, and the engine task must not silently rewrite mission content. The Rake acceptance work comes after the generic loader and only the required handlers are stable; the Rake must prove actual persisted effects, not merely successful parsing or printed declarations. This is the prototype execution baseline that later AI Manager work can rely on; it is not a permanent Rake-driven operating model.

## Boundaries

- This is a draft planning package, not authorization to edit local mission JSON or application code.
- Do not bulk-rewrite every historical file under `missions_v2`; begin with the current active profiles/plans/phases/manifests and the mission examples relevant to current work.
- Do not confuse the broad reusable `missions/tasks_v2` library with the mission-facing `missions_v2/tasks` collection. Establish the intended relationship from the active wiki and actual consumers.
- Do not copy the Luna Rake's inventory seeding, settlement bootstrap, fixed phase ordering, special path fallbacks, outcome verification, or other mission-specific setup wholesale into the generic engine.
- Do not broaden this into implementing placeholder effect handlers or all end-to-end AI Manager operations. Identify execution blockers that prevent the Manager from using those capabilities, but leave implementation to separately approved, deployment-driven tasks.
- Do not lock blueprint-dependent quantities, masses, costs, crew/equipment counts, schedules, or other mission values while Claude's blueprint work remains in progress.
- Keep task files thin and point to the active wiki for durable design decisions.
- Do not commit raw JSON data files; follow the current local-data workflow and preserve ignored/uncommitted files.

## Design authority and starting points

- [Mission Profiles, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md)
- [AI Manager service](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md)
- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`
- `galaxy_game/config/initializers/game_data_paths.rb`
- `galaxy_game/lib/tasks/luna_mission.rake`
- Current local `data/json-data/missions_v2/` templates, profiles, mission plans, manifests, phases and tasks. These may be gitignored; inspect the actual checkout and do not substitute stale remote copies.

## Completion

The package is ready for owner review when the three task files are present, cross-linked, and clearly identify their dependency order. Nothing is promoted or dispatched by creating this package.
