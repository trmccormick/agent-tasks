---
date: 2026-12-07
status: draft
priority: MEDIUM
type: planning
project: GalaxyGame
---

# Plan the Luna Lava-Tube Internal Structure Portfolio

**Status:** Draft — planning only; not approved for promotion or dispatch.

## Objective

Define the portfolio of purpose-built structures that may be installed within the Marius Hills lava tube as the settlement grows beyond its initial inflatable starter units.

The objective is not to design a complete underground city in one pass. Identify the structures needed to support the initial crew, the structures likely to be needed as population and local industry grow, and optional capabilities that can be added when demand and resources justify them.

## Starting assumptions

- The first crew is supported by inflatable starter habitat units and associated life-support, storage, power, and surface infrastructure.
- The planning baseline is the established initial crew of six, with the planned follow-on group of six at six months. Do not invent a maximum population or exact growth rate.
- Additional structures are built inside the lava tube as site preparation, construction capability, materials, and utilities become available.
- The tube is intended to be sealed as a gas-retaining Worldhouse. That does not mean it is initially filled to habitat pressure or made uniformly habitable.
- On Luna, imported gas is too costly for initial bulk pressurization. The early Worldhouse captures and retains gases vented by settlement activity, recycles them where possible, and may gradually develop a slight ambient atmosphere.
- Inflatable starter habitats and other spaces needing breathable or specialized conditions retain their own pressure boundaries.
- Individual structures use the existing `structure_blueprint_v1` and `structure_operational_data_v1` templates with role-specific values and equipment fit.

## Candidate structure groups

Evaluate these as candidates, not as a pre-approved fixed list.

### Expected settlement needs

- **Expanded habitation:** additional crew living quarters and shared residential space as population grows.
- **Medical and health support:** a dedicated medical room or clinic, with capability sized to the actual settlement stage.
- **Workshop and maintenance:** repair, fabrication, tools, parts storage, and maintenance work areas.
- **Storage and logistics:** inventory, consumables, spare parts, equipment staging, and material handling.
- **Utilities and life support:** dedicated equipment rooms or structures where shared plant should not occupy habitat modules.
- **Waste handling and recycling:** collection, separation, processing, and safe storage where supported by the modeled production chain.

### Likely growth capabilities

- **Greenhouse / food production:** controlled-environment agriculture, nursery space, seed/plant propagation, water/nutrient handling, lighting and environmental controls. Evaluate whether selected growing areas can use the shared fiber-optic daylight distribution network, with controllable artificial grow lighting supplementing or replacing natural light as required. Do not assume every greenhouse zone receives daylight or shares identical lighting schedules; coordinate lighting needs with power, thermal management, and biological requirements.
- **Laboratory and research:** geology, materials testing, biological research, and sample handling; determine which functions need separate containment.
- **Industrial fabrication:** regolith/metal printing, component production, assembly and quality inspection, linked to the actual local manufacturing chain.
- **Communal and operational space:** shared dining, recreation, training, administration, and crew support as the settlement becomes more than a small outpost.

### Optional or later capabilities

- Larger agricultural areas and specialized bio-nursery facilities.
- Additional industrial bays or dedicated material-processing buildings.
- Expanded medical/research facilities and specialized containment.
- Larger public/community spaces and dedicated education/training areas.
- Other settlement amenities only where a plausible demand or gameplay role exists.

## Work required

1. Audit existing structure, module, unit, and facility data before creating a proposed structure list.
2. For each candidate, describe its role, users, expected stage of need, whether it is a standalone structure or a function that can remain in an existing module, and what it shares with other structures.
3. Identify footprint, height, mass, material, construction, power, hazard, safety, connection, and equipment-fit fields that must be populated in the existing generic templates. Do not invent numeric values.
4. Distinguish the sealed, low-pressure gas-retaining Worldhouse volume from independently pressurized habitats and specialized enclosures. Evaluate which internal structures can operate openly in the shared environment and which require their own sealed/controlled volume. Do not assume whole-tube habitat pressure.
5. Identify which structures can be built from existing imported components and which may benefit from locally printed regolith products, I-beams, panels, or later smelted materials.
6. Consider adjacency and operational separation: clean/dirty work, noisy/hot industrial areas, medical and biological containment, agriculture, habitation, storage, and traffic.
7. Identify which structures are genuinely required for the initial crew, which are driven by population growth, and which are optional investments.
8. Map candidate structures to generic construction workflows and the proposed lunar construction/service facility without assuming every facility can build every structure.
9. Keep expansion choices demand-driven. Do not encode an arbitrary mandatory order.

## Deliverables

- Candidate internal-structure catalog with expected / likely / optional classification.
- Structure-to-function map showing which functions remain in starter inflatables and which could move into dedicated structures.
- Preliminary adjacency and operational-separation considerations.
- Per-structure template-population requirements and evidence gaps.
- Local-vs-imported material and construction considerations.
- Genuine dependencies and candidate implementation tasks, if supported by the audit.

## Acceptance criteria

- [ ] Initial inflatable units remain the starting habitat and are not treated as obsolete by default.
- [ ] Candidate structures are grounded in existing ideas, data, or identifiable settlement needs.
- [ ] Expected needs are distinguished from optional future amenities.
- [ ] No invented dimensions, masses, power levels, material quantities, population limits, or construction schedules.
- [ ] Existing generic structure templates are reused.
- [ ] No fixed build order is imposed beyond real prerequisites.
- [ ] No code, wiki, mission JSON, blueprints, operational data, or Rake files are changed.
