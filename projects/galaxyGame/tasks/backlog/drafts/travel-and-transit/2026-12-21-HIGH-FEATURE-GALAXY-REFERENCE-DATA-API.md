---
status: draft
resume: false
creator: ChatGPT
priority: HIGH
type: feature
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-21
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `GalaxyGame`, `galaxyGame`, `drafts/travel-and-transit` and `2026-12-21-HIGH-FEATURE-GALAXY-REFERENCE-DATA-API` when drafting the task. Use `current` as the default `drafts/travel-and-transit`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/2026-12-21-HIGH-FEATURE-GALAXY-REFERENCE-DATA-API.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/2026-12-21-HIGH-FEATURE-GALAXY-REFERENCE-DATA-API.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/2026-12-21-HIGH-FEATURE-GALAXY-REFERENCE-DATA-API.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/2026-12-21-HIGH-FEATURE-GALAXY-REFERENCE-DATA-API.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/2026-12-21-HIGH-FEATURE-GALAXY-REFERENCE-DATA-API.md \
              projects/galaxyGame/tasks/active/2026-12-21-HIGH-FEATURE-GALAXY-REFERENCE-DATA-API.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-21-HIGH-FEATURE-GALAXY-REFERENCE-DATA-API.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/2026-12-21-HIGH-FEATURE-GALAXY-REFERENCE-DATA-API.md && test -f projects/galaxyGame/tasks/active/2026-12-21-HIGH-FEATURE-GALAXY-REFERENCE-DATA-API.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-21-HIGH-FEATURE-GALAXY-REFERENCE-DATA-API.md"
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

## 🔴 CRITICAL: Task Readiness Checklist (final repository verification before promotion; reconfirm before implementation dispatch)

**The checklist is completed by the designated final checker with repository access after the human's review and final-pass handoff, before the task moves out of drafts. The checker owns this verification record: do not leave a box unchecked merely because the author did not check it. Verify each item against direct evidence; correct safe in-scope defects and re-verify. Human authorization or reviewer GO does not itself prove an item passes. The human's handoff of the revised task for the final pass authorizes promotion if all checks pass; no second approval is required.**

- [ ] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [ ] All Step 0-N instructions are clear and actionable (not vague)
- [ ] A synthesis/evidence report template is provided only if this task's risk or workflow requires one; otherwise mark N/A
- [ ] No unresolved placeholders remain in any included task-specific steps
- [ ] All concrete paths claimed as existing files/directories are verified; investigation leads are labeled as unverified
- [ ] Relevant architecture constraints are linked to the project wiki and any task-specific gotchas are recorded
- [ ] Dependencies and workstream ordering are consistent with the current workstream README
- [ ] Required tests and verification commands follow current project guidance
- [ ] The task does not duplicate or override existing astronomy-provider, orbital-data, movement, or UI/API readiness work
- [ ] Draft status and lifecycle instructions are correct

---

# TASK: GalaxyGame Spatial Reference Data and Read API

## Agent Assignment (Human-filled, not seen by agents)

- **Assigned agent/model:** Human selects based on repository access and implementation capability.
- **Role:** Implement the bounded spatial-reference data and read-only API capability after the prerequisite capability review and owner approval.
- **Creator:** ChatGPT (task author); not eligible to act as an independent reviewer of this draft.
- **Dispatch status:** Not approved; draft only.

## Prerequisites — READ FIRST (Sequential Order)

1. Complete and review `2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md` in this same workstream. Reconcile its findings before implementation. This task must not repeat the broad travel/movement audit.
2. Read this folder's `README.md` and the related GalaxyGame wiki pages listed in the prerequisite review.
3. Read the GalaxyGame-side findings in `projects/galaxyGame/NEEDS_REVIEW.md` concerning Galaxy View, spatial references, astronomical data providers, and `Location::SpatialLocation`.
4. Read the downstream UI/API requirements in `projects/galaxy-game-ui/tasks/hold_for_review/2026-12-12-HIGH-SPACE-OPERATIONS-LIVE-API-AND-SPATIAL-DATA-READINESS.md`. Treat this as a consumer requirement, not an API schema authority.
5. Inspect the current GalaxyGame Rails branch and exact commit at dispatch. Reconcile all prior source claims against that checkout; Rails 8 stabilization remains the immediate project priority.

