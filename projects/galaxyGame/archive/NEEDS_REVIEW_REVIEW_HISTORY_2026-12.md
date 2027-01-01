# NEEDS_REVIEW — review-round history (December 2026)

Full dated review records are preserved here after consolidation into one active review item. Text is preserved from the current main queue as of 2027-01-01.

### 2026-12-24 — Demonstrator Rake mission-plan task: Perplexity first review

**Source**: Perplexity first independent draft-task review of `tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md` (2026-12-24). Disposition: **REVISE**. This is a task-specification review only; Perplexity did not inspect application code, the local gitignored mission JSON, or the current `SESSION_GUIDANCE.md`. The creator-reported code claims remain unverified by this review.

**Required before the draft is sent for another review**:
1. Make preflight atomic: list every detected gap and exit non-zero without running any task if any gap exists. Run tasks only for a gap-free plan, then stop at the first runtime failure.
2. Define a non-brittle way to determine engine-supported effect actions, the exact input expected by `execute_task`, and whether the Rake can pass a loaded task without changing the engine. If the engine exposes no supported-action contract or cannot accept the Rake-loaded task, stop and escalate; do not hard-code an action list or expand scope into engine changes.
3. Resolve the one-file scope conflict with the required `docs/changes/` summary and index update: either explicitly permit and stage the documentation files, or mark documentation N/A with a reason.
4. Define the Luna record identifier field, the exact seed command from `SESSION_GUIDANCE.md`, and safe re-run/reset behavior to prevent duplicate records.
5. Name the evidence artifact under `projects/galaxyGame/summaries/` and require it to contain the complete command output, captured exit code, Step 0 Git evidence, branch, and base commit. Clarify which acceptance criteria a preflight-failure run can demonstrate and whether a no-effects task is a gap or warning.
6. Restore the current template's full Step 0, pre-commit checks, dispatch preamble, and confirm the Completion Report section against the complete current template. Run the placeholder grep mechanically. Give `git push` an explicit branch.
7. Replace the non-existent “Blocks: engine gap fixes” dependency with `none` or an informational follow-up statement. Add a stop condition for missing or mismatched local mission JSON.

**Human decisions / inputs still needed**:
- Perplexity recommends that any preflight gap prevents all task execution; no partial run.
- Decide whether the dated `docs/changes/` summary is in scope or explicitly N/A.
- Supply the current `SESSION_GUIDANCE.md` and package commit/hash for the next independent review, so the seed and Docker instructions and review-package version can be checked.

**Boundary**: Keep the task in `tasks/backlog/drafts/03-hlt-prototype-launch/` with `status: draft`. Do not promote, dispatch, or treat reviewer GO as overriding template conformance. A Git-aware final check must separately verify the creator-reported code claims in the task. No application code, mission data, wiki, or task-file edits are authorized by this review record.

**Status**: OPEN — draft requires revision and another review; no implementation dispatch.

**Addendum 2026-12-24 — Draft revised by ChatGPT for Gemini re-check**

The exact draft remains in `tasks/backlog/drafts/03-hlt-prototype-launch/` with `status: draft`. Revised in place; no promotion, dispatch, application-code, mission-data, or wiki changes were made.

- Preflight is now atomic: report the complete gap list and execute zero mission tasks if any gap exists; runtime execution stops at the first failure.
- Supported actions must come from an engine-exposed programmatic contract. No hard-coded duplicate list or source parsing; absent contract is a stop condition.
- The draft requires inspection of the engine constructor, public settlement reader, `execute_task` signature/input/return contract; it stops if the loaded task cannot be executed without engine changes.
- The target-body value is specified as the persisted Luna primary key (`luna.id`), subject to confirmation against the engine contract.
- Luna/settlement setup must be idempotent. The current `SESSION_GUIDANCE.md` (GitHub file SHA `f996c192018ba77b37767cdf8b9e64f46df15ff9`) specifies direct `docker exec`, not `docker compose exec`, and does not document a seed/reset command. The draft therefore prohibits guessing or running seed/reset commands and requires escalation if baseline records are missing.
- The evidence artifact is named `projects/galaxyGame/summaries/2026-12-24-EVIDENCE-DEMONSTRATOR-RAKE-MISSION-PLAN.md`; it must include full output, exit code, Step 0 evidence, branch/base SHA, and verification limits.
- A no-effects task is a warning/no-op, not automatically a preflight gap. Runtime failure and preflight-gap acceptance evidence are distinguished.
- The existing HLT Prototype phase README was checked. The task now requires the mission plan to respect the finite bootstrap / AI Manager takeover boundary; if its tasks cross that boundary, execution stops for an owner decision.
- The current template's dispatch preamble and canonical dispatch block, pre-commit check, explicit push branch, and Completion Report are present. The dispatch block was mechanically compared with the current root template and matched after the documented project substitutions.
- Documentation scope now explicitly permits the dated `docs/changes/` summary and its index. A separate conflict remains: the root task template asks for a link from `docs/wiki/README.md`, while the GalaxyGame wiki standard says there must be no links out of `docs/wiki/`. The revised task leaves that file read-only and requests an owner decision rather than violating either instruction.
- Dependencies now say `Blocks: none`; missing/mismatched local JSON is an explicit stop condition.

