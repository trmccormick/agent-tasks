# Grok work queue — HLT Prototype

**Purpose:** Keep Grok's upcoming HLT Prototype review and follow-on planning in one place without mixing it into Haiku's active Rails 8 work.

This is a planning index, not an implementation authorization. The current architecture review remains the immediate priority. Follow-on work should be drafted only when the architecture findings establish a real dependency or gap.

## Immediate Grok assignment

Start with the sibling package:
- [Bootstrap and AI Manager handoff review](../bootstrap-and-manager-handoff/README.md)
- [Read-only architecture review task](../bootstrap-and-manager-handoff/2026-12-13-HIGH-ARCHITECTURE-HLT-PROTOTYPE-BOOTSTRAP-MANAGER-HANDOFF-REVIEW.md)

The review must answer, from concrete current call paths:
1. After HLT landing and named Luna settlement initialization, how does AI Manager take operational responsibility for deploying equipment and running robots?
2. Does Manager select and dispatch deployment through TaskExecutionEngineV2, invoke another application service, or need a missing adapter?
3. What production runtime owns Manager ticks after the finite bootstrap Rake exits?
4. What is the actual robot assignment → task execution → persisted effect path?
5. What is the smallest dependency-ordered set of follow-up tasks, reusing existing drafts and avoiding repeated audits?

**Owner sequence correction:** AI Manager is expected to take operational responsibility after landing/settlement initialization. Do not assume a separate V2 deployment pass should deploy everything before Manager takes over. The mechanism is open and must be verified. The Rake is finite setup/validation only; it must exit.

## Upcoming needs to consider after the immediate review

These are candidate work areas, not a request to investigate all of them now. Grok should identify which are genuine blockers, which are already covered, and which should remain deferred.

### 1. HLT manifest and craft-fit lock

Before an implementation/bootstrap task is dispatched, reconcile the current working manifest and actual blueprint/operational-data assets:
- Verify every manifest item resolves to the intended blueprint and operational-data record.
- Keep the landing-leg identifier singular: retractable_landing_leg ×3; do not reintroduce landing_gear_system.
- Verify mass, packed dimensions, payload capacity, ports, panel/solar-wing fit, and the relationship between the hull and its fitted units.
- Keep the GCC mining/communications satellite as a separate orbital craft after release; identify the supported release composition without claiming unsupported orbital mechanics.
- Respect the separate JSON working-copy boundary. Do not edit or promote JSON/blueprints during this review.

Existing context: [HLT Prototype demonstrator mission definition](../2026-12-05-HIGH-ARCHITECTURE-HLT-PROTOTYPE-DEMONSTRATOR-MISSION-DEFINITION.md), [Phase 02 HLT data review](../../02-json-data-review/2026-12-04-MEDIUM-ARCHITECTURE-HLT-PROTOTYPE-DATA-REVIEW.md), and the parent [HLT Prototype README](../README.md).

### 2. Manager-led deployment and robot operations

Use the immediate architecture review to decide whether a genuinely new implementation task is needed for:
- inventory item → deployment → persisted active unit, including the correct runtime class and settlement/host binding;
- Manager task selection/orchestration → deployment service or V2 engine;
- robot assignment/command → task handler execution → observable persisted result;
- failure behavior that preserves inventory and does not report false completion.

Do not repeat the broad inventory-to-active-unit audit or the communications-loop audit. Reuse the existing review package and summaries linked from it. Do not unpark general AI strategy, teaching, or training work.

### 3. Luna power, storage, and initial operating capability

Keep the physical/data design questions separate from the Manager architecture. Candidate follow-ups include:
- a workable Prototype power and lunar-night keep-alive arrangement;
- the inflatable mixed-gas buffer versus single-fluid cryogenic fuel tanks;
- tank family Mk1/Mk2/Mk3, cryocooler and radiator requirements;
- power-to-heat accounting, panel/wing output, ports and compatible fits;
- gas movement from pad storage to lava-tube processing.

The owner has agreed that engineering values may be selected by agents when they are plausible, simplified, labeled as assumptions/proposals, and accompanied by sources. Do not present estimates as owner decisions or silently modify the JSON working copy.

### 4. Later HLT progression — keep outside the Prototype gate

- HLT Mk1 is the Luna build-up/precursor craft.
- Venus atmospheric harvesting belongs to HLT Mk2; Titan harvesting belongs to HLT Mk3.
- Titan is later/optional; Venus-derived CO2 supports Luna methane production.
- Do not make Venus/Titan harvesting, L1 depots, or full cycler infrastructure prerequisites for the first HLT Prototype demonstrator.

### 5. Separate workstream: RH rover family

The RH rover runtime/equipment trace is not part of the HLT Prototype robot payload. Keep it separate unless a verified dependency is demonstrated. Do not add HRV-400 or an RH rover to the Prototype manifest by assumption.

## Existing material to reuse

- [HLT bootstrap/Manager handoff package](../bootstrap-and-manager-handoff/README.md)
- [HLT mission definition](../2026-12-05-HIGH-ARCHITECTURE-HLT-PROTOTYPE-DEMONSTRATOR-MISSION-DEFINITION.md)
- [HLT operational-loop readiness](../2026-12-12-HIGH-HLT-PROTOTYPE-OPERATIONAL-LOOP-READINESS.md)
- [HLT pre-Rake deployment readiness](../2026-12-12-HIGH-HLT-PROTOTYPE-PRE-RAKE-DEPLOYMENT-READINESS.md)
- [AI Manager workstream](../../ai-manager/README.md)
- [Inventory-to-unit deployment and robot-dispatch review](../../../../summaries/2026-12-12-INVENTORY-TO-UNIT-DEPLOYMENT-PATH-AND-ROBOT-DISPATCH.md)
- [Deployment and operations synthesis](../../../../summaries/2026-12-12-SYNTHESIS-HLT-PROTOTYPE-DEPLOYMENT-AND-OPERATIONS-SEQUENCE.md)
- [Mission V2 bootstrap capability review](../../../../summaries/2026-12-13-HLT-PROTOTYPE-MISSION-V2-BOOTSTRAP-CAPABILITY-REVIEW.md)

See [drafts/README.md](drafts/README.md) for how future Grok outputs should be organized.

## Boundaries for Grok

- Read-only for the immediate review. No GalaxyGame code, Rake, tests, wiki, JSON, blueprints, manifest, or task-file edits.
- Do not edit NEEDS_REVIEW.md; provide concise proposed additions/removals for the owner/maintainer to apply.
- Do not duplicate existing audits. Cite exact paths, methods, branch and commit for source claims.
- Separate VERIFIED, REPORTED, CALCULATED, ASSUMPTION, PROPOSED, and unresolved owner decisions.
- Do not dispatch or promote implementation tasks.
- Keep this HLT work separate from Haiku's Rails 8 assignment. Haiku remains focused on Rails until explicitly released.
- No commit or push to main; no implementation authorization is implied by this planning index.
