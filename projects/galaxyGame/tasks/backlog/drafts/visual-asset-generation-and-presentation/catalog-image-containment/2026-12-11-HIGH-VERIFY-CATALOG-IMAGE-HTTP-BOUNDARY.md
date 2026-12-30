---
status: draft
priority: HIGH
type: documentation
system_domain: CONTROLLERS
mvp_alignment: SPEC_HEALTH
local_worker_safe: true
created: 2026-12-11
---

# HTTP verification for catalog image containment

**Priority update — 2026-12-29:** This draft remains deferred behind the current owner-selected Rake execution and JSON/data-contract work. It is not selected for execution and must not be dispatched or implemented unless the owner separately prioritizes it. Its recorded scope and dependencies remain intact.

## Purpose

Produce one Markdown report based on live HTTP observations of the existing catalog image route. This is report-only work. It must establish whether authentication is required before any valid-image or bypass-path request, and how encoded traversal is handled by the actual HTTP stack.

## Dependency

Blocked by implementation and review of:

- visual-asset-generation-and-presentation/catalog-image-containment/2026-12-11-HIGH-SECURITY-CATALOG-IMAGE-REALPATH-CONTAINMENT.md

This report may run after A is complete; it does not depend on B's additional symlink regression tests. Do not send bypass or encoded-traversal requests before the authentication observation.

## Verified repository context

- Development Compose file: root docker-compose.dev.yml maps web port 3000 to localhost:3000.
- Route: GET /admin/catalog/image/*path in galaxy_game/config/routes.rb.
- Action: Admin::CatalogController#catalog_image.
- ApplicationController currently contains no visible authentication callback. This source fact does not establish actual HTTP exposure; observe the running application.

## Scope and procedure

1. Confirm the application is reachable at http://localhost:3000. If not, stop and report the limitation.
2. Make one request to an /admin route without supplied credentials or an existing authenticated session. Record the exact request target, status, and minimal response evidence needed to determine whether authentication is required.
3. If /admin appears not to require authentication, stop immediately. Do not send valid-image, bypass, or encoded-traversal requests.
4. If authentication is required, do not proceed unless the human supplies a session cookie through a shell environment variable such as GG_ADMIN_COOKIE. Never write the cookie value to chat, the report, or any file. If no session is supplied, record the limitation and stop.
5. When authorized by the above conditions, use a request client that preserves raw dot segments (curl --path-as-is when using curl) to observe percent-encoded traversal (%2e%2e and a mixed-case variant where practical), one valid image request, and one bypass-path request.
6. Record exact raw request targets, status, content type, byte length, and relevant image headers. For bypass and encoded-traversal requests, never record or reproduce a non-image response body. Redact entire Cookie and Set-Cookie header values from any retained output.
7. Save exactly one Markdown report. Do not edit, stage, commit, or push application source, tests, routes, authentication, or configuration.

## Acceptance criteria

- Authentication is observed first from a request without supplied credentials or an existing authenticated session.
- If authentication is absent, the report records the evidence and confirms that no further HTTP requests were sent.
- If authentication is required but no human-supplied session is available, the report records that authenticated checks were not performed and leaves them unmet.
- If authorized, the report distinguishes direct observations from inference for encoded traversal, valid-image serving, and bypass-path behavior.
- No non-image response body or session-cookie value is retained.
- Exactly one Markdown report is saved; no code/configuration changes are made.

## Review and dispatch gate

Draft only. Verify the current base URL, route, authentication behavior, and post-A containment state before dispatch. Do not run this against a production system or send bypass requests unless the authentication precondition permits it. No implementation is authorized.
