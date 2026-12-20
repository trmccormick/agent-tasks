# Suggested Dispatch Sequence

**Status:** Owner-controlled planning record — not an autonomous dispatch queue  
**Last reconciled:** 2026-12-20

This document records the current owner-directed development progression. It does not authorize task promotion, dispatch, or implementation. The owner chooses the next piece of work according to the needs of the deployment sequence.

## Controlling rules

1. **Owner selects the work.** Agents must not choose the next draft, start another workstream, create follow-on tasks, or broaden scope merely because they have availability or discover a possible improvement.
2. **Availability is not authorization.** Agent availability may change assignment or timing only when the owner explicitly directs it. If the owner redirects work to another bounded piece to use an available agent, record that as a deliberate scheduling override.
3. **No automatic parallelism.** Independent work may overlap only when the owner has selected/authorized both pieces, dependencies permit it, and they do not conflict over files, decisions, or runtime paths. Do not overload agents.
4. **Findings are not automatically tasks.** Record incidental gaps in the selected task's handoff or `projects/galaxyGame/NEEDS_REVIEW.md`. Create or promote a draft only when the capability is needed by the deployment sequence and the owner selects it.
5. **Drafts and folders do not create priority.** A task's presence, readiness, phase number, or location does not make it next. Folder numbering is organizational, not a global execution schedule.
6. **Preserve hard dependencies.** Do not bypass required specifications, blueprints, operational data, manifest references, or fit checks to reach an integration test.
7. **The wiki is design authority.** This document summarizes work order only; technical intent and decisions remain in the GalaxyGame wiki.

## Current owner-directed progression

1. **Rails 8.1 compatibility — active priority.** The Atmosphere dust fix has landed on `upgrade/rails-8.2` (galaxyGame `69b5e08` and `a5e511e`; focused specs 93 examples, 0 failures in Tracy's run). Its task file `2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md` is still in `tasks/active/` with closeout evidence recorded; one open point is that the tagged-YAML `permitted_classes` list is an unverified guess. The next decision is the AccessPoint conversion status (`tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md`). Execute one code task at a time. The branch is named `upgrade/rails-8.2`, but the work claims Rails 8.1 compatibility only.
2. **JSON equipment data (owner-selected, data only).** As of 2026-12-19 the radiator module correction, the Prototype power chain (data, hull blueprint, manifest v2.8), the Mk2 satellite miner rework and the early satellite and station wiki wording are done. Remaining items are in the `NEEDS_REVIEW.md` addendum dated 2026-12-19. This is not a structure/settlement capacity engine.
3. **HLT Prototype required blueprints, operational data and manifest.** Proceed only after the relevant data is locked. The Phase 03 Rake is the integrated validation of the prototype mission and runs only when the required equipment data is complete and reviewed, the manifest references the finalized item identifiers, the mass, packed dimensions, payload, cargo envelope and port fit inputs exist, and the mission profile has been reconciled with current code and wiki intent. **The prototype Rake does not require the AI Manager.**
4. **StarSim system generation and system data.** Work after Rails is calmer; thin old review tasks first. SPEC-04 is closed (`tasks/completed/2026-12/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md`) and is not the HLT blocker.
5. **EngineV2 / missions_v2 Rake honesty.** Pursue after Rails 8.1 and the required HLT data are in place.
6. **AI Manager and settlement power/thermal capacity roll-up.** Deferred. The AI Manager becomes relevant when the deployment sequence needs autonomous option selection, scoring or management of flexible buildout options; do not pull it forward because it is available.

After the prototype test, the owner selects the next deployment capability explicitly. Do not assume that every draft folder must run in numeric order.

### Hold notice (Nov 27)

The Nov 27 power-thermal capacity research and structure/settlement aggregation tasks remain on hold. Unit/craft JSON work does not authorize those research tasks.

## Later work retained without dispatch priority

Other StarSim, TerraSim, survey, Luna/Sol, Venus, Titan, depot, shipyard, cycler, wormhole, UI, economy, and system-expansion ideas may remain documented in their workstream folders. Their presence preserves useful work; it does not make them current, dispatchable, or next. Reassess them only when the owner selects the capability based on deployment needs and current evidence.

## Update procedure

After an owner-selected task or deliberate scheduling override:

1. Record the task result and any blockers in its handoff/status.
2. Update the relevant workstream README only when the selected work's status or dependency changes.
3. Update this sequence only when the owner changes the cross-workstream order or a verified result changes a hard dependency.
4. Record incidental conflicts and unresolved questions in the existing `projects/galaxyGame/NEEDS_REVIEW.md`; do not create another review log.
5. Keep task lifecycle and approval gates intact. This document never substitutes for owner approval or dispatch.

