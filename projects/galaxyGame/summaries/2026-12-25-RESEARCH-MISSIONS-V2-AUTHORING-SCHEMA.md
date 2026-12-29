# V2 Mission Authoring Schema — Research Report

**Date**: 2026-12-28
**Research Agent**: Ollama (subagent)
**Task**: `2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md`
**Status**: Submitted for independent review (REVIEW GATE — STOP)

---

## 1. Evidence Boundary

| Item | Value |
|---|---|
| Checkout root | `/Users/tam0013/Documents/git/galaxyGame` |
| Branch | `develop` |
| Source commit | `b74315a8b1dddeb8cb98e37108d2752a9042d2b4` |
| Working-tree state | Clean — no uncommitted changes |
| V2 mission data location | `<galaxyGame>/data/json-data/missions_v2/` (gitignored; local only) |
| Evidence commands | `git rev-parse --show-toplevel`, `git rev-parse HEAD`, `git branch --show-current`, `git status --short --untracked-files=all --ignored`, `find data/json-data/missions_v2 -type f`, static file reads |

---

## 2. Files, Templates, Fixtures, Validators, and Specs Examined

### Application Source (static read)

| File | Type | Evidence Class |
|---|---|---|
| `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb` | Code | VERIFIED / code |
| `galaxy_game/config/initializers/game_data_paths.rb` | Code | VERIFIED / code |
| `galaxy_game/lib/tasks/luna_mission.rake` | Code | VERIFIED / code |

### V2 Mission Data (local, gitignored — static read)

| File or location | Type | Evidence Class |
|---|---|---|
| `data/json-data/missions_v2/profiles/precursor_mission_profile_v1.json` | Profile template/example | VERIFIED / local data |
| `data/json-data/missions_v2/mission_plans/luna_precursor_mission_plan_v2.json` | Mission plan example | VERIFIED / local data |
| `data/json-data/missions_v2/manifests/hlt_prototype_manifest_v2.json` | Manifest example | VERIFIED / local data |
| `data/json-data/missions_v2/tasks/task_isru_stockpile_initiation_v2.json` | Task example | VERIFIED / local data |
| `data/json-data/missions_v2/tasks/task_deploy_thermal_extraction_unit_v2.json` | Task example | VERIFIED / local data |
| `data/json-data/missions_v2/tasks/` (~25 files) | Task examples (inventory only) | VERIFIED / local data |
| `data/json-data/missions_v2/mission_plans/` (15 files) | Mission plans (inventory only) | VERIFIED / local data |
| `data/json-data/missions_v2/task_index/all_tasks.json` | Task index | VERIFIED / local data |
| `data/json-data/missions_v2/guides/` | Mission guides | VERIFIED / local data |
| `data/json-data/missions_v2/README.md` | V2 directory README | VERIFIED / local data |

### Wiki and Documentation (static read)

| File | Type | Evidence Class |
|---|---|---|
| `docs/wiki/ui/07_mission_profiles_tasks_and_execution.md` | Wiki — mission profiles/tasks/execution | VERIFIED / wiki |
| `docs/wiki/services/ai_manager.md` | Wiki — AI Manager service | VERIFIED / wiki |
| `docs/wiki/technical/missions_v2_current_plan_and_intent.md` | Wiki — Missions V2 plan/intent | VERIFIED / wiki |
| `docs/wiki/README.md` | Wiki index | VERIFIED / wiki |

### Agent-Tasks Context (static read)

| File | Type | Evidence Class |
|---|---|---|
| `projects/galaxyGame/tasks/backlog/drafts/missions-v2-profile-loading/README.md` | Phase README (historical context) | VERIFIED / task file |
| `projects/galaxyGame/SESSION_GUIDANCE.md` | Session guidance | VERIFIED / task file |
| `projects/galaxyGame/README.md` | Domain context guide | VERIFIED / task file |

### Fixtures / Specs (noted but not deeply inspected — scope boundary)

