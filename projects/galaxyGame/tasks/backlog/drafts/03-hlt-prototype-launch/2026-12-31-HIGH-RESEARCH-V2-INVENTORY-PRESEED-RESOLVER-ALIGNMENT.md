---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: HIGH
type: research
system_domain: AI_MANAGER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-31
---

# Audit V2 mission inventory pre-seeding against execution resolution

**Status:** Draft — read-only research. Not approved for promotion or dispatch.

## Objective

Determine whether the V2 mission inventory pre-seeding path resolves the same profile, mission-plan, phase, and task references as the later mission execution path. Establish the exact local mission inputs and identify any missing deploy inventory caused by resolver divergence. Do not implement a fix in this research task.

## Current source evidence

GalaxyGame `develop` at `a1e08b5ffc19f270f052de455bfda414f32fd306` contains `galaxy_game/lib/tasks/luna_mission.rake`.

The inspected `ensure_deploy_inventory_from_v2_tasks` lambda iterates `profile_obj["phases"]`, resolves each phase file, then joins every `task_ref` to `MISSIONS_PATH`. The later execution path separately supports a profile `mission_plan_ref` through `MISSIONS_V2_PLANS_PATH` and resolves `tasks_v2/` references through `MISSIONS_V2_TASKS_PATH`.

This is a source-level resolver mismatch. Whether it affects the current local Luna profile and causes a concrete inventory shortage must be established from the exact local mission data. No local ignored JSON was available during drafting.

## Required investigation

1. Read the current HLT/Luna workstream README and relevant wiki pages for mission profile, mission plan, phase, task, and inventory/deployment semantics.
2. Inspect the exact current local V2 profile selected by `luna_mission:execute`. Record its `mission_plan_ref`, any inline `phases`, and manifest reference. If the local file is unavailable, stop and report that evidence gap.
3. Resolve the referenced mission plan and enumerate its phases and `reference_file` values.
4. Resolve each phase's task references and classify V1 mission-relative references versus `tasks_v2/` references. Record exact files and identifiers.
5. Trace the inventory pre-seeding helper and later execution resolver against the same inputs. Compare the required deploy-unit keys/counts, metadata keys, and inventory lookup keys.
6. Determine whether the current helper can miss requirements when the profile relies on `mission_plan_ref` or `tasks_v2/` references. Distinguish a proven mismatch in the actual selected profile from a merely possible mismatch supported only by code shape.
7. Check existing specs and task drafts for coverage. Do not create a second task for work already covered by an existing draft.
8. Recommend the smallest bounded follow-up only after the evidence trace is complete. If an implementation task is justified, state the exact methods/files and tests it should cover; do not write or dispatch that task.

## Scope and boundaries

- Read-only source, spec, wiki, and local mission-data inspection.
- Do not run `luna_mission:execute`, any Rake task, RSpec, seeds, migrations, or commands that mutate application/database state.
- Do not modify source, specs, wiki, mission profiles/plans/phases/tasks, manifests, blueprints, or operational data.
- Do not stage, copy, or commit ignored local data.
- Do not infer missing unit IDs or quantities.
- Do not combine this issue with the separate `KEEP=1` scenario-transaction concern. The referenced `integration-tests/support/scenario.rb` was not found in the inspected current `develop` tree; treat that concern as branch-specific/unverified until its producing branch and file are available.

## Required report

Save a dated report under `projects/galaxyGame/summaries/` with:
- exact checkout, branch, and commit;
- exact profile, mission-plan, phase, task, and manifest paths inspected;
- side-by-side pre-seed and execution resolution traces;
- exact deploy item identifiers, counts, and inventory metadata keys;
- VERIFIED / REPORTED / UNRESOLVED classifications;
- whether the mismatch affects the actual selected profile;
- existing test coverage and missing focused coverage;
- the smallest justified follow-up and any owner decision required.

## Acceptance criteria

- [ ] The exact local profile and referenced mission-plan/phase/task chain are established, or the missing data is explicitly recorded as a stop condition.
- [ ] The pre-seed and execution paths are compared using the same exact inputs.
- [ ] Any missing-inventory cause is supported by source and data evidence, not inferred from a prior failure report.
- [ ] Existing drafts/specs are checked and duplicate work is avoided.
- [ ] No Rake, test, database, code, or data changes occur.

## Dependencies

Read `projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/README.md` and the existing demonstrator inventory-shortage research draft before starting. Coordinate with the Missions V2 profile-loading workstream; do not redefine the owner-approved profile/plan/task schema.

## Review handoff

This task remains a draft pending independent review and human approval. Its presence does not authorize dispatch, implementation, or promotion.
