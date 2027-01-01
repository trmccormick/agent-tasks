---
status: draft
resume: false
priority: MEDIUM
type: feature
system_domain: PLAYER / PLANETARY VIEW
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-31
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

## Reconciliation addendum — 2026-12-31

### Verified current-source findings

- `PlayerController#planetary` still hardcodes all body summary values, atmosphere/biosphere/geosphere/hydrosphere panels, and the entire elevation/biome/resource grid. This remains prototype data.
- `app/views/player/planetary.html.erb` independently hardcodes the header temperature as `288.0` and repeats temperature/atmosphere values in the `monitor-data` JSON. Replacing controller assignments alone would leave stale mock values. The view also serializes a `planet_data` object and top-level fields consumed by the existing renderer.
- `Lookup::StarSystemLookupService` already reads curated and generated system JSON through `GalaxyGame::Paths::STAR_SYSTEMS_PATH` and `GENERATED_STAR_SYSTEMS_PATH`. Its `fetch` method returns the authored system record and preserves nested source keys while adding source metadata. It is a suitable existing lookup boundary to investigate; it is not a Planetary body/terrain service or a production API.
- The UI service's Sol lookup prefers `sol.json` over `sol-complete.json`. The main-app service has the same preference. Do not silently change that selection as part of this task.
- `GalaxyGame::Paths` resolves its JSON root from `GALAXY_JSON_DATA_PATH` when configured, otherwise to the UI app's `app/data`. The development Compose mount is the expected way to expose main-app JSON, but actual runtime path resolution and available files have not been verified in this review.
- Main-app astronomy schema documentation defines body `radius` in meters, `surface_temperature` in Kelvin, and `gravity` in m/s². The current Planetary header displays radius in meters and gravity in Earth-gravity units (`g`), so gravity requires an explicit unit conversion before display. Do not treat a source m/s² value as an Earth-gravity multiplier.
- The owner-supplied Sol fixtures were subsequently inspected directly; their Earth fields are documented in the fixture comparison below. This does not verify which bytes are mounted in the UI runtime.

### Supplied Sol fixture comparison — 2026-12-31

The owner supplied and the review directly inspected both `sol.json` and `sol-complete.json`. These are intentionally different fixture sizes, not competing definitions of the intended dataset:

- `sol.json` is the smaller testing fixture. Its `celestial_bodies` value is an object grouped into four arrays (`terrestrial_planets`, `major_moons`, `gas_giants`, and `dwarf_planets`), with 16 bodies total.
- `sol-complete.json` is the fuller fixture. Its `celestial_bodies` value is a flat array with 49 bodies.
- Both contain exactly one Earth record identified by `EARTH-01`. The Earth records are identical for the Planetary fields reviewed here. The only additional Earth keys in `sol-complete.json` are `magnetosphere_radius_km` and `magnetosphere_strength`.
- The UI and main-app lookup services currently prefer curated `sol.json` and use `sol-complete.json` as fallback for Sol. The main-app service comments describe `sol.json` as the scaled-down testing version. Record this as current implementation behavior, not an approved source-selection policy: the fuller current file is the more complete reference, while the slim file is a test subset. Do not silently change lookup behavior in this UI task, and do not treat the smaller body inventory as a missing-data defect.

The preferred testing fixture `sol.json` therefore directly confirms the following Earth source fields as well:

- Body: `name`, `identifier`, `type`, `radius: 6371000.0`, `surface_temperature: 288`, and `gravity: 9.82`. The main-app schema's documented units remain the governing unit reference: radius in meters, temperature in Kelvin, and gravity in m/s².
- Atmosphere: `atmosphere_attributes.pressure: 1.0`, `total_atmospheric_mass: 5.15e18`, and `composition` as an object keyed by gas with nested `percentage` values. The record also has top-level `known_pressure: 1.0`. It does not provide a separate `atmosphere_attributes.temperature` field.
- Biosphere: `biodiversity_index: 1.0`, `estimated_species_count: 8700000`, and arrays for `primary_producers`, `consumers`, and `decomposers`. It does not provide the mock UI's `habitability` percentage or a single `life_forms` string.
- Geosphere: `geological_activity: 70`, `tectonic_activity: true`, and `total_core_mass: 1.4e24`. The field is `total_core_mass`, not the mock UI's `core_mass`.
- Hydrosphere: `total_hydrosphere_mass: 1.386e21`, `composition` as an array of `{compound, percentage}` records, and `state_distribution` with liquid/solid/gas values of 71.0/2.0/0.5. The record does not supply the mock UI's `total_liquid_mass` or a direct `liquid_coverage` field. The state-distribution values sum to 73.5; preserve the source values and do not normalize or reinterpret them without a domain decision.
- No terrain elevation, biome, resource, rainfall, or temperature grid appears in this Earth record.

**Runtime caveat:** the supplied `sol.json` is the preferred file according to the current lookup implementation, and its Earth record now clears the fixture-level static-field inspection gate. However, the actual configured JSON root, mounted file contents, and runtime-selected source have not been verified in the running UI environment. Keep that runtime check separate from the fixture comparison.

This comparison removes the need to block candidate static Earth field mapping on inspecting a different fixture: the smaller testing fixture already contains the same reviewed Earth fields. Terrain remains a separate unresolved source. Keep unsupported UI concepts unavailable/mock rather than synthesizing values from adjacent fields.

**Source-role versus lookup-selection note:** the main-app reference document `docs/reference/ARCHITECTURE_ANSWERS_FOR_GROK.md` labels `sol-complete.json` as the complete/canonical Sol record and `sol.json` as partial/test ("DO NOT USE"). That wording describes the current fuller file relative to the testing subset; it does not mean the JSON is final, frozen, or immune to future schema/data changes. The owner expects future work to adjust and extend the JSON. In contrast, the current main-app and UI `StarSystemLookupService` implementations unconditionally prefer `sol.json` for Sol and describe it as the scaled-down testing version. This is a code/documentation selection-policy mismatch, not evidence that the slim fixture is the authoritative complete dataset. The current UI dev Compose mount is explicitly a read-only testing bridge, so using the subset there is consistent with its test role; do not generalize that preference into a production/canonical source rule. Treat `sol-complete.json` as the fuller current reference, not a finalized contract. No lookup code or source data was changed. Resolve the selection policy in its proper main-app/data integration context before any production API or lookup behavior is changed.

### Current mock-to-source mismatches — 2026-12-31

A fresh read of the current UI controller, view, and renderer confirms that the existing mock values are not simply renamed copies of the preferred fixture:

- The controller sets `@gravity = 1.0`, while the Earth source value is `gravity: 9.82` m/s². The header appends `g`, so a conversion or an explicit unit/display change is required.
- The controller's atmospheric mock uses `total_mass: 5.15e19`; the source has `atmosphere_attributes.total_atmospheric_mass: 5.15e18`. Its mock composition omits CO2 and H2O and uses Ar 0.93 rather than the source's Ar 0.9. The source has no separate atmosphere temperature field.
- The controller's biosphere mock uses `biodiversity: 65`, `habitability: 92`, and `life_forms: "Extensive"`. The source instead supplies a biodiversity index, species estimate, and producer/consumer/decomposer arrays. These are not equivalent measures; do not relabel or derive a habitability percentage.
- The controller's geosphere mock uses geological activity 50 and core mass 1.33e23. The source has geological activity 70 and `total_core_mass: 1.4e24`; its boolean key is `tectonic_activity`, not `tectonic_active`.
- The controller's hydrosphere mock uses `liquid_coverage: 71`, `primary_liquid`, and `total_liquid_mass`. The source instead has total hydrosphere mass, a composition array, and state distribution. The `liquid: 71.0` state-distribution entry must not automatically be treated as surface coverage.
- The view independently hardcodes the header temperature as 288.0 K and repeats temperature values in the serialized `monitor-data` payload. The renderer also contains fallback literals for temperature, atmospheric mass, core mass, and water coverage. Replacing controller assignments alone would leave stale mock data in the view/renderer path.

These differences identify mapping and presentation decisions, not a mandate to preserve the mock UI's current metrics. The implementation should display only source-backed measures with accurate labels/units, and explicitly mark unsupported concepts unavailable or mock. Do not create formulas to force source fields into the old mock metrics.

### Field/source disposition at this point

| Display or renderer input | Current UI source | Candidate authoritative source | Disposition |
|---|---|---|---|
| Body name and type | Controller literals | Earth entry identified by `EARTH-01` in selected Sol record | Fixture-verified in both supplied files; support the slim file's grouped category arrays and verify runtime-selected bytes |
| Radius | Controller literal | Earth record `radius: 6371000.0` | Fixture-verified in both files; schema documents meters; preserve meters and confirm runtime source |
| Gravity | Controller literal in Earth-`g` units | Earth record `gravity: 9.82` | Fixture-verified in both files; schema documents m/s²; convert for the current `g` display or change the display unit explicitly |
| Surface temperature | Controller and separate view/JSON literals | Earth record `surface_temperature: 288` | Fixture-verified in both files; schema documents Kelvin; remove duplicate view literals only after runtime source confirmation |
| Atmospheric pressure/composition/mass | Controller literals | `atmosphere_attributes.pressure`, `.total_atmospheric_mass`, `.composition`; top-level `known_pressure` | Fixture-verified in both files; preserve object-keyed composition and nested percentage values; confirm units before display |
| Biosphere biodiversity/habitability/life-forms | Controller literals | `biosphere_attributes.biodiversity_index`, `.estimated_species_count`, `.primary_producers`, `.consumers`, `.decomposers` | Fixture-verified in both files for biodiversity/species fields; no `habitability` or single `life_forms` field; don't fabricate |
| Geosphere activity/tectonics/core mass | Controller literals | `geosphere_attributes.geological_activity`, `.tectonic_activity`, `.total_core_mass` | Fixture-verified in both files; source key is `total_core_mass`, not `core_mass`; confirm mass display units/semantics |
| Hydrosphere coverage/liquid/mass | Controller literals | `hydrosphere_attributes.total_hydrosphere_mass`, `.composition`, `.state_distribution` | Fixture-verified in both files; no `total_liquid_mass` or direct `liquid_coverage`; preserve source distribution values (sum 73.5) |
| Elevation, biome, resource grids | Controller's inline mock grid | Terrain/geosphere operational data or an authoritative terrain artifact | Not present in either inspected Earth record; keep separate and unavailable until a real source is found |
| Dynamic planetary/simulation state | Current mock renderer inputs | Authoritative simulation state/service | Not established; out of scope for static system/body JSON lookup |

### Revised execution gate

The two supplied fixtures establish the static Earth field shape for review, and the preferred `sol.json` contains the same reviewed fields as `sol-complete.json`. Before implementation, verify the configured JSON root and runtime-selected file in the UI environment, then confirm that the loaded Earth record is located by its declared identifier/relationship and retains the inspected keys, types, and units. Separately trace the authoritative terrain artifact/service and determine whether a usable grid is already available to the UI. If runtime source or terrain data is absent or ambiguous, keep affected fields visibly unavailable/mock and report the dependency; do not create a replacement dataset or invent an API.

The first implementation slice, if runtime source inspection clears the gate, should be limited to static body fields actually present in the selected record and the corresponding controller-to-view/renderer payload. Do not fold terrain, biosphere/hydrosphere modeling, or live simulation into that slice without verified sources and semantics.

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
