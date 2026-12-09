# Suggested Dispatch Sequence

**Status:** Planning recommendation only — not an approved dispatch queue  
**Last reconciled:** 2026-12-09

This file is the cross-workstream view of the work that is suggested for dispatch next. It is deliberately separate from the draft task folders and their READMEs.

- **Task reconciliation** determines which work remains useful and should be retained, rewritten, or created as a draft. This applies to prototype work and to later GalaxyGame capabilities alike.
- **Dispatch planning** recommends when to assign already-drafted work, based on dependencies, current activity, risk, and priority.
- A task does not need to affect the HLT Prototype to remain a valid task or to be represented in the backlog.
- This sequence is a recommendation for owner review. A task or folder being listed here does not authorize promotion, implementation, or dispatch.
- Phase folders are workstream/feature organization, not a claim that all work is serial. Independent tasks may proceed in parallel when they do not conflict over shared files, decisions, or runtime paths.

## Dispatch principles

1. Avoid overlapping an agent with active work on the same files or generator/runtime paths. Reconcile the latest handoff and working-copy state before assigning a task.
2. Keep StarSim stabilization and JSON/material work independent where their dependencies permit. Coordinate at the material-data/provider integration boundary; do not make unrelated StarSim work wait for JSON work.
3. Use owner-review gates where the task READMEs identify them. Do not silently treat a draft or agent-produced artifact as approved.
4. Derive implementation/fix tasks from verified findings. Investigation tasks do not authorize fixes or documentation changes unless their scope explicitly says so.
5. Keep prototype readiness as a downstream integration objective, not the filter for whether other useful work is retained.
6. Update this file as task reconciliation, owner decisions, and agent results change the recommended order. Do not copy detailed technical intent out of the wiki into this sequence.

## Suggested near-term sequence

### 0. Reconcile active work and owner-review gates

Before assigning overlapping work:

- Confirm the current StarSim implementation/stabilization handoff and identify which generator paths are actively being changed. Do not dispatch a duplicate or conflicting StarSim task.
- Complete the human review/readiness decision for **SPEC-04 — hybrid seed preservation** before promoting or dispatching it.
- Establish the actual current local JSON working-copy state for Phase 02. In particular, confirm which Claude-produced computer/radiator artifacts are available for review; the JSON directory is gitignored and cannot be verified from this task repository.
- Keep the existing owner approval boundary: no Qwen/local-agent handoff for reviewed JSON changes until Tracy has reviewed and approved the relevant diff/status.

These are coordination and approval gates, not a new implementation phase.

### 1. Run the two foundation workstreams in parallel

#### Lane A — StarSim stabilization

Follow `01-starsim-stabilization/README.md`:

1. **SPEC-04 — hybrid seed preservation:** after the human-review gate, dispatch the tests-only contract task.
2. **Hydrosphere composition-generation audit:** reassess procedural, hybrid/seed-completion, and accretion paths against current source and the completed schema-consistency findings.
3. **Hydrosphere `state_distribution` contract audit:** verify readers, data shape, units, and semantic meaning. Keep this investigation-only until evidence and owner decisions justify a change.
4. **Evidence-derived generator corrections:** create bounded fix tasks only for confirmed defects affecting the current playable generation path. Do not turn historical concerns into a broad refactor.
5. **Astronomy provider integration:** after necessary generator corrections, verify the existing SIMBAD/NASA Exoplanet Archive clients against live provider behavior and actual StarSim consumers. Include compatibility with the material files/conventions from Lane B.

Items 2 and 3 may be investigated in parallel only if they do not conflict over the same files or unresolved semantic decisions. Otherwise sequence them to avoid competing conclusions. Generator corrections follow the relevant findings. Provider/consumer integration follows the required generator work and coordinates with Lane B.

The small-body population/materialization audit remains deferred; it is valid future work, but not part of this stabilization dispatch sequence.

#### Lane B — JSON materials and active-unit blueprint build

Follow `02-json-data-review/README.md` and inspect the actual local working copy:

