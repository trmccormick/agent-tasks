# Closeout: develop merged into the missions v2 fix branch (Claude web session, 2027-01-01)

Session not linked to the owner's computer. Tracy ran all commands on the 2014 laptop.
VERIFIED = seen in Tracy's pasted output or read on GitHub. REPORTED = stated by a person or reviewer.

## Done
- Merged `develop` (`0f6a0852`) into `fix/missions-v2-phase-ref-and-v2-suffix` (was `46d5c221`). New tip `2ee01a6e`, pushed. VERIFIED (`git push` output; commit read on GitHub).
- One conflict, `craft_factory.rb`: kept the fix branch version, which requires a craft ID. VERIFIED (`git write-tree` matched the expected tree).
- Full suite on the merged tree: 5108 examples, 0 failures, 56 pending, exit 0. VERIFIED (pasted output).
- Independent review: GO. REPORTED (review pasted by Tracy).
- Not merged into `develop`: the branch's parts still need testing and confirming.

## Open follow-ups (none dispatched)
1. `gcc_mining_sat.rake`: its local manifest may not give a craft ID under `variant_data`; if so the rake now stops with an error. Not run.
2. The same rake loads the old `crypto_mining_satellite_data.json` and overwrites the new craft's `operational_data`.
3. `ai_manager_sol_test.rake` and `admin/celestial_bodies_controller.rb` use the old satellite ID and call `CraftFactoryService`, for which no definition was found.
4. Possible design: pass the operational data ID to `CraftFactory` as its own input, separate from `variant_data`. Tracy's intent: the blueprint is the structure; operational data is chosen by need, copied into the craft's jsonb at creation and updated there.
5. By code reading, `reload_operational_data` and `load_variant_configuration` can replace saved `operational_data`.
6. Retrying a failed engine task reruns all effects. Owner decision open. Option to examine: make each task all-or-nothing.
7. Phase metadata still blocks `run_next_task`; related drafts are in `tasks/backlog/drafts/03-hlt-prototype-launch/`.
8. Dependabot on the default branch: 7 alerts (4 high, 1 moderate, 2 low). VERIFIED (push output, 2027-01-01). Affected packages not yet read.
9. Luna precursor plan still points at a DRAFT manifest in the old folder (from the 2026-12-31 handoff, not re-checked).

## Left as-is
`galaxy_game/integration-tests/test_scenario_exit.rb` and `test_scenario_fixes.rb`: untracked, not committed.
The 2014 laptop is still checked out on the fix branch.
