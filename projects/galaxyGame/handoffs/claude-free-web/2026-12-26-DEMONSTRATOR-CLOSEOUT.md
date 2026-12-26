# Web Session Closeout: galaxyGame demonstrator, 2026-12-26

**Agent:** claude-free-web (review and planning)

## Task
No task file: paired session with Tracy and Qwen.

## What was done
On `fix/missions-v2-phase-ref-and-v2-suffix`, `missions_v2:demonstrator` now:
- fits the released satellite (7 units, 3 modules) and deploys it around Luna;
- lands the craft and hands cargo to the LDC settlement;
- calculates launch cargo mass from item data (18,661.9 kg);
- charges the LDC 10,156,179.22 GCC on its ledger balance, paid to AstroLift
  (544.22 per kg, ASSUMPTION from an earlier script).

Fixes needed on the way: stray RSpec block in `units/computer.rb`; `thermal`
unit and `communication` module folders were not searched; bond creation in
`LaunchPaymentService`; `transactions.amount` widened to decimal(20,8); test
database guard cherry-picked from `fix/factory-before-build` (`8b085278`).

## Evidence
REPORTED from Tracy's pasted terminal output: rake completed with the charge
above (LDC -10,056,179.22, AstroLift 10,166,179.22); lookup and computer specs
56 examples, 0 failures; launch payment spec 1 example, 0 failures; test
environment resolves to `galaxy_game_test`. The rake was not re-run after the
guard cherry-pick. No full RSpec run.

## Commits
`28a8df51`, `fe9a9cf7`, `87f9dd0d`, `4f579322`, `7ea2b906`, `0f88e1f5`
(committed and pushed by Tracy).

## Status
Paused. Setup part of milestone 1 works. Showing the satellite earns GCC is
not started.

## Next action
Integration test, outside the game loop and on the test database: set up the
assets, mine for a set number of days, print PASS or FAIL for GCC mined and the
LDC balance. Rake = NPC asset setup; integration test = scenario check. Share
the deploy-and-fit code between them; do not copy `destroy_all` from
`gcc_mining_sat.rake`. Later, repeat through the game loop.

## Design intent (owner)
- One Luna site, four pads: two precursor craft, a human-rated lander (stays),
  a tanker (returns).
- Early ISRU and LOX first. Luna methane needs PSR ice and the HLT Mk2
  harvester; ice mining equipment is not designed.
- Hub carries power and data; a separate fluid network is needed, modelled on
  an Earth launch pad, later linked to the lava tube O2/N2 tank farm.
- NPC to NPC payments can use the Virtual Ledger running balance.

## Working notes
- Qwen does best with a downloaded prompt file and one objective, following
  `DIRECT_SESSION_TEMPLATE.md`. Earlier prompts today skipped its startup list.
- Migrations are generated with the Rails generator, not by hand.

## Files left uncommitted
`~/Downloads/demonstrator_qwen_unfinished.rake` (old copy, safe to delete).
`luna_site_plan_draft.md` (chat download for `missions_v2/`, not in git).

## Blockers
None.