1. **Review corrected advanced-computer operational data** against the adopted v1.4 template and confirm the reported 35 kW heat value and meaning.
2. **Review the Mk1 radiator-panel blueprint and operational data** together, using the confirmed computer heat requirement, material ID, BOM mass, and pricing conventions.
3. **Complete the advanced-computer unit blueprint** after its operational-data record is approved.
4. **Review and correct existing mining-unit data**, preserving current units and IDs unless evidence demonstrates a conflict.
5. **Review solar and thruster mounting-frame definitions** and references; assess proposed IDs without applying unapproved renames.
6. **Complete the focused shared materials/equipment/build-data review** needed to reconcile common conventions and runtime paths without repeating asset-specific audits.
7. **Review the HLT Prototype equipment manifest and craft fit**, including item mass, packed dimensions, payload/cargo envelope, mounting/port fit, and the separately approved landing-leg hardware.
8. **Integrate the small Mk1 GCC-mining/communications satellite data and fits** using the approved computer, radiator, mining-unit, mounting-frame, power, communications, and platform definitions.

Respect the dependencies in the Phase 02 README: radiator review follows the computer heat review; the computer blueprint follows approval of its operational data; mining-unit and mounting-frame findings feed satellite integration. Independent asset reviews may overlap if they do not edit the same records or depend on the same unresolved convention. Do not treat the proposed operational-data v1.5 template as adopted until its code support and compatibility are verified.

### 2. Prepare and validate the HLT Prototype integration work

This is the next milestone after the two foundation workstreams have supplied the required inputs. Follow `03-hlt-prototype-launch/README.md`:

1. Review the **backend-readiness** package and reconfirm each remote finding against the actual local checkout and mission definitions. Derive bounded implementation drafts only from confirmed gaps.
2. Complete the **demonstrator mission-definition** task using the approved Phase 02 manifest/fit results and current wiki/code.
3. Resolve the required backend readiness work. Mining and robot corrections may be parallel where their interfaces permit; landing/settlement integration and final readiness depend on the relevant interfaces being reconciled.
4. Run the integrated Rake mission harness only when its required capabilities and test entry points are ready. It must create/use real persisted game entities and verify observable persisted effects; a report or successful handler return alone is not a pass.

The prototype remains a bounded demonstrator. Do not pull operational HLT Mk1/Luna precursor missions, PSR mining, depot construction, Venus Mk2, or Titan Mk3 work into this milestone.

## Later work — retain in the backlog, do not lose it

These are valid workstreams and task candidates even though they are not prerequisites for the initial HLT Prototype. Their order should be revisited when the corresponding capability is prioritized and after current code/data/wiki state is rechecked.

- **TerraSim:** the current drafts in `terrasim/` cover runtime entrypoints/time contract and biome/terrain dataflow; reference-world calibration/process evaluation is deferred. These are independent from the HLT Prototype unless a concrete dependency is demonstrated. Dispatch the bounded runtime contract work before any dependent scheduling or elapsed-time corrections; sequence biome/terrain work according to its actual consumers; keep calibration as later evidence-based work.
- **Further StarSim world-building:** retain the deferred small-body population/materialization audit and future terrain, geosphere, atmosphere, magnetosphere, hydrosphere, biosphere, biodiversity, and naming-system options where reconciliation shows a real gap or worthwhile future capability. Rewritten tasks must follow current wiki intent and verified source, not revive stale historical plans unchanged.
- **System expansion and survey foundation:** keep the future survey/body-characterization and optional shared astronomy/planetary-science package work in its existing workstream. It is downstream of current StarSim stabilization and should be dispatched when its dependencies and priority are established.
- **Luna/Sol infrastructure and later expansion:** use the Phase 04 and Phase 05 workstream plans when those capabilities are prioritized. Their detailed mission/capability dependencies belong in their own planning documents, not in this cross-workstream sequence.
- **Gameplay, economy, and UI:** retain useful recovered requirements and bounded future tasks in their appropriate workstreams. Do not promote them merely because they appear in the draft inventory.

## Update procedure

After each meaningful reconciliation or completed dispatch:

1. Record the outcome in the task's own status/handoff and the relevant workstream README.
2. Reassess dependencies and parallelism; move completed, blocked, or superseded items out of the suggested next-up position.
3. Add newly recovered worthwhile work to the appropriate draft/workstream even if it is not prototype-related.
4. Update this file only for cross-workstream ordering, priority, or dependency changes.
5. Keep the single project review log at `projects/galaxyGame/NEEDS_REVIEW.md`; do not create another review log here.

This document is a living recommendation, not a substitute for task acceptance, owner approval, or the detailed phase/task instructions.
