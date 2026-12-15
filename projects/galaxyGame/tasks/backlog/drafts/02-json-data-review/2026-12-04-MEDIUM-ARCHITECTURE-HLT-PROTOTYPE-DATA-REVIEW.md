---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-09
---

# HLT Prototype equipment manifest and craft-fit review

> **Status note 2026-12-13 (Claude review): PARTLY DONE, NEEDS UPDATE.** `heavy_lift_transport_prototype_data.json` was revised 2026-12-10 and 2026-12-11 (v1.8; mass convention set) (VERIFIED). PROPOSED drafts from 2026-12-13 (not yet applied): the four `craft_solar_wing_mk1` leave the Prototype fit (wings are for HLT Mk1 and Mk2); the frame and compact panels stay mission cargo; an optional `hull_solar_band_mk1` (about 15 kW) is added; sustained power 130 kW becomes 30 kW with `peak_power_kw` 130 for landing, backed by `battery_pack_l_mk1` (150 kWh). Re-run the mass and fit check once these are accepted.
>
> **Update 2026-12-14 (owner plan):** night power comes from a surface power unit carried as mission cargo and connected to the craft by robots after landing (an RTG, about 0.1 kW, or a Kilopower-class small fission unit, 1 to 10 kW, still to be chosen); it is not a fit unit. The hull solar band plus the battery cover landing; the solar expansion frame, compact panels and robot charging support the 4 robots / RH-100 in rotating shifts. Robot charging load against the 30 kW sustained figure is not yet checked (robot data not seen). See `heavy_lift_transport_prototype_data_DRAFT.json` changelog.

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** Tracy must review and approve before dispatch. This is a bounded planning and data-inspection task. It does not authorize JSON, blueprint, operational-data, code, or mission changes.

## Objective

**Design authority:** [HLT Prototype Demonstration](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/hlt_prototype_demonstration.md) · [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) · [Material Data and Reference Pricing](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md)

Establish the intended Phase 03 HLT Prototype equipment manifest and determine whether the selected equipment can physically fit the proposed craft. The immediate decision criteria are **equipment mass and packed/stowed dimensions**, checked against the current HLT Prototype payload capacity, cargo envelope, and relevant mounting/port constraints.

This is not a general hardware redesign or a robot/power-system repair task. Identify data conflicts and missing values, record their effect on confidence in the fit assessment, and define later follow-up work without attempting to resolve those issues here.

## Confirmed manifest intent

Use the current local manifest as the working starting point:

`data/json-data/missions_v2/manifests/hlt_prototype_manifest_v2.json`

Latest Claude working artifact found: version `2.3` (confirm against the actual current local JSON before dispatch). It contains 10 inventory entries representing 14 physical units:

- GCC mining/communications satellite Mk1 ×1
- CAR-300 deployment robot Mk1 ×2
- Surface preparation unit Mk1 ×1
- Surface communications relay Mk1 ×1
- Robot charging port Mk1 ×1
- SMR-500 surveyor robot Mk1 ×1
- Radioisotope thermoelectric generator ×1
- Planetary umbilical hub ×1
- Solar Expansion Rig ×1
- Standard Mk1 solar panel ×4

Version 2.3 lists **four standard Mk1 solar panels as a separate item (quantity 4)** using `solar_panel_mk1`. Verify that identifier and the actual local blueprint, mass, and packed dimensions. The Solar Expansion Rig is mounting framing, not the panels. Confirm whether v2.3 is the current local manifest rather than assuming the Library artifact is the active working copy.

The satellite is deployed before the lunar landing/deployment portion. Keep the initial launch load distinct from the HLT's retained load after satellite release and from equipment deployed on Luna. The intended robot sequence is SMR-500 landing-area survey/site selection first, CAR-300 surface preparation next, then SMR-500 lava-tube exploration and mapping. HRV-400 is excluded.

The baseline power arrangement is recorded in the wiki: RTG through the Planetary Umbilical Hub to the charging port and connected surface equipment; Solar Expansion Rig and its separate panels mount to the HLT external rig port and are operated directly by the HLT. This is arrangement context only, not an invitation to calculate or redesign electrical systems.

## Scope

1. Read the HLT Prototype Demonstration wiki page and the current local manifest. Treat the wiki as owner-confirmed intent and the local JSON as a working data artifact, not as proof that every item identifier or physical property is correct.
2. Verify each manifest item identifier, quantity, and intended role against the current local blueprint/operational-data records. Inspect the actual working copy because JSON data is gitignored and is not fully represented in this task repository.
3. Verify the four standard Mk1 solar panels already listed in the v2.3 working artifact as a separate line item from the Solar Expansion Rig. Verify `solar_panel_mk1`, its blueprint, unit mass, and packed dimensions. Do not edit the JSON.
4. For every manifest item, collect the best available **mass and packed/stowed dimensions**, citing the exact local source file and field. Keep blueprint values and operational-data values distinguishable.
5. Where mass or dimensions are absent or conflict, record the alternatives and mark the item provisional/blocked. Do not select a preferred value without evidence or owner approval.
6. Inspect the current HLT Prototype craft blueprint and relevant variant/profile, including the Claude working draft `heavy_lift_transport_prototype_bp.json` if present, for:
   - authoritative payload-mass capacity;
   - cargo bay or payload envelope dimensions;
   - available internal/external mounts and relevant port types/counts;
   - any stowage or deployment constraints already represented in data;
   - the draft's reported external-unit-port allocation (three landing legs, one landing radar, one solar expansion unit), compatible-unit list, and `external_equipment_mounts` field; distinguish data documentation from fields actually consumed by code;
   - the owner-confirmed landing-leg item ID `retractable_landing_leg` ×3. Do not adopt `landing_gear_system` from the v2.3 notes or Claude's plural `retractable_landing_legs` as the item ID.
