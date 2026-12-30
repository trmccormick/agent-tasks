# GalaxyGame UI — Project Task Overview

The separate `galaxy-game-ui` Rails 8.1 application is the frontend implementation workspace for GalaxyGame as existing views and presentation code are progressively ported from the main application.

## Ownership

- **Main `galaxyGame`:** authoritative game/domain rules, simulation, JSON data, backend/API services, asset identity, asset generation, and source-side asset delivery.
- **`galaxy-game-ui`:** frontend routes/views, JavaScript renderers, presentation, navigation, interaction behavior, and adapters consuming main-app data and generated assets.
- **Integration:** UI implementation may discover data/API requirements. Coordinate those against actual main-app source and existing JavaScript behavior. Do not create a parallel simulation/backend or assume a production API contract exists before it is verified.

The transition is in progress. Check what has already been ported before assigning work. Main-app asset generation remains in the main repository; consuming and presenting those assets belongs in the UI repository.

## Current verified application snapshot — 2026-12-30

- The UI app uses Rails 8.1 (verified from its current `Gemfile.lock`).
- Player Planetary route, controller action, view, and JavaScript renderer exist. The controller still supplies hardcoded mock Earth/terrain values; this is not live API integration.
- Player Space route, controller, view, and JavaScript renderer exist. The controller reads system JSON through `Lookup::StarSystemLookupService`, while universe/catalog/craft/operation portions still use fixtures. This is a mixed prototype data path, not a completed production API.
- No Player Surface route, controller, view, or renderer was found in the inspected application tree.
- The current development JSON mount is a local read-only bridge. Do not describe it as a production API.
- Current UI code and task records must be rechecked before implementation; no runtime/browser verification was performed as part of this task reconciliation.

## Task entry points

- [Current project status](status.md)
- [Review intake](NEEDS_REVIEW.md)
- [Draft task index](tasks/drafts/README.md)
- [Review and dispatch plan](dispatch.md)
- [Session guidance](SESSION_GUIDANCE.md)

## Work discipline

Read the application wiki for UI architecture and the main GalaxyGame wiki for product/game intent. Reuse existing renderers and JavaScript where practical. Tasks remain draft/review only unless Tracy explicitly approves promotion and separately authorizes dispatch. No code implementation, task dispatch, or application changes are authorized by this overview.
