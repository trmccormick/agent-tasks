---
status: draft
resume: false
priority: MEDIUM
type: feature
system_domain: PLAYER / SURFACE VIEW
mvp_alignment: AI_MANAGER_LUNA_SETTLEMENT
local_worker_safe: true
created: 2026-12-30
last_updated: 2026-12-30
---

# Surface manifest renderer consumption

## Objective

Integrate the approved, main-app-owned identity-keyed Surface manifest into the Player Surface renderer in `galaxy-game-ui`, after the initial Surface view/renderer port and the main-app source contract are ready.

This task owns frontend consumption and presentation only. It does not generate assets, define canonical object identity, create the manifest schema, or implement authoritative asset storage/delivery.

**DRAFT ONLY — NOT APPROVED FOR DISPATCH OR IMPLEMENTATION.**

## Read and reference

- Main GalaxyGame wiki: `docs/wiki/ui/06_catalog_blueprint_and_visual_assets.md` — Surface representation and identity direction.
- Main GalaxyGame wiki: `docs/wiki/ui/02_player_view_architecture.md` — Surface view purpose and boundaries.
- UI wiki: `docs/wiki/README.md` and `docs/wiki/javascript-reuse-and-porting-plan.md`.
- UI initial Surface port task: `tasks/review/2026-11-13-MEDIUM-FEATURE-PORT-PLAYER-SURFACE-VIEW.md`.
- Main-app source-contract task: `projects/galaxyGame/tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-MEDIUM-FEATURE-SURFACE-MANIFEST-ASSET-INTEGRATION-AND-VERIFICATION.md`.
- Current Surface renderer and source asset/manifest contract, verified at dispatch.

## Scope

1. Inspect the current UI repository and the initial Surface port result. Confirm the actual route, view, renderer, unit-grid payload, and asset-loading boundary before editing.
2. Read the source-side manifest contract produced by the main-app task. Verify its current identity key, schema, representation type, resolved asset URL/path semantics, and missing-entry behavior.
3. Adapt the UI data adapter/controller boundary to provide the approved manifest to the renderer. Keep source-specific file lookup out of browser JavaScript.
4. Resolve Surface sprites by the canonical identity supplied by the manifest. Do not use `sprite_index`, filename guessing, fuzzy matching, or catalog image identity as a substitute.
5. Render the appropriate Surface sprite while preserving transparency, orientation, sizing, and the renderer's existing interaction behavior.
6. Display a documented fallback for missing/unknown manifest entries without silently selecting another object's image.
7. Keep Catalog renders, Blueprint images, inventory icons, terrain/biome tiles, and Surface sprites distinct.
8. Record any payload/asset delivery questions for the main-app owner rather than inventing backend behavior.

## Acceptance criteria

- [ ] Player Surface view and renderer exist and are the actual implementation target.
- [ ] The UI consumes the exact source-side manifest contract; no local schema is invented.
- [ ] Sprite lookup uses the canonical object identity supplied by the manifest.
- [ ] Browser JavaScript consumes a prepared payload/asset URL and does not read source JSON or filesystem paths.
- [ ] Transparency, orientation, dimensions/format, and renderer consumption are verified.
- [ ] Missing/unknown manifest entries use the documented fallback and never resolve by filename similarity or index.
- [ ] Catalog and other representation paths remain separate and unaffected.
- [ ] Focused tests and running-page visual evidence are recorded; static inspection alone is not runtime verification.

## Dependencies

- **Blocked by:** initial Player Surface view/renderer port and main-app Surface manifest source contract/asset readiness.
- **Related:** UI task and main-app task form one coordinated cross-repository change; neither repository should invent the other's contract.
- **Deferred:** keep behind owner-selected Rake execution and JSON/data-contract priorities.

## Stop conditions

Stop and report if the initial Surface renderer is not present, the manifest contract is unavailable or conflicts with current source, the main app has not established asset URL semantics, or implementation would require new game mechanics, asset generation, schema changes, or a production API design. Do not enable or re-crop the legacy placeholder sprite set.

## Completion evidence

Record exact UI files changed, manifest fields consumed, identity lookup behavior, asset URL provenance, fallback behavior, tests/commands, visual evidence, and any main-app contract gaps. Do not commit or push without the applicable review and explicit owner authorization.