If the prerequisite capability review is incomplete, its findings are not owner-reviewed, or the source branch is not stable enough for this work, stop and report the dependency. Do not bypass the gate by starting an implementation from this draft.

## Context

GalaxyGame currently lacks an established read API for the spatial reference layer needed by the planned Galaxy View and related map navigation. The UI needs a stable way to retrieve systems and their map-level groupings/context rather than relying on fixtures or hardcoded arrays.

The EVE Dashboard Fleet Manager is a reference for both presentation and data preparation. The previously inspected EVE Dashboard source areas include:

- `scripts/build_universe.py` — universe-data build/preparation path.
- `app/universe.py` — application-side universe data access.
- `universe.min.json` — generated compact dataset consumed by the application.
- The dataset's `sys`, `con`, `reg`, and `jmp` collections — systems, constellations, regions, and jumps.

Reinspect the actual source and trace its provenance rather than relying on these notes alone. EVE's hierarchy and dataset are a reference implementation, not GalaxyGame's domain model or a source to copy wholesale.

GalaxyGame has existing astronomy-related provider clients, including SIMBAD and NASA Exoplanet Archive clients, and existing spatial/orbital data paths. Their current implementation and use must be verified. Do not create duplicate provider clients or assume they already supply a complete map dataset.

## Problem Statement

The UI cannot reliably render a GalaxyGame spatial-reference map from authoritative backend data until GalaxyGame has a defined and accessible source for map-level objects and their relationships, plus a read API that exposes only the context needed by a view.

The work must resolve the distinction between:
- real astronomical identities and source-catalog positions;
- astronomical constellations as sky regions or membership classifications;
- GalaxyGame-defined spatial groupings (if needed) that organize systems for navigation/map presentation;
- physical three-dimensional positions and any separate two-dimensional display/layout coordinates;
- wormhole connectivity, which is a navigable graph and not a spatial grouping or proof of physical proximity.

Do not assume that astronomical constellations are equivalent to EVE-style game constellations or that a region/sector hierarchy already exists in GalaxyGame. Establish the semantics from the actual view requirements and current domain model, then record any owner decision needed.

## Critical Information for This Task

### Architecture Gotchas (Critical to understand BEFORE starting)

- **EVE Dashboard is a reference, not a specification.** Inspect how its universe data is acquired/built, normalized, packaged, loaded, and used by the Fleet Manager. Record source URLs/files, data version, transformation steps, identifier strategy, and update process where discoverable.
- **Do not conflate astronomy with EVE's fictional universe hierarchy.** Determine whether GalaxyGame needs IAU constellation membership/boundaries, GalaxyGame-defined map groupings, or both. Do not silently label a generated spatial sector as an astronomical constellation.
- **Do not invent a universe catalog.** Evaluate suitable real astronomical catalogs/APIs and existing GalaxyGame seed data. Assess coverage, coordinate system, precision, stable identifiers, licensing/attribution, rate limits, bulk-download options, refresh policy, and offline behavior. Prefer a reproducible import/build process over making external provider calls on every map request when evidence supports that approach.
- **Avoid indiscriminate bulk ingestion.** Define the smallest dataset needed for the first useful Galaxy View and HLT/Rake tracking scenario. Do not ingest an entire astronomical catalog or add a generalized ETL platform without demonstrated need.
- **Reuse existing astronomy clients and data conventions where appropriate.** Verify the current SIMBAD and NASA Exoplanet Archive clients and any other existing source integration before adding dependencies or parallel clients.
- **Keep data layers separate.** Catalog identity/source facts, normalized map-reference data, simulated current position, and display-only layout coordinates must not be conflated.
- **Spatial positions require interpretation.** Any physical coordinate exposed must carry sufficient frame/origin/units and validity/provenance metadata. An uninitialized `(0,0,0)` placeholder must not be presented as a calculated origin position.
- **Connectivity is separate.** Wormhole connections and route alternatives belong to their own graph/service and must not be inferred from constellation membership, map proximity, or region grouping.
- **Read-only API only.** This task does not expose game-control actions, movement commands, Rake execution, mission changes, or AI Manager operations.
- **Security and compatibility.** Follow verified GalaxyGame API, serialization, authentication, authorization, and versioning conventions. If no safe access boundary exists, stop for owner direction rather than creating a public unauthenticated data surface by assumption.
- **Do not let map needs dictate simulation truth.** The UI may request a viewport or selected group, but it must not calculate authoritative positions or create spatial relationships.

