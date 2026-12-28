# DRAFT: Satellite mining must be driven by equipment data

Status: draft, not reviewed, not dispatched. Code lines refer to galaxyGame `87d1e77c`.

## Rule (owner, 2026-12-27)
Code must not hardcode equipment. A part's role comes from its data, not its name, so blueprint
and fit changes keep working.

## Observed (scenario `demonstrator_gcc_mining.rb`, test database, REPORTED)
Generation 3.0, usage 8.62, mined 0.0, no errors. Units include `satellite_battery_mk1` with
capacity 4.0 and charge 4.0. The craft also carries a default `battery` block of 100.0.
The satellite was rebuilt; the owner says this result is expected for now.

## Findings from reading the code (not all exercised)
- `craft/satellite/base_satellite.rb:296` finds the battery by `unit_type == 'satellite_battery'`,
  so `satellite_battery_mk1` is never found.
- Line 301 requires charge to cover total usage, not the shortfall.
- Line 320 uses `Account` and `Currency`; the classes are under `Financial::`. It would also pay a
  second time, because `concerns/cryptocurrency_mining.rb:53` already deposits.
- `cryptocurrency_mining.rb:53` deposits to the owner's first account, not explicitly GCC.
- `cryptocurrency_mining.rb:239` picks mining units partly by the text `computer`.
- `cryptocurrency_mining.rb:261, 317-332` have fixed power and mining-rate defaults.
- `mine_gcc` checks a craft-level battery, while the tick uses the battery unit.

## Proposed direction (PROPOSED, needs code check)
1. Battery: any unit whose data has a `battery` block. One battery source, not two.
2. Mining: any unit whose data declares a mining rate. No name matching, no invented default.
3. One payout, into the owner's GCC account.
4. Cover the shortfall from the battery, not the whole load.

## Acceptance
- The mining scenario passes all checks: ticks run, mined above zero, GCC rises by exactly the
  mined amount.
- Renaming a unit's type does not change behaviour.
- Power numbers come from data files; this task does not invent them.
