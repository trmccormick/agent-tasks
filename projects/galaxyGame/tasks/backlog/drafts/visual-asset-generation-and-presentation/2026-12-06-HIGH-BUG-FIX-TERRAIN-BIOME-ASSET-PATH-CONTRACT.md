---
status: draft
priority: HIGH
type: bug-fix
system_domain: UI
mvp_alignment: UI
local_worker_safe: true
---

# Terrain and Biome Renderer Asset-Path Contract Reconciliation

**Priority update — 2026-12-29:** This draft remains deferred behind the current owner-selected Rake execution and JSON/data-contract work. It is not selected for execution and must not be dispatched or implemented unless the owner separately prioritizes it. Its recorded scope and dependencies remain intact.

## Prior task reconciliation

This draft supersedes the implementation assumptions and stale dispatch instructions in the older review item `projects/galaxyGame/tasks/review/superseded/2026-08-23-LOW-BUG-FIX-MISSING-BIOME-TERRAIN-TILE-ASSETS.md`. That older file is now retained under `tasks/review/superseded/` as historical evidence; do not re-review or dispatch it alongside this task. The Dec 6 code inspection identifies path-contract inconsistencies that must be resolved before deciding whether any image regeneration is necessary.

## Context

The Dec 6, 2026 full RSpec run reported 99 failures in `terrain_tile_renderer_spec.rb` and 14 in `biome_renderer_config_spec.rb`. Code inspection shows that the current renderer, controller, configuration, and specs do not consistently describe one asset-delivery contract.

Verified repository evidence:

- `galaxy_game/app/assets/javascripts/terrain_tile_renderer.js` requests `/api/assets/terrain/...`.
- `galaxy_game/app/controllers/api/assets_controller.rb` serves from `GalaxyGame::Paths::ASSETS_PATH`.
- `galaxy_game/config/initializers/game_data_paths.rb` defines `ASSETS_PATH` as `JSON_DATA/images`, with `TERRAIN_ASSETS_PATH` and `BIOME_ASSETS_PATH` beneath it. The default `JSON_DATA` root is `Rails.root/app/data`.
- `galaxy_game/spec/services/tileset/terrain_tile_renderer_spec.rb` instead hardcodes `Rails.root/data/images/terrain` and also expects `Rails.root/public/assets/terrain`.
- `galaxy_game/public/tilesets/galaxy_game/biomes.json` sets `asset_path` to `/assets/biomes/`, while the configured API asset route is `/api/assets/*path`.
- `galaxy_game/spec/services/tileset/biome_renderer_config_spec.rb` checks `public/assets/biomes`, not the configured `GalaxyGame::Paths::BIOME_ASSETS_PATH` or the actual serving endpoint.

The 113 failures must not be treated as 113 independent renderer-code defects. The actual tile and biome image files may be supplied outside Git; do not assume they should be committed or generate replacements as part of this task.

## Current source recheck — 2026-12-31

A read-only recheck of the current GalaxyGame default-branch files sharpens the path distinction. These are checked-in configuration/source facts, not proof that the external asset volume is mounted or populated in a running environment.

- `docker-compose.dev.yml` declares the host mount `./data/images:/home/galaxy_game/app/data/images`. It does **not** declare a `public/assets` mount.
- `config/initializers/game_data_paths.rb` defaults `JSON_DATA` to `Rails.root/app/data`, then defines `ASSETS_PATH = JSON_DATA/images`, with terrain and biome roots beneath it. This aligns the configured application root with the Compose target.
- `config/routes.rb` exposes `GET /api/assets/*path` through `Api::AssetsController#get_asset`; the controller reads from `GalaxyGame::Paths::ASSETS_PATH`.
- `public/tilesets/galaxy_game/biomes.json` still declares `asset_path: /assets/biomes/`, which does not match the inspected API route.
- The current terrain spec checks `Rails.root/data/images/terrain` and `Rails.root/public/assets/terrain`. The biome spec checks `Rails.root/public/assets/biomes`. Those assertions do not match the configured application asset root and serving route.