## Objective

Establish a maintainable GalaxyGame spatial-reference data source and expose it through a small, read-only API that the GalaxyGame UI can use to render map context progressively.

The initial useful API should support:
- retrieving systems or other map nodes with stable GalaxyGame identifiers and source identifiers where available;
- retrieving their map-level grouping/membership information, with clear semantics for any constellation/region/sector concept;
- retrieving valid map coordinates and the metadata needed to interpret them;
- retrieving a bounded subset by selected group, identifier, or viewport/map extent where appropriate;
- retrieving enough detail for a selected system without forcing the UI to download the entire reference dataset.

The task should deliver the smallest coherent vertical slice supported by verified sources and existing application architecture. Do not prescribe final endpoint names, model names, or response JSON before the audit.

## Implementation Steps

### Step 1 — Reconcile prerequisite findings and current source state

- Read the prerequisite travel/movement capability report and record the exact application branch and commit being used.
- Confirm which existing models, seed/JSON data, astronomy clients, spatial associations, map coordinates, and API/controller/serializer conventions are present and usable.
- Review the GalaxyGame and galaxy-game-ui wiki requirements. Identify the first map interaction that must be supported (for example, loading a visible neighborhood and selecting a system).
- Record existing versus missing capability. Do not repeat the full movement audit or re-open unrelated Rails defects.

### Step 2 — Inspect EVE Dashboard's reference-data pipeline

- Inspect the source files named above and trace the complete data lifecycle: upstream source or package, build script, generated dataset, runtime loading, identifier relationships, and map consumption.
- Determine which EVE patterns are reusable at the architectural level (reproducible dataset build, compact runtime representation, stable IDs, grouping relationships, selective map loading) and which are EVE-specific.
- Record evidence and any source files/versions that cannot be verified. Do not invent a source or claim that EVE uses a particular upstream provider without evidence.

### Step 3 — Evaluate GalaxyGame data-source options

- Compare the current GalaxyGame astronomy clients/seed inputs with suitable external catalogs or datasets for the required map layer.
- Explicitly assess whether the requirement is for astronomical constellation boundaries/membership, GalaxyGame-defined spatial groupings, a system/region hierarchy, or a combination.
- Recommend whether the first dataset should be imported and versioned, fetched from an external API on demand, or assembled through a hybrid approach. Base the recommendation on dataset size, update frequency, licensing, availability, API limits, offline operation, and required map responsiveness.
- Define a stable identity/mapping strategy and the minimum normalized fields. Include source attribution and data version/update metadata.
- If the available evidence does not support a safe source or grouping decision, stop and present options with consequences for owner decision before creating schema or importing data.

### Step 4 — Build the smallest supported reference-data pipeline

Only after Steps 1–3 establish a source and mapping that do not require an unresolved owner decision:

- Implement a reproducible, idempotent import/build path for the minimum useful reference dataset, or a validated runtime provider adapter if that is demonstrably the correct choice.
- Reuse existing project conventions and provider clients where appropriate.
- Preserve upstream identifiers and source provenance alongside stable GalaxyGame identifiers.
- Validate coordinate frames, units, null/unknown positions, and grouping membership. Do not substitute placeholder coordinates for missing data.
- Keep imported source facts separate from simulation-generated systems and evolving runtime positions.
- Do not add a recurring external API dependency to ordinary map reads unless the owner has explicitly approved that operational model.

