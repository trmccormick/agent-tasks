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

# Task: Establish the source-backed V2 mission authoring schema

## Agent Dispatch Interface

**DRAFT — not approved for promotion or dispatch.** After separate owner approval, dispatch this one task only. Confirm `tasks/active/` is empty; if not, stop. Move only this task to active and change only its status to `active`. Read project guardrails, GalaxyGame README and SESSION_GUIDANCE, this workstream README, and this task in full.

**Task file:** `projects/galaxyGame/tasks/active/2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md`

**Authority:** Read-only investigation and evidence report. Do not edit application code, specs, mission data, templates, wiki, or any other task file. Do not run Rake, tests, seeds, migrations, or application commands.

## Single objective

Establish the actual, source-backed V2 mission-file schema and ownership/reference contract needed to author and load one selected mission. This task determines what the current code, validators, fixtures, tests, templates, active wiki, and available local mission data demonstrably support. It does not choose unresolved product/design policy or update documentation.

## Required investigation

1. Inspect the current active Mission Profiles, Tasks, and Execution wiki and AI Manager wiki. Record claims that are confirmed, contradicted, or not evidenced by current implementation.
2. Inspect `TaskExecutionEngineV2`, `game_data_paths.rb`, `luna_mission.rake`, schema/validator code, and relevant RSpec fixtures/specs. Record exact source paths and symbols.
3. Inventory the actual local V2 templates and representative profile, mission-plan, phase, manifest, and task files, including ignored files where available. Record exact paths; do not assume a remote repository snapshot contains local data.
4. Produce a schema/ownership matrix for each file type: purpose, required/optional keys, types, metadata/version conventions, reference fields and accepted shapes, collection root/path rules, and actual consumers.
5. Trace one representative file chain as far as the available evidence permits: profile → mission plan → phase definitions → task references/task definitions, including manifest references where present. Mark every link VERIFIED, REPORTED, or UNRESOLVED.
6. Classify inline `phases` and direct profile-level `task_ref` entries against the file-based mission-plan/phase-document format. Establish whether each is currently supported, a legacy compatibility path, an alternative format, or unsupported. Do not declare a migration policy.
7. Distinguish the reusable `missions/tasks_v2` library from mission-facing `missions_v2/tasks`. Trace constants and consumers for each; do not treat them as synonyms.
8. Record task input/parameter declarations and where mission-specific values appear to be stored (profile, plan, phase, manifest, target/context, or task). Distinguish declarative fields from runtime `$variable` interpolation; do not investigate or implement generic substitution.
9. Compare actual templates and examples with code-enforced behavior. Identify duplicated content, unsupported fields, ambiguous references, and examples that cannot resolve. Preserve valid intentional variation.
10. Produce a concise list of owner decisions that source evidence cannot settle, including any unresolved profile/manifest ownership or legacy compatibility policy.

## Scope and exclusions

- Read-only; do not edit templates, wiki pages, task files, mission JSON, source, specs, or local data.
- Do not run Rake, tests, seeds, migrations, or application commands.
- Do not normalize, move, rewrite, back up, or commit ignored/untracked mission files.
- Do not invent a schema to accommodate recent authoring output.
- Do not decide product policy, remove legacy formats, or declare a canonical template without owner approval.
- Do not implement profile loading, phase loading, task loading, parameter substitution, DAG scheduling, effect dispatch, or public `settle` orchestration.
- Do not lock blueprint-dependent values or alter in-progress mission intent.
- Do not create follow-up tasks. Report bounded candidate follow-ups only.

## Evidence sources

- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`
- `galaxy_game/config/initializers/game_data_paths.rb`
- `galaxy_game/lib/tasks/luna_mission.rake`
- Relevant schema/validator code and focused specs/fixtures
- Active mission and AI Manager wiki pages
- Actual local `data/json-data/missions_v2/` templates, profiles, plans, manifests, phases, and tasks where available
- `SESSION_GUIDANCE.md` and relevant handoffs explaining prior format decisions

Do not assume any path exists. Record unavailable or ignored-only evidence explicitly.

## Required report

Save to `projects/galaxyGame/summaries/2026-12-25-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md`.

Include:
- Checkout, branch, and source commit inspected.
- Exact files, templates, fixtures, validators, and specs examined.
- Profile/plan/phase/manifest/task schema and ownership matrix.
- Reference-resolution chain with exact identifiers and evidence classifications.
- Inline-phase/direct-task-ref compatibility matrix.
- Separate responsibilities and consumers for the two task directories.
- Task-input declaration versus runtime interpolation distinction.
- Template/wiki mismatches and unresolved owner decisions.
- Evidence gaps caused by missing, ignored, or ambiguous local data.
- Smallest justified documentation/template follow-up boundary, without creating a task or changing design.

## Acceptance criteria

- [ ] Every schema claim is tied to an exact source, fixture, test, template, wiki statement, or local data path.
- [ ] Profile, plan, phase, manifest, and task responsibilities/reference shapes are distinguished.
- [ ] Inline and file-based structures are classified without inventing migration policy.
- [ ] The two task collections are distinguished by their actual constants and consumers.
- [ ] Runtime interpolation is not inferred from declarative parameter fields.
- [ ] Contradictions and unavailable local evidence are explicitly marked.
- [ ] No files or application state are changed and no application commands/tests are run.

## Stop conditions

- Required local data is unavailable or ambiguous; record the precise gap rather than substituting guessed files.
- Current source and wiki/template contracts materially conflict and require an owner decision.
- Resolving a question would require running application code, tests, Rake, or mutating local data.
- The investigation expands into runtime execution, DAG scheduling, parameter implementation, or mission redesign.

Stop and report the exact evidence gap rather than broadening scope.

## Dependencies

**Blocks:** The focused profile-to-mission-plan loader draft and the profile-data correction task until the report is reviewed and the authoring contract is approved.

**Coordinates with:** Ordered phase loading, phase task-reference loading, and generic task-parameter drafts. Do not duplicate their implementation objectives.

## Completion handoff

Provide the report path, concise schema finding, unresolved owner decisions, and evidence gaps. Do not paste large command output into chat. Stop for independent review and human approval.

## Progress / Resume

- **Status:** Draft; read-only research, not approved for dispatch.
- **Next step:** Independent draft review and owner approval.