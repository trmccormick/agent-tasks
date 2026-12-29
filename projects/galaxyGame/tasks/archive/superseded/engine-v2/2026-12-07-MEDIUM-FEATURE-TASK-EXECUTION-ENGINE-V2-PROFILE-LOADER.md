---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: ai-manager / task-execution
mvp_alignment: Luna demonstration and reusable mission execution
local_worker_safe: true
last_updated: 2026-12-25
---

# Generic V2 profile loader — superseded parent and scope map

**DRAFT — NON-DISPATCHABLE PARENT / HISTORICAL SCOPE RECORD.**

This file preserves the original December 7 loader proposal and its architectural guardrails. It is no longer an executable Qwen assignment. The original task bundled multiple independent loader layers, Rake refactoring, historical engine audits, and broad integration tests. Do not promote, move to active, or dispatch this parent.

## Original objective

The original proposal was to move generic V2 profile → mission-plan → phase → task/manifest file resolution from the Luna Rake into TaskExecutionEngineV2 while retaining mission-specific bootstrap and verification in their proper owners.

## Scope disposition as of 2026-12-25

| Concern | Current owner | Boundary |
|---|---|---|
| Confirm supported profile/plan/phase/manifest/task schema, reference shapes, templates, and legacy compatibility | `2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-AUTHORING-CONTRACT-AND-TEMPLATE.md` | Must be completed and approved before implementation. This is design authority, not loader implementation. |
| Load a selected profile and resolve its mission-plan reference | `2026-12-25-HIGH-FIX-ENGINE-V2-LOAD-PROFILE-AND-MISSION-PLAN.md` | One upstream boundary only; blocked by approved authoring contract. Does not load phases/tasks or execute. |
| Load phase documents in declared mission-plan order | `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-ORDERED-PHASES.md` | Already separately drafted and scoped to phase loading. |
| Resolve task references from one loaded phase | `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-PHASE-TASK-REFERENCES.md` | Already separately drafted; does not execute tasks. |
| Runtime parameter substitution | `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-GENERIC-TASK-PARAMETERS.md` | Separate from file loading and dependent on evidence of actual placeholders/contract. |
| Public settle composition and execution | `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md` | Later integration task; blocked by architecture decision and reviewed prerequisite loaders. |
| Luna Rake delegation to generic engine API | No current implementation task | Do not bundle into the loader chain. Revisit only after the public engine interface and Manager/Rake ownership boundary are approved; keep bootstrap and mission-specific verification outside the generic loader. |
| Manifest resolution | Authoring-contract task determines whether this belongs in profile/plan loading or is a separate concern | Do not assume manifest ownership or invent a path/reference contract. Create a separate narrow task only if the approved contract and actual mission require it. |
| DAG scheduling, asset reservation, LegacyPortAdapter, bus routing, effect dispatch | Existing decisions and separate work items | Explicitly outside generic file loading. Do not revive historical proposals as loader scope. |

## Retained design guardrails

- The approved active wiki and authoring contract define the supported structure; the Luna Rake is evidence of current behavior, not schema authority by itself.
- Keep the reusable `missions/tasks_v2` library distinct from mission-facing `missions_v2/tasks` definitions.
- Preserve declared ordering only where the approved mission-plan/phase contract defines it; do not infer order from filenames or folders.
- Keep file loading/reference resolution separate from DAG scheduling, parameter interpolation, effect dispatch, and task execution.
- Do not copy Luna-specific settlement bootstrap, inventory seeding, launch staging, fixed phase execution order, fallback path search, or outcome verification into the generic engine.
- Preserve verified existing callers/legacy inputs; do not remove compatibility without an owner-approved migration decision.
- Do not edit or bulk-migrate ignored/local mission JSON as part of loader implementation.
- Do not conflate LegacyPortAdapter with replacement bus routing. The separate bus-routing reconciliation draft owns that discrepancy.

## Dependencies and sequencing

1. Complete and approve the authoring-contract/template clarification.
2. Independently review the narrow profile-to-plan loader draft.
3. Review the ordered-phase loader and phase-task-reference loader as separate tasks; preserve their explicit prerequisite relationship.
4. Review parameter substitution only against actual selected mission data and the approved task-input contract.
5. Revisit public `settle` integration only after the Manager-to-deployment architecture decision and prerequisite interfaces are established.
6. Decide separately whether Rake delegation is needed and where it belongs.

All work remains in drafts. Only one task may be active at a time, and grouping these tasks does not authorize batch dispatch.

## Provenance

Original task created 2026-12-07. On 2026-12-25, after comparing it with the approved planning boundaries in the workstream README and the newer December 24 EngineV2 drafts, it was converted to this non-dispatchable parent record. The focused profile-to-plan task is the only new implementation draft created from this decomposition.

**No GalaxyGame source, specs, Rake, wiki, mission data, branches, or task promotions were changed during this scope disposition.**