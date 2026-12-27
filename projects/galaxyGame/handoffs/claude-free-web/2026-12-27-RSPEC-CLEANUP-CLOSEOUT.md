# Web Session Closeout: galaxyGame RSpec cleanup, 2026-12-27

**Agent:** claude-free-web (coordinator)

## Task

No task file: paired session with Tracy and Qwen. Finish the remaining RSpec failures on `fix/factory-before-build` before new work.

## What was done

- Cleared the 12 failures the session started with: logistics transfers (direct contract only), StarSim keys and seed identifiers, transit window guard, atmosphere percentages (with a new spec), unit lookup, I-beam production, Luna I-beam and water gate.
- Added a test database guard: explicit test `url` in `database.yml` and an abort in `spec/rails_helper.rb` for database names not ending in `_test`.
- Workflow: added `DIRECT_SESSION_READONLY_TEMPLATE.md`; direct sessions read a handoff only when one is named; "one prompt, one area" added to the direct session template.

## Evidence

REPORTED from Tracy's pasted output: last full run 5065 examples, 1 failure, 55 pending. Targeted runs passed for each fix.

## Commits

galaxyGame, `fix/factory-before-build`, head `c76a992e` (pushed): includes `d03fade4`, `1ce8faaf`, `431a8768`, `1550e11f`, `97e91708`, `8b085278`, `e1697b15`, `53c0ef85`, `c76a992e`.

agent-tasks, `main`: `50b8d37e`, `5d133a36`, `57839548`, `4e1481e1`, `37eb3c93`.

## Status

One failure remains. Not merged.

`spec/services/construction/orbital_shipyard_service_spec.rb:129` ("distributes materials across projects"): expected 1000, got 400. It was not in the earlier full runs' failure lists, so it may be intermittent (not confirmed). Not investigated.

## Next action

1. Run that spec file on its own. If it passes, check order and leftover data; if it fails, trace why only 400 is delivered.
2. Record the follow-ups below in `projects/galaxyGame/NEEDS_REVIEW.md`, checking the existing entries first.
3. Merge `fix/factory-before-build` into `develop`, then `develop` into `fix/missions-v2-phase-ref-and-v2-suffix`. A trial merge of the two feature branches showed one conflict, the `schema.rb` version line: keep `2026_12_26_222355`. Run the full suite after.

## Follow-ups (not yet in NEEDS_REVIEW)

- `calculate_maintenance_drain` unpacks its hash wrongly; a settlement with a solar panel raised `TypeError` in a spec run. Take first.
- Dynamic transit math looks wrong (averaged radii; delta-v divided by 1000 twice). Currently bypassed by the fallback.
- Insurer settings have no storage; `solvency_ratio` query is broken. NPC transfers are direct-only until decided.
- `system_builder_service.rb` reads some planet keys only as symbols.
- Some specs read uncommitted `data/` files and can differ between machines.
- Old life support constants (`total_water_per_person_day`, `WATER_PER_PERSON`): check readers before removing.

Already recorded: data file errors (galaxyGame), cross-project database guard (agent-tasks).

## Working notes

- Qwen: one objective per downloaded prompt, built from the direct session template, with the startup reading and exact test command. No handoff unless named. He is slower; give him time.
- Read his diff before committing. His summaries and diagnoses have been wrong in places.
- Consumption rates per person are tuned to ISS figures; crew size need not match.

## Files left uncommitted

- `data/.../car_300_deployment_robot_mk1_data.json` edited on the work machine only (`data/` is not in git).
- `~/Downloads` may still hold unused Qwen prompt files.