- `spec/services/ai_manager/task_execution_engine_v2_spec.rb` — referenced in wiki as exercising resource-import helper behavior and selected effect behavior.
- `spec/services/ai_manager/luna_integration_spec.rb` — verifies database-derived Luna capabilities, older Luna profile phase keys, and material-processing service call.
- No spec or fixture files were deeply inspected in this investigation; claims about them are REPORTED from wiki statements.

---

## 3. Schema and Ownership Matrix

### 3a. Profile

| Attribute | Value | Evidence Source | Confidence |
|---|---|---|---|
| **Exists as separate file type** | Yes — one JSON per profile under `missions_v2/profiles/` | VERIFIED / local data | HIGH |
| **Purpose** | Mission identity, objective, target/context, constraints; references plan and manifest | VERIFIED / wiki + local data | HIGH |
| **Required keys** | `template` ("profile_v2"), `version`, `profile_id`, `name`, `description` | VERIFIED / local data (precursor_mission_profile_v1.json) | HIGH |
| **Optional keys** | `mission_plan_ref` (relative path string), `manifest_ref` (path string), `world_requirements`, `environment`, `parameters`, `phases` (inline array), `success_conditions` | VERIFIED / local data | HIGH |
| **Value types** | All JSON; `phases` is array of inline phase objects with nested `runtime_parameters` | VERIFIED / local data | HIGH |
| **Metadata/version conventions** | Top-level `template` + `version`; some profiles also carry per-phase `parameters` vs `runtime_parameters` | VERIFIED / local data | MEDIUM |
| **Reference fields** | `mission_plan_ref` → relative path to mission plan; `manifest_ref` → path string (inconsistent: one example uses absolute-ish `data/json-data/...`, another uses just filename) | VERIFIED / local data | HIGH |
| **Collection root** | `GalaxyGame::Paths::MISSIONS_V2_PROFILES_PATH` = `JSON_DATA.join('missions_v2').join('profiles')` | VERIFIED / code | HIGH |
| **Actual consumers** | Luna Rake resolves V2 profile path before legacy; EngineV2 `initialize` accepts manifest Hash but does not load/resolve profile itself | VERIFIED / code | HIGH |

### 3b. Mission Plan

| Attribute | Value | Evidence Source | Confidence |
|---|---|---|---|
| **Exists as separate file type** | Yes — one JSON per plan under `missions_v2/mission_plans/` | VERIFIED / local data (15 files inventoried) | HIGH |
| **Purpose** | Phase organization/order, DAG dependencies, task references; orchestrates mission flow | VERIFIED / wiki + local data | HIGH |
| **Required keys** | `template` ("mission_plan_v2"), `mission_plan_id`, `version`, `name`, `description`, `phases[]` | VERIFIED / local data (luna_precursor_mission_plan_v2.json) | HIGH |
| **Optional keys** | `cargo.manifest_ref`, `dag_execution_order`, `concurrent_operation_windows`, `critical_path`, `documentation_url`, `metadata` | VERIFIED / local data | HIGH |
| **Phase object keys** | `phase_id`, `reference_file` (relative path to phase JSON), `dependencies[]`, `conditions`, `estimated_duration_hours/days`, `priority`, `concurrent_with[]`, `notes` | VERIFIED / local data | HIGH |
| **Reference fields** | `phases[*].reference_file` → relative path to phase file; `cargo.manifest_ref` → path string | VERIFIED / local data | HIGH |
| **Collection root** | `GalaxyGame::Paths::MISSIONS_V2_PLANS_PATH` = `JSON_DATA.join('missions_v2').join('mission_plans')` | VERIFIED / code | HIGH |
| **Actual consumers** | Luna Rake checks V2 plans path before legacy fallback; EngineV2 `plan_tasks` reads inline phases from manifest Hash, not from mission_plan_ref | VERIFIED / code | MEDIUM |

### 3c. Phase