**Still open for Gemini / owner**: assess the remaining wiki-index policy conflict and any other issues in the revised task. The task's creator-reported code findings have not been Git-aware verified. Perplexity's original REVISE remains the recorded independent disposition until Gemini completes its own review.

**Revision commit**: agent-tasks `969a8558e43b7f783bda8c25ed117669b118afd8` (latest task revision at time of this addendum).

### 2026-12-24 — Demonstrator Rake mission-plan task: Gemini second review and integrity repair

**Source**: Gemini independent task-specification review of `2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md` after the Perplexity REVISE round. Gemini disposition: **REVISE**. Gemini found the substantive technical/procedural corrections satisfactory on paper, but identified two mandatory document-integrity defects: duplicated task content and a truncated Step 3 bullet. Gemini did not perform Git, codebase, or runtime verification.

**Independent Git-aware inspection and repair**:
- Inspected the current tracked draft in `agent-tasks`. The file contained a malformed 289-line leading fragment ending mid-bullet, immediately followed by the full task body; the second body's opening YAML delimiter had been absorbed into that truncated bullet. This was not a clean pair of two complete copies.
- Retained the complete task body, restored the opening YAML frontmatter delimiter, removed the malformed leading fragment, and restored the Step 3 bullet as: `- Unresolved or malformed placeholders in fields used by the task execution path`.
- Mechanical integrity checks after repair: exactly one YAML frontmatter/status marker, exactly one Agent Dispatch Interface heading, and the restored Step 3 bullet present. The file remains in `tasks/backlog/drafts/03-hlt-prototype-launch/` with `status: draft`.
- No application code, mission data, wiki content, task promotion, or implementation dispatch was changed.

**Repair commit**: `4027868c9ce687c98c2df0f1298d1a4122805982`.

**Remaining review path**: Human review of the repaired draft, then the normal Git-aware final verification of the reported engine/API and repository claims. The wiki-index policy conflict remains isolated as an owner decision; the HLT bootstrap-to-AI-Manager boundary remains an explicit stop/escalation check. Gemini's informational note about later engine verification is not a new scope request.

**Status**: OPEN — integrity repair complete; do not promote or dispatch until the human review and required Git-aware verification gates are satisfied.

### 2026-12-24 — Demonstrator Rake mission-plan task: Perplexity Round 2 REVISE and document repair

**Review disposition:** Perplexity returned **REVISE** on the updated draft `2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md`. This is the second Perplexity review in the continuing alternating Perplexity/Gemini draft-review cycle. The task remains in `projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/` with YAML `status: draft`; no promotion or implementation dispatch is authorized.

**Perplexity's findings:** the dispatch preamble's literal template placeholders had been replaced by filled project values, Step 3's preflight list was truncated/misnumbered, and Implementation Step 0 was absent. It also identified unclear setup/engine/preflight ordering, a Docker `-it` TTY hazard and missing output capture, inconsistent GalaxyGame documentation commit paths, ambiguous phase-boundary ownership/reporting, and a rerun-safety criterion that could not be demonstrated under the original one-run restriction. Perplexity could not inspect repository content or `SESSION_GUIDANCE.md`/`DOCKER_COMMAND_GUIDE.md`; its source/runtime claims remain unverified until a later Git-aware stage.

