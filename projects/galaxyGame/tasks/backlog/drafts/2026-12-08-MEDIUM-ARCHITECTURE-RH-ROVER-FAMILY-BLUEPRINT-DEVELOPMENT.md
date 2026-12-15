---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: TERRA_SIM
mvp_alignment: OTHER
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: galaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/2026-12-08-MEDIUM-ARCHITECTURE-RH-ROVER-FAMILY-BLUEPRINT-DEVELOPMENT.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/2026-12-08-MEDIUM-ARCHITECTURE-RH-ROVER-FAMILY-BLUEPRINT-DEVELOPMENT.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/2026-12-08-MEDIUM-ARCHITECTURE-RH-ROVER-FAMILY-BLUEPRINT-DEVELOPMENT.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/2026-12-08-MEDIUM-ARCHITECTURE-RH-ROVER-FAMILY-BLUEPRINT-DEVELOPMENT.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/2026-12-08-MEDIUM-ARCHITECTURE-RH-ROVER-FAMILY-BLUEPRINT-DEVELOPMENT.md \
              projects/galaxyGame/tasks/active/2026-12-08-MEDIUM-ARCHITECTURE-RH-ROVER-FAMILY-BLUEPRINT-DEVELOPMENT.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-08-MEDIUM-ARCHITECTURE-RH-ROVER-FAMILY-BLUEPRINT-DEVELOPMENT.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/2026-12-08-MEDIUM-ARCHITECTURE-RH-ROVER-FAMILY-BLUEPRINT-DEVELOPMENT.md && test -f projects/galaxyGame/tasks/active/2026-12-08-MEDIUM-ARCHITECTURE-RH-ROVER-FAMILY-BLUEPRINT-DEVELOPMENT.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/galaxyGame/tasks -name "2026-12-08-MEDIUM-ARCHITECTURE-RH-ROVER-FAMILY-BLUEPRINT-DEVELOPMENT.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If [BACKLOG_FOLDER] is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read the project wiki/design pages linked by this task before acting. They hold durable design intent and technical context.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/galaxyGame/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Record the evidence required by the task and update it at the specified checkpoints. In chat, provide only the report path and concise status; do not paste the report or raw command output.

