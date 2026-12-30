# Addendum to 2026-12-30-DEMONSTRATOR-RAKE-MERGED-HANDOFF.md (about 00:17 EST)

Read after that handoff. Based on JSON files Tracy attached and code read on `develop` at `b383b4ad`. Fixes below have not been run.

## The 4 suite failures: fixes already exist (CORRECTED about 00:22)
The earlier version of this file said a test fix and a rename code task were needed. That was wrong: only `develop` had been checked.
- `fix/missions-v2-phase-ref-and-v2-suffix` (27 ahead, 11 behind `develop`) already changes the three tank specs to "Small Fuel Tank Mk2", gives the game loop spec `gcc_mining_comms_satellite_mk1`, and removes the old default craft in `craft_factory.rb`. No new task draft is needed for these.
- Next: merge `develop` into that branch (no rebase; trial merge clean), then run the full suite before pushing.
- Expected from reading, not run: `spec/lib/tasks/missions_v2_demonstrator_rake_spec.rb` will fail there. It was written for `develop`'s Rake file; the branch's Rake file needs seeded locations, organizations and currencies and does more setup. The merged Rake file keeps the failure handling; the spec needs updating.
- Not checked: whether the other old names (admin controller, two other Rake tasks) still matter.

## For tomorrow (owner)
- Both the Mk1 and Mk2 satellites should have RCS thrusters (our reading of "both"; confirm). Refine ports, thruster and propellant storage; propose values from real examples.
- Mk2 data: the thruster uses xenon but `fuel_tank_s_mk2` does not list xenon.
- `generic_satellite_mk2_bp.json` got two dated notes. Data is local only; update the Pi share copy.
