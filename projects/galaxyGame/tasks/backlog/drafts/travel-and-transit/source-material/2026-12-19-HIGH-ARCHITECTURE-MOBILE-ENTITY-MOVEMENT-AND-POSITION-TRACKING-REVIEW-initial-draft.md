> **SUPERSEDED INITIAL DRAFT — NOT DISPATCHABLE.** Preserved for history. Replaced by the consolidated, template-corrected Travel and Transit capability review in the parent folder.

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

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `GalaxyGame`, `galaxyGame`, `drafts` and `2026-12-19-HIGH-ARCHITECTURE-MOBILE-ENTITY-MOVEMENT-AND-POSITION-TRACKING-REVIEW.md` when drafting the task. Use `current` as the default `drafts`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/2026-12-19-HIGH-ARCHITECTURE-MOBILE-ENTITY-MOVEMENT-AND-POSITION-TRACKING-REVIEW.md.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/2026-12-19-HIGH-ARCHITECTURE-MOBILE-ENTITY-MOVEMENT-AND-POSITION-TRACKING-REVIEW.md.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/2026-12-19-HIGH-ARCHITECTURE-MOBILE-ENTITY-MOVEMENT-AND-POSITION-TRACKING-REVIEW.md.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/2026-12-19-HIGH-ARCHITECTURE-MOBILE-ENTITY-MOVEMENT-AND-POSITION-TRACKING-REVIEW.md.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/2026-12-19-HIGH-ARCHITECTURE-MOBILE-ENTITY-MOVEMENT-AND-POSITION-TRACKING-REVIEW.md.md \
              projects/galaxyGame/tasks/active/2026-12-19-HIGH-ARCHITECTURE-MOBILE-ENTITY-MOVEMENT-AND-POSITION-TRACKING-REVIEW.md.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-19-HIGH-ARCHITECTURE-MOBILE-ENTITY-MOVEMENT-AND-POSITION-TRACKING-REVIEW.md.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/2026-12-19-HIGH-ARCHITECTURE-MOBILE-ENTITY-MOVEMENT-AND-POSITION-TRACKING-REVIEW.md.md && test -f projects/galaxyGame/tasks/active/2026-12-19-HIGH-ARCHITECTURE-MOBILE-ENTITY-MOVEMENT-AND-POSITION-TRACKING-REVIEW.md.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-19-HIGH-ARCHITECTURE-MOBILE-ENTITY-MOVEMENT-AND-POSITION-TRACKING-REVIEW.md.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts is not current, read that folder's README.md and follow its dispatch/deployment sequence.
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

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the sections below.
The dispatch interface above is ONLY the bootstrap instructions.


**DRAFT ONLY — NOT DISPATCHABLE.** This is a read-only architecture and capability-definition review. It does not authorize implementation, tests that mutate data, schema changes, UI changes, wiki edits, task-file edits, Rake execution, deployment, commit, or push. The owner must review the findings and approve any subsequent bounded work.

# Mobile-entity movement and position tracking — capability review

**Status:** Draft for independent review  
**Created:** 2026-12-19  
**Purpose:** Establish whether GalaxyGame already has a planned or implemented end-to-end movement capability for spacecraft and mobile surface units, and propose the smallest coherent architecture and work sequence if it does not.

## Objective

Review the existing GalaxyGame wiki, review tasks, current Rails 8 branch, relevant APIs, and galaxy-game-ui requirements to determine how mobile entities should move through the simulation and how their changing positions become visible to the UI.

The review must cover at least two representative cases:

1. A spacecraft that starts at a real launch location such as Cape Canaveral, launches, travels through space, and reaches a destination such as Luna.
2. A mobile surface unit such as a CAR-300 construction robot or SMR-500 survey robot that travels from its current surface location to a worksite.

This is a capability-definition task, not an implementation task. Establish what is already decided, what works in code, what is incomplete, and what is missing. Recommend the minimum next work; do not design a full real-world flight-dynamics or robotics simulator.

## Why this review is needed

The project already distinguishes a craft's current position, destination, route, and mission itinerary. The UI is intended to display authoritative positions and progress; it must not invent or simulate them.

The current source review has raised concerns that:
- a robot's `move_to` behavior may record a destination in operational data without advancing its persisted spatial position;
- the ordinary unit-processing path may not invoke robot movement/task execution;
- craft processing may handle operational systems without advancing the craft's spatial position along a route or trajectory.

These are investigation leads, not final findings. Re-verify them against the exact current branch and callable paths. Distinguish source inspection from tests actually executed.