| Attribute | Value | Evidence Class | Confidence |
|---|---|---|---|
| **Exists as separate file type** | Referenced by `mission_plan.phases[*].reference_file` but phase files were NOT found in the local `missions_v2/phases/` directory during inventory. The directory may exist locally but was not confirmed present at this revision. | REPORTED / wiki + SESSION_GUIDANCE | MEDIUM |
| **Purpose** | Bounded stage with reusable task references and phase-level conditions/dependencies | VERIFIED / wiki | HIGH |
| **Required keys** | Not formally defined in source; mission plan `reference_file` implies separate JSON files | UNRESOLVED | — |
| **Reference fields** | Expected: `task_refs[]` pointing to reusable task definitions | UNRESOLVED | — |
| **Collection root** | `GalaxyGame::Paths::MISSIONS_V2_PHASES_PATH` = `JSON_DATA.join('missions_v2').join('phases')` | VERIFIED / code | HIGH |
| **Actual consumers** | EngineV2 `load_phase_tasks` resolves phase/task files under older `MISSIONS_PATH`; Rake hardcodes phase IDs | VERIFIED / code | HIGH |

### 3d. Manifest

| Attribute | Value | Evidence Class | Confidence |
|---|---|---|---|
| **Exists as separate file type** | Yes — one JSON per manifest under `missions_v2/manifests/` | VERIFIED / local data | HIGH |
| **Purpose** | Cargo, hardware, materials, consumables for mission execution | VERIFIED / wiki + local data | HIGH |
| **Required keys** | `manifest_id`, `version`, `archetype`, `description`, `craft`, `cargo` | VERIFIED / local data (hlt_prototype_manifest_v2.json) | HIGH |
| **Optional keys** | `payload_summary`, `metadata` | VERIFIED / local data | HIGH |
| **Craft sub-schema** | `craft.id`, `craft.name`, `craft.role` | VERIFIED / local data | HIGH |
| **Inventory sub-schema** | Array of `{id, count, role, task_affinity?, notes?}` | VERIFIED / local data | HIGH |
| **Reference fields** | `cargo.manifest_ref` (redundant self-reference in example); `required_hardware[*].task_affinity` used by EngineV2 capability extraction | VERIFIED / local data + code | HIGH |
| **Collection root** | `GalaxyGame::Paths::MISSIONS_V2_MANIFESTS_PATH` = `JSON_DATA.join('missions_v2').join('manifests')` | VERIFIED / code | HIGH |
| **Actual consumers** | Luna Rake seeds inventory from `required_hardware`/`consumables`; EngineV2 `extract_required_capabilities_from_manifest` reads `required_hardware[*].task_affinity` | VERIFIED / code | HIGH |

### 3e. Task

| Attribute | Value | Evidence Class | Confidence |
|---|---|---|---|
| **Exists as separate file type** | Yes — ~25 JSON files under `missions_v2/tasks/` | VERIFIED / local data (inventory) | HIGH |
| **Purpose** | Reusable operation definition; mission-specific values supplied through parameters, not near-duplicate definitions | VERIFIED / wiki | HIGH |
| **Required keys** | `metadata.template` ("task_v2.1"), `metadata.version`, `metadata.description`; `tasks[]` array with `task_id`, `name`, `description`, `priority`, `effects[]`, `completion_criteria` | VERIFIED / local data (task examples) | HIGH |
| **Optional keys** | `metadata.intended_usage`, `metadata.author`, `metadata.date_created`, per-task `steps[]` | VERIFIED / local data | HIGH |
| **Effect actions in dispatch table** | `deploy_unit`, `connect_units`, `construct_structure`, `set_unit_state`, `set_settlement_state`, `check_unit_state`, `transfer_resource`, `manufacture`, `advance_deployment_stages`, `request_import`, `register_to_bus` | VERIFIED / code | HIGH |
| **Effect actions NOT in dispatch table** | `add_to_inventory`, `set_status_flag`, `gate_open`, `deploy_unit` (with count), `set_unit_state` (partial) — these fall through to unknown-action branch returning true | VERIFIED / code | HIGH |
| **Collection root (V2)** | `GalaxyGame::Paths::MISSIONS_V2_TASKS_PATH` = `JSON_DATA.join('missions_v2').join('tasks')` | VERIFIED / code | HIGH |
| **Collection root (legacy V2 library)** | `GalaxyGame::Paths::TASKS_V2_PATH` = `MISSIONS_PATH.join('tasks_v2')` — **absent from repo** | VERIFIED / code + git | HIGH |

