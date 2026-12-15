# Generic large-craft construction

**Status:** Draft planning package — future work; not approved for promotion or dispatch.

## Purpose

Define a reusable, data-driven construction workflow that can be used at suitable construction facilities, rather than a workflow hardcoded specifically for L1 or for one craft type. A mission/build request should provide references to:

- the craft's physical blueprint;
- the craft's operational-data configuration; and
- the selected construction facility/location.

The mission/task files should select and drive the generic construction activities. They should not contain a separate hardcoded construction implementation for every craft type or construction location.

The L1 shipyards are the first planned application for large craft. Luna will also need this capability to build its locally produced transport craft once those craft are designed. The same underlying build process should support both, while checking the actual capabilities, resources, and logistics of the selected facility. L1 shipyards and lunar construction facilities must not be assumed to have identical capabilities.

The tug is the first construction example and the cycler is the next. Luna-built transports are a later application once their designs and facility requirements are established. Atlas is a future example only; Atlas development and blueprint reconstruction are explicitly outside this package's current scope.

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

See the active code and wiki references in the individual tasks. Recheck them before implementation because this package is intentionally future-facing. The existing orbital shipyard service is evidence for an L1 implementation, not proof that lunar surface construction facilities already have equivalent support.

## Intended division of responsibility

- **Blueprint:** physical craft definition, interfaces, structural requirements, material/build requirements, and the information needed to determine whether a facility can build it.
- **Operational data:** selected role/configuration, equipment fit, operational capabilities, and mission-specific setup.
- **Build request/mission profile:** identifies the requested craft by passing the two data references, selected construction facility/location, and legitimate mission constraints.
- **Reusable mission tasks:** express generic activities such as validate build request, stage materials, assemble craft, install/configure equipment, verify, and commission. They should not duplicate craft-specific BOMs or hardcode a tug/cycler/transport sequence beyond genuine differences.
- **Construction/manufacturing services:** execute those activities using existing lookup, inventory, manufacturing, assembly, and craft-factory capabilities.
- **Facility capability data:** describes what the selected location can actually do, including relevant manufacturing, handling, power, material availability, and logistics capabilities. Facility-specific limitations belong in capability data and validation, not craft-name branches in the generic workflow.

The system must validate the inputs independently. It must not assume operational data can fill missing physical blueprint specifications, or that a blueprint automatically supplies a complete operational fit. It must also reject or defer a build when the selected facility cannot meet the craft's requirements.

## Planned task order

1. **Construction contract and capability audit:** confirm the exact input references, current data schemas, existing service responsibilities, and facility capability representation. Include both L1 shipyard use and the later Luna transport use case. Update the active wiki with the agreed contract and explicit current-code versus target behavior.
2. **Generic construction build pipeline:** close the verified implementation gaps by composing existing services into a real project lifecycle driven by both craft data references and the selected facility. Avoid a parallel bespoke manufacturing or craft-creation stack.
3. **Reusable mission task pattern and craft examples:** define the generic mission-facing task set and demonstrate it with the tug, then the cycler. As part of this task, review the existing tug and cycler construction/deployment mission plans and remove or rewrite any craft-specific construction steps that duplicate the generic workflow. Keep each mission's operational purpose, deployment sequencing, cargo/equipment payload, and genuine mission-specific constraints separate from construction mechanics. The tug and cycler remain distinct craft and missions; only their construction workflow is shared.
4. **Legacy tug-task disposition:** the old tug-specific architecture/design task is superseded by this package. Retain it only as historical evidence; do not dispatch it or use its proposed three-phase mission, hardcoded facility assumptions, material values, or implementation recipe as requirements.

Tasks 2 and 3 depend on Task 1's confirmed contract. The mission-task work should be coordinated with the current `missions_v2` authoring/execution contract; do not create a second task schema or bypass the generic V2 loader.

## Scope boundaries

- Future work; not a current implementation priority.
- Draft planning only. Do not change runtime code, blueprints, operational data, or mission JSON as part of this package.
- Do not create separate tug, cycler, or Luna-transport construction engines or duplicate generic mission tasks.
- Do not assume all craft fit every facility, or that L1 and Luna have identical construction capabilities. The build request must be checked against the selected facility's actual capabilities and report unsupported requirements.
- Do not hardcode material quantities, construction durations, crew counts, equipment counts, or engineering values in the generic task definitions.
- Do not use operational data to invent missing physical blueprint specifications.
- Do not include Atlas blueprint work or Atlas mission development.
- Do not treat project progress reaching 100% as proof of physical assembly or successful commissioning. Verification must be based on actual created/configured state and supported capability checks.
- Do not revive the old tug-specific architecture task as written. Harvest useful evidence from it, but reconcile it against current code and the generic design.
- Do not treat the old phase roadmap's tug/cycler deployment narrative as authoritative where it conflicts with current wiki/code or the corrected craft capabilities. Record unresolved conflicts in GalaxyGame `NEEDS_REVIEW.md`; update only the active wiki/mission plan after evidence review.

## Design authority

Use the active GalaxyGame wiki and current code as authority. Record code/wiki conflicts in `NEEDS_REVIEW.md`; do not silently promote old task assumptions. Keep these task files thin and link durable decisions to the wiki.

Nothing in this folder is promoted or dispatched by its creation.
