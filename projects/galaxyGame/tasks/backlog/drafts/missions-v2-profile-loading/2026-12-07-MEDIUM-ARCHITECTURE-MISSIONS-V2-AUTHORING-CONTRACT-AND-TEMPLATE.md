---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: ai-manager / mission-data
mvp_alignment: Luna demonstration and reusable mission authoring
local_worker_safe: true
last_updated: 2026-12-25
---

# V2 mission authoring contract and template — superseded parent

**DRAFT — NON-DISPATCHABLE PARENT / DESIGN WORK MAP.**

This file preserves the original December 7 authoring-contract proposal and its design questions. It is no longer an executable Qwen assignment. It combined source/data investigation, owner-level schema decisions, template revision, and wiki edits. Those activities must not be performed as one large task.

Do not promote, move to active, or dispatch this parent. The focused read-only schema investigation is tracked separately. Template/wiki changes must wait until its evidence is reviewed and the owner approves the unresolved contract decisions.

## Original objective

Establish the canonical relationship among V2 profiles, mission plans, phases, manifests, and reusable tasks, then make the active authoring template and wiki guidance consistent with the agreed contract.

## Work decomposition

1. **Evidence first:** `2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md` inventories actual local files, templates, source consumers, validators, tests, reference shapes, inline/legacy behavior, and contradictions. It is read-only and produces an evidence report; it does not choose policy or edit docs.
2. **Owner contract decision:** Review the schema report and explicitly settle unresolved choices such as canonical profile/plan structure, manifest ownership, inline-phase compatibility, task collection roles, and supported authoring conventions. Do not treat source behavior alone as product intent where it is ambiguous.
3. **Documentation/template alignment:** Only after the owner-approved contract exists, create or revise a focused task to update the active template(s) and the Mission Profiles, Tasks, and Execution wiki. That task should change documentation only, use a minimal example proven against the approved schema, and avoid duplicating the schema audit.
4. **Implementation/data consumers:** The profile-to-plan loader and profile-data correction drafts remain blocked until the schema contract is reviewed and approved. Ordered phase loading, phase task-reference loading, parameter substitution, and public settle integration remain separate tasks with their own dependencies.

## Questions preserved for evidence and owner review

- What are the actual required/optional fields, metadata/version conventions, and reference shapes for profile, mission plan, phase, manifest, and task?
- Does the current supported profile layout use one JSON file directly under `missions_v2/profiles/`?
- Are inline `phases` and profile-level `task_ref` values supported legacy forms, alternatives, or invalid for the selected file-based flow?
- What is the distinct responsibility of reusable `missions/tasks_v2` versus mission-facing `missions_v2/tasks`?
- Which layer owns phase sequencing and reference resolution?
- Which task input values are declarative, and which require runtime parameter substitution?
- Which template is active, and which examples actually resolve through current code?

These questions are not answered by this parent. Use exact evidence and owner decisions; do not infer a canonical schema from the Luna Rake alone or force recent authored files into a presumed format.

## Boundaries retained

- Preserve useful recent mission authoring and distinguish structural errors from valid design variation and unfinished blueprint-dependent values.
- Do not rewrite mission profiles/plans/phases/manifests/tasks as part of schema research or documentation alignment.
- Do not invent required fields unsupported by source, validators, tests, or approved design.
- Do not remove legacy support or declare a migration path without owner approval.
- Do not turn Rake-specific inventory seeding, settlement bootstrap, fixed execution order, fallback paths, or mission outcome verification into authoring requirements.
- Do not conflate the reusable task library and mission-facing task collection.
- Do not lock blueprint-dependent quantities, masses, costs, schedules, crew, or equipment fits.
- Do not commit raw JSON or overwrite ignored/uncommitted local data.

## Related work

- Focused evidence task: `2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md`.
- Profile-to-plan implementation draft: `2026-12-25-HIGH-FIX-ENGINE-V2-LOAD-PROFILE-AND-MISSION-PLAN.md` (blocked by approved contract).
- Profile-data correction draft: `2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-PROFILE-DATA-CORRECTION.md` (read-only inventory first; edits require separate owner approval).
- Generic profile loader parent: `2026-12-07-MEDIUM-FEATURE-TASK-EXECUTION-ENGINE-V2-PROFILE-LOADER.md` (non-dispatchable scope map).

## Provenance

Original task created 2026-12-07. On 2026-12-25 it was converted to this non-dispatchable parent after review of the workstream package and the need to separate evidence gathering from owner design decisions and documentation changes.

**No GalaxyGame source, specs, templates, wiki, mission data, branches, or task promotions were changed during this decomposition.**