---

## 4. Representative Reference Chain

### Selected chain: `precursor_mission_profile_v1.json` → `luna_precursor_mission_plan_v2.json` → phase references → task definitions

**Selection rationale**: This is the most complete profile-to-plan chain present in the V2 data. The profile explicitly references both a mission plan and a manifest, contains inline phases with rich metadata, and the referenced mission plan has 8 phases with `reference_file` paths to separate phase documents. It exercises the full profile → plan → phase → task reference path (as far as evidence allows).

### Chain links

| Link | Path / Reference | Evidence Class | Source Type |
|---|---|---|---|
| Profile → Mission Plan | `precursor_mission_profile_v1.json.mission_plan_ref` = `"mission_plans/luna_precursor_mission_plan_v2.json"` | VERIFIED | local data |
| Profile → Manifest | `precursor_mission_profile_v1.json.manifest_ref` = `"data/json-data/missions_v2/manifests/lunar_precursor_manifest_v2.json"` | VERIFIED | local data |
| Plan → Phases | `luna_precursor_mission_plan_v2.json.phases[*].reference_file` = e.g., `"phases/gcc_mining_v2.json"` | VERIFIED | local data |
| Phase files exist? | `data/json-data/missions_v2/phases/` — **NOT FOUND** in inventory at this revision | UNRESOLVED | local data (inventory) |
| Plan → Tasks | Indirect: phases reference task definitions via phase files (unresolved because phase files not found) | UNRESOLVED | local data (gap) |
| EngineV2 resolves profile? | EngineV2 `initialize` accepts manifest Hash; does NOT load or resolve profile JSON | VERIFIED | code |
| EngineV2 resolves mission_plan_ref? | No — `plan_tasks` reads inline phases from manifest Hash, not from a resolved plan file | VERIFIED | code |
| EngineV2 resolves phase files? | `load_phase_tasks` resolves under older `MISSIONS_PATH`, not `MISSIONS_V2_PHASES_PATH` | VERIFIED | code |
| EngineV2 resolves tasks? | `load_task_library` reads `TASKS_V2_PATH` (old, absent); does NOT use `MISSIONS_V2_TASKS_PATH` | VERIFIED | code |

### Chain status: PARTIALLY TRACED

The profile → plan reference chain exists in the data. The plan → phase file references exist but the phase files are not present in the local inventory at this revision. The EngineV2 generic loader does NOT resolve any of these references through the V2 path family — it uses inline phases from manifest Hash or falls back to capability-based planning.

---

## 5. Inline-Phase / Direct-Task-Ref Compatibility Matrix

| Form | Classification | Evidence |
|---|---|---|
| Profile `phases[]` inline array (rich metadata with runtime_parameters) | **SUPPORTED** — EngineV2 `plan_tasks` consumes manifest["phases"] when present as Hash array. Profile stores them; Rake passes parsed profile as manifest Hash to engine. | VERIFIED / code + local data |
| Profile `phases[*].task_ref` (single task reference per phase) | **UNSUPPORTED** — EngineV2 does not resolve `task_ref` from inline phases. The field exists in the profile data but is not consumed by the generic loader. | VERIFIED / code |
| Plan `phases[*].reference_file` (separate phase JSON files) | **UNRESOLVED** — Phase files not found in local inventory at this revision. EngineV2 does not resolve them through V2 paths even if they exist. | UNRESOLVED |
| Manifest `required_hardware[*].task_affinity` → capability-based task selection | **SUPPORTED** — EngineV2 `extract_required_capabilities_from_manifest` reads this field and uses it for fallback planning. | VERIFIED / code |
| Legacy inline phases (older mission format, pre-V2) | **LEGACY COMPATIBILITY** — Luna Rake checks legacy paths before V2; EngineV2 `load_phase_tasks` resolves under `MISSIONS_PATH`. | VERIFIED / code |

