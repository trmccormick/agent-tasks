# Visual Asset Generation and Presentation

This draft workstream reconciles visual-asset generation, asset delivery, and Catalog/Blueprint UI presentation against the current GalaxyGame wiki and repository.

It is a planning and review area, not a dispatch queue. Tasks remain drafts until reviewed and approved.

## Boundaries

- Completed blueprints and operational data are authoritative inputs; visual generation consumes them and does not repair or invent their technical contents.
- Keep visual definitions, generated representations, runtime asset delivery, and Catalog/Blueprint presentation as distinct layers.
- Use the RH-400 comprehensive visual package as the reference presentation standard.
- Do not assume operational JSON, blueprint files, or generated image assets are present in Git. Confirm their actual storage and delivery contract before writing tasks that depend on them.
- Keep surface sprites, biome tiles, terrain tiles, catalog renders, and inventory icons distinct where their contracts differ.
- Do not dispatch work from this folder without explicit approval.

## Current priority and explicit deferral — 2026-12-29

The current owner-selected Rake execution work and JSON/data-contract work take priority. This entire visual-asset workstream remains deferred behind those efforts. Its tasks are planning/review records only: do not dispatch, implement, run image-generation experiments, or start parallel asset work unless the owner separately selects it. Asset generation is not a prerequisite for the current Rake or JSON work and must not block it.

When resumed, the future production purpose is to supply approved visual representations to GalaxyGame. The most immediate consumer is the planetary Surface view; Catalog/Blueprint views are another important consumer, followed by inventory and other representations as their needs are established. Keep image production, runtime asset delivery, Catalog/Blueprint data presentation, and surface sprite consumption as distinct responsibilities.

The RH-400 comprehensive package remains the principal visual-quality/package reference. Its engineering blueprint is specifically the benchmark for technical drawing quality and orthographic composition. The image itself supplies visual linework; displayed dimensions, specifications, units, labels, callouts and other changeable values must come from authoritative JSON through a separate data-driven presentation layer. See the active Visual Bible and Catalog/Blueprint wiki pages for the owner-confirmed rule.

## Workstream map and maintained candidates — PAUSED, NOT DISPATCHED

These candidates remain valid planning/review records, not active work or a dispatch order:

