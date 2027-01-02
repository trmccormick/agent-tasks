---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: MEDIUM
type: planning
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2027-01-01
---

# Plan HLT Mk1 onboard habitat and crew readiness

**Status:** Draft planning task. This is a prerequisite to finalizing the human-rated HLT Mk1 mission; it is not approved for dispatch or implementation.

## Objective

Review and define the onboard human-habitation and crew-support configuration required for the HLT Mk1 human-rated mission. Identify whether the current HLT Mk1 crew variant and its recommended fit provide the necessary habitat, life-support, atmosphere management, emergency/safety, and crew-capacity capabilities, and document the smallest justified data or code follow-ups.

This task is about people living and travelling aboard the HLT. It is not the Luna surface-habitat task: inflatable habitats, lava-tube floor preparation, regolith shells, and settlement life-support infrastructure remain separate Luna mission capabilities.

## Why this precedes the mission

The current Luna plan uses HLT Mk1 as the operational vehicle for the Luna buildup precursor missions. The First Human Mission brings crew to Luna and starts PSR ice mining. The broader vehicle plan expects two human-rated craft together at Luna to support recurring crew rotations and resupply.

The HLT Mk1 human-rated mission must not be finalized around an assumed crew fit until the onboard habitat and supporting systems have been reconciled against the current hull, variant, blueprints, operational data, and mission requirements.

## Required investigation

1. Re-read the current HLT engineering wiki pages and mission-planning decisions. Identify the exact HLT Mk1 hull and variant intended for crew transport, and distinguish it from the HLT Prototype, cargo/landing variants, and later Mk2/Mk3 craft.
2. **Establish that the habitat data can actually load before evaluating the fit.** Claude's 2026-12-28 closeout reported that `habitats/starship_habitat_data.json` was one of five operational-data files rejected because of duplicate JSON keys (the habitat file had a duplicate `id`). This is a historical reported finding, not a fresh verification of the current owner-local file. Inspect the actual local file, validate its JSON structure and loader result, and record its current status and provenance. If the defect remains, document a separate, narrowly scoped data-repair draft as a prerequisite to relying on that habitat record; do not edit the JSON in this planning task.
3. Inspect the current HLT Mk1 hull blueprint, crew-variant data, recommended fit, unit/module blueprints, and operational-data records. Use the actual owner-local JSON where it is gitignored or otherwise absent from GitHub; record exact paths and provenance. Confirm whether the intended habitat unit and its operational data are discoverable by the same loader path used at runtime.
4. Reconcile the existing crew-support equipment set. Earlier HLT variant review material identified an `interplanetary crew` variant marked human-rated with `advanced_life_support`, while older crew-support lists include habitat, life support, scrubber, CO₂ handling, filtration, fire suppression, airlock, emergency power, waste management, CO₂/O₂ production, and water recycling. Treat those lists as leads to verify, not as an automatically approved fit.
5. Separate the following concepts and identify the actual source field or capability declaration for each:
   - human-rated / permitted for crew occupancy;
   - physical onboard habitable volume;
   - crew or passenger capacity;
   - atmosphere containment and pressure management;
   - life-support functions and consumables;
   - emergency and safety provisions;
   - generic cargo/storage capacity.
6. Check whether current runtime behavior infers habitat, atmosphere, or occupancy from specific unit names or generic `capacity` fields. Recommend capability-based interpretation using existing project conventions; do not invent a parallel schema or hard-code the HLT's selected habitat name.
7. Check whether the HLT's onboard systems support the intended mission profile and recurring crew rotations. Record unsupported or unresolved requirements rather than inventing transit times, crew counts, mass budgets, or safety ratings.
8. Distinguish required fit from optional/redundant equipment. Identify any dependencies on power, thermal control, consumables, maintenance, or resupply that materially affect mission readiness.
9. Trace the mission-facing data path from HLT variant selection and recommended fit through craft creation and runtime use. Identify which mission/profile/manifest records would eventually need to reference the approved crew configuration, but do not edit them.
10. Review relevant existing specs and tests as evidence only. Identify missing acceptance coverage for habitat capability, crew capacity, and human-rated readiness; do not run tests.
11. Produce a concise readiness recommendation and a dependency-ordered list of any later data/code tasks. Keep this HLT-specific work separate from the broader cross-craft human-rating architecture research.

## Required deliverable

Save a concise report under `projects/galaxyGame/summaries/` containing:

- exact GalaxyGame branch and commit inspected;
- exact HLT Mk1 hull, crew variant, and source data paths;
- verified current crew-support fit and its provenance;
- capability/meaning matrix for human rating, habitat volume, atmosphere, life support, safety, and occupant capacity;
- missing, conflicting, optional, and unverified fit items;
- dependencies that affect crew readiness and recurring rotations;
- the smallest justified follow-up draft tasks, ordered before the HLT Mk1 human-rated mission;
- VERIFIED / REPORTED / PROPOSED / UNRESOLVED labels.

## Scope and exclusions

- Read-only planning and evidence collection.
- No code, spec, blueprint, operational JSON, mission JSON, manifest, wiki, or Rake changes.
- No RSpec, Rake, database, migration, seed, or runtime operations.
- Do not change Luna surface inflatable habitats or lava-tube settlement plans.
- Do not treat the HLT Prototype's fit as the HLT Mk1 crew fit.
- Do not assume a generic `capacity` value means people.
- Do not decide broad game-wide human-rating policy beyond what is needed to make a bounded HLT Mk1 recommendation; record wider architecture questions separately.

## Acceptance criteria

- [ ] The HLT Mk1 crew-carrying hull and variant are identified from current evidence.
- [ ] The habitat operational-data record's current JSON validity and loader visibility are verified; the historical duplicate-`id` finding is either confirmed and routed to a separate repair draft or explicitly shown to be resolved.
- [ ] Existing onboard habitat and crew-support equipment are traced to actual data records.
- [ ] Human rating, atmosphere, habitat volume, life support, safety, and occupant capacity are not conflated.
- [ ] Any name-dependent runtime behavior or ambiguous capacity semantics are identified with source evidence.
- [ ] The report distinguishes verified fit from old lists, assumptions, and missing local data.
- [ ] Follow-up work is dependency-ordered and explicitly precedes finalization of the HLT Mk1 human-rated mission.
- [ ] No application, data, mission, wiki, test, Rake, or database changes occur.

## Dependencies and sequencing

This task belongs to the Phase 04 Luna / HLT Mk1 planning lane. It must be completed before the HLT Mk1 human-rated mission's crew configuration and mission requirements are finalized. It is not a prerequisite for the HLT Prototype demonstration, nor does it replace the separate Luna surface-habitat and lava-tube preparation work.

The generic [craft human-rating and habitation capabilities workstream](../../future-work/craft-human-rating/README.md) remains a broader deferred architecture concern. This HLT-specific task should identify the immediate crew-fit requirements without waiting for a project-wide capability redesign.

This draft is planning material only. It does not authorize dispatch, implementation, or changes to GalaxyGame.