**Working interpretation for this task:** “public asset path” means the browser/client-consumable URL and its backing mounted asset source; it does not mean that `Rails.root/public/assets` is necessarily the canonical filesystem location. The checked-in development configuration suggests a candidate chain of host `data/images` → container `app/data/images` → `GalaxyGame::Paths::ASSETS_PATH` → `/api/assets/*path`. Confirm this against the supported running environment and any other intended deployment configuration before treating it as the approved runtime contract.

The December 28 optional finding is therefore retained as a test-coverage requirement, not a direction to restore the old `public/assets` assertion. Once the runtime contract is confirmed, add meaningful coverage that proves the intended mounted source is available through the intended client-facing route. Keep mount/configuration verification distinct from per-file image inventory checks, and do not make the test depend on an arbitrary or unavailable production asset collection.

## Objective

Establish one explicit, working asset-delivery contract for terrain and biome images, then make the specs validate that contract rather than unrelated hardcoded directories.

## Scope

1. Trace the intended source location and deployment/mount mechanism for terrain and biome PNGs. Respect `GalaxyGame::Paths::TERRAIN_ASSETS_PATH` and `BIOME_ASSETS_PATH` unless current deployment evidence establishes a different canonical location.
2. Reconcile the biome JSON `asset_path` with an actual route. If the API controller is the intended serving mechanism, configure the biome path to use that route; otherwise document and verify the intended static route.
3. Update terrain and biome specs to use the canonical path constants and/or request the actual asset-serving endpoint. Remove assertions for `public/assets` only if that directory is not part of the approved runtime contract.
   - Preserve the separate December 28 optional spec finding: once the intended public asset path/mount is confirmed, add a meaningful test of that public path/mount contract. Do not restore a brittle filesystem assertion or guess a public route before the contract is established.
4. Avoid one failure per absent file when the entire external asset collection is unavailable. Report missing asset collections clearly, while retaining per-file integrity checks when the collection is present.
5. Keep asset provisioning distinct from code-path correction. If required files are genuinely absent from their intended external source, record the exact missing collection and owner/dependency rather than inventing or silently generating assets.
6. Verify the renderer's expected names, counts, file extensions, and configured URLs against the same canonical manifest/configuration. Do not change the established biome or terrain catalog without evidence.

## Out of scope

- Replacing or generating terrain/biome art.
- Changing StarSim generation or JSON schemas.
- Changing Catalog/Blueprint identity or RH-400 visual presentation.
- Reworking the asset-serving security boundary or catalog image path-containment behavior.
- Modifying unrelated surface rendering behavior.

## Acceptance criteria

- One documented source root and one working URL contract exist for both terrain and biome images.
- The biome configuration URL resolves through a real route and is covered by a request-level test.
- Terrain and biome specs use canonical path constants or exercise the serving endpoint; they do not assert unrelated filesystem locations.
- After the intended public asset path/mount is confirmed, a focused spec demonstrates that contract; it does not infer the path from a stale public/assets assumption.
- With the required asset collection mounted, all expected files are found and validated.
- Without the collection mounted, failures clearly identify the missing dependency instead of producing a misleading cascade of per-file failures.
- Existing JavaScript fallback behavior remains intact when optional images are unavailable.
- The targeted specs pass in the supported Docker test environment with the expected asset mount configured.

## Evidence to review

- `galaxy_game/app/assets/javascripts/terrain_tile_renderer.js`
- `galaxy_game/app/assets/javascripts/biome_renderer.js`
- `galaxy_game/app/controllers/api/assets_controller.rb`
- `galaxy_game/config/initializers/game_data_paths.rb`
- `galaxy_game/public/tilesets/galaxy_game/biomes.json`
- `galaxy_game/spec/services/tileset/terrain_tile_renderer_spec.rb`
- `galaxy_game/spec/services/tileset/biome_renderer_config_spec.rb`

## Dispatch notes

Planning only. Do not implement until the intended external asset location/mount is confirmed against the current development environment and wiki. Do not overlap with Claude's StarSim/JSON work or Qwen's `missions_v2` demonstration mission.
