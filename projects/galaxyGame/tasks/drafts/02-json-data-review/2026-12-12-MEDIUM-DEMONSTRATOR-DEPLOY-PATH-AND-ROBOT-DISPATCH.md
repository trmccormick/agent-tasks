# DRAFT: Demonstrator deploy path, robot dispatch and honest Rake

**Date:** 2026-12-12
**Priority:** MEDIUM
**Status:** DRAFT (not for dispatch until owner decisions below are made)
**Scope:** Code only. JSON data is handled separately.
**Depends on:** Owner decisions (a)-(c); `2026-12-11-MEDIUM-ROBOT-AND-CRAFT-BATTERY-UNIT-SUPPORT.md` for battery behavior.
**Related:** `2026-12-11-MEDIUM-HLT-PROTOTYPE-ID-RENAMES-CODE-TOUCHPOINTS.md`; wiki `docs/wiki/engineering/inventory_items_and_active_unit_lifecycle.md`.

## Owner decisions needed first
- (a) Canonical inventory-to-active-unit path. Proposed: `TaskExecutionEngineV2#deploy_unit_from_effect`, fixed as below.
- (b) Robot class dispatch: real STI `type` column, or `becomes(Units::Robot)` in `Game#process_units`.
- (c) Is `EscalationService` direct `Units::Robot.create!` (L358, L380) an approved exception?

## Problem (see NEEDS_REVIEW 2026-12-12 for file/line evidence)
1. The demonstrator Rake builds its engine before the settlement exists, calls a V1-only method, swallows the error and prints success.
2. V2 deploy builds units from blueprint `physical_properties`, so robots miss mobility/power/battery data.
3. Cargo metadata uses `hardware_type` in the Rake but `unit_type` in V2, and the Rake's transfer drops metadata.
4. `BaseUnit` has STI disabled; the loop only calls `BaseUnit#operate`, so robot behavior never runs.
5. V2 returns success for unknown effect actions and has no robot-task action.

## Work
1. Deploy fix: in `deploy_unit_from_effect`, take operational data from `Lookup::UnitLookupService`, create the right class for robot types, keep inventory consumption transactional, fail (do not create a minimal unit) when lookup fails.
2. Metadata contract: one key (`unit_type`) everywhere; Rake cargo uses it; settlement transfer copies metadata.
3. Robot dispatch per decision (b); add a robot tick that runs one queued task and uses battery.
4. Add a robot task effect to V2 (or have the demonstrator tick the robot explicitly).
5. Rewrite `missions_v2:demonstrator`: create body/settlement first; construct engine for that body with manifest/phases; run tasks through `execute_task`; verify state after each step; exit non-zero on failure; remove the `execute_next_task` loop.
6. Unknown effect action: fail in demonstrator/strict mode.
7. Fix or retire `HeavyLander.deploy_units` (name vs metadata match; `assign_task` arity) and `Manufacturing::UnitDeployment` per decision (a).

## Acceptance
- Rake deploys one robot from settlement inventory; inventory decreases; an active robot exists with lookup operational data and top-level `mobility_type`.
- One observable task runs (position or scan result stored, battery used).
- Rake output says success only after those checks; forced failure exits non-zero.
- Focused specs: V2 deploy (success, shortage, lookup failure), metadata transfer, robot tick via the game loop. Report only tests actually run.

## Out of scope
Global clock rewrite, Escalation redesign (follow-up), assembly-spec fixture (separate task).
