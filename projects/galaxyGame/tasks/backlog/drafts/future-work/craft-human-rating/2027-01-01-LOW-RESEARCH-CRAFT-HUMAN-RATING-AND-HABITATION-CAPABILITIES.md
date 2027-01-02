---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: LOW
type: research
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2027-01-01
---

# Research capability-based craft human-rating and habitation

**Status:** Deferred read-only cross-craft research draft. Not approved for promotion, dispatch, or implementation. The HLT Mk1-specific onboard habitat and crew-fit prerequisite is tracked separately in the Phase 04 Luna workstream and must precede finalization of the human-rated HLT Mk1 mission.

## Relationship to HLT Mk1 mission planning

This task addresses reusable cross-craft human-rating and habitation semantics. It does not define the immediate HLT Mk1 onboard crew fit. Complete the HLT-specific [onboard habitat and crew-readiness planning task](../../04-luna-mvp-and-sol-infrastructure/human-rated-hlt/2027-01-01-MEDIUM-PLANNING-HLT-MK1-ONBOARD-HABITAT-AND-CREW-READINESS.md) before finalizing the human-rated HLT Mk1 mission; do not wait for this broader architecture research.

## Objective

Determine how GalaxyGame should recognize human-rated craft and habitation capability from declared function rather than specific unit or technology names. Trace the related occupant-capacity and pressurization behavior so that a future habitation design can work without adding its name to hard-coded lists.

The accepted direction is that code should respond to what an installed unit provides, not whether it is named `starship_habitat_unit`, `habitat_unit`, or another specific technology. Do not decide in this task whether a habitat unit alone is sufficient to make a craft human-rated or whether separate life-support capabilities are required; that remains an owner design decision.

## Current source evidence

GalaxyGame `fix/missions-v2-phase-ref-and-v2-suffix` at `2ee01a6edd61c2682dd91556a3be9b407f58f513` (read-only source inspection):

- `Craft::BaseCraft#needs_atmosphere?` first checks the craft's `operational_flags.human_rated`, then searches recommended-unit IDs and installed `unit_type` strings for hard-coded habitat/life-support names.
- `Structures::OrbitalStructure#needs_atmosphere?` contains a parallel name-based check.
- `Craft::BaseCraft#population_capacity` and `Structures::OrbitalStructure#habitat_capacity` treat `passenger_capacity`, generic `capacity`, and scalar `capacity` values as occupant capacity. This can confuse storage or other non-occupant capacity with people.
- `Pressurization::UnitPressurizationService#calculate_habitat_volume` prefers explicit volume or dimensions, but then falls back to values selected by `unit_type`. Its occupancy calculation also accepts a generic `capacity` value.
- The Unit & Manufacturing Blueprints wiki describes operational data as the source for operating characteristics and configuration, but the precise cross-unit capability contract for human rating, habitation, life support, and occupant capacity is not established by the inspected material.

These are source observations, not an approved target schema or proof of every runtime caller. The current owner-local operational-data JSON is gitignored and was not available in this remote review.

## Required investigation

1. Read the current engineering wiki guidance, especially Unit & Manufacturing Blueprints, and identify any newer owner-confirmed decisions about craft human rating, habitation, life support, pressurization, and population.
2. Recheck the exact current GalaxyGame branch and commit before relying on the source snapshot above. Trace every consumer and writer of `needs_atmosphere?`, human-rating flags, habitat volume, occupant capacity, and related installed-unit metadata across craft and orbital structures.
3. Trace the complete creation and runtime path: craft operational data, installed unit operational data, atmosphere initialization, unit pressurization, occupancy/population checks, and any safety or mission eligibility checks that depend on human rating.
4. Inspect the actual current local operational-data records and templates for existing habitation, life-support, crew, passenger, storage, and capacity fields when the owner-local data is available. Record paths and provenance. Do not infer local JSON contents from tracked code or old summaries.
5. Distinguish these concepts rather than collapsing them into one flag or number:
   - physical habitable volume;
   - ability to contain/maintain a pressurized atmosphere;
   - human-rated/safe-for-occupancy status;
   - life-support functions and their dependencies;
   - designed crew/passenger capacity;
   - generic storage, throughput, or other capacity.
6. Identify existing data-driven capability conventions that can be reused. Recommend a minimal declaration/consumption contract only if current conventions do not already support the need. Do not invent a field name or duplicate an existing capability schema.
7. Inspect relevant model, service, factory, atmosphere-initialization, and pressurization specs. State which behaviors are covered and which are only inferred from implementation. Do not run tests.
8. Test the design against more than one differently named habitation-capable unit using existing data where available. The desired behavior must not depend on adding each new unit name to Ruby conditionals.
9. Recommend the smallest follow-up implementation boundaries and RSpec coverage. Keep any required owner decision explicit and separate from code-owner implementation details.

## Owner decision boundary

The following question is intentionally unresolved: does a declared habitation capability alone make a craft human-rated / require an atmosphere, or must the craft also have specified life-support capabilities? Research the current architecture and present the consequences of defensible alternatives, but do not choose for the owner.

Also do not assume that all units with a generic `capacity` field provide room for people. Identify the intended occupant-capacity declaration separately from storage or other capacity semantics.

## Scope and exclusions

- Read-only code, wiki, spec, template, and owner-local data inspection.
- No application code, specs, schema, wiki, or JSON changes.
- No RSpec, Rake, database, migration, seed, or runtime operations.
- Do not rename or retire `starship_habitat_data.json` as a substitute for removing name-dependent behavior. A data-file rename is not the objective of this work.
- Do not redesign life-support simulation, atmosphere physics, crew health, or the full pressurization system.
- Do not change the GCC satellite, its operational data, or its current validation path.
- Do not decide whether habitat alone is sufficient for human rating.

## Required report

Save a concise report under `projects/galaxyGame/summaries/` with:

- exact branch and commit inspected;
- code-path and data-field map for craft, orbital structures, units, atmosphere, pressurization, and occupancy;
- local data paths/provenance, or a clear statement that local data was unavailable;
- existing spec coverage and gaps;
- a capability/meaning matrix distinguishing habitation, life support, human rating, volume, and occupant capacity;
- alternatives and consequences for the unresolved owner decision;
- smallest justified implementation task boundaries and RSpec acceptance criteria;
- VERIFIED / REPORTED / PROPOSED / UNRESOLVED labels.

## Acceptance criteria

- [ ] No human-rating or habitation behavior is assumed from a specific technology name without identifying the remaining compatibility reason.
- [ ] Craft and orbital-structure behavior are both traced; duplicated logic is identified.
- [ ] Generic capacity is distinguished from crew/passenger capacity.
- [ ] Physical volume, atmosphere, life support, and human-rating semantics are kept separate.
- [ ] Current owner-local data is inspected where available, or conclusions are explicitly bounded by its absence.
- [ ] The habitat-alone versus separate-life-support decision remains with the owner.
- [ ] No code, spec, schema, wiki, JSON, test, Rake, or database changes occur.

## Dependencies

Use the current GalaxyGame engineering wiki and actual current source/data. Treat the source observations above as leads to revalidate, not as a dispatch baseline. This broader cross-craft work remains deferred until separately prioritized; it is not a dependency for the HLT-specific crew-fit task.

This draft is planning material only. It does not authorize promotion, dispatch, implementation, or changes to the GalaxyGame repository.
