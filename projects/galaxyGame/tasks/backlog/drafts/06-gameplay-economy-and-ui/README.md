# Gameplay, Economy, and UI

**Priority:** Ongoing supporting development; sequence by verified dependencies  
**Status:** Draft organization only; legacy intent retained for review

Collect surviving work related to player-facing gameplay, economy and markets, settlement interaction, views, and UI/asset systems.

Keep this work distinct from foundational StarSim and JSON corrections unless a verified dependency requires otherwise. Reconcile old tasks with the current UI prototype boundaries and the main GalaxyGame architecture before rewriting or dispatching.


## First task: capability definition

Before implementation tasks are drafted, define the phase's required gameplay, economy, market, settlement-interaction, view, UI, and asset capabilities; inventory existing code/data and the prototype boundary; identify dependencies and missing contracts; and derive bounded implementation and validation tasks. Keep independent workstreams concurrent where possible.

## Deferred legacy item — asset-generation pipeline validation

The legacy task `review/deferred-cleanup/2026-09-06-HIGH-FEATURE-ASSET-GENERATION-STANDALONE-EXECUTION.md` preserves a real future validation need: run the three existing asset-generation specs in a supported host-side environment and demonstrate a complete prompt generated from current RH-400 source files. The current tooling README documents a Ruby API call and an RSpec command, but the repository review has not verified either by execution; the tooling directory has no Gemfile or dedicated prompt-generation launcher. The separate RH-400 diagnostic scripts are not PromptCompiler launchers.

**Do not dispatch this item as part of the current build sequence.** It belongs after the gameplay/UI/asset capability-definition review establishes when the visual pipeline is needed. At that point, reconcile the legacy RH-400 paths and IDs against current blueprint, operational-data, visual-definition, and render-template files before writing a thin, current task. Do not create a duplicate draft now.

## Deferred Catalog/Blueprint identity and presentation prerequisites

The overlapping legacy D1, D2, October 16 identity-contract, and October 13 catalog-index tasks are consolidated in the visual-asset workstream draft `projects/galaxyGame/tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-HIGH-RESEARCH-CATALOG-IDENTITY-AND-REPRESENTATION-CONTRACTS.md`. Do not dispatch or independently re-review their old task files; they are retained under `tasks/review/superseded/` as historical evidence.

The consolidated research plan re-verifies the AssetRegistry development-time/runtime boundary, establishes whether a deterministic `blueprint_id` → canonical `asset_id` contract exists, checks runtime metadata and primary `catalog_render` selection, and reconciles the I-beam detail-view/C4 history and catalog-index dependencies. It is read-only research and contract planning, deferred behind owner-selected Rake execution and JSON/data-contract work. It does not authorize implementation or a mapping decision.

The current wiki page `docs/wiki/ui/06_catalog_blueprint_and_visual_assets.md` already records the B1/B2 boundaries and the static source findings. Preserve the rule that Components use Blueprint + Visual only, without Operational Data. The separate catalog image-serving A/B/C security sequence remains under `visual-asset-generation-and-presentation/catalog-image-containment/` and is not absorbed into the identity research task.

## Deferred surface asset work

The legacy D3 verification task is preserved at review/deferred-cleanup/2026-08-31-HIGH-DOCUMENTATION-ASSET-UI-D3-verify-surface-asset-integration.md. It is blocked by C5, which remains an uncompleted task in review/asset-ui. B3 defines the intended separation: transparent surface sprites are distinct from catalog renders, and the renderer composes terrain/background. The existence of a concept sheet or sprite test does not prove integration. Revisit C5/D3 only after gameplay/UI/asset capability definition establishes this as a priority; D3 must follow an actual C5 implementation and inspect the resulting runtime path.

## Deferred surface renderer implementation — C5

The legacy C5 implementation task is preserved at review/deferred-cleanup/2026-08-31-MEDIUM-FEATURE-ASSET-UI-C5-implement-surface-asset-integration.md. The current SurfaceView still loads a fixed 16-image `/assets/unit_sprites/sprite_NN.png` set, leaves `KNOWN_ASSETS` empty, uses `sprite_index` from the unit grid, and defaults unit rendering off because the legacy sprites are placeholder-quality. It does not consume the B3 pre-computed surface manifest. D3 verification remains blocked until C5 is implemented. Revisit only after the gameplay/UI/asset capability-definition work is prioritized; do not enable or re-crop the legacy sprite set as a workaround.

## Completed catalog data wiring

C2 (Catalog Data Wiring) is already completed and archived under tasks/completed/2026-10 with its 2026-10-10 synthesis report. Its durable rule remains: Components use Blueprint + Visual only; Units/Structures/Vehicles may include Operational Data. Do not recreate C2 as a draft. The remaining I-beam controller/view identity-resolution gap is included in the consolidated Catalog/Blueprint research plan above; do not recreate C2 or dispatch the old D2 verification task.

## Deferred catalog index image resolution

The 2026-10-13 index-image task is preserved at review/deferred-cleanup/2026-10-13-HIGH-BUGFIX-CATALOG-INDEX-IMAGE-RESOLUTION.md. Its Phase 1 synthesis correctly stopped: the current index derives a PNG path from the blueprint-relative JSON path rather than resolving the B2 catalog_render representation. Do not implement until deterministic blueprint-to-asset identity, runtime metadata availability, primary render selection, and image-serving containment are approved. Do not use filename inference, files.first, or RH-400-specific mapping.

## Deferred catalog identity contract

The 2026-10-16 architecture research task is preserved at review/deferred-cleanup/2026-10-16-HIGH-ARCHITECTURE-CATALOG-BLUEPRINT-ASSET-IDENTITY.md. B2 treats blueprint_id and AssetRegistry asset_id as distinct identities. Current code references a missing find_asset_by_blueprint_id method and has only an RH-400-specific fallback. No general mapping contract is approved. Revisit after the gameplay/UI/asset capability work is prioritized; define ownership, storage, uniqueness, and missing/ambiguous behavior before implementing catalog index/detail image resolution. Never infer the mapping from filenames or naming similarity.
