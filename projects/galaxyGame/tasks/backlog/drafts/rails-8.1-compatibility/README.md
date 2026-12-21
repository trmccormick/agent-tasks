# Rails 8.1 compatibility corrections

**Purpose:** close the compatibility defects identified by the December 13 independent review, using the current GalaxyGame branch as the source of truth. This workstream is **Rails 8.1 only**; the branch name does not claim Rails 8.2 compatibility.

**Application repository:** `trmccormick/galaxyGame`  
**Feature branch:** `upgrade/rails-8.2` (existing; retain the branch name)  
**Verified branch tip:** `87dcff80a915c639de8f11a9a5f56988ba840bfd` (`upgrade/rails-8.2`, independently inspected 2026-12-20 by Grok). This is the Rails 8.1.4.1 source baseline for the AccessPoint recheck; re-verify the branch HEAD at actual dispatch.  
**Current runtime target from branch Gemfile:** Rails `~> 8.1.4`, Ruby `3.4.13`.

The December 13 runtime review was performed at `6f7491cf`. Treat its runtime findings as historical evidence from that revision, not as a fresh runtime verification of the current tip. The current branch has been statically rechecked for the listed JSON declarations; targeted runtime verification remains outstanding.

## Dispatch order
One task at a time. The owner selects and authorizes each dispatch.

1. **Completed — restore Claims model syntax.** The task is now at `projects/galaxyGame/tasks/completed/2026-12-13-CRITICAL-BUG-FIX-RESTORE-CLAIMS-MODEL-SYNTAX.md`, with `status: completed`. The fix is present in branch commit `0f779b37`. The two claims files now parse; this prerequisite is satisfied.
2. **Completed — native JSON column serialization.** `2026-12-13-HIGH-BUG-FIX-NATIVE-JSON-COLUMN-SERIALIZATION.md` evidence report closed; Dec 16 branch work also removed redundant serialize declarations (redundant, not wrong). Do not re-open this task.
3. **Completed with recorded gaps: atmosphere dust.** `2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md` is at `projects/galaxyGame/tasks/completed/2026-12/` with `status: completed`. The fix is on `upgrade/rails-8.2` (galaxyGame `69b5e086`, `a5e511e9`); focused specs 93 examples, 0 failures (REPORTED). Follow-ups are in `projects/galaxyGame/NEEDS_REVIEW.md`. Do not re-open this task.
4. **Promoted/current — focused, read-only AccessPoint Rails compatibility investigation; READY FOR DISPATCH, pending Tracy's explicit authorization.** Task: `projects/galaxyGame/tasks/backlog/current/2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md`. Independent Grok recheck on 2026-12-20 returned PASS WITH NOTES against `upgrade/rails-8.2` at `87dcff80a915c639de8f11a9a5f56988ba840bfd`; it found no mandatory content revisions. Dispatch only this read-only investigation to a repository-aware investigator. Promotion and review PASS do not themselves authorize dispatch or implementation. The task must establish actual local checkout HEAD/working-tree state and static load-path/consumer evidence. Keep lifecycle and persisted-versus-non-persisted decisions unresolved for Tracy.
5. **Deferred — AccessPoint and lava-tube lifecycle architecture.** `projects/galaxyGame/tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md`. This is a separate read-only Luna architecture investigation. Hold for later Git-aware review with Claude when available; do not dispatch it now or fold it into the focused Rails task.

The focused Rails investigation is now the immediate dispatch candidate, pending Tracy's explicit authorization. The Luna architecture investigation remains deferred. No implementation of engineered tube entrances, sealing, pressure boundaries, or airlocks is authorized by this workstream or by the AccessPoint review.

## Draft review sequence

For each task in this workstream, follow GalaxyGame's review sequence in `projects/galaxyGame/SESSION_GUIDANCE.md`: Perplexity first, then revise the draft in place and verify every mandatory Perplexity finding is addressed, then Gemini. Do not send the Gemini package until the revised task and finding-by-finding revision summary are ready. Historical review-stage note: the focused Rails task completed its review sequence and was promoted on 2026-12-20 to `tasks/backlog/current/` with `status: backlog`. The separate Luna architecture draft remains in drafts and is not part of this Rails review queue.

For the focused Rails task, follow the review order below. The separate Luna architecture draft is not in this Rails review queue; it is held for a later Git-aware Claude review when available. The Qwen final-pass handoff for Rails occurs only after the independent reviews and human review. During authorized promotion, Qwen updates all dispatch/task path references to the approved post-promotion destination before moving the file. Draft-location paths are expected during review and are not a reason to rewrite the draft prematurely.

## Shared execution boundary

- Work against the existing `upgrade/rails-8.2` branch, but make and verify Rails 8.1 claims only.
- Keep the tasks serialized as listed. Task 3 may be technically independent of Task 2, but the documented workstream does not authorize parallel dispatch.
- Do not bundle HLT Rake/bootstrap work or unrelated branch changes into Rails compatibility commits. The branch contains HLT-related changes as well; review and merge boundaries must keep those independently reviewable.
- No commits or pushes without the task's review gate and Tracy's explicit, separate authorization.

## Tracked separately, not in these tasks

Pre-existing eager-load/zeitwerk failures (including `legacy_port_adapter.rb` and the `MultiWormholeEvent` namespace mismatch), missing tables, AIManager failures, and other modernization. Record exact evidence and do not silently expand these task scopes.

The original review reported that `zeitwerk:check` fails. That result is from the historical review revision; re-run it on the current branch before using it as current evidence. A failure may remain a separately tracked blocker rather than being folded into a focused JSON task.

## Before the upgrade can move from NO-GO

- Tasks 1–2 have been verified against the current branch and their stated acceptance criteria. Task 3 is closed with recorded gaps (see its Closure disposition); its open follow-ups are in NEEDS_REVIEW.
- Task 4's read-only investigation is complete and Tracy has made the persisted-versus-non-persisted decision.
- If that decision requires code or schema changes, a separate implementation task has been authorized, completed, and verified. Task 4 itself must not implement the decision.
- Relevant targeted specs have run on the current branch, with results recorded.
- Eager-load/zeitwerk failures are fixed or explicitly accepted by Tracy with their remaining impact documented.

Rake and HLT validation come later; they are not a substitute for Rails compatibility verification and are not part of this workstream's exit gate.
