# 2026-12-26 — Scenario scripts for integration testing (web agent closeout)

## Task
Direct session, no formal task file. Plan:
`projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/bootstrap-and-manager-handoff/demonstrator-validation/scenario-scripts/README.md`

## Owner direction
- Integration tests live in `galaxy_game/integration-tests/` as `rails runner` scripts: not RSpec, not rake.
- They run accelerated on the test database. The rake stays for dev-database asset setup.
- Drafts serve both as reminders of remaining work and as tasks Tracy can run when the web agent is unavailable.

## What was done
- Compared ChatGPT's six demonstrator-validation drafts with the branch (static comparison).
- Surveyed the existing integration scripts (static read, nothing run). Likely stale; three GCC
  mining scripts require the missing `app/services/craft_factory_service`.
- Wrote a three-step plan with ready-to-run prompts (agent-tasks `2b7d2290`).
- Step 1 (Qwen): `support/scenario.rb` and `scenario_smoke.rb`. Fixed after review: a `nil`
  check was not counted as a failure; `KEEP=1` was dropped by that fix and then restored.

## Commits (galaxyGame, `fix/missions-v2-phase-ref-and-v2-suffix`)
- `6ace6368` Add shared scenario helper and smoke test
- `60ee9366` Restore KEEP=1 option in scenario helper

## Verification
- VERIFIED (GitHub): both commits and the helper code at `60ee9366`.
- REPORTED (Qwen): smoke passes on `galaxy_game_test`, rollback confirmed, exit 0;
  nil check and raised error give non-zero exit.
- Not tested: the `KEEP=1` path; a Ruby `abort` inside a scenario (Qwen tested the database-name
  guard instead).

## Status
Step 1 complete. Paused for the night.

## Next action
1. Run step 2 (`step2-handoff-scenario.md`): copy to ~/Downloads, tell Qwen
   `Read ~/Downloads/step2-handoff-scenario.md and follow it exactly.`
2. Then step 3 (GCC mining). Qwen must show how mining pays out and wait for Tracy's OK.
3. After step 3, retire the old GCC mining scripts.
4. Then update the ChatGPT handoff draft with what was verified.

## Blockers
None known. Step 2 may expose real gaps (empty test database; whether the orbited body is saved).

## Notes
- Do not use the earlier `qwen-demonstrator-handoff-spec.md` (RSpec; wrong approach).
- The demonstrator rake prints "Mission Complete" although it may execute no mission tasks
  (`task_count` loop). Not changed.

## Files left uncommitted
None from this work (REPORTED, Tracy's terminal).
