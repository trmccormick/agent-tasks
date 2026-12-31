# Potential Game-Data Generation Domains and Use Cases — 2026-12-31

**Status:** Research report; planning/review only  
**Workstream:** Optional Game-Data Generation — Draft 02  
**Application repository/revision:** `trmccormick/galaxyGame`, `main` at `8f3ee8028249e55b5e61d9daf45f85275d043495` (the revision used by the Draft 01 audit)  
**Task repository:** `trmccormick/agent-tasks`

## 1. Objective and evidence boundary

This report evaluates whether optional data preparation/generation has concrete uses beyond equipment blueprints and operational data. It does not assume that every structured-data family should be generated, that an LLM is the right mechanism, or that the candidate areas share one schema or pipeline.

The investigation used the Draft 01 current-state audit and active wiki pages, plus repository search results for current data directories, templates, code owners, and consumers. This is a tracked-source/documentation review, not a local working-tree audit. No tests, runtime commands, LLM calls, or local JSON validation were performed. Directory/file presence and consumer behavior must be refreshed against the current local working tree before any implementation decision.

Evidence labels:
- **VERIFIED** — directly supported by the inspected tracked source or active wiki.
- **REPORTED** — recorded in a prior audit/wiki snapshot but not independently reproduced here.
- **UNRESOLVED** — requires deeper file-level/schema/call-path validation or owner decision.
- Recommendations are explicitly recommendations, not established requirements.

## 2. Governing constraints

The active optional-generation wiki establishes that:
- Early technology, foundational equipment, and initial reference data are hand-authored.
- Later data may be prepared where useful, including future technology without a direct real-world equivalent.
- Generated designs must build on existing equipment, materials, processes, designs, and capabilities.
- Core game operation and ordinary tests must not require an LLM, local model, or provider.
- Generated records, once accepted, should be consumed as ordinary data.
- Deterministic scripts and transformations may be more suitable than LLMs for some work.
- Parseable JSON alone is not acceptance: structure, references, compatibility, and game-context relationships matter.

These are the boundaries for every candidate below. They do not establish a fixed domain list, generation schedule, technology-tier count, approval workflow, or model/provider.

## 3. Candidate domains

### 3.1 Technology progression and technology definitions

**Evidence**
- **VERIFIED:** The repository concept map identifies `data/json-data/tech_tree/` as the home of 19 technology categories, including biotechnology, computing/AI, construction/manufacturing, materials science, mining/resource processing, power generation, propulsion, robotics, and sensor/instrumentation.
- **VERIFIED:** Blueprint `required_technology` fields refer to technology definitions; the concept map also identifies cost validation as a consumer.
- **VERIFIED:** The relationship between settlement-wide Technology Level and per-blueprint MK generations is documented as an open question.
- **VERIFIED:** The optional-generation owner intent specifically contemplates later/future technology without direct real-world equivalents, grounded in established capabilities.
- **Source paths:** `data/json-data/tech_tree/`; blueprint records under `data/json-data/blueprints/`; `docs/wiki/engineering/unit_and_manufacturing_blueprints.md`; `docs/wiki/technical/optional_game_data_generation.md`; concept inventory `docs/wiki_reorganization/analysis/CORE_CONCEPT_MAP.md`.

**Potential use case**
Prepare candidate later-stage technology records or technology extensions when a concrete equipment/manufacturing capability needs a justified progression step and no suitable existing technology record exists.

**Authoritative context and constraints**
Existing technology records, prerequisite relationships, blueprint technology requirements, established materials/processes/equipment, and the documented distinction/open relationship between Technology Level and MK. A proposal must not silently invent a new tier model, unlock semantics, or unsupported physical capability.

**Consumer**
Technology-tree data and blueprint prerequisite/cost validation. Exact runtime consumers and validation coverage need call-path confirmation.

