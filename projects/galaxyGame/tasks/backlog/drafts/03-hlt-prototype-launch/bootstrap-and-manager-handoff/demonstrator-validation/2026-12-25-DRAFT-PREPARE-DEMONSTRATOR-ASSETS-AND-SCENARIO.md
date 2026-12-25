# Prepare Demonstrator Assets and Scenario

**Status:** Draft — planning/review only  
**Priority:** After profile/manifest preflight  
**Objective:** Define and validate a developer-facing Rake workflow that prepares a repeatable HLT demonstrator starting scenario from approved JSON inputs.

## Scope

Inspect current Rake conventions, factories, domain services, and the approved manifest/profile. Implement or refine one narrowly scoped preparation workflow that creates/configures only the starting scenario records required by the demonstrator, such as the appropriate organizations/accounts, craft/payload, asset records, inventory, and location context where those are genuinely prerequisites.

The command must report:
- which profile and manifest were used;
- which records/assets were created versus reused;
- what inventory/cargo is present and where;
- readiness gaps and failed prerequisites;
- the exact persistent side effects and any reset/rebuild option.

Use supported application paths. Make destructive reset behavior explicit and opt-in; do not silently wipe unrelated data.

## Exclusions

- No craft transit/landing sequence unless the existing preparation convention requires a distinct setup prerequisite.
- No Manager work assignment or deployment decision.
- No robot operation, construction, production, or trade.
- No game-loop advancement.
- No use of integration tests as the Rake implementation.

## Verification

- Focused RSpec tests for preparation service/domain behavior, including existing versus missing records.
- A bounded Rake smoke run in an isolated test/development context.
- Inspect persisted records and inventory before/after; do not accept console output alone.
- Prove rerunning preparation is safe or document and test the explicit reset requirement.

## Acceptance criteria

- Preparation is deterministic from the selected current JSON inputs.
- Missing prerequisites fail visibly; no rescue-to-zero or success-on-warning behavior.
- No duplicate organization, craft, asset, inventory transfer, or funding records on safe rerun.
- Report accurately distinguishes prepared state from later bootstrap/Manager work.
- The command has one clear preparation purpose and bounded side effects.

## Stop conditions

Stop if the correct scenario data, supported factories/services, reset boundary, or economic-account policy is unresolved. Do not invent seed funding or currency assumptions.
