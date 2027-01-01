# Session Handoff — Galaxy Game — 2026-12-31 (Claude web session, 2026-12-30 to 31)

Session not linked to the owner's computer: Tracy ran every command on the 2014 laptop. Test results below are from her output.

## Session summary
- Merged `develop` into the missions v2 work branch and repaired the demonstrator Rake spec.
- Finished EngineV2 `run_next_task`: reviewed, merged into `develop`, task closed.
- Fixed the 4 full-suite failures on `develop`; the last full run had 0.
- Pushed the 2014 laptop's JSON to the Pi share.
- The game data generator's intent was recorded in the wiki (`4bfb59f0`, written by ChatGPT).

## State at close
| Item | State |
|---|---|
| `develop` | `fb1ce327`, pushed |
| `fix/missions-v2-phase-ref-and-v2-suffix` | `46d5c221`; 29 ahead of and 59 behind `develop` |
| `agent-tasks` `main` | `7225f2a4` before this file |
| Full suite on `develop` | 5099 examples, 0 failures, 56 pending (run before merging docs-only commit `55676d53`) |

## Tasks worked on

### Missions v2 work branch
- `develop` merged in (no rebase); full suite then had 4 failures, all in the demonstrator Rake spec. Spec rewritten: 4 examples, 0 failures (`46d5c221`).
- The full suite was not rerun after that fix.
- Owner decision: do not merge this branch into `develop` until its parts are tested and confirmed.

### EngineV2 run_next_task
- `7b975529`, merged as `b8673be4`. Details: `2026-12-31-ENGINE-V2-RUN-NEXT-TASK-CLOSEOUT.md`.

### Suite failures
- `61abb207`, merged as `fb1ce327`. Specs now ask for "Small Fuel Tank Mk2"; `craft_factory.rb` defaults to `gcc_mining_satellite_mk2`.
- Done without a task file or `docs/changes/` entry. Independent review: GO.

### JSON sync (2014 laptop)
- `FORCE=1` push: 21 new, 5 replaced, 3 files only on the share. Backups: `galaxy_game_sync/_backups/20261231-223321-Tracys-MacBook-Pro`.
- The 3 share-only files include `ltr_100_logistics_transfer_mk1` blueprint and data, apparently an older name. A later pull will bring them back.
- M4: set its data aside and pull; do not push its existing copy.

## New standing facts
- `data/json-data/` is gitignored and differs between laptops until synced. Renames there can break specs with no code change.
- Blueprint lookup falls back to partial name matching, so "Small Fuel Tank" picks whichever matching file loads first.
- Local agent (Qwen) stalled repeatedly on the REVISE pass and once edited app code on a false theory; check its diff, not its report.

## Recommended next steps
1. Update or retire the old satellite ID in `gcc_mining_sat.rake` (data file path) and `ai_manager_sol_test.rake` (query).
2. Task for the 7 dependency alerts on `main` (4 high).
3. Owner decision: retrying a failed engine task reruns all its effects.
4. Loader or normalization task so a leading phase-metadata entry does not block `run_next_task`; the Rake demonstrator still calls `execute_next_task`.
5. Run the full suite on the fix branch after bringing in `develop`.

## Open, not checked
- The Luna precursor mission plan points at a DRAFT manifest in the old folder; no code was found that reads `manifest_ref`.
- Can an approved generated design be the base for the next one? Deferred.

## Left as-is
`galaxy_game/integration-tests/test_scenario_exit.rb` and `test_scenario_fixes.rb`: untracked before this work.
