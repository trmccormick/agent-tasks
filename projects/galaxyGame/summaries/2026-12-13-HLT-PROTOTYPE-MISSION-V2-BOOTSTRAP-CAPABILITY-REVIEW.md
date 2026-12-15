# HLT Prototype → missions_v2 bootstrap → AI Manager handoff

**Date:** 2026-12-13  
**Status:** RESEARCH / PLANNING — not implementation  
**Primary code baseline:** `upgrade/rails-8.2` (WIP; Gemfile `rails ~> 8.1.4`, Ruby 3.4.13)  
**Secondary baseline:** `main` (Rails 7 line) — domain services largely parallel  
**Scope:** Establish the HLT Prototype demonstrator path from Cape through surface deploy, then **hand control to the AI Manager** for unit dispatch and base operations monitoring.  
**Non-goals:** Full Δv physics, Venus/Titan harvesting, L1/LEO depots, AI training integration, permanent Rake-as-brain.

---

## 1. Target end-state (owner intent)

```text
Cape Canaveral (seeded)
  → HLT Prototype exists as a tracked craft (not spawned on Luna)
  → load manifest cargo (robots, solar frame/panels, hub, RTG, etc.)
  → flight legs (status/location advance — simplified OK if labeled)
  → GCC/comms sat release as separate orbital craft
  → land at Luna
  → cargo → settlement inventory (metadata unit_type)
  → missions_v2 / TaskExecutionEngineV2 executes deploy tasks
  → verify units / connections where possible
  → AIManager::Manager takes control (advance_time / strategy)
  → Manager dispatches work and monitors base ops
  → bootstrap Rake EXITS (must not remain the operating script)
```

**Wiki rule (ESTABLISHED):** Rake is a development instrument and evidence path. The AI Manager must not depend on replaying the Rake. V2 is an execution foundation; full V2→AI training integration remains incomplete.

---

## 2. Authority and branch notes

| Layer | Authority |
|-------|-----------|
| Runtime behavior | Code on the branch under test |
| Mission story / progression | Live wiki + owner decisions |
| JSON equipment / manifest | Local json-data work (laptop); may lag git |
| agent-tasks | Drafts, NEEDS_REVIEW, summaries |

**Branch reality:**

- `upgrade/rails-8.2` is pushed and is the preferred research target for “next” runtime.
- It is explicitly **work in progress**.
- Public Gemfile shows **Rails 8.1.4**, not 8.2 — treat name as upgrade line.
- Domain services reviewed (`TaskExecutionEngineV2`, `Manager`) match the main-era API shape; do not assume every seed/JSON path is identical without local verify.

---

## 3. What already exists (VERIFIED / REPORTED)

### 3.1 World origin — Cape

**EXISTS (seed pattern, owner-supplied):**

- `EARTH-01` celestial body  
- `Location::CelestialLocation` Cape Canaveral (`28.57°N 80.65°W`)  
- `Settlement::BaseSettlement` **Cape Canaveral Spaceport** (AstroLift ownership in seed)  
- locationable link when nil  

**Implication:** Launch origin need not be invented. Bootstrap must **fail hard** if Cape / EARTH-01 missing.

### 3.2 TaskExecutionEngineV2

**Path:** `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`  
**On:** `upgrade/rails-8.2` and `main` (same conceptual API)

| API | Behavior |
|-----|----------|
| `initialize(target_body, manifest_or_path = {})` | Body string/id or object; manifest **Hash** or path under missions |
| `settle` | `plan_tasks` then `execute_tasks` |
| `execute_task` / effects | `deploy_unit`, `connect_units`, `construct_structure`, `set_unit_state`, `set_settlement_state`, `check_unit_state`, `transfer_resource`, `manufacture`, `advance_deployment_stages`, `request_import`, … |
| Settlement | Finds settlement for body or **creates temporary** base + location |

**Critical constraints:**

