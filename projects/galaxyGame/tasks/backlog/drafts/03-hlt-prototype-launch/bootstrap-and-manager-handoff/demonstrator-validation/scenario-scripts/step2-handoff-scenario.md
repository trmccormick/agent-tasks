# GalaxyGame — Demonstrator handoff scenario

## 1. Session startup
Fresh change session. Read `<agent-tasks>/rules/GUARDRAILS.md`, `<agent-tasks>/rules/WIKI.md`,
`<agent-tasks>/projects/galaxyGame/README.md` and `SESSION_GUIDANCE.md`. Do not read a handoff.
`<agent-tasks>` is `~/Documents/git/agent-tasks`. If a required file cannot be read, stop and tell me. I am Tracy, the developer.

## 2. Objective
Create `galaxy_game/integration-tests/demonstrator_handoff.rb` using `support/scenario.rb`.
Read `lib/tasks/missions_v2_demonstrator.rake` first. The test database is empty: create what
the rake looks up by name (launch location, spaceport settlement, LDC, AstroLift, GCC, USD).
Run the task with `Rails.application.load_tasks` and `Rake::Task['missions_v2:demonstrator'].invoke`.
Reload records and check: one satellite, owner LDC, deployed; 7 units and 3 modules; orbiting
Luna (if that is not saved to the database, report it, do not fake it); settlement
"LDC Demonstrator Base" owned by LDC on Luna with 11 inventory items; no
`gcc_mining_comms_satellite_mk1` in settlement or craft inventory. Do not change the rake or app code.

## 3. Working boundaries
- Branch `fix/missions-v2-phase-ref-and-v2-suffix` (I authorize it; no new branch). Keep existing work.
- Test database only. Never run a scenario or the rake against development. No destroy_all or delete_all.
- These are plain `rails runner` scripts: not RSpec, not rake tasks.

## 4. Review and verification
Run only the command below, send output to a file, and paste only the PASS, FAIL, error and
total lines. Say what you did not verify.
`docker exec <web container> bash -lc 'unset DATABASE_URL && RAILS_ENV=test bin/rails runner integration-tests/demonstrator_handoff.rb' > ~/Downloads/scenario_out.txt 2>&1`

## 5. Scope and closeout
No report or handoff. Do not commit or push.

## 6. Downloaded prompt file
After success, delete only this file from ~/Downloads. Keep it if blocked.
