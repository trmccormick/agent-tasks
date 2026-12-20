---
status: draft
resume: false
creator: Claude
priority: HIGH
type: architecture
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md \
              projects/galaxyGame/tasks/active/2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md && test -f projects/galaxyGame/tasks/active/2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts/rails-8.1-compatibility is not current, read that folder's README.md and follow its dispatch/deployment sequence.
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

## 🟡 DRAFT STATUS NOTE (for tasks in tasks/backlog/drafts/)

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting independent review and the human's final review. It has NOT yet been approved for promotion or dispatch.

**Current State**: In `tasks/backlog/drafts/rails-8.1-compatibility/` during independent and human review.  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to the approved backlog destination (normally `tasks/backlog/current/`, unless project guidance documents another destination). Before moving the file, the checker updates all task and dispatch path references.  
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

---

## 🔴 CRITICAL: Task Readiness Checklist (final repository verification before promotion; reconfirm before implementation dispatch)

**The checklist is completed by the designated final checker with repository access after the human's review and final-pass handoff, before the task moves out of drafts. The checker owns this verification record: do not leave a box unchecked merely because the author did not check it. Verify each item against direct evidence; correct safe in-scope defects and re-verify. Human authorization or reviewer GO does not itself prove an item passes. The human's handoff of the revised task for the final pass authorizes promotion if all checks pass; no second approval is required.**

- [ ] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [ ] All Step 0-N instructions are clear and actionable (not vague)
- [ ] A synthesis/evidence report template is provided only if this task's risk or workflow requires one; otherwise mark N/A
- [ ] No unresolved placeholders remain in any included task-specific steps
- [ ] All concrete paths claimed as existing files/directories are verified; investigation leads are labeled as unverified
- [ ] Relevant architecture constraints are linked to the project wiki and any task-specific gotchas are concise
- [ ] Acceptance criteria are measurable and proportionate to the task
- [ ] Dependencies and Blocked/Blocks relationships are stated only where they are real; otherwise mark none

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, report the exact gap, and leave the task in `tasks/backlog/drafts/rails-8.1-compatibility/` with `status: draft`. If all items pass, promote under the authorization already conveyed by the human's final-pass handoff; do not request another approval.

**Task is NOT READY for promotion or implementation dispatch until all checkboxes are completed.**

Draft location during review: `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/`. Approved promotion destination: `projects/galaxyGame/tasks/backlog/current/`, unless the final checker confirms another destination explicitly documented for this workstream. The final checker updates all task and dispatch path references before moving the file. Draft-location paths are intentional during review and must not be rewritten prematurely.

---

# TASK: Investigate AccessPoint conversion_status persistence and recommend a representation
**Status**: DRAFT
**Priority**: HIGH
**Type**: architecture
**Created**: 2026-12-13
**Last Updated**: 2026-12-20

## Context
This task belongs to the Rails compatibility workstream. Rails 8.1.4.1 is the intermediate compatibility baseline; Rails 8.2 remains the intended upgrade target. The application branch is named `upgrade/rails-8.2`, but the branch name alone does not establish Rails 8.2 compatibility. The December 13 review evidence was recorded at `6f7491cf` and is historical, not fresh verification of the current branch tip. The `upgrade/rails-8.2` branch is currently configured for Rails `~> 8.1.4`, with `Gemfile.lock` resolving Rails/Active Record 8.1.4.1; this is a verified Rails 8.1 baseline, not evidence of Rails 8.2 compatibility. Read `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/README.md` for current phase boundaries and exit criteria. The report must identify recommendations that depend on Rails 8.1-specific behavior and any confirmation still needed for Rails 8.2. Reconfirm the Gemfile and lockfile at the actual inspected branch HEAD.

## 🔴 REVIEW GATE — STOP BEFORE COMMITTING (MANDATORY)

**You MAY NOT commit, push, or mark any task step as "complete" until BOTH of the following conditions are met:**

1. **Reviewer has issued a GO disposition** — a reviewer has assessed your work and disposed it as one of: `GO`, `REVISE`, or `STOP`. See REVIEW_AGENT_GUIDE.md for reviewer authority definitions.
2. **Human authorization** — Requires an explicit human message that authorizes commit (for example, 'commit it') and an explicit human message that authorizes push (for example, 'push it'). Authorization to commit does not imply authorization to push, and authorization to push does not imply authorization to commit.

Confirming a command in an agent's own approval prompt counts as authorization only after a reviewer GO is on record and the human explicitly authorizes that particular operation; before a GO, a click does not authorize commit or push.

