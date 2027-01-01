---
status: superseded
resume: false
priority: MEDIUM
type: feature
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

## REVIEW DISPOSITION

- [x] Independent review: GO (Grok and Gemini).
- [x] Tracy approved moving this task to backlog.
- [x] Scope and acceptance criteria retained; dispatch-time source/path checks remain required.

## Task Readiness Checklist

- [x] Agent Dispatch Interface is complete.
- [x] Implementation steps and stop conditions are actionable.
- [x] Synthesis report requirement is understood.
- [ ] Source paths and access are verified at dispatch.
- [x] Architecture gotchas and acceptance criteria are specific.
- [x] Dependencies are clear (T3a and T3a-2 completed).
- [x] Tracy has approved dispatch.

## Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

```
You are **Implementation Agent**.

Project: GalaxyGame UI prototype
Task: <agent-tasks>/projects/galaxy-game-ui/tasks/backlog/2026-11-13-MEDIUM-FEATURE-PORT-PLAYER-PLANETARY-VIEW.md

IMPORTANT — Repository structure (read before any commands):
  There is ONE Git repository for the prototype. The Rails application is nested inside it.
  Prototype Git root:    /Users/tam0013/Documents/git/galaxy-game-ui
  Rails app root:        /Users/tam0013/Documents/git/galaxy-game-ui/galaxy-game-ui
  Docker Compose files:  at the prototype Git root (docker-compose.yml, docker-compose.dev.yml)
  The nested galaxy-game-ui/ directory is NOT a separate Git repository.

STEP 0 — Verify agent-tasks repository:
  cd /Users/tam0013/Documents/git/agent-tasks
  git branch --show-current   (must return main)
  If not on main, STOP and report to Tracy.

STEP 1 — Verify the prototype Git root and branch:
  cd /Users/tam0013/Documents/git/galaxy-game-ui
  git branch --show-current   (must return main)
  Do NOT treat the nested galaxy-game-ui/ as a separate Git repository.

STEP 2 — Verify Rails application root and Docker Compose locations:
  Confirm /Users/tam0013/Documents/git/galaxy-game-ui/galaxy-game-ui exists as the Rails app root.
  Confirm docker-compose.yml and docker-compose.dev.yml exist at the prototype Git root.

STEP 3 — Inspect the complete prototype working-tree status:
  git status                  (confirm working tree; do NOT modify any files)

STEP 4 — Confirm and protect all eight untracked AI Manager files:
  The following eight untracked AI Manager files exist in the prototype.
  Do NOT modify, delete, move, stage, commit, or include them in this task.
  Their repository-relative paths begin with galaxy-game-ui/:
    - galaxy-game-ui/app/controllers/admin/ai_manager_controller.rb
    - galaxy-game-ui/app/views/admin/ai_manager/decisions.html.erb
    - galaxy-game-ui/app/views/admin/ai_manager/index.html.erb
    - galaxy-game-ui/app/views/admin/ai_manager/missions.html.erb
    - galaxy-game-ui/app/views/admin/ai_manager/patterns.html.erb
    - galaxy-game-ui/app/views/admin/ai_manager/performance.html.erb
    - galaxy-game-ui/app/views/admin/ai_manager/planner.html.erb
    - galaxy-game-ui/app/views/admin/ai_manager/show_mission.html.erb

STEP 5 — Confirm the Planetary task is still in backlog and unchanged:
  cd /Users/tam0013/Documents/git/agent-tasks
  head -15 projects/galaxy-game-ui/tasks/backlog/2026-11-13-MEDIUM-FEATURE-PORT-PLAYER-PLANETARY-VIEW.md
  Confirm status: backlog in the YAML frontmatter.

STEP 6 — Wait for explicit dispatch authorization from Tracy.
  Do NOT proceed to implementation until Tracy explicitly authorizes dispatch.

STEP 7 — After authorization, move the task file:
  git mv projects/galaxy-game-ui/tasks/backlog/2026-11-13-MEDIUM-FEATURE-PORT-PLAYER-PLANETARY-VIEW.md \
         projects/galaxy-game-ui/tasks/active/2026-11-13-MEDIUM-FEATURE-PORT-PLAYER-PLANETARY-VIEW.md
  Then open the moved file and change: status: backlog → status: active
  Paste the output of both commands in chat before proceeding.

STEP 8 — Verify exactly one copy exists:
  find /Users/tam0013/Documents/git/agent-tasks/projects/galaxy-game-ui/tasks -name "2026-11-13-MEDIUM-FEATURE-PORT-PLAYER-PLANETARY-VIEW.md"
  Only ONE result should exist. Paste this output before proceeding.

STEP 9 — Read, in this order:
  1. /Users/tam0013/Documents/git/agent-tasks/rules/GUARDRAILS.md
  2. /Users/tam0013/Documents/git/agent-tasks/projects/galaxy-game-ui/README.md
  3. /Users/tam0013/Documents/git/agent-tasks/projects/galaxy-game-ui/SESSION_GUIDANCE.md
  4. The task file at the path above
  5. galaxyGame/docs/wiki/ui/02_player_view_architecture.md
  6. galaxyGame/docs/wiki/ui/04_current_ui_state_and_known_issues.md

STEP 10 — Save a concise synthesis/implementation plan as MD to:
  /Users/tam0013/Documents/git/agent-tasks/projects/galaxy-game-ui/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Include: goal, files referenced, prerequisites, expected outcomes, gotchas to avoid.

STEP 11 — Implement within the approved task scope. When runtime verification is needed,
  start the galaxy_game container (confirm compose config at prototype Git root first).

Closeout: follow SESSION_CLOSEOUT.md only.
```

