---
status: draft
priority: HIGH
type: bug-fix
system_domain: CONTROLLERS
mvp_alignment: SPEC_HEALTH
local_worker_safe: true
created: 2026-12-11
---

# Core real-path containment for catalog image serving

**Priority update — 2026-12-29:** This draft remains deferred behind the current owner-selected Rake execution and JSON/data-contract work. It is not selected for execution and must not be dispatched or implemented unless the owner separately prioritizes it. Its recorded scope and dependencies remain intact.

## Purpose

Correct the path-containment decision in the existing catalog image action. A request may serve a file only when its resolved target is a regular file strictly beneath the resolved catalog image root.

This is a focused security correction, not a catalog-image architecture redesign.

## Current source path

- Route: `GET /admin/catalog/image/*path` in `galaxy_game/config/routes.rb`.
- Action: `Admin::CatalogController#catalog_image` in `galaxy_game/app/controllers/admin/catalog_controller.rb`.
- Current logic joins `params[:path]` beneath `GalaxyGame::Paths::JSON_DATA/images/catalog`, then checks `file_path.to_s.start_with?(catalog_dir.to_s)` and `File.exist?`.

A raw string-prefix check does not establish canonical filesystem containment. It can accept embedded traversal paths or sibling paths whose names share the catalog directory's prefix.

## Scope

1. Resolve the configured catalog root to its canonical real path.
2. Resolve the requested candidate to its canonical real path.
3. Accept only a strict descendant of the canonical root, using a separator-aware comparison; the root directory itself is not a valid image target.
4. Require the resolved target to be a regular file.
5. Treat missing paths, permission failures, invalid paths, and real-path resolution errors as rejected targets using the existing 404 behavior.
6. Add isolated controller-spec regression cases for:
   - embedded traversal such as `images/catalog/../../../etc/passwd`;
   - sibling-prefix paths such as `images/catalog-private/x.png`;
   - absolute-path parameters;
   - missing targets;
   - directory targets;
   - one valid regular image file.

Use a temporary directory or a stubbed catalog root. Do not create fixtures under the real `/home/galaxy_game/app/data/images/catalog` directory.

## Explicitly out of scope

- Route changes or a new asset-serving endpoint.
- Authentication changes or conclusions about whether the route is externally reachable.
- Browser URL construction or catalog image selection.
- AssetRegistry, CatalogService, manifest generation, or blueprint/JSON changes.
- Generated image changes.
- Dedicated symlink regression coverage (follow-on B) and HTTP-stack/authentication verification (follow-on C).

If the implementation cannot meet the containment rule by changing only the action and its focused controller spec, stop and report the additional design decision rather than expanding scope.

## Acceptance criteria

- Traversal and sibling-prefix cases are rejected with 404.
- Absolute paths outside the catalog root are rejected with 404.
- Missing paths and directories are rejected with 404 without unhandled exceptions.
- A valid regular file strictly beneath the catalog root is served successfully.
- Tests use isolated temporary paths and do not write to the shared application data directory.
- Only the catalog controller and its focused controller spec are changed.
- The exact focused RSpec command, exit status, example count, and failures are recorded.
- No full-suite run is required.

## Review and dispatch gate

This file is a draft only. Before dispatch, verify current repository paths, test setup, route behavior, and the exact Docker/RSpec command against current session guidance. Reconcile follow-on B/C task dependencies with this filename. Do not use the obsolete absolute paths or conflicting synthesis instructions from the October task. No code changes or commits are authorized by this draft.
