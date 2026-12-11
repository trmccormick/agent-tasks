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

## Deferred verification candidate — Asset Registry boundary

The legacy D1 task is preserved at review/deferred-cleanup/2026-08-31-HIGH-DOCUMENTATION-ASSET-UI-D1-verify-asset-registry-mapping.md. B1 and C1 are completed, and the current wiki records the intended Catalog/Blueprint/visual-asset separation. Static source review nevertheless found a boundary discrepancy: AssetRegistry is under galaxy_game/app/services, defaults Visual Definition/Render Template paths into docs/, and performs filesystem discovery; CatalogService#catalog_data instantiates it and calls resolve. The existing AssetRegistry spec was not run here, and the actual production route/environment behavior is not established.

Do not dispatch D1 during the current StarSim/JSON/HLT sequence. Revisit it after the gameplay/UI/asset capability-definition work is prioritized. At that point, verify the real call path and environment boundary against B1, run the targeted spec, and decide whether a separate architecture correction is needed. Do not create a duplicate draft now.
