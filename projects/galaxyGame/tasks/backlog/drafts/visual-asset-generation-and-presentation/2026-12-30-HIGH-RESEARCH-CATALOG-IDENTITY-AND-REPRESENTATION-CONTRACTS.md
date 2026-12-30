---
status: draft
resume: false
creator: "ChatGPT"
priority: HIGH
type: research
system_domain: OTHER
mvp_alignment: SPEC_HEALTH
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**Path convention:** `<agent-tasks>` is the literal shorthand for `~/Documents/git/agent-tasks` on all three MacBooks. Do not substitute a username-specific absolute path or replace the tilde with `/Users/...`. Verify the checkout exists before dispatch; if absent, stop and report the exact expected path. Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, make only those bracketed task/project substitutions. Change nothing else.

```
You are **Research Agent**.

Project: Galaxy Game
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-HIGH-RESEARCH-CATALOG-IDENTITY-AND-REPRESENTATION-CONTRACTS.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-HIGH-RESEARCH-CATALOG-IDENTITY-AND-REPRESENTATION-CONTRACTS.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-HIGH-RESEARCH-CATALOG-IDENTITY-AND-REPRESENTATION-CONTRACTS.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-HIGH-RESEARCH-CATALOG-IDENTITY-AND-REPRESENTATION-CONTRACTS.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-HIGH-RESEARCH-CATALOG-IDENTITY-AND-REPRESENTATION-CONTRACTS.md \
              projects/galaxyGame/tasks/active/2026-12-30-HIGH-RESEARCH-CATALOG-IDENTITY-AND-REPRESENTATION-CONTRACTS.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-30-HIGH-RESEARCH-CATALOG-IDENTITY-AND-REPRESENTATION-CONTRACTS.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-HIGH-RESEARCH-CATALOG-IDENTITY-AND-REPRESENTATION-CONTRACTS.md && test -f projects/galaxyGame/tasks/active/2026-12-30-HIGH-RESEARCH-CATALOG-IDENTITY-AND-REPRESENTATION-CONTRACTS.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-30-HIGH-RESEARCH-CATALOG-IDENTITY-AND-REPRESENTATION-CONTRACTS.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts/visual-asset-generation-and-presentation is not current, read that folder's README.md and follow its dispatch/deployment sequence.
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

This task is a draft, not approved for dispatch. It requires independent draft review, Git-aware project validation, human final review, and the authorized final readiness check before promotion. Promotion does not dispatch research or implementation.

## 📝 HUMAN DRAFT REVIEW CHECKLIST

- [ ] Research scope is bounded and does not duplicate the separate catalog-image-containment A/B/C tasks.
- [ ] Acceptance criteria distinguish existing behavior from proposed contracts.
- [ ] Current project wiki and source-evidence boundaries are explicit.
- [ ] Predecessor task dispositions preserve all unresolved findings.
- [ ] No implementation or HTTP-probing authority is implied.

## 🔴 CRITICAL TASK READINESS CHECKLIST

- [ ] Dispatch interface paths and lifecycle instructions verified.
- [ ] Research phases and mandatory stop conditions are actionable.
- [ ] Required report contents and evidence boundaries are complete.
- [ ] All linked predecessor records and the active wiki page are verified.
- [ ] Dependencies and later implementation gates are accurately stated.
- [ ] Task remains research-only and deferred until owner prioritization.

## Agent Assignment

**Assigned To:** Human-selected research agent with direct access to the current GalaxyGame checkout.
**Why This Agent:** Requires current source, test, wiki, and data-path inspection; repository access must be confirmed at dispatch.
**Supervision Level:** Watched carefully.

## Prerequisites

1. Read `rules/GUARDRAILS.md`, `rules/WIKI.md`, `rules/TASK_REVIEW.md`, GalaxyGame `README.md`, and `SESSION_GUIDANCE.md` if present.
2. Read `docs/wiki/README.md` and `docs/wiki/ui/06_catalog_blueprint_and_visual_assets.md`.
3. Read the workstream README and this task.
4. Confirm the exact application repository branch/commit and working-tree state before making source claims.

## Architecture Gotchas

- **Do not conflate blueprint_id and asset_id.** They are distinct identities under B2; no mapping may be inferred from names, paths, or one RH-400 example.
- **Do not treat AssetRegistry source placement as proof of production behavior.** Verify route/environment call paths and distinguish static discrepancy from runtime evidence.
- **Do not add runtime discovery or docs dependencies.** Preserve B1/B2 boundaries unless the owner explicitly changes them.
- **Do not select the first catalog_render candidate.** A primary-selection rule must be explicit and deterministic.
- **Do not fold image-serving security into this task.** The current A/B/C drafts remain separate.
- **Do not treat C4's task label as proof of I-beam detail-view integration.** Reconcile the conflicting task/report history and inspect the current controller/view path.

## Research execution boundary

This task authorizes read-only inspection and a synthesis report only. Targeted test execution is permitted only when the current project guidance and environment support it; record exact commands and results. No application, wiki, asset, data, route, controller, registry, or configuration changes are authorized.

---
## Objective

Consolidate the deferred Catalog/Blueprint asset-identity and presentation blockers into one current, evidence-backed architecture research result. Establish what is actually implemented, identify the contracts that are missing, and produce a phased recommendation for owner decisions and later bounded implementation tasks.

This task is read-only research and contract planning. It does not implement identity mapping, alter AssetRegistry, change catalog rendering, or authorize security probing.

## Context

The completed B1/B2/C1/C2/C3 work establishes the intended visual-asset and Catalog presentation boundaries. The remaining records D1, D2, the October 16 identity research, and the October 13 index-image resolution task describe overlapping prerequisites but use obsolete dispatch paths and fragmented review histories.

The active GalaxyGame wiki already records the durable direction and the 2026-12-11 static source findings. Treat those findings as starting evidence only; re-check current source, tests, and data at the named branch/commit before relying on them. Relevant wiki page: `docs/wiki/ui/06_catalog_blueprint_and_visual_assets.md`.

## Research phases

### Phase 1 — Reconfirm the AssetRegistry runtime boundary (D1)

- Trace the actual call paths from catalog routes/controllers through CatalogService and AssetRegistry.
- Determine which environments/routes can invoke AssetRegistry and whether runtime resolution reads docs/ or performs filesystem discovery.
- Compare current behavior with the B1 development-time-only boundary.
- Inspect the focused AssetRegistry and Catalog specs; run only targeted specs if the task environment and project guidance permit.
- Separate static source discrepancy from reproduced runtime behavior. Do not silently repair it.

### Phase 2 — Establish blueprint-to-asset identity contract

- Identify the authoritative blueprint identity source and enumerate relevant catalog identities.
- Trace current AssetRegistry entries and any exact mapping structures.
- Determine whether a deterministic general mapping exists between `blueprint_id` and canonical `asset_id`.
- If absent, propose owner, storage, cardinality/uniqueness, lifecycle, missing, and ambiguous mapping behavior.
- Do not infer identity from filenames, string normalization, fuzzy matching, first-match selection, or an RH-400-only exception.

### Phase 3 — Resolve runtime metadata and primary representation prerequisites

- Determine whether a runtime-accessible, pre-resolved representation source exists within the approved B2 boundary.
- Establish how a catalog request obtains the required metadata without runtime discovery, docs mounts, or generation/orchestration work.
- Inspect the `catalog_render` representation shape and determine whether an authoritative primary-candidate selection rule exists.
- If runtime metadata or primary selection is not established, record the exact missing decision/contract; do not invent either.

### Phase 4 — Reconcile index and detail-view consequences

- Reconcile the October 13 index-image task's four blockers: identity, runtime metadata, primary render selection, and safe serving.
- Reconcile the D2/I-beam issue and C4 history collision. Verify whether the I-beam Component case reaches the current controller and detail view through the generic path.
- Preserve B2's rule: Components use Blueprint + Visual only, without Operational Data; Units/Structures/Vehicles may also use Operational Data.
- Recommend separate bounded implementation tasks only after the prerequisite contracts and owner decisions are clear.

### Phase 5 — Coordinate, but do not absorb, image-serving security work

- Treat the current catalog-image-containment A/B/C drafts as a separate security sequence.
- Identify their dependency relationship to index/detail presentation, but do not duplicate their scopes, perform HTTP requests, or change their task files in this research task.
- Do not claim safe serving is resolved until the approved A/B/C work has actual implementation and verification evidence.

## Required deliverable

Save one concise synthesis report under `projects/galaxyGame/summaries/` containing:

1. Repository, branch/commit, and working-tree/evidence boundary inspected.
2. Current source call graph and environment boundary for AssetRegistry.
3. Identity source, candidate mappings, determinism assessment, and proposed contract if needed.
4. Runtime metadata source and primary `catalog_render` selection evidence or explicit gaps.
5. I-beam Component controller/view path and C4 history reconciliation.
6. Relationship to catalog image-serving A/B/C drafts.
7. A phased dependency/action plan, with owner decisions separated from future implementation tasks.
8. Exact targeted test commands/results if any were run; otherwise state why not run.
9. A disposition for each predecessor task and each material finding.

## Constraints

- Read-only application-repository research. Do not modify application code, tests, routes, controllers, registry data, blueprints, operational data, image assets, Docker configuration, or wiki files.
- Do not run image-generation tools or scripts.
- Do not make HTTP requests to catalog image routes or test authentication.
- Do not implement, approve, or infer a mapping contract.
- Do not change the separate A/B/C containment drafts.
- If evidence is unavailable or source conflicts with wiki, record the gap and stop that phase rather than guessing.

## Acceptance criteria

- [ ] Current AssetRegistry call path and runtime boundary are evidenced, not inferred.
- [ ] Existing blueprint-to-asset identity behavior is distinguished from any proposed contract.
- [ ] Runtime metadata and primary representation selection are each explicitly resolved or recorded as blockers.
- [ ] I-beam detail-view behavior and C4 history ambiguity are reconciled from current source/evidence.
- [ ] Index-image dependencies are mapped without redoing the prior Phase 1 research.
- [ ] A/B/C security tasks remain separate and are linked as prerequisites where appropriate.
- [ ] A phased action plan identifies owner decisions, implementation prerequisites, and later bounded tasks.
- [ ] No application, asset, data, configuration, or wiki files are changed.

## Dependencies

- None for read-only research.
- The workstream remains deferred behind owner-selected Rake execution and JSON/data-contract work.
- Future index/detail implementation depends on approved identity, runtime metadata, primary representation selection, and safe-serving contracts.

## Predecessor records consolidated by this task

- D1 — `2026-08-31-HIGH-DOCUMENTATION-ASSET-UI-D1-verify-asset-registry-mapping.md`
- D2 — `2026-08-31-HIGH-DOCUMENTATION-ASSET-UI-D2-verify-catalog-ui.md`
- Identity research — `2026-10-16-HIGH-ARCHITECTURE-CATALOG-BLUEPRINT-ASSET-IDENTITY.md`
- Catalog index image resolution — `2026-10-13-HIGH-BUGFIX-CATALOG-INDEX-IMAGE-RESOLUTION.md`

These records are historical evidence only after this consolidation. Their open questions and evidence must be carried into the synthesis report; they must not be dispatched or independently re-reviewed.

## Handoff

Stop after saving the synthesis report. Present the report path and a concise list of owner decisions needed. Do not implement follow-on tasks or promote/dispatch any implementation work.