1. Constructor is **(target_body, manifest)** — not “mission id only.”  
2. Deploy path expects settlement-scoped inventory and historically **`metadata['unit_type']`** for item→unit resolution (luna_mission pattern).  
3. Blind `settle` after phase-only planning can be thin; **explicit task lists** are safer for demonstrator honesty.  
4. Temporary auto-created settlements are a footgun for demos — prefer explicit Luna settlement create/find before V2 deploy.

### 3.3 AI Manager handoff surface

**Path:** `galaxy_game/app/services/ai_manager/manager.rb` (`upgrade/rails-8.2`)

| API | Role |
|-----|------|
| `Manager.new(target_entity:, system_orchestrator: nil)` | Settlement (or lavatube-like) is the managed entity |
| `advance_time` | System orchestrate (optional), service orchestrate, economic metrics, pending missions/requests, **StrategySelector** → execute action |
| `start_mission` / `advance_mission` / `queue_mission` | Mission plumbing via ServiceCoordinator / SharedContext |
| `acquire_resource` / scouting helpers | Ops after bootstrap |

**Handoff contract (EXPECTED):**

```text
After successful V2 deploy + verification:
  manager = AIManager::Manager.new(
    target_entity: luna_settlement,
    system_orchestrator: optional_orchestrator
  )
  N.times { manager.advance_time }   # smoke only
  # Bootstrap Rake prints summary and EXITS
```

Further operation is Admin UI / pre-player sim / normal loop — **not** infinite Rake control.

### 3.4 Reference Rakes and patterns

| Asset | Use for demonstrator |
|-------|----------------------|
| `luna_mission:execute` (main-era pattern) | Best reference: Cape awareness, V2 init shape, `unit_type`, verify-after-deploy, honest failure |
| GCC sat factory + `deploy('orbital')` | Model for **sat release**, not for HLT spawn-at-Luna |
| `ai_manager.rake`, teaching/sol Rakes | Manager/tick patterns; not HLT Prototype story |
| Old demonstrator Rake | Treat as **replace** if spawn-in-place / wrong Engine init |

### 3.5 Craft / inventory building blocks

**EXISTS in domain (general):**

- Craft models (e.g. HeavyLander / BaseCraft family)  
- Inventory / install_unit patterns  
- Blueprint + operational data lookup paths  
- Satellite create + orbital deploy paths (GCC tests)

**WEAK / PARTIAL:**

- First-class craft **transit state machine** (grounded → transit → orbit → landing → landed)  
- Carrier **payload release** as a dedicated service  
- Guaranteed inventory lifecycle (item consume → active unit) across all code paths  

### 3.6 JSON / data layer (parallel track)

Work on laptop json-data has advanced Prototype fit, manifest, robots (CAR/SMR), solar frame/panels, RTG canonicalization, mass convention notes. **Git may lag local json-data.**

| Area | State |
|------|--------|
| Prototype craft BP/OD recommended_fit | Largely aligned to existing equipment; modules empty; legs/battery/solar direction refined |
| Manifest v2.x | Evolving; robots + solar expansion package + hub/RTG intent |
| Mk1 renames | Partial (solar_expansion, umbilical, RTG family, etc.) |
| Mass convention | empty_mass includes installed fit; payload manifest-only; propellant separate |
| Tank sizing / full-flight propellant | OPEN |
| Robot OD power/mobility | Partially unified |

---

## 4. Gaps blocking “complete missions_v2 demonstrator → Manager control”

Ordered by dependency (hard blockers first).

### BLOCKER 1 — Tracked craft lifecycle (not spawn-at-Luna)

**Need:** HLT created only at Cape; status/location advances through legs; never `create!` already landed on Luna.

**Expected contract:**

| State | Meaning |
|-------|---------|
| `grounded_cape` | At Cape Spaceport |
| `in_transit` | En route (simplified time OK) |
| `lunar_orbit` | Pre-landing |
| `landing` / `landed` | Surface association with Luna settlement |

