# Unresolved: Operational-Mode Rate Modifiers

**Origin:** `2026-08-30-MEDIUM-FEATURE-OPERATIONAL-DATA-MODE-MODIFIERS-SCHEMA.md`  
**Disposition:** Preserve as an optional schema/runtime design approach; do not treat as an approved feature or implementation commitment.

## Original proposal

The source task proposed adding per-mode scalar multipliers to unit operational data so a unit could proportionally change resource inputs, resource outputs, and power consumption while retaining the same underlying operating configuration.

Its motivating example was a proposed `low_power_sustain` mode for a compact fusion reactor associated with the Mars–Sun L1 artificial magnetosphere. During a fuel-supply disruption, the reactor would continue supplying enough power for superconducting-magnet cryocoolers rather than shutting down completely.

The task selected additive multipliers ("Approach B") over restructuring every operational mode as a full operating-data object. That selection was recorded in the old task, but the current evidence does not establish that the owner approved a general schema change.

## Current evidence and why this is unresolved

- The current [Artificial Magnetosphere wiki page](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/artificial_magnetosphere.md) describes an L1 dipole station and a directional power target, but it does not establish a compact fusion reactor, its fuel cycle, cryocooler load, or a degraded-power operating requirement.
- The current code does not have one consistent operational-mode contract. For example, `Units::Propulsion#switch_mode` expects available modes to be objects with `name`; `Units::LifeSupport#switch_mode` expects strings; `Structures::BaseStructure#available_modes` expects objects with `name`.
- No shared operational-data parser or generic `mode_modifiers` consumer was found in the inspected code.
- `EnergyManagement#power_usage` reads configured resource-management energy rates or `operational_properties.power_consumption_kw`; it does not apply a current-mode multiplier.
- Existing structure/module helpers can directly alter stored resource rates, but they are not a general mode-dependent resource model.
- The old task's claim that all resource inputs/outputs are flat arrays with one rate is not a reliable description of the current code/data contracts.

## Decision boundary

Keep the idea available, but do not:
- bump the unit operational-data template version solely to add `mode_modifiers`;
- implement generic input/output/power multipliers;
- assume `low_power_sustain` is a required reactor mode;
- assume a multiplier is the right representation for every equipment mode.

Revisit only after the magnetosphere power architecture and a concrete reactor design establish the normal load, cryocooler minimum load, fuel interruption behavior, safe minimum generation, and any required redundancy. Then choose the narrowest representation that models the real operating behavior and fits the current operational-data/runtime contract.

## Related durable design reference

The Artificial Magnetosphere wiki remains the home for the L1 shield's architecture and open power questions. This unresolved record preserves the older mode-modifier proposal without promoting it to an approved requirement.
