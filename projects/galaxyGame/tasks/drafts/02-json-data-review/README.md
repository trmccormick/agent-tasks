# JSON Materials and Active-Unit Blueprint Build Review

**Priority:** Immediate foundation work; proceeds in parallel with StarSim stabilization  
**Status:** Draft organization only; contents not yet reconciled

This workstream is separate from StarSim planetary generation. Focus on correcting the project's JSON data and the code/data path that turns blueprints into active units.

The review should specifically investigate:
- Materials data and related material definitions, references, and consistency issues.
- The build/instantiation process that creates active units from blueprints.
- Mismatches between blueprint definitions, operational data, material requirements, and the implementation that consumes them.

Use the current wiki and verified code as authority. Record conflicts rather than silently choosing a source. Do not stage or commit raw JSON unless current project rules explicitly authorize it.

## Requirements versus design

Rake tasks and mission/task descriptions are evidence of the intended game outcome and the behavior that should be validated. They are not automatically authoritative hardware specifications or instructions to invent JSON values. Start by understanding the intent, then inspect the actual code path, JSON templates, existing records, related examples, tests, and wiki. Determine which capabilities already exist, which are incomplete or inconsistent, and which genuinely need to be designed. Only then propose blueprint and operational-data changes. Keep verified implementation facts, owner-reported intent, proposed design choices, and unresolved questions visibly separate. A draft JSON record is not an approved design merely because it has been written.

## Reuse existing item, inventory, and aggregate-data patterns

Do not create a new subsystem when the existing data and lookup services already represent the requirement.

- Materials, gases, fuels, components, and finished products are inventory items resolved through the existing lookup services. Storage equipment (including fuel/gas tanks) supplies capacity and compatibility limits; the stored contents remain ordinary inventory items. A tank does not need a special per-substance storage simulation.
- Repeated physical elements can be represented by aggregate quantities keyed by item/type, using the type's metadata to calculate collective behavior. A solar-shade swarm with `CNT Panel Mk1: 1,000` calculates its total shading from the panel metadata and count. A worldhouse can estimate required panel/I-beam quantities and track aggregate damaged and replacement counts. Do not create one live record per panel, beam, or swarm element unless individual identity is a demonstrated gameplay requirement.
- Variant operational data may include a recommended NPC/player starting fit. It is a configuration recipe only: each component must be available as inventory, purchased or manufactured, transported, and installed through existing systems. It is not free equipment.
- Prefer existing blueprint/variant/operational-data shapes and lookup/build/assembly services. Tune the existing records to credible game-scale values; do not expand the schema or introduce bespoke simulation architecture merely to represent a different material, gas, container, or repeated component.

This folder is not a dispatch queue. Individual tasks must be revalidated and narrowed before dispatch.


## First task: capability and data definition

Before implementation tasks are drafted, the first task in this phase must inventory the affected JSON schemas and assets, materials, blueprints, operational data, active-unit construction path, consuming code, recipes/BOMs, references, and existing tests. Identify what exists, what is inconsistent, what needs revision or design, and what manufacturing/build capabilities are missing. Derive bounded implementation and validation tasks from that evidence; do not edit raw JSON during this planning review without separate authorization.
