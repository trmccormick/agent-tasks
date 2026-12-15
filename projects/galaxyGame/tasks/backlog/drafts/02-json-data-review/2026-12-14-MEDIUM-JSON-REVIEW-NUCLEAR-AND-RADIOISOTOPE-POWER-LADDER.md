---
status: draft
resume: false
priority: MEDIUM
type: review
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: false
last_updated: 2026-12-14
---

# Review the nuclear and radioisotope power units as a size ladder (function first, names flexible)

## Agent Dispatch Interface

**DRAFT ONLY, NOT DISPATCHABLE.** Tracy must approve. JSON data only: no Ruby, no wiki. Run after the energy/power folder cleanup and the draft placement task, so the files are in their final folders. The JSON data is not in git: back up first and ask Tracy to attach what is needed.

## Owner rule (Tracy, 2026-12-14)

Names can change; the function is the point. Some planned equipment may not exist exactly or may be in planning stages. Units should be reasonable, based on simplified real-world science and technology research, and every value labelled VERIFIED / REPORTED / CALCULATED / ASSUMPTION / PROPOSED with a source.

## Why

The reactor data does not follow real-world scale. Specific power (CALCULATED): Kilopower 10 kWe about 6.7 W/kg; NASA 40 kWe surface power about 4 W/kg; `nuclear_micro_reactor_v1` (NMR-25) 25,000 kW in 22 t about 1,140 W/kg, roughly 170 to 280 times lighter than any real design. The NMR-25 data lists 8,000 kW of heat for 25,000 kW of electricity (owner rule: all electrical power becomes heat). The same unit appears as `nuclear_micro_reactor_v1`, `nuclear_micro_reactor_mk1` and `nuclear_micro_reactor_v1_data` (lookups match by `id`). The three reactor blueprints (`compact_nuclear_reactor`, `nuclear_micro_reactor_mk1`, `mars_industrial_nuclear_reactor`) were reported on 2026-08-31 as metadata shells with no specs.

## Proposed size ladder (PROPOSED; real references REPORTED, not re-verified here)

| Class | Job | Real reference | Size |
|---|---|---|---|
| Radioisotope | keep-alive, night survival | NASA MMRTG | about 0.1 kWe, 45 kg (in `radioisotope_thermoelectric_generator_mk1`) |
| Small fission (Kilopower class) | robot charging, small outpost, craft surface power | NASA Kilopower | 1 to 10 kWe; 134 kg test unit, about 1,500 kg for 10 kWe |
| Fission surface power | harvester, settlement module | NASA 40 kWe study (NTRS 20220004670) | 40 kWe, about 10 t, about 250 kWth (in `fission_power_unit_mk1` draft) |
| Settlement scale | industrial base | no flight design; PROPOSED as several surface-power modules, or a separate research item | open |

## Steps

1. Inventory every reactor and radioisotope blueprint and data file (all folders, including `_to_delete`), with ids, masses, outputs and heat. List which craft, settlements and missions reference each id.
2. For each, assign a class from the ladder by function. Where a unit does not fit any class, report it; do not invent numbers.
3. Report ids that do not resolve (blueprint and data pairs, `_v1`/`_mk1`/`_data` variants) and propose one canonical id per unit. Names may change; list every reference that would change with them.
4. Check each value against its class: mass, electric output, heat (heat is at least the electric output), radiator need at 501 W/m2 (`radiator_panel_mk1` basis), design life.
5. Draft the new `kilopower`-class unit (PROPOSED id `small_fission_power_unit_mk1`) with `real_basis`, and propose corrected values for the NMR-25 or a retirement.
6. Report open questions for Tracy; do not change existing files. Drafts go in new `_DRAFT` files.

## Do not touch

Existing reactor and RTG files, craft fits, wiki, code.

## Deliverable

A short report with the inventory table, the class assignments, the id problems, and the draft files, for Tracy and the review agents to approve.
