# Catalog image containment

This folder holds the narrow security correction for the existing catalog image-serving action. It is separate from catalog identity/manifest design and from the visual asset-generation pipeline.

## Current sequence

1. **A — core real-path containment**: this draft. Resolve the catalog root and requested target, require a strict descendant regular file, and reject invalid targets with the existing 404 behavior.
2. **B — symlink regression coverage**: current draft at 2026-12-11-HIGH-TEST-CATALOG-IMAGE-SYMLINK-CONTAINMENT.md; it depends on A's implemented real-path containment and is test-focused.
3. **C — HTTP verification**: current report-only draft at 2026-12-11-HIGH-VERIFY-CATALOG-IMAGE-HTTP-BOUNDARY.md. It depends on A's implemented containment; it can run independently of B's additional symlink regression tests. It is not dispatch authorization.

No task in this folder authorizes implementation or dispatch by itself. Owner approval is required.


The October parent task is archived under review/superseded/; use the three current drafts above as the maintained sequence. Do not dispatch the archived parent or old child files.
