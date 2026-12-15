# Suggested Dispatch Sequence

**Status:** Owner-controlled planning record — not an autonomous dispatch queue  
**Last reconciled:** 2026-12-14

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

### 1. HLT Prototype deployment and operations — active priority

The owner-directed active priority is the HLT Prototype deployment/operations path. Continue the selected mission, profile, equipment, blueprint, operational-data, and manifest work needed to make the prototype deployable. This is the current priority; it does not mean the prototype Rake is ready to run.

SPEC-04 review and task closeout are complete. The live task is recorded at `projects/galaxyGame/tasks/completed/2026-12/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md`. It is not the current HLT blocker. Any requested Claude final review is a separate optional closeout, not a gate on HLT deployment. Further StarSim work remains owner-selected and must not be inferred from this sequence.

### 2. Complete the required equipment blueprints and data

The prototype requires real, usable equipment blueprints and operational data before its Rake test can be meaningful.

- The already-running Grok/Qwen equipment naming pass may finish; do not overlap its active edits.
- Complete only the blueprints and operational data required by the next deployment and prototype payload.
- Reconcile manifest identifiers and mission references after the relevant naming decisions and blueprint definitions are settled.
- Do not start every item in the Phase 02 README or treat the full JSON review list as an automatically parallel work queue. The owner selects the next required item.

### 3. Run the HLT Prototype Rake only after the hardware and mission gates

The Phase 03 Rake is the directed integrated validation of the prototype mission. It is not asserted ready by this planning update. Its entry conditions remain:

- required equipment blueprints and operational data are complete and reviewed;
- the manifest references the finalized item identifiers;
- required mass, packed dimensions, payload capacity, cargo envelope, and mounting/port fit inputs are available to the extent needed to define the test;
- the mission profile and existing execution path have been reconciled against current code and wiki intent.

The Rake must exercise real persisted game entities and report verified effects and gaps. It must not mock missing hardware or report success for unexecuted operations.

**The prototype Rake does not require the AI Manager.** Do not implement AI Manager work as a prerequisite for this test.

### 4. Defer AI Manager until deployment needs it

AI Manager implementation becomes relevant when the deployment sequence requires autonomous option selection, scoring, or management of flexible buildout options. It is later than the directed prototype Rake and must not be pulled forward merely because it is an attractive or available workstream.

### 5. Owner selects the next deployment capability

After the prototype test, use its verified findings and the Luna/Sol deployment requirements to decide what capability is needed next. The owner selects that work explicitly. Do not assume that Phase 04, Phase 05, or every draft folder must be executed in numeric order.

## Later work retained without dispatch priority

Other StarSim, TerraSim, survey, Luna/Sol, Venus, Titan, depot, shipyard, cycler, wormhole, UI, economy, and system-expansion ideas may remain documented in their workstream folders. Their presence preserves useful work; it does not make them current, dispatchable, or next. Reassess them only when the owner selects the capability based on deployment needs and current evidence.

## Update procedure

After an owner-selected task or deliberate scheduling override:

1. Record the task result and any blockers in its handoff/status.
2. Update the relevant workstream README only when the selected work's status or dependency changes.
3. Update this sequence only when the owner changes the cross-workstream order or a verified result changes a hard dependency.
4. Record incidental conflicts and unresolved questions in the existing `projects/galaxyGame/NEEDS_REVIEW.md`; do not create another review log.
5. Keep task lifecycle and approval gates intact. This document never substitutes for owner approval or dispatch.