**ChatGPT's in-place corrections:**
- Restored the dispatch preamble verbatim from the current root `TASK_TEMPLATE.md`, retaining literal `[project_name]`, `[project]`, `[BACKLOG_FOLDER]`, and `[FILENAME]` tokens. Filled values remain only in the dispatch code block.
- Rebuilt Step 3 with a complete consolidated gap list, ordered inventory requirement, and explicit zero-mission-task-effects/non-zero-exit behavior.
- Restored an Implementation Step 0 lifecycle checkpoint without authorizing a move during draft review; the task stays in drafts until final-checker promotion and human dispatch.
- Reordered execution prerequisites: establish/reuse Luna and settlement, construct the engine, then complete mission-data, boundary, settlement, supported-action, and `execute_task` preflight before any task effects.
- Made the bootstrap/AI Manager boundary an agent-level review performed before execution. A crossing is recorded as a preflight gap with the complete inventory, non-zero exit, zero mission-task effects, and an owner-decision request. No test-harness interpretation is chosen on the owner's behalf.
- Replaced the interactive Docker invocation with a non-TTY output-capture pattern using `docker exec`, `tee`, and Bash `PIPESTATUS`; the exact invocation remains subject to verification against the project guidance at dispatch.
- Corrected Git add paths to `galaxy_game/docs/changes/`, clarified the evidence summary/task move belong to the separate `agent-tasks` repository, and clarified when a zero-task second run may demonstrate setup rerun safety.
- Added a synthesis-template N/A note because the task-specific evidence summary is already required.

**Integrity checks performed on the edited GitHub content:** YAML remains `status: draft`; the dispatch preamble contains the exact template instruction paragraph; Implementation Step 0 is present; Step 3 contains the required consolidated gap categories; the Docker command no longer requests a TTY; and the commit paths include the `galaxy_game/docs/changes/` prefix.

**Not changed:** GalaxyGame application code, mission JSON, wiki pages, branch state, task location/status, and phase/workstream files. No promotion, implementation dispatch, or owner architectural decision was made. The wiki index-policy conflict remains open.

**Next review:** Continue the agreed alternating cycle by sending this complete repaired draft to Gemini for its next independent task-specification review. Do not advance to Git-aware final verification until both Perplexity and Gemini have independently reached GO.

### 2026-12-24 — Demonstrator Rake mission-plan task: Gemini Round 3 GO

**Source**: Gemini independent task-specification re-review of the updated demonstrator task. Gemini returned **GO** for the supplied attachment `2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN_2.md`, identifying the canonical target as `2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md`. The attachment's suffixed filename is an upload/duplicate name, not the tracked task path. The canonical GitHub draft was separately fetched and checked before this update; it remains the sole tracked draft target.

**Gemini's assessment**:
- Template conformance and content assessment: PASS. Gemini found the earlier duplication/truncation defects resolved and judged the 13 acceptance criteria, atomic preflight, failure reporting, rerun restrictions, evidence requirements, scope boundaries, and review gates sound as a task specification.
- No mandatory corrections were identified.
- Minor note: the Markdown header said `Status: BACKLOG` while YAML remained `status: draft`. This was corrected to `Status: DRAFT` in the canonical GitHub draft for consistency. The dispatch preamble's literal template tokens remain intentionally present; filled project values belong in the dispatch code block.
- Gemini did not inspect Git, application code, mission JSON, runtime behavior, or the cited project guidance. All repository/API/runtime assertions remain subject to the later Git-aware final checker. The wiki-index policy conflict and conditional HLT bootstrap/AI Manager boundary decision remain isolated as previously recorded.

**Canonical draft verification before this addendum**: fetched from `projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md`; blob SHA `0a3e30824a0f4058a0d68bdd17a344eb6522e300`; 502 lines; YAML `status: draft`; one canonical task file remains in the draft location. Implementation Step 0, complete Step 3, non-TTY Docker command, and `PIPESTATUS` capture were present. No task move, promotion, dispatch, application-code, mission-data, or wiki change was made.

**Task header alignment commit**: `bfdecc8b4c6556740f27e662bdb8e9681ac8b3cc`.

**Review-cycle state / next step**: Per the agreed alternating Perplexity/Gemini cycle, the next reviewer is **Perplexity**. Send the current canonical draft under its exact tracked filename for the next independent review. Gemini's GO does not end the cycle: both reviewers must independently return GO before human final review and the designated Git-aware final readiness check. Do not promote or dispatch on the strength of this GO alone.

**Addendum 2026-12-24 — Review gate clarification**

The current canonical policy in `rules/TASK_REVIEW.md`, `REVIEW_AGENT_GUIDE.md`, and `docs/reviews/REVIEWER_ACCESS_GUIDE.md` requires only **one independent draft-review GO** before proceeding to the distinct Git-aware project-validation stage; unanimous GO is not required. Gemini's Round 3 GO therefore satisfies the draft-review gate. The next reviewer for this task is the Git-aware reviewer, with **Grok (web)** preferred for this public application repository, subject to confirming that the active session can access the repository and relevant project wiki/guidance. The earlier statement above requiring both Perplexity and Gemini GO is superseded and should not be followed. The task remains `status: draft`; Git-aware review is read-only and does not itself authorize promotion or implementation dispatch.