1. **Terrain/biome asset-path contract** — [2026-12-06 draft](2026-12-06-HIGH-BUG-FIX-TERRAIN-BIOME-ASSET-PATH-CONTRACT.md). Reconcile renderer URLs, filesystem roots, controller/configuration paths, and RSpec expectations. It supersedes the [Aug 23 missing-image task](../../../review/deferred-cleanup/2026-08-23-LOW-BUG-FIX-MISSING-BIOME-TERRAIN-TILE-ASSETS.md), now marked superseded after the original restoration/mount incident was completed. This is not permission to regenerate artwork.
2. **RH-400 / Luna Transport visual consistency** — [controlled test draft](2026-12-11-LOW-RESEARCH-RH400-LUNA-TRANSPORT-VISUAL-CONSISTENCY-TESTS.md). Owner-and-ChatGPT future work. It includes the RH-400 blueprint first-pass quality benchmark and the separation of generated linework from JSON-driven annotations. Gemini remains optional and must receive the actual source packet; it has no Git access.
3. **AssetRegistry artifact-path spec isolation** — [validation-support draft](../validation-support/2026-12-06-MEDIUM-TEST-FIX-ASSET-REGISTRY-PATH-SPECS.md). Kept in validation-support because it is a focused test-isolation concern, not an image-generation task.
4. **Surface manifest integration and verification** — consolidated in [the surface asset task](2026-12-30-MEDIUM-FEATURE-SURFACE-MANIFEST-ASSET-INTEGRATION-AND-VERIFICATION.md). It preserves the original C5 → D3 dependency as ordered implementation and verification phases. The B3 manifest direction is the contract to verify; the current renderer's fixed legacy sprite loading is a known gap. Do not enable/re-crop legacy placeholder sprites or substitute catalog images for surface sprites. The original C5 and D3 review records remain in `tasks/review/deferred-cleanup/` as historical evidence.
5. **Catalog image-serving containment** — the nested [A/B/C sequence](catalog-image-containment/README.md) is a separate security concern: A core real-path containment, B symlink regression coverage after A, C authentication-first HTTP verification after A. None authorizes dispatch by itself.
6. **Catalog identity and index/detail presentation** — keep the four review records separate under `tasks/review/deferred-cleanup/`; they are not one implementation task:
   - **D1 — AssetRegistry boundary:** the original verification-only task is stale as a dispatch artifact. B1/C1 are recorded complete, but the later source review found a distinct boundary discrepancy: `AssetRegistry` is in the Rails service tree, defaults artifact paths into `docs/`, performs filesystem discovery, and is instantiated by `CatalogService#catalog_data`. The current evidence is static; actual route/environment behavior and focused spec execution were not verified. D1 is therefore a future boundary verification item, not evidence that B1/C1 mapping is verified end-to-end.
   - **Blueprint-to-asset identity research (October 16):** this is a separate, still-valid contract-design prerequisite. B2 distinguishes `blueprint_id` from canonical `asset_id`; the current controller references a missing `find_asset_by_blueprint_id`, while `AssetRegistry#resolve` accepts `asset_id` and the controller fallback is RH-400-specific. No general mapping contract is approved. The existing research task already defines a read-only evidence phase and human-approval stop; do not create a duplicate draft or implement/infer a mapping.
   - **D2 — I-beam detail view:** the old task asks only for verification, but that assumes the Component view case exists. The C4 task is marked completed, yet its completion-report fields remain placeholders; the separate October 8 C4 synthesis documents Visual Profile resolution and its 72 passing AssetRegistry examples, not I-beam controller/view integration. NEEDS_REVIEW records no generic identity path or I-beam controller/view test. Do not treat the C4 label or Visual Profile synthesis as proof that the I-beam view was delivered. If this work is later prioritized, define a bounded implementation/integration task after the identity contract is resolved, preserving B2's Components = Blueprint + Visual only rule.
   - **Catalog index image resolution (October 13):** remains blocked on the identity contract plus independent runtime metadata, primary `catalog_render` selection, and safe-serving prerequisites. Do not promote its implementation task until each prerequisite is resolved.

   The 2026-12-06 owner-intent note about future blueprint/variant/fit viewing belongs to `06-gameplay-economy-and-ui`, not this image-generation workstream, and explicitly authorizes no UI, API, code, or data changes.
7. **Terrain visual quality / Map Studio** — the April terrain-quality investigation remains in `tasks/review/deferred-cleanup/` under Map Studio/terrain-generation capability definition. It is not the same problem as the terrain/biome asset-path draft and should not be duplicated here.
8. **PromptCompiler standalone execution** — [2026-09-06 review task](../../../review/deferred-cleanup/2026-09-06-HIGH-FEATURE-ASSET-GENERATION-STANDALONE-EXECUTION.md) remains deferred as future asset-pipeline validation. It concerns proving that the existing development-time tooling can produce a real prompt from current RH-400 source files; no launcher/environment or end-to-end result was verified in the 2026-12-11 review. This is not a prerequisite for the manual owner-supplied-blueprint workflow and must not be made a blocker for current Rake or JSON work. Re-check source paths and environment only when the owner prioritizes pipeline tooling; no replacement draft is needed now.

## Historical evidence and owner decision

The July 31 missing-asset incident is distinct from the current terrain/biome path-contract draft. The July restoration task and August handoff record the restoration/mount correction as completed. The two remaining follow-ups—disposition of the three procedural placeholder generators and verification of the missing-binary/visual-asset stop-and-ask guardrail—are consolidated in [the 2026-12-30 reconciliation draft](2026-12-30-LOW-MAINTENANCE-RECONCILE-PLACEHOLDER-SPRITE-GENERATORS-AND-ASSET-STOP-GUARDRAIL.md). That task is inspection and recommendation only: it does not authorize running, deleting, moving, or modifying the scripts, and it does not authorize changing global or project policy. Any owner decision or policy edit remains a separate approval.


Legacy image guides, the Icon Bible proposal, and the fixed 16-sprite proposal remain under `references/` as historical evidence, not current contracts. Their old style rules, fixed sprite mappings, manufacturing-origin treatments, and generated/saved statuses must not override the active wiki.

## Review intake and dependencies

The 2026-12-11 migrated legacy review register in `NEEDS_REVIEW.md` contains the asset-related subsections 12–17. They remain distinct unresolved records and are mapped as follows:

