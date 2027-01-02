---
status: draft
resume: false
priority: HIGH
type: architecture
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-09
---

# HLT Prototype demonstrator mission definition

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** This is the first capability-definition task for Phase 03. Tracy must review and approve before dispatch. The task is planning and repository inspection only; it does not authorize application-code, wiki, or JSON changes, or a live deployment.

## Objective

**Design authority:** [HLT Prototype Demonstration](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/hlt_prototype_demonstration.md) · [Small Satellite Platforms](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/small_satellite_platforms.md) · [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) · [Material Data and Reference Pricing](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md)

Define the minimum end-to-end HLT Prototype demonstration mission and map the hardware, materials, data, deployment, communications, and runtime capabilities required to run it through the existing game systems. Establish what already exists, what is being prepared in Phase 02, what needs tuning or building, and what bounded follow-up tasks are actually necessary.

This is a demonstrator mission, not the full Luna precursor program. The goal is to get a real, repeatable mission scenario running with actual game entities and the existing game loop—not to design the entire future lunar industrial base.

## Confirmed mission intent

Use this owner-established mission outline as the target. Do not silently broaden it or reopen the flight profile as an A/B/C choice:

1. **Launch the HLT Prototype from Cape Canaveral** with its approved demonstration payload, including the small Mk1 GCC-mining/communications satellite intended for orbital release. The HLT itself is the lunar landing craft; it is not delivered to lunar orbit by a separate vehicle.
2. **Travel from Earth to Luna and enter lunar orbit.** Represent the outbound journey and orbital insertion through the currently supported/simplified simulation path, while preserving honest craft, location, and mission-state evidence. This is the established mission sequence even if the current simulation does not model every physical flight detail.
3. **Release the satellite in lunar orbit** as a separate orbital craft. Its primary demonstration fit combines GCC mining and communications. When deployed appropriately, its communications equipment may also provide relay service. The same small platform should remain reusable for communications-only, survey, and additional GCC-mining missions.
4. **Descend and land the HLT Prototype at the designated lunar location.** This is the experimental prototype vehicle, not the operational HLT Mk1. Initialize/bind the named settlement and make the landed cargo available through the correct settlement inventory path.
5. **After the landing and cargo handoff, the AI Manager owns surface operations.** It directs deployment of the selected limited robotic package and support equipment from the approved Phase 02 manifest, then assigns and operates the robots through real application systems. Preserve the intended work sequence: SMR-500 surveys the landing area and identifies the preferred landing-pad location; CAR-300s prepare the site; the SMR-500 then continues into the lava tube to explore and map it. This work is not pre-deployed by bootstrap.
6. **Landing-pad groundwork is optional.** Demonstrate initial site preparation or the relevant precursor work only if supported and selected; do not assume the full landing pad must be constructed for this demonstrator.
7. **Verify that the satellite and Manager-operated surface assets can be tracked** through the actual game systems, including communications/support needs and persisted mission-stage results.

