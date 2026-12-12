---
status: draft
resume: false
priority: HIGH
type: architecture
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-12
---

# HLT Prototype communications and AI Manager loop readiness

## Agent dispatch interface

**DRAFT ONLY — NOT DISPATCHABLE.** Read-only inspection and design-readiness review. No application code, Rake, tests, JSON, wiki, API, UI, or task-file changes are authorized. Do not run the demonstrator. Implementation tasks require separate owner review and approval.

## Objective

Define the minimum operational feedback loop the HLT Prototype must demonstrate after the satellite, Luna base, robots, and supporting equipment have been deployed.

The goal is to verify that a functioning Luna base can report its status through the lunar-orbit GCC communications satellite to Earth, that the Earth-side AI Manager can consume those reports and manage robot work, and that subsequent results can be observed. This is not a request to redesign AI Manager or build a complete communications network.

Design authority: [HLT Prototype Demonstration](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/hlt_prototype_demonstration.md), [Player View Architecture](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/02_player_view_architecture.md), and [Space and Surface Operations](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/player/space_and_surface_operations.md).

## Expected feedback loop

1. Luna base and deployed robots produce real operational state.
2. The base creates a status report from that state.
3. The report is queued/prepared and transmitted over the satellite communications path.
4. Earth receives the report after the modeled communication delay/store-forward process.
5. The AI Manager reads and processes the received report.
6. The AI Manager assesses the base and robot state and records an operational decision.
7. A task assignment or instruction is sent to the relevant base/robot through the supported command path.
8. The robot executes work and records progress, completion, or failure.
9. The base produces a subsequent report reflecting the outcome.

Report generation, transmission, receipt, AI Manager consumption, command delivery, and task execution are distinct stages. A log line at one stage must not be treated as evidence that the next stage happened.

## Investigation

- Trace the existing within-system communications model, satellite radio/relay capabilities, message queues, routing, delay, store-forward behavior, and any current report/telemetry concepts.
- Verify how a Luna base or settlement can identify its operational state and the status of its robots, equipment, power, inventory, and tasks.
- Inspect existing AI Manager entry points and services. Determine which existing manager/operational-manager paths can consume reports, make decisions, assign work, and record outcomes. Distinguish production call paths from Rake/teaching/test-only paths.
- Determine whether the AI Manager runs in an Earth-side context, what information it can access, and how command/assignment delivery is represented. Do not assume a remote manager can read local Luna records directly without a communication step.
- Trace robot task assignment, task execution, battery use, and persisted outcomes. Identify the smallest sample task suitable for the demonstrator using existing robot capabilities.
- Identify the minimum report fields needed for source, destination, asset/base identity, event/report identity, creation time, transmission/receipt/processing times, delivery state, operational observations, and report freshness. Treat this as a proposed information checklist, not an approved schema.
- Establish what logs currently prove and what structured events are missing. Recommend a traceable event chain without inventing event producers or duplicating state.
- Preserve the project's light-speed, distance-dependent and store-forward communications intent. Do not assume instantaneous Earth-Luna messages.
- Separate the initial log-based validation from the later API/UI presentation of the same authoritative reports and events.

## Prototype acceptance target

The report should define the minimum verifiable loop, including:

- a real base status report generated from persisted simulation state;
- an observable transmission through the satellite path;
- a distinct Earth receipt event;
- evidence that the AI Manager consumed the received report;
- a recorded decision/assignment based on that report;
- delivery of the assignment through the supported command path;
- a robot task that actually executes and produces a persisted result;
- a later report that reflects the resulting state.

Identify which steps are already supported, which are only partially implemented, and which are missing. Do not assume that AI Manager's current teaching, pattern, or performance-tracking code constitutes an operational autonomous loop.

## Boundaries

- This task assumes deployment readiness is being handled separately. Do not repeat the HLT launch/orbit/landing or inventory-to-active-unit audit; cross-reference its findings.
- Do not implement a new report bus, message broker, AI Manager framework, robot task queue, or full relay network.
- Do not broaden the scope to a continuous strategic governor or global simulation-clock redesign.
- Do not change AI Manager strategy, policy, autonomy authority, or player command permissions.
- Do not create a final API contract. Identify source data and event requirements for the separate API/UI task.
- Do not alter Mission V2 templates or precursor_mission_profile_v1.json.
- Do not treat the later two-depot build as a dependency.

## Deliverable

Create a concise report under projects/galaxyGame/summaries/ with:

1. A source-to-destination trace of the report and command lifecycle.
2. Verified current AI Manager callers and capabilities versus teaching/test-only or disconnected paths.
3. A minimum event/report checklist for the prototype, clearly marked proposed rather than schema-approved.
4. The smallest working robot task and operational decision suitable for the demo.
5. Missing capabilities and dependency-ordered follow-up tasks.
6. Evidence needed to claim each loop stage works.
7. Explicit unresolved owner decisions and items safely deferred.

No code or data changes are authorized.