## Read first — existing design and planning

Read the current wiki index and relevant pages, including:

- `docs/wiki/engineering/game_time_and_simulation_loop.md`
- `docs/wiki/design/starsim_and_protection_classes.md`
- `docs/wiki/player/space_and_surface_operations.md`
- `docs/wiki/ui/02_player_view_architecture.md`
- `docs/wiki/engineering/hlt_prototype_demonstration.md`
- `docs/wiki/engineering/inventory_items_and_active_unit_lifecycle.md`
- Relevant spatial-location, movement, route, and simulation architecture documents linked from the wiki.

Read and reconcile these existing agent-tasks records; do not create duplicates or treat historical proposals as current decisions:

- `projects/galaxyGame/NEEDS_REVIEW.md`, especially the 2026-11-24 StarSim initial-position findings and later movement, robot, and HLT findings.
- `tasks/review/phase08-shipyards/2026-06-08-MEDIUM-FEATURE-DYNAMIC-ORBITAL-POSITION-SIMULATION.md` — celestial orbital movement; currently an older backlog/review item, not a craft-transit implementation.
- `tasks/review/deferred-cleanup/2026-08-07-RESEARCH-UNIT-ORDER-TRACKING-OPTIONS.md` — unit orders and target-location concepts.
- `tasks/completed/2026-07/2026-07-13-HIGH-ARCHITECTURE-THREE-LAYER-VIEWS.md` — surface-view intent and unit movement presentation.
- `projects/galaxy-game-ui/tasks/hold_for_review/2026-12-12-HIGH-SPACE-OPERATIONS-LIVE-API-AND-SPATIAL-DATA-READINESS.md` — UI needs for authoritative spatial state.
- The HLT deployment/operations synthesis and the existing HLT backend-readiness and bootstrap/Manager-handoff drafts.

Also inspect the current draft organization README and dispatch sequence. Identify whether any existing draft already covers the same end-to-end capability. If an existing task is a suitable home, recommend updating it rather than creating a competing task.

## Investigation questions

### A. Current implementation and execution paths

Inspect the exact current Rails 8 branch and record its commit SHA.

Trace the complete execution path for:
- craft creation/spawning at a launch site;
- launch/departure state transitions;
- craft movement/transit and arrival/landing;
- robot creation/deployment and task assignment;
- robot movement from current location to target/worksite;
- authoritative game-clock advancement and simulation scheduling;
- position persistence and the API fields consumed by galaxy-game-ui.

For every path, identify the caller and the method that actually changes spatial coordinates. Verify whether movement is invoked by the canonical simulation advancement path or only by isolated methods/specs. Identify duplicate or competing game-loop implementations and determine which is actually scheduled/called. Do not infer runtime behavior from a method name or a Rake completion message.

Classify each capability as:
- implemented and callable;
- implemented but disconnected;
- represented only as a state/destination assignment;
- planned in wiki/task material but not implemented;
- absent;
- owner decision required.

### B. What does a movement update need to represent?

Evaluate the distinction among:

- **Current position:** the entity's authoritative position at a stated game-time instant.
- **Destination:** the intended endpoint; it is not the current position.
- **Route/path:** ordered locations or waypoints the entity is expected to follow.
- **Trajectory:** a time-dependent spatial path for spacecraft, where the selected flight model requires one.
- **Movement state:** stationary, preparing, launched/departed, in transit, navigating, arrived, landed, blocked, disabled, or other states supported by the design.
- **Movement progress:** enough information to determine the entity's current position and active leg/waypoint from authoritative game time.

Determine the minimum persisted movement information required for a craft and for a surface unit. Consider whether this belongs in a movement/order record, operational data, a spatial-location record, or an existing model/service. Do not prescribe a schema before tracing existing contracts.

### C. Is updating SpatialLocation on simulation ticks enough?

Evaluate at least these alternatives and recommend a proportionate approach:

1. **Tick-based position advancement:** calculate the next position for each moving entity from elapsed game time and persist it during simulation processing.
2. **Query-time position calculation:** persist a movement origin/reference state, route or trajectory parameters, and game-time basis; calculate the authoritative position for the requested game time without writing on every tick.
3. **Hybrid approach:** calculate authoritative position from persisted movement state and game time, while materializing/persisting snapshots at a controlled cadence or at meaningful events for APIs, queries, recovery, and UI freshness.

