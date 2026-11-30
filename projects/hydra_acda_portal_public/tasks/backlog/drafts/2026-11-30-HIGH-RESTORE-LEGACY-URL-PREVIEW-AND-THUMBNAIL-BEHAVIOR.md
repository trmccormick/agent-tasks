---
status: draft
priority: HIGH
type: behavior-parity
system_domain: MEDIA_IMPORT_PROCESSING
mvp_alignment: POSTGRESQL_MIGRATION
local_worker_safe: false
---

# Draft Task: Restore ACDA URL, Preview, and Thumbnail Behavior on CongressionalRecord

**Project:** ACDA Portal  
**Created:** 2026-11-30

## Objective

Preserve the established ACDA record preparation and thumbnail behavior while moving from the old ActiveFedora model to ActiveRecord and ActiveStorage.

## Legacy behavior to account for

The old `Acda` model performed `prepare_record` before creation. That path included:
- `format_urls`: normalize/resolve `available_at` and `available_by` URLs.
- Preview derivation when preview was blank, using `available_by` or `available_at`.
- Preservica URL transformation for thumbnail previews.
- Suppression of preview generation for download/content/PDF URL cases.
- Existing thumbnail generation callback after save, subject to `skip_thumbnail_update`.

The reviewed ActiveRecord replacement did not clearly restore these behaviors. Its pending-thumbnail queue helper is not itself proof that new/imported records are automatically queued; no corresponding automatic callback or schedule invocation was found in the reviewed branch.

## Work

1. Compare old behavior with current `CongressionalRecord`, import factory, and jobs.
2. Define explicit behavior for URL normalization and preview derivation.
3. Implement equivalent behavior using the current model/job/ActiveStorage architecture.
4. Ensure imported records and manually edited records follow the intended callback rules.
5. Prevent duplicate or recursive job enqueueing.
6. Provide safe, idempotent processing for existing records that need thumbnails.
7. Preserve external partner URLs and existing Preservica URL conventions; do not invent new URL formats.
8. Add model, job, and integration tests for each supported input class.

## Guardrails

- Do not use old `Acda` model methods or Fedora attachment APIs.
- Do not treat the stale thumbnail sizing task as equivalent; sizing/layout and thumbnail generation are separate concerns.
- Do not make network calls in model callbacks.
- Use jobs/services for network fetch and media conversion, with bounded timeouts and error handling.
- Keep original source URLs/metadata intact unless the legacy behavior explicitly normalized a field.

## Acceptance Criteria

- [ ] Legacy URL/preview rules are documented from the old implementation.
- [ ] Current implementation has equivalent, explicitly tested behavior.
- [ ] New/imported records are queued according to documented rules.
- [ ] Updated records respect the skip flag/intentional suppression behavior.
- [ ] Thumbnail job is idempotent and handles unavailable/bad URLs without blocking imports.
- [ ] Tests cover Preservica, download/content/PDF, available_at, available_by, blank preview, and invalid URL cases.
- [ ] A separate dry-run/diagnostic path exists for existing records requiring regeneration, if operationally needed.
- [ ] No ActiveFedora dependency or Fedora-specific attachment API is reintroduced.
