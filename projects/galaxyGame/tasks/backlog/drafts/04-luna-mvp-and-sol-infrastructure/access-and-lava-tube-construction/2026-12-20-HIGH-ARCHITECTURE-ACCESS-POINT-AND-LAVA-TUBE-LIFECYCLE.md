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

**Dispatch-interface substitutions for this draft:** The canonical `TASK_TEMPLATE.md` placeholders are filled as follows: `[project_name] = GalaxyGame`; `[project] = galaxyGame`; `[BACKLOG_FOLDER] = drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction`; `[FILENAME] = 2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE`. This existing workstream folder is used instead of the default `current` folder because its README defines the workstream's review and dispatch sequence. Keep the actual `drafts/` location in the Task and Step 0 source paths throughout independent review. Do not execute Step 0 while this task is a draft. After Tracy sends the revised task to the designated final checker with the canonical final-pass prompt, that checker must update every location-dependent reference to the approved post-promotion workstream path, verify the result, and promote the task under the canonical workflow. The only machine-specific substitution at eventual agent dispatch is replacing `<agent-tasks>` with the absolute path of that machine's agent-tasks clone. Do not otherwise edit the canonical dispatch block.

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
  4. If drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read <project-repo>/docs/wiki/README.md first; it is the required project wiki and documentation index. Follow relevant links into docs/wiki/ and other docs/ material before acting. The project repository's root README.md must link to this index.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/galaxyGame/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Record the evidence required by the task and update it at the specified checkpoints. For routine low-risk work where no report is required, provide a concise evidence-based handoff at closeout. Never create a report solely to satisfy a generic template when the task and guardrails do not require one.
  In chat, provide only the report path and concise status; do not paste the report or raw command output.

