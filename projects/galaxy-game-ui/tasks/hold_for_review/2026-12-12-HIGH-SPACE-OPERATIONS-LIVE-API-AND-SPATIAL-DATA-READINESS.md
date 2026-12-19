---
status: draft
resume: false
priority: HIGH
type: architecture
system_domain: PLAYER SPACE
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-12
---

# Space Operations live API and spatial data readiness

## Agent dispatch interface

**DRAFT ONLY — NOT DISPATCHABLE.** This is a read-only cross-repository architecture review. Do not modify the GalaxyGame application, UI prototype, API, models, serializers, fixtures, views, JavaScript, wiki, or task files. Do not implement endpoints or replace mock data. No commit or push is authorized.

## Objective

Determine the minimum data contract and integration sequence for galaxy-game-ui to display the HLT Prototype's actual orbital, surface, and operational state using data exposed by the GalaxyGame application.

The UI is a presentation and monitoring client. GalaxyGame remains authoritative for simulation state, spatial positions, communications, reports, robot activity, and AI Manager decisions. The UI must not invent orbital trajectories, surface coordinates, message delivery, or operational events.

Design authority:
- GalaxyGame wiki: Player View Architecture and Space and Surface Operations.
- GalaxyGame wiki: HLT Prototype Demonstration.
- GalaxyGame current application models/services and actual persisted data.
- Existing galaxy-game-ui Space Operations prototype and its clearly labeled fixtures.

## Intended views

### Orbital view

Show the GCC mining/communications satellite in its actual orbit around Luna, with its reported current position and operational/communications state. Determine which authoritative simulation fields exist and which are missing. Orbital data must be interpretable using a defined reference frame, epoch, units, and source/provenance. Do not substitute schematic rings or a location label for a physical orbit; schematic fallback visuals must be clearly identified as non-authoritative.

### Surface view

Show the Luna settlement at its actual surface location, with markers for the landed HLT, robots, and deployed equipment. The view should reflect asset movement and changing settlement state as operations progress. Identify whether current persisted records provide coordinates, location identifiers, settlement associations, and timestamps sufficient to locate each asset. Do not invent default coordinates when the source is missing.

### Operational event scrollers

The UI should eventually display the same structured events validated in GalaxyGame logs: asset deployment, base reports, communication lifecycle, robot task progress/results, and AI Manager decisions. Current-state snapshots and event history are separate data needs. Identify whether the source supports ordered events, event identity, timestamps, source/destination, delivery/processing status, and useful summaries.

## Review tasks

1. Inspect existing Space Operations views, JavaScript, adapters, fixture data, and UI wiki requirements. Distinguish current mock behavior from agreed future behavior. Reconcile the EVE Dashboard-inspired presentation direction and the selected JavaScript reference/porting examples documented in `docs/wiki/javascript-reuse-and-porting-plan.md`. Identify which examples or adaptations actually exist, what behavior they demonstrate, and what remains reference-only. Treat them as examples to tune against a working GalaxyGame API, not as a source of domain logic or an approved API contract.
2. Inspect GalaxyGame API conventions and the source models/services for craft, satellites, celestial/orbital state, surface locations, settlements, units/robots, communications, reports, and AI Manager decisions.
3. Map each intended UI field to an authoritative source, or mark it missing/unverified. Do not create a new schema merely to satisfy the UI.
4. Propose the smallest read-only API surface needed for the prototype: current-state resources and event/report retrieval. Identify authentication/authorization and freshness considerations from existing application conventions.
5. Explain how the UI can switch progressively from fixtures to the live API through an adapter boundary without breaking the visual prototype.
6. Identify which spatial data is authoritative, which is only schematic, and what additional simulation work must precede accurate rendering.
7. Recommend a dependency order: simulation state/event production first, API exposure second, live UI adapter and scrollers third, spatial rendering from authoritative orbital/surface data as available.
8. Keep the HLT prototype as the acceptance scenario. Do not design a universal API for every future mission or system.

## Boundaries

- Read-only review only. No code, API, schema, fixture, view, or JavaScript changes.
- Do not hardcode the HLT's current coordinates or orbit into the UI.
- Do not have the UI calculate or simulate authoritative orbital mechanics or robot movement.
- Do not treat the current UI fixtures or EVE Dashboard JavaScript data assumptions/endpoints as an approved API contract.
- Do not port or tune EVE-derived interactions against invented operational data as though it were live. Keep the examples clearly separated from authoritative API data until a working API slice is available.
- Do not build the two-depot scenario or generic Mission V2 runtime as a dependency.
- Do not assume a report has reached Earth because it exists in a Luna database record.
- Do not bypass communications delay by exposing a remote base's live state as if it were instantly available to Earth. Clearly distinguish local simulation state from information received at the Earth-side monitoring context.
- Do not dispatch or promote this draft without owner review.

## Deliverable

Create a concise cross-repository findings report under projects/galaxy-game-ui/summaries/ containing:

1. A field-by-field source map for orbital, surface, operational, report, communication, and AI Manager data.
2. Current API capabilities and missing endpoints/data sources.
3. A proposed minimal read-only API contract, explicitly labeled proposal and grounded in existing source fields.
4. A fixture-to-live adapter transition plan, including how the EVE Dashboard-inspired JavaScript examples will be tuned against a working API without importing EVE-specific domain assumptions.
5. A view-by-view data readiness assessment and spatial-data limitations.
6. A dependency-ordered implementation plan and acceptance criteria.

No implementation or commits are authorized.