---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: HIGH
type: research
system_domain: PROJECT_GOVERNANCE
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-31
---

# Reconcile GalaxyGame review and status tracking

**Status:** Draft — planning/review preparation only. Not approved for promotion or dispatch.

## Objective

Restore the intended roles of `projects/galaxyGame/NEEDS_REVIEW.md` and `projects/galaxyGame/status.md` by reviewing their contents against existing task drafts, completed/deprecated records, current wiki intent, and current application source.

This is not a formatting-only cleanup. Every candidate item must receive an evidence-based disposition so unresolved owner questions remain visible, actionable work is represented by one canonical draft, completed or superseded material leaves the active queue, and the current status reflects the actual repository state.

## Current evidence baseline

- `agent-tasks` main at the 2027-01-01 reconciliation checkpoint: `7c934c3438bcf33c6d9d0088279bb821ce059d09`.
- GalaxyGame `develop`: `a1e08b5ffc19f270f052de455bfda414f32fd306`.
- GalaxyGame `main`: `8f3ee8028249e55b5e61d9daf45f85275d043495`.
- Current `NEEDS_REVIEW.md` on main contains 79 dated entries.
- Current `status.md` on main is 1,374 lines and retains extensive historical session detail; it is not yet a concise snapshot.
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

Current `develop` source confirms that `Generators::GameDataGenerator` constructs an Ollama client during initialization. Its extraction path can return a parsed Ruby Hash, while `save_content` calls `JSON.parse(content)`; `generate_item` also parses the value after saving. This is a source-level type-contract inconsistency, not a runtime-reproduced failure. `AIManager::Manager#initialize` also constructs the generator unconditionally. The production reachability of Manager remains unverified.

The December 31 audit report is already available at `summaries/2026-12-31-GAMEDATA-GENERATOR-CURRENT-STATE-AUDIT.md`. Draft 01 still reads as though the audit is pending and needs reconciliation before its formal review. The two `MaterialGeneratorService` classes must remain distinct.

**Disposition:** Add one concise open question to NEEDS_REVIEW pointing to the existing audit and Draft 01. Do not create a speculative bug-fix task or alter the protected/flaky spec.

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

Move the existing narrative file intact to `status_archive/2026-12-31-status-md-before-snapshot.md`. Future session details belong in dated handoffs or summaries; update the snapshot rather than appending another session log.

### E. NEEDS_REVIEW active queue

Keep only current, actionable questions and review blockers. Resolved entries are moved intact to `archive/NEEDS_REVIEW_RESOLVED_2026-12.md`. Deferred or not-awaiting-review items must not remain as OPEN merely because their original discussion is unresolved. Existing drafts and workstream READMEs become the canonical tracking location for scoped work.

## Reconciliation checkpoint — 2027-01-01

The original reconciliation was prepared on the improper planning branch and has not been merged. The branch's queue file has 16 active dated entries, while its status text claims 21; its archive files contain 36 context entries, 35 deferred entries, 6 resolved entries, and 4 Demonstrator Rake review-history entries. Treat those files as proposed dispositions, not a verified count or authoritative replacement.

Current main contains 79 dated NEEDS_REVIEW entries. Two entries added on 2026-12-31 (local subagent model selection and Sol JSON source selection) are absent from the branch and must remain visible pending their own disposition. The four Demonstrator Rake review-round entries are preserved on main and should be moved together into the review-history archive only after their complete current-main text is retained.

The branch's category mapping broadly covers current-main entries, but several main entries have later addenda than the branch copies. The safe reconciliation is to use the branch's proposed disposition categories while preserving the complete current-main entry text. The duplicate Full-suite entry in the main resolved archive and active queue must be resolved against current evidence before finalizing the active/resolved placement. The Admin Celestial Body View entry has a proposed resolved disposition on the branch and should be archived using the current-main entry text.

Shared task-review workflow documentation and the GalaxyGame review-queue cleanup workflow have now been recreated directly on main. Eleven focused research drafts and their workstream READMEs have also been re-created directly on main after checking for exact-path duplicates. Their presence remains draft-only; no task has been promoted or dispatched.

The improper branch is 237 commits ahead and 192 behind current main. It must not be merged wholesale. Continue item-by-item reconciliation of queue archives, status, remaining workstream indexes, and other branch-only records. The branch remains present pending preservation/rejection of its unique useful content and a supported deletion operation.

No GalaxyGame application code, specs, JSON, blueprints, operational data, assets, or wiki pages were changed. No tests, Rake tasks, migrations, databases, or live providers were run. No task was promoted, dispatched, or merged.

## Remaining work and handoff

1. Continue the normal independent draft-review sequence for the new and reconciled research drafts. Substantive revisions require re-review.
2. After an independent GO, use a separate Git-aware project validation pass against the exact GalaxyGame checkout, current wiki, tests, and actual local data. The validator reports findings; it does not implement or promote.
3. Keep owner decisions explicit and separate from technical research, especially HLT flight profile, Luna P1/P2 printer/power placement, RS-100 liner data, and any remaining market/inventory implementation policy.
4. Obtain or inspect the actual owner-local HLT, satellite, RS-100, TerraSim/StarSim seed, and mission-plan data where the tracked GitHub tree is insufficient. Do not infer that ignored/untracked files are absent.
5. Recheck Dependabot alerts only through an authorized GitHub security view. The reported count is historical until reverified.
6. Do not present the historical 4-failure suite report as current. A fresh current-branch test run remains unverified and must follow the owner's execution authorization.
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