**Alternatives**
Manual technology design is preferable for foundational or strategically significant technology. Deterministic consistency checks, dependency graph analysis, and templated record creation should handle identifiers, prerequisites, and structural validation. LLM assistance might help draft explanatory descriptions or explore plausible later technology options, but must not be the authority for prerequisites or capability claims.

**Assessment:** Strong candidate for selective, reviewed assistance; not for bulk generation. It is the clearest direct fit to the owner intent for technology beyond present-day analogues, but the open TL/MK relationship is a gating design ambiguity for any progression-producing work.

### 3.2 Materials and material/process definitions

**Evidence**
- **VERIFIED:** `docs/wiki/engineering/material_data_and_pricing.md` defines material identity and physical, chemical, handling, phase-transition, thermodynamic, hazard, storage-compatibility, and reference-price provenance expectations. It explicitly says exact schema must be checked against the actual template.
- **VERIFIED:** The same page separates material reference price, manufacturing cost, transport cost, and market/EAP price; it specifies an evidence hierarchy for price estimates and requires provenance.
- **VERIFIED:** The Geosphere materials page distinguishes layer composition, polymorphic Material records, geological-material records, stored volatile reservoirs, and resource/capability estimates. These are not interchangeable.
- **VERIFIED:** ISRU and material-processing documentation describes material transformation and production chains, but also records unresolved physical mass-accounting and processing-contract gaps.
- **Draft 01:** The top-level `MaterialGeneratorService` loads/merges existing material data; the separate `Generators::MaterialGeneratorService` and geological migration script are experimental generation/migration paths, not proof that normal lookup creates missing material records.

**Potential use cases**
- Research-assisted drafting of a material definition when a genuinely new material is required by a reviewed design.
- Drafting a candidate process/byproduct material relationship when an existing manufacturing/ISRU chain demonstrates the need.
- Preparing traceable descriptive/handling metadata from authoritative sources.

**Authoritative context and constraints**
Actual material template/version; existing material records and IDs; sourced physical/chemical property references; phase and storage compatibility; blueprint BOMs and mass consistency; process inputs/outputs and mass balance; price-year/source provenance. Distinguish geological composition, stored volatiles, extracted inventory, and market price. Never infer a mineable deposit or add planetary mass by inventing a material record.

**Consumer**
Material lookup/pricing, blueprint BOM/costing, manufacturing and processing services, and sphere/resource/ISRU services. Exact consumer paths vary by field and need per-field verification.

**Alternatives**
Prefer sourced manual authoring for scientific properties and deterministic calculations for derived values, conversions, reference-price rollups, and mass balance. Templates can scaffold known fields. LLMs are a poor authority for numeric material properties, safety data, provenance, or physical conservation.

**Assessment:** Conditional/low-to-medium candidate. Useful mainly as an authoring assistant for well-sourced metadata or a clearly justified new material. Numeric properties and derived quantities should be researched/calculated, not model-invented. Existing generator experiments do not establish a reliable active missing-material workflow.

### 3.3 Equipment variants, blueprints, and operational profiles

**Evidence**
- **VERIFIED:** Canonical blueprint and operational-data directories and templates are documented in `docs/developer/JSON_DATA_GUIDE.md` and the unit/manufacturing wiki.
- **VERIFIED:** Blueprint, operational defaults, installed configuration, and evolving instance state are distinct data roles. Blueprints define physical/engineering facts and manufacturing requirements; operational data defines recommended/default operating fit and behavior.
- **VERIFIED:** Fabricator documentation records canonical Mk1–Mk3 chains with component and technology dependencies. The settlement-infrastructure wiki describes reusable generic facility shells whose use is determined by operational configuration and installed units, rather than fixed-purpose shell families.
- **VERIFIED:** The unit/manufacturing wiki warns that current design concepts are not validated across Luna, LEO, and L1 and that code, templates, and relationships may remain incomplete.
- **Draft 01:** Existing BlueprintDependencyGenerator has an experimental missing-dependency path; ComponentTransformer combines deterministic migration with optional AI enrichment. Neither proves a general, safe equipment-generation workflow.