### Step 5 — Expose the read-only API

- Add the smallest read-only endpoint/resource surface required by the agreed map interactions. Candidate operations may include listing/querying systems, retrieving a selected system, and listing its group membership or related spatial references; exact paths and payloads must follow existing application conventions.
- Support bounded queries (such as group selection or viewport extents) and pagination/limits where the dataset size warrants them.
- Return stable IDs, names/labels, grouping membership, valid map coordinates, coordinate-frame/units metadata, and source/provenance/update metadata as appropriate.
- Keep physical coordinates distinct from 2D display coordinates if both are needed.
- Keep wormhole graph connections separate from spatial-reference membership and physical location.
- Keep the API read-only and ensure it cannot mutate game time, simulation state, player assets, missions, or AI Manager state.
- Do not expose every catalog field or all map data by default. Return only what the selected view needs.

### Step 6 — Verify the data pipeline and API

- Add focused tests for import/build idempotency, stable identifier mapping, source provenance, grouping membership, coordinate validity/frame/units, and missing-data behavior as applicable.
- Add request/serializer tests for list/detail/bounded queries, pagination/limits, stable response shape, and read-only behavior.
- Stub external transport at the provider boundary; tests must not depend on live external services.
- Verify that a normal API read does not trigger external bulk retrieval, mutate simulation state, or advance game time.
- Use the documented Docker-only Rails/RSpec workflow and project-specific database safety rules. Run only targeted specs; never invoke host RSpec or a blanket suite.
- Record any required migration, source-license condition, credential, authentication, CORS, or operational decision and stop if owner approval is required.

### Step 7 — Documentation and handoff

- Update the canonical GalaxyGame wiki with verified data-source, grouping semantics, import/update lifecycle, and API contract.
- Record source attribution, data version, reproducible build/import command, and any update/refresh procedure.
- Create the required dated engineering-history summary and index it in the documented locations if application code, data/import behavior, API, or schema changes are made.
- Report the exact endpoints, representative response fields, test commands/results, source provenance, and any remaining map/UI integration requirements.
- Do not modify the galaxy-game-ui repository as part of this task.

## Acceptance Criteria

- [ ] The prerequisite capability review is completed and its findings reconciled; the exact Rails branch and commit used are recorded.
- [ ] EVE Dashboard's actual reference-data acquisition/build/runtime path is inspected and documented from source, with verified facts distinguished from assumptions.
- [ ] The chosen source strategy is supported by evidence about coverage, identifiers, coordinates, licensing/attribution, update behavior, and offline availability.
- [ ] Astronomical constellation membership/boundaries are not conflated with GalaxyGame-defined map groupings or EVE's fictional hierarchy.
- [ ] A minimal, reproducible and idempotent spatial-reference data path exists, or a documented owner decision explains why implementation stopped.
- [ ] GalaxyGame exposes a read-only API sufficient for the first agreed map interaction, with stable IDs and explicit grouping/coordinate semantics.
- [ ] API queries can retrieve bounded context without requiring the UI to download the entire dataset.
- [ ] Physical positions, display-layout coordinates, simulation-current positions, and wormhole connectivity remain distinct.
- [ ] Unknown/invalid positions are distinguishable from valid coordinates, including a legitimate origin position.
- [ ] API reads do not trigger live bulk catalog retrieval, advance game time, or mutate game/simulation state.
- [ ] Targeted import and request specs pass under the documented Docker workflow, with external network calls stubbed.
- [ ] Canonical wiki and engineering-history documentation are updated for any implemented behavior.
- [ ] No unrelated movement engine, orbital simulation, mission, Rake, AI Manager, or UI implementation is added.

## Stop Conditions — escalate to user immediately if:

- The prerequisite capability review is incomplete or its findings materially conflict with the current code.
- A source choice, constellation/grouping semantic, licensing interpretation, public data exposure, authentication/authorization model, or CORS policy requires owner direction.
- The required dataset is too large or operationally complex for the proposed minimal vertical slice.
- A migration or schema redesign would extend beyond the verified requirements.
- Existing astronomy clients or source datasets are insufficient and a new provider integration would materially change project dependencies.
- The API would require exposing simulated positions or communications state that is not yet authoritative or safe to expose.
- Any change would overlap with the separate TransitEngine repair, HLT deployment readiness, or UI-only readiness task.

