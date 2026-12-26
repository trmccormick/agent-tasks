# Web Session Closeout: galaxyGame, 2026-12-24 to 2026-12-26

**Agent:** claude-free-web (review and planning)

## Task
No task file: paired session with Tracy and Qwen on the demonstrator rake.

## Commits
galaxyGame, `fix/missions-v2-phase-ref-and-v2-suffix` (committed by Tracy):
`bc606653`, `7a04d34c`, `8e1fcba3`, `190a58e0` (reverted), `28a8df51`.

## Status
Paused for the night. Launch, satellite release, landing and transfer work
(REPORTED, Tracy's 19:56 run on 2026-12-25, at `8e1fcba3`). The rake has not
been run since the restore.

## Files left uncommitted
`~/Downloads/demonstrator_qwen_unfinished.rake` on Tracy's machine: a copy of
Qwen's unfinished edit, kept for reference. Do not apply without review.

## Blockers
None for the next task.

## Goal
Make `missions_v2:demonstrator` run on `fix/missions-v2-phase-ref-and-v2-suffix`.
Not the precursor `luna_mission:execute`.

## Run command
docker-compose -f docker-compose.dev.yml exec -T web bundle exec rake missions_v2:demonstrator

## Start here
VERIFIED (GitHub): branch tip `28a8df51` has the same rake as `8e1fcba3`, which
passes `ruby -c`. An unfinished build-and-fit-at-Cape change (`190a58e0`) had a
syntax error (`do |module|`) and was reverted; that approach is dropped.

## What the rake does now (VERIFIED from the 19:56 run)
Cape lookup, LDC and AstroLift accounts (test values), HLT with 12 cargo lines,
satellite released from cargo into lunar orbit under the LDC, settlement
created on landing, 11 items transferred. Mission tasks: 0 executed
(`execute_next_task` is missing; the error is rescued).

## Next task (one change)
At satellite release: attach the units and modules to the new craft.
- Satellite stays one inactive cargo item; tag it `craft_type`, not `unit_type`.
- After CraftFactory builds it, print anything attached automatically. Stop if
  anything is there.
- Otherwise FittingService.fit!(target: satellite,
  fit_data: satellite.operational_data['recommended_fit'], inventory: nil).
  Stop on errors.
- Do not name a block variable `module`.
- Pass: `ruby -c` OK; 7 units and 3 modules; orbiting Luna under LDC; removed
  from cargo and not transferred; same result on a second run.

## After that
1. Charge LDC launch and mission costs (calculate satellite mass with fitting;
   a failed lookup silently returns 340 kg; propellant not included).
2. Satellite mines GCC, credited to the LDC.
3. Units on the HLT; run mission tasks through EngineV2.
4. AI Manager (see open question).

## Design intent (owner)
- Settlement is created on landing, owned by LDC; no transfers before that.
- The satellite is built and fitted on the ground, travels as a complete
  inactive craft, and the manifest does not list its units.
- NPCs use the recommended fit; players can adjust their fits.
- Site plan: see luna_site_plan_draft.md (chat download for
  the missions_v2 folder; not in either repo).

## Open question
status.md (commit 4eccfb47) says the demonstrator exits after cargo handoff and
the AI Manager deploys assets and does the first operation. The earlier goal
allowed the rake to deploy for initial testing, and it releases the satellite
itself. Confirm which applies to milestone 1.

## Traps
- `env/.env.dev.local.app` sets DATABASE_URL to the dev DB, so
  `scripts/setup.sh` can wipe it. Use:
  docker-compose -f docker-compose.dev.yml exec -T web bash -c 'unset DATABASE_URL && bash scripts/setup.sh'
- `data/json-data` is gitignored, so Qwen's workspace search misses it.
- Run `ruby -c` and paste raw output before any commit.
- Docker bundle fix went to `main`; this branch has its own copy.
