# Note: how a satellite is created and deployed today, for demonstrator setup

**Date:** 2026-12-07 · **Author:** Claude (review/planning) · **Status:** reference note for the Phase 03 demonstrator mission setup. No code, data or task change is authorized by this note.
**Labels:** VERIFIED (read in code or files this session, not run) · REPORTED · CALCULATED · ASSUMPTION · PROPOSED.
**Code read:** `trmccormick/galaxygame` main at the pull on 2026-12-07 (`41deac9`).

## Why this note exists

Older material places the GCC mining satellite at Earth orbit; the demonstrator design places the Mk1 near Luna as a communications relay. Earth orbit was an open question in the old profile, not a requirement (owner, 2026-12-07). This note records how deployment works now so the mission setup starts from facts.

## 1. Creation path (VERIFIED)

- `Manufacturing::CraftFactory.build_from_blueprint(blueprint_id:, variant_data:, owner:, location:)`.
- The `blueprint_id` is only checked for existence. The craft's data comes from `Lookup::CraftLookupService.find_craft(id)`, where `id` is `variant_data['craft']['id']`, else `variant_data['id']`, else `crypto_mining_satellite`. If `variant_data` is given it is deep-merged over the lookup result. So the **variant id** chooses the data; the hull is not used.
- The Ruby class is chosen from the variant's `subcategory` (or `craft_type`): a value matching `satellite` gives `BaseSatellite`; `starship` or `heavy.*lander` gives `HeavyLander`; anything else gives `BaseCraft`.
  - The Mk1 variant's subcategory is `satellite`, so it becomes a `BaseSatellite`.
  - The HLT Prototype variant's subcategory is `prototype_heavy_lift_transport`, which matches none of those patterns, so it would become a plain `BaseCraft` (CALCULATED from the patterns; not run). `HeavyLander#deploy_units`, which deploys robots, then would not be available to it.
- The craft is created with `current_location: location` and `deployed: false`. `current_location` is a string column.

## 2. Deployment path (VERIFIED)

- `BaseSatellite#deploy(location, options)` accepts a location only if it is in the craft's `operational_data['deployment']['deployment_locations']`. If the craft lists none, it falls back to a default list (`orbital`, `high_orbital`, `low_orbital`, `geosynchronous_orbit`, `polar_orbit`, `equatorial_orbit`, `lagrangian_point`, `deep_space`, `asteroid_belt`, `wormhole_proximity`, `planetary_orbit`, `satellite_orbit`, `station_orbit`, `uncharted_system_orbit`).
- It then sets `orbiting_celestial_body` only if the location string contains `orbital`, and runs `update!(current_location: <location string>, deployed: true)`.
- **Callers:** only the admin celestial bodies controller and `lib/tasks/gcc_mining_sat.rake`, both with `'orbital'` and Earth. **No code releases a satellite from a carrying craft.** `HeavyLander#deploy_units` deploys robots and units onto a landed settlement, not satellites.

## 3. What the existing GCC rake does (VERIFIED)

`lib/tasks/gcc_mining_sat.rake` (`orbital_mining:gcc_sat`): creates Earth and an Earth "Planetary Orbit" location, builds the satellite, loads `crypto_mining_satellite_data.json` by file path and writes it onto the craft, installs each fit unit with `unit_type` set to the unit **id**, applies hard-coded value overrides for the old ids (solar 1000 kW, computer 100 kW, thruster 50 kW, tank xenon 1000 or 500, battery 2000 or 1500 kWh), never installs modules (that code is commented out), deploys with `deploy('orbital', celestial_body: earth)`, then runs the economy and mining for 181 days.

## 4. Consequences for the Mk1 demonstrator setup

1. **Location.** Working assumption (owner-reported in the 2026-12-03 handoff): Earth-Moon L1. `lagrangian_point` is on the default list, but the Mk1 variant lists only `orbital` and `planetary_orbit`, so `deploy('lagrangian_point')` would raise "Invalid deployment location" until the variant's `deployment_locations` includes it (PROPOSED data change). `orbiting_celestial_body` would not be set for `lagrangian_point` because the string does not contain `orbital`.
2. **Location record.** An "Earth-Moon L1 Lagrange Point" `Location::CelestialLocation` is created in other rakes (`solar_system_mission_pipeline.rake`). Whether it can serve as the `location:` at build time was not checked.
3. **Carrier release.** The design has the HLT Prototype carry and release the Mk1. No such path exists. The setup either builds and deploys the Mk1 directly, as the rake does, or a small carrier-release step is a code gap to confirm and scope.
4. **Unit types.** `unit_type` equals the unit id in this path, so `satellite_battery_mk1` is not found by the battery lookup (`unit_type == 'satellite_battery'`), and `basic_computer_mk1` is not found by the mining scheduler (exact match on `advanced_computer` or `basic_computer`). A different check in `base_craft.rb` matches any type containing `computer`.
5. **HLT Prototype class.** Its subcategory needs to map to a class that supports robot deployment before the landing and robot stages can work.
6. **Hard-coded overrides** apply only to the old ids; the new Mk1 ids would use their own data.

## 5. Open items

- Confirm the Mk1 release location (L1 assumed; lunar orbit is an alternative).
- Decide whether carrier release is a new small code step or the mission builds and deploys the Mk1 directly.
- Confirm by running (or reading further) which class the HLT Prototype variant becomes.
- Record these findings in the Phase 03 capability map when it is produced.