### What This Means In Practice

| You CAN do | You CANNOT do |
|---|---|
| Inspect repository files, schema, migrations, and Git history using read-only commands | Edit application, schema, migration, test, data, or configuration files |
| Search and document findings; create the authorized investigation report | Run tests or runtime experiments without separate human authorization |
| Record evidence, unresolved questions, and a recommendation | Commit/push or treat the report as implementation authorization |
| Report results and request review | Proceed as though a REVISE or STOP disposition were GO |

### Review-Gate Workflow

1. Complete the read-only investigation procedure and prepare the required report; do not implement changes or run tests.
2. Verify that the report contains the required evidence, limitations, comparison, and recommendation or unresolved conclusion.
3. **STOP** — save the report at the specified summaries path. In chat, provide only the report path and a concise request for reviewer assessment; do not paste the report or raw command output into chat.
4. **Wait for reviewer disposition** (GO / REVISE / STOP).
5. If **REVISE**: address the report deficiencies within the read-only scope, then request another review. Do not expand scope or implement changes.
6. If **STOP**: do not proceed; await human guidance.
7. If **GO**: the investigation deliverable is accepted for Tracy's consideration. This does not authorize implementation, commit, or push.
8. Any later commit of the report still requires Tracy's explicit authorization for that specific operation. Push requires separate, later explicit authorization.

> **This checkpoint is NOT optional.** It applies to all implementation tasks regardless of size or perceived risk. The reviewer does not commit directly; only the human authorizes commits.

---

## Problem Statement
**Error output (reported at `6f7491cf`; framework mechanism now source-verified, application runtime not re-run):** `Structures::AccessPoint.new` was reported to raise `RuntimeError: Undeclared attribute type for enum 'conversion_status'`. Rails/Active Record 8.1.4.1 source confirms this exception is raised when an enum has only the default attribute type and no database column or explicit typed `attribute` declaration. The exact current application load path remains for the investigating agent to verify without running tests or runtime experiments.

**Current checked-in schema (reverified at `upgrade/rails-8.2` HEAD `87dcff80a915c639de8f11a9a5f56988ba840bfd`):** `galaxy_game/db/schema.rb` defines `access_points` with `name`, `size`, `position`, `access_type`, `lavatube_id`, and timestamps; it has no `conversion_status` or `notes` column. The `adapted_features` table has a string `status` column and no `conversion_status` column. This is checked-in schema evidence only; it does not establish live database state. The investigating agent must reverify against its actual checkout and inspect migration history.

**Expected behavior:** not predetermined. Establish which AccessPoint model and lifecycle the application intends to use, whether conversion state must be durable, and whether the legacy `Structures::AccessPoint` representation remains in scope. The source comparison now strongly supports an upgrade-triggered enum type regression for the legacy model; still distinguish that framework-source conclusion from unperformed application runtime verification.

**Read-only current-branch recheck (2026-12-20):** GitHub reports `upgrade/rails-8.2` at `87dcff80a915c639de8f11a9a5f56988ba840bfd`. This is a remote branch inspection; the local checkout's HEAD and working-tree state still must be recorded by the investigating agent. `galaxy_game/Gemfile` specifies Rails `~> 8.1.4`, and `galaxy_game/Gemfile.lock` resolves Rails and Active Record to `8.1.4.1`; this remains a Rails 8.1 baseline, not Rails 8.2 compatibility. The current `Structures::AccessPoint` model declares the eight-value `conversion_status` enum without an explicit typed virtual attribute; the current `galaxy_game/db/schema.rb` `access_points` table has `name`, `size`, `position`, `access_type`, `lavatube_id`, and timestamps, but no `conversion_status` or `notes`. The Rails 8.1.4.1 `activerecord/lib/active_record/enum.rb` source raises `Undeclared attribute type for enum` when the enum subtype is the default type, unless a database column or explicit `attribute` type supplies it. This confirms the reported failure mechanism from framework source, but no application runtime was executed.

