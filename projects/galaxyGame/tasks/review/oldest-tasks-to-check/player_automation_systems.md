---
name: "Implement Player Automation Systems"
priority: MEDIUM
phase: future-mission-plan-ui
created: 2026-06-21
status: superseded
type: feature
---

# Historical task disposition — Player Automation Systems

**Disposition (2026-12-22): SUPERSEDED by the shared mission-plan architecture and the new thin Player UI draft.**

Original intent retained for history: let Players create reusable mission programs for their own spacecraft/assets, with task sequences, conditions, contingencies, and operational monitoring.

The original proposal incorrectly treated Player automation as a separate framework, proposed new mission-program/executor classes before reconciling the shared V2 mission system, and bundled task execution, navigation, harvesting, logistics, contingency behavior, and UI into one broad task.

The owner-confirmed design is now:

- NPC AI and Players author plans for their respective assets using the same mission-plan representation, reusable task definitions, parameters, and execution system.
- NPC plans are the initial practical use cases while the task system is being developed.
- The Player receives a simple plan-building UI later, after the shared task catalog, parameter contract, and execution path are ready.
- Admin has separate authorized access to NPC plans and behavior controls; it does not create a third execution system.

**Superseded by:** `projects/galaxyGame/tasks/backlog/drafts/mission-plan-authoring/2026-12-22-MEDIUM-FEATURE-PLAYER-MISSION-PLAN-BUILDER-UI.md`.

Do not dispatch this historical file, create a separate Player mission engine, or implement the old proposed `MissionProgram` / `MissionExecutor` architecture. The active design authority is the GalaxyGame wiki page [Mission Profiles, Templates, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md).