IMPORTANT: Do not modify or abbreviate the text above. The only dispatch-time substitution is <agent-tasks>.

# TASK: Port the Player Planetary View
**Status**: BACKLOG  
**Priority**: MEDIUM  
**Type**: feature  
**Created**: 2026-11-13  
**Last Updated**: 2026-11-13

## Agent Assignment

**Assigned To**: TBD by Tracy at dispatch  
**Why This Agent**: Human selection; no agent is assigned by this draft.  
**Local attempts before cloud**: N/A  
**Supervision Level**: watched carefully

## Prerequisites — READ FIRST

1. agent-tasks/rules/GUARDRAILS.md
2. agent-tasks/projects/galaxy-game-ui/README.md
3. agent-tasks/projects/galaxy-game-ui/SESSION_GUIDANCE.md
4. The current prototype wiki references below.
5. This task in full.

The UI prototype and main GalaxyGame application are both Rails 8.1. Work only in galaxy-game-ui. Main-app source/data/asset repositories are read-only references for this frontend task. Main owns authoritative data, backend/API behavior and asset generation; this repository owns the view, renderer and presentation.

## Context

Port the existing Planetary view into the separate Rails 8.1 prototype, reusing its renderer and presentation behavior. This is a UI port. The main GalaxyGame application remains authoritative for data and backend behavior; do not assume the API split is complete or add backend/API behavior in the UI task.

## Relevant Architecture Docs — read before starting

- galaxyGame/docs/wiki/ui/02_player_view_architecture.md
- galaxyGame/docs/wiki/ui/04_current_ui_state_and_known_issues.md
- galaxy-game-ui/docs/wiki/README.md
- galaxy-game-ui/docs/wiki/javascript-reuse-and-porting-plan.md
- galaxy-game-ui/docs/wiki/data-integration-and-migration.md

## Critical Information for This Task

### Credentials
Not required.

### Architecture Gotchas

**GOTCHA 1:** The source view is Admin-facing. Do not port Generate/Regenerate Terrain, Edit Properties, or Admin links.

**GOTCHA 2:** monitor.js currently polls every five seconds and fetches /admin/celestial_bodies/:id/sphere_data. The prototype must not call this endpoint.

**GOTCHA 3:** The wiki records coarse/blurry map rendering. Do not diagnose or repair that known issue in this task; report it as a limitation.

**GOTCHA 4:** Earth is the required first body. Mars, Venus and Titan are not acceptance requirements.