Address:
- large time jumps, fractional game-time intervals, delayed or retried workers, and idempotency;
- ensuring position is not advanced twice or lost when a worker fails;
- how the system handles route changes, pauses, arrival, launch, landing, and movement interruption;
- whether all moving entities need the same processing cadence;
- what `SpatialLocation` represents (current authoritative snapshot versus static anchor/reference position);
- coordinate frame, origin, units, epoch/game-time timestamp, and position validity/provenance;
- whether current position should be derived from immutable movement inputs rather than repeatedly adding deltas to a possibly stale coordinate.

Do not assume a simple linear interpolation is physically correct for an interplanetary flight. A simplified game trajectory may be appropriate, but the review must identify the assumptions and distinguish it from a physical orbital solution.

### D. Shared capability versus domain-specific movement

Recommend a common contract for mobile entities without forcing spacecraft and surface robots to use the same movement physics.

For spacecraft, consider the minimum useful representation of:
- departure/launch location and time;
- destination and active route leg;
- transit/trajectory model and its reference frame;
- expected duration/arrival;
- current position at game time;
- arrival/landing transition.

For surface units, consider:
- current surface location and target/worksite;
- mobility type and movement speed/capability from operational data;
- route or waypoint sequence, where terrain/navigation requires it;
- progress and arrival;
- blocked/failed movement and task handoff.

Determine whether a shared movement service/processor can own the common lifecycle and persistence contract while delegating calculation to craft-specific and surface-navigation strategies. Reuse existing unit, craft, mission, route, and location concepts where possible. Do not invent a new universal entity hierarchy if the current polymorphic model can support the capability.

### E. How established games handle movement

Research and compare relevant public technical descriptions or documentation. At minimum examine:

- **Factorio:** pathfinding produces a series of waypoints, then the unit follows that path over subsequent simulation updates. See https://factorio.com/blog/post/fff-317.
- **RTS fixed-timestep/interpolation patterns:** distinguish authoritative low-frequency simulation updates from smooth client rendering. A useful engineering discussion is https://www.tundragames.com/minimizing-the-pain-of-lockstep-multiplayer/.
- **Movement execution versus pathfinding:** assess why calculating a route is not the same as moving along it; see https://www.gamedeveloper.com/programming/coordinated-movement.

Look for a suitable space/strategy simulation comparison if a credible source is available. Do not claim to know proprietary implementations. Extract transferable patterns, not another game's full architecture.

Explain whether GalaxyGame needs:
- route/path planning;
- movement execution;
- authoritative position calculation;
- persisted movement intent/state;
- visual interpolation between authoritative updates.

These are related but distinct responsibilities.

### F. GalaxyGame UI contract

Use the existing UI wiki and hold-for-review task. Determine the minimum API response required for the UI to display:
- current reported position;
- position-validity and coordinate-frame metadata;
- game-time timestamp or calculated-at time;
- destination;
- route/waypoints or active trajectory leg when available;
- movement status and progress;
- data freshness.

The UI must not calculate authoritative craft or robot movement. It may interpolate visually between authoritative snapshots, clearly treating that as presentation rather than simulation. Distinguish a planned route connector from a calculated physical trajectory, as the wiki already requires.

### G. Smallest useful acceptance scenarios

Recommend focused acceptance scenarios, not implementation details:

1. **Craft:** create/spawn at a known launch-site position; execute a real launch/departure transition; advance authoritative game time in multiple intervals; demonstrate that the craft's reported position changes consistently along the selected simplified route/trajectory; verify arrival at the intended destination and persisted state.
2. **Surface robot:** deploy at a known valid surface position; assign a worksite destination; process movement over game time; demonstrate changing persisted/reported position along a valid path; verify arrival and handoff to the assigned work.
3. **UI contract:** show that the API returns authoritative current positions and metadata for both cases, and that the UI can track them without calculating movement itself.
4. **Time robustness:** demonstrate equivalent final position/progress when the same total game-time interval is processed in different chunk sizes, within the chosen model's defined tolerance.

The reviewer may recommend a smaller first acceptance slice if evidence shows one case should precede the other, but must explain why the shared contract remains viable.

## Boundaries

- Read-only review only. Do not modify application code, tests, database schema, Rake files, JSON data, API, UI, wiki, or other task files.
- Do not run the HLT demonstrator Rake or perform a live deployment.
- Do not start implementation as part of this capability review.
- Do not assume that the existing StarSim celestial-position task also solves craft movement or robot navigation.
- Do not assume that updating X/Y/Z coordinates by a fixed delta is sufficient without a defined movement model and game-time basis.
- Do not make the UI authoritative for movement.
- Do not require high-fidelity n-body orbital mechanics, detailed spacecraft flight dynamics, or realistic robot physics for the initial game capability.
- Do not resolve open owner decisions about the HLT flight profile or launch vehicle.
- Do not duplicate existing drafts. Recommend precise updates/cross-links where an existing draft is the right home.
- Rails 8 stabilization remains a prerequisite for implementation work. This read-only review must not delay or expand the Rails 8 upgrade.