**Potential use case**
Prepare a proposed variant or later-generation equipment record when a documented mission/industrial need and a compatible progression path require a design not already represented.

**Authoritative context and constraints**
Host blueprint physical limits and interfaces; existing blueprint/operational templates; bill of materials; component and technology prerequisites; material properties; supported operating modes; manufacturing processes; unit/structure role; deployment environment; current runtime consumer behavior. Blueprint facts must not be duplicated into operational or visual metadata. Recommended fit is not installed state.

**Consumer**
Blueprint and operational-data lookup, manufacturing/assembly/deployment, unit operation, facility configuration, and catalog/engineering presentation. Each field's consumer must be checked before creating data.

**Alternatives**
Manual engineering design is required for foundational equipment and safety-critical physical specifications. Deterministic cloning/variant transformations can preserve known structures and update explicitly supported variant fields. LLM assistance may draft a candidate concept or explanatory rationale, but should not invent dimensions, mass, BOM, capacities, rates, costs, or interface counts.

**Assessment:** Strong but narrow candidate, and largely overlaps the workstream's existing blueprint/operational focus. Value is in proposing a grounded later variant, not generating arbitrary equipment or filling missing dependencies automatically. Requires design inputs and independent engineering/data review.

### 3.4 Manufacturing recipes, process chains, and production configurations

**Evidence**
- **VERIFIED:** ISRU fabrication documentation describes feedstock qualification, processing stages, additive blending, fabricator dependencies, and multiple possible operating modes. It also labels numerous numerical baselines as proposed/placeholders and explicitly notes gaps between wiki direction, JSON, and code.
- **VERIFIED:** The Geosphere/materials page describes an existing material-processing path that reads unit operational-data inputs/outputs, but identifies unresolved processing-time semantics and incomplete source mass/reservoir depletion accounting.
- **VERIFIED:** Settlement infrastructure treats facilities as generic physical shells with operational roles and installed equipment; units perform facility work.
- **VERIFIED:** The unit/manufacturing wiki identifies blueprints, operational data, BOMs, manufacturing/build conventions as distinct but related authorities.

**Potential use case**
Draft a candidate process definition or facility/unit configuration only when an approved production objective identifies a missing transformation or production capability and its inputs/outputs can be reconciled with existing material and equipment definitions.

**Authoritative context and constraints**
Existing unit operational-data input/output declarations, process service behavior, material IDs/properties, mass/energy balance, facility shell and installed equipment constraints, blueprint BOMs, and downstream inventory/market consumers. Do not promote placeholder rates, conflicting process order, or unresolved time fields to generated facts.

**Consumer**
Material processing, manufacturing/assembly, settlement inventory, and possibly market supply/production services. Exact schema and execution contract need focused audit.

**Alternatives**
Deterministic recipes and process graphs are preferable where stoichiometry, mass balance, inputs/outputs, and process steps are known. Templates can generate boilerplate structure. Human engineering review is necessary for new physical processes and uncertain yields. LLMs may help summarize or compare candidate process concepts, but should not supply authoritative quantitative process data.

**Assessment:** Medium candidate for carefully scoped design assistance; low candidate for autonomous record generation today because the documented process contracts and mass-accounting paths are not uniformly settled.

### 3.5 Settlement facility roles and infrastructure configurations

**Evidence**
- **VERIFIED:** Settlement Infrastructure defines settlements as administrative/economic entities distinct from physical structures. Artificial structures are blueprint-driven assets; generic reusable shells can serve different operational roles depending on installed units and configuration.
- **VERIFIED:** The design distinguishes physical blueprint, operational data, and installed instance state. Shared infrastructure is intended to be reused where physical/environmental/interface constraints permit.
- **VERIFIED:** The page identifies Luna, LEO, and L1 deployments as contexts for validating the working design, not as proof all relationships/templates/runtime paths are complete.
- **VERIFIED:** The core concept map lists structures and units such as habitation, hangar, manufacturing, power, storage, robots, processors, fabricators, and life support.

