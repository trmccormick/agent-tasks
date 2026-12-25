# Demonstrator Validation Task Set

**Status:** Draft planning only; none of these tasks is active or authorized for implementation.

This package defines several complementary ways to validate the HLT/Luna demonstrator. It deliberately separates developer Rake workflows from accelerated automated integration tests.

## Validation modes

| Mode | Purpose | Expected tool/output |
|---|---|---|
| Configuration preflight | Prove selected JSON inputs and references are internally valid before creating records | Read-only validation command/report and focused tests |
| Asset/scenario preparation | Build a repeatable starting world from the selected manifest/profile | Preparation Rake task with explicit side-effect/readiness report |
| Transit/bootstrap | Exercise craft/satellite deployment and the finite landing-to-settlement handoff | Bounded bootstrap Rake workflow plus independent persisted-state assertions |
| Game-loop exercise | Advance the real simulation in bounded increments and inspect observable behavior | Separate game-loop Rake task/report |
| Accelerated integration verification | Quickly verify service/domain contracts, failure paths, and persisted effects | Maintained RSpec integration coverage; no long simulation |
| Scenario variation/comparison | Run the same validation against selected approved profiles or controlled starting variants | Repeatable run matrix and comparable reports |

These are different test purposes, not six commands that must all be implemented. Inspect current repository conventions and reuse existing coverage before creating new executables. A task may recommend consolidating with an existing Rake task or updating an existing integration test.

## Shared V2 task-library intent

`missions/tasks_v2` is intended as a reusable, world-agnostic task library for **both players and the AI Manager**. The task definitions describe operations, requirements, inputs, and effects; they do not belong exclusively to the Manager and must not embed a particular world or caller. Player-initiated and Manager-initiated work should use the same supported task semantics and authoritative effects, while their decision and authorization paths remain distinct.

The HLT demonstrator's immediate acceptance target is one AI Manager-owned post-handoff operation. That narrow target does not redefine the reusable task library or imply that player execution is out of scope for the overall V2 architecture. Where current player-facing pathways are not yet implemented or connected, record that as a distinct integration gap rather than changing the library's intended audience.

## Owner boundaries

- Bootstrap initializes the selected scenario and proves the landed settlement/cargo handoff, then exits.
- After handoff, AI Manager owns asset deployment decisions, work assignments, robot/equipment operations, construction, production, logistics, and trade.
- A game-loop Rake may advance the real runtime and observe Manager behavior. It must not make Manager decisions or perform Manager-owned work itself.
- Integration tests are accelerated verification of application behavior, not wrappers around Rake output.
- Do not build the complete Luna settlement as part of this demonstrator. Optional pad/short-road work remains stretch scope; SMR-500 survey/mapping is site validation, not lava-tube construction.
- Keep the satellite-mediated report/decision/command loop distinct from local post-landing operations where applicable; do not assume remote control is instantaneous.

## Suggested dependency order

1. Configuration preflight.
2. Asset/scenario preparation and repeatability.
3. Finite transit/bootstrap and handoff.
4. Accelerated integration coverage for one Manager-owned operation.
5. Bounded game-loop exercise.
6. Scenario variation/comparison after the baseline path is stable.

Each task is intentionally narrow and should be reviewed independently. Do not put more than one task in `tasks/active/`; leave all items in drafts until explicitly promoted.

## Shared acceptance principles

- Use current JSON manifests/profiles/task definitions and current application interfaces.
- Validate the shared task capability independently of its caller; where supported, verify both player-initiated and AI Manager-initiated paths reach the same task semantics and persisted effects.
- Do not invent missing blueprint IDs, asset capabilities, runtime paths, or expected effects.
- Verify persisted records and before/after effects, not just logs, counters, or exit status.
- Fail clearly on missing prerequisites; a required failure must never produce a success/completion report.
- Make setup/reset behavior explicit; prove no duplicate cargo transfers, seed funding, charges, or operational outputs on rerun.
- Use existing RSpec factories/helpers and service contracts where they fit.
- Keep each task independently testable with explicit scope, exclusions, commands, and stop conditions.