## Deliverable

Produce a concise findings report under `projects/galaxyGame/summaries/` that includes:

1. **Existing plan audit:** which wiki pages, review tasks, completed tasks, and drafts already cover parts of movement; current status and gaps.
2. **Code reality map:** exact branch/commit, files/methods/callers, execution paths, and whether positions actually change for spacecraft and surface units. Separate source inspection from runtime/test evidence.
3. **Design comparison:** tick-based, query-time, and hybrid position handling; advantages, risks, and recommendation for GalaxyGame.
4. **Cross-game findings:** transferable movement/pathfinding/tick/interpolation patterns with citations and limits of the comparison.
5. **Minimum proposed capability contract:** shared lifecycle/data/API responsibilities plus domain-specific craft and surface movement behavior.
6. **Smallest dependency-ordered work packages:** reuse or update existing drafts where appropriate; identify what must wait until Rails 8 is stable.
7. **Owner decisions:** list only decisions genuinely requiring owner input. Do not manufacture decisions that can be resolved by source inspection or independent technical review.
8. **What was not run or verified.**

The report must distinguish established owner intent, current code behavior, technical recommendation, and unresolved proposal. The report is for independent agent review and owner discussion; it is not implementation authorization.

## Acceptance criteria

- [ ] Relevant wiki and task material is audited, including older review/deferred/completed items where they overlap.
- [ ] Current Rails 8 code paths are traced from movement command/order through simulation processing to persisted position and API.
- [ ] Spacecraft and surface-unit movement are both explicitly assessed.
- [ ] Tick-based, query-time, and hybrid approaches are compared against the authoritative game-clock requirements.
- [ ] At least the three required game-development references are reviewed and their transferable patterns summarized.
- [ ] The recommendation distinguishes route/path planning, movement execution, position calculation, persistence, and UI interpolation.
- [ ] The smallest next work is proposed without duplicating or prematurely dispatching existing drafts.
- [ ] No implementation or unauthorized file changes are made.

## Dependencies and related work

**Blocked by:** None for read-only review. Implementation derived from this review must wait until Rails 8 stabilization is complete and the owner approves the selected scope.

**Blocks:** No existing implementation task is automatically blocked. The findings may inform future craft-launch/transit, robot-operation, StarSim, and GalaxyGame UI integration work.

**Related:**
- `docs/wiki/engineering/game_time_and_simulation_loop.md`
- `docs/wiki/design/starsim_and_protection_classes.md`
- `docs/wiki/player/space_and_surface_operations.md`
- `docs/wiki/ui/02_player_view_architecture.md`
- `projects/galaxyGame/tasks/review/phase08-shipyards/2026-06-08-MEDIUM-FEATURE-DYNAMIC-ORBITAL-POSITION-SIMULATION.md`
- `projects/galaxyGame/tasks/review/deferred-cleanup/2026-08-07-RESEARCH-UNIT-ORDER-TRACKING-OPTIONS.md`
- `projects/galaxy-game-ui/tasks/hold_for_review/2026-12-12-HIGH-SPACE-OPERATIONS-LIVE-API-AND-SPATIAL-DATA-READINESS.md`
- HLT Prototype deployment/operations synthesis and existing backend-readiness drafts.

## Progress / Resume

- **Done so far:** Initial wiki/task search and preliminary Rails 8 source review; draft authored for independent review.
- **Next step:** Independent specification review, followed by repository-aware review against the named Rails 8 branch/commit; reconcile findings and present the revised draft for owner review.
- **Last verified fact:** Existing wiki and review material separately describe game-clock advancement, celestial motion, unit orders, craft routes, and UI position display; no single reviewed source yet establishes a complete shared craft-and-surface movement execution path.
- **Local-only commits:** N/A — no local repository checkout was used.
- **Owning session / window label:** ChatGPT architecture planning.

---

**DRAFT STATUS NOTE**

This task is in draft status and awaiting independent review and the human's final review. It has NOT been approved for promotion or dispatch.

**Current State:** `projects/galaxyGame/tasks/backlog/drafts/`  
**Next Step:** Independent review → human final review → final-pass handoff to designated checker → promotion only after the required readiness checks pass.

Do not dispatch implementation from this draft.
