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

# Mk1 GCC-mining and communications satellite data review

> **Status note 2026-12-13 (Claude review): PARTLY DONE.** `solar_panel_mk1` and `satellite_battery_mk1` exist (VERIFIED, folder listings); `basic_computer_mk1` and `radiator_panel_mk1` are drafted (REPORTED/VERIFIED). The satellite is now dual-role GCC mining and communications; the old id `crypto_mining_satellite` is superseded by `gcc_mining_comms_satellite_mk1`. Four owner decisions from the 2026-12-06 review remain open (approve the pairs, array margin, `energy` folder, battery capacity).

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** Suggested first-pass research agent: Qwen. Tracy must review and approve before dispatch. Research and recommendations only; no implementation is authorized.

## Objective

**Design authority:** [Small Satellite Platforms](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/small_satellite_platforms.md) · [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) · [Material Data and Reference Pricing](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md)


Define the data requirements for a new, small Mk1 satellite suitable for GCC mining and communications, including its use as a communications relay when deployed appropriately. Determine which existing chassis, components, blueprints, variants, and operational data can be reused or tuned.

## Scope

1. Read current project guidance and relevant satellite, craft, GCC mining, communications, inventory, and blueprint wiki pages.
2. Inspect existing satellite blueprints, including the generic satellite previously found too large for the prototype mission. Confirm its actual size/capability constraints from source; do not simply resize or repurpose it without evidence.
3. Identify a suitable smaller Mk1 chassis/platform and the required components for GCC mining and communications. Verify existing mining equipment, computers, communications equipment, power sources, and backup energy storage before proposing new assets.
4. Determine how the communications equipment can provide relay service as part of the satellite's deployment and operating configuration. Record any coverage, range, power, or operating assumptions only where supported by existing code or documented design intent.
5. Integrate the focused Mk1 equipment reviews: corrected advanced-computer operational data and blueprint, the radiator-panel blueprint/data pair, existing mining-unit corrections, and solar/thruster mounting-frame definitions. Reuse and tune existing assets wherever practical; identify genuinely missing assets separately.
6. Define the intended reusable Mk1 platform and bounded alternate fits for:
   - GCC mining plus communications/relay (primary demonstration fit);
   - communications-only;
   - survey;
   - additional GCC mining.
7. Trace each required capability from data definition through the runtime code that consumes it. Separate implemented behavior from data-only definitions and proposed design.
8. Produce a bounded list of follow-up data and code changes. Do not implement them.

## Boundaries

- The new Mk1 is a small platform sized for the current HLT Prototype demonstration and useful for other early missions. The existing generic satellite is too large for this requirement and is deferred to Mk2.
- GCC mining and communications are the primary roles. Communications can serve as a relay when deployment makes that useful; do not assume a separate relay satellite is required if this configuration provides the needed service.
- The listed alternate fits are configurations of the reusable platform, not free equipment. Every component must be acquired or manufactured, transported, and installed through existing game systems.
- Do not design Venus/Titan harvesting spacecraft or fold those later programs into this Mk1.
- Do not invent a new satellite architecture or schema. Reuse existing chassis/component/variant/operational-data patterns.
- Do not duplicate the HLT Prototype integrated mission-profile Rake-test design. Identify the satellite-specific data and runtime behavior that test needs.
- Do not edit code, JSON, blueprints, wiki pages, or other task files.

## Deliverable

Create a concise report in `projects/galaxyGame/summaries/` containing:
- candidate existing chassis and component assets, with source evidence;
- required GCC-mining, communications/relay, power, computer, and backup-energy capabilities;
- primary and alternate Mk1 fits and their component/material requirements;
- existing versus missing data and runtime behavior;
- recommended tuning or data changes and bounded code follow-ups;
- open questions requiring owner decisions.

## Acceptance criteria

- [ ] The smaller Mk1 requirement is distinguished from the oversized generic satellite deferred to Mk2.
- [ ] Existing chassis and components are assessed before new assets are proposed.
- [ ] GCC mining and communications/relay are treated as the primary combined mission fit.
- [ ] Alternate fits are configuration recipes, not free loadouts.
- [ ] Findings trace to actual data and code; unsupported assumptions are flagged.
- [ ] No code, JSON, blueprint, wiki, or other task-file changes are made.

## Dependencies

**Blocked by:** Approval of the Mk1 equipment data needed for the selected platform and fit. The initial platform/source inventory can proceed independently.  
**Uses:** Findings from the advanced-computer, radiator-panel, mining-unit, and mounting-frame tasks, plus verified shared material/build conventions.  
**Coordinates with:** HLT Prototype Launch workstream, which owns the integrated mission-profile test and mission-level validation.

## Progress / Resume

- **Done so far:** Scope drafted from the current Mk1 satellite decision.
- **Next step:** Human review; after approval, review satellite-specific data and runtime capabilities.
- **Status:** Draft; not approved for dispatch.
