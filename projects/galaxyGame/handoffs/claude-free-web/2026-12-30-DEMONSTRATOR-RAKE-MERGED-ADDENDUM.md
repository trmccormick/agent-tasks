# Addendum to 2026-12-30-DEMONSTRATOR-RAKE-MERGED-HANDOFF.md (about 00:17 EST)

Read after that handoff. Based on JSON files Tracy attached and code read on `develop` at `b383b4ad`. Fixes below have not been run.

## Causes of the 4 suite failures
- Three tank failures (test fix): specs ask for "Small Fuel Tank". Partial-name lookup returns the Mk1 (2 materials). Expected materials match "Small Fuel Tank Mk2". Files: `spec/models/blueprint_spec.rb`, `spec/services/material_request_service_spec.rb`, `spec/services/manufacturing/material_request_system_spec.rb`.
- Game loop failure (code task): `craft_factory.rb` still defaults to `crypto_mining_satellite`. Old names also in `base_satellite.rb`, `launch_payment_service.rb`, admin `celestial_bodies_controller.rb`, `ai_manager_sol_test.rake`, `gcc_mining_sat.rake` (also `fuel_tank_s`), the game loop spec and the satellite factory. PROPOSED default: `gcc_mining_comms_satellite_mk1`. Tracy has not yet selected a task draft.

## For tomorrow (owner)
- Both the Mk1 and Mk2 satellites should have RCS thrusters (our reading of "both"; confirm). Refine ports, thruster and propellant storage; propose values from real examples.
- Mk2 data: the thruster uses xenon but `fuel_tank_s_mk2` does not list xenon.
- `generic_satellite_mk2_bp.json` got two dated notes. Data is local only; update the Pi share copy.
