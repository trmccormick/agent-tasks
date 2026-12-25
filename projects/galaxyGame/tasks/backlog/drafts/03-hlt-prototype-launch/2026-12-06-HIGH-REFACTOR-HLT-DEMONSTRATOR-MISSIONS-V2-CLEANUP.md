---
status: draft
resume: false
priority: HIGH
type: architecture
system_domain: AI_MANAGER
mvp_alignment: HLT_DEMONSTRATOR_PREPARATION
local_worker_safe: true
last_updated: 2026-12-25
---

# Historical parent: HLT Demonstrator Mission V2 cleanup

<badge>NON-DISPATCHABLE PARENT</badge>

## Disposition

This December 6 task is retained as historical context and a provenance record only. It is not an implementation assignment, must not be promoted or dispatched, and must not be used as authority for editing local mission JSON.

Its original scope bundled schema assumptions, mission/task file relocation, phase-reference repair, a new satellite task, profile cleanup, and runtime validation. Those concerns cannot safely be implemented as one Qwen task, and several of the original assumptions were asserted before the current schema and runtime data were reconciled.

## Why the original task is superseded

The original instructions included unverified or owner-sensitive assumptions, including:
- that `missions_v2/tasks` is the canonical generic task library and that a particular `tasks_v2/` alias resolves there;
- that the Mk1 satellite task should hardcode a specific platform and orbit;
- that the listed unit identifiers and effect names are valid current contracts;
- that particular HLT phase files and duplicate task definitions should be moved, deleted, or rewritten;
- that the current local mission data matches the historical file inventory in the task.

Treat those as historical hypotheses, not verified facts or approved changes. The December 25 schema investigation must establish actual source consumers, validators, fixtures, active templates/wiki, and local data shapes before any contract is adopted. Preserve ignored and uncommitted local JSON.

## Current decomposition

Use the current package README as the coordination index:

- [V2 profile-loading and authoring cleanup](../missions-v2-profile-loading/README.md)
- [V2 authoring schema evidence task](../missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md) — read-only source-backed schema/reference investigation.
- [V2 profile data inventory](../missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-MISSIONS-V2-PROFILE-DATA-INVENTORY.md) — later read-only inventory and correction proposal, blocked on schema evidence and owner decisions.
- [Profile-to-mission-plan loader](../missions-v2-profile-loading/2026-12-25-HIGH-FIX-ENGINE-V2-LOAD-PROFILE-AND-MISSION-PLAN.md) — narrow loader boundary, blocked on the schema report and explicit owner-approved contract.
- The separate December 24 EngineV2 drafts cover ordered phases, phase task references, parameter substitution, unknown-effect failure, aggregate results, and public settle integration. Follow their documented dependencies; do not duplicate or bundle them here.
- The HLT demonstrator package README and baseline tasks govern the finite bootstrap/Rake and post-landing AI Manager handoff. Do not fold Rake integration into a JSON cleanup task.

## Required safeguards for any future work

1. Do not edit, move, delete, normalize, or commit mission JSON based on this parent or its historical file list.
2. First review the schema evidence report and obtain explicit owner decisions on profile, plan, phase, manifest, task-reference, and compatibility contracts.
3. If corrections are still needed, create separate, narrow tasks for the exact confirmed files/keys. One task should have one independently verifiable objective and an explicit allowlist.
4. Keep static schema/reference validation distinct from runtime loader tests and integrated demonstrator Rake testing.
5. Keep reusable task-library architecture distinct from mission-specific profile configuration; establish the real relationship from current code/data rather than assuming directory names.
6. Keep the long-term goal in view: the EngineV2 work should ultimately support the AI Manager operating the carefully built Earth–Luna settlement. Mars expansion is later, not part of this cleanup or HLT demonstrator scope.

## Status

- `status: draft` is retained because this is a historical planning record, not an executable task.
- No application code, specs, mission data, wiki, branches, or runtime state were changed by this parent.
- No task is promoted or dispatched by this record.
