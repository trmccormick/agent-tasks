---
status: draft
resume: false
priority: MEDIUM
type: feature
system_domain: PLAYER / PLANETARY VIEW
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-30
---

# Player Planetary view — replace mock display data with controller payload

## Objective

Replace the hardcoded mock Earth definition values in the existing Player Planetary controller/view data path with a focused display payload assembled by Rails from verified main GalaxyGame source data, while preserving the existing Planetary renderer and presentation.

This is a UI data-integration task. It does not create a production API or duplicate authoritative source lookup in browser JavaScript.

**DRAFT ONLY — NOT APPROVED FOR DISPATCH.**

## Current source evidence

- The Player Planetary route, controller action, view, and JavaScript renderer already exist.
- `PlayerController#planetary` currently constructs hardcoded mock Earth values and a large inline terrain grid. This remains a prototype fixture path, not authoritative data.
- The UI already has `Lookup::StarSystemLookupService`, used by the Space controller to read main-app system JSON through configured data paths. Its existence does not prove that it supplies all Planetary fields or that a production API exists.
- The old standalone `2026-11-19-HIGH-PORT-JSON-LOOKUP-SERVICES.md` task is already marked superseded/merged into the landing-page/system-overview task. It is not an independent prerequisite for this work.
- The existing mock terrain grid and planetary definition values may have different authoritative sources. Do not assume the Sol system JSON supplies terrain, live simulation state, or every displayed planetary value.

## Scope

1. Re-inspect the current Planetary controller, view, renderer, existing lookup service, configured JSON roots, source Sol/Earth data, and relevant main-app data definitions.
2. Map each currently displayed field to an actual authoritative source, or explicitly mark it as prototype-only/unavailable. Do not infer a source based on a matching label.
3. Build a focused controller display payload from fields that are actually present and relevant. Reuse the existing lookup/service boundary where appropriate; do not add a second generic JSON reader or make browser JavaScript source-aware.
4. Keep the controller-to-renderer payload independent of whether Rails obtains its source from local JSON today or an API later.
5. Replace mock Earth definition values only where verified source fields exist. Keep terrain and dynamic simulation state separate unless their actual source and semantics are established.
6. Preserve the existing Planetary layout, renderer, layers, and interactions. Do not use this task for a broad visual redesign or renderer rewrite.
7. Keep mock-only or missing fields explicitly labeled as such; do not present them as authoritative.

## Boundaries

- Rails controller/service code supplies the prepared payload; browser JavaScript must not read source JSON, filesystem paths, or Sol's nested data structure.
- No production API implementation, broad backend expansion, models, migrations, persistence, or simulation logic.
- No invented planetary values, terrain, overlays, coordinates, or live state.
- Do not change main-app source data or generate assets as part of this task.
- Do not assume the landing-page task's display payload is automatically the correct Planetary payload.

## Acceptance criteria

- [ ] Every Planetary display field is mapped to an inspected source or clearly labeled mock/unavailable.
- [ ] Earth definition values are sourced from verified main-app data where those fields exist.
- [ ] The controller passes a focused display payload to the existing renderer.
- [ ] Browser JavaScript contains no source-file lookup or source-specific path logic.
- [ ] Terrain and dynamic simulation state remain separate from static system/body definition data unless an authoritative source is verified.
- [ ] Missing fields are not fabricated or shown as authoritative values.
- [ ] Existing renderer/layer behavior and reviewed layout remain intact.
- [ ] Focused tests and running-page visual verification are recorded.

## Dependencies and sequencing

- **Prerequisite:** verify the current `Lookup::StarSystemLookupService` and source JSON path configuration, then map the actual Planetary fields. This does not require reviving the superseded standalone lookup task.
- **Related:** landing-page/system-overview task may share the lookup service but is not a blanket prerequisite; establish the Planetary payload independently.
- **Blocked by:** any missing authoritative source field that is essential to the intended presentation. Report it instead of fabricating a replacement.
- **Blocks:** a later live/API-backed Planetary adapter only if the source contract discovered here is suitable.

## Stop conditions

Stop and report if the source data conflicts with the main wiki, if the source field semantics are unclear, if terrain/live-state sources cannot be established, or if the change would require a new backend/API/schema/simulation capability. Do not infer or approve a new data contract.

## Completion evidence

Record field-by-field source mapping, exact controller/service/view/renderer files changed, payload shape, mock-only and unavailable fields, focused test commands/results, browser/network checks, screenshot evidence, and remaining API questions. No commit or push without separate explicit authorization.