7. Obtain the local source-file inventory that Claude could not complete. Run the requested `find` for the engine, tank, navigation, power-distribution, landing-control, landing-gear, retractable-leg, and cargo-management blueprint/operational-data files (excluding old/backup paths), and include the results in the fit report. Do not guess the missing filenames or substitute stale versions.
8. Do not reuse the old 800 kg profile value as authoritative. Verify the current craft data and clearly identify stale or conflicting capacity values.
9. Calculate per-item mass subtotals and total carried mass at the initial launch stage. Also show the load after satellite release and the retained/deployed equipment by mission stage. Include the four panels as a distinct line item in the proposed revised-manifest calculation.
10. Assess physical fit as well as mass: check packed dimensions and required mounts against the craft's actual envelope/ports. Do not treat a payload-mass total alone as proof that equipment fits.
11. Separate confirmed fit, provisional fit, no-fit, and blocked/unknown results. State exactly which missing or conflicting source values prevent a firm conclusion.
12. Record robot data discrepancies and other deferred hardware issues as follow-up notes only. Recommend narrowly scoped later tasks where justified; do not fix the underlying data or runtime behavior.

## Explicit boundaries

- The purpose is to select and validate the intended equipment manifest, not to redesign the HLT, robots, satellite, power system, or other hardware.
- Do not fix CAR-300 or SMR-500 blueprints or operational data. Do not reconcile their battery, recharge, mobility, sensors, interfaces, or runtime behavior. Record the reported missing `mobility_type` field as a possible robot-unpacking/Rake blocker for later verification.
- Do not redesign or repair batteries, power generation, power distribution, thermal behavior, electrical budgets, or charging behavior. The RTG/hub/solar arrangement is recorded only to distinguish the equipment and its mounting. The reported `charging_ports_module` identity mismatch, invalid JSON comment, and zero charge rate are deferred; do not fix them in this task.
- Do not implement changes to code, JSON, blueprints, operational data, templates, manifests, Rake tasks, or wiki pages.
- Do not invent equipment IDs, mass/dimension values, payload limits, or cargo-bay dimensions. The craft blueprint's reported 163,000 kg empty mass may or may not include the reported 16,500 kg landing-leg mass; leave this unresolved until source data confirms it.
- Claude's handoff reports no solar expansion unit blueprint and no landing-radar blueprint. Verify those absences in the current local data; do not create either item in this review task.
- Do not expand the manifest into habitats, full ISRU, tank farms, permanent solar-grid expansion, PSR mining, Venus/Titan harvesting, or depot work.
- This is the experimental HLT Prototype, not operational HLT Mk1 or the later Mk2/Mk3 programs.
- A missing value is a valid review finding. Preserve uncertainty rather than forcing a fit decision.

## Deliverable

Create a concise report in `projects/galaxyGame/summaries/` containing:

- the reconciled intended manifest, including the four standard solar panels as a separate entry;
- an item-by-item table with identifier, quantity, role, mass source/value, packed dimensions source/value, and confidence/status;
- mass subtotals and total initial launch mass;
- post-satellite-release and lunar-deployment load breakdowns;
- the verified HLT Prototype payload-mass limit, cargo/stowage envelope, and relevant ports/mounts, with source paths;
- a physical fit assessment distinguishing mass fit from dimensional/port fit;
- a list of missing, conflicting, stale, or ambiguous data, especially the robot physical-property discrepancies;
- deferred follow-up tasks, kept separate from the current manifest/fit work;
- owner decisions required to finalize the manifest or fit.

The report must make clear whether the proposed load is confirmed to fit, provisionally fits, does not fit, or cannot yet be determined. Do not conceal uncertainty behind a single aggregate number.

## Acceptance criteria

- [ ] Manifest roles and quantities match the active HLT Prototype Demonstration wiki intent.
- [ ] Four standard solar panels are listed as a separate proposed manifest item, distinct from the Solar Expansion Rig; the existing panel ID is verified rather than invented.
- [ ] Initial launch mass is distinguished from the load after satellite release and the equipment deployed on Luna.
- [ ] Every mass and dimension value is traceable to a current local source record.
- [ ] Conflicting blueprint/operational-data values remain visible and are not silently reconciled.
- [ ] Craft payload capacity, cargo envelope, and relevant mounts/ports are verified from current data.
- [ ] Mass fit and physical/dimensional fit are assessed separately.
- [ ] The stale 800 kg value is not treated as authoritative without verification.
- [ ] Robot and battery issues are documented only as deferred follow-up work; no redesign or repair is attempted.
- [ ] No JSON, code, blueprint, operational-data, template, manifest, Rake, or wiki files are changed.

## Dependencies

**Can begin with:** Current wiki, latest Claude manifest artifact v2.3 (after confirming it is the active local copy), HLT Prototype craft data, and local blueprint/operational-data files.

**Coordinates with:** Phase 03 HLT Prototype Launch, which consumes the manifest and fit assessment for mission sequencing and later integrated validation. It should not repeat this asset-by-asset mass/dimension review.

## Progress / Resume

- **Done so far:** Owner-confirmed manifest roles, the SMR-500/CAR-300 sequence, the Solar Expansion Rig versus separate solar-panel distinction, and the bounded mass/dimension review focus are recorded in the active wiki.
- **Next step:** Human review; after approval, inspect the current local JSON working copy and produce the manifest/fit report.
- **Status:** Draft; not approved for dispatch.
