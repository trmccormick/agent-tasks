---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: ai-manager / mission-data
mvp_alignment: Luna demonstration and reusable mission authoring
local_worker_safe: true
last_updated: 2026-12-07
---

# Confirm the V2 mission authoring contract and clarify its templates

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** Planning/research first. Tracy must review and approve before dispatch. Do not edit mission JSON or application code as part of this task.

## Objective

Establish the source-backed, canonical relationship between V2 profiles, mission plans, phases, manifests and reusable tasks, then make the active mission-authoring template and wiki guidance explicit enough that agents do not create structurally incorrect or duplicated mission definitions.

This task exists because recent mission authoring produced inconsistent structures and assumptions. The Luna Rake demonstrates some of the intended file-resolution flow, while current profiles/templates and engine behavior have not been consistently aligned. Do not assume that a single existing file is automatically the canonical template.

## Read and inspect

- Current [Mission Profiles, Tasks, and Execution wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md).
- Current [AI Manager service wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md).
- `TaskExecutionEngineV2`, `game_data_paths.rb`, and `luna_mission.rake`.
- Actual local V2 template files and representative profile, mission plan, manifest, phase and task files, including the Luna demonstration files.
- Relevant RSpec coverage and any schema/validator code that actually enforces the file contracts.
- Recent Haiku-created mission files and the handoff/review notes that explain their intent. Preserve the author's useful work; distinguish authoring errors from unfinished decisions.

## Required investigation

1. Inventory the actual templates and examples. Record exact paths, metadata/version conventions, required keys, reference fields, array/object shapes, and how each file is consumed.
2. Establish the responsibility of each layer:
   - Profile: mission identity, objective, target/context, constraints, and supported references to plan/manifest.
   - Mission plan: phase organization/order and references to phase definitions.
   - Phase: bounded stage definition, task references, and phase-level conditions/dependencies.
   - Manifest: supported hardware, resource, capability and execution requirements.
   - Task: reusable operation definition, declared inputs/parameters, validation rules, effects, and expected outcomes. A task should receive mission-specific values through its inputs rather than hardcode a particular asset variant.
   Verify or correct these descriptions against real code and data; do not simply accept the proposed descriptions as schema.
3. Confirm the V2 profile is a single JSON file directly under `missions_v2/profiles/`, not a one-file subfolder/package. The current Rake resolves profiles by joining a filename directly to `MISSIONS_V2_PROFILES_PATH`; no recursive folder discovery is present. Classify inline `phases` as legacy compatibility, an alternative, or invalid for the current file-based V2 flow using code and tests.
4. Clarify the relationship between `missions/tasks_v2` and `missions_v2/tasks`. They must not be merged, treated as synonyms, or redefined without tracing their consumers and intended roles.
5. Identify which file owns mission sequencing and which component resolves references. Explicitly distinguish declarative mission structure from runtime orchestration and mission-specific Rake setup.
7. **Parameter passing and task reuse:** inspect the actual task definitions and consumers to establish how a mission supplies values to a reusable task. Determine which values may come from the profile, mission plan, phase, manifest, assigned craft/asset, target context, or outputs of prerequisite tasks; how required/optional values, defaults, types, validation, and unresolved values are represented; and whether the current engine resolves runtime placeholders/interpolation or only passes literal fields. Use a generic equipment example: a deployment task receives the exact tank unit identifier from the manifest and uses the same routine for Mk1/Mk2/Mk3 variants. Do not hardcode a variant in the task and do not assume interpolation is implemented merely because the authoring contract declares parameters. If the contract is supportable but the engine cannot pass/resolve a required value, record that as a separate engine follow-up rather than expanding the loader task silently.
8. Identify any template fields that invite duplicated phase/task content, unsupported keys, inline mission-specific implementation details, or ambiguous references.
7. Identify any template fields that invite duplicated phase/task content, unsupported keys, inline mission-specific implementation details, or ambiguous references.

## Deliverables

- A concise source-backed schema/ownership matrix for profile, plan, phase, manifest and task, including declared task parameters and the supported value-binding sources.
- A compatibility note explaining legacy/inline phase handling and the supported current V2 loading path.
- A revised active template (or templates, if the project intentionally has distinct profile and plan templates) with short field-level guidance and a minimal valid example grounded in actual code.
- Updates to the active mission profiles/tasks/execution wiki page and, only where appropriate, the AI Manager wiki. Link the durable design rather than copying lengthy schema descriptions into task files.
- A short change report identifying unresolved owner decisions and downstream impacts for the engine-loader and profile-correction tasks.

## Boundaries

- Do not implement the engine loader or change runtime code.
- Do not rewrite mission profiles, plans, phases, manifests or task JSON in this task.
- Do not invent a new schema merely to make the recent Haiku output fit.
- Do not mark a field required unless the loader, validator, tests or explicit design contract support that requirement.
- Do not remove legacy support until its consumers and migration consequences are known.
- Do not lock blueprint-dependent values while the blueprint work remains incomplete.
- Do not turn the Rake's mission-specific inventory seeding or fixed execution sequence into template requirements.

## Acceptance criteria

- [ ] Each V2 file type has a clearly stated responsibility, required structure and reference model grounded in current source.
- [ ] The profile/plan/phase/manifest/task relationship is unambiguous to an agent authoring a new mission.
- [ ] Inline phase support is explicitly classified with evidence and compatibility guidance.
- [ ] The two task directories' roles and consumers are distinguished.
- [ ] Reusable task inputs/parameters and their supported mission/manifest binding sources are documented; no unsupported runtime interpolation is claimed.
- [ ] The template's example parses and resolves through the supported current loading path, or is explicitly labelled illustrative/non-executable.
- [ ] Wiki guidance matches the actual agreed contract and points to the correct templates.
- [ ] The engine and profile correction tasks have a stable contract to follow.
- [ ] No runtime code or mission data is changed.

## Dependencies

**Predecessor:** None.  
**Blocks:** [Generic V2 profile and mission-plan loading in TaskExecutionEngineV2](2026-12-07-MEDIUM-FEATURE-TASK-EXECUTION-ENGINE-V2-PROFILE-LOADER.md) and [Correct the recently authored V2 mission profiles and supporting files](2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-PROFILE-DATA-CORRECTION.md).

## Progress / Resume

- **Done so far:** Scope drafted from the recent engine/Rake comparison and mission-authoring review.
- **Next step:** Owner review; after approval, perform the source-backed contract audit.
- **Status:** Draft; not approved for dispatch.