---

## 6. Task Collections Distinguished

| Collection | Path constant | Resolves to | Present in repo? | EngineV2 consumer |
|---|---|---|---|---|
| **Reusable task library (legacy V2)** | `TASKS_V2_PATH` = `MISSIONS_PATH.join('tasks_v2')` = `data/json-data/missions/tasks_v2/` | No — absent from tracked tree | NO | EngineV2 `load_task_library` reads this path |
| **Mission-facing V2 tasks** | `MISSIONS_V2_TASKS_PATH` = `MISSIONS_V2_PATH.join('tasks')` = `data/json-data/missions_v2/tasks/` | Yes — ~25 files inventoried locally (gitignored) | YES (local only) | NOT used by EngineV2 generic loader |

**Key finding**: These two collections are NOT the same. The EngineV2 generic loader reads the old `TASKS_V2_PATH` which is absent from the repo. The V2 mission tasks under `MISSIONS_V2_TASKS_PATH` are discovered only by direct path or the Rake harness, not by the engine's task library loader.

---

## 7. Task-Input Declarations vs. Interpolation Sites

### Declarative task inputs observed

| Location | Field | Type | Evidence |
|---|---|---|---|
| Profile `parameters` | Top-level mission parameters (duration ranges, import dependencies) | Hash | VERIFIED / local data |
| Profile `phases[*].runtime_parameters` | Phase-specific runtime values (power_requirement, crew_required, etc.) | Hash | VERIFIED / local data |
| Task `tasks[*].effects[]` | Effect-level parameters (unit names, quantities, states) | Array of hashes | VERIFIED / local data |
| Task `tasks[*].completion_criteria` | Completion conditions (inventory_threshold, unit_state) | Hash | VERIFIED / local data |
| Plan `phases[*].estimated_duration_hours/days` | Phase duration estimates | Integer | VERIFIED / local data |
| Plan `dag_execution_order` | DAG execution sequence | Array of strings | VERIFIED / local data |

### Existing interpolation sites observed (read-only)

| Location | Mechanism | Evidence |
|---|---|---|
| EngineV2 `parameterize_task` | String substitution: replaces `$target_body` with `@target_body` in step values | VERIFIED / code |
| EngineV2 `deploy_unit_from_effect` | Normalizes unit names: `downcase.gsub(/[^a-z0-9]+/, '_')` → blueprint lookup | VERIFIED / code |
| Rake `seed_inventory_from_manifest` lambda | Iterates manifest `required_hardware`/`consumables`, creates inventory items | VERIFIED / code |
| Rake profile resolution | Checks V2 profile path before legacy paths; passes parsed manifest as Hash to engine | VERIFIED / code |

**No runtime substitution behavior is claimed.** The `$target_body` string substitution in `parameterize_task` is the only interpolation mechanism observed. No generic template/variable substitution system was found.

---

## 8. Template / Wiki Mismatches

