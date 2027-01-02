# Web session handoff, 2027-01-01 late evening (Claude)

Written about 23:20 America/New_York. Recheck both repos before relying on this.

## How we work
- The web session can read both repos but cannot push and is not linked to Tracy's computer. Give short command blocks; Tracy pastes the output.
- Code changes need an independent reviewer GO and Tracy's OK before commit. Push is a separate OK.
- Do not merge the fix branch into `develop` until its parts are tested and confirmed.
- Never wipe, reset or reseed a database.

## State
| Item | State |
|---|---|
| galaxyGame `develop` | `00b0ee39` (wiki commits only since `0f6a0852`) |
| `fix/missions-v2-phase-ref-and-v2-suffix` | `2ee01a6e`, pushed, NOT merged into `develop` |
| Full suite on that commit's tree | 5108 examples, 0 failures, 56 pending (run before commit) |
| agent-tasks `main` | `5a50de88` before this handoff |
| 2014 laptop | galaxyGame on `develop` at `00b0ee39`. Leave the two untracked `integration-tests/test_scenario_*.rb` files alone |

## Done today
- Merged `develop` into the fix branch, tested, independent review GO, committed and pushed (see `2027-01-01-FIX-BRANCH-MERGE-CLOSEOUT.md`).
- GCC satellite investigation (see `2027-01-01-GCC-SATELLITE-FINDINGS.md`).
- Wiki: draft intent for computing facilities, Mk1 mining rate, time ratio and GCC origin (written by ChatGPT, diff checked).
- Drafted the mining fix task: `tasks/backlog/drafts/03-hlt-prototype-launch/backend-readiness/2027-01-01-HIGH-BUG-FIX-SATELLITE-GCC-MINING-PAYS-DATA-RATE.md`.

## Owner intent (2027-01-01, draft, subject to tuning)
- Mk1 mines 0.44 GCC per GAME hour on its base computer; added hardware raises it.
- Normal play: 1 real day = 1 game week. Testing and pre-Snap buildout may run faster.
- GCC is mined; no hard-currency deposit. Earth supports early settlements. Current work is testing.
- A server farm is a use of a generic facility shell holding computing units. Settlements need computing; spare capacity mines.
- Sol is built up outside normal play with Rake tasks, and mining must work there too.

## Next, in suggested order
1. Send the mining draft to an independent reviewer.
2. Look at the 7 dependency alerts on `main` (4 high). Packages not yet read.

## Open
- Old satellite ID in `ai_manager_sol_test.rake` and `admin/celestial_bodies_controller.rb`; both call `CraftFactoryService`, which has no definition.
- `gcc_mining_sat.rake`: needs updating for Mk2 (the original large satellite). The mission manifest and profile it reads do not exist.
- Tracy's call: should retrying a failed engine task rerun all its effects? Claude suggested making each task all-or-nothing.
- Phase metadata blocks `run_next_task`.
- `missions_v2_demonstrator.rake` calls `execute_next_task`, which the engine never had.
- One time-advance path for Rake, Admin and the background job. In test, `Game#advance_by_days` resolves to `app/models/game.rb:42`, which does not tick deployed craft (class resolution belongs to `terrasim/01`).
- Later drafts: computing cluster and facility (blueprints are proposals; `power_consumption_kw` may mean manufacturing power; no operational data seen); game time ratio in code; virtual ledger hardcoded rate 100.0 instead of the peg (from the wiki, not rechecked).
- ChatGPT's HLT habitat draft requires loader verification while banning runs, and mixes planning with data proposals. Worth a fix at review.