The bootstrap Rake is finite: it establishes the Cape-origin transit, lunar-orbit satellite release, HLT landing, named settlement, and cargo handoff, then exits. The AI Manager owns subsequent equipment deployment and robot operations. Do not invent a new mission framework or treat unsupported physical flight detail as already simulated.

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
5. **Prototype craft and payload:** consume the Phase 02 HLT Prototype equipment manifest and craft-fit report. Confirm the selected manifest, mass/dimension fit status, satellite-release sequence, retained/deployed equipment, and any blocked fit conclusions. Do not repeat the Phase 02 item-by-item mass and dimension audit. If the report identifies a fit blocker, record its mission consequence and create a bounded follow-up; do not invent a payload value or redesign the craft in this task.
6. **Robotic package:** use the robots and quantities selected in the approved manifest. Map their mission roles and the intended SMR-500/CAR-300 sequence through existing mission/task conventions. Record any data or runtime gaps that affect execution, but do not repair robot blueprints or operational data, redesign batteries/mobility/sensors, or expand the robot fleet in this mission-definition task.
7. **Communications and support:** trace the actual communications model and the intended deployment geometry. Determine whether the satellite's relay configuration and placement can maintain the required link to the landed craft and surface robots. Identify any coverage, line-of-sight, range, power, or relay gaps evidenced by code/data. Do not add a separate surface relay or other support asset unless the existing system and mission geometry demonstrate that it is required.
8. **Landing-site preparation:** identify what existing equipment and operations can demonstrate initial site preparation for a future landing pad. Keep the target to groundwork/precursor activity unless the current wiki explicitly defines more for this demonstration. Do not turn this into a full pad-construction or lunar-infrastructure task.
9. **Integrated Rake validation:** define how the mission should be exercised as one repeatable scenario using the existing application creation, inventory/lookup, blueprint/variant, craft/unit creation, attachment/deployment, persistence, and operating paths. The eventual test should create real persisted game entities and record their configuration, location, deployment state, and stage outcomes. It must not substitute mock-only entities, merely print a report, or report success after a failed creation/deployment step. Review test isolation and cleanup/reset conventions so repeated runs are safe.
10. **Reconcile the existing full precursor manifest against the demonstrator boundary.** Use the supplied `precursor_mission_manifest_v1.json` as a source artifact to evaluate, not as an automatically approved mission specification. Review every phase, hardware item, count, delivery, output, and success condition. Classify each as: (a) pulled forward into the HLT Prototype demonstrator, (b) retained for the thinned first Luna precursor mission, (c) deferred to a later Luna buildup / orbital logistics milestone, or (d) superseded / requiring correction. Explain the reason and identify dependencies or changed assumptions. Do not discard an item merely because it is outside the demonstrator; preserve it in the appropriate later milestone when still needed. In particular, assess the manifest's GCC satellite phase for transfer to Phase 03, its three initial HLT landings for a reduced/resequenced first precursor, its power-grid and Luna ISRU items against the later human-habitation/PSR-mining sequence, its Titan/Venus deliveries against the later HLT Mk2/Mk3 sequence, and its L1/LEO supply against the established depot order. The manifest's current grouping and success conditions must not force the new sequence.

## Boundaries

- This task owns the **mission-level capability map and integrated demonstration definition**. Phase 02 owns the detailed equipment manifest and item-level mass/dimension/fit review for the HLT Prototype, plus asset-specific data reviews for the HLT Prototype and Mk1 satellite. Do not duplicate those audits.
- The manifest is a limited Phase 03 demonstration payload, not the full Luna precursor mission, an inhabited base, PSR ice mining, a landing-pad completion project, or a lunar industrial buildout.
- This is not HLT Mk1. HLT Mk1 is the later operational vehicle for Luna buildup. Venus harvesting belongs to HLT Mk2; Titan harvesting belongs to HLT Mk3.
- The new small Mk1 satellite is the GCC-mining/communications platform. The existing generic satellite is too large for this prototype requirement and is deferred to Mk2.
- Do not assume a separate relay satellite, surface relay, dedicated landing-pad vehicle, or additional robot is required until current mechanics and deployment geometry establish the need.
- Do not turn this mission-definition task into robot, battery, power, thermal, or hardware redesign. Record evidenced discrepancies as deferred work and preserve the current manifest intent.
- Prefer existing systems and focused tuning over new architecture. Do not overengineer game-scale hardware or reproduce complete real-world engineering.
- Do not implement code, edit JSON/blueprints, modify the wiki, or change other task files during this investigation.
- No live launch, deployment, or external action is authorized. The Rake scenario is a controlled simulation/test.

## Deliverable

Create a concise capability-definition report under `projects/galaxyGame/summaries/` that includes:

- the demonstrator mission stages and minimum success criteria;
- a manifest reconciliation table covering every original phase/hardware item/output/success condition and its disposition across Phase 03, the thinned Phase 04 first precursor, later Luna milestones, or superseded scope;
- the revised boundary and starting-state assumptions for the first Phase 04 precursor mission after the demonstrator;
- the selected HLT craft, satellite, robots, equipment, materials, and support inventory, referencing the Phase 02 manifest/fit report rather than repeating its item-level measurements;
- an existing / pending Phase 02 / tune / build / code-gap matrix;
- the verified creation, configuration, deployment, communications, operation, and persistence paths;
- a communications assessment based on actual mechanics and proposed deployment geometry;
- the selected robot roles and stage sequence, with any robot data/runtime discrepancies clearly deferred;
- the integrated Rake test requirements, including repeatability and cleanup;
- dependencies, parallel work, and a prioritized list of narrowly scoped follow-up tasks;
- unresolved questions requiring Tracy's decision.

