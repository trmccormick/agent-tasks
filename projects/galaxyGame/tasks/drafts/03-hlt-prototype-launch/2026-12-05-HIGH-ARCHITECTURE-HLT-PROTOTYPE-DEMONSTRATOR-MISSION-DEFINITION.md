---
status: draft
resume: false
priority: HIGH
type: architecture
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-05
---

# HLT Prototype demonstrator mission definition

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** This is the first capability-definition task for Phase 03. Tracy must review and approve before dispatch. The task is planning and repository inspection only; it does not authorize application-code, wiki, or JSON changes, or a live deployment.

## Objective

**Design authority:** [HLT Prototype Demonstration](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/hlt_prototype_demonstration.md) · [Small Satellite Platforms](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/small_satellite_platforms.md) · [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) · [Material Data and Reference Pricing](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md)

Define the minimum end-to-end HLT Prototype demonstration mission and map the hardware, materials, data, deployment, communications, and runtime capabilities required to run it through the existing game systems. Establish what already exists, what is being prepared in Phase 02, what needs tuning or building, and what bounded follow-up tasks are actually necessary.

This is a demonstrator mission, not the full Luna precursor program. The goal is to get a real, repeatable mission scenario running with actual game entities and the existing game loop—not to design the entire future lunar industrial base.

## Confirmed mission intent

Use this mission outline as the owner-confirmed target. Do not silently broaden it:

1. **Deploy the new small Mk1 GCC-mining/communications satellite.** Its primary demonstration fit combines GCC mining and communications. When deployed appropriately, its communications equipment may also provide relay service. The same small platform should remain reusable for communications-only, survey, and additional GCC-mining missions.
2. **Land the experimental HLT Prototype craft on Luna.** This is the prototype vehicle, not the operational HLT Mk1.
3. **Deploy a limited robotic package** for initial lunar surface work. Identify the smallest useful set of sample robots and support equipment needed to demonstrate deployment and operation.
4. **Prepare the landing-pad groundwork.** Demonstrate initial site preparation or the relevant precursor work; do not assume the full landing pad must be constructed for this demonstrator.
5. **Verify that the deployed assets can operate and be tracked** through the actual game systems, including communications/support needs and mission-stage results.

The satellite deployment precedes the lunar landing/deployment portion of the demonstration. Use the existing mission and simulation conventions to determine how the scenario represents this sequence; do not invent a new mission framework.

## Scope and investigation

1. Read the current HLT Prototype Demonstration wiki page and relevant linked design pages. Treat the active wiki as the design authority for intent; verify implementation against current code and data.
2. Inspect the existing HLT Prototype Rake task, related Rake conventions, mission/task implementation, and tests. Record what the current task already does, what it only describes, and what remains unimplemented. A Rake task is mission intent and a validation harness, not proof that the requested capability exists.
3. Build a mission-stage map for satellite deployment, HLT Prototype landing, robot deployment, initial site preparation, and post-deployment operation. For each stage, identify:
   - required entities and equipment;
   - required starting state and prerequisites;
   - existing code/data path used to create, configure, deploy, and operate them;
   - expected persisted result and observable validation;
   - known failure conditions or unresolved capability gaps.
4. **Satellite:** consume the Phase 02 Mk1 GCC-mining/communications satellite data review rather than repeating its component-by-component audit. Confirm the selected small platform and primary fit are available or identify their pending decisions. Keep the oversized generic satellite deferred to later Mk2 use; do not resize it or substitute it for the new Mk1.
5. **Prototype craft and payload:** consume the Phase 02 HLT Prototype hardware/operational-data review. Identify the vehicle, chassis, propulsion, power, computers, payload capacity, landing/deployment equipment, and required fit only to the extent needed to map the mission. Reuse existing assets and distinguish data definitions from working runtime behavior.
6. **Robotic package:** inspect existing robot types, chassis, tools, power, communications, deployment, control, and operational data. Recommend a minimum useful sample package for the initial surface-work demonstration. Do not design a complete lunar construction fleet or assume every future precursor robot is needed.
7. **Communications and support:** trace the actual communications model and the intended deployment geometry. Determine whether the satellite's relay configuration and placement can maintain the required link to the landed craft and surface robots. Identify any coverage, line-of-sight, range, power, or relay gaps evidenced by code/data. Do not add a separate surface relay or other support asset unless the existing system and mission geometry demonstrate that it is required.
8. **Landing-site preparation:** identify what existing equipment and operations can demonstrate initial site preparation for a future landing pad. Keep the target to groundwork/precursor activity unless the current wiki explicitly defines more for this demonstration. Do not turn this into a full pad-construction or lunar-infrastructure task.
9. **Integrated Rake validation:** define how the mission should be exercised as one repeatable scenario using the existing application creation, inventory/lookup, blueprint/variant, craft/unit creation, attachment/deployment, persistence, and operating paths. The eventual test should create real persisted game entities and record their configuration, location, deployment state, and stage outcomes. It must not substitute mock-only entities, merely print a report, or report success after a failed creation/deployment step. Review test isolation and cleanup/reset conventions so repeated runs are safe.
10. **Reconcile the existing full precursor manifest against the demonstrator boundary.** Use the supplied `precursor_mission_manifest_v1.json` as a source artifact to evaluate, not as an automatically approved mission specification. Review every phase, hardware item, count, delivery, output, and success condition. Classify each as: (a) pulled forward into the HLT Prototype demonstrator, (b) retained for the thinned first Luna precursor mission, (c) deferred to a later Luna buildup / orbital logistics milestone, or (d) superseded / requiring correction. Explain the reason and identify dependencies or changed assumptions. Do not discard an item merely because it is outside the demonstrator; preserve it in the appropriate later milestone when still needed. In particular, assess the manifest's GCC satellite phase for transfer to Phase 03, its three initial HLT landings for a reduced/resequenced first precursor, its power-grid and Luna ISRU items against the later human-habitation/PSR-mining sequence, its Titan/Venus deliveries against the later HLT Mk2/Mk3 sequence, and its L1/LEO supply against the established depot order. The manifest's current grouping and success conditions must not force the new sequence.