Closeout: follow SESSION_CLOSEOUT.md only.
```

## Task identity — exact review target

**This file's exact task filename:** `2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md`

This is the GalaxyGame **domain/lifecycle architecture investigation** for AccessPoint models, natural lava-tube openings, engineered entrances, sealing, pressure boundaries, airlocks, construction lifecycle, and AI Manager handoff.

It is separate from both of these similarly named artifacts:

- **Separate older task:** `2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md` in `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/`. That task is the focused Rails 8.1 enum/schema compatibility investigation.
- **Separate review report:** `2026-12-20-DRAFT-TASK-REVIEW-ACCESSPOINT-RAILS-RECHECK.md`. That is Copilot's recheck report for the older Rails task; it is not a task and is not review history for this lifecycle investigation.

Never use the Rails task or its Copilot report as the attachment, task identity, or prior-review evidence for this file. Every review prompt must name this file by its complete exact filename.

## 🟡 DRAFT STATUS NOTE

**Current State:** Draft in `projects/galaxyGame/tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/`. This is a separate Luna settlement/construction architecture investigation, not part of the Rails enum compatibility task.

**Review sequence:** Per GalaxyGame `SESSION_GUIDANCE.md`, complete the independent review sequence in order: Perplexity first, revise this same draft for mandatory findings, then Gemini. After the human's final review, a repository-aware review is performed by an agent selected by Tracy based on actual checkout access and capability. The task remains a draft throughout these stages.

**Promotion/dispatch:** Do not promote or dispatch this task until the independent reviews and human final review are complete and the designated final checker receives the authorized final-pass handoff. Do not treat this draft as an implementation authorization.

# TASK: Establish the AccessPoint and lava-tube entrance lifecycle architecture

**Status:** DRAFT  
**Priority:** HIGH  
**Type:** architecture  
**Created:** 2026-12-20  
**Last Updated:** 2026-12-20

## 📝 HUMAN DRAFT REVIEW CHECKLIST

- [ ] Acceptance criteria are clear and measurable.
- [ ] Scope is bounded and separate from the Rails enum compatibility task.
- [ ] Dependencies are correctly distinguished as hard blockers versus scheduling notes.
- [ ] No contradictions remain between the task, project guidance, and workstream README.
- [ ] Independent review disposition is GO.
- [ ] Tracy has reviewed the consolidated findings and authorizes the final-pass handoff.

## 🔴 CRITICAL: Task Readiness Checklist

Completed by the designated final checker after Tracy's final-pass handoff. Do not treat reviewer GO as promotion authorization.

- [ ] Canonical Agent Dispatch Interface matches the current `TASK_TEMPLATE.md` with only documented substitutions.
- [ ] Step 0 paths and lifecycle commands are correct for this task's current draft location.
- [ ] All concrete paths and the workstream README are verified.
- [ ] The authoritative GalaxyGame branch is stated as `upgrade/rails-8.2`; Rails 7 is not used as the baseline.
- [ ] Acceptance criteria and scope are measurable and consistent.
- [ ] Dependencies identify no false hard blocker.
- [ ] Promotion destination and every location-dependent path/reference are updated and verified during the authorized final pass.

## Agent Assignment (Human-filled)

**Assigned To:** Selected by Tracy after review and final-pass authorization.  
**Why This Agent:** Requires local access to the GalaxyGame checkout, including gitignored operational data, plus read-only source/history analysis.  
**Local attempts before cloud:** Not applicable unless Tracy selects a local agent.  
**Supervision Level:** Watched carefully for first dispatch.

## Prerequisites — READ FIRST

1. Read `rules/GUARDRAILS.md`, `rules/WIKI.md`, and `rules/TASK_REVIEW.md`.
2. Read `projects/galaxyGame/README.md` and `projects/galaxyGame/SESSION_GUIDANCE.md`.
3. Read the GalaxyGame project wiki index at `<galaxyGame>/docs/wiki/README.md` and relevant linked pages.
4. Read this task in full.
5. Verify that the local GalaxyGame checkout is on `upgrade/rails-8.2`; record HEAD and working-tree state. Do not switch branches or use a Rails 7 checkout. If the selected checkout is not on the authoritative branch, stop and report the mismatch.

## Context

GalaxyGame has two AccessPoint model concepts and partially overlapping construction terminology. The legacy `Structures::AccessPoint` model uses the `access_points` table and declares `conversion_status`; the newer `CelestialBodies::Features::AccessPoint` inherits `BaseFeature` and uses `adapted_features.status`. LavaTube natural-opening associations and generation use the newer feature model. Existing construction and hangar code still contains references to the legacy model and its attributes. Current design intent discusses sealing and controlling natural openings but does not define the authoritative model mapping or full lifecycle.

The Rails 8.1 enum-loading issue is handled separately by the focused task in `rails-8.1-compatibility/`. This task must not become a Rails compatibility fix or duplicate that task. Its purpose is to establish the domain architecture needed before committing to lava-tube settlement construction, engineered entrances, sealing, or airlock behavior.

## Scope and permissions

**Read-only architecture investigation and recommendation only. No implementation or cleanup is authorized.**

- Inspect GalaxyGame source, schema, migrations, tests, data, documentation, and Git history read-only.
- Do not edit GalaxyGame code, schema, migrations, tests, factories, fixtures, seeds, JSON, blueprints, operational data, wiki, or other documentation.
- Do not delete, rename, consolidate, or migrate either AccessPoint model or any service/association.
- Do not run tests, runtime experiments, migrations, or deployments. Determine call-path reachability only through static source, call-graph, configuration, and entry-point inspection; do not run Rails console commands, scripts, Rake tasks, game ticks, or integration harnesses.
- Do not decide unresolved gameplay choices on Tracy's behalf.
- Record findings, evidence, unresolved questions, dependencies, and recommended follow-up task boundaries in the report.
- The only permitted agent-tasks writes are the canonical Step 0 task lifecycle operations, this task's own handoff/completion fields, and one report under `projects/galaxyGame/summaries/`.

## Critical Information / Gotchas

- The current development branch is `upgrade/rails-8.2`; its name does not mean Rails 8.2 is installed. The previously verified lockfile baseline is Rails/Active Record 8.1.4.1.
- Rails 7 work has stopped. Do not compare against or base conclusions on a Rails 7 branch as the current application state.
- `data/json-data/` is gitignored and must be inspected from the GalaxyGame repository root when available. Never stage, force-add, or modify anything under `data/`.
- Static source reachability is not proof of normal production invocation. Runtime proof is explicitly outside this task.
- Existing code, documented intent, inferred options, and Tracy-owned decisions must remain visibly distinct.
- Do not infer that an existing status enum is the desired domain lifecycle.

## 🔴 REVIEW GATE — STOP BEFORE COMMITTING

This is a read-only investigation. No application code or data changes are authorized. The only intended artifacts are the investigation report and task handoff fields permitted by scope. Do not commit or push either artifact without separate explicit human authorization for the specific Git operation. A reviewer disposition does not grant commit/push authority.

## Known findings to verify against the actual checkout

The following are preliminary remote source/history findings recorded on 2026-12-20. They are investigation leads, not substitutes for verifying the actual checkout and full call graph.

1. **Authoritative application branch:** `upgrade/rails-8.2` is the current GalaxyGame development branch selected by Tracy. Rails 7 work has stopped; do not use a Rails 7 branch/revision as the investigation baseline. The branch name is historical/misleading: the previously inspected commit `87dcff80a915c639de8f11a9a5f56988ba840bfd` had Gemfile constraint Rails `~> 8.1.4` and lockfile Rails/Active Record `8.1.4.1`. At the start of the investigation, verify the actual local checkout branch, HEAD, and working-tree state. If the checkout is not `upgrade/rails-8.2`, stop and report the mismatch rather than silently switching branches. Record the exact HEAD actually inspected; do not describe this baseline as Rails 8.2.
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
5. What is the intended relationship among lava tubes, openings, access points, sealing, pressure boundaries, airlocks, and settlement habitability? Inspect existing atmosphere and pressure simulation, airlock units/blueprints, habitat and settlement models, power and life-support dependencies, and relevant services/data. Determine where a pressure boundary belongs (opening/entrance, tube volume, habitat, or a combination), how a tube is represented as an enclosed volume, and how multiple openings on one tube affect sealing, pressurization, isolation, and airlock operation. Do not assume these capabilities already exist.
6. Which construction services/jobs own the physical work, material consumption, progress, completion, failure, and operational readiness? What is the actual job lifecycle and how do construction plans identify targets? Trace cancellation and failure mid-construction, partial progress, resumption/retry, multiple jobs targeting one opening, post-completion breach or depressurization, reversal, and decommissioning. For each case, state whether current code supports it, contradicts it, or has no implementation; 'not handled' is an acceptable finding.
7. What should AI Manager own? Identify which decisions belong to deterministic mission/Rake setup, construction job execution, and later autonomous management. Determine whether the conditional AccessPoint query is reachable through a normal production tick path using static call-graph, configuration, and entry-point analysis only. Do not run a console, script, test, tick, or other runtime experiment. If static evidence cannot establish reachability, mark it unresolved and specify what separately authorized runtime evidence would be needed. Identify the trigger/state/record that marks construction complete and an entrance operationally available, and which system observes or publishes that transition.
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
- Existing atmosphere/pressure simulation models and services; airlock units, models, and blueprints; habitat/settlement models; power and life-support systems and their operational data
- Relevant construction-job state/progress models, services, workers, and target associations
- `galaxy_game/db/schema.rb` and all relevant migrations
- All relevant specs, factories, jobs, controllers, serializers, API code, Rake tasks, JSON data, blueprints, manifests, and mission/task files
- `data/json-data/` and other gitignored operational data roots (read-only; do not force-add)
- `docs/wiki/README.md`, relevant linked wiki pages, `docs/wiki/NEEDS_REVIEW.md`, and any retired architecture material (label its authority accurately)
- Git history for model introductions, migrations, association changes, service changes, and relevant task/data history

Record exact paths, line numbers, commit SHAs, search commands, and search limitations. Do not claim a repository-wide absence based on a partial search. Record local HEAD and working-tree state separately from remote branch observations. For the authoritative baseline, inspect `upgrade/rails-8.2` only; Rails 7 is no longer an active baseline. Reachability conclusions must be static-analysis-only.

## Deliverable

Create one report under `projects/galaxyGame/summaries/` containing:

- Repository HEAD and working-tree state, plus exact inspected branch/revision.
- Model/table/association map and verified ownership of each concept.
- Current source call graph and reachability classification.
- Full consumer and data-reference inventory, including gitignored operational data.
- Evidence-based lifecycle/state-machine recommendation, or an explicit unresolved conclusion.
- Decision table separating existing behavior, documented intent, inferred options, and Tracy decisions.
- Concrete open decisions and the minimum information needed to settle each.
- For each open architecture decision, at least two viable options where alternatives genuinely exist, with evidence basis, trade-offs, risks, and the decision owner. Do not manufacture alternatives where the code/domain evidence supports only one.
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
- [ ] Every investigation question (1–11) is answered or explicitly marked unresolved, with the evidence needed to resolve it.
- [ ] Every preliminary Known finding (1–10) is classified as confirmed, refuted, or unresolved, with supporting evidence and exact inspected revision.
- [ ] The report contains a concept-to-model/table/association mapping for every concept in question 1; each conclusion is labeled as verified behavior, documented intent, inference, or Tracy decision.
- [ ] Pressure/atmosphere, airlock, habitat/settlement, power, and life-support systems are inspected or their absence/access limitations are documented.
- [ ] Lifecycle coverage explicitly addresses partial/cancelled/failed construction, resumption, concurrent jobs, breach/depressurization, reversal, and decommissioning.
- [ ] Tracy's open decisions and follow-up task boundaries are explicit and actionable.
- [ ] No application changes, tests, runtime experiments, migrations, or deployments are performed; report closing `git status --short` and `git diff --stat` evidence for the application checkout and agent-tasks checkout.
- [ ] Report ends with `Decision (Tracy): pending`.

## Stop conditions

Stop and report the exact limitation if the authorized checkout is unclear, the repository state cannot be inspected read-only, or required evidence would require an unauthorized edit, runtime execution, test, migration, or deployment. Do not stop merely because a design decision belongs to Tracy; record the decision and continue the remaining investigation.

## Commit Instructions

**No commit or push is authorized by this task.** Save the report in the permitted summaries location and present its path and findings. If Tracy later wants the report committed, obtain explicit authorization for commit and separate explicit authorization for push. Do not commit or push the application repository.

## Dependencies and sequencing

**Blocked by:** none (hard blocker). The focused Rails 8.1 AccessPoint enum compatibility task is a separate workstream; its findings may be cross-referenced where relevant but do not block this architecture investigation.  
**Blocks:** approved AccessPoint/lava-tube construction design and any implementation tasks for engineered entrances, sealing, airlocks, or construction lifecycle.  
**Scheduling note:** The focused Rails 8.1 AccessPoint enum compatibility task was sequenced separately and is not a hard prerequisite. Do not use a Rails 7 checkout as the baseline; the current development branch is `upgrade/rails-8.2` (Rails 8.1.4.1 as previously verified).

## Perplexity review and revision record

**Review disposition:** REVISE. The findings below are addressed in this revised draft unless explicitly identified as a deliberate scope boundary.

| # | Perplexity finding | Revision and disposition |
|---|---|---|
| 1 | Canonical Agent Dispatch Interface must remain exact and use the actual draft location during review. | **Addressed and rechecked.** The dispatch block matches the current `TASK_TEMPLATE.md` with documented substitutions; its Task and Step 0 source paths now explicitly include `backlog/drafts/`, while the destination remains `tasks/active/`. Draft-location paths are intentionally retained during independent review. |
| 2 | Required task-template sections were missing. | **Addressed.** Added/retained the Human Draft Review Checklist, Task Readiness Checklist, Agent Assignment, Prerequisites, Critical Information / Gotchas, Review Gate, Commit Instructions, and Completion Report sections. |
| 3 | The authoritative branch/revision was unclear. | **Addressed.** The task identifies `upgrade/rails-8.2` as the current authoritative branch, explicitly says Rails 7 work has stopped, distinguishes the branch name from the actual Rails/Active Record 8.1.4.1 version, and requires recording the exact local HEAD before investigation. |
| 4 | Reachability wording conflicted with the no-runtime rule. | **Addressed.** Reachability is limited to static source, call-graph, configuration, and entry-point inspection. If static evidence is insufficient, the investigator must mark the result unresolved and specify separately authorized runtime evidence without running it. |
| 5 | Reviewer identity and review sequence were too prescriptive/inconsistent. | **Addressed.** The task uses the GalaxyGame Perplexity-then-Gemini sequence and leaves the repository-aware reviewer to Tracy's selection based on actual access and capability. |
| 6 | Pressure, atmosphere, airlock, habitat/settlement, power, and life-support inspection targets were missing. | **Addressed.** These systems are explicitly included in investigation question 5, the evidence inventory, deliverable, and acceptance criteria. |
| 7 | Lifecycle coverage omitted important failure and recovery cases. | **Addressed.** The task explicitly covers cancellation, partial progress, failure, resumption/retry, concurrent jobs, breach/depressurization, reversal, and decommissioning. |
| 8 | The AI Manager construction-to-operations handoff was underspecified. | **Addressed.** Investigation question 7 requires identifying the completion/readiness trigger, persisted state or record, and the system that observes or publishes the operational transition. |
| 9 | Open decisions needed viable alternatives and trade-offs, with the decision owner made explicit. | **Addressed.** The deliverable requires at least two genuinely viable options with evidence, trade-offs, risks, and decision owner where alternatives exist. It also says not to manufacture alternatives where the evidence supports only one. |
| 10 | The Rails compatibility task was incorrectly described as a hard dependency/blocker for this domain-architecture investigation. | **Addressed.** Dependencies now state that there is no hard blocker. The Rails 8.1 compatibility task is a separate workstream and may be cross-referenced for context, but does not block this investigation. |
| 11 | Acceptance criteria and closeout evidence needed to be more explicit. | **Addressed.** The criteria require every question and preliminary finding to be classified, concept-to-model mapping, evidence labels, documented limits, and closing `git status --short` / `git diff --stat` evidence for both checkouts. The report must state that no application changes, tests, runtime commands, migrations, or deployments were performed. |
| 12 | Report persistence and handoff mechanics must not imply commit/push authorization. | **Addressed.** The Review Gate and Commit Instructions permit saving the report but explicitly prohibit commit and push absent separate, specific human authorization for each operation. |

**Source report and record completeness:** The first independent review was titled **“Perplexity — Independent Initial Review: Luna AccessPoint and Lava-Tube Lifecycle Architecture”** (Perplexity, 2026-12-20; disposition REVISE). The review was supplied in the review conversation; no separate report filename or repository path is recorded. The 12 findings and their dispositions are summarized in the table above. If the original report is available in the review conversation when the Gemini packet is assembled, include it. If it cannot be retrieved, disclose that limitation and ask Gemini to reconcile the 12 findings preserved here; do not claim that the original report is attached and do not substitute either the Rails Copilot recheck report or the mis-scoped Gemini report.

**Intentional boundaries retained:** This remains a read-only architecture investigation. It does not implement the architecture, decide Tracy-owned gameplay questions, modify the wiki, create follow-up task files, run runtime checks, or authorize commits/pushes. Any unresolved design choices are to be recorded for Tracy rather than guessed.

**Revision verification:** Re-read the complete revised task after incorporating the findings; checked consistency across scope, investigation questions, evidence targets, deliverable, acceptance criteria, stop conditions, dependencies, and review/promotion boundaries. The task remains in the documented workstream's `backlog/drafts/` location with `status: draft`.

## Gemini review package reconciliation — 2026-12-20

**Review disposition:** The Gemini report received for this task is retained as an audit artifact, but it is **not a valid independent review** of this task. The review prompt's title, background, and evaluation questions assigned the *GalaxyGame Documentation Boundary* review, while its Task Identification section named `2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md`. The package therefore combined two different review assignments. Gemini reviewed the supplied task attachment, but the requested criteria were for a different workstream.

**Reconciliation against the current canonical `TASK_TEMPLATE.md` and this workstream's `README.md`:**

| Gemini observation | Disposition for this task |
|---|---|
| Agent Dispatch Interface READ FIRST step 5 points to the project wiki index. | **Retain.** The current canonical dispatch interface contains this same wiki-index instruction. A task may point to relevant project wiki knowledge; this is consistent with the one-way documentation boundary. The workstream README also requires the investigator to read the application repository's wiki index. This is not a task-to-wiki boundary defect. |
| The task is missing `Decision (Tracy): pending` as its final line. | **Do not add.** The task's Deliverable section requires the *investigation report* to end with that decision marker. The canonical task template does not require that marker as the final line of a task file; the task already has its own Handoff Summary closeout. |
| Section ordering differs from the template. | **Limited correction applied.** The report's specific claim that the Review Gate appears after the Completion Report and Handoff Summary does not match this task. However, the task's `Commit Instructions` section was ahead of the investigation, acceptance, and stop-condition sections; it has been moved after `Stop conditions` to match the canonical template's ordering. The Review Gate remains after the context/scope/critical-information material, where the template places it. |
| GalaxyGame wiki-cleanup evidence and galaxy-game-ui materials were not supplied. | **Out of scope for this task.** Those materials belong to the separate GalaxyGame Documentation Boundary review. Their absence cannot be treated as a defect in this AccessPoint/lava-tube architecture investigation. |
| Add a wiki-boundary acceptance criterion or boundary reminder. | **Defer to the separate Documentation Boundary workstream.** Do not expand this architecture task or mix its acceptance criteria with the documentation-boundary review. |

**What is and is not established:** The report's template observations were checked against the current canonical template and the workstream README. The report does not establish a technical defect in the AccessPoint/lava-tube architecture specification, because its substantive evaluation criteria were directed at the separate documentation-boundary assignment. Its REVISE verdict must not be counted as a completed Gemini review or used as a technical disposition for this task.

**Correct next review action:** Use `docs/reviews/GEMINI_DRAFT_REVIEW_PROMPT_TEMPLATE.md` together with `docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md`. The populated prompt title must be **“GalaxyGame AccessPoint and Lava-Tube Lifecycle Architecture — Independent Draft Review”**. Its first instruction must activate Gemini's installed `draft-task-review` skill and load the bundled `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md`; immediately afterward, state this exact filename: `2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md`. Attach this complete task revision and the current root `TASK_TEMPLATE.md`. Include the 12-finding Perplexity reconciliation above and the original Perplexity report if it can be retrieved; if it cannot, disclose that the report has no separate saved artifact and that the task contains the retained finding-by-finding summary. Do not attach or cite `2026-12-20-DRAFT-TASK-REVIEW-ACCESSPOINT-RAILS-RECHECK.md` as prior review: it belongs to the separate 2026-12-13 Rails compatibility task. Do not include the Documentation Boundary review criteria or the mis-scoped Gemini report as review history for this task. Gemini is a supplied-package reviewer and must not be asked to inspect private repositories or perform Git-aware validation. Keep this task in `backlog/drafts/`; do not promote or dispatch it on the basis of any reviewer disposition.

## Progress / resume

- **Done so far:** Preliminary source/history leads recorded; Perplexity independent review completed with REVISE; mandatory Perplexity findings incorporated and mapped above. A Gemini report was received, but its prompt mixed the Documentation Boundary assignment with this task's filename; the report is reconciled above and does not count as this task's Gemini review.
- **Next step:** Prepare the Gemini supplied-package review exactly as specified in the `Correct next review action` above: attach this complete task, the current root `TASK_TEMPLATE.md`, and the retained 12-finding Perplexity reconciliation; include the original Perplexity report only if it can be retrieved, and disclose if it cannot. Verify the attached filename character-for-character against `2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md`. Exclude the Rails Copilot recheck and the mis-scoped Documentation Boundary Gemini review. Do not promote or dispatch. After a valid Gemini review and any required revisions, Tracy performs the human final review and selects the repository-aware reviewer/final-pass sequence.
- **Authoritative investigation baseline:** `upgrade/rails-8.2`; Rails 7 work has stopped. The previously verified Rails/Active Record version is 8.1.4.1. The investigating agent must record the exact local checkout HEAD and working-tree state; preliminary remote evidence at `87dcff80a915c639de8f11a9a5f56988ba840bfd` is not a substitute.
- **Current task revision:** Do not use the stale pre-review blob SHA `974b79df9d5d5c4565e7b296b4afc562e3d3783c` to identify this revision. Immediately before assembling the Gemini packet, fetch the current file from `agent-tasks` `main`, record its current blob SHA in the coordinator's handoff, and attach that exact file.
- **Owning session:** Tracy to select the repository-aware reviewer after independent review and human review.

## Completion Report

Filled by the investigating agent at closeout.

**Completed by:** [agent/session]  
**Completion date:** YYYY-MM-DD  
**Evidence basis:** Direct inspection of the named local checkout and read-only operational data; identify any supplied or dated evidence separately.

### What was investigated
- [Summarize verified model, lifecycle, service, data, and AI Manager findings.]

### Unresolved decisions
- [List Tracy-owned decisions and information needed.]

### Follow-up tasks
- [List justified follow-up boundaries; do not create task files.]

### Verification and limitations
- [Record branch, HEAD, working-tree state, closing status/diff evidence, and all unverified areas.]
- [Confirm no application files, tests, runtime commands, migrations, or deployments were changed/run.]

## Handoff summary

HANDOFF SUMMARY: Perplexity REVISE findings F1-F12 incorporated and individually mapped | exact review target is 2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md | Rails 8.1 task and Copilot recheck explicitly excluded | Gemini is next supplied-package reviewer using the canonical Gemini prompt template and current root TASK_TEMPLATE.md | original Perplexity report has no separate repository artifact; disclose if it cannot be retrieved | draft remains in backlog/drafts with status: draft | no promotion, dispatch, implementation, commit, or push authorized.
