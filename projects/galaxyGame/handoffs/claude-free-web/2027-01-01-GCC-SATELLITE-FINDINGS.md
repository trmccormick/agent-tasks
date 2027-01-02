# GCC satellite findings (Claude web session, 2027-01-01 evening)

Follows `2027-01-01-FIX-BRANCH-MERGE-CLOSEOUT.md`. Code branch at `2ee01a6e`. Tracy ran all commands on the 2014 laptop.

## Two satellites (owner statement)
- Mk1 `gcc_mining_comms_satellite_mk1`: small, mining and communications. Run by the demonstrator.
- Mk2 `gcc_mining_satellite_mk2`: the original mining-only craft, which was too big for Mk1.

## Verified
- `integration-tests/demonstrator_gcc_mining.rb` stops at demonstrator step 10: `NoMethodError: execute_next_task`. `TaskExecutionEngineV2` has no such method; the demonstrator spec uses a test double, so the full suite passes.
- With a temporary copy that continued past that exit (since deleted): 3 PASS, 0 FAIL. Mk1 mined 29.1 GCC in 3 ticks and the LDC GCC account rose by the same. Data rolled back.
- Six local operational-data files failed to load with duplicate keys: adaptive_control_unit (`template`), nuclear_reactor_fusion (`template`), starship_habitat (`id`), acr_100_space_constructor_mk1 (`interfaces`), ecr_300_lava_tube_constructor_mk1 (`interfaces`), ltr_100_logistics_robot_mk1 (`transport`).
- Old mission manifest (from Tracy's zip): ID at `craft.id` = `crypto_mining_satellite`, no `variant_data`, so `gcc_mining_sat.rake` never passes an ID to `CraftFactory`. The rake's manifest was not at its expected path on the 2014 laptop.

## Not verified
- Whether 9.7 GCC per tick is the right amount. The satellite data says 0.44 GCC/hr. The rate comes from the computer unit's data, and `mine_gcc` does not scale by tick length (code reading). `basic_computer_mk1_data.json` not yet read.

## Open, in suggested order
1. Check the mining rate.
2. Demonstrator step 10: see draft `2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md`; phase metadata also blocks `run_next_task`.
3. Update `gcc_mining_sat.rake` and its mission data for Mk2 (no draft task found yet).
4. The habitat file is covered by ChatGPT's HLT Mk1 habitat draft. The other five files have no task that this session checked.