**Potential use case**
Explore or draft a settlement-specific facility/installed-equipment configuration from a known settlement objective, available shell constraints, local resource/industrial capabilities, and existing equipment catalog.

**Authoritative context and constraints**
Facility shell blueprint, physical envelope/capacity/interfaces, environment, operational profile, actual unit availability, local supply/import constraints, settlement inventory, and deployment phase. Do not turn an illustrative use into a new fixed-purpose building taxonomy or treat a recommended fit as installed equipment.

**Consumer**
Settlement planning, construction/deployment, facility operations, and inventory/logistics. The exact config schema and executable workflow require verification.

**Alternatives**
Deterministic constraint solving and reusable configuration templates are likely better for matching equipment to known facility constraints. Human planning should own strategic tradeoffs. LLMs may help compare narrative alternatives, but cannot certify fit, capacity, safety, or resource feasibility.

**Assessment:** Medium candidate as a planning-assistance use case, not as free-form generation of new building families. It depends on more complete configuration and deployment contracts.

### 3.6 Mission profiles, task definitions, and planning data

**Evidence**
- **VERIFIED (wiki intent):** Mission authoring assembles existing reusable task definitions and templates. Mission templates are reusable starting structures; profiles are named guidance; deployed runs carry target-specific configuration and runtime state. They are distinct layers.
- **VERIFIED (wiki intent):** Tasks describe reusable operations and their requirements, inputs, parameters, constraints, and expected results. Missions should reference shared task definitions, not duplicate them.
- **VERIFIED (wiki intent):** NPC AI, future Player authoring, and Admin oversight share the mission/task/execution capability, with distinct authority and ownership.
- **VERIFIED:** The wiki records that `missions/`, `missions/tasks_v2/`, and `missions_v2/` have distinct intended roles. It warns that tracked file presence, loader wiring, and actual execution support must be checked separately.
- **UNRESOLVED:** Current complete task-library presence, profile/task reference resolution, schema coverage, and EngineV2 execution support are not established by design intent alone.

**Potential use case**
Assist with composing a proposed mission profile from existing tasks/templates for a known operational objective, or identify missing reusable task coverage from a documented workflow.

**Authoritative context and constraints**
Existing task definitions and parameters, mission templates/profiles, target body/site data, asset and equipment availability, resource/infrastructure prerequisites, task execution effects, dependencies, and authority constraints. The generated result must reference existing reusable task IDs and supported parameters; it must not create private duplicate tasks or assume unsupported engine effects.

**Consumer**
Mission/template/profile authoring and AI Manager planning/execution. The current workflow's actual loader and execution path must be verified before assuming a candidate record is usable.

**Alternatives**
Deterministic composition from existing task definitions and prerequisite graphs should be primary. Manual/Admin curation is appropriate for reusable templates. LLM assistance may help draft narrative objectives or suggest a composition, but task IDs, parameters, preconditions, authority, and executable effects require deterministic validation.

**Assessment:** Medium-to-low candidate at present. The design is a plausible high-value authoring use case, but current data/loader/execution incompleteness makes it premature to treat mission generation as a near-term capability. Do not confuse generating a plan suggestion with generating authoritative task definitions.

### 3.7 Celestial-body seed data and planetary initial conditions

**Evidence**
- **VERIFIED:** StarSim supports known-system JSON seed data and generic/hybrid/procedural paths; the data-driven systems guidance says canonical seeds are ground truth and must not be overwritten, and generators should work generically rather than hardcoding named systems.
- **VERIFIED:** Celestial-body data initializes atmosphere, hydrosphere, geosphere, and biosphere state; Geosphere stored volatile, composition, material, and geological-material representations have distinct meanings.
- **VERIFIED:** StarSim/TerraSim have specialized builders/simulators and existing deterministic generation logic.
- **VERIFIED:** The optional-generation workstream explicitly excludes StarSim procedural world-generation work as a separate subsystem/design boundary.

**Potential use case**
No candidate for this workstream. Existing procedural/hybrid seed generation is a separate, already-defined subsystem and must remain outside optional game-data generation.

**Authoritative context and constraints**
If ever considered under its own subsystem, canonical seed data, astronomy/planetary models, physical constraints, and mass/conservation rules would be essential. Do not overwrite canonical seeds or conflate world simulation output with authored game-data records.

**Alternatives**
Existing StarSim deterministic/procedural methods and domain-specific simulation.

**Assessment:** Excluded from Draft 02's candidate scope. Do not fold StarSim world generation into this capability.

### 3.8 Visual definitions and asset-generation metadata

**Evidence**
- **VERIFIED:** Catalog/blueprint/visual-assets documentation separates object identity and engineering/gameplay facts (blueprint), operational defaults (operational data), and visual definitions/render templates.
- **VERIFIED:** The RH-400 and other asset-generation visual definitions are structured documents, but visual generation is a separate asset pipeline.
- **VERIFIED:** Owner intent requires numerical values/specification labels shown in catalog/engineering views to be sourced dynamically from authoritative JSON, not baked into generated images.

**Potential use case**
No candidate for this workstream's game-data domain. Visual prompts, render instructions, and asset metadata belong to the separate asset-generation workflow.

**Authoritative context and constraints**
Blueprint identity and relevant JSON facts may inform a visual definition, but visual documents must not become duplicate authorities for dimensions, performance, manufacturing requirements, operational data, or labels.

**Alternatives**
Existing asset-generation tools and manually curated visual definitions.

**Assessment:** Excluded. Do not use optional game-data generation to create images, visual prompts, or duplicate blueprint facts.

## 4. Comparative assessment

| Candidate | Evidence-backed value | Main blocker/risk | Preferred mechanism | Relative recommendation |
|---|---|---|---|---|
| Technology progression | Directly aligned with owner intent for later/future technology | TL/MK semantics and prerequisite governance remain open | Human design + deterministic graph/schema checks; optional LLM drafting | **1 — selective research/pilot** |
| Equipment variants | Concrete existing blueprints, operational data, and Mk progression | Engineering values and cross-record compatibility cannot be invented | Deterministic variant scaffolding + engineering review | **2 — selective, design-led** |
| Materials/process definitions | Real need where a new design requires new materials/processes | Scientific provenance, schema, mass balance, safety | Research/manual values + deterministic calculations | **3 — conditional** |
| Manufacturing process/configuration | Existing chains and consumers provide concrete context | Current process contracts and quantitative values have gaps | Deterministic process/constraint models | **4 — conditional** |
| Settlement configurations | Reusable shells and operational fits provide a plausible planning need | Installed-state and deployment contracts incomplete | Templates + deterministic constraint matching | **5 — later** |
| Mission profiles/plans | Clear authoring model and shared task library intent | Task library presence/loader/execution support unresolved | Deterministic composition + optional narrative assistance | **6 — defer pending audit** |
| StarSim world seeds | Separate existing subsystem | Explicit scope boundary; seed truth and simulation constraints | Existing StarSim generators | **Exclude** |
| Visual/asset definitions | Separate asset pipeline | Duplicates/contaminates authoritative game data | Existing asset tools | **Exclude** |

The ranking is qualitative and conditional, not an approved roadmap. It reflects direct fit to owner intent and evidence of existing data structures, not implementation readiness.

## 5. Cross-domain findings

1. **Most candidates are not blank-sheet generation.** They are extensions or configurations of existing records and should be anchored in authoritative references.
2. **Deterministic work dominates the reliable portion.** IDs, references, schema shaping, prerequisite graphs, numeric calculations, mass/energy balance, and compatibility checks should be ordinary code or explicit validation, not free-form model output.
3. **LLM value is narrowest but potentially useful for exploration and drafting.** Candidate descriptions, rationale, or alternative concepts may benefit from assistance; factual engineering properties and executable relationships do not become trustworthy merely because they are emitted as JSON.
4. **Consumers matter more than file creation.** A candidate domain is not ready merely because a JSON directory exists. Confirm actual loaders, schemas, downstream services, and runtime meaning.
5. **Unresolved domain contracts should not be hidden by generation.** Several wiki pages explicitly identify design/code gaps. Generation must not fill those gaps with plausible-looking invented values.
6. **Generated content remains offline-prepared data.** No candidate justifies introducing provider calls into core boot, simulation, or ordinary tests.

## 6. Recommended follow-up

Recommended next research priorities (not implementation tasks):

1. **Technology-data contract and progression semantics:** inspect actual tech-tree JSON and consumers; clarify the TL/MK distinction and prerequisite/unlock semantics before proposing a technology-generation pilot.
2. **Equipment variant feasibility:** select one existing, well-grounded equipment family and trace blueprint, operational data, technology, BOM, materials, templates, and consumers. Determine which fields are deterministic variants versus engineering decisions.
3. **Materials/process boundary:** inspect the actual material template and representative records plus processing consumers; document which fields are sourced, derived, or unresolved. Keep material generation distinct from process/recipe generation.
4. **Mission data readiness:** separately verify tracked task/profile files, loader paths, references, and supported execution effects before considering mission-profile composition.
5. **Settlement configuration readiness:** identify the authoritative operational configuration schema and whether installed-state/physical constraints are represented and validated end-to-end.

No implementation task should be inferred from these recommendations. Each area requires owner review and selection.

## 7. Explicitly unsuitable or excluded cases

- Core gameplay-time generation or any provider dependency for normal boot/simulation/tests.
- Bulk generation of all technology categories or all blueprint/operational records.
- Invented material properties, hazard classifications, prices, costs, manufacturing rates, capacities, or mass/energy yields.
- Automatic creation of missing components or dependencies without an owner-approved workflow and validated context.
- New mission task definitions when the actual reusable task library and execution support have not been verified.
- Procedural star-system/planetary seed generation (StarSim boundary).
- Visual prompts, images, or asset metadata (separate asset-generation boundary).
- Duplicate records that merely restate existing blueprint, operational, installed-state, mission-run, or visual facts.

## 8. Unresolved owner decisions

- What, if anything, is the intended relationship between settlement Technology Level and per-blueprint MK generations?
- Should optional generation ever propose new technology prerequisites, or only descriptions/candidate records for human-authored prerequisite graphs?
- Which equipment family, if any, is suitable as a tightly bounded first domain pilot?
- What degree of scientific sourcing/provenance is required before a material can be considered for assisted drafting?
- Are process/recipe definitions intended to be independently authored data, operational-data declarations, or another existing representation?
- Which mission/task directories and execution contracts are authoritative in the current working tree?
- What concrete settlement configuration artifact is intended to persist, distinct from blueprint, recommended fit, and installed instance state?

These are open questions; this report does not answer them by assumption.

## 9. Completion handoff

**Report:** `projects/galaxyGame/summaries/2026-12-31-POTENTIAL-GAME-DATA-GENERATION-DOMAINS.md`

**Strongest candidate:** selective, human-reviewed assistance for later technology progression, after clarifying prerequisite and TL/MK semantics. A grounded equipment-variant case is the next strongest candidate.

**Conditional candidates:** material/process drafting, manufacturing configuration, settlement facility configuration, and mission-profile composition. Each has concrete potential but important data-contract or execution-readiness questions.

**Excluded:** StarSim world generation and visual/asset-generation metadata.

**Changes:** This report is the only artifact produced. No GalaxyGame application source, tests, templates, wiki, or game data changed. No task status was changed, no draft was promoted or dispatched, and no generation provider was invoked.

**Stop point:** Await owner review and explicit selection of the next research activity.
