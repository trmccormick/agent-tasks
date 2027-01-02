# Craft Human-Rating and Habitation Capabilities

**Status:** Deferred cross-craft research workstream — not approved for dispatch. The HLT Mk1-specific onboard crew-fit prerequisite is tracked separately in [HLT Mk1 onboard habitat and crew readiness](../../04-luna-mvp-and-sol-infrastructure/human-rated-hlt/README.md).

## Goal

Make craft and orbital-structure human-rating, habitation, and occupant-capacity behavior depend on declared capabilities and explicit data semantics rather than specific unit names. Keep physical volume, atmosphere requirements, life-support functions, human-rating, and occupant capacity distinct.

## Owner-confirmed direction

- Code should recognize what an installed unit provides, not rely on a specific technology or unit name.
- A future habitation design should be usable without adding its name to hard-coded Ruby lists.
- Generic `capacity` must not automatically mean passenger or crew capacity.
- Whether habitation alone makes a craft human-rated, or whether separate life-support capabilities are also required, remains an owner decision.

## Open questions

- What current data convention should declare habitation, life-support, and occupancy capabilities?
- Which of those capabilities require an atmosphere, and which combination qualifies a craft as human-rated?
- How should designed occupant capacity be represented separately from storage or throughput capacity?
- Can craft and orbital structures share one capability evaluator rather than maintain parallel name checks?
- Which existing volume and pressurization fallbacks remain necessary for supported legacy records?

## Relationship to HLT Mk1 mission planning

This is broader cross-craft architecture research. It is not the immediate HLT Mk1 crew-fit task and must not block that mission-specific planning. The HLT Mk1 onboard habitat and crew-readiness task is tracked in the Phase 04 Luna workstream and is sequenced before the human-rated HLT Mk1 mission.

## Recommended dispatch

When this broader architecture work is selected, start with the read-only task:

- [Research capability-based craft human-rating and habitation](2027-01-01-LOW-RESEARCH-CRAFT-HUMAN-RATING-AND-HABITATION-CAPABILITIES.md)

The research must revalidate current source and inspect owner-local operational data where available. It should present the habitat-alone versus separate-life-support alternatives for owner decision, then recommend small implementation tasks with RSpec coverage. Do not dispatch implementation from this workstream before that decision.

## Scope boundary

This workstream does not change the GCC satellite, rename or retire the existing habitat data file, redesign life-support simulation, or authorize application/data changes. It remains deferred as a separate cross-craft architecture workstream; it does not block the HLT-specific crew-fit planning.