`CelestialBodies::Features::AccessPoint` inherits `BaseFeature` and uses `adapted_features`; that table has a persisted string `status`, and `BaseFeature::VALID_STATUSES` is `natural`, `surveyed`, `enclosed`, `pressurized`, and `settlement_established`. `HasNaturalOpenings#create_openings_from_static_data!` and `LavaTubeGenerator` create `CelestialBodies::Features::AccessPoint` records with `status: 'natural'`. The branch has a factory and model spec for the feature model. The legacy `Structures::AccessPoint` factory still sets `conversion_status: 'uncovered'`, but no dedicated `spec/models/structures/access_point_spec.rb` appears in the branch tree; do not infer that the legacy factory is currently usable under Rails 8.1.4.1. `CelestialBodies::Features::LavaTube` includes `HasNaturalOpenings`, whose `access_points` association explicitly selects `CelestialBodies::Features::AccessPoint`. The in-class source call path is `AIManager::Manager` → `AIManager::ProductionManager#manage_resources_for_construction` → `create_construction_jobs` → `create_access_point_construction_requests`; when the construction plan includes `unit_type: 'access_point'`, its `tube.access_points.where(conversion_status: 'uncovered')` targets the feature-model relation/table, not `Structures::AccessPoint`. This proves the conditional source path, not normal production invocation. The active AI Manager wiki's December 9 runtime review says no production `AIManager::Manager.new` / `Manager#advance_time` path was located. `galaxy_game/integration-tests/ai_manager_basic.rb` calls `AIManager::ProductionManager` directly, but its sample construction plan contains no access-point item. The investigating agent must distinguish source-level conditional reachability, integration/manual invocation, and normal production reachability. This is a separate current-source mismatch; do not treat adding a column or virtual attribute to the legacy model as a fix for that query.

The legacy model is not yet safe to delete solely on the evidence inspected: `Structures::Hangar` still declares an association to `Structures::AccessPoint`, and `Manufacturing::Construction::HangarService` still consumes legacy `access_type` and `lava_tube` attributes and stores the access-point ID in job/operational data. Its conversion-status updates are commented out. The legacy `install_airlock` method refers to `Construction::AccessPointInstallationService`, while the defined service class is `Manufacturing::Construction::AccessPointInstallationService`; the model method constructs a service but does not call `schedule_installation` and returns `false`. The service's `schedule_installation` method assigns `installation_pending` (not in the legacy enum) and `notes` (not a schema column). The exact reachability and all indirect consumers still require a full local repository search; do not infer they are absent from the limited remote inspection.

The feature model was introduced in commit `2808426d4302bbaf5a9a695bfd540846fcaf0b51` (2025-12-18). The legacy table was created by `20250124134446_create_access_points.rb` without a `conversion_status` column; `20251227141249_fix_access_points_foreign_key.rb` later points `access_points.lavatube_id` to `adapted_features`. Historical revision `0e81666cd5f4f2ab22b2e55e9b4d49ada3060f51` exists: its `Structures::AccessPoint` still declares `conversion_status` using the Rails 7-era enum syntax, its `galaxy_game/db/schema.rb` still lacks that column, and its `Gemfile.lock` resolves Rails 7.0.10. Rails 7.0.10's `enum.rb` wraps `attribute(name, **options)` without the explicit default-subtype guard present in Rails 8.1.4.1; the 8.1.4.1 source adds that guard and raises the reported error. This source comparison strongly supports a Rails-upgrade compatibility regression in legacy model loading, but it is not an application runtime test. `docs/architecture/simulation/construction_system.md` exists at the repository root on this branch and labels `Structures::AccessPoint` legacy/replaced, with a pending migration/deletion checklist. Treat this as historical design reference, not current authority: the active wiki standards say `docs/architecture/` is retired reference material. The active wiki index exists at root `docs/wiki/README.md`; the task's earlier claim that the index itself was absent was incorrect. The nested `galaxy_game/README.md` is boilerplate, while the repository-root `README.md` links `docs/README.md`, not directly to `docs/wiki/README.md`. Record the documentation/linkage gap without creating or editing application documentation.

**Additional branch and wiki checks:** GitHub's compare endpoint reports `upgrade/rails-8.2` and `main` as diverged: the feature branch is 23 commits ahead and 221 commits behind `main`. Do not rebase, merge, switch branches, or infer that the branch is current with `main`; record this relationship as context when assessing source history. The active wiki index links `docs/wiki/infrastructure/worldhouse_engineering.md`. That page is labeled `DESIGN INTENT`; it says lava-tube openings/access points may be sealed or converted into controlled access points, but does not define an AccessPoint model mapping or a `conversion_status` state machine. No AccessPoint-specific entry was found in `docs/wiki/NEEDS_REVIEW.md`. Thus, the old `docs/architecture/simulation/construction_system.md` replacement checklist is useful historical evidence, but it is not a substitute for an owner-confirmed current design decision. The candidate `docs/wiki/infrastructure/worldhouse_engineering.md` path exists at repository root; `galaxy_game/docs/wiki/infrastructure/worldhouse_engineering.md` does not.

