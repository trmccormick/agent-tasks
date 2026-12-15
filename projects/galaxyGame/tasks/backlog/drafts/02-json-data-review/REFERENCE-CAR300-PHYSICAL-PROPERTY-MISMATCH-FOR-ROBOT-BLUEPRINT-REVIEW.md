---
status: reference
priority: LOW
type: data-reference
system_domain: DATA
dispatchable: false
created: 2026-12-11
---

# Reference: CAR-300 Physical-Property Discrepancy

> **Status note 2026-12-13 (Claude review): KEEP.** The CAR-300 mass conflict (4,500 kg blueprint against 1,200 kg operational data) is still open (REPORTED).

**Purpose:** Preserve a previously reported CAR-300 blueprint/operational-data discrepancy for Claude's already-planned robot blueprint review. This is reference material, not a new task or an instruction to edit files now.

## Historical report

A September 26, 2026 review task reported the following differences between the CAR-300 blueprint and operational-data records:

| Field | Historical blueprint value | Historical operational-data value |
|---|---:|---:|
| length_m | 3.5 | 2.1 |
| width_m | 1.8 | 1.2 |
| height_m | 4.2 | 2.0 |
| empty_mass_kg | 4500 | 1200 |
| volume_m3 | 26.5 | 5.04 |

Historical file paths:
- `data/json-data/blueprints/units/robots/deployment/car_300_deployment_robot_mk1_bp.json`
- `data/json-data/operational_data/units/robots/deployment/car_300_deployment_robot_mk1_data.json`

These values are historical observations only. A December 9, 2026 handoff reports a different current working-copy picture: CAR-300 operational data at 1,200 kg and 2.1 × 1.2 × 2.0 m, while the wiki's 4,500 kg / 500 kg payload / 40 kW figures were not found in the files reviewed. The handoff also reports identifier differences between the blueprint and operational-data references. Since the JSON working copy is gitignored and may have changed since that handoff, Claude must inspect the actual current local files.

## Note for Claude

When the planned CAR-300 / SMR-500 robot blueprint review reaches these records:

1. Inspect the current local blueprint, operational-data file, and applicable templates; do not rely on the historical values above.
2. Treat the blueprint as the authority for physical properties under the current blueprint/operational-data design convention. Operational data should not carry a competing copy of physical dimensions or mass unless the adopted template/runtime contract explicitly requires it.
3. Determine whether the operational-data physical-properties block is stale duplicate data that should be removed, or whether a current supported field is genuinely required. Do not simply copy one historical value set into both files.
4. Check the current ID and operational-data reference path while reviewing the files.
5. Keep any code/runtime implications separate. Do not broaden the robot blueprint update into an unapproved code change.

This note does not supersede the active wiki, the current local JSON, Claude/Grok's existing blueprint-update work, or Tracy's direction. It does not authorize a separate dispatch or parallel review.

## Provenance

Preserved from the former review item:
`2026-09-26-HIGH-BUGFIX-CAR300-PHYSICAL-PROPERTY-MISMATCH.md`

Related current handoff:
`projects/galaxyGame/summaries/2026-12-09-HANDOFF-HLT-PROTOTYPE-HARDWARE-AND-ROBOTS.md`
