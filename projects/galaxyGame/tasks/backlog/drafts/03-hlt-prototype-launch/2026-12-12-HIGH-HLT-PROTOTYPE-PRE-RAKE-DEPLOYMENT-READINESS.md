---
status: draft
resume: false
priority: HIGH
type: architecture
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-13
---

# HLT Prototype pre-Rake deployment readiness

## Agent dispatch interface

**DRAFT ONLY — NOT DISPATCHABLE.** Read-only repository and data-path review. This task does not authorize application-code, Rake, test, JSON/blueprint, wiki, or task-file changes; it does not authorize running the demonstrator Rake or any live deployment. The owner will review findings and approve bounded implementation tasks separately.

## Current status

This draft was initially written as a broad read-only readiness audit. That broad review has now been consolidated in [the 2026-12-12 HLT deployment and operations synthesis](../../../summaries/2026-12-12-SYNTHESIS-HLT-PROTOTYPE-DEPLOYMENT-AND-OPERATIONS-SEQUENCE.md), using the existing Claude/Qwen reviews and narrow source checks. **Do not dispatch this task as written or repeat the broad audit.** The synthesis is the current handoff. Any future agent work should be a narrow, owner-approved implementation review or a targeted verification of a specific changed path.

## Owner sequence clarification (2026-12-13; superseded flight-profile questions clarified 2027-01-01)

This draft's original stage 4/5 framing treats surface equipment deployment and initial robot operation as prerequisites completed before the AI Manager loop. That ordering is superseded by the owner clarification: after HLT landing and named-settlement initialization, the AI Manager takes operational responsibility for directing equipment deployment from settlement inventory and subsequent robot operations. Do not assume a standalone V2 deployment pass before Manager takeover.

**Owner mission-sequence clarification (2027-01-01):** the HLT launches from Cape Canaveral, travels to and enters lunar orbit, releases the satellite there, then descends and lands at the designated lunar location. The HLT is the landing craft; no separate delivery vehicle is part of the established mission. The older A/B/C flight-profile question and the earlier assumption that the satellite may simply be seeded into orbit are superseded. Simulation details may be simplified where current mechanics require it, but the intended stage order is not open for re-selection.

This broad pre-Rake audit has already been consolidated in the 2026-12-12 deployment/operations synthesis and is **not dispatchable as written**. The finite bootstrap Rake may establish the tracked Cape-origin transit, satellite release in lunar orbit, HLT landing, named settlement, and inventory handoff, then exit. Manager/deployment/robot runtime questions belong to the focused [bootstrap and Manager handoff review](bootstrap-and-manager-handoff/README.md). Preserve this file as historical readiness context; do not redispatch or repeat its broad audit.

## Objective

Determine what must be in place before the HLT Prototype Rake can honestly create, deploy, and verify the satellite, HLT, settlement, robots, and supporting equipment through the real GalaxyGame application paths.

The immediate question is not how to write another Rake task. It is why the current deployment path is not yet runnable end-to-end, what exact capabilities and owner decisions are missing, and in what order they must be addressed.

Use the owner-confirmed [HLT Prototype Demonstration wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/hlt_prototype_demonstration.md) as design authority. Also read the current Mission V2 intent page and the relevant entries in projects/galaxyGame/NEEDS_REVIEW.md.

## Target demonstrator sequence

The prototype acceptance scenario has these connected stages:

1. **Earth-side start and outbound deployment:** the HLT Prototype is associated with its intended Cape Canaveral scenario. Establish what the simulation currently represents for launch, carrier/transfer, transit, and arrival. The flight profile remains an owner decision; do not choose one or resize tanks.
2. **Lunar-orbit satellite:** deploy the small GCC-mining/communications satellite into its intended lunar orbit, verify its operating state, and establish how its position and communications state are represented.
3. **HLT arrival and Luna landing:** move the HLT through the selected scenario's required stages and persist its actual landed location.
4. **Settlement and surface equipment:** establish/select the settlement at the landing site and deploy the approved manifest equipment through real inventory, lookup, unit/craft creation, and deployment paths.
5. **Functional starting base:** verify that deployed robots and support equipment are active, correctly associated, and able to perform their initial sample operations. The AI Manager operational loop is a subsequent acceptance stage, not a substitute for proving these deployment prerequisites.

The HLT and satellite are separate assets. Do not assume that the satellite is released from the HLT or that it begins in orbit merely because an existing Rake currently creates it at an orbital location.

## Investigation

### A. Current Rake entry points and scenario setup

- Inspect the current HLT/Luna Rake tasks, including missions_v2_demonstrator.rake, luna_mission.rake, and gcc_mining_sat.rake.
- Record exactly what each task creates, where it creates it, what state changes it performs, and which paths are direct test shortcuts.
- Distinguish intentional subsystem harness shortcuts from the eventual integrated mission workflow. Do not label direct spawning/assignment as a defect merely because it bypasses a not-yet-built pipeline.
- Verify whether the current HLT demonstrator Rake can be invoked safely at all. Do not run it.
- Identify false-success behavior, swallowed exceptions, missing prerequisites, and any path that can print completion without persisted deployment.

### B. Launch, flight, orbit, and satellite deployment

- Trace existing craft creation, launch-provider, launch-site, location, movement/transit, orbit, landing, and satellite deployment methods and their callers.
- Determine whether launch, orbital insertion, transit, landing, and satellite release are modeled operations, state-only changes, external scenario assumptions, or absent.
- Verify what "orbital" and celestial-body associations actually persist; do not infer a physical orbit from a location label.
- Identify how a satellite is created, placed into lunar orbit, tracked, powered, and made operational. Separate GCC mining operation from communications operation.
- Record the unresolved owner decisions from the flight-profile addendum, including whether the HLT begins in lunar orbit or requires a transfer vehicle, and whether satellite release is a state transition or a real release operation.
- Do not recommend tank sizing or flight performance values without a confirmed flight profile and sourced calculations.

### C. Landing, settlement, inventory, and active units

- Trace the HLT Prototype's actual landing path and the persisted location/settlement associations.
- Trace the approved manifest through cargo loading, transfer, inventory metadata, lookup, unit creation, deployment, and active-unit persistence.
- Verify the relationship between BaseUnit and Robot runtime behavior, robot task assignment/execution, battery support, and the game loop. Use the existing Claude/Qwen review as leads, not as proof that the current checkout is unchanged.
- Identify the canonical deployment path and any owner decisions needed before implementation. Do not choose STI versus becomes, or a canonical service, on the owner's behalf.
- Confirm that deployed assets can be spatially located and associated with the settlement using actual persisted coordinates/location data. Identify missing location contracts without inventing them.
- Keep the approved manifest and Phase 02 equipment-fit review as inputs; do not repeat item-level mass/dimension review or edit local JSON.

### D. Readiness and dependency order

Classify each requirement as:
- **Verified available:** traced to a current, callable path and persisted result.
- **Present but incomplete:** code/data exists but is not connected or does not prove the required behavior.
- **Missing/blocking:** no usable path or required data is present.
- **Owner decision:** implementation depends on an unresolved scenario/design choice.
- **Deferred:** not required to establish the first functional base.

Recommend the smallest dependency-ordered work packages that make the Rake runnable. Distinguish deployment blockers from later operational-loop, API, and UI work. Reuse existing drafts where they already cover a finding; do not duplicate the existing deploy-path/robot-dispatch draft.

## Boundaries

- Read-only inspection. No code, Rake, tests, JSON, blueprints, templates, wiki, README, or task-file edits.
- Do not run the HLT Rake or claim runtime behavior was verified.
- Do not dispatch or promote implementation work.
- Do not settle the HLT flight profile, satellite release design, tank sizing, or engine architecture.
- Do not redesign Mission V2 or add fields to precursor_mission_profile_v1.json.
- Do not treat the future two-depot example as a prototype requirement.
- Do not expand the task into a complete orbital mechanics or communications-network implementation.

## Deliverable

Create a concise findings report under projects/galaxyGame/summaries/ containing:

1. A stage-by-stage execution trace with file/method references.
2. A table of verified, incomplete, missing, owner-decision, and deferred capabilities.
3. The exact prerequisites that currently prevent a truthful HLT deployment Rake run.
4. A dependency-ordered proposal for bounded implementation tasks, identifying existing drafts to reuse.
5. Explicit owner decisions and the evidence needed to resolve each.
6. A clear statement of what was not run or tested.

No repository changes beyond the findings report are authorized by this task.