- **12 — AssetRegistry development-time/runtime boundary:** retained in review as the D1 discrepancy; no runtime behavior or production failure has been established by the static review.
- **13 — Catalog I-beam detail view:** retained in review as the D2/C4 history and generic identity-resolution gap; no new implementation draft is created until capability-definition work is prioritized.
- **14 — Surface asset integration:** the C5 → D3 work is now captured in the consolidated [surface manifest task](2026-12-30-MEDIUM-FEATURE-SURFACE-MANIFEST-ASSET-INTEGRATION-AND-VERIFICATION.md). The original subsection and C5/D3 files remain as historical evidence; this does not authorize dispatch.
- **15 — Catalog image containment:** tracked separately in the A/B/C security sequence below; do not fold it into image generation or catalog identity work.
- **16 — Catalog index image resolution:** retained in review because its Phase 1 synthesis correctly stopped on unresolved identity, runtime metadata, primary-render selection, and safe-serving prerequisites.
- **17 — Blueprint-to-AssetRegistry identity:** retained in review because no general deterministic mapping contract is implemented or approved.

The 2026-11-21 geosphere terrain-layer entry is a broader shared terrain/data-contract review, not a visual-asset task. The active geosphere wiki already records the current generation/persistence paths, GeoTIFF and hybrid-biome behavior, TerrainDataBuilder's presentation role, and the condition-driven/world-agnostic asset direction; the remaining intake questions require source/runtime reconciliation across Planetary, Surface, and Settlement views. Keep the older TerrainDataBuilder gameplay-field export task and the September three-layer view-data audit in review until reconciled against that current wiki and the current view names. Do not move them here: they concern world-data and view contracts, not the visual image path.

The 2026-12-06 terrain/biome asset-path draft is the single active task for this cluster: it concerns filesystem roots, configured URLs, serving/mount behavior, and renderer/spec agreement. The older 2026-08-23 missing-biome/terrain task was explicitly superseded by this draft and moved from `review/deferred-cleanup/` to `review/superseded/`; do not re-review or revive it. The December 28 optional finding about restoring a meaningful public asset-path/mount spec is folded into this same draft and is not a separate task. The draft does not establish the canonical geosphere schema, decide biome/hydrosphere ownership, or authorize terrain/biome artwork generation. The April terrain-quality investigation is a separate Map Studio/terrain-generation review. The 2026-12-06 blueprint catalog/variant/fit owner-intent note is tracked separately in `06-gameplay-economy-and-ui`; it is future player-facing capability planning and explicitly does not authorize UI, API, code, or data changes. Keep these boundaries clear and do not remove historical intake material merely because the visual-asset workstream is deferred.

## Authority

See the production entry point and reusable owner prompt:
https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/visual_asset_generation_and_image_bible.md

See the Player-facing Catalog/Blueprint and RH-400 reference page:
https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/06_catalog_blueprint_and_visual_assets.md


## Catalog image containment security sequence

The nested catalog-image-containment folder holds three owner-review drafts for the existing catalog image endpoint: A (core real-path containment and regular-file validation), B (symlink regression coverage after A), and C (authentication-first HTTP verification after A; independent of B). This is a separate asset-delivery/controller security concern within Catalog/Blueprint presentation, not a new image-generation architecture or a current simulation/backend workstream. It does not authorize dispatch or implementation. Keep it separate from the terrain/biome asset-path investigation and the AssetRegistry spec-isolation task.

## Legacy image-asset guide and current sequencing

The June 17 image-assets document has been moved to references/2026-06-17-LEGACY-IMAGE-ASSET-STYLE-AND-INVENTORY-REFERENCE.md. It preserves historical prompt examples, style proposals, component lists, and local asset inventory notes, but none of its saved/generated statuses or detailed manufacturing-origin rules should be treated as current authority without checking the current blueprint and owner-confirmed design.

**Current sequencing:** visual/sprite work is paused, not stale. Complete blueprints and relevant StarSim data first; visual generation consumes those authoritative inputs. The RH-400 prototype sample leads and drives Catalog/Blueprint UI design, so a complete asset library is not a prerequisite for shaping those views. Keep this folder as a planning/review area, not a dispatch queue.

## Generic surface-improvement overlays — reference only