| Mismatch | Wiki Statement | Actual Evidence | Classification |
|---|---|---|---|
| Profile `mission_plan_ref` resolution | Wiki implies EngineV2 resolves profile → plan → phase → task chain | EngineV2 does NOT resolve `mission_plan_ref`; reads inline phases from manifest Hash | CONFLICT — wiki describes intended behavior, code does not implement it |
| Phase files existence | Wiki and SESSION_GUIDANCE describe phases as separate JSON files under `missions_v2/phases/` | Phase files NOT found in local inventory at this revision | GAP — may exist locally but unconfirmed |
| Task library path | Wiki states EngineV2 loads from `missions/tasks_v2/` | That directory is absent from tracked repo; V2 tasks are under `missions_v2/tasks/` (gitignored) | CONFLICT — loader reads wrong path family |
| Effect dispatch completeness | Task examples use `add_to_inventory`, `set_status_flag`, `gate_open` effects | These actions are NOT in EngineV2's `execute_effect` dispatch table; fall through to unknown-action returning true | BUG — effects silently succeed without executing |
| Manifest ref format consistency | Wiki implies consistent path resolution | Profile examples use inconsistent manifest_ref formats (relative vs absolute-ish paths) | AMBIGUITY |
| Legacy CargoManifestLoader | Listed as completed task in agent-tasks | Current code contains literal control character before `{manifest_name}` — does not interpolate filename | BUG — loader is broken as written |

---

## 9. Owner Decisions and Bounded Follow-Up Boundary

### Unsettled owner decisions

1. **Profile ownership**: Who owns the profile-to-plan reference contract? Is `mission_plan_ref` a required field, optional, or deprecated?
2. **Manifest ref format**: Should `manifest_ref` use relative paths from the profile's directory, absolute-ish paths, or just filenames?
3. **Inline phases vs. file-based phases**: Are inline `phases[]` in profiles the primary authoring form, or is the separate phase-file format (via mission plan `reference_file`) the canonical form? Both exist but are not reconciled.
4. **Phase file existence**: Do phase files exist locally? If so, what is their schema? If not, is this intentional or a gap?
5. **Legacy compatibility policy**: What is the retirement timeline for inline phases, legacy `MISSIONS_PATH` references, and the old `TASKS_V2_PATH` task library?
6. **Effect handler completeness**: Should unknown-effect actions return true (current), false, or raise? Are `add_to_inventory`, `set_status_flag`, `gate_open` intentional future effects or abandoned legacy?

### Smallest justified documentation/template follow-up boundary

- Update wiki section 8 ("Existing implementation and verification boundary") to reflect the current EngineV2 loader path mismatch.
- Add a schema reference table to `docs/wiki/ui/07_mission_profiles_tasks_and_execution.md` documenting actual file shapes (not just design intent).
- No template or data file changes are authorized in this task.

### Candidate engineering follow-ups (no tasks created)

- EngineV2: resolve `mission_plan_ref` and load phase files from `MISSIONS_V2_PHASES_PATH`.
- EngineV2: fix `load_task_library` to use `MISSIONS_V2_TASKS_PATH` or make the path configurable.
- EngineV2: add missing effect actions (`add_to_inventory`, `set_status_flag`, `gate_open`) or reject unknown actions.
- Profile/plan reconciliation: standardize `manifest_ref` format; reconcile inline phases vs. file-based phases.
- Legacy CargoManifestLoader: fix literal control character bug.

---

## 10. Local Mission Data Evidence

### Tracked files (git ls-files)

None under `data/json-data/missions_v2/` — all V2 mission data is gitignored.

### Ignored / untracked files (local only)

| Path pattern | Provenance |
|---|---|
| `data/json-data/missions_v2/profiles/*.json` | Untracked / ignored (local) |
| `data/json-data/missions_v2/mission_plans/*.json` | Untracked / ignored (local) — 15 files inventoried |
| `data/json-data/missions_v2/tasks/*.json` | Untracked / ignored (local) — ~25 files inventoried |
| `data/json-data/missions_v2/manifests/*.json` | Untracked / ignored (local) |
| `data/json-data/missions_v2/task_index/all_tasks.json` | Untracked / ignored (local) |
| `data/json-data/missions_v2/guides/*.md` | Untracked / ignored (local) |
| `data/json-data/missions_v2/phases/` | **ABSENT** from inventory at this revision — could not determine provenance |

### Ambiguous evidence

