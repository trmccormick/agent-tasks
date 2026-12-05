# JSON Materials and Active-Unit Blueprint Build Review

**Priority:** Immediate foundation work; proceeds in parallel with StarSim stabilization  
**Status:** Draft organization only; contents not yet reconciled

This workstream is separate from StarSim planetary generation. Focus on the project's materials and JSON data, the code/data path that turns blueprints into active units, and the concrete requirements for the HLT Prototype demonstration mission. The immediate data work is deliberately narrow: the HLT Prototype and its operational fittings, plus the new small Mk1 satellite required by that demonstration. Establish the needed data first; review and plan code changes only after those requirements are clear.

The review should specifically investigate:
- Materials data and related material definitions, references, and consistency issues.
- The build/instantiation process that creates active units from blueprints.
- Structures, units, modules, rigs, and installed equipment: their existing properties and operational data, including mass/dimensions/capacity, power demand or generation, heat/temperature where defined, environmental requirements, inputs/outputs, throughput, efficiency, and operating limits.
- How those blueprint and operational-data properties are loaded, interpreted, and consumed by runtime code; distinguish data that exists from behavior that is actually implemented.
- Mismatches between blueprint definitions, operational data, material requirements, and the implementation that consumes them.

Use the current wiki and verified code as authority. Record conflicts rather than silently choosing a source. Do not stage or commit raw JSON unless current project rules explicitly authorize it.

## Current demonstration focus

The immediate target is only the HLT Prototype demonstration mission, not the full precursor run. Complete the prototype materials, templates, operational data, and fittings before defining the required code changes. The new Mk1 satellite is a small reusable platform sized for this mission, with GCC mining and communications as its primary roles; its communications equipment can also provide relay service when suitably deployed. Alternative fittings may support communications-only, survey, or additional GCC mining missions. The existing generic satellite is too large for this demonstration and is deferred to Mk2. Reuse and tune existing chassis and components wherever practical; identify genuinely missing parts separately. Do not expand this immediate work into general infrastructure aggregation or thermal-management design unless the demonstration requirements expose a direct dependency.

## Requirements versus design

Rake tasks and mission/task descriptions are evidence of the intended game outcome and the behavior that should be validated. They are not automatically authoritative hardware specifications or instructions to invent JSON values. Start by understanding the intent, then inspect the actual code path, JSON templates, existing records, related examples, tests, and wiki. Determine which capabilities already exist, which are incomplete or inconsistent, and which genuinely need to be designed. Only then propose blueprint and operational-data changes. Keep verified implementation facts, owner-reported intent, proposed design choices, and unresolved questions visibly separate. A draft JSON record is not an approved design merely because it has been written.

## Reuse existing item, inventory, and aggregate-data patterns

Do not create a new subsystem when the existing data and lookup services already represent the requirement.

- Materials, gases, fuels, components, and finished products are inventory items resolved through the existing lookup services. Storage equipment (including fuel/gas tanks) supplies capacity and compatibility limits; the stored contents remain ordinary inventory items. A tank does not need a special per-substance storage simulation.
- Repeated physical elements can be represented by aggregate quantities keyed by item/type, using the type's metadata to calculate collective behavior. A solar-shade swarm with `CNT Panel Mk1: 1,000` calculates its total shading from the panel metadata and count. A worldhouse can estimate required panel/I-beam quantities and track aggregate damaged and replacement counts. Do not create one live record per panel, beam, or swarm element unless individual identity is a demonstrated gameplay requirement.
- Variant operational data may include a recommended NPC/player starting fit. It is a configuration recipe only: each component must be available as inventory, purchased or manufactured, transported, and installed through existing systems. It is not free equipment.
- Prefer existing blueprint/variant/operational-data shapes and lookup/build/assembly services. Tune the existing records to credible game-scale values; do not expand the schema or introduce bespoke simulation architecture merely to represent a different material, gas, container, or repeated component.

This folder is not a dispatch queue. Individual tasks must be revalidated and narrowed before dispatch.


## Draft task sequence

The work is split into bounded reviews rather than one broad audit:

1. **Shared materials, equipment, and build-data review** — establish the material/inventory conventions, blueprint-to-active-unit path, installed-equipment property conventions, and runtime consumers needed by both demonstration efforts.
2. **HLT Prototype hardware and operational-data review** — apply those shared findings to the prototype vehicle, payload, sample robots, support equipment, materials, fittings, and deployment capabilities.
3. **Mk1 GCC-mining and communications satellite data review** — apply the shared findings to the new smaller Mk1 platform, its combined mining/communications fit, and reusable alternate configurations.

The HLT and satellite reviews may inspect their respective assets independently, but their final recommendations should use the shared audit's verified conventions. These are draft work orders, not a dispatch queue; review and approve one task at a time.

The HLT Prototype Launch workstream owns the integrated mission-profile Rake test and mission-level validation. This JSON review workstream owns the underlying materials, blueprint/variant, operational-data, and equipment requirements. Avoid duplicating the mission-test task here.

Claude's current JSON work is being done on a separate working copy. Do not treat that work as authorization to change the main repository's code or JSON.