### Multi-Domain / Multi-Tenant Routing
Not applicable. This is a standalone visual prototype task.

## Required Status Synthesis Report

Before implementation, save an MD file in the task-management repository at projects/galaxy-game-ui/summaries/. Use the filename pattern YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md. Do not paste the report into chat.

The report must contain:

### What I'm About to Do
State the bounded goal, first slice and success criteria.

### Files I'll Reference
List the source files, prototype targets and purpose of each.

### Prerequisites Completed
Confirm startup guidance, task review and source-path checks are complete.

### Expected Outcomes
List observable acceptance outcomes and the verification method.

### Critical Gotchas I Will Avoid
List the task-specific exclusions and stop conditions.

Do not begin implementation until startup reading and the synthesis report are complete.
## Review Gate — Stop Before Committing

Complete implementation and local verification, then stop and request independent review. Do not commit or push, or mark the task complete, without reviewer GO and Tracy's explicit authorization. Commit and push authorizations are separate.

## Problem Statement

The main app has a useful Planetary presentation, but it is an Admin page and its renderer polls a main-app endpoint. The prototype needs a Player-facing, self-contained version without Admin actions or live backend dependencies.

## Files Involved

### Primary Files — expected prototype edit area

| File / area | Purpose |
|---|---|
| galaxy-game-ui/app/views/ and current routes | Add/adapt this page using existing conventions; inspect exact target paths first. |
| galaxy-game-ui/app/assets/ | Only minimum view-specific styles/scripts/assets required. |
| galaxy-game-ui/config/routes.rb | Only if a new destination is required; preserve existing route conventions. |

### Reference Files — read only

| File | Purpose |
|---|---|
| galaxyGame/galaxy_game/app/views/admin/celestial_bodies/planetary.html.erb | Source page and embedded monitor-data payload. |
| galaxyGame/galaxy_game/app/javascript/admin/monitor.js | Renderer; inspect initialization and polling. |
| galaxy-game-ui/ current routes, views, layouts and assets | Inspect and reuse the current prototype. |

Do not edit the main GalaxyGame or EVE Dashboard repositories.

### Migration (if needed)

- No database migration is authorized or expected for this visual-prototype task.
- If implementation appears to require a migration, stop and ask Tracy before proceeding.

## Implementation Steps

### Step 0 — Task lifecycle

This task is approved and is in the flat tasks/backlog/ folder. Do not begin implementation until Tracy explicitly selects and dispatches it. At dispatch, follow the Agent Dispatch Interface Step 0 exactly.

### Step 1 — Verify current state

Inspect the current prototype branch, routes, layouts, assets and referenced source paths. Reuse existing work. If a required source or checkout is unavailable, stop and report the exact path rather than guessing.

### Step 2 — Implement the bounded first slice

1. Inspect the current prototype and source view/renderer. Verify paths and the embedded payload shape before copying.
2. Port the Planetary page for Earth, including terrain and one available overlay: hydrosphere or temperature.
3. Reuse the existing renderer and required presentation assets where practical. Convert only necessary styles to existing prototype conventions.
4. Remove the polling timer and fetch dependency from the prototype copy. Use an available imported snapshot or a clearly labeled mock matching the inspected payload shape. Do not add a new data reader/framework.
5. Remove Admin-only controls and links. Add the page to existing Player navigation without redesigning the shell.
6. Record data/assets used, mocked fields, and missing information for later API discovery.

### Step 3 — Verify

Run the prototype using its documented container workflow. Check the page in the running application, verify navigation and browser console/network behavior, and capture screenshot or equivalent visual evidence. Do not expand into unrelated repairs.

### Step 4 — Report

Save required evidence/synthesis artifacts in the task-management repository's project summaries area. Report changed/reused paths, checks performed, visual evidence, mock-data notes and remaining blockers. Stop for review; do not commit or push.

## Acceptance Criteria

