---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: HIGH
type: research
system_domain: AI_MANAGER
mvp_alignment: OTHER
local_worker_safe: true
---

# Task: Inventory and validate the in-scope V2 mission profile reference chains

## Agent Dispatch Interface

**DRAFT — not approved for promotion or dispatch.** After separate owner approval, dispatch this one task only. Confirm `tasks/active/` is empty; if not, stop. Move only this task to active and change only its status to `active`. Read project guardrails, GalaxyGame README and SESSION_GUIDANCE, this workstream README, the approved authoring-schema report/owner decision, and this task in full.

**Task file:** `projects/galaxyGame/tasks/active/2026-12-25-HIGH-RESEARCH-MISSIONS-V2-PROFILE-DATA-INVENTORY.md`

**Authority:** Read-only local-data inventory and reporting. Do not edit, move, rename, back up, normalize, or delete mission files. Do not modify application source, specs, wiki, templates, database, or branches. Do not run Rake, tests, seeds, migrations, or application commands.

## Single objective

Identify the actual recent Haiku-authored/tuned V2 mission profiles that are in scope, then trace and classify each profile's complete reference chain against the owner-approved authoring contract. Produce a file-level correction proposal without applying changes.

## Prerequisites

- The V2 authoring-schema evidence report `projects/galaxyGame/summaries/2026-12-25-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md` must exist and have been reviewed.
- The owner must have approved the schema/compatibility decisions required to judge structural correctness.
- The owner must have identified or confirmed the recent Haiku-authored/tuned scope. If handoffs, local history, or owner-provided scope cannot distinguish those files reliably, report the ambiguity rather than assuming all files are in scope.
- The profile/mission-plan loader may still be pending. If so, distinguish static/schema validation from runtime reference resolution; do not claim loader verification.

If any prerequisite is missing, stop before evaluating or changing mission data and report the exact blocker.

## Required investigation

1. Inventory the actual local `data/json-data/missions_v2/` tree, including ignored/untracked files. Record exact relative paths and file roles. Do not assume the remote repository or a prior file listing is complete.
2. Identify the recent Haiku-authored/tuned files using available handoffs, owner-provided scope, local history, and timestamps where useful. Record confidence and provenance for each inclusion. Do not presume every file in the tree belongs to this pass.
3. For each in-scope profile, trace profile → mission plan → phases → manifest/task references → task definitions using the approved contract and actual local identifiers.
4. Classify each finding as structural/schema mismatch, invalid/unresolved reference, duplicate mission-specific task, configuration in the wrong layer, conflict with an approved owner decision, unfinished blueprint-dependent value, valid intentional variation, or unresolved due to missing evidence.
5. Reuse existing task definitions where the contract supports reuse. Identify duplicate definitions and candidate reusable operations, but do not create or edit task files.
6. Preserve valid mission intent and all unfinished decisions. In particular, do not change tug capability boundaries, L1/near-LEO depot prerequisites, shipyard assumptions, planetary staging separation, Luna logistics, or blueprint-dependent quantities without explicit owner direction.
7. Prepare a minimal file-level correction proposal. For each proposed edit, show current path/key/reference, approved expected form, evidence, and why the change is necessary. Do not execute any proposed correction.
8. Identify which proposed corrections can be independently grouped by mission/profile and which depend on shared reusable task definitions or loader behavior. Recommend small follow-up boundaries without creating tasks.
9. Inventory any validator scripts or checks used for the in-scope data. Record exact source path, tracked/local status, scan roots, filename filters (including `_DRAFT_bp.json`), JSON/schema checks, cross-file reference checks, and whether they inspect `missions_v2` profiles, plans, phases, manifests, and tasks. If the previously mentioned `check_json.py` or `check_mission_v2.py` cannot be found in the actual checkout, record that rather than assuming the scripts exist.

## Scope and exclusions

- Read only the files confirmed as in-scope recent Haiku-authored/tuned profiles and their direct referenced plans, phases, manifests, and task definitions, plus only the shared definitions needed to resolve those references.
- Preserve ignored/untracked local files exactly. No backup, move, rename, formatting, normalization, or deletion.
- Do not review every historical mission under `missions_v2`; do not expand beyond the identified recent authoring pass and active Luna/tug/shipyard work that the owner confirms is included.
- Do not change mission JSON, templates, source, specs, wiki, database, or branches.
- Do not create new mission-specific task files. Record any genuinely missing reusable operation as a proposed follow-up with evidence.
- Do not lock blueprint-dependent quantities, masses, costs, schedules, crew, or equipment fits.
- Do not commit raw JSON or stage ignored data.
- Do not run Rake, tests, seeds, migrations, or application commands.

## Required report

Save to `projects/galaxyGame/summaries/2026-12-25-RESEARCH-MISSIONS-V2-PROFILE-DATA-INVENTORY.md`.

Include:
- Checkout, branch, and source commit inspected.
- Exact in-scope profile list with provenance/confidence and local file status (tracked/ignored/untracked where determinable).
- Per-profile complete reference-chain table with exact paths and identifiers.
- Contract conformance and reference-resolution findings, each classified VERIFIED, REPORTED, or UNRESOLVED.
- File/key-level correction proposal, with no edits applied.
- Valid intent and owner decisions deliberately preserved.
- Shared task reuse/duplication observations.
- Loader-dependent checks still pending.
- Validator/tooling inventory, scan-root and filename-filter coverage, and tracked/local status.
- Suggested small, independent correction task boundaries, without creating tasks.

## Acceptance criteria

- [ ] The in-scope files are identified from local evidence and owner-confirmed scope.
- [ ] Every included profile's direct reference chain is traced as far as available data permits.
- [ ] Structural errors are distinguished from valid variation and unfinished design decisions.
- [ ] Proposed changes are minimal, file-level, and tied to the approved schema.
- [ ] Ignored/untracked user work remains untouched.
- [ ] No source/data/docs/spec changes, application commands, or runtime mutations occur.

## Stop conditions

- The authoring schema has not been approved.
- The recent Haiku-authored/tuned file set cannot be identified confidently.
- Local data is missing, ambiguous, or materially different from the approved schema evidence.
- Runtime reference validation would require the unfinished loader or application execution.
- A proposed correction would change mission capability, dependency, blueprint, or owner-approved intent.

Stop and report the exact gap; do not guess or broaden the scope.

## Dependencies

**Blocked by:** Approved V2 authoring-schema evidence and owner contract decisions.
**Coordinates with:** Profile-to-plan, ordered-phase, and phase-task-reference loader drafts. Static file/reference review must not be misreported as runtime loader verification.

## Completion handoff

Provide the report path, number and identity of profiles actually in scope, key verified findings, unresolved items, and proposed correction boundaries. Do not paste large file contents into chat. Stop for independent review and human approval.

## Progress / Resume

- **Status:** Draft; read-only inventory only, not approved for dispatch.
- **Next step:** Independent draft review and owner approval after the schema contract is settled.