# Suggested Dispatch Sequence

**Status:** Owner-controlled planning record — not an autonomous dispatch queue  
**Last reconciled:** 2026-12-25

This document records the owner-directed development progression toward a functioning Earth–Luna settlement operated by the AI Manager, with Mars expansion after that milestone. The HLT Prototype is a limited validation step, not the complete settlement. This document does not authorize task promotion, dispatch, or implementation; the owner selects each piece of work according to deployment dependencies.

## Controlling rules

1. **Owner selects the work.** Agents must not choose the next draft, start another workstream, create follow-on tasks, or broaden scope merely because they have availability or discover a possible improvement.
2. **Availability is not authorization.** Agent availability may change assignment or timing only when the owner explicitly directs it. If the owner redirects work to another bounded piece to use an available agent, record that as a deliberate scheduling override.
3. **No automatic parallelism.** Independent work may overlap only when the owner has selected/authorized both pieces, dependencies permit it, and they do not conflict over files, decisions, or runtime paths. Do not overload agents.
4. **Findings are not automatically tasks.** Record incidental gaps in the selected task's handoff or `projects/galaxyGame/NEEDS_REVIEW.md`. Create or promote a draft only when the capability is needed by the deployment sequence and the owner selects it.
5. **Drafts and folders do not create priority.** A task's presence, readiness, phase number, or location does not make it next. Folder numbering is organizational, not a global execution schedule.
6. **Preserve hard dependencies.** Do not bypass required specifications, blueprints, operational data, manifest references, or fit checks to reach an integration test.
7. **The wiki is design authority.** This document summarizes work order only; technical intent and decisions remain in the GalaxyGame wiki.

## Current owner-directed progression

