---
status: draft
priority: HIGH
type: test
system_domain: CONTROLLERS
mvp_alignment: SPEC_HEALTH
local_worker_safe: true
created: 2026-12-11
---

# Symlink regression coverage for catalog image containment

**Priority update — 2026-12-29:** This draft remains deferred behind the current owner-selected Rake execution and JSON/data-contract work. It is not selected for execution and must not be dispatched or implemented unless the owner separately prioritizes it. Its recorded scope and dependencies remain intact.

## Purpose

Add focused regression tests proving that the core real-path containment from Task A handles symlink edge cases. This is a follow-on test task; it does not reimplement or redesign the containment logic.

## Dependency

Blocked by the implementation and review of:

- visual-asset-generation-and-presentation/catalog-image-containment/2026-12-11-HIGH-SECURITY-CATALOG-IMAGE-REALPATH-CONTAINMENT.md

Do not start until Task A's behavior is present in the working tree and its state is clear. If A is absent, incomplete, or ambiguous, stop and ask the owner to resolve ordering.

## Scope

Using a temporary directory or stubbed catalog root, add focused controller-spec coverage for:

1. A symlink inside the catalog root that points to a regular file outside the root is rejected with 404.
2. A dangling symlink is rejected with 404 and does not escape as an exception or 500.
3. When the configured catalog root itself is reached through a symlink, a valid regular file beneath the resolved root is still served.

Before changing anything, run these cases against Task A's implementation and record which already pass. This task is primarily test coverage. If a case fails, stop and report the exact evidence; do not modify the controller unless the owner separately approves a narrowly scoped correction.

## Explicitly out of scope

- Reimplementing Task A's core real-path containment.
- Route, URL helper, response-shape, authentication, or canonical-render changes.
- HTTP-stack normalization/authentication checks (follow-on C).
- Catalog identity mapping, image selection, manifest generation, or generated asset changes.
- Fixtures under /home/galaxy_game/app/data/images/catalog.

## Acceptance criteria

- All three symlink cases are isolated under a temporary root or stubbed path.
- Outside-root and dangling symlinks return 404 without an unhandled exception.
- A valid file beneath a symlinked configured root remains servable.
- The tests demonstrate the existing Task A implementation rather than a separate mock of its containment decision.
- Only the focused controller spec is changed unless the owner approves otherwise.
- The exact focused RSpec command, exit status, example count, and failures are recorded.
- No full-suite run is required.

## Review and dispatch gate

Draft only. Verify Task A's actual completion and current branch state before dispatch. Reconcile the task path and session-specific Docker/RSpec command with current guidance. No implementation, controller edits, or commits are authorized by this draft.
