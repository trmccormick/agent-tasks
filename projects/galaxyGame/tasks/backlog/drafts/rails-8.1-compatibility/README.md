# Rails 8.1 compatibility corrections

**Purpose:** close the compatibility defects identified by the December 13 independent review, using the current GalaxyGame branch as the source of truth. This workstream is **Rails 8.1 only**; the branch name does not claim Rails 8.2 compatibility.

**Application repository:** `trmccormick/galaxyGame`  
**Feature branch:** `upgrade/rails-8.2` (existing; retain the branch name)  
**Verified branch tip:** `0f779b372dfa20432cdb0c0f87aefa13e66fbf8d` (2026-12-14)  
**Current runtime target from branch Gemfile:** Rails `~> 8.1.4`, Ruby `3.4.13`.

The December 13 runtime review was performed at `6f7491cf`. Treat its runtime findings as historical evidence from that revision, not as a fresh runtime verification of the current tip. The current branch has been statically rechecked for the listed JSON declarations; targeted runtime verification remains outstanding.

## Dispatch order

One task at a time. The owner selects and authorizes each dispatch.

1. **Completed — restore Claims model syntax.** The task is now at `projects/galaxyGame/tasks/completed/2026-12-13-CRITICAL-BUG-FIX-RESTORE-CLAIMS-MODEL-SYNTAX.md`, with `status: completed`. The fix is present in branch commit `0f779b37`. The two claims files now parse; this prerequisite is satisfied.
2. **Next review candidate — native JSON column serialization.** `2026-12-13-HIGH-BUG-FIX-NATIVE-JSON-COLUMN-SERIALIZATION.md`. It remains `status: draft`. Current-branch inspection at `0f779b37` confirms all 13 listed `serialize ..., coder: JSON` declarations remain in the five specified model files. Update the review evidence against this tip, then use the normal independent-review and final-readiness process. The claims-file prerequisite is complete; do not leave Task 2 blocked by Task 1.
3. **Atmosphere dust JSON behavior.** `2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md`. Do not dispatch until its technical direction is reconciled. The December 13 review recommends restoring the original `store :dust, accessors: [...]` declaration, while the current draft proposes removing `store_accessor :dust` and using native JSON plus explicit Ruby accessors. The current branch still contains `store_accessor :dust, :concentration, :particle_size`. A focused Rails 8.1 review must settle the correct behavior and account for the observed string-encoded YAML rows before implementation.
4. **AccessPoint conversion status investigation.** `2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md`. Read-only investigation and recommendation only. It ends with Tracy's decision; any implementation requires a separate authorized task.

## Draft review sequence

For each task in this workstream, follow GalaxyGame's review sequence in `projects/galaxyGame/SESSION_GUIDANCE.md`: Perplexity first, then revise the draft in place and verify every mandatory Perplexity finding is addressed, then Gemini. Do not send the Gemini package until the revised task and finding-by-finding revision summary are ready. The task remains in `tasks/backlog/drafts/rails-8.1-compatibility/` with `status: draft` throughout those reviews and the human final review.

The Qwen final-pass handoff occurs only after the independent reviews and human review. During authorized promotion, Qwen updates all dispatch/task path references to the approved post-promotion destination before moving the file. Draft-location paths are expected during review and are not a reason to rewrite the draft prematurely.

## Shared execution boundary

- Work against the existing `upgrade/rails-8.2` branch, but make and verify Rails 8.1 claims only.
- Keep the tasks serialized as listed. Task 3 may be technically independent of Task 2, but the documented workstream does not authorize parallel dispatch.
- Do not bundle HLT Rake/bootstrap work or unrelated branch changes into Rails compatibility commits. The branch contains HLT-related changes as well; review and merge boundaries must keep those independently reviewable.
- No commits or pushes without the task's review gate and Tracy's explicit, separate authorization.

## Tracked separately, not in these tasks

Pre-existing eager-load/zeitwerk failures (including `legacy_port_adapter.rb` and the `MultiWormholeEvent` namespace mismatch), missing tables, AIManager failures, and other modernization. Record exact evidence and do not silently expand these task scopes.

The original review reported that `zeitwerk:check` fails. That result is from the historical review revision; re-run it on the current branch before using it as current evidence. A failure may remain a separately tracked blocker rather than being folded into a focused JSON task.

## Before the upgrade can move from NO-GO

- Tasks 1–3 have been verified against the current branch and their stated acceptance criteria.
- Task 4's read-only investigation is complete and Tracy has made the persisted-versus-non-persisted decision.
- If that decision requires code or schema changes, a separate implementation task has been authorized, completed, and verified. Task 4 itself must not implement the decision.
- Relevant targeted specs have run on the current branch, with results recorded.
- Eager-load/zeitwerk failures are fixed or explicitly accepted by Tracy with their remaining impact documented.

Rake and HLT validation come later; they are not a substitute for Rails compatibility verification and are not part of this workstream's exit gate.
