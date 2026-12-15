# DRAFT: Demonstrator deploy path, robot dispatch and honest Rake

> **Status note 2026-12-13 (Claude review): NO CHANGE.** Owner decisions (a), (b), (c) are still unanswered. Claude added decision (d), the Prototype flight profile, in NEEDS_REVIEW (2026-12-12 addendum). Code may be stale because of the Rails 8 branch.

**Date:** 2026-12-12
**Priority:** MEDIUM
**Status:** DRAFT (not for dispatch until owner decisions below are made)
**Scope:** Code only. JSON data is handled separately.
**Depends on:** Owner decisions (a)-(c); `2026-12-11-MEDIUM-ROBOT-AND-CRAFT-BATTERY-UNIT-SUPPORT.md` for battery behavior.
**Related:** `2026-12-11-MEDIUM-HLT-PROTOTYPE-ID-RENAMES-CODE-TOUCHPOINTS.md`; wiki `docs/wiki/engineering/inventory_items_and_active_unit_lifecycle.md`.

## Owner decisions needed first
- (a) Canonical inventory-to-active-unit path. **Unresolved.** Compare the existing HeavyLander, TaskExecutionEngineV2 effect, and Manufacturing::UnitDeployment paths against the HLT requirements. Do not assume the V2 effect is canonical merely because it already consumes inventory.
- (b) Robot class dispatch: real STI `type` column, or `becomes(Units::Robot)` in `Game#process_units`.
- (c) Is `EscalationService` direct `Units::Robot.create!` (L358, L380) an approved exception?

## Problem (see NEEDS_REVIEW 2026-12-12 for file/line evidence)
1. The demonstrator Rake builds its engine before the settlement exists, calls a V1-only method, swallows the error and prints success.
2. V2 deploy builds units from blueprint `physical_properties`, so robots miss mobility/power/battery data.
3. Cargo metadata uses `hardware_type` in the Rake but `unit_type` in V2, and the Rake's transfer drops metadata.
4. `BaseUnit` has STI disabled; the loop only calls `BaseUnit#operate`, so robot behavior never runs.
5. V2 returns success for unknown effect actions and has no robot-task action.

## Work
1. First reconcile the candidate deployment paths and recommend one canonical path for the HLT demonstrator. Compare transactional inventory handling, lookup/operational-data quality, correct robot class behavior, settlement/location association, caller compatibility, and testability. Do not implement or select the path until the owner approves the recommendation.
2. For the owner-approved path, take operational data from `Lookup::UnitLookupService`, create/dispatch the correct runtime class for robot types, keep inventory consumption transactional, and fail (do not create a minimal unit) when lookup fails.
3. Metadata contract: one key (`unit_type`) everywhere; cargo loading and settlement transfer preserve it.
4. Robot dispatch per decision (b); add a robot tick that runs one queued task and uses battery.
5. Add a robot task effect to V2 only if the approved execution path requires it; otherwise use the existing supported application operation.
6. Rewrite `missions_v2:demonstrator` only after the selected path and scenario setup are agreed: create body/settlement first; initialize the engine with its actual target body and mission inputs; execute supported tasks; verify persisted state after each step; exit non-zero on failure; remove the `execute_next_task` loop.
7. Unknown effect action: fail in demonstrator/strict mode.
8. Repair or retire the non-selected deployment paths only if they have live callers or create a demonstrated risk; otherwise record them as deferred.

## Acceptance
- Rake deploys one robot from settlement inventory; inventory decreases; an active robot exists with lookup operational data and top-level `mobility_type`.
- One observable task runs (position or scan result stored, battery used).
- Rake output says success only after those checks; forced failure exits non-zero.
- Focused specs: V2 deploy (success, shortage, lookup failure), metadata transfer, robot tick via the game loop. Report only tests actually run.

## Out of scope
Global clock rewrite, Escalation redesign (follow-up), assembly-spec fixture (separate task).


## Focused independent review request (before implementation)

This draft is not yet ready for implementation dispatch. The next useful agent review is narrow and read-only: compare the three existing deployment paths (HeavyLander#deploy_units, TaskExecutionEngineV2#deploy_unit_from_effect, and Manufacturing::UnitDeployment) and recommend the smallest safe canonical path for the HLT Prototype. Also assess the two robot runtime dispatch choices already listed above. Use the current source, tests, and HLT mission harness; cite exact file/method evidence. Do not repeat the broad HLT or Mission V2 audit, do not change code, and do not choose on the owner's behalf. The review should state tradeoffs and a recommendation, plus any evidence still missing. The HLT Rake's direct BaseUnit creation and metadata-dropping transfer must be considered when evaluating caller compatibility.
