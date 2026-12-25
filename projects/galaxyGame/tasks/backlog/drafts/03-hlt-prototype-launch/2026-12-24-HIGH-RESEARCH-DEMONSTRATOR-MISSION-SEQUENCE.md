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

# TASK: Reconstruct the demonstrator mission profile and executed sequence
**Status**: DRAFT  
**Priority**: HIGH  
**Type**: read-only investigation  
**Created**: 2026-12-24  
**Last Updated**: 2026-12-24

## Agent Dispatch Interface

Copy this task's dispatch instructions exactly, substituting only the absolute local `agent-tasks` checkout path.

```text
You are a Read-only Investigation Agent.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-MISSION-SEQUENCE.md

STEP 0 — VERIFY AND MOVE THE TASK:
Run from the agent-tasks repository root.
1. Inspect the source with:
   git status --short -- projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-MISSION-SEQUENCE.md
   git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-MISSION-SEQUENCE.md
   If untracked, stage the source first with git add.
2. Move it with git mv to:
   projects/galaxyGame/tasks/active/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-MISSION-SEQUENCE.md
3. Verify the destination is tracked, the source is absent, and exactly one copy exists:
   find projects/galaxyGame/tasks -name "2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-MISSION-SEQUENCE.md"
4. Change YAML status from draft to active.
5. Record the Git-state inspection, any staging, git mv, verification, and status change in the task evidence.

Preserve all pre-existing changes. Never use plain mv or cp for task lifecycle moves. Do not clean, reset, stash, switch branches, or otherwise alter either repository's working tree. If resume: true, follow the Progress / Resume block and set resume: false.

READ FIRST, in order:
1. rules/GUARDRAILS.md
2. projects/galaxyGame/README.md
3. projects/galaxyGame/SESSION_GUIDANCE.md (if present)
4. projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/README.md
5. GalaxyGame docs/wiki/README.md and only relevant linked pages
6. The completed run-provenance report:
   projects/galaxyGame/summaries/2026-12-24-RESEARCH-DEMONSTRATOR-RUN-PROVENANCE.md
7. This task

Read the GalaxyGame checkout and local ignored mission data in place. Do not copy, stage, edit, or commit `data/json-data/`. This is strictly read-only: do not run Rake, tests, migrations, seeds, application commands, or anything that mutates database/game state. Do not change GalaxyGame source, specs, wiki, mission data, or branches.

Save the specified evidence report under projects/galaxyGame/summaries/. Follow SESSION_CLOSEOUT.md at closeout.
```

**Authority:** Read-only mission-sequence reconstruction only. No failure diagnosis, implementation, task creation, Rake execution, tests, database changes, or GalaxyGame Git writes.

## Objective

Using the established run provenance, identify the exact profile and mission-plan inputs selected by the original run and reconstruct the ordered phases and task references. Do not diagnose why tasks failed.

## Context

The project status records a Qwen-reported run across nine phases and 20 tasks. The separate run-provenance task establishes which checkout, source revision, command, and Rake entry point actually produced the run. This task consumes that report; it does not repeat the Git/worktree investigation.

The local `data/json-data/` tree is gitignored and must be inspected in place only. The committed `luna_mission:execute`, `missions_v2:demonstrator`, and `missions_v2:hlt_prototype_bootstrap` entry points are distinct; follow only the entry point established by the provenance report.

## Authority and exclusions

- Read-only investigation and reporting only.
- Do not run Rake, tests, seeds, migrations, or application commands.
- Do not modify GalaxyGame source, specs, mission JSON, blueprints, operational data, wiki, database, or branches.
- Do not stage, copy, or commit ignored mission data.
- Do not create follow-up task files.
- Do not diagnose the nine reported failures; those are separate tasks.
- Do not infer that a file was used merely because it exists.
- Label findings VERIFIED, REPORTED, or UNRESOLVED.

## Files and evidence