- [ ] Planetary is reachable in the Player context.
- [ ] Earth renders with terrain and one available overlay.
- [ ] No polling timer, main-app endpoint, or backend is required.
- [ ] Admin-only controls and links are absent.
- [ ] Imported/mock provenance is visibly distinguishable.
- [ ] Check the running prototype; report console errors, failed requests and visual limitations. Include screenshot/evidence and exact changed/reused paths.

## Out of Scope

Surface, Space, Settlement, Admin shell work, new data infrastructure, terrain-quality repair, production API integration, simulation behavior and unrelated cleanup.

## Stop Conditions — escalate to Tracy immediately if

- A required source checkout, file or asset is unavailable and no explicitly permitted fallback exists.
- Completing the task requires backend/API work, simulation behavior, a new data framework or an unapproved game mechanic.
- The wiki, code or source data materially conflict about intended behavior.
- The work requires sourcing/generating/committing new visual assets beyond the stated scope.
- The task requires broad redesign or substantial rewriting of a renderer/module intended only for reuse.
- A referenced file differs materially from this task's description.

## Commit Instructions

Do not commit or push. Stop after implementation and verification and request reviewer assessment. A commit requires reviewer GO and Tracy's explicit authorization; pushing requires separate explicit authorization.

## Documentation

Do not duplicate design intent or create new design documents. Record source paths, data/asset provenance, mock fields and future API observations in the completion report. Update a wiki only if Tracy explicitly approves a genuine design clarification.

## Dependencies

- **Blocked by:** None.
- **Blocks:** None.
- **Related:** The other GalaxyGame UI draft tasks are separate page/workspace slices, not automatic prerequisites.

## Progress / Resume

**Status:** Not started — approved backlog task.  
**Resume:** false.  
**Next step:** Await Tracy's selection and explicit dispatch. Dispatch one task at a time; do not infer authorization from backlog status.

## Completion Report

When authorized implementation is completed, report:

- **Changed files:** exact paths.
- **Reused source:** modules, source paths and revisions/provenance.
- **Verification:** commands, checks and running page inspected.
- **Evidence:** screenshot or equivalent path.
- **Data/assets:** imported data, mock fields, missing data/assets and future API observations.
- **Issues:** limitations and stop conditions encountered.
- **Follow-up:** only work genuinely outside this task and requiring a separate decision.

## Handoff Summary

Summarize the implemented first slice, verification evidence, remaining limitations and exact next step. Do not imply approval, commit or push unless separately authorized and completed.

## Source reconciliation note — 2026-12-30

The Player Planetary route, controller action, view, and JavaScript renderer are already present. The view contains a clearly labeled `MOCK DATA` block and inline `monitor-data` payload. The JavaScript identifies that payload as mock Earth data and contains the existing renderer/layer behavior. The controller still constructs mock Earth definition and terrain values; the separate Planetary data-integration draft now covers the remaining source-backed payload work.

The November 14 synthesis report records the planned first-slice implementation, and the November 16 Planetary layout refactor is separately in `tasks/completed/2026-11/`. However, this review did not establish current browser/runtime evidence for every acceptance criterion. Do not repeat the port or layout work. Compare the existing source and available historical evidence against the acceptance criteria, identify any genuine unverified gaps, and decide whether this original port task can be closed as completed or should be superseded by the focused data-integration work. No dispatch is authorized by this note.


## Supersession record — 2026-12-31

This original port task is archived as superseded, not completed. The Player Planetary route, controller action, view, and renderer are present in the UI repository, and the separate November 16 layout refactor is recorded under `tasks/completed/2026-11/`. The remaining controller-built mock Earth/terrain data and source-field mapping are covered by the surviving draft `tasks/drafts/2026-11-19-MEDIUM-FEATURE-USE-LOADED-DATA-PLAYER-PLANETARY-VIEW.md`. Re-dispatching this original port would repeat work already represented in the current source. Historical synthesis and layout evidence remain in `summaries/2026-11-14-FEATURE-PLAYER-PLANETARY-VIEW.md` and `summaries/2026-11-16-MEDIUM-REFACTOR-PLAYER-PLANETARY-LAYOUT.md`. Browser/runtime acceptance was not re-verified during this reconciliation; do not interpret supersession as a runtime-verified completion.
