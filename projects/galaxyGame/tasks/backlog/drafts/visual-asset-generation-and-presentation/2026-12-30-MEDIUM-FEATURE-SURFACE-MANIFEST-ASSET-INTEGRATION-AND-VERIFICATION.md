---
title: "Surface manifest source contract and asset readiness"
priority: MEDIUM
status: draft
type: feature
system_domain: SURFACE_ASSET_DATA
mvp_alignment: AI_MANAGER_LUNA_SETTLEMENT
created: 2026-12-30
last_updated: 2026-12-30
---

# Surface Manifest Source Contract and Asset Readiness

## Purpose

Prepare the main GalaxyGame side of the B3 Surface manifest integration. This task owns the authoritative asset identity, manifest/data contract, generated asset availability, and source-side path/serving behavior. The frontend renderer consumer is owned by the separate `galaxy-game-ui` task:

`projects/galaxy-game-ui/tasks/drafts/2026-12-30-MEDIUM-FEATURE-SURFACE-MANIFEST-RENDERER-CONSUMPTION.md`

This is a deferred planning task. It is not authorized for dispatch, implementation, asset generation, or API changes.

## Current evidence

- The active GalaxyGame wiki describes a precomputed Surface manifest keyed by unit identity, with resolved sprite paths.
- The reviewed main-app SurfaceView snapshot still loads a fixed 16-image legacy `/assets/unit_sprites/sprite_NN.png` set, leaves `KNOWN_ASSETS` empty, uses `sprite_index` from the unit grid, and defaults `showUnits` to false because those legacy sprites are placeholder-quality.
- No B3 `surface_manifest` consumption or RH-400 identity-to-sprite integration was found in that source snapshot.
- The legacy 16-image sprite set, procedural placeholder generators, B3 manifest, and Catalog representations are separate concerns.
- Current source evidence must be rechecked before any execution; this task does not assume that a manifest schema or asset path is already implemented.

## Main-app scope

1. Re-read the active Surface asset/representation wiki and inspect current main-app code, data, asset directories, generation outputs, and serving configuration.
2. Establish the authoritative unit/object identity used to associate a Surface sprite with its source object. Do not infer identity from filenames, sprite indices, or naming similarity.
3. Verify whether the B3 manifest exists in source/data and record its exact shape, identity key, representation type, path semantics, and provenance. If absent or incomplete, report the gap rather than inventing a schema.
4. Establish which process owns manifest production and how approved generated sprite assets become available to the UI application.
5. Verify path/URL semantics and safe delivery using the existing main-app asset-serving conventions. Do not assume a filesystem path is a browser URL.
6. Define the minimum main-app-to-UI payload/asset contract, including missing/unknown entry behavior and any source metadata required for debugging.
7. Keep Catalog renders, Blueprint images, inventory icons, terrain/biome tiles, and Surface sprites distinct.

## Out of scope

- Editing the Surface renderer or any frontend view/JavaScript in `galaxy-game-ui`.
- Re-enabling, re-cropping, or replacing the legacy placeholder sprite set.
- Generating new imagery or changing existing generated assets.
- Creating a broad asset registry or unrelated identity framework.
- Implementing a production API or changing persistence/simulation behavior.
- Changing Catalog presentation or substituting Catalog images for Surface sprites.

## Acceptance criteria

- [ ] Current authoritative B3 manifest status is established from source, not inferred from old task text.
- [ ] Canonical object identity and Surface representation identity are documented with source evidence.
- [ ] Manifest shape, path semantics, provenance, and missing-entry behavior are verified or explicitly recorded as unresolved.
- [ ] Asset generation/storage and runtime delivery responsibilities are identified.
- [ ] The minimum cross-repository payload/asset contract is recorded for the UI consumer task.
- [ ] No frontend files, generated assets, or unrelated code are changed.

## Dependencies and coordination

- **UI consumer:** `projects/galaxy-game-ui/tasks/drafts/2026-12-30-MEDIUM-FEATURE-SURFACE-MANIFEST-RENDERER-CONSUMPTION.md`.
- The UI consumer must not invent a manifest schema or assume asset URLs until this source-side contract is established.
- The UI's initial Surface view port is a separate prerequisite for renderer integration; it may use clearly identified prototype data/assets while the authoritative manifest contract is being established.
- Keep this work deferred behind the owner-selected Rake execution and JSON/data-contract priorities.

## Completion evidence

Record exact source files and data inspected, verified identity/manifest fields, asset provenance and availability, path/URL behavior, tests run, unresolved questions, and the contract handed to the UI task. Static inspection must not be described as runtime delivery verification.
