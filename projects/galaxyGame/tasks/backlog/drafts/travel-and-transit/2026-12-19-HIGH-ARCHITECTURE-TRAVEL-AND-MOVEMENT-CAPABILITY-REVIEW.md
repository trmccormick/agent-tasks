---
status: draft
resume: false
priority: HIGH
type: architecture
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-19
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `GalaxyGame`, `galaxyGame`, `drafts/travel-and-transit` and `2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW` when drafting the task. Use `current` as the default `drafts/travel-and-transit`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md \
              projects/galaxyGame/tasks/active/2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md && test -f projects/galaxyGame/tasks/active/2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts/travel-and-transit is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read <project-repo>/docs/wiki/README.md first; it is the required project wiki and documentation index. Follow relevant links into docs/wiki/ and other docs/ material before acting. The project repository's root README.md must link to this index.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/galaxyGame/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Record the evidence required by the task and update it at the specified checkpoints. For routine low-risk work where no report is required, provide a concise evidence-based handoff at closeout. Never create a report solely to satisfy a generic template when the task and guardrails do not require one.
  In chat, provide only the report path and concise status; do not paste the report or raw command output.

Closeout: follow SESSION_CLOSEOUT.md only.
```

**IMPORTANT: Do not modify or abbreviate the text above.**
Copy it exactly as-is when dispatching this task to an agent.
This is the startup contract — every element is required.

---

**DRAFT ONLY — NOT DISPATCHABLE.** This is a read-only capability-reconciliation review. It does not authorize application-code, schema, API, UI, JSON, blueprint, Rake, test, or deployment changes; edits to other task files; or creation/dispatch of implementation tasks. The owner must review the findings and select any subsequent bounded work. Rails 8 stabilization remains the immediate implementation priority; this review must not delay it.

# Travel and movement capability reconciliation

## Objective

Reconcile the existing GalaxyGame work on travel and movement into one evidence-based view of what already exists, what is usable, what is disconnected or defective, and what remains to be done. Recommend the smallest coherent follow-up sequence without replacing `Mission::TransitEngine`, creating a parallel mission/transit engine, or assuming that `SpatialLocation` alone is a movement system.

Use two end-to-end scenarios to test the architecture:

1. **Spacecraft:** a craft begins at an Earth launch location (Cape Canaveral is an illustrative scenario, not an approved physical launch-site model), departs, travels toward Luna, reports progress/position, and arrives/lands.
2. **Surface unit:** a deployed CAR-300 or SMR-500 travels from its current surface location to a worksite, reports movement/progress, and transitions to work.

The review must distinguish launch/deployment, movement/transit, arrival/landing, and subsequent AI Manager operation. These are separate readiness gates.

## Read first

1. Read the current project wiki index, then follow relevant links. In particular:
   - `docs/wiki/player/space_and_surface_operations.md`
   - `docs/wiki/engineering/game_time_and_simulation_loop.md`
   - `docs/wiki/design/starsim_and_protection_classes.md`
   - `docs/wiki/engineering/inventory_items_and_active_unit_lifecycle.md`
   - `docs/wiki/logistics/import_order_and_cycler_models.md`
   - `docs/wiki/ui/02_player_view_architecture.md`
   - `docs/wiki/NEEDS_REVIEW.md`
   - `docs/wiki/engineering/travel_and_movement.md` (consolidated durable context)
2. Read this folder's README and all historical source-material files. Treat the old proposals as leads, not current decisions.
3. Read the existing focused [TransitEngine Orbital Data draft](../transit-engine-orbital-data/2026-12-11-MEDIUM-BUGFIX-TRANSIT-ENGINE-ORBITAL-DATA-CONTRACT.md) and its README. Do not repeat or absorb that focused repair into this task.
4. Read the HLT Prototype launch folder's README and synthesis-linked readiness material. Do not repeat the broad HLT audit or reopen its settled sequence.
5. Read the Space Operations UI/API readiness draft in the galaxy-game-ui project. Treat it as a downstream consumer requirement, not a source of simulation authority.
6. Inspect the current Rails 8 branch and record the exact commit SHA. Recheck all prior claims against current code.

## Investigation

### A. Inventory existing travel and movement components

Trace current code and callers for at least:

- `Mission::TransitEngine`: transfer-window calculation, transit-duration calculation, topology guards, fallback behavior, `schedule_departure`, `has_arrived?`, and `days_remaining`.
- Persistent mission/transit/execution records, if any; determine whether scheduling persists anything or merely returns a value object/hash.
- Cycler transport records, scheduler jobs, progress jobs, cargo handoff, arrival processing, and the actual scheduled/called entry points.
- `Craft::BaseCraft`, craft launch/departure/arrival/landing paths, `SpatialLocation`, `CelestialLocation`, docking, and orbit associations.
- `Units::BaseUnit`, `Units::Robot`, robot/task/order execution, deployment paths, and surface locations.
- The authoritative game-time source, coordinated advancement path, and every relevant simulation processor/job.
- GalaxyGame API serializers/endpoints and the galaxy-game-ui Space Operations/Surface Operations data expectations.

For each capability, identify exact file/method, caller, persisted state affected, game-time basis, and whether the path is actually invoked by the canonical simulation flow. Distinguish isolated methods/specs, legacy code, Rake-only shortcuts, scheduled jobs, and callable production paths. Record tests only if they are actually executed under separate authorization; this review is read-only.

### B. Reconcile existing design and prior tasks

- Separate natural celestial-body orbital position calculation from manufactured craft travel and surface-unit movement.
- Reconcile the canonical Space and Surface Operations distinction: common planning concepts do not make the two activity models or player interfaces identical.
- Reconcile the intended game-time contract with actual runtime code; the wiki's proposed coordinated loop is design direction, not proof of implementation.
- Reconcile the historical orbital-position task and unit-order research with current wiki/source findings. Identify which ideas remain useful, are obsolete, or conflict with current design.
- Reconcile the existing TransitEngine orbital-data repair, HLT deployment readiness/synthesis, and UI/API readiness task. Avoid duplicate scope and preserve their dependency boundaries.



**Owner-confirmed view hierarchy (2026-12-19):** The review must explicitly reconcile three distinct planetary/surface presentation scales and their data dependencies:

- **Planetary / celestial view — SimEarth-inspired:** broad planetary context (body, environment, and large-scale planetary systems/change). Much of this design is already written, but its implementation in the separate `galaxy-game-ui` project is not yet complete. Distinguish documented intent from implemented UI.
- **Surface view — Freeciv / Civilization II-inspired:** the initial strategic, map-based surface view for simplified movement of units and equipment across a celestial body's surface. **Only a crude, partial version currently exists**; do not describe the strategic surface experience as complete. This is an initial direction, not a final-state commitment or a requirement to reproduce either game.
- **Settlement view — SimCity-inspired:** the intended more detailed local-scale view of a settlement and its surroundings, including buildings, infrastructure, facilities, units, equipment, construction, logistics, and local activity. **No settlement view exists in any form today**; this is a future capability.

These are intended views at different scales over one coherent world model, not three independent simulations. The future surface and settlement views should consume the same authoritative surface positions and movement state while presenting different levels of detail. This is a target architecture, not a description of current UI integration. Surface Operations uses celestial location to identify the body being operated on; celestial location is not the unit's surface position. Surface movement is distinct from natural celestial motion and spacecraft transit.

Record the owner-confirmed implementation baseline accurately: the planetary/celestial view is substantially documented but not fully integrated; only a crude, partial surface view exists; and no settlement view exists in any form. Trace the separate `galaxy-game-ui` implementation to determine precisely what that partial surface view contains, what is connected to authoritative data, and what remains. Do not assume that a view is implemented because its design is documented. Do not expand this read-only review into UI implementation or change the existing task boundaries.

**Separate Space Operations UI inspiration:** The Space Operations views in `galaxy-game-ui` are inspired by the separate EVE Dashboard application's presentation and interaction patterns. Selected JavaScript modules are being ported/adapted as examples for tuning the UI against a working GalaxyGame API. This is distinct from the SimEarth / Freeciv-Civ II / SimCity references for planetary, surface, and settlement view scales. Review the existing [JavaScript reuse and porting plan](https://github.com/trmccormick/galaxy-game-ui/blob/main/docs/wiki/javascript-reuse-and-porting-plan.md) and the Space Operations API readiness draft. Identify actual existing ports versus reference-only examples, but do not implement or tune UI code in this read-only movement review. GalaxyGame remains authoritative; EVE-specific schemas, endpoints, and rules must not be imported.

### C. Determine the minimum movement contract

Evaluate, without prescribing a schema prematurely, the information needed for:
- origin/reference position and its coordinate frame, units, and time/epoch;
- authoritative current position and timestamp/game time;
- destination and route/ordered waypoints;
- trajectory or domain-specific movement model where applicable;
- movement/order state, active leg/waypoint, progress, interruption, pause, and arrival;
- provenance/validity, including unavailable positions versus valid origin coordinates;
- last-known information and freshness for remote UI contexts.

Determine whether existing records can express these concepts. Evaluate tick-based updates, query-time calculation, and a hybrid of deterministic calculation from persisted movement inputs plus controlled snapshots/events. Address fractional game time, large jumps, retries, idempotency, route changes, pause/resume, arrival, and worker failure. Do not assume that repeated delta accumulation from a stale `SpatialLocation` is safe, or that linear interpolation is a physically correct interplanetary trajectory.

Recommend a shared lifecycle/contract only where useful, with spacecraft-specific transit/trajectory behavior and surface-unit-specific mobility/path behavior. Keep the gameplay fidelity proportionate; do not propose N-body physics, full robotics pathfinding, or a universal coordinate-transformation framework absent a concrete requirement.

### D. Classify readiness and sequence

Classify each relevant capability as:
- implemented and connected to the canonical runtime path;
- implemented but disconnected or legacy-only;
- state/destination assignment without actual movement;
- design intent or historical proposal only;
- present but defective or constrained;
- absent;
- owner decision required;
- downstream consumer requirement.

Recommend dependency-ordered, bounded follow-up work. Identify whether the existing TransitEngine repair is prerequisite, parallelizable, or independent. Separate:
1. Rails 8 stabilization;
2. StarSim/body position initialization and natural orbital evolution;
3. spacecraft transfer planning;
4. persistent craft transit execution and position reporting;
5. surface-unit orders and physical movement;
6. API/UI exposure and last-known state;
7. HLT deployment and AI Manager operation.

Do not assume these are all sequential if source evidence demonstrates otherwise. Do not create follow-on task files or select the next implementation task.

## Boundaries

- Read-only review. No code, schema, data, API, UI, wiki, or task-file changes.
- No Rake execution, test execution, deployment, commit, or push.
- Do not modify or merge the separate TransitEngine orbital-data draft, HLT drafts, or galaxy-game-ui task.
- Do not treat the current transit engine as absent; assess and reuse it.
- Do not treat a transfer estimate or arrival helper as proof of persistent transit execution or spatial position updates.
- Do not assume `SpatialLocation` is the sole or canonical location model until associations and consumers are traced.
- Do not assume all entities share one movement algorithm or update cadence.
- Do not use wall-clock time as a substitute for authoritative game time without identifying the existing contract and its limitations.
- Do not make launch-site, HLT flight-profile, trajectory-physics, or AI Manager ownership decisions for the owner.

## Deliverable

Create one concise evidence-based report:
`projects/galaxyGame/summaries/2026-12-19-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md`

It must contain:
1. Exact branch and commit inspected.
2. A source/caller/persistence/runtime-path matrix for transit, craft, cycler, robot, game clock, and API/UI.
3. A reconciliation of historical tasks and current wiki intent, with obsolete assumptions called out.
4. A clear separation of transfer planning, persistent execution, spatial-position calculation/reporting, and UI presentation.
5. A readiness classification and dependency-ordered recommendation that reuses existing drafts.
6. Explicit owner decisions and deferred questions.
7. A statement of what was inspected, what was not run, and why.

No implementation tasks are to be created by the reviewer. The owner will decide which findings warrant separate drafts.

## Acceptance Criteria

- [ ] The report records the exact Rails 8 branch and commit inspected.
- [ ] Existing transit, cycler, craft, robot, game-time, spatial, API, and UI paths are traced to callers and persisted effects; unverified callability is labeled.
- [ ] Natural celestial motion, craft transit, and surface-unit movement are treated as distinct problems.
- [ ] The SimEarth-inspired planetary/celestial view, Freeciv/Civ II-inspired strategic surface view, and SimCity-inspired settlement view are distinguished; implementation status is accurately stated (planetary view substantially documented but not fully integrated, crude partial surface view exists, no settlement view exists); shared surface state is described as a future integration requirement.
- [ ] The separate EVE Dashboard inspiration for Space Operations views and the JavaScript reference/porting examples are acknowledged without conflating them with planetary/surface/settlement scale references or importing EVE domain assumptions.
- [ ] The current TransitEngine and its separate orbital-data repair are accurately assessed and reused rather than replaced.
- [ ] Existing historical review tasks and current HLT/UI drafts are reconciled without duplicate implementation scope.
- [ ] The report separates established design intent, source inspection, runtime verification, historical proposals, and unresolved owner decisions.
- [ ] No code, schema, API, UI, data, Rake, tests, wiki, or task files are changed by the reviewing agent; no implementation tasks are created or dispatched.

## Dependencies and Related Work

**Prerequisite:** Rails 8 stabilization remains the immediate implementation priority. This read-only review may be performed without delaying it, but all source conclusions must identify the inspected commit and be rechecked after stabilization.

**Related drafts and records:**
- `projects/galaxyGame/tasks/backlog/drafts/transit-engine-orbital-data/` — focused TransitEngine orbital-data repair.
- `projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/` — HLT deployment/operations sequence.
- `projects/galaxy-game-ui/tasks/hold_for_review/2026-12-12-HIGH-SPACE-OPERATIONS-LIVE-API-AND-SPATIAL-DATA-READINESS.md` — downstream UI/API readiness.
- `projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/source-material/` — historical review inputs, not dispatchable tasks.

**Blocks:** No implementation task is automatically authorized by this review. The owner will select any follow-up work after reviewing the findings.

---

## 🟡 DRAFT STATUS NOTE (for tasks in tasks/backlog/drafts/)

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting independent review and the human's final review. It has NOT yet been approved for promotion or dispatch.

**Current State**: In `tasks/backlog/drafts/` (committed only when the human directs)  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to `tasks/backlog/current/` by default, or to the applicable documented workstream/phase folder  
**Do NOT dispatch implementation** until the designated checker has completed the authorized final pass and the task is in its approved backlog location with `status: backlog`. Approval does not itself dispatch or move the task to `active/`; it remains in backlog until the human dispatches it.

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

## 📝 HUMAN DRAFT REVIEW CHECKLIST (before authorizing the final readiness check)

**Applies only while `status: draft`. This records the human's substantive review; it does not direct the human to move the file. The final checker performs the authorized promotion after the human sends the final-pass handoff.**

After review agent has returned assessment:

- [ ] Acceptance Criteria are clear and measurable (no ambiguity)
- [ ] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [ ] Dependencies listed and verified against status.md (all prerequisites exist)
- [ ] No contradictions in the task specification
- [ ] Architecture aligns with current codebase patterns (review agent verified)
- [ ] Review agent disposition is GO (not REVISE or STOP)

**Once satisfied:** Send the revised task to the designated final checker with `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`. That handoff authorizes promotion on PASS. Do not perform a separate manual move or require a second approval after PASS.
