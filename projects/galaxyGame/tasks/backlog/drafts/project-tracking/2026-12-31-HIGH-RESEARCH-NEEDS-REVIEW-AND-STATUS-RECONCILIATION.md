---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: HIGH
type: research
system_domain: PROJECT_GOVERNANCE
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2027-01-01
---

# Reconcile GalaxyGame review and status tracking

**Status:** Draft — planning/review preparation only. Not approved for promotion or dispatch.

## Objective

Restore the intended roles of `projects/galaxyGame/NEEDS_REVIEW.md` and `projects/galaxyGame/status.md` by reviewing their contents against existing task drafts, completed/deprecated records, current wiki intent, and current application source.

This is not a formatting-only cleanup. Every candidate item must receive an evidence-based disposition so unresolved owner questions remain visible, actionable work is represented by one canonical draft, completed or superseded material leaves the active queue, and the current status reflects the actual repository state.

## Current evidence baseline

- `agent-tasks` main at this refresh checkpoint: `c7965e47ef4c26496ea498c824039493c5a4060f` (the revision immediately before the subsequent status-snapshot commit).
- GalaxyGame `develop`: `84fe0c82628d963430d810aa1b077e792cdc25dd`.
- GalaxyGame `main`: `7e77dbaf54fc9eadf0f65fa96d81d91d882cde60`.
- The reconciled `NEEDS_REVIEW.md` on main contains 22 active entries. The 80 original main entries have traceable dispositions; refreshed entries carry forward useful findings, decisions, links, evidence, and provenance without requiring verbatim copies of stale wording.
- Current archives contain 37 context entries, 35 deferred entries, 7 resolved entries, and 4 Demonstrator Rake review-history entries. Existing context archives retain historical material where it adds value; new refreshed queue entries do not create a separate copy solely to preserve old wording.
- `status.md` is maintained as a current snapshot; the previous 1,374-line file is preserved at `status_archive/2027-01-01-status-md-before-snapshot.md`.
- No local checkout, ignored runtime data, test execution, Rake execution, or live provider call was used for this pass.

## Required review method

For each existing NEEDS_REVIEW entry:

1. Identify the exact issue and separate verified facts, reported facts, assumptions, owner intent, and unresolved questions.
2. Find its canonical wiki page and inspect the relevant current source when the item concerns implementation or runtime behavior.
3. Search the task tree for existing drafts, current/backlog tasks, completed tasks, deprecated tasks, and review/archive records.
4. Assign exactly one current disposition:
   - **OPEN — owner decision:** retain a short question with the decision required and links to its context.
   - **OPEN — review needed:** retain only if a specific reviewer/action is outstanding.
   - **DRAFT EXISTS:** point to the canonical draft; remove duplicated prose from NEEDS_REVIEW.
   - **DEFERRED / NOT AWAITING REVIEW:** remove from the active queue; retain in the appropriate workstream README or historical record.
   - **RESOLVED / SUPERSEDED:** move the complete entry unchanged to the dated resolved archive, where the existing status is already resolved or the resolution is independently evidenced.
   - **UNVERIFIED:** keep only the narrow evidence gap; do not claim resolution or create speculative fixes.
5. Do not close an item because a task file exists, a review disposition is GO, or code appears changed. Check the exact lifecycle state and evidence.
6. Do not create duplicate tasks. If no suitable draft exists and an actionable bounded assignment is justified, prepare a new task in drafts and link it.
7. Preserve all unresolved owner choices. Never turn a proposal, draft JSON, or source-level suspicion into approved design.

## First-pass findings and plan

### A. Current EngineV2 state

Current `develop` source still has a plan/execution shape mismatch: `plan_tasks` stores phase metadata hashes (`phase_name`, `location`, `objectives`), while `execute_tasks` treats each value as an executable task and dereferences `task["metadata"]["name"]`. The public `settle` method calls both consecutively. The current method also lacks a defined aggregate outcome.

