# Catalog image containment

This folder holds the narrow security correction for the existing catalog image-serving action. It is separate from catalog identity/manifest design and from the visual asset-generation pipeline.

## Current sequence

1. **A — core real-path containment**: this draft. Resolve the catalog root and requested target, require a strict descendant regular file, and reject invalid targets with the existing 404 behavior.
2. **B — symlink regression coverage**: legacy task remains in review/old-drafts pending review. It must be reconciled with A's realpath behavior and updated to depend on this draft before it is considered.
3. **C — HTTP verification**: legacy task remains in review/old-drafts pending review. It must establish authentication and request normalization behavior in a controlled environment after A/B; it is not dispatch authorization.

No task in this folder authorizes implementation or dispatch by itself. Owner approval is required.