## Commit Instructions

Do not commit or push without the required independent review and explicit human authorization naming the exact command. Preserve all unrelated working-tree changes. Follow GalaxyGame's current repository/session guidance for host Git operations and Docker-only Rails/RSpec execution.

## Documentation

- Update the canonical wiki only with verified data-source, import, grouping, and API behavior.
- Create and index the dated engineering-history summary if implementation changes are made.
- Do not create duplicate design documents or update the UI repository in this task.

## Dependencies

**Blocked by:** `2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md` (completion and owner review); current Rails 8 stabilization and branch readiness.  
**Blocks:** GalaxyGame UI integration of the live Galaxy View spatial-reference dataset.  
**Related tasks:** `projects/galaxy-game-ui/tasks/hold_for_review/2026-12-12-HIGH-SPACE-OPERATIONS-LIVE-API-AND-SPATIAL-DATA-READINESS.md`; `projects/galaxyGame/tasks/backlog/drafts/transit-engine-orbital-data/`; existing SIMBAD and NASA Exoplanet Archive provider-client tasks.

## Git Branch Setup (required for every implementation task)

**Task starting/base branch:** Verify the owner-designated Rails 8 application branch and exact SHA at dispatch. The last-known branch is `upgrade/rails-8.2`; this is a lead to verify, not permission to assume it remains the correct base. Do not create a task branch until Rails stabilization, the prerequisite review, and the current branch lifecycle instructions have been reconciled.

Follow `rules/BRANCH_LIFECYCLE.md` and GalaxyGame `SESSION_GUIDANCE.md`. Record the verified task base, integration target, and release target. Do not create a branch in `agent-tasks`; all application branch operations belong in the GalaxyGame repository and require the applicable authorization.

## Workstream / Phase Context

**Phase folder:** `projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/`  
**Phase README:** `projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/README.md`  
**Phase integration branch:** Verify after the prerequisite capability review; no branch is authorized by this draft.  
**Position in phase sequence:** Follow-up spatial-reference data/API capability, after the workstream's capability reconciliation and owner selection; before live Galaxy View integration.

## Development and Review Path

**Local verification:** Targeted import/provider and API request specs using the documented Docker-only Rails/RSpec workflow.  
**Development/review environment:** GalaxyGame Rails application repository; verify current container and branch guidance at dispatch.  
**Review confirmation:** Independent code review plus request-level verification that the API returns authoritative, bounded spatial-reference data without mutating simulation state.  
**PR target:** Verify the owner-designated integration branch after Rails stabilization; do not infer or create a target from this draft.

## Progress / Resume

- **Done so far:** Draft created from owner-confirmed requirement; existing travel/movement and UI/API readiness records inspected.
- **Next step:** Independent draft review, then owner review. Do not dispatch before the prerequisite capability review is complete and owner-reviewed.
- **Last verified fact (with command):** GitHub source inspection of the agent-tasks draft/workstream files on 2026-12-21; no application code or runtime was inspected in this task-creation step.
- **Local-only commits (`git log --oneline origin/main..HEAD`):** Not applicable; no local repository session was used.
- **Owning session / window label:** ChatGPT conversation.

## Completion Report

**Completed by:** [agent name]  
**Completion date:** YYYY-MM-DD  
**Final test result:** [targeted examples and failures, or N/A for a stop-before-implementation outcome]  
**Evidence basis:** [direct verification / review of supplied evidence / reported by agent / human assertion]

### What was changed
- [Files and behavior changed]

### Issues discovered
- [Any issues discovered]

### Follow-up tasks needed
- [List only; do not create additional task files without owner direction]

### Lessons learned
- [Concise notes]

## Handoff Summary

HANDOFF SUMMARY: [source data and API changes] | [verification evidence] | [remaining UI integration or owner decisions]