The unknown-effect correction is separately recorded as completed in `tasks/completed/2026-12/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md`. The current approved-backlog task `2026-12-29-HIGH-FEATURE-ENGINE-V2-RUN-NEXT-TASK-OUTCOMES.md` addresses the next-task result contract; it does not by itself reconcile profile/mission-plan/phase/task loading or make phase metadata executable.

**Disposition:** Keep the loader/plan-shape question open in the existing EngineV2 NEEDS_REVIEW entry. Preserve the next-task outcome task as approved backlog; do not dispatch it or infer that it fixes the loader mismatch.

### B. Optional game-data generation

A completed December 31 read-only audit is available at `summaries/2026-12-31-GAMEDATA-GENERATOR-CURRENT-STATE-AUDIT.md`, with the related completed domain/use-case report at `summaries/2026-12-31-POTENTIAL-GAME-DATA-GENERATION-DOMAINS.md`. Draft 01 has been reconciled to package the completed audit for independent review; the earlier note that it still read as though the audit were pending is stale.

A 2027-01-01 source cross-check against GalaxyGame `develop` at `84fe0c82628d963430d810aa1b077e792cdc25dd` confirms that `Generators::GameDataGenerator` constructs Ollama during initialization and that `extract_json` can return a parsed Ruby object while `save_content` and `generate_item` treat the value as JSON text. This is a source-level inconsistency, not a runtime-reproduced failure; the existing spec stubs JSON text and does not exercise the real response path. `AIManager::Manager` constructs the generator and passes it to `LlmPlannerService` for initial construction, but no production Manager constructor or tick caller was found in the current tracked-source search. Do not infer that ordinary game startup requires Ollama. The top-level `MaterialGeneratorService` and `Generators::MaterialGeneratorService` have distinct lookup/merge and generation/migration responsibilities.

**Disposition:** Keep the refreshed NEEDS_REVIEW item open only for independent review of the completed audit/Draft 01 and the resulting owner disposition on Drafts 02–04. Do not repeat the full audit, run the protected/flaky generator spec or a live provider, create a speculative bug-fix task, or start later research automatically. No implementation, promotion, or dispatch is authorized.
### C. December 29 four-failure report

The reported `develop` run at `b383b4ad` recorded four failures. Current source inspection confirms a nil-sensitive `satellite_data.deep_merge` path in `Manufacturing::CraftFactory`, and `Blueprint#materials` resolves JSON using the blueprint name. The referenced runtime data files were not available in the GitHub tree, and the current branch head differs from the reported test revision. The two material-request specs also require exact model/service and fixture tracing before attributing the count mismatch.

**Disposition:** Keep the entry unverified pending a fresh targeted reproduction on the exact current checkout and access to the intended local data. Do not convert the old report into a confirmed current failure list.

### D. Status snapshot

Replace the current `status.md` body with a concise snapshot containing:
- current GalaxyGame branch/revision evidence and the limits of remote-only inspection;
- completed work that is actually recorded under completed;
- approved backlog tasks that are not yet active/dispatched;
- highest-priority active review blockers and links to canonical drafts;
- latest known test results with branch, commit, and explicit freshness/verification labels;
- unresolved owner decisions and the date of the next status refresh.

The existing 1,374-line status history is preserved intact at `status_archive/2027-01-01-status-md-before-snapshot.md`. Future session details belong in dated handoffs or summaries; update the snapshot rather than appending another session log.

### E. NEEDS_REVIEW active queue

Keep only current, actionable questions and review blockers. Resolved entries are moved intact to `archive/NEEDS_REVIEW_RESOLVED_2026-12.md`. Deferred or not-awaiting-review items must not remain as OPEN merely because their original discussion is unresolved. Existing drafts and workstream READMEs become the canonical tracking location for scoped work.

## Reconciliation checkpoint — 2027-01-01

The original reconciliation was prepared on the improper planning branch and has not been merged. The branch's queue file has 21 active entries (16 dated and 5 undated); its archive files contain 36 context entries, 35 deferred entries, 6 resolved entries, and 4 Demonstrator Rake review-history entries. One active branch entry is the historical Full-suite failure already resolved on main. Treat branch files as proposed dispositions, not as an authoritative replacement.

