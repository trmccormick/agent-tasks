# GalaxyGame — GCC mining scenario

## 1. Session startup
Fresh change session. Read `<agent-tasks>/rules/GUARDRAILS.md`, `<agent-tasks>/rules/WIKI.md`,
`<agent-tasks>/projects/galaxyGame/README.md` and `SESSION_GUIDANCE.md`. Do not read a handoff.
`<agent-tasks>` is `~/Documents/git/agent-tasks`. If a required file cannot be read, stop and tell me. I am Tracy, the developer.

## 2. Objective
Create `galaxy_game/integration-tests/demonstrator_gcc_mining.rb`, only after step 2 passes.
Reuse step 2's setup. First read how mining really pays out: `mine_gcc` on the satellite and
whatever calls it in the game loop. `gcc_mining_sat_integration_production_2.rb` is old and only
a hint. Show me what you found and wait for my OK before writing. Then run a few simulated days
without waiting on real time and check that GCC mined is above zero and that the account that
receives it went up by that amount. If nothing credits an account, report that as a finding.

## 3. Working boundaries
- Branch `fix/missions-v2-phase-ref-and-v2-suffix` (I authorize it; no new branch). Keep existing work.
- Test database only. Never run a scenario or the rake against development. No destroy_all or delete_all.
- These are plain `rails runner` scripts: not RSpec, not rake tasks.

## 4. Review and verification
Run only the command below, send output to a file, and paste only the PASS, FAIL, error and
total lines. Say what you did not verify.
`docker exec <web container> bash -lc 'unset DATABASE_URL && RAILS_ENV=test bin/rails runner integration-tests/demonstrator_gcc_mining.rb' > ~/Downloads/scenario_out.txt 2>&1`

## 5. Scope and closeout
No report or handoff. Do not commit or push.

## 6. Downloaded prompt file
After success, delete only this file from ~/Downloads. Keep it if blocked.