1. **Rails 8.1 compatibility — active priority.** The Atmosphere dust fix has landed on `upgrade/rails-8.2` (galaxyGame `69b5e08` and `a5e511e`; focused specs 93 examples, 0 failures in Tracy's run). Its task file is closed at `tasks/completed/2026-12/2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md`, with gaps recorded as follow-ups in `NEEDS_REVIEW.md` (including that the tagged-YAML `permitted_classes` list is an unverified guess). The next selected task is the focused, read-only AccessPoint Rails compatibility investigation (`tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md`). Its scope is limited to the Rails 8.1.4.1 enum type-inference/load failure and a narrow remediation recommendation; it does not settle AccessPoint domain lifecycle. Execute one code task at a time. The branch is named `upgrade/rails-8.2`, but the work claims Rails 8.1 compatibility only. A separate AccessPoint/lava-tube lifecycle architecture draft is grouped under `04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/` and is held for later Git-aware review with Claude when available; it is not the next dispatch.
2. **JSON equipment data (owner-selected, data only).** As of 2026-12-19 the radiator module correction, the Prototype power chain (data, hull blueprint, manifest v2.8), the Mk2 satellite miner rework and the early satellite and station wiki wording are done. Remaining items are in the `NEEDS_REVIEW.md` addendum dated 2026-12-19. This is not a structure/settlement capacity engine.
3. **HLT Prototype required blueprints, operational data and manifest.** Proceed only after the relevant data is locked. The Phase 03 Rake is the integrated validation of the prototype mission and runs only when the required equipment data is complete and reviewed, the manifest references the finalized item identifiers, the mass, packed dimensions, payload, cargo envelope and port fit inputs exist, and the mission profile has been reconciled with current code and wiki intent. **The prototype Rake does not require the AI Manager.**
4. **EngineV2 execution integrity and V2 mission loading.** This is ahead of StarSim. Start with the independent unknown-effect failure correction, which prevents unsupported actions from being reported as successful. Then resolve the owner-approved profile/mission-plan contract and proceed through the separately scoped profile/plan, ordered-phase, and phase-task-reference loaders. Keep task-parameter substitution conditional on actual mission data, and aggregate results separate from loading. Do not treat the unfinished V2 profile/plan contract as approved or dispatch its loader prematurely. The finite HLT bootstrap/Rake remains a separate demonstrator concern and must not absorb generic engine or Manager responsibilities.
5. **AI Manager — staged deployment capability.** This follows a reliable EngineV2 execution path and authoritative, persisted domain outcomes. Begin with one bounded Manager-owned operation and prove its persisted result; then build the limited robotic-precursor deployment/construction responsibilities incrementally (including RH-100/RS-100 lava-tube floor preparation before inflatable habitats). The First Human Mission expands Manager responsibility to ongoing lava-tube buildout, resource harvesting/processing, manufacturing, logistics, and Earth imports/exports. Do not let bootstrap Rake perform Manager-owned work. Defer broad strategic autonomy, teaching, acquisition escalation, multi-settlement coordination, and settlement-economy integration until concrete operational needs justify them. The separate settlement power/thermal capacity roll-up remains deferred until the selected deployment capability requires it.
6. **StarSim system generation and system data.** This follows the EngineV2 and AI Manager milestones above. SPEC-04 is closed (`tasks/completed/2026-12/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md`); retain its workstream without letting it displace the current execution/operations priorities.

After the prototype test, the owner selects the next deployment capability explicitly. Do not assume that every draft folder must run in numeric order.

### Hold notice (Nov 27)

The Nov 27 power-thermal capacity research and structure/settlement aggregation tasks remain on hold. Unit/craft JSON work does not authorize those research tasks.

## Luna simulation test path

### Luna deployment sequence — two robotic precursors before crew

The HLT Prototype is a separate Phase 03 prototype-launch/validation effort; it is not one of the Luna precursor missions and does not replace them. The intended operational sequence remains **Precursor Landing 1 → Precursor Landing 2 → First Human Mission**. Precursor Landing 1 establishes the early robotic landing and initial ISRU/tank-farm infrastructure; TEU/PVE processing may yield some water, but this is not PSR ice mining. Precursor Landing 2 expands/prepares the habitat and supporting extraction infrastructure and makes the initial occupied habitat safe. The First Human Mission then brings the crew and begins scalable PSR polar-ice mining, commissioning the extraction, power, processing, storage, and safety systems while robotic settlement construction continues. Do not collapse these into a single HLT/bootstrap mission or move scalable PSR mining into either precursor.

**Staged AI Manager responsibility (owner direction, 2026-12-25):** During the robotic precursors, the Manager performs limited, mission-planned deployment and construction assignments. The lava-tube floor sequence is depleted-regolith supply → RH-100 spreading/leveling → RS-100 sintering → floor completion → inflatable habitat setup. Landing-pad, tank-farm-pad, and access-road preparation are also early robotic work; the tank-farm pad precedes inflatable tanks. Resolve the exact allocation and dependencies between the two precursors from the current profiles/manifests rather than assuming phase ownership. At First Human Mission, Manager responsibility expands to the continuing settlement loop, including lava-tube buildout, PSR mining, harvesting, processing, production, logistics, and imports/exports.
 (owner-directed planning, reconciled 2026-12-25)

This remains a dependency map, not an automatic dispatch queue. The target is a functioning Earth–Luna settlement with AI Manager-directed operations; the HLT Prototype validates a deliberately limited slice of the deployment path. Its entry gate remains the one in `drafts/03-hlt-prototype-launch/README.md`: required equipment blueprints and operational data complete and reviewed with finalized identifiers; manifest references those identifiers; fit inputs are available; mission/profile/plan references agree with current code and wiki; and the required backend paths are proven.

Keep the three mission-data areas distinct: `missions/` contains original mission files across the game; `missions/tasks_v2/` is the reusable, world-agnostic JSON task library (not Luna-only) intended for player and AI Manager use; `missions_v2/` contains prepared updated missions and is currently Luna-focused. The initial extraction work may be Luna-originated without limiting the reusable library's intended scope. `missions_v2/tasks`, where present, is mission-facing rollout/tuning/configuration, not a replacement for the shared library.

### Two laptops

- **2014 MacBook (this one):** JSON data and templates (with the Claude web agent as its pair) and the stale review-folder task work. The JSON data folder is gitignored and is not in git.
- **2018 laptop:** code work (the Rails upgrade and backend readiness).
- **Copy rule (owner, 2026-12-20):** new JSON stays on the 2014 laptop and is copied to the 2018 laptop when needed. The owner's assumption, not yet verified, is that new JSON may not work until the code is updated, so copy a set only when the code that reads it is ready.

### Order

| Step | Thread | What | Status |
|---|---|---|---|
| 1 | Owner decisions | HLT flight and start condition, and what the finite bootstrap Rake may seed versus represent; satellite delivery and release; the inventory-to-active-unit deploy path; robot dispatch. **Satellite decided (owner, 2026-12-20):** the HLT launches the Mk1 GCC satellite and releases it in orbit around Luna on arrival; one satellite carries both GCC mining and the surface-to-Earth data link; contact with Earth is modeled as windows. The other items are still open. | Satellite decided; the rest open, and each blocks the Rake design |
| 2 | JSON (2014) | Clean `missions_v2/profiles/hlt_prototype_demonstration_profile_v2.json`: stale `payload_capacity_kg` 800 against the 50 t hull, `craft_id`, the no-power-grid wording, and the satellite release (lunar orbit on arrival, from step 1; the profile still says Earth orbit, days 0 to 30). Needs `mission_plans/hlt_prototype_mission_plan_v2.json`, not yet reviewed. | Open |
| 3 | JSON (2014) | Mission tasks to deploy the small fission unit and radiator (the `missions_v2` phase files, not yet reviewed); SMR-500 data to finish the robot power check. | Open |
| 4 | JSON (2014) | Small id blockers: charging port id (spelled three ways), `craft_solar_wing_mk1` in the hull's compatible units, hub Mk1 versus Mk2. | Open |
| 5 | Code (2018) | Rails 8.1 compatibility: AccessPoint conversion decision, then the remaining compatibility tasks, one at a time. Atmosphere dust has landed. | Active |
| 6 | Code (2018) | Backend readiness (`03-hlt-prototype-launch/backend-readiness/README.md`): A mining and B robot deployment may run in parallel; C landing, settlement and deployed-entity integration after their interfaces are reconciled. | Needs step 1 |
| 7 | Code (2018) | Verify the Manager-to-deployment path and the runtime that owns Manager ticks after the Rake exits. | Needs steps 1 and 6 |
| 8 | Both | Build the finite bootstrap Rake; then verify Manager-directed deployment and one observable robot operation; then the satellite report, decision, command and result loop. The Rake reports BLOCKED, not PASS, where a capability is missing. | Last |

**Planned later (owner, 2026-12-20):** a relay at L1 is needed before the L1 stations are built, because the future stations can then act as the relay. Not part of the first test; a continuous-contact L1 or L2 option can be tested as a separate run.

Steps 2 to 5 can run in parallel with one another. Step 1 is the long pole because only the owner can settle it.

### AccessPoint and lava-tube architecture (deferred)

The focused Rails compatibility investigation above comes first. Separately, the Luna workstream now contains a read-only architecture draft covering the two AccessPoint models, natural openings, engineered entrances, sealing, airlocks, construction-job lifecycle, operational-data consumers, and AI Manager reachability. It is held for later Git-aware review with Claude when available. Do not dispatch it concurrently with the focused Rails investigation, and do not authorize lava-tube entrance/sealing/airlock implementation until the architecture findings and Tracy's open decisions have been reviewed.

**Not on this path:** the review-folder stale tasks (paused, the prior agent is unavailable) and the Nov 27 held research tasks.

## Later work retained without dispatch priority

Other StarSim, TerraSim, survey, Luna/Sol, Venus, Titan, depot, shipyard, cycler, wormhole, UI, economy, and system-expansion ideas may remain documented in their workstream folders. Their presence preserves useful work; it does not make them current, dispatchable, or next. Reassess them only when the owner selects the capability based on deployment needs and current evidence.

## Update procedure

After an owner-selected task or deliberate scheduling override:

1. Record the task result and any blockers in its handoff/status.
2. Update the relevant workstream README only when the selected work's status or dependency changes.
3. Update this sequence only when the owner changes the cross-workstream order or a verified result changes a hard dependency.
4. Record incidental conflicts and unresolved questions in the existing `projects/galaxyGame/NEEDS_REVIEW.md`; do not create another review log.
5. Keep task lifecycle and approval gates intact. This document never substitutes for owner approval or dispatch.

## Owner clarification — in-game concurrency versus development scheduling (2026-12-27)

The owner-confirmed Luna build is mostly fixed and should be treated as the baseline for the Luna planning workstreams. P1 includes the tank farm, full power grid, ISRU, large-scale boom-mounted construction printer (formerly the shell printer), and second fission unit. P2 includes lava-tube settlement setup and the third fission unit. The First Human Mission brings the crew and starts PSR ice mining; that mining equipment belongs with the human-rated mission. The main 3D printer produces I-beams for solar-array support structures and regolith-derived panels primarily for lava-tube construction. Its P1/P2 allocation, together with the additional solar farm, remains open pending the active power audit; do not duplicate that audit or assume its result.

**Important distinction:** the in-game mission/operations model permits multiple plans and programs to advance concurrently when their dependencies, resources, equipment, and operational constraints permit. The owner-controlled development schedule in this repository remains separately selected and authorized; this clarification does not authorize agents to dispatch multiple development tasks or parallelize themselves. The L1 Depot → identical near-LEO Depot → L1 shipyards order is a strategic infrastructure milestone order, not a global serial queue for all Luna expansion or resource programs.

Luna continues expanding after the initial build through additional habitats, industry, mining, power, manufacturing, transport, and resource extraction. This ongoing expansion can overlap with PSR mining, Venus CO₂ harvesting and methane production, lunar material exports, and orbital infrastructure as dependencies permit. The current development priority list above is not changed by this architecture clarification; update it only when the owner selects work or verified evidence changes a development dependency.