## Scope
**Read-only investigation and recommendation only. No implementation is authorized by this task.** Tracy makes the design choice.

The canonical dispatch bootstrap labels the recipient "Implementation Agent" and the generic Review Gate contains implementation-task language. For this task, those are template-level conventions overridden by this explicit scope: do not edit application code, schema, migrations, tests, factories, fixtures, seeds, operational data, or configuration; do not perform data rewrites; do not implement either architectural alternative. The investigation deliverable is one written report under `projects/galaxyGame/summaries/`. Repository inspection and read-only commands are permitted. The only authorized writes in `agent-tasks` are the canonical dispatch Step 0 lifecycle operations on this task file (including staging this exact file only if it is untracked), creation of the investigation report, and the task's own completion/handoff-field updates; no other task, project, or guidance files may be edited. Do not run tests or runtime experiments without separate human authorization. Generic implementation and test steps are N/A; the no-commit/no-push authorization boundary remains in force. Any commit may contain only the investigation report and the task file's own lifecycle move and completion/handoff-field updates; no application-repository files are eligible. A commit requires reviewer GO plus Tracy's explicit authorization.

## Prerequisites and Assignment
- **Prerequisites:** Read the GalaxyGame project README, `SESSION_GUIDANCE.md`, `rules/DECISIONS.md`, the project wiki index at repository-root `docs/wiki/README.md`, relevant linked wiki/design pages, this Rails compatibility phase README, and the linked compatibility review summary before investigating. If the wiki index or a candidate design page is absent from the actual branch, record that documentation gap and continue with available source evidence; do not create or edit documentation under this task's read-only scope. These sources provide context but do not replace direct evidence.
- **Creator:** Claude (recorded from Tracy's recollection; verify against the original drafting history if it becomes available).
- **Current task editor:** ChatGPT, explicitly delegated by Tracy because Claude is unavailable. This is a temporary editorial assignment; it does not change creator attribution.
- **Review independence:** The creator and anyone making substantive revisions are excluded from independently reviewing the affected draft revision. ChatGPT is acting as editor/coordinator, not as an independent reviewer. Substantive changes made during this delegated edit must be re-reviewed by independent reviewers under `rules/TASK_REVIEW.md` and the GalaxyGame sequence; metadata-only attribution changes do not require a new technical review.
- **Agent assignment:** Selected by Tracy at dispatch. The assigned investigator must have read-only access to the GalaxyGame application repository and Git history. If that access is unavailable, report the limitation; do not guess.
- **Relevant architecture documentation:** Consult any GalaxyGame wiki/design pages relevant to AccessPoint, access types, construction, and AI Manager. Do not create or modify architecture documentation. If no relevant documentation exists, record the gap.

## Files and Evidence to Inspect
The following are starting leads, not an exhaustive file list. Verify paths and line numbers against the authorized checkout.

| Source | Investigation purpose | Permission |
|---|---|---|
| `galaxy_game/app/models/structures/access_point.rb` | Legacy model enum declaration, complete mapping, attribute declarations, validations, callbacks, serialization, and its remaining consumers | Read only |
| `galaxy_game/app/models/celestial_bodies/features/access_point.rb`, `base_feature.rb`, `lava_tube.rb`, and `app/models/concerns/celestial_bodies/features/has_natural_openings.rb` | Current feature-model hierarchy, inherited persisted `status`, association class, and the distinction from legacy `Structures::AccessPoint` | Read only |
| `galaxy_game/app/services/ai_manager/production_manager.rb` | Identify the receiver, reachability, and semantics of the `where(conversion_status: 'uncovered')` call | Read only |
| `galaxy_game/app/services/manufacturing/construction/access_point_installation_service.rb` | Find initialization and writes; inspect the `installation_pending` enum value and `notes` attribute passed to `update`, and establish whether the service is actually invoked | Read only |
| `galaxy_game/app/services/manufacturing/construction/hangar_service.rb` | Check active and commented-out references | Read only |
| `galaxy_game/db/schema.rb` or `galaxy_game/db/structure.sql`, plus relevant migrations | Establish checked-in schema and migration history for `access_points` | Read only |
| Candidate documentation: repository-root `docs/architecture/simulation/construction_system.md` (historical/retired reference), `docs/wiki/README.md` (active index), `docs/wiki/infrastructure/worldhouse_engineering.md` (current design intent), and `docs/wiki/NEEDS_REVIEW.md` | Verify exact paths and status at the inspected branch HEAD. The active Worldhouse Engineering page discusses openings/access points but does not specify the model mapping or status lifecycle. The older architecture checklist is retired reference, not current authority. Do not create missing docs. | Read only |
| Specs, factories, fixtures, seeds, controllers, views, serializers, API/JSON consumers, jobs, rake tasks, and data files | Find all direct and indirect consumers across both AccessPoint models | Read only |
| Git history, including `git log -S conversion_status` and `git show 0e81666c:...` | Establish historical behavior and whether the referenced revision exists | Read only |

**Migration:** N/A. Do not create or run migrations.  
**Implementation files:** None. All application files are reference-only.

## Investigation Questions
1. What is the exact declaration path for `conversion_status` in the current model? Inspect the complete enum syntax and options, any `attribute :conversion_status, ...` declaration or other typed-attribute declaration, and any inherited superclass or included concern that may supply the attribute or enum behavior. Establish the complete enum mapping and verify every value, including whether names such as `sealed` are actually present. Is `conversion_status` conceptually distinct from the existing `access_type` column, or was it intended to map to that field? Distinguish verified application declarations from general Rails-version behavior; do not assume the same declaration behaves identically on Rails 7.0, 8.1, and 8.2.
2. What does the status represent in the domain? Is it durable state that must survive fresh `find`, `reload`, process restart, or serialization round-trip, or is it derivable from other persisted data? Support the answer with evidence.
3. What is the exact receiver class, table, and relation/collection type for each `where(conversion_status: ...)` call? In particular, trace the `tube.access_points` association to its declared `class_name`; do not assume it returns `Structures::AccessPoint`. Is the query reachable, including through the AI Manager call graph and eager loading? Identify uses of enum-generated class scopes as well as instance predicates.
4. Enumerate every direct `conversion_status` reference and enum-derived method/scope. Classify each as read, write, initialize, query, serialization/API exposure, validation/callback, or test/factory use; record path, line, and persistence requirement.
5. Identify writes and initialization paths, including `new`/`create`, parameter assignment/mass assignment, service mutation, `save`/`update!`, and bang methods. Could a virtual attribute appear to save successfully while losing its value on reload?
6. What behavior did the model have at historical revision `0e81666c`, if that revision exists? What is established about Rails 7.0 behavior, and what remains unverified? Inspect the application repository's `Gemfile.lock` history to establish which Rails versions were recorded and when. Do not switch branches. Historical source and Git-history inspection are allowed; runtime tests are not.
7. Was a database column or migration ever present, removed, planned, or referenced? State whether the column list comes from checked-in schema, migration history, or another source. Do not imply that checked-in schema proves every deployed environment.
8. What are the consequences of each representation for SQL querying, in-memory behavior, enum scopes, reloads, persistence, serialization, data defaults/backfill, API consumers, and compatibility with the Rails 8.2 target?
9. Is `Structures::AccessPoint` still an intended model, or is it legacy code being replaced by `CelestialBodies::Features::AccessPoint`? Establish the relationship between both models, their tables (`access_points` versus `adapted_features`), their associations, generators, consumers, and documented architecture. Determine whether the `production_manager.rb` query operates on the new feature model and whether the `conversion_status` enum on the legacy model is unrelated to that relation. If the legacy model is obsolete or the query targets a different model, explain how that changes the relevance and scope of the persisted-versus-non-persisted decision; do not silently redesign the task or choose a replacement architecture for Tracy.
10. For every write to `conversion_status`, compare the assigned value with the complete enum mapping. Specifically inspect `installation_pending` and any other call-site values, the additional `notes` assignment, the availability of those columns/attributes on the receiver model, and whether the service invocation is reachable. Distinguish an invalid enum value, an unknown attribute, a dead/unreached call path, and a persistence failure; do not assume they are the same defect.

## Architectural Decision Framework — Persisted vs Non-Persisted Status

The draft's initial reading identifies a `where(conversion_status: 'uncovered')` expression near line 309 in `production_manager.rb`. Treat both its receiver and reachability as unverified until inspected. If the receiver is an Active Record relation for AccessPoint records, the expression generates a database query and requires a corresponding database column. If it operates on another relation or collection, document the actual semantics instead.

Evaluate both alternatives against these criteria:
- **Domain semantics:** durable domain state, transient process state, or derivable from other persisted attributes.
- **Query requirements:** SQL filtering needs and use of enum-generated class scopes.
- **Lifecycle behavior:** expectations after `find`, `reload`, save/update, process restart, and serialization/deserialization.
- **Write behavior:** enum bang methods and `save`/`update!` behavior with a virtual attribute; whether a call can appear successful without durable storage.
- **Data/migration impact:** type, nullability, default, existing-row backfill, rollout, and rollback implications if persisted.
- **Consistency/exposure:** APIs, JSON, views, jobs, and other consumers; cross-environment consistency.
- **Compatibility:** Rails 8.1 behavior and expected validity for the Rails 8.2 target.
- **Operational risk:** implementation effort, data risk, query performance, and maintenance burden, grounded in application evidence.

**General Rails behavior to verify, not application-specific findings:** a non-persisted typed attribute may provide in-memory enum behavior without creating a database column; a relation-level SQL condition cannot query a nonexistent column; freshly loaded records do not recover a prior in-memory-only value; and enum scopes/bang methods may have persistence implications. Verify each relevant claim against the exact Rails/Active Record version in the branch's `Gemfile.lock`, using read-only official Rails documentation, Rails changelogs, and the corresponding Rails gem source. Do not present remembered framework behavior as version-verified. No runtime experiment or test is authorized by this task; if source/documentation cannot establish a behavior, label it unresolved. Include whether class loading/eager loading can trigger the reported enum error.

Do not assume an in-memory `.select` is equivalent to a database query; establish the actual collection and expected lifecycle semantics first.

A persisted column supports SQL filtering and durable state, but requires a justified type and data policy, including treatment of existing rows. Do not prescribe a default or migration without evidence about the domain meaning.

The report may identify that the status is derivable, unused, or part of a dead code path as an investigative finding. This is not a third implementation option and does not authorize cleanup. The task ends with a recommendation between the two requested representations, or an explicit conclusion that evidence is insufficient.

## Investigation Procedure
1. In both the `agent-tasks` repository and the GalaxyGame application repository, record `git rev-parse HEAD` and `git status --short` from each repository root. Identify which SHA belongs to which repository. Compare the application checkout with cited revisions; if different, do not switch branches or reset anything. Investigate only the authorized checkouts and record any pre-existing changes without modifying them.
2. Inspect the model and starting-lead files. Verify all paths, line references, enum values, and the `where` receiver rather than relying on draft descriptions.
3. Search the entire application repository for `conversion_status` and enum-generated method/scope names found in the model. State exact search commands and scope. Include application code, specs, factories, fixtures, seeds, JSON/data files, views, controllers, serializers, jobs, and rake tasks. For every hit, identify its owning class; distinguish `Structures::AccessPoint` from `CelestialBodies::Features::AccessPoint` and unrelated same-named references. The project JSON data root is `<galaxyGame>/data/json-data/` (outside `galaxy_game/`) and is gitignored; if it is within the relevant search scope, inspect it with ordinary read-only `rg`/`grep` rather than relying on `git grep`. Do not modify, stage, or force-add anything under `data/`. Git operations run on the host, and task-file Git operations must use the real `<agent-tasks>` path, not the `docs/new_agent/` symlink. Record each relevant match with path, line, owning class, usage classification, and persistence requirement. Also record any dynamic references you identify (including `send`, `public_send`, interpolated attribute names, and string keys in JSON/data files); state explicitly that text search/grep cannot rule out all dynamic references. Explain excluded generated/vendor/build paths.
4. Inspect checked-in schema and relevant migration history. State the schema source and distinguish checked-in schema evidence from live database state, which is outside this task.
5. Inspect relevant specs/factories, validations, callbacks, serialization methods, API/JSON consumers, historical model source, and `Gemfile.lock` history where available. Do not run tests or runtime checks.
6. Build a comparison matrix for both alternatives against the decision criteria. Tie each assessment to repository evidence, general framework behavior, or an explicitly unresolved question. Include a separate model/architecture applicability assessment for legacy `Structures::AccessPoint` versus `CelestialBodies::Features::AccessPoint`.
7. Make one evidence-based recommendation if supported. Otherwise explain exactly what is missing and leave the decision unresolved. Identify any separate implementation task that would follow Tracy's decision; do not create or dispatch it.

## Documentation
This task authorizes no wiki, README, architecture-documentation, or application-documentation edits. Consult `rules/DECISIONS.md` and attempt to locate the project wiki index and relevant architecture pages identified above. Verify their presence at the actual branch HEAD; if absent, record the gap and use only available source or clearly labeled historical/design documentation. Record missing, stale, or contradictory documentation as a follow-up recommendation in the investigation report; do not modify documentation as part of this task.

## Template adaptations
This read-only investigation adapts generic implementation-task material: implementation, migrations, test execution, runtime experiments, deployment, and application-file edits are not applicable and are explicitly prohibited or marked N/A below. The canonical dispatch interface remains verbatim apart from documented path substitutions. The task-specific report replaces a generic implementation synthesis report. The dispatch Step 0 lifecycle operations remain required and are the only permitted task-file lifecycle writes.

## Development and Review Path
N/A — this is a read-only investigation and recommendation. There is no implementation, deployment, or development path in this task. Any implementation must be proposed in a separate task after Tracy's decision and explicit authorization.

## Implementation Steps
No application implementation is authorized. First perform the canonical dispatch Step 0 lifecycle procedure exactly as written above; its task-file move/status update and report creation are the only permitted writes. Then follow the read-only Investigation Procedure. Do not edit application files, run tests, or perform runtime experiments.

## Deliverable
Create one Markdown investigation report in `projects/galaxyGame/summaries/` using the project naming convention. Include:
- Agent-tasks Step 0 evidence: source tracking/status inspection, any required `git add` of this task file only, `git mv`, post-move tracking/path verification, YAML status update, and the `find` result proving exactly one task-file copy exists. These are the only permitted task-file lifecycle writes; record any deviation or inability to perform them.
- Repository HEAD SHA and working-tree evidence.
- Schema source and relevant `access_points` schema/migration history.
- Complete reference inventory for `conversion_status` and enum-generated methods/scopes, with paths, lines, usage classification, and persistence requirements.
- Findings on initialization, writes, reads, SQL queries, reload/fresh-find behavior, bang methods, scopes, validations, callbacks, serialization/API exposure, specs, and factories.
- Explicit distinction between legacy `Structures::AccessPoint` and current `CelestialBodies::Features::AccessPoint`, including their tables, association receivers, intended lifecycle, and documented replacement status.
- Assessment of every assigned enum value and attribute in write paths (including `installation_pending` and `notes`), with call-path reachability and schema evidence.
- Criteria-based comparison matrix for persisted and non-persisted representations, with evidence and trade-offs.
- Historical Rails 7.0 behavior only to the extent established by available source/history evidence; label runtime-dependent claims unverified.
- Rails 8.1 implications and Rails 8.2 compatibility questions.
- Recommendation, or a clearly explained unresolved conclusion. If evidence shows the legacy model/status is unused, superseded, or derivable, state that finding, complete the comparison matrix, and return the architectural applicability/decision to Tracy rather than forcing a persisted-versus-non-persisted choice. This is not a third storage representation.
- Outstanding repository-owner/human decisions and separately scoped follow-up work.

End with the exact line `Decision (Tracy): pending`.

**This task ends at investigation and recommendation only.** Any implementation requires a separate task and explicit authorization. Do not change application code, schema, migrations, tests, factories, fixtures, seeds, data, or configuration.

## Acceptance Criteria
- [ ] HEAD SHA and working-tree state are recorded separately for both the `agent-tasks` and GalaxyGame application repositories; revision differences and any pre-existing changes are explained without switching branches.
- [ ] The dispatch Step 0 lifecycle evidence is recorded, including task-file tracking/staging if needed, `git mv`, post-move verification, status update, and the one-copy `find` result.
- [ ] Checked-in schema source and relevant migration history are identified; live database state is not implied.
- [ ] All relevant `conversion_status` references and enum-generated methods/scopes are inventoried with path, line, owning class, usage type, and persistence requirement; unrelated same-named references are excluded or labeled, dynamic references are recorded where identified, and search commands/scope limitations are stated.
- [ ] The `where` receiver class, table, relation/collection semantics, association declaration, and reachability (including relevant call graph/eager loading) are established; if they remain unresolved, the report explains whether the gap prevents an evidence-based recommendation and records the unresolved point when investigation can continue.
- [ ] The complete enum declaration path and mapping are established with evidence, or recorded as unresolved with the reason; every call-site value is checked against that mapping.
- [ ] The domain meaning and durability requirement for the status are established with evidence, or recorded as unresolved with the reason.
- [ ] Historical behavior at `0e81666c`, the Rails version history in `Gemfile.lock`, and any Rails 7.0/8.1/8.2 behavior claims are established from read-only source/history/documentation evidence, or recorded as unresolved with the reason.
- [ ] The legacy `Structures::AccessPoint` model is distinguished from `CelestialBodies::Features::AccessPoint`; their tables, associations, consumers, and documented replacement relationship are assessed.
- [ ] The existence and branch/revision provenance of the project wiki index and candidate architecture pages are verified; missing pages are recorded as documentation gaps without creating or editing them.
- [ ] Initialization, writes, reload/fresh-find behavior, bang methods, scopes, validations, callbacks, serialization/API exposure, specs, and factories are assessed or marked unresolved.
- [ ] Both alternatives are compared against the stated criteria with evidence-based trade-offs.
- [ ] The report makes one recommendation if supported, or explains why the decision remains unresolved.
- [ ] Application-specific evidence, general Rails behavior, and unverified assumptions are distinguished; Rails 8.2 implications are addressed.
- [ ] No application, schema, migration, test, factory, fixture, seed, data, or configuration changes are made.
- [ ] The report ends with `Decision (Tracy): pending`; Tracy retains the design decision.

## Stop / Escalation Conditions
Stop and report the exact blocker if:
- The authorized checkout is unclear or repository state makes read-only findings unreliable.
- Required evidence is unavailable without switching branches, modifying files, running tests, accessing a live database, or performing another unauthorized action.
- The `where` receiver or relevant execution path cannot be established from source inspection **and** that gap prevents any evidence-based recommendation. If the receiver or execution path remains unresolved but the investigation can still support a bounded recommendation, record it as unresolved, explain the limitation, and continue.
- A broader architectural issue materially changes this task's scope.

Do not stop merely because a design decision is needed; making a recommendation is the intended deliverable. Record unresolved questions and request human guidance where appropriate.

## Commit Instructions
No application-repository changes are permitted. The only permitted writes during task execution are the canonical dispatch Step 0 lifecycle operations on this task file (including `git add` of this exact file only if it is untracked), creation of the investigation report in `projects/galaxyGame/summaries/`, and task-file completion/handoff-field updates. The only files eligible for a future commit are that investigation report and this task file solely for its own lifecycle move and completion/handoff-field updates. No other agent-tasks files and no GalaxyGame application code, schema, migration, test, data, or configuration files may be modified or committed. Do not commit or push without reviewer GO and Tracy's explicit authorization for the specific operation. Host Git only; stage that exact report path only, never `git add .`. No new branches or pull requests.

## Dependencies
**Blocked by**: none. This read-only investigation does not depend on completion of the separate Atmosphere Dust repair.
**Blocks**: a separately scoped implementation task, only after Tracy makes the design decision and explicitly authorizes that follow-up.
**Related tasks**: The Atmosphere Dust repair (Task 3) is closed; its task file is in `tasks/completed/2026-12/` and its follow-ups are in NEEDS_REVIEW. Do not edit, stage, commit, or interfere with its files. Keep this task read-only.

## Workstream / Phase Context
**Phase folder**: `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/`
**Phase README**: `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/README.md`
**Feature branch**: `upgrade/rails-8.2` (existing)
**Base/integration branch**: `main`

---

## Progress / Resume

*Updated by the session whenever it stops before the task is finished (SESSION_CLOSEOUT.md section 2a).*

- **Done so far:**
- **Next step:**
- **Last verified fact (with command):**
- **Local-only commits (`git log --oneline origin/main..HEAD`):**
- **Owning session / window label:**

---

## Investigation Completion Report
*Filled in by the investigating agent. Implementation and test-result fields are not applicable to this read-only task.*

**Completed by**: [agent name]
**Completion date**: YYYY-MM-DD
**Report path**: `projects/galaxyGame/summaries/[report filename].md`
**Repository revision inspected**: [full HEAD SHA]
**Working-tree state**: [clean / pre-existing changes observed; describe without modifying]
**Evidence basis:** [direct source/Git inspection / supplied evidence / general framework documentation] — [brief source note]

### Questions resolved
- [question] — [finding and evidence]

### Unresolved questions and limitations
- [question] — [why unresolved and what evidence/authorization is needed]

### Recommendation
- [persisted / non-persisted / no longer applicable because the legacy model/status is superseded, unused, or derivable / insufficient evidence] — [brief rationale; if no longer applicable, complete the matrix and return the architectural applicability decision to Tracy]

### Follow-up task needed
[Describe a separately scoped implementation task if Tracy chooses an option. Do not create or dispatch it.]

### Change-scope confirmation
No application, schema, migration, test, factory, fixture, seed, data, or configuration files were changed. No tests or runtime checks were run.

Decision (Tracy): pending

## Handoff Summary
*Filled in at end of session — one scannable line for next agent*

HANDOFF SUMMARY: [files updated] | [structural changes] | [next action needed]
