---
status: draft
resume: false
creator: ChatGPT (delegated draft editor)
priority: HIGH
type: architecture
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: false
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md \
              projects/galaxyGame/tasks/active/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md && test -f projects/galaxyGame/tasks/active/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. Read the access-and-lava-tube-construction folder's README.md and follow its recorded review/dispatch order.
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

---

## 🟡 DRAFT STATUS NOTE

**Current State:** Draft in `projects/galaxyGame/tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/`. This is a separate Luna settlement/construction architecture investigation, not part of the Rails enum compatibility fix.

**Scheduling:** The focused Rails 8.1 AccessPoint compatibility investigation remains the next selected task. This broader lifecycle draft is held for later repository-aware review with Claude when Claude is available. Do not dispatch it, promote it, or treat it as a prerequisite to unrelated Luna work until Tracy selects it.

**Review note:** Claude should inspect the actual GalaxyGame repository and Git history. Any independent non-Git-aware review, if later requested, must not be asked to verify source facts it cannot access.

# TASK: Establish the AccessPoint and lava-tube entrance lifecycle architecture

**Status:** DRAFT  
**Priority:** HIGH  
**Type:** architecture  
**Created:** 2026-12-20  
**Last Updated:** 2026-12-20

## Context

GalaxyGame has two AccessPoint model concepts and partially overlapping construction terminology. The legacy `Structures::AccessPoint` model uses the `access_points` table and declares `conversion_status`; the newer `CelestialBodies::Features::AccessPoint` inherits `BaseFeature` and uses `adapted_features.status`. LavaTube natural-opening associations and generation use the newer feature model. Existing construction and hangar code still contains references to the legacy model and its attributes. Current design intent discusses sealing and controlling natural openings but does not define the authoritative model mapping or full lifecycle.

The Rails 8.1 enum-loading issue is handled separately by the focused task in `rails-8.1-compatibility/`. This task must not become a Rails compatibility fix or duplicate that task. Its purpose is to establish the domain architecture needed before committing to lava-tube settlement construction, engineered entrances, sealing, or airlock behavior.

## Scope and permissions

**Read-only architecture investigation and recommendation only. No implementation or cleanup is authorized.**

- Inspect GalaxyGame source, schema, migrations, tests, data, documentation, and Git history read-only.
- Do not edit GalaxyGame code, schema, migrations, tests, factories, fixtures, seeds, JSON, blueprints, operational data, wiki, or other documentation.
- Do not delete, rename, consolidate, or migrate either AccessPoint model or any service/association.
- Do not run tests, runtime experiments, migrations, or deployments.
- Do not decide unresolved gameplay choices on Tracy's behalf.
- Record findings, evidence, unresolved questions, dependencies, and recommended follow-up task boundaries in the report.
- The only permitted agent-tasks writes are the canonical Step 0 task lifecycle operations, this task's own handoff/completion fields, and one report under `projects/galaxyGame/summaries/`.

## Known findings to verify against the actual checkout

The following are preliminary remote source/history findings recorded on 2026-12-20. They are investigation leads, not substitutes for verifying the actual checkout and full call graph.