Current main's pre-reconciliation queue contained 80 actual entries. Two entries added on 2026-12-31 (local subagent model selection and Sol JSON source selection) were absent from the branch and remain active. The four Demonstrator Rake review-round entries were moved together into the review-history archive using their complete current-main text.

The branch's category mapping was used as a guide while preserving complete current-main entry text. The historical Full-suite failure remains in the resolved archive; the stale duplicate on the branch active list was not carried forward. The Admin Celestial Body View entry was moved to the resolved archive with its evidence-backed superseded status.

Shared task-review workflow documentation and the GalaxyGame review-queue cleanup workflow have now been recreated directly on main. Twelve focused research drafts and their workstream READMEs have also been re-created directly on main after checking for exact-path duplicates. Their presence remains draft-only; no task has been promoted or dispatched.

The improper branch was 237 commits ahead and 240 behind current main at the 2027-01-01 queue/status reconciliation checkpoint. It must not be merged wholesale. The shared workflow documents, GalaxyGame cleanup workflow, 12 focused research drafts, workstream indexes, queue, archives, status snapshot, and existing session-prompt draft have now been reconciled directly onto main. The old branch status archive was superseded by the new archive of current main. The branch-only 2027-01-01 handoff was intentionally not transferred because the owner directed that no new handoff be created before actual EOD closeout. Remaining work is the normal oldest-first review of existing Review tasks and draft reviews, a final reference/content audit, and removal of the improper branch. The available GitHub actions do not expose branch deletion.

No GalaxyGame application code, specs, JSON, blueprints, operational data, assets, or wiki pages were changed. No tests, Rake tasks, migrations, databases, or live providers were run. No task was promoted, dispatched, or merged.

## Remaining work and handoff

1. Continue the normal independent draft-review sequence for the new and reconciled research drafts. Substantive revisions require re-review.
2. After an independent GO, use a separate Git-aware project validation pass against the exact GalaxyGame checkout, current wiki, tests, and actual local data. The validator reports findings; it does not implement or promote.
3. Keep owner decisions explicit and separate from technical research, especially HLT flight profile, Luna P1/P2 printer/power placement, RS-100 liner data, and any remaining market/inventory implementation policy.
4. Obtain or inspect the actual owner-local HLT, satellite, RS-100, TerraSim/StarSim seed, and mission-plan data where the tracked GitHub tree is insufficient. Do not infer that ignored/untracked files are absent.
5. Recheck Dependabot alerts only through an authorized GitHub security view. The reported count is historical until reverified.
6. Do not present the historical 4-failure suite report as current. The latest owner-reported result is 5,099 examples, 0 failures, 56 pending on develop before docs-only commit 55676d53; it was not rerun in this planning pass. Any new test run must follow the owner's execution authorization.
7. Maintain `NEEDS_REVIEW.md` as a short active queue and `status.md` as a replaceable current snapshot. Move new history into dated records/archives instead of appending it to either file.

## Boundaries

- This task changes planning/tracking Markdown only.
- No GalaxyGame application code, specs, JSON, blueprints, operational data, assets, or wiki design decisions.
- No RSpec, Rake, database, or live LLM execution.
- No task promotion, activation, dispatch, branch integration, or merge.
- No claim that a reported test failure is current without fresh evidence.
- All task drafts remain drafts until the normal review, human final approval, and promotion process is complete.

## Acceptance criteria

- [ ] Every NEEDS_REVIEW entry has an explicit evidence-backed disposition.
- [ ] NEEDS_REVIEW contains only active decisions and review blockers, not resolved history or deferred work.
- [ ] Every retained question points to its canonical task, wiki page, code evidence, or exact owner decision.
- [ ] Existing drafts are reused and duplicates are avoided.
- [ ] status.md is a current snapshot and no longer contains session-log history.
- [ ] The previous status history and resolved NEEDS_REVIEW entries are preserved in the appropriate archives.
- [ ] The snapshot distinguishes current source inspection from historical/reported test results.
- [ ] No task is promoted or dispatched.

## Review handoff

This draft itself requires the normal independent draft review. It does not authorize execution of the full reconciliation plan or any downstream task.