Storage may be `operational_data` keys until a first-class column/enum exists. Must be **documented and logged**.

### BLOCKER 2 — Manifest + inventory seed correctness

**Need:** Manifest cargo list matches available BP/OD ids; items land in **settlement inventory** with:

```json
"metadata": { "unit_type": "<same_id_as_blueprint>" }
```

**Risks:**

- `hardware_type` vs `unit_type` mismatch (known demonstrator issue class)  
- Missing OD for some recommended_fit units (engines/tanks/nav/PDU gaps in mass/OD completeness)  
- Robot STI: inventory→`Units::Robot` vs `BaseUnit` paths still inconsistent  

### BLOCKER 3 — Sat release as real object

**Need:** GCC/comms (or prototype sat) becomes a **separate craft**, orbital deploy, not only a cargo line item left on the HLT.

**Compose from:** craft factory path + `deploy('orbital')` + remove from HLT cargo.  
**Missing:** single “release_from_carrier” service (BUILD-OUT or Rake composition).

### BLOCKER 4 — Honest TaskExecutionEngineV2 execution

**Need:**

1. Explicit Luna settlement (named) before deploy  
2. Inventory present with `unit_type`  
3. Ordered tasks_v2 JSON matching prototype surface goals (robots, solar package, hub/RTG, charging, optional pad)  
4. Execute via public API paths; **fail Rake on failed effect**  
5. Post-verify units/connections (luna_mission style)

**Avoid:**

- Constructor misuse (mission id only)  
- `execute_next_task` if nonexistent  
- Rescuing all errors and printing “Complete”  

### BLOCKER 5 — AI Manager handoff is real and bounded

**Need:**

1. Bootstrap flag on settlement (e.g. operational_data)  
2. `Manager.new(target_entity: luna_settlement, …)`  
3. N × `advance_time` smoke (e.g. 1–7 ticks)  
4. Log StrategySelector actions if any  
5. **Rake exits**

**Not required for first success:** full economic sustainability, imports loop perfection, LLM planner success.

### NON-BLOCKER (defer)

- High-fidelity propellant burns / Δv  
- Perfect tank OD for all variants  
- Folder consolidation power/ vs energy/  
- Full inventory lifecycle rewrite  
- Rails 8.1 Zeitwerk cleanup unless it prevents boot  

---

## 5. Proposed bootstrap Rake (design only)

**Suggested name:** `missions_v2:hlt_prototype_bootstrap`  
**Branch preference:** Implement when runtime is stable enough to boot seeds; prefer not to pile mission design only on a broken upgrade branch.

| Phase | Responsibility | Exit criteria |
|-------|----------------|---------------|
| 0 | Preconditions | EARTH-01, Cape Spaceport, LUNA-01 present |
| 1 | Craft at Cape | HLT Prototype record + cargo loaded + fit status |
| 2 | Flight spine | Status sequence logged; sat released as own craft |
| 3 | Land + inventory | Landed association; settlement inventory seeded with unit_type |
| 4 | V2 deploy | Tasks run; failures abort; units verified |
| 5 | Manager handoff | advance_time × N; summary; Rake exit |

**Success criteria:**

1. HLT never created already on Luna  
2. Sat exists as separate orbital craft after release  
3. Deploy consumes inventory / creates units with verification  
4. Failures abort (no false Complete)  
5. Ends with Manager ticks, then exits  
6. Re-runnable (unique names or cleanup policy)

---

## 6. missions_v2 data expectations

| Artifact | Expectation |
|----------|-------------|
| Profile / phases | Cape → transit → sat_release → land → surface_deploy (surface tasks only after land) |
| Manifest | Prototype cargo only; ids match BP/OD; mass under payload limit when known |
| tasks_v2 | Deploy/connect/set_state tasks for solar package, hub, RTG, robots, charging — scoped to demonstrator |
| Craft OD/BP | recommended_fit consistent; empty_mass convention documented |
| Out of scope in profile | Operational Mk1, precursors, PSR mining, depots, Mk2/Mk3 |