1. The remote `upgrade/rails-8.2` branch was inspected at `87dcff80a915c639de8f11a9a5f56988ba840bfd`. Its Gemfile specifies Rails `~> 8.1.4`; the lockfile resolves Rails and Active Record `8.1.4.1`. This is a Rails 8.1 baseline, not proof of Rails 8.2 compatibility.
2. Legacy `Structures::AccessPoint` declares an eight-value `conversion_status` enum. The checked-in `access_points` table has `name`, `size`, `position`, `access_type`, `lavatube_id`, and timestamps, but no `conversion_status` or `notes`.
3. Newer `CelestialBodies::Features::AccessPoint` inherits `BaseFeature` and uses `adapted_features`, whose persisted string field is `status`. `BaseFeature::VALID_STATUSES` was observed as `natural`, `surveyed`, `enclosed`, `pressurized`, and `settlement_established`.
4. `CelestialBodies::Features::LavaTube` includes `HasNaturalOpenings`; its `access_points` association selects `CelestialBodies::Features::AccessPoint`. Static-data opening creation and `LavaTubeGenerator` create feature AccessPoints with `status: 'natural'`.
5. A conditional source path in `AIManager::Manager` / `AIManager::ProductionManager` reaches `create_access_point_construction_requests`. When a construction plan includes `unit_type: 'access_point'`, it queries `tube.access_points.where(conversion_status: 'uncovered')`. Given the association above, this appears to query the feature model/table, not the legacy model/table. This is source-level conditional reachability, not proof of normal production invocation.
6. The active AI Manager wiki's December 9 runtime review reported that no normal production `AIManager::Manager.new` / `Manager#advance_time` path had been located. An integration script calls ProductionManager directly, but its sample construction plan did not contain an access-point item. Recheck the current repository and distinguish source reachability, integration/manual invocation, and normal production reachability.
7. Legacy consumers remain: `Structures::Hangar` associates with `Structures::AccessPoint`; `Manufacturing::Construction::HangarService` uses legacy `access_type` and `lava_tube` attributes and stores an access-point ID in job/operational data. Its conversion-status updates are commented out.
8. The legacy `install_airlock` path references `Construction::AccessPointInstallationService`, while the observed class is `Manufacturing::Construction::AccessPointInstallationService`. The model method constructs the service but does not call `schedule_installation` and returns false. The service's `schedule_installation` assigns `installation_pending` and `notes`, neither of which was shown to be valid/persisted on the relevant receiver. Verify exact code and call paths.
9. A historical architecture document describes the legacy model as replaced with a pending migration/deletion checklist, but it is retired reference material rather than current design authority. The active wiki index is repository-root `docs/wiki/README.md`; `docs/wiki/infrastructure/worldhouse_engineering.md` is labeled DESIGN INTENT and discusses sealing/controlling openings without specifying model mapping or status lifecycle. `docs/wiki/NEEDS_REVIEW.md` had no AccessPoint-specific entry at the time of inspection.
10. The legacy model must not be assumed safe to delete: its remaining consumers and operational-data references require a complete repository and gitignored-data search.

## Investigation questions

1. What are the distinct domain concepts represented by a natural geological opening, a mapped/surveyed access point, an engineered tube entrance, a sealed opening, a pressurized boundary, an airlock, and an operationally available entrance?
2. Which model/table is authoritative for each concept? Are the two AccessPoint models intended to represent different lifecycles, a completed migration, or an unfinished/partially overlapping transition?
3. What is the authoritative lifecycle and state machine? Identify transitions, actors, prerequisites, reversibility, and whether each state is persisted, derived, or operational/transient. Do not invent states merely to fit existing enum names.
4. How should natural openings discovered/generated from static data relate to engineered construction? Is construction an evolution of the same feature, a linked structure, or another domain object? Compare options and recommend only where evidence supports it.
5. What is the intended relationship among lava tubes, openings, access points, sealing, pressure boundaries, airlocks, and settlement habitability?
6. Which construction services/jobs own the physical work, material consumption, progress, completion, failure, and operational readiness? What is the actual job lifecycle and how do construction plans identify targets?
7. What should AI Manager own? Identify which decisions belong to deterministic mission/Rake setup, construction job execution, and later autonomous management. Establish whether the conditional AccessPoint query is reachable through a real production tick path.
8. What code, JSON/operational data, mission/Rake, specs, factories, UI/API, and documentation currently depend on either model or its attributes? Include gitignored `data/json-data/` and other non-Git-tracked operational data in the read-only inventory.
9. Which mismatches are real defects, dead/inactive paths, stale docs, or incomplete migrations? Distinguish verified evidence from inference.
10. What decisions must Tracy make before implementation? What can be researched/recommended by the agent without owner input?
11. What separate follow-up tasks are genuinely required after architecture is approved? Keep Rails enum compatibility, model/schema migration, construction implementation, airlock behavior, AI Manager integration, data migration, and documentation as distinct deliverables where independently actionable.

## Evidence and files to inspect

Start with, but do not limit the investigation to:

- `galaxy_game/app/models/structures/access_point.rb`
- `galaxy_game/app/models/structures/hangar.rb`
- `galaxy_game/app/models/celestial_bodies/features/access_point.rb`
- `galaxy_game/app/models/celestial_bodies/features/base_feature.rb`
- `galaxy_game/app/models/celestial_bodies/features/lava_tube.rb`
- `galaxy_game/app/models/concerns/celestial_bodies/features/has_natural_openings.rb`
- `galaxy_game/app/services/ai_manager/manager.rb`
- `galaxy_game/app/services/ai_manager/production_manager.rb`
- `galaxy_game/app/services/manufacturing/construction/hangar_service.rb`
- `galaxy_game/app/services/manufacturing/construction/access_point_installation_service.rb`
- `galaxy_game/db/schema.rb` and all relevant migrations
- All relevant specs, factories, jobs, controllers, serializers, API code, Rake tasks, JSON data, blueprints, manifests, and mission/task files
- `data/json-data/` and other gitignored operational data roots (read-only; do not force-add)
- `docs/wiki/README.md`, relevant linked wiki pages, `docs/wiki/NEEDS_REVIEW.md`, and any retired architecture material (label its authority accurately)
- Git history for model introductions, migrations, association changes, service changes, and relevant task/data history

Record exact paths, line numbers, commit SHAs, search commands, and search limitations. Do not claim a repository-wide absence based on a partial search. Record local HEAD and working-tree state separately from remote branch observations.

## Deliverable

Create one report under `projects/galaxyGame/summaries/` containing:

- Repository HEAD and working-tree state, plus exact inspected branch/revision.
- Model/table/association map and verified ownership of each concept.
- Current source call graph and reachability classification.
- Full consumer and data-reference inventory, including gitignored operational data.
- Evidence-based lifecycle/state-machine recommendation, or an explicit unresolved conclusion.
- Decision table separating existing behavior, documented intent, inferred options, and Tracy decisions.
- Concrete open decisions and the minimum information needed to settle each.
- Follow-up task breakdown with dependencies and sequencing; do not create implementation tasks unless separately authorized.
- Documentation gaps and recommended wiki pages/updates (do not edit wiki).
- Explicit statement that no GalaxyGame files, tests, runtime commands, migrations, or deployments were changed/run.

End with `Decision (Tracy): pending`.

## Acceptance criteria

- [ ] Both AccessPoint models, their tables, inheritance, associations, and consumers are distinguished with current source evidence.
- [ ] The AI Manager query receiver and its actual reachability are established or precisely marked unresolved.
- [ ] Legacy service, hangar, airlock, and construction-job paths are traced end-to-end or their gaps are explicitly recorded.
- [ ] Natural opening, engineered entrance, sealing, pressure boundary, and airlock concepts are not conflated without evidence.
- [ ] Current wiki authority is distinguished from retired/reference documents and code behavior.
- [ ] Gitignored JSON/operational data is included in the search scope, without modifying or staging it.
- [ ] Findings, assumptions, and unresolved decisions are clearly separated.
- [ ] Tracy's open decisions and follow-up task boundaries are explicit and actionable.
- [ ] No application changes, tests, runtime experiments, migrations, or deployments are performed.
- [ ] Report ends with `Decision (Tracy): pending`.

## Stop conditions

Stop and report the exact limitation if the authorized checkout is unclear, the repository state cannot be inspected read-only, or required evidence would require an unauthorized edit, runtime execution, test, migration, or deployment. Do not stop merely because a design decision belongs to Tracy; record the decision and continue the remaining investigation.

## Dependencies and sequencing

**Blocked by:** completion of the focused Rails 8.1 AccessPoint enum compatibility investigation is preferred so the two questions remain cleanly separated; this architecture investigation may be reviewed later with Claude when available.  
**Blocks:** approved AccessPoint/lava-tube construction design and any implementation tasks for engineered entrances, sealing, airlocks, or construction lifecycle.  
**Related:** focused Rails task `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md`.

## Progress / resume

- **Done so far:** Preliminary remote source/history findings recorded above.
- **Next step:** When selected, Claude performs the Git-aware read-only verification and completes the report.
- **Last verified fact:** Preliminary remote branch evidence at `87dcff80a915c639de8f11a9a5f56988ba840bfd`; must be reverified at the authorized checkout.
- **Owning session:** Pending Tracy selection.

## Handoff summary

HANDOFF SUMMARY: Preliminary AccessPoint model/lifecycle conflicts and construction/AI Manager gaps recorded | Luna workstream draft held for later Claude Git-aware review | focused Rails compatibility task remains next.