The July 13 proposal is preserved at references/2026-07-13-LEGACY-GENERIC-TERRAIN-IMPROVEMENTS.md. Its overlay inventory, tile sizing/stacking, Layer 3.5, faction tinting, asset paths, and terrain_data.improvements schema are not approved contracts. Reconcile any future design against Map Studio and the current settlement/structure/facility/unit hierarchy. Surface overlays present authoritative data; they do not create a second gameplay-object model or implement mechanics. No sprites are being generated from this reference now.

## Image Bible and prompt-development work — documentation maintained; production deferred

The Image Bible / Visual Bible and asset prompts are owner-directed work, not abandoned or superseded. The owner and ChatGPT developed the prompts and Bible together and used controlled Gemini generation tests to compare consistency across generated assets. Documentation review has resumed, but production image generation and prompt experiments remain deferred behind the current Rake execution and JSON/data-contract work.

The GalaxyGame wiki's [Visual Bible & Blueprint-Driven Image Production](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/visual_asset_generation_and_image_bible.md) page is the concise production entry point. When this work is resumed, the owner supplies the authoritative blueprint JSON and uses the short reusable prompt there; the assistant reads the linked standards and generates the applicable package as individual saveable images. The catalog is one five-view sheet (two large upper views and three smaller lower views); the other deliverables remain separate images. The RH-400 comprehensive package remains the reference example, especially for engineering-blueprint drawing quality.

The current owner-confirmed data rule is that generated images provide visual content only; dimensions, specifications, units, labels, and other changeable values are composed separately from authoritative JSON. Preserve the Gemini comparison runs and frozen prompts as experimental evidence. Refine the existing Bible and prompts only through controlled comparisons when this work is selected; distinguish validated findings from experimental guidance and unimplemented pipeline concepts. Do not turn the simple owner workflow into a requirement to run the development-time PromptCompiler. The separate July global Asset Registry proposal remains superseded and should not be conflated with the Image Bible.



## Low-priority RH-400 / Luna Transport consistency test — draft, paused

The owner-directed 2026-12-11 review exposed a component-level identity drift: a generated RH-400 track close-up did not match the track assembly in the approved five-view catalog. The generated part was plausible but represented different track-link geometry, wheel arrangement/scale, hub treatment, and side protection. The owner also clarified that physical craft identifiers and approved corporate/manufacturer logos are legitimate object markings, distinct from presentation text; corporate logos are versioned, and approved legacy marks may remain on older craft.

The existing Visual Bible was updated to require component close-ups to remain faithful to the approved parent catalog and blueprint, and to preserve approved identity markings/logo versions without inventing branding. The core asset package and optional/future deliverables are also recorded there.

A bounded follow-up test is recorded in [2026-12-11-LOW-RESEARCH-RH400-LUNA-TRANSPORT-VISUAL-CONSISTENCY-TESTS.md](2026-12-11-LOW-RESEARCH-RH400-LUNA-TRANSPORT-VISUAL-CONSISTENCY-TESTS.md). ChatGPT's ongoing ownership, resumption, and priority instructions are kept separately in the [RH-400 / Luna Transport ChatGPT working notes](rh400-luna-transport-visual-consistency/README.md). It uses RH-400 and Luna Transport as validation objects, tests the four core assets individually, and starts component-detail validation with the known RH-400 track mismatch before attempting a comparable Luna Transport feature. It preserves the existing Gemini experiments and requires controlled prompt comparisons and evidence recording.

**Ownership and scheduling:** low priority, draft only, paused, and not a dependency for the current deployment sequence. This is for the owner and ChatGPT to work through together, not a Claude/Grok assignment. Gemini may optionally be used for prompt/image-generation comparisons, but it has no Git access; the owner and ChatGPT must supply the complete prompt, relevant documentation excerpts, blueprint JSON, and approved reference images directly for each test. Revisit only when the owner chooses to resume it.

## Legacy unit-sprite generation proposal

The July 19 proposal is preserved at references/2026-07-19-LEGACY-UNIT-SPRITE-GENERATION-PROPOSAL.md. Its fixed 16-sprite map, 256px outputs, direct sprite_00–sprite_15 replacement, and Icon Bible/Asset Registry dependencies are not current contracts. The surface renderer should consume the B3 manifest keyed by unit identity. Existing legacy sprites remain placeholders; do not re-crop, replace, or enable them as production assets. Revisit only after current blueprints, operational data, and relevant StarSim inputs are complete.
