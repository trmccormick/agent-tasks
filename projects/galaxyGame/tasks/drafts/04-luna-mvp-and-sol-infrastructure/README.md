# Luna MVP and Solar-System Infrastructure

**Priority:** Follows the HLT Mk1 prototype and its initial precursor-mission work  
**Status:** Draft organization only; existing mission plan and implementation state require wiki/code review

The central Luna objective is to complete the precursor missions and establish the infrastructure, equipment, logistics, and operational capabilities required for the first human mission to Luna.

The first-human-mission plan is already substantially documented. Treat the current project wiki and related project documentation as the starting point. Review and tune them against current code and mission assumptions; identify genuine gaps, conflicts, stale decisions, and missing links rather than replacing the existing plan wholesale.

## Precursor-mission work

- Review the already documented precursor-mission sequence and its dependencies.
- Inventory existing Rake scripts and determine which already exercise, validate, or run mission and settlement scenarios.
- Reuse and improve existing scripts where appropriate; do not create duplicate Rake entry points without a demonstrated need.
- Connect mission-profile testing to the systems and capabilities needed for the first human mission.
- Keep the HLT Mk1 capability boundary clear. Venus and Titan harvesting are not Mk1 missions or prerequisites for the first human mission.

## Settlement pathways and options

There are multiple possible and optional ways to establish or expand the settlement. Preserve these as alternatives where the design allows them. Do not turn every documented option into a mandatory step in a single linear build sequence. Distinguish:
- Required capabilities and infrastructure for the first human mission
- Preferred or planned implementation paths
- Optional settlement approaches and later expansion choices

## Later vehicle programs

Venus and Titan harvesting belong to later development after the settlement is established and operating:
- HLT Mk2 is being developed specifically for Venus harvesting.
- HLT Mk3 is being developed specifically for Titan harvesting.

These are later vehicle programs, not prerequisites to the Luna precursor missions or first human mission. Keep their tasks in the appropriate later-development organization rather than mixing them into the Mk1/Luna readiness path.

The former phase groupings are useful historical context, not a fixed implementation sequence. Keep tasks thin and wiki-linked, and do not dispatch work merely because it has been placed in this folder.
