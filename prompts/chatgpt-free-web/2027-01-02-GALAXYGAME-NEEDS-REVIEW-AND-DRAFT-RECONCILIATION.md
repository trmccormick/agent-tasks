# GalaxyGame — Continue NEEDS_REVIEW and Draft Reconciliation

## Startup

This is a continuation of the ongoing GalaxyGame coordination cleanup. It is not a new implementation or dispatch session. Re-verify the current state rather than assuming the recorded snapshot is still current.

### Repository locations and branch rule

- Coordination repository: `~/Documents/git/agent-tasks`
- GalaxyGame application repository: `~/Documents/git/galaxyGame`
- The `agent-tasks` repository is main-only. Only `main` is permitted. Before every write, verify that the coordination checkout is on `main`. Do not create, check out, use, push, merge, or force-update any other branch. If the checkout is not on `main`, stop and report it; do not switch branches or write to the other branch.
- The GalaxyGame application repository has its own branch lifecycle; follow the task-specific rules and project guidance there. Do not confuse its branch policy with the main-only rule for `agent-tasks`.

### Read before continuing

1. `agent-tasks/rules/GUARDRAILS.md`
2. `agent-tasks/rules/WIKI.md`
3. `agent-tasks/workflows/task-review/README.md` and `REVIEW_WORKFLOW.md` for the recommended cross-project review process
4. `agent-tasks/projects/agent-tasks/README.md` for the mandatory main-only repository rule
5. `agent-tasks/projects/galaxyGame/README.md`
6. `agent-tasks/projects/galaxyGame/SESSION_GUIDANCE.md`
7. `agent-tasks/projects/galaxyGame/workflows/REVIEW_QUEUE_CLEANUP_AND_DRAFT_CONSOLIDATION.md` and its `workflows/README.md` index
8. `agent-tasks/projects/galaxyGame/status.md`
9. `agent-tasks/projects/galaxyGame/NEEDS_REVIEW.md` and relevant context/deferred/resolved/review-history archives
10. `agent-tasks/projects/galaxyGame/tasks/backlog/drafts/project-tracking/README.md` and the task it indexes
11. Only the canonical workstream READMEs and draft tasks needed for the next queue item

Do not depend on a dated handoff from the improper branch. The current status snapshot and canonical workflow/draft records are the continuity sources.

## Objective

Continue the recurring GalaxyGame cleanup and reconciliation across the active `NEEDS_REVIEW.md` queue, existing tasks in Review, canonical drafts, workstream READMEs, wiki, and current status. Process outstanding `NEEDS_REVIEW` entries oldest-first and existing Review tasks oldest-first. Every reviewed item should receive one durable disposition so it does not need to be reopened without new evidence or owner direction.

Do not restart broad research already captured in existing drafts. Do not treat the current wiki or previous summaries as the complete game vision; the owner's design intent continues to evolve.

## Required workflow

1. Verify the coordination repository is on `main`, record its HEAD and working-tree state, and stop if it is not. Verify GalaxyGame checkout/branch/HEAD and the availability of any local evidence separately.
2. Read the recurring cleanup workflow and follow its sequence. The current active queue and archive counts are a starting snapshot; re-count and verify before relying on them.
3. Start with the oldest outstanding active `NEEDS_REVIEW` item. Then process existing Review tasks oldest-first. Keep related drafts and workstream READMEs in view to avoid duplicate work.
4. For each item, read its complete current text and relevant history. Separate owner-confirmed intent, verified implementation behavior, historical claims, proposals, assumptions, and unresolved owner decisions.
5. Consult the active GalaxyGame wiki for current owner-confirmed design intent. Consult the frozen GalaxyGame `/docs` documentation as historical/reference evidence where useful; do not treat frozen docs as current intent without confirmation.
6. Inspect current source/data evidence only where access is available and the work is read-only. Record exact repository, branch, commit, path, and provenance. Do not infer that ignored/untracked local JSON is absent because it is missing from the remote tracked tree.
7. Search existing active, backlog, completed, deprecated, and archived tasks plus workstream READMEs before creating or refining a draft.
8. Give each item one clear disposition: move durable knowledge to the wiki; reuse/refine an existing draft; create a small focused draft; retain a specific owner decision or independent-review gate; defer with a revisit condition; resolve with evidence; supersede an obsolete/drifted task; or retain a precise evidence/access blocker.
9. Preserve complete source entries when archiving. A consolidated active summary is a new item, not a rewrite of the historical entries; link the relevant drafts and keep source text intact in the context archive.
10. Update each affected workstream README with purpose, included drafts, dependencies, blockers, and recommended sequence. Recommendations are not authorization.

## Current queue context

- The latest reconciled snapshot has 22 active `NEEDS_REVIEW` entries. Re-verify the current file before relying on the count.
- Historical context, deferred, resolved, and Demonstrator Rake review-round details are preserved in separate archive files. Do not reopen archived items unless new evidence, a dependency change, or owner direction justifies it.
- The two 2026-12-31 entries about local-subagent model selection and Sol JSON source selection were absent from the earlier branch snapshot and remain active until independently dispositioned.
- The historical Full-suite four-failure entry is resolved in the resolved archive. The latest recorded owner-reported result is 5,099 examples, 0 failures, 56 pending on `develop` before docs-only commit `55676d53`; no new test run is implied.
- LTR-100 remains deferred pending both local files: `ltr_100_logistics_robot_mk1_bp.json` and `ltr_100_logistics_robot_mk1_data.json`. Revisit only if both are actually available or the owner reactivates it. Do not make it the first active review item merely because it appeared in an older handoff.

## Boundaries

- Coordination Markdown only: queue, status, archives, wiki where explicitly appropriate, drafts, and workstream READMEs.
- Do not edit GalaxyGame application code, specs, JSON/data, blueprints, operational data, assets, or runtime data. Files supplied for audit are evidence only; do not modify source asset files.
- Do not run RSpec, Rake, seeds, migrations, database commands, live providers, mission simulations, or other stateful commands.
- Do not promote, activate, dispatch, or implement any task. Creating/refining drafts, reviewing records, and updating tracking files are planning activities only.
- Do not merge branches or alter repository refs. In `agent-tasks`, do not use any branch other than `main`.
- Preserve the distinction between authored mission scenarios, observed run outcomes, AI Manager training data, and owner-approved implementation scope. Mission definitions are options, not commitments to execute every expansion.
- Preserve the distinction between foundational Luna/L1/Earth priorities and optional later expansion scenarios.
- Do not create a new prompt or handoff during this session. At actual end-of-day closeout, create one concise dated handoff and one next-session prompt under `projects/galaxyGame/handoffs/chatgpt-free-web/` and `prompts/chatgpt-free-web/`, respectively. Verify both files after creation.

## Session output

At the end of each work period, report:

1. Which active queue item or Review task was processed, with its exact canonical path.
2. The evidence inspected and its repository/branch/commit boundary.
3. The durable disposition and any wiki/draft/README changes made directly on `main`.
4. Any remaining owner decision, independent review, local-data dependency, or source-verification blocker.
5. The next oldest outstanding item and why it is next.
6. Explicit confirmation that no source assets, code, tests, task promotion, dispatch, or implementation were changed/run.

Stop when the next action requires owner intent, unavailable local evidence, implementation authorization, or an out-of-scope operation. Do not infer permission from a draft, a reviewer GO, or agreement to continue planning.