Closeout: follow SESSION_CLOSEOUT.md only.
```

**IMPORTANT: Do not modify or abbreviate the text above.**
Copy it exactly as-is when dispatching this task to an agent.
This is the startup contract — every element is required.

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the sections below.
The dispatch interface above is ONLY the bootstrap instructions.

---

## 🟡 DRAFT STATUS NOTE (for tasks in tasks/backlog/drafts/)

This task is in draft status and awaiting independent review and the human's final review. It has NOT yet been approved for promotion or dispatch.

**Current State**: In `tasks/backlog/drafts/` (committed only when the human directs)  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to `tasks/backlog/current/` by default, or to the applicable documented workstream/phase folder  
**Do NOT dispatch implementation** until the designated checker has completed the authorized final pass and the task is in its approved backlog location with `status: backlog`.

## 📝 HUMAN DRAFT REVIEW CHECKLIST

- [ ] Acceptance criteria are clear and measurable.
- [ ] Task scope is bounded and does not overlap an active task.
- [ ] Dependencies are verified against current project status.
- [ ] No contradictions with current wiki intent or code.
- [ ] Review agent disposition is GO.
- [ ] Human final review is complete.

## 🔴 CRITICAL: Task Readiness Checklist

- [ ] Agent Dispatch Interface is complete and accurate.
- [ ] Step 0 and lifecycle paths are verified.
- [ ] Required project/wiki paths are verified by a repository-accessible final checker.
- [ ] Task-specific assumptions and unknowns are clearly distinguished.
- [ ] Acceptance criteria are measurable and proportionate.
- [ ] Dependencies and Blocks relationships are accurate, or explicitly none.

---

# TASK: Develop the RH Rover Family Blueprint Design

**Status**: BACKLOG  
**Priority**: MEDIUM  
**Type**: architecture  
**Created**: 2026-12-08  
**Last Updated**: 2026-12-08

## Context

The existing RH-400 Regolith Handling Rover concept has a useful and intentional role as an autonomous lunar construction and material-handling vehicle. Its current blueprint, however, starts at a relatively large industrial-dozer scale (22.8 tonnes empty). The Prototype mission may benefit from a smaller member of the same rover family. This task develops the blueprint family and evaluates which size is appropriate for the initial delivery; it does not assume RH-400 should be discarded or simply scaled down.

The project wiki remains the source of durable design intent. Read the relevant current mission, hardware, blueprint, and surface-equipment wiki pages before making design recommendations. Use the existing RH-400 blueprint and concept artwork as starting references, not as proof that its dimensions or mass are final.

## Problem Statement

Develop a coherent RH-100 through RH-400 family of robotic lunar construction rovers, preserving the RH-400's intended industrial purpose while identifying a useful and realistically deliverable initial-mission variant.

## Design Intent

The RH rover is fundamentally a bulldozer-like surface construction and material-handling machine. Its purpose is broader than supplying regolith to ISRU processing:

- Push, clear, and grade terrain.
- Prepare landing areas and future landing pads.
- Gather and move loose regolith into designated raw-material stockpiles.
- Move regolith to TEU/PVE equipment when required.
- Shape berms, roads, equipment pads, and construction areas.
- Support continuing surface construction as a settlement expands.

The original RH-400 concept's reinforced front blade, tracked industrial chassis, and rear material-handling arrangement are useful visual and functional references. Do not redesign those elements without a design reason.

## Family Scale — Initial Exploration Only

Use real bulldozers as scale references, not as direct lunar engineering specifications. The Cat D3–D6 classes provide a preliminary comparison range:

| GalaxyGame concept | Earth dozer reference | Exploratory mass range |
|---|---|---:|
| RH-100 | Cat D3 class | 8–10 tonnes |
| RH-200 | Cat D4 class | 12–14 tonnes |
| RH-300 | Cat D5 class | 17–20 tonnes |
| RH-400 | Cat D6 class | 22–25 tonnes |

These ranges are discussion starting points only. The existing RH-400 blueprint reports 22.8 tonnes empty; verify the current source artifact and distinguish empty mass from fully equipped delivery mass. Do not treat Earth operating weights, horsepower, blade capacities, or dimensions as validated lunar specifications.

The family does not need to be a set of geometrically scaled copies. Smaller variants may use different chassis proportions, blade arrangements, material-handling capacity, track footprints, power systems, and autonomy packages where justified by their intended work.

## Prototype Mission Fit

Evaluate which RH variant can be delivered during the HLT Prototype mission after accounting for required payloads and mission constraints. The rover is a useful candidate optional payload because it could perform landing-area preparation and demonstrate early surface construction, but it must not displace required mission objectives without an explicit decision.

Do not assume a payload capacity or landing limit that has not been established by the HLT design. Identify what is known, what is missing, and which design or mission data must be established before selecting a variant. Compare RH-100, RH-200, RH-300, and RH-400 on useful capability as well as delivery mass.

## Questions to Resolve

1. What work must the first rover perform during the Prototype demonstration, and what can wait for settlement buildout?
2. What capabilities are essential for landing-area preparation versus later bulk construction and ISRU feedstock handling?
3. What preliminary mass, dimensions, blade capacity, material-handling capacity, track footprint, and power needs are credible for each family member?
4. Should RH-100/200/300 be distinct purpose-fit designs rather than scaled copies of RH-400?
5. What lunar-specific adaptations are needed for low gravity, traction, ground pressure, loose regolith, dust, thermal conditions, and autonomous operation?
6. What is the actual HLT Prototype payload envelope, including landing and deployment constraints, and which rover variant can fit alongside required payloads?
7. Should RH-400 remain the later heavy-construction model, and what role should each intermediate variant fill?

## Implementation / Research Steps

1. Read current GalaxyGame task/session guidance and relevant active wiki pages. Identify authoritative intent and any conflicts before proposing blueprint changes.
2. Inspect the current RH-400 blueprint, operational data, and available concept references. Record verified current dimensions, mass, ports, systems, and capabilities; do not silently change existing data.
3. Establish real-world bulldozer comparisons for size and function. Use them as analogues only, and identify where lunar conditions make direct comparison invalid.
4. Develop preliminary role and capability definitions for RH-100, RH-200, RH-300, and RH-400. Avoid unsupported precision; label estimates and assumptions.
5. Evaluate the four variants against the Prototype's known required payloads and the HLT's verified payload/landing envelope. If the envelope is not yet defined, report that dependency instead of inventing a limit.
6. Recommend an initial-mission variant and a later family progression, with alternatives and unresolved decisions clearly identified.
7. Present proposed blueprint changes for owner review. Do not edit or commit operational JSON, blueprint JSON, visual definitions, or concept art unless a separate explicit authorization is given.

## Scope Guardrails

- Preserve the RH rover's broad construction and regolith-handling purpose.
- Keep RH-400 as a valid later heavy industrial option; do not discard it.
- Do not presume RH-100 must be a tiny exploration rover.
- Do not assume every variant is a scaled copy.
- Do not turn this into a general rover fleet or unrelated mission redesign.
- Do not invent HLT payload limits, lunar performance values, or finalized blueprint specifications.
- Do not modify JSON or image assets in this task. Produce a reviewable design recommendation first.
- Keep the Prototype mission's required payloads and objectives distinct from optional payload candidates.

## Files / Sources to Inspect

- Current RH-400 blueprint and operational-data files in the GalaxyGame repository (exact paths to be verified by the implementation/research agent).
- Existing RH-400 concept images and visual-definition references.
- Current HLT Prototype design and operational-data sources for payload and landing constraints.
- Relevant current GalaxyGame wiki pages covering HLT design, Prototype mission, lunar surface equipment, and blueprint conventions.
- Agent-tasks project README, SESSION_GUIDANCE, current status, and relevant mission handoffs.

Do not assume older RH-400 asset/UI tasks are dependencies for this design task. Check current status before treating any historical task as active or blocking.

## Acceptance Criteria

- [ ] RH-100, RH-200, RH-300, and RH-400 have distinct, understandable preliminary roles.
- [ ] The RH-400's original construction purpose and useful design intent are preserved.
- [ ] Earth bulldozer comparisons are identified as analogues, not lunar specifications.
- [ ] Preliminary mass ranges and other estimates are labeled as exploratory, with unsupported precision avoided.
- [ ] The Prototype's required payloads are distinguished from optional rover payload selection.
- [ ] HLT payload/landing limits are verified or explicitly recorded as unknown; no limit is invented.
- [ ] A recommended initial rover variant and later family progression are presented with rationale.
- [ ] Proposed blueprint changes are presented for owner review; no JSON or asset files are changed.

## Dependencies

**Blocked by**: None known. HLT payload-envelope verification may become a decision dependency if the current design does not establish it.  
**Blocks**: None.  
**Related**: HLT Prototype mission planning and existing RH-400 blueprint/asset references.

## Completion Report

To be filled by the agent after the design review. Record sources inspected, verified baseline, comparisons, assumptions, recommended family roles, Prototype fit assessment, unresolved questions, and proposed blueprint changes. No source blueprint changes are authorized by this task.
