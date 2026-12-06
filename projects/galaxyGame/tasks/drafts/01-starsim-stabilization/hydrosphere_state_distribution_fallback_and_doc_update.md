---
status: draft
resume: false
priority: MEDIUM
type: bug-fix
system_domain: TERRA_SIM
mvp_alignment: OTHER
local_worker_safe: true
---

# Hydrosphere state_distribution fallback and documentation

## Problem

Existing and generated star-system data use inconsistent representations of
`hydrosphere_attributes.state_distribution` (arrays of objects and objects).
The meaning and units of the liquid value have also varied: surface-coverage
percentage versus mass fraction. Readers and monitors can therefore interpret
the same field inconsistently or fail on a legacy shape.

The completed hydrosphere composition schema-consistency task is related
context, but this task concerns `state_distribution`, not
`composition`.

## Files involved

Verify current paths and consumers before editing. Expected application targets:
- `app/services/star_sim/system_builder_service.rb` — hydrosphere import.
- `monitor.js` and relevant terrain-analysis services — state-distribution
  readers.
- `docs/architecture/simulation/hydrosphere_system.md` — documented field
  shape and units.
- Existing/generated star-system JSON containing
  `hydrosphere_attributes.state_distribution`.

Project reference: [Completed hydrosphere composition schema consistency](../../completed/2026-08/2026-08-23-MEDIUM-BUG-FIX-HYDROSPHERE-COMPOSITION-SCHEMA-CONSISTENCY.md).
That task is a related schema reference, not a substitute for inspecting the
state-distribution field.

## Investigation and implementation outline

1. Inventory the current array and object forms and identify every reader.
2. Confirm the intended meaning and units of the liquid value from current
   domain behavior and documentation; do not silently assume a conversion.
3. Define the compatibility behavior for both legacy representations.
4. Add the smallest fallback/normalization needed so all identified readers
   handle supported forms consistently.
5. Document the canonical representation and the liquid value’s meaning/units
   in the hydrosphere design document.
6. Review generated data for impact. Bulk migration or generator changes are
   included only if investigation shows they are necessary and are kept
   explicitly scoped; do not perform optional broad data rewrites by default.
7. Verify legacy and canonical examples through the affected readers and tests.

## Acceptance criteria

- [ ] All current `state_distribution` readers are identified.
- [ ] Array and object legacy forms are handled without monitor or simulation
  breakage, or unsupported forms fail clearly.
- [ ] The liquid value’s meaning and units are established and applied
  consistently; no mass-fraction/surface-coverage ambiguity remains.
- [ ] Hydrosphere documentation describes the supported representation and
  units accurately.
- [ ] Relevant tests cover both supported input forms and the liquid value.
- [ ] Any required generator/data changes are justified by findings and verified.
- [ ] No unrelated StarSim behavior is changed.

## Non-goals

- No astronomy API, NASA, or SIMBAD enrichment/wiring.
- No change to SPEC-04 or its hybrid-preservation contract scope.
- No wormhole generation, wormhole StarSim rules, or wormhole documentation.
- No unrelated composition-generation redesign; use the completed composition
  task as reference only.
- No optional wholesale JSON migration unless evidence makes it necessary.

## Draft handling

This file is in `tasks/drafts/01-starsim-stabilization/` with
`status: draft`. It is not in backlog or active and is not dispatchable.
A human must review and approve it before any lifecycle promotion. Update any
dispatch/path references only as part of that later promotion.