The report should link to existing source files, tests, Rake tasks, wiki pages, Phase 02 draft tasks, and the Phase 02 manifest/fit report rather than copying their detailed content.

## Acceptance criteria

- [ ] Mission scope matches the five confirmed stages above and does not expand into the full precursor program.
- [ ] HLT Prototype is clearly distinguished from operational HLT Mk1 and later Mk2/Mk3 programs.
- [ ] The new small Mk1 GCC-mining/communications satellite is the intended satellite; the oversized generic satellite is not reused for this demo.
- [ ] Existing code, data, templates, Rake tasks, and tests are inspected before gaps or new systems are proposed.
- [ ] Phase 02 asset-specific reviews and the manifest/fit report are referenced and not duplicated.
- [ ] Stale Phase 0 labels, the old 800 kg profile value, and the unresolved `hlt_prototype_mk1` craft reference are identified for later mission-data reconciliation; none is treated as authoritative before fit review.
- [ ] The selected manifest and SMR-500/CAR-300 sequence are preserved; robot design discrepancies are documented as deferred work, not repaired here.
- [ ] Communications needs are evaluated against actual mechanics and deployment geometry; no unnecessary relay is assumed.
- [ ] The integrated Rake validation is defined to use real persisted game entities and existing game paths.
- [ ] Verified facts, proposals, pending work, and owner decisions are clearly separated.
- [ ] No application, wiki, JSON, or other task-file changes are made.

## Dependencies

**Can begin with:** Current wiki, code, tests, Rake tasks, and existing data/templates. Initial inventory does not need to wait for all Phase 02 data reviews.

**Coordinates with Phase 02:**
- `2026-12-04-MEDIUM-ARCHITECTURE-HLT-PROTOTYPE-DATA-REVIEW.md` — manifest and craft-fit assessment.
- `2026-12-04-MEDIUM-ARCHITECTURE-MK1-GCC-SATELLITE-DATA-REVIEW.md` — satellite data review.

Update the capability map as those reviews establish the final asset/data findings. Do not block unrelated mission-stage investigation on them.

**Produces:** Bounded Phase 03 follow-up tasks for any confirmed data integration, runtime support, and the integrated Rake demonstration. The capability-definition report itself does not authorize those tasks for dispatch.

## Progress / Resume

- **Done so far:** Mission intent and Phase 02/03 ownership boundaries captured from the owner discussion on 2026-12-05. The HLT Prototype wiki now records the v2.2 manifest, the separate four-panel requirement, and the deferred robot physical-data conflicts.
- **Next step:** Human review; after approval, inspect current repository state and produce the capability-definition report.
- **Status:** Draft; not approved for dispatch.


## Owner clarification — AI Manager takeover after landing (2026-12-13)

The owner-required sequence is now explicit: once the HLT Prototype has landed and the named Luna settlement is initialized, the AI Manager takes operational responsibility for directing deployment of the approved equipment from settlement inventory and subsequent robot operations. Do not treat a standalone `TaskExecutionEngineV2` deployment pass before Manager takeover as the accepted sequence. The technical relationship between Manager, Mission V2/profile/task definitions, deployment services, robot execution, and the normal simulation runtime remains to be verified in the [bootstrap and Manager handoff review package](bootstrap-and-manager-handoff/README.md).

The mission Rake is a finite setup/validation instrument: it may establish the tracked Cape-origin craft scenario, supported flight/landing representation, named settlement, and inventory handoff, then exit. It must not become the permanent operating brain. The satellite-mediated report/decision/command feedback loop is a distinct acceptance concern; do not assume the Manager's location or the local-versus-remote execution boundary before the architecture review establishes it.