- Phase files: the mission plan references phase files via `reference_file`, but the `phases/` directory was not found in the local inventory. This is a gap, not a contradiction — the files may have been removed or never created for some plans.
- `luna_base_profile_v2.json`: referenced in SESSION_GUIDANCE and Rake code but was NOT found in the current file inventory at this revision. Only `precursor_mission_profile_v1.json` was confirmed present.

---

## 11. Issues Discovered (Not Anticipated by Task)

1. **Dual manifest_ref formats**: The profile example uses `"data/json-data/missions_v2/manifests/lunar_precursor_manifest_v2.json"` (absolute-ish) while the plan example uses just `"lunar_precursor_manifest_v2.json"` (filename). No resolution logic exists in code to handle both.

2. **EngineV2 constructor accepts String or Hash for manifest**: When String, it joins against `MISSIONS_PATH` (legacy path), NOT `MISSIONS_V2_MANIFESTS_PATH`. The Rake workarounds this by passing a parsed Hash. This is a latent bug — any caller passing a String path to a V2 manifest will resolve incorrectly.

3. **`parameterize_task` uses Marshal deep-copy**: Unusual pattern for a simple parameterization function. No security risk observed (data comes from local JSON), but worth noting as an unusual implementation choice.

4. **Profile `phases[*].parameters` vs `runtime_parameters` inconsistency**: Some phases use `parameters`, others use `runtime_parameters`. No schema enforces one over the other.

5. **Task template versioning**: All task examples use `template: "task_v2.1"` with no indication of what v2.2 or later might contain. No migration path between task template versions is evident.

---

## 12. Follow-Up Tasks Needed (Candidate Only)

- Schema report review and owner decisions (blocked by this research).
- Documentation/template-only task for wiki updates reflecting current EngineV2 behavior.
- EngineV2 loader fix: resolve `mission_plan_ref` and phase files from V2 paths.
- EngineV2 loader fix: update `load_task_library` to use `MISSIONS_V2_TASKS_PATH`.
- Effect handler completeness: add missing actions or reject unknowns.
- Profile/plan data reconciliation: standardize manifest_ref format; reconcile inline vs. file-based phases.
- Legacy CargoManifestLoader repair (separate task).
- Local profile inventory (blocked by this research — `2026-12-25-HIGH-RESEARCH-MISSIONS-V2-PROFILE-DATA-INVENTORY.md`).

---

## 13. Handoff Summary

**Report path**: `projects/galaxyGame/summaries/2026-12-25-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md`

**Key schema findings**:
- Five distinct file types exist in the V2 data: profile, mission plan, phase (referenced but not found), manifest, task. Each has a clear purpose and JSON schema observed from local examples.
- EngineV2 does NOT resolve the profile → plan → phase → task chain through V2 paths. It reads inline phases from manifest Hash or falls back to capability-based planning. The generic task library loader reads an absent legacy path.
- Two task collections are distinct: `missions/tasks_v2/` (legacy, absent) vs `missions_v2/tasks/` (V2 mission tasks, gitignored). EngineV2 only reads the former.
- Task effects like `add_to_inventory`, `set_status_flag`, `gate_open` are not in the dispatch table and silently succeed.

**Unresolved owner decisions**: Profile-to-plan reference contract, manifest_ref format standardization, inline vs. file-based phases, phase file existence, legacy compatibility policy, effect handler completeness.

**Evidence gaps**: Phase files not found; `luna_base_profile_v2.json` not confirmed present; spec/fixture deep inspection was out of scope.

---

## REVIEW GATE — STOP

This report is submitted for independent review under `REVIEW_AGENT_GUIDE.md`. Do not mark the task complete, begin dependent work, or treat this research report as an approved authoring contract until:

1. **Reviewer disposition** — an independent reviewer has assessed this report and issued GO, REVISE, or STOP.
2. **Human authorization** — after reviewer GO, the human explicitly authorizes task closeout and/or next dependent step.

No application implementation, staging, commit, push, merge, or deployment follows from this task.
