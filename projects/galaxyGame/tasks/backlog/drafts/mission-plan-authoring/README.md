# Shared Mission-Plan Authoring and Administration

**Status:** Draft workstream — future UI work only; not approved for promotion or dispatch.

## Purpose

Track the later Admin and Player interfaces for the shared GalaxyGame mission-plan system. NPC mission plans are the initial practical use cases while reusable tasks, parameters, prerequisites, and execution are being established. This workstream must reuse that same system rather than create separate NPC, Player, or Admin mission engines.

## Design authority

- [Mission Profiles, Templates, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md)
- [Admin Dashboard and AI Manager](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/ui/03_admin_and_ai_manager.md)
- [Interstellar Communications](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/interstellar_communications.md)
- [V2 mission profile loading and authoring cleanup](../missions-v2-profile-loading/README.md)

The wiki is the durable design authority. These task files should remain thin and identify only the UI work and its dependencies.

## Shared architecture contract

- NPC AI creates/selects/manages plans for NPC-controlled assets.
- Players later compose, save, and assign plans for their own assets through a simple UI.
- Admin pages provide authorized access to NPC plans, custom-mission installation/selection, operational inspection, and behavior adjustment.
- All three use the same mission-plan representation, reusable task definitions, parameter contract, prerequisite evaluation, and execution system. The difference is plan author, asset scope, and authority.
- Admin editing of an individual mission plan is distinct from changing an NPC's standing behavior policy.
- Reusable definitions and saved profiles are not active mission runs. Runtime state and outcomes remain authoritative simulation state.
- A craft may execute an already-loaded plan autonomously within its onboard capabilities and authority. Remote commands and acknowledgments are subject to communications delay.
- Inventory visibility is not cargo teleportation. Physical cargo transfers require logistics capacity and time. Exact pacing and balance remain open for later gameplay tuning.

## Work sequence and gates

1. **Prerequisite — shared task and mission execution foundation.** The missions-v2-profile-loading package and its evidence-based follow-ups must establish the supported plan/task loading, parameter passing, prerequisite, and execution contracts. Do not duplicate or bypass that work.
2. **Admin NPC mission-plan management.** Refine the existing Admin AI Manager / mission workspaces to inspect NPC-authored plans and runs, install/select custom missions, and adjust authorized plan or behavior settings. Reuse existing prototype pages and shared services.
3. **Player mission-plan builder.** Once the task library, plan contract, and assignment APIs are ready, provide a simple Player UI to assemble plans from available tasks/templates, configure supported values and conditions, save profiles, and assign them to owned assets.
4. **Integration and permission verification.** Verify that NPC, Player, and Admin interfaces act on the same definitions and execution records with the correct ownership and authority boundaries.

The Admin task may be planned while the shared engine work proceeds, but it must not invent or simulate unsupported backend capabilities. The Player builder is explicitly downstream of a usable task catalog and execution contract.

## Boundaries

- No new mission engine, NPC-only task runner, Player-only task runner, or duplicate task definitions.
- No hardcoded task-specific equipment variants where a manifest parameter can identify the requested unit.
- No application code, API, schema, mission JSON, blueprint, operational-data, logistics simulation, or communications implementation is authorized by creating this draft package.
- Do not make inventory globally shared or instantly transferable.
- Do not prescribe exact communications or logistics delay formulas; tune after integrated gameplay exists.
- Do not move any task to backlog/current or dispatch it without the prescribed independent review and human approval workflow.
