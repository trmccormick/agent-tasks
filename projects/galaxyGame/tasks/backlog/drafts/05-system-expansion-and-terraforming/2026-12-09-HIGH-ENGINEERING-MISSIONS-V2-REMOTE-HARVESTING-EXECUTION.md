# Missions V2 — Make Remote Harvesting an Executable, Reusable Operation

**Status:** DRAFT — planning / implementation scoping only; not dispatched.

## Purpose

Make the reusable remote atmospheric-harvesting mission family executable through the intended missions_v2 path. Sol's Venus Mk2 and Titan Mk3 operations are the initial examples, but the implementation must not hardcode either destination or turn the mission library into a scripted planetary campaign.

The goal is a reusable capability the AI Manager can later select and configure from available tasks, hardware, world data, logistics, and demand.

## Current source findings

Verified against the current GalaxyGame source and recorded in `docs/wiki/logistics/skimmer_and_mixed_volatiles.md`:

- `TaskExecutionEngineV2#execute_effect` has no atmospheric `harvest` action. Unknown actions are logged as skipped and return success.
- V2 `transfer_resource` and `manufacture` handlers log the requested operation and return success without moving inventory or manufacturing output. `check_unit_state` also returns success without verifying state.
- The legacy engine recognizes a legacy `harvest` task type, but its `harvest_resources` method is also a success-only placeholder.
- `AIManager::AtmosphericExtractionService` currently transfers raw atmospheric mass from a source body's Atmosphere directly to a target body's Atmosphere. It does not first create cargo in the harvesting craft.
- The subsequent cycler offload reads the skimmer's separate Atmosphere. The inspected extraction and offload steps therefore do not form one connected mass-transfer path.
- `Resource::AtmosphericHarvester`, `Craft::Harvester`, and `AIManager::AtmosphericHarvesterService` are distinct code paths. Their current APIs and call sites must be reconciled before selecting an implementation path.

## Intended reusable operation

The configured operation must keep these locations independent:

1. Launch / staging location.
2. Harvest destination and site.
3. Receiving / delivery destination.

The initial Sol examples include Earth → Venus → Luna and Titan → Luna before Mars infrastructure is ready. In the mature Sol network, Saturn/Titan harvesting becomes a persistent planetary-system operation and cyclers deliver harvested gases to Mars orbital depots. These are configurations and stages of the same reusable capability, not separate hardcoded mission engines.

## Required behavior

- Read the source body's actual modeled atmospheric composition; do not assume a fixed Venus or Titan recipe.
- Remove harvested mass from the source atmosphere and account for any operational exhaust separately.
- Preserve constituent identities and masses through extraction, onboard processing for the craft's own operational needs, cargo storage, transit, cycler transfer, and receiving-depot offload.
- Use existing craft inventory, attached storage, item composition metadata, cycler cargo, and depot inventory paths where they can correctly represent the operation. Do not introduce parallel inventories without evidence they are needed.
- Enforce real storage/cargo capacity and prevent double-counting between craft, tank, cycler, and receiving inventories.
- Keep harvesting separate from bulk separation/refining at the receiving depot and separate from cycler transport.
- Make unsupported actions and failed operations return a real failure; never report success merely because an effect was skipped or logged.
- Keep route, source, receiving point, craft fit, and applicable processing capabilities data-driven.
- Preserve existing mission and AI Manager boundaries; do not add Venus/Titan special cases to the generic executor.

## Work required

1. Trace the complete current call path from missions_v2 task loading and effect execution through atmospheric extraction, craft cargo/storage, docking, cycler transfer, and receiving-depot inventory.
2. Reconcile the three existing harvester-related service/model paths and identify the smallest coherent existing implementation path. Record alternatives and why they are rejected.
3. Define the minimum V2 effect/task contract needed for configured harvesting and cargo transfer. Reuse established task-library conventions; do not invent a second task format.
4. Implement the smallest reusable operation and any strictly required corrections to existing inventory/capacity handling. Split unrelated manufacturing, generic transfer, or AI Manager runtime work into separate drafts unless they are direct blockers.
5. Add focused specs proving source mass reduction, composition preservation, craft capacity enforcement, one-time cycler transfer, receiving-depot delivery, and failure behavior.
6. Verify with targeted tests and a representative Rake/demo path only as supplemental evidence. A Rake success alone does not prove V2 production execution.
7. Update the active wiki with actual implementation status and remaining limitations.

## Acceptance criteria

- A missions_v2 task can invoke a supported harvesting operation using data-driven source, craft, route, and receiver configuration.
- Harvested mass is accounted for exactly once from source through receiver, with constituent composition preserved.
- Capacity constraints and unsupported/failed effects prevent false success.
- The same operation supports both early Titan-to-Luna delivery and the later Titan-to-cycler-to-Mars-depot supply configuration without destination-specific executor branches.
- Tests exercise the actual V2 execution path, not only direct service methods or independently seeded cargo.
- The implementation and wiki clearly distinguish verified behavior from design intent.

## Boundaries

- Do not create Venus- or Titan-specific harvest services solely to make the examples pass.
- Do not assume a fixed gas ratio, throughput, fleet size, mission duration, or tank capacity.
- Do not redesign HLT Mk2/Mk3 hardware fits or edit operational JSON as part of this task.
- Do not implement depot bulk separation, AI Manager expansion scoring, cycler scheduling, or unrelated general manufacturing unless the trace proves a narrow dependency; file separate drafts for those capabilities.
- Do not change storyline or owner-approved route intent.
- This draft does not authorize dispatch or implementation until reviewed and promoted through the normal agent-task workflow.

## References

- GalaxyGame wiki: `docs/wiki/logistics/skimmer_and_mixed_volatiles.md`
- GalaxyGame wiki: `docs/wiki/infrastructure/atmospheric_harvesting.md`
- missions_v2 guide: `galaxy_game/data/json-data/missions_v2/guides/remote_resource_harvesting.md`
- HLT Mk2 draft: `tasks/drafts/05-system-expansion-and-terraforming/hlt-mk2-venus-harvesting/README.md`
- HLT Mk3 draft: `tasks/drafts/05-system-expansion-and-terraforming/hlt-mk3-titan-harvesting/README.md`
