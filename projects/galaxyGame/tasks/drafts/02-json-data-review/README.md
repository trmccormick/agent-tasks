# JSON Materials and Active-Unit Blueprint Build Review

**Priority:** Immediate foundation work; proceeds in parallel with StarSim stabilization  
**Status:** Draft task organization; individual work items require Tracy's approval before dispatch

This workstream covers the materials, blueprints, variants, operational data, and runtime build/installation path needed for the HLT Prototype demonstration and the new smaller Mk1 GCC-mining/communications satellite. It must account for the current Claude JSON session rather than restarting already completed work.

The JSON data directory is gitignored and lives in the local working environment. A GitHub task or code review cannot verify those local JSON records; the agent performing a task must inspect the actual current working copy and templates supplied by Tracy.

## Current decisions and constraints

- Keep and correct the existing mining units; do not replace them without an explicit owner decision.
- Rigs are optional EVE-style player modifications, not mandatory real-world hardware. The coprocessor is excluded from the Mk1 fit.
- The items previously called solar and thruster "expansion rigs" are mounting frames. `solar_mounting_frame` and `thruster_mounting_frame` are proposed IDs only; audit references before any rename.
- Recommended NPC/player starting fits are configuration recipes, not free equipment. Parts must still be acquired or manufactured, transported, and installed.
- Pricing hierarchy: researched real-world/catalog price first; blueprint BOM/material-cost rollup second; mass plus transport-cost estimate as fallback. Use 2024 as the baseline price year for researched real-world prices.
- Blueprint material quantities must reconcile to declared mass if the BOM is used for pricing. A prior solar-panel example was reported to have 500 kg declared mass but only 100 kg of listed materials; verify and record this inconsistency rather than copying the pattern.
- Label evidence **VERIFIED** or **REPORTED**. Do not invent values or template fields; cite sources, calculate from cited inputs, or leave values blank.
- Code determines implemented behavior; current wiki establishes design intent. Record conflicts rather than silently resolving them.
- Do not edit code, wiki, templates, or JSON unless a task explicitly authorizes a reviewed data change. No Qwen handoff before Tracy has reviewed the relevant diff/status and approved it.

## Draft task sequence

These are separate, bounded work items. They are not a dispatch queue.

1. **Review corrected advanced-computer operational data** — inspect the existing draft against the adopted unit operational-data v1.4 template, verify the reported 35 kW heat output and its meaning, and obtain Tracy's approval.
2. **Mk1 radiator-panel blueprint and operational data** — one task covering both `radiator_panel_bp.json` and `radiator_panel_data.json`. Review Claude's existing drafts, confirm the computer heat requirement and aluminum-alloy material ID, reconcile BOM mass, and apply the agreed pricing hierarchy.
3. **Advanced-computer unit blueprint** — create/correct the blueprint after the operational-data record is approved, using the unit blueprint v1.4 template and a mass-consistent BOM.
4. **Review and correct existing mining-unit data** — retain the current units and IDs unless a verified conflict justifies a proposed change; check the Mk1 fit and runtime behavior.
5. **Review solar and thruster mounting-frame definitions** — audit current records and all references; evaluate the proposed IDs without applying renames in the review task.
6. **Shared materials, equipment, and build-data review** — consolidate only the common conventions and runtime paths needed by the above work. Do not repeat asset-specific reviews already covered by the focused tasks.
7. **HLT Prototype hardware and operational-data review** — apply the verified shared conventions to the prototype vehicle, payload, sample robots, support equipment, materials, and deployment capabilities.
8. **Mk1 GCC-mining and communications satellite data review** — integrate the approved computer, radiator, mining-unit, mounting-frame, power, communications, and platform data into the small reusable Mk1 platform and its primary/alternate fits.

The advanced-computer operational-data review is the immediate owner-review item. The radiator task follows from the reviewed heat requirement. The computer blueprint follows the approved operational-data record. Mining-unit and mounting-frame reviews inform the satellite integration task.

## Workstream boundaries

- **02 JSON data review:** materials, item definitions, blueprints, variants, operational data, equipment fit recipes, and the evidence-based requirements for runtime changes.
- **03 HLT Prototype Launch:** integrated mission profile, deployment sequence, and Rake mission test. It consumes reviewed hardware/data; it does not repeat the same asset audits.
- Do not pull operational HLT Mk1/Luna buildup, Venus Mk2 harvesting, or Titan Mk3 harvesting into the HLT Prototype mission.
- Do not expand into general settlement aggregation or thermal-management research unless a demonstrated requirement makes it necessary.

## Reuse existing item, inventory, and aggregate-data patterns

- Materials, gases, fuels, components, and finished products are inventory items resolved through existing lookup services. Storage equipment provides capacity and compatibility; stored contents remain ordinary inventory items.
- Repeated physical elements use aggregate quantities where supported, not one live record per physical component.
- Prefer existing blueprint, variant, operational-data, lookup, build, and assembly patterns. Do not introduce bespoke schema or simulation architecture merely to represent an item or fit.
- A draft JSON record is not an approved design merely because it has been written.

## Current Claude session state

Claude reports that `radiator_panel_bp.json` and `radiator_panel_data.json` have been created in a separate working copy. The corrected `advanced_computer_data.json` draft still requires Tracy's review/approval. The local JSON files are not in this task repository; verify their actual contents from the files Tracy supplies.

