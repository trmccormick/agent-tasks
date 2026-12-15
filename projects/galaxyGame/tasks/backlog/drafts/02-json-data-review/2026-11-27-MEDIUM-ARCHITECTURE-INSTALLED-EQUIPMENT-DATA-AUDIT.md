---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-04
---

# Shared materials, equipment, and build-data review

> **Status note 2026-12-13 (Claude review): SUPERSEDED.** The README says not to repeat the broad audit, and the 2026-12-12 synthesis says not to send Qwen another broad repository review. Lifecycle and path findings are in the inventory/active-unit wiki page and the 2026-12-12 NEEDS_REVIEW entries; templates v1.5 (blueprint) and v1.6 (operational data) are the current conventions. Candidate for closing.

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** Suggested first-pass research agent: Qwen. Tracy must review and approve before dispatch. Research only; no implementation is authorized.

## Objective

**Design authority:** [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) · [Material Data and Reference Pricing](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md)


Establish the shared data and runtime conventions needed to review the HLT Prototype demonstration hardware and the new small Mk1 GCC-mining satellite. This is a bounded source audit, not a comprehensive infrastructure, settlement, or engineering-system review.

## Scope

1. Read current GalaxyGame project guidance, relevant wiki pages, and the code paths used by the affected assets.
2. Inspect the materials and inventory-item definitions/references relevant to the HLT Prototype and Mk1 satellite.
3. Trace the existing path from blueprint and variant operational data through lookup, inventory, build/assembly, and active-unit or craft creation. Record the actual path and any gaps.
4. Inventory the existing properties and conventions used by the relevant chassis, units, modules, rigs, and installed equipment, including only fields applicable to the two demonstration work items:
   - mass and physical dimensions or capacity;
   - power source, demand, generation, and energy storage;
   - communications, computing, and operating capabilities;
   - resource/material inputs and outputs;
   - throughput, efficiency, operating limits, and other demonstrated mission-relevant properties.
5. Identify how recommended NPC/player starting fits are represented and confirm that they are configuration recipes, not free equipment.
6. Record exact file paths, field names, units where verified, lookup/build services, representative examples, and the runtime consumers.
7. Classify findings as implemented and source-verified, documented design intent, data-only/unverified, stale/conflicting, or unknown. Record code/wiki/data conflicts without silently resolving them.

## Boundaries and source constraints

- The GalaxyGame JSON data directory is gitignored and local to the working environment. Inspect it only in the correct local workspace when this task is run; do not claim GitHub access verifies those local files.
- Treat JSON values as data to audit, not automatically validated engineering values. Flag questionable or provisional values; do not correct them in this task.
- Reuse existing inventory, lookup, blueprint, variant, build, and assembly patterns. Do not propose a new schema or bespoke simulation subsystem merely to represent an item or fit.
- A tank is equipment with capacity and compatibility limits; stored fuels and gases remain ordinary inventory items.
- Repeated components should use existing aggregate-quantity patterns where applicable, not one live record per physical component.
- Code establishes implemented behavior; current GalaxyGame wiki pages establish design intent. Record disagreements.
- Do not edit code, JSON, blueprints, wiki pages, or other task files.

## Deliverable

Create a concise source-audit report in `projects/galaxyGame/summaries/` containing:
- relevant material/item and equipment-data conventions;
- verified blueprint/variant-to-runtime build and installation path;
- field names and semantics, with units only where confirmed;
- exact source paths and representative examples;
- existing capabilities versus data-only definitions and missing runtime behavior;
- conflicts, unknowns, and findings that the HLT and satellite reviews must apply.

## Acceptance criteria

- [ ] Relevant project guidance, wiki, code, and local data sources are distinguished.
- [ ] The actual local JSON is inspected when available in the correct workspace.
- [ ] Findings cite exact paths and field names rather than hypothetical schemas.
- [ ] Existing inventory, lookup, build, and assembly patterns are reused.
- [ ] Recommended fits are treated as recipes, not free loadouts.
- [ ] No code, JSON, blueprint, wiki, or other task-file changes are made.

## Dependencies

**Blocked by:** None.  
**Purpose:** Consolidate only shared conventions and runtime paths not already established by the focused asset reviews. It is not a gate that forces completed or ongoing Claude work to be repeated.  
**Supports:** HLT Prototype data review and Mk1 GCC satellite integration where common questions remain.

## Progress / Resume

- **Done so far:** Scope narrowed from the broader installed-equipment audit to shared conventions directly needed by the HLT Prototype and Mk1 satellite.
- **Next step:** Human review; after approval, perform the source audit.
- **Status:** Draft; not approved for dispatch.
