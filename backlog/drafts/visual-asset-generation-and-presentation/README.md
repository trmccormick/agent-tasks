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

## Existing draft candidates — PAUSED, NOT DISPATCHED

The following candidates remain valid but are not active work or a dispatch order. The visual/UI workstream is paused while the required blueprints and relevant StarSim data are completed. Revisit these candidates only when the owner resumes this workstream:

1. Reconcile terrain and biome renderer asset URLs, filesystem roots, and RSpec expectations. The Dec 6 full-suite run exposed a large cluster of asset-integrity failures; code inspection found conflicting path conventions.
2. Review AssetRegistry artifact-path tests for filesystem isolation. The current tests write into Rails data directories without ensuring those directories exist, which may make results depend on local untracked data setup.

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

## Image Bible and prompt-development work — documentation review resumed 2026-12-11

The Image Bible / Visual Bible and asset prompts are active owner-directed work, not abandoned or superseded. The owner and ChatGPT developed the prompts and Bible together and used controlled Gemini generation tests to compare consistency across generated assets. This work was paused while StarSim, deployment, and blueprint/operational-data priorities were addressed; the owner has now resumed review of the production workflow and wiki.

The GalaxyGame wiki's [Visual Bible & Blueprint-Driven Image Production](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/visual_asset_generation_and_image_bible.md) page is the concise production entry point. The owner supplies a blueprint JSON and uses the short reusable prompt there; the assistant reads the linked standards and generates the complete applicable package as individual saveable images. The catalog is one five-view sheet (two large upper views and three smaller lower views); the other deliverables remain separate images. The RH-400 comprehensive package remains the reference example.

Preserve the Gemini comparison runs and frozen prompts as experimental evidence. Continue refining the existing Bible and prompts only through controlled comparisons where needed; distinguish validated findings from experimental guidance and unimplemented pipeline concepts. Do not turn the simple owner workflow into a requirement to run the development-time PromptCompiler. The separate July global Asset Registry proposal remains superseded and should not be conflated with the Image Bible.



## Low-priority RH-400 / Luna Transport consistency test — draft, paused

The owner-directed 2026-12-11 review exposed a component-level identity drift: a generated RH-400 track close-up did not match the track assembly in the approved five-view catalog. The generated part was plausible but represented different track-link geometry, wheel arrangement/scale, hub treatment, and side protection. The owner also clarified that physical craft identifiers and approved corporate/manufacturer logos are legitimate object markings, distinct from presentation text; corporate logos are versioned, and approved legacy marks may remain on older craft.

The existing Visual Bible was updated to require component close-ups to remain faithful to the approved parent catalog and blueprint, and to preserve approved identity markings/logo versions without inventing branding. The core asset package and optional/future deliverables are also recorded there.

A bounded follow-up test is recorded in [2026-12-11-LOW-RESEARCH-RH400-LUNA-TRANSPORT-VISUAL-CONSISTENCY-TESTS.md](2026-12-11-LOW-RESEARCH-RH400-LUNA-TRANSPORT-VISUAL-CONSISTENCY-TESTS.md). ChatGPT's ongoing ownership, resumption, and priority instructions are kept separately in the [RH-400 / Luna Transport ChatGPT working notes](rh400-luna-transport-visual-consistency/README.md). It uses RH-400 and Luna Transport as validation objects, tests the four core assets individually, and starts component-detail validation with the known RH-400 track mismatch before attempting a comparable Luna Transport feature. It preserves the existing Gemini experiments and requires controlled prompt comparisons and evidence recording.

**Ownership and scheduling:** low priority, draft only, paused, and not a dependency for the current deployment sequence. This is for the owner and ChatGPT to work through together, not a Claude/Grok assignment. Gemini may optionally be used for prompt/image-generation comparisons, but it has no Git access; the owner and ChatGPT must supply the complete prompt, relevant documentation excerpts, blueprint JSON, and approved reference images directly for each test. Revisit only when the owner chooses to resume it.

## Legacy unit-sprite generation proposal

The July 19 proposal is preserved at references/2026-07-19-LEGACY-UNIT-SPRITE-GENERATION-PROPOSAL.md. Its fixed 16-sprite map, 256px outputs, direct sprite_00–sprite_15 replacement, and Icon Bible/Asset Registry dependencies are not current contracts. The surface renderer should consume the B3 manifest keyed by unit identity. Existing legacy sprites remain placeholders; do not re-crop, replace, or enable them as production assets. Revisit only after current blueprints, operational data, and relevant StarSim inputs are complete.
