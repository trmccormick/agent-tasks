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
2. **Carry forward the habitat finding from the initial Rake-run JSON audit without misclassifying it as first-mission work.** The audit supported the first Rake-run mission: the GCC mining precursor, HLT precursor, and that mission's requirements. Most JSON review and changes at that stage were driven by those immediate needs; some technology records were prompted or renamed during that work. Claude's 2026-12-28 closeout reported that `habitats/starship_habitat_data.json` was rejected by the JSON loader because it contained a duplicate `id` key. That issue was not repaired then because the habitat was not needed for the initial mission. Treat it as a known, intentionally deferred finding—not as evidence that the initial mission was incomplete, and not as a repair to perform in the historical audit. When the HLT Mk1 human-rated mission is prepared, review the existing `starship_habitat` blueprint and operational data together, including their current local contents, templates, naming conventions, and dependencies.
3. **Prepare Qwen-sized JSON proposal work.** Have Qwen produce a correctly named and updated habitat Mk1 operational-data JSON proposal, plus a matching blueprint proposal only if the existing blueprint also needs renaming or updating. Use the applicable current templates (identify the correct habitat/unit operational-data template rather than assuming a robot template), preserve established engineering conventions, and resolve the duplicate key as part of producing valid JSON. Qwen must output proposals only; it must not overwrite or edit the owner's existing files, manifests, or other production data. The owner places the proposed files in the appropriate local folders. Claude then independently reviews the placed files against templates, source evidence, engineering assumptions, identifier/filename pairing, and fleet consistency before approval.
4. Inspect the current HLT Mk1 hull blueprint, crew-variant data, recommended fit, unit/module blueprints, and operational-data records. Use the actual owner-local JSON where it is gitignored or otherwise absent from GitHub; record exact paths and provenance. Confirm that the proposed canonical habitat unit and operational data are discoverable by the same loader path used at runtime.
5. Reconcile the existing crew-support equipment set. Earlier HLT variant review material identified an `interplanetary crew` variant marked human-rated with `advanced_life_support`, while older crew-support lists include habitat, life support, scrubber, CO₂ handling, filtration, fire suppression, airlock, emergency power, waste management, CO₂/O₂ production, and water recycling. Treat those lists as leads to verify, not as an automatically approved fit.
6. Separate the following concepts and identify the actual source field or capability declaration for each:
   - human-rated / permitted for crew occupancy;
   - physical onboard habitable volume;
   - crew or passenger capacity;
   - atmosphere containment and pressure management;
   - life-support functions and consumables;
   - emergency and safety provisions;
   - generic cargo/storage capacity.
7. Check whether current runtime behavior infers habitat, atmosphere, or occupancy from specific unit names or generic `capacity` fields. Recommend capability-based interpretation using existing project conventions; do not invent a parallel schema or hard-code the HLT's selected habitat name.
8. Check whether the HLT's onboard systems support the intended mission profile and recurring crew rotations. Record unsupported or unresolved requirements rather than inventing transit times, crew counts, mass budgets, or safety ratings.
9. Distinguish required fit from optional/redundant equipment. Identify any dependencies on power, thermal control, consumables, maintenance, or resupply that materially affect mission readiness.
10. Trace the mission-facing data path from HLT variant selection and recommended fit through craft creation and runtime use. Identify which mission/profile/manifest records would eventually need to reference the approved crew configuration, but do not edit them.
11. Review relevant existing specs and tests as evidence only. Identify missing acceptance coverage for habitat capability, crew capacity, and human-rated readiness; do not run tests.
12. Produce a concise readiness recommendation and a dependency-ordered list of any later data/code tasks. Keep this HLT-specific work separate from the broader cross-craft human-rating architecture research.

## Required deliverable

Save a concise report under `projects/galaxyGame/summaries/` containing:

- exact GalaxyGame branch and commit inspected;
- exact HLT Mk1 hull, crew variant, habitat blueprint/data paths, and proposed canonical habitat identifier and filenames;
- applicable blueprint and operational-data template names/versions, with reasons for selecting them;
- Qwen proposal paths and Claude review disposition, or explicit blockers if proposals are not yet ready;
- verified current crew-support fit and its provenance;
- capability/meaning matrix for human rating, habitat volume, atmosphere, life support, safety, and occupant capacity;
- missing, conflicting, optional, and unverified fit items;
- dependencies that affect crew readiness and recurring rotations;
- the smallest justified follow-up draft tasks, ordered before the HLT Mk1 human-rated mission;
- VERIFIED / REPORTED / PROPOSED / UNRESOLVED labels.

## Scope and exclusions

- Read-only planning and evidence collection.
- No direct edits to existing code, specs, blueprints, operational JSON, mission JSON, manifests, wiki, or Rake tasks. Qwen may create proposal files outside the owner's working data folders; the owner places them and Claude reviews them before approval.
- No RSpec, Rake, database, migration, seed, or runtime operations.
- Do not change Luna surface inflatable habitats or lava-tube settlement plans.
- Do not treat the HLT Prototype's fit as the HLT Mk1 crew fit.
- Do not assume a generic `capacity` value means people.
- Do not decide broad game-wide human-rating policy beyond what is needed to make a bounded HLT Mk1 recommendation; record wider architecture questions separately.

## Acceptance criteria

- [ ] The HLT Mk1 crew-carrying hull and variant are identified from current evidence.
- [ ] The old `starship_habitat_data.json` is reconciled to a canonical Mk1 filename/identifier, and Qwen has prepared a valid updated operational-data proposal using the correct current template.
- [ ] A matching blueprint proposal is included if evidence shows the existing blueprint also needs renaming or updating.
- [ ] The owner has placed the proposals and Claude has independently reviewed them against templates, engineering assumptions, identifier pairing, and fleet consistency before approval.
- [ ] The updated habitat operational-data record is verified as loadable through the runtime loader path.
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
