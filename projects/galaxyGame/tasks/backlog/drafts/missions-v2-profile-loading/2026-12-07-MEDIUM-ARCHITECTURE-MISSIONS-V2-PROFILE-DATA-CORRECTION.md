---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: mission-data / ai-manager
mvp_alignment: Luna demonstration and current mission profile work
local_worker_safe: true
last_updated: 2026-12-07
---

# Correct the recently authored V2 mission profiles and supporting files

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** Tracy must review and approve before dispatch. Start with a read-only inventory and findings report. Do not edit mission JSON until the canonical contract is confirmed and the owner approves the correction plan.

## Objective

Review the recent Haiku-authored/tuned `missions_v2` profiles and their related mission plans, phases, manifests and task references. Identify where the files diverge from the intended V2 structure or contain mission-authoring mistakes, then correct only confirmed issues while preserving valid work and unfinished design decisions.

This is not a request to replace Haiku's work wholesale or to regenerate every profile from scratch. Treat the recent files as an initial V1 pass that will continue to be reviewed and tuned as the blueprints and mission decisions mature.

## Required work

1. Read the approved V2 authoring contract/template and active mission wiki before evaluating file structure.
2. Inventory the current local `missions_v2` files, not just remote GitHub. The local data may be ignored/untracked and may contain work absent from the repository. Preserve the working tree and make a backup before any approved edits.
3. Identify the files actually created or modified during the recent Haiku pass using handoffs, local file timestamps/history where available, and owner-provided scope. Do not assume all files in the tree were created by Haiku.
4. For each in-scope profile, trace its complete reference chain: profile → mission plan → phases → manifests and task references → task definitions. Record whether each reference resolves through the current loader and whether it has the expected type/shape.
5. Compare every file against the confirmed schema/template: filename and directory role, metadata/version, required fields, reference format, value types, phase ordering, task reuse, manifest ownership, and profile-vs-plan responsibilities.
6. Classify each finding as:
   - structural/schema error;
   - invalid or unresolved reference;
   - duplicated mission-specific task that should use an existing reusable task;
   - mission-specific configuration placed in the wrong layer;
   - semantic/design conflict with active wiki or owner decisions;
   - unfinished/blueprint-dependent value that must remain open;
   - valid intentional variation that should be preserved.
7. Reuse existing task definitions wherever appropriate. Do not create new mission-specific task files merely to make each profile look complete. If a genuinely missing reusable operation is found, document it as a separate proposed task with evidence.
8. Correct confirmed structural/reference errors only after the owner approves the report. Preserve useful mission intent and do not silently resolve disputed design choices.
9. Validate corrected files using the approved template/schema and the generic engine loader once that loader is available. If loader work is not yet complete, use the narrowest reliable schema/reference validation and clearly mark runtime resolution as pending.
10. Update the report and relevant mission wiki only for durable findings/decisions; do not duplicate the whole audit in wiki prose.

## Boundaries

- Do not rewrite every V2 profile or historical mission file. Prioritize the recent Haiku-created/tuned files and the active Luna demonstration plus the current tug/shipyard work where their files are in the local scope.
- Do not replace whole directories or package mission files in a way that can overwrite unrelated contents. Make file-level changes and preserve all existing files.
- The V2 profile convention is one JSON file directly under `missions_v2/profiles/`. A subfolder containing only that one JSON profile is unnecessary and is not the intended layout; the current Rake resolves profile filenames directly from `MISSIONS_V2_PROFILES_PATH` and does not recursively discover subfolders. Inventory the actual local files and references, then prepare a minimal file-level correction to place each profile JSON directly in `profiles/`, preserving its filename and content unless a separately confirmed schema/reference issue requires a change. Update only references that actually encode the old subfolder path. Do not move mission plans, phases, manifests or tasks into profile folders; those remain separate artifacts in their respective collections. Preserve the old root-level `luna_base_profile_v2.json` and `precursor_mission_profile_v1.json` until their consumers and legacy status are established.
- Do not turn mission-specific phases into mission-specific task libraries. Phases should reference reusable task definitions under the established contract.
- Do not copy the same task JSON into multiple missions to avoid resolving a shared task reference.
- Do not assume folder numbering creates a global mission sequence.
- Do not lock blueprint-dependent quantities, masses, costs, schedules, crew or equipment fits while Claude's blueprint work is incomplete.
- Do not change the established tug capability boundary: the current tug can reposition asteroids and support Phobos/Deimos hollowing, but cannot move Phobos or Deimos themselves. Larger-body relocation belongs to Atlas/Moon Mover capability. Keep cycler construction separate unless an approved mission plan explicitly includes it.
- Do not alter the L1 shipyard dependency boundary: L1 Depot and the identical near-LEO Depot precede shipyards; the shipyard mission assumes both depots exist and does not build them. Planetary Staging Hub is separate.
- Do not make any raw JSON commits; use the established local data workflow and preserve ignored/uncommitted files.

## Deliverables

- Initial read-only inventory and correction proposal with exact file paths and source-backed findings.
- Owner-approved file-level correction set, preserving unrelated files and work.
- Reference-resolution/validation report for each corrected profile.
- A concise summary of what was corrected, what was retained, what remains intentionally open, and any separate follow-up task needed.

## Acceptance criteria

- [ ] In-scope files are identified from actual local evidence; no presumed complete list.
- [ ] Every profile's plan/phase/task/manifest references are traced and classified.
- [ ] Structural errors are distinguished from valid design choices and unfinished blueprint-dependent values.
- [ ] Existing reusable tasks are reused; no unnecessary mission-specific task duplication is introduced.
- [ ] Corrections are file-level and do not replace directories or unrelated files.
- [ ] Tug, shipyard, Luna logistics and other active owner decisions are preserved.
- [ ] Corrected files validate against the confirmed contract; runtime resolution is tested when the generic loader is available.
- [ ] No raw JSON is committed and no ignored/uncommitted user work is lost.

## Dependencies

**Blocked by:** Completion and review of `2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md`, followed by an explicit owner-approved schema/compatibility decision. The older `2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-AUTHORING-CONTRACT-AND-TEMPLATE.md` is a non-dispatchable parent record, not an executable prerequisite.  
**Coordinates with:** [Add generic V2 profile and mission-plan loading to TaskExecutionEngineV2](2026-12-07-MEDIUM-FEATURE-TASK-EXECUTION-ENGINE-V2-PROFILE-LOADER.md).

## Progress / Resume

- **Done so far:** Scope drafted from the recent review of the engine/Rake loading split and the user's direction to correct Haiku's initial V2 profile pass incrementally.
- **Next step:** Owner review; after the authoring contract is approved, inventory the actual local mission files and prepare a correction proposal.
- **Status:** Draft; not approved for dispatch.
