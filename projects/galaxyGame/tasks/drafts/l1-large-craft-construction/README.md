# L1 generic large-craft construction

**Status:** Draft planning package — future work; not approved for promotion or dispatch.

## Purpose

Define a reusable, data-driven construction workflow for large craft built at the L1 shipyards. A mission should provide references to:

- the craft's physical blueprint; and
- the craft's operational-data configuration.

The mission/task files should select and drive the generic construction activities. They should not contain a separate hardcoded construction implementation for every craft type.

The tug is the first construction example and the cycler is the next. The same system should eventually support other eligible large craft without being designed around any one vehicle. Atlas is a future example only; Atlas development and blueprint reconstruction are explicitly outside this package's current scope.

## Evidence from the existing code

The repository already contains useful pieces:

- `Construction::OrbitalShipyardService` creates construction projects, accepts material deliveries, advances progress, and creates a craft record at completion.
- `Manufacturing::CraftFactory` provides a blueprint-based craft factory.
- Blueprint lookup, material generation, manufacturing, and unit/module assembly services already exist.
- The shipyard service's class-level `create_shipyard_project(station, blueprint_id)` method is explicitly a stub.
- The instance method accepts only a blueprint ID and does not independently resolve an operational-data reference.
- The current project creation path does not establish a complete, verified blueprint-derived bill of materials and delivered-material ledger.
- The current completion path creates a basic `Craft::BaseCraft` record using operational data embedded in the blueprint; it does not prove full configuration installation, assembly, testing, or commissioning.
- The tug integration spec is pending and describes an older bespoke workflow. It is useful historical evidence, not a verified generic implementation.

See the active code and wiki references in the individual tasks. Recheck them before implementation because this package is intentionally future-facing.

## Intended division of responsibility

- **Blueprint:** physical craft definition, interfaces, structural requirements, material/build requirements, and the information needed to determine whether the shipyard can build it.
- **Operational data:** selected role/configuration, equipment fit, operational capabilities, and mission-specific setup.
- **Mission/profile:** identifies the requested craft by passing the two data references and the destination/facility context.
- **Reusable mission tasks:** express generic activities such as validate build request, stage materials, assemble craft, install/configure equipment, verify, and commission. They should not duplicate craft-specific BOMs or hardcode a tug/cycler sequence beyond genuine differences.
- **Shipyard/manufacturing services:** execute those activities using existing lookup, inventory, manufacturing, assembly, and craft-factory capabilities.

The system must validate the inputs independently. It must not assume operational data can fill missing physical blueprint specifications, or that a blueprint automatically supplies a complete operational fit.

## Planned task order

1. **Construction contract and capability audit:** confirm the exact input references, current data schemas, existing service responsibilities, and required shipyard capabilities. Update the active wiki with the agreed contract and explicit current-code versus target behavior.
2. **Generic shipyard build pipeline:** close the verified implementation gaps by composing existing services into a real project lifecycle driven by both input references. Avoid a parallel bespoke manufacturing or craft-creation stack.
3. **Reusable mission task pattern and craft examples:** define the generic mission-facing task set and demonstrate it with the tug, then the cycler. Keep each craft request thin: references and legitimate mission-specific constraints only.

Tasks 2 and 3 depend on Task 1's confirmed contract. The mission-task work should be coordinated with the current `missions_v2` authoring/execution contract; do not create a second task schema or bypass the generic V2 loader.

## Scope boundaries

- Future work for when L1 shipyards are available; not a current implementation priority.
- Draft planning only. Do not change runtime code, blueprints, operational data, or mission JSON as part of this package.
- Do not create separate tug and cycler construction engines or duplicate generic mission tasks.
- Do not assume all large craft fit every shipyard. The build request must be checked against the facility's actual capabilities and report unsupported requirements.
- Do not hardcode material quantities, construction durations, crew counts, equipment counts, or engineering values in the generic task definitions.
- Do not use operational data to invent missing physical blueprint specifications.
- Do not include Atlas blueprint work or Atlas mission development.
- Do not treat project progress reaching 100% as proof of physical assembly or successful commissioning. Verification must be based on actual created/configured state and supported capability checks.
- Do not revive the old tug-specific architecture task as written. Harvest useful evidence from it, but reconcile it against current code and the generic design.

## Design authority

Use the active GalaxyGame wiki and current code as authority. Record code/wiki conflicts in `NEEDS_REVIEW.md`; do not silently promote old task assumptions. Keep these task files thin and link durable decisions to the wiki.

Nothing in this folder is promoted or dispatched by its creation.