Read only the files needed to identify the actual selected mission inputs:
- The completed run-provenance report at the path above.
- The exact Rake task and source revision identified in that report.
- The selected profile, mission plan, phase definitions, task definitions, manifest, and referenced data files under local `data/json-data/`.
- The loader/path configuration and narrowly relevant lookup code needed to confirm how those inputs are selected.
- Original run output only where it identifies actual phase/task execution order.

Do not assume every expected file exists. Do not substitute a similarly named profile or a newer committed version if the run's actual inputs cannot be established.

## Implementation steps

1. Read the run-provenance report. If it does not establish the original checkout/source revision and invoked entry point sufficiently to select the matching inputs, stop and report the precise dependency gap.

2. Trace the selected profile and mission-plan path from the identified Rake entry point. Record the exact configuration/path resolution used; distinguish configured path constants from the actual selected files.

3. Identify the exact mission profile and plan files selected by the original run. Confirm the evidence that ties them to the run; if only current local files survive and their relationship to the run cannot be proved, label them UNRESOLVED rather than asserting they were used.

4. Reconstruct the ordered nine phases. For each phase, record its order/index, identifier/name, source file, and evidence showing that it belongs to the selected plan.

5. Reconstruct all 20 task references/identifiers in their actual phase order. For each reference, record the referenced task definition path and whether the reference resolved in the producing source/data snapshot.

6. Record the actual manifest and other input files selected by the run only to the extent needed to establish the mission sequence. Do not trace port capacity, prerequisites, inventory quantities, or failure causes.

7. Compare the reconstructed sequence with original run output where available. Distinguish planned sequence from tasks actually reached/executed; do not assume all 20 were attempted simply because they were listed.

## Required evidence report

Save the report to:

`projects/galaxyGame/summaries/2026-12-24-RESEARCH-DEMONSTRATOR-MISSION-SEQUENCE.md`

Include:
- Run-provenance report and producing source revision used.
- Exact profile, mission plan, and input paths.
- Nine-phase ordered table.
- Twenty-task ordered table grouped by phase.
- Planned-versus-actually-executed distinctions.
- Evidence paths and line references.
- VERIFIED, REPORTED, and UNRESOLVED labels.
- Missing inputs and evidence gaps.
- No speculative failure explanations or repair prescriptions.

## Acceptance criteria

- [ ] The provenance report is consumed and any unresolved dependency is surfaced before tracing.
- [ ] The selected profile and mission plan are identified from actual loader/entry-point behavior, or marked UNRESOLVED.
- [ ] All nine phases and 20 task references are listed in actual order where evidence permits.
- [ ] Planned tasks are distinguished from tasks demonstrably reached/executed.
- [ ] Actual file paths and source revision are recorded; no similarly named substitute is silently used.
- [ ] No failure diagnosis, source/data writes, Rake execution, tests, or database operations occur.

## Stop conditions

- The run-provenance report is missing or does not identify the producing source/entry point.
- The original checkout or mission data snapshot is unavailable or ambiguous.
- A required mission input cannot be tied to the run.
- Reconstructing execution order would require rerunning the Rake or mutating application state.

When a stop condition is reached, record the exact gap and close with an evidence-based handoff. Do not proceed to failure-family analysis using guessed inputs.

## Dependencies

Blocked by `2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-EXECUTION-IDENTITY-AND-SEQUENCE.md`.

**Blocks**:
- `2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-PORT-CAPACITY-FAILURES.md`
- `2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-PREREQUISITE-FAILURES.md`
- `2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-INVENTORY-SHORTAGES.md`
- `2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-BASELINE-SYNTHESIS-AND-HANDOFF.md`

## Completion handoff

Provide the report path, concise sequence finding, evidence classifications, and any missing input needed for the dependent investigations. Do not paste large command output into chat.

## Progress / Resume

- **Done so far**: Split from the former combined run-identity-and-mission-sequence task after draft review.
- **Next step**: Human review; if later authorized, one agent completes this sequence reconstruction independently.
- **Last verified fact**: Project status reports nine phases and 20 tasks; exact selected profile/plan and run sequence remain unreconciled.
- **Local-only commits**: N/A — no GalaxyGame Git writes are authorized.
- **Owning session**: Human-selected investigator.