## Boundaries

- This task owns the **mission-level capability map and integrated demonstration definition**. Phase 02 owns detailed material, blueprint, variant, operational-data, and asset-specific reviews for the HLT Prototype and Mk1 satellite. Do not duplicate those audits.
- This is not the full Luna precursor mission, an inhabited base, PSR ice mining, a landing-pad completion project, or a lunar industrial buildout.
- This is not HLT Mk1. HLT Mk1 is the later operational vehicle for Luna buildup. Venus harvesting belongs to HLT Mk2; Titan harvesting belongs to HLT Mk3.
- The new small Mk1 satellite is the GCC-mining/communications platform. The existing generic satellite is too large for this prototype requirement and is deferred to Mk2.
- Do not assume a separate relay satellite, surface relay, dedicated landing-pad vehicle, or additional robot is required until current mechanics and deployment geometry establish the need.
- Prefer existing systems and focused tuning over new architecture. Do not overengineer game-scale hardware or reproduce complete real-world engineering.
- Do not implement code, edit JSON/blueprints, modify the wiki, or change other task files during this investigation.
- No live launch, deployment, or external action is authorized. The Rake scenario is a controlled simulation/test.

## Deliverable

Create a concise capability-definition report under `projects/galaxyGame/summaries/` that includes:

- the demonstrator mission stages and minimum success criteria;
- a manifest reconciliation table covering every original phase/hardware item/output/success condition and its disposition across Phase 03, the thinned Phase 04 first precursor, later Luna milestones, or superseded scope;
- the revised boundary and starting-state assumptions for the first Phase 04 precursor mission after the demonstrator;
- a stage-by-stage inventory of required craft, satellite, robots, equipment, materials, and support;
- an existing / pending Phase 02 / tune / build / code-gap matrix;
- the verified creation, configuration, deployment, communications, operation, and persistence paths;
- a communications assessment based on actual mechanics and proposed deployment geometry;
- the minimum robot package and landing-site groundwork recommendation, with evidence;
- the integrated Rake test requirements, including repeatability and cleanup;
- dependencies, parallel work, and a prioritized list of narrowly scoped follow-up tasks;
- unresolved questions requiring Tracy's decision.

The report should link to existing source files, tests, Rake tasks, wiki pages, and Phase 02 draft tasks rather than copying their detailed content.

## Acceptance criteria

- [ ] Mission scope matches the five confirmed stages above and does not expand into the full precursor program.
- [ ] HLT Prototype is clearly distinguished from operational HLT Mk1 and later Mk2/Mk3 programs.
- [ ] The new small Mk1 GCC-mining/communications satellite is the intended satellite; the oversized generic satellite is not reused for this demo.
- [ ] Existing code, data, templates, Rake tasks, and tests are inspected before gaps or new systems are proposed.
- [ ] Phase 02 asset-specific reviews are referenced and not duplicated.
- [ ] The minimum robot package and landing-site groundwork are evidence-based and bounded.
- [ ] Communications needs are evaluated against actual mechanics and deployment geometry; no unnecessary relay is assumed.
- [ ] The integrated Rake validation is defined to use real persisted game entities and existing game paths.
- [ ] Verified facts, proposals, pending work, and owner decisions are clearly separated.
- [ ] No application, wiki, JSON, or other task-file changes are made.

## Dependencies

**Can begin with:** Current wiki, code, tests, Rake tasks, and existing data/templates. Initial inventory does not need to wait for all Phase 02 data reviews.

**Coordinates with Phase 02:**
- `2026-12-04-MEDIUM-ARCHITECTURE-HLT-PROTOTYPE-DATA-REVIEW.md`
- `2026-12-04-MEDIUM-ARCHITECTURE-MK1-GCC-SATELLITE-DATA-REVIEW.md`

Update the capability map as those reviews establish the final asset/data findings. Do not block unrelated mission-stage investigation on them.

**Produces:** Bounded Phase 03 follow-up tasks for any confirmed data integration, runtime support, and the integrated Rake demonstration. The capability-definition report itself does not authorize those tasks for dispatch.

## Progress / Resume

- **Done so far:** Mission intent and Phase 02/03 ownership boundaries captured from the owner discussion on 2026-12-05.
- **Next step:** Human review; after approval, inspect current repository state and produce the capability-definition report.
- **Status:** Draft; not approved for dispatch.