---

## 7. AI Manager post-handoff expectations (what “takes control” means)

**In scope after handoff:**

- `advance_time` runs StrategySelector against settlement state  
- ServiceCoordinator processes pending missions/resource requests when present  
- Units that exist can be operated by existing services as Manager chooses actions  
- Monitoring = logs + settlement/unit state inspection after ticks  

**Out of scope / incomplete:**

- Claiming V2 tasks are “learned” by the AI  
- Guaranteeing optimal base ops  
- Replacing missing power/ISRU chains with Rake scripts  

---

## 8. Work package breakdown (for dispatch planning)

### WP-A — Research / contracts (this document)

- [x] Branch capability matrix  
- [x] EngineV2 + Manager API  
- [x] Blocker list  

### WP-B — JSON readiness (laptop / json-data)

- [ ] Freeze demonstrator manifest ids against disk BP/OD  
- [ ] Ensure every deployable cargo line has BP + OD + unit_type story  
- [ ] Surface task list (tasks_v2) for prototype only  
- [ ] Document OPEN tank/propellant as ASSUMPTION  

### WP-C — Code capability (Rails branch)

- [ ] Confirm Cape seed runs on upgrade branch  
- [ ] Confirm craft create + inventory APIs  
- [ ] Confirm deploy_unit path + unit_type  
- [ ] Confirm Manager#advance_time boots without fatal missing deps  
- [ ] Optional: minimal craft status helper (operational_data)  

### WP-D — Bootstrap Rake implementation

- [ ] Implement phases 0–5 per §5  
- [ ] Fail-hard verification  
- [ ] No spawn-at-Luna  

### WP-E — Evidence / NEEDS_REVIEW

- [ ] File residual gaps (inventory lifecycle, Robot STI, Game vs GameSimulation) without blocking bootstrap  
- [ ] Mark Rake as instrument, not AI brain  

---

## 9. Risk register

| Risk | Impact | Mitigation |
|------|--------|------------|
| upgrade/rails-8.2 unstable boot | Blocks Rake proof | Validate boot/seeds first; fall back to main for pattern |
| JSON on laptop ≠ branch data tree | Deploy id misses | Path checks + fail with missing id list |
| V2 creates wrong temporary settlement | Confusing demo state | Explicit settlement create/find |
| Inventory metadata wrong | deploy_unit no-ops or wrong type | unit_type only; verify counts |
| Manager advance_time depends on half-wired services | Noisy failures | Rescue only at tick boundary with clear log; still exit |
| Old demonstrator confuses agents | Wrong pattern copied | Deprecate/replace; point to this summary |

---

## 10. Recommended next actions (owner)

1. **Accept this summary** as the planning baseline for demonstrator → Manager handoff.  
2. **WP-B:** lock manifest + tasks_v2 surface list against disk (JSON track).  
3. **WP-C:** local verify on `upgrade/rails-8.2` — boot, Cape seed, Manager#advance_time once.  
4. **Only then** dispatch Rake implementation (WP-D) with this file as the contract.  
5. Keep NEEDS_REVIEW for lifecycle/STI/clock dual-class — do not expand bootstrap into a global rewrite.

---

## 11. One-page checklist (dispatch gate)

Before claiming “ready to dispatch complete missions_v2 demonstrator”:

- [ ] Cape + LUNA-01 seed OK on target branch  
- [ ] Prototype craft BP/OD + manifest ids resolve on disk  
- [ ] Cargo → inventory uses `unit_type`  
- [ ] Flight spine defined (even if simplified)  
- [ ] Sat release produces separate craft  
- [ ] V2 tasks listed and executable; failures abort  
- [ ] Post-deploy unit verification defined  
- [ ] Manager#advance_time handoff defined; Rake exits  
- [ ] Out-of-scope list honored (no PSR/depots/Mk2 as prototype work)  

---

*End of summary. Planning document only — no code or JSON was modified by this review.*
