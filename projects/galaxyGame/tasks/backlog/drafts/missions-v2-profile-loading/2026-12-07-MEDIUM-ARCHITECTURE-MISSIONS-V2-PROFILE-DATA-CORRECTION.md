---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: mission-data / ai-manager
mvp_alignment: Luna demonstration and current mission profile work
local_worker_safe: true
last_updated: 2026-12-25
---

# V2 mission profile data correction — superseded parent and scope map

**DRAFT — NON-DISPATCHABLE PARENT / CORRECTION WORK MAP.**

This file preserves the original intent to review and incrementally correct recent Haiku-authored/tuned V2 mission profiles and supporting files. It is no longer an executable Qwen assignment. The original combined local inventory, reference-chain audit, correction planning, file edits, and validation. These stages must remain separate.

Do not promote, move to active, or dispatch this parent. The focused read-only inventory task is tracked separately. Any actual mission-data edits require a reviewed correction proposal and explicit owner approval, followed by small profile-specific implementation tasks.

## Work sequence

1. **Approve schema first:** Complete `2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md` and settle owner decisions about supported profile/plan/phase/manifest/task structures and legacy compatibility.
2. **Inventory and propose:** Run `2026-12-25-HIGH-RESEARCH-MISSIONS-V2-PROFILE-DATA-INVENTORY.md` as read-only work against the actual local ignored/untracked data. Identify the exact recent Haiku-authored/tuned files, trace references, and produce a file-level correction proposal. No edits.
3. **Owner review:** Review each proposed correction, preserve valid mission intent, and explicitly approve the exact files/keys to change. Resolve blueprint-dependent and capability/dependency questions separately.
4. **Small corrections:** Create one or more profile-specific implementation tasks based on the inventory report. Each should have one bounded objective, exact file allowlist, explicit exclusions, independently verifiable acceptance criteria, and a safe local-data procedure. Do not create a broad directory rewrite task.
5. **Validation:** Validate corrected data against the approved schema. Static validation and runtime loader resolution must be reported separately; runtime validation depends on the relevant loader tasks being available.

## Mission constraints to preserve

- This is incremental correction, not wholesale replacement of Haiku's work or regeneration of every profile.
- The intended profile layout recorded in the original proposal was one JSON file directly under `missions_v2/profiles/`; verify and approve this convention through the schema task before moving files or changing references.
- Do not move plans, phases, manifests, or tasks into profile folders.
- Preserve `luna_base_profile_v2.json` and `precursor_mission_profile_v1.json` until their consumers and compatibility status are established.
- Reuse existing task definitions where appropriate; do not duplicate task JSON or create mission-specific task files just to make a profile appear complete.
- Do not infer global mission order from folder numbering.
- Preserve the tug boundary: current tug may reposition asteroids and support Phobos/Deimos hollowing, but cannot move Phobos or Deimos themselves; larger-body relocation belongs to Atlas/Moon Mover capability.
- Preserve L1 Depot and identical near-LEO Depot as prerequisites before shipyards; shipyard mission assumes both depots exist and does not build them. Planetary Staging Hub remains separate.
- Preserve Luna logistics and other approved mission intent.
- Do not lock blueprint-dependent quantities, masses, costs, schedules, crew, or equipment fits while blueprint work remains incomplete.
- Do not commit raw JSON. Preserve ignored/uncommitted local files and follow the approved local-data workflow.

## Boundaries

- No profile/data changes are authorized by this parent or the inventory task.
- Do not replace whole directories or overwrite unrelated local files.
- Do not silently resolve disputed design decisions.
- Do not create follow-up tasks during the read-only inventory.
- Keep every implementation assignment narrow enough for one local agent to finish and verify independently.
- Dispatch only one task at a time; `tasks/active/` must contain no more than one task.

## Related work

- Schema evidence: `2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md`.
- Read-only data inventory: `2026-12-25-HIGH-RESEARCH-MISSIONS-V2-PROFILE-DATA-INVENTORY.md`.
- Profile-to-plan loader: `2026-12-25-HIGH-FIX-ENGINE-V2-LOAD-PROFILE-AND-MISSION-PLAN.md`.
- Ordered phase and phase-task-reference loaders: December 24 focused EngineV2 drafts in `03-hlt-prototype-launch/`.

## Provenance

Original task created 2026-12-07. On 2026-12-25 it was converted into this non-dispatchable parent after review of its combined read-only/edit/validation scope and the unresolved authoring-schema contract.

**No GalaxyGame source, specs, wiki, templates, mission data, branches, or task promotions were changed during this decomposition.**