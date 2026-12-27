# GalaxyGame — Shared scenario helper

## 1. Session startup
Fresh change session. Read `<agent-tasks>/rules/GUARDRAILS.md`, `<agent-tasks>/rules/WIKI.md`,
`<agent-tasks>/projects/galaxyGame/README.md` and `SESSION_GUIDANCE.md`. Do not read a handoff.
`<agent-tasks>` is `~/Documents/git/agent-tasks`. If a required file cannot be read, stop and tell me. I am Tracy, the developer.

## 2. Objective
Create `galaxy_game/integration-tests/support/scenario.rb` and a tiny
`galaxy_game/integration-tests/scenario_smoke.rb` that uses it. The helper must:
- abort unless the current database name ends in `_test`;
- run the scenario inside a database transaction and roll it back (KEEP=1 keeps the data);
- offer `step(name)` and `check(name) { true or false }`;
- print PASS or FAIL per check and a total, and exit 1 on any FAIL or error (including abort).
Errors must not be rescued and ignored. The smoke script creates one record, checks it
exists, and after the run you confirm it was rolled back. Change nothing else.

## 3. Working boundaries
- Branch `fix/missions-v2-phase-ref-and-v2-suffix` (I authorize it; no new branch). Keep existing work.
- Test database only. Never run a scenario or the rake against development. No destroy_all or delete_all.
- These are plain `rails runner` scripts: not RSpec, not rake tasks.

## 4. Review and verification
Run only the command below, send output to a file, and paste only the PASS, FAIL, error and
total lines. Say what you did not verify.
`docker exec <web container> bash -lc 'unset DATABASE_URL && RAILS_ENV=test bin/rails runner integration-tests/scenario_smoke.rb' > ~/Downloads/scenario_out.txt 2>&1`

## 5. Scope and closeout
No report or handoff. Do not commit or push.

## 6. Downloaded prompt file
After success, delete only this file from ~/Downloads. Keep it if blocked.
