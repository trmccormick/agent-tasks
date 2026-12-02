# Review Closeout — 2026-11-18 (claude-free-web), agent-tasks workflow

**Role**: review (web). Follows `2026-11-17-WEB-REVIEW-WORKFLOW-CLOSEOUT.md` (same folder). Session ended at the usage limit; work is paused with one Qwen run in flight.
**Evidence labels**: VERIFIED (checked this session in a clone of origin), REPORTED (Tracy or another agent said so), INFERRED.

## Landed this session

- Commit `5afa566` on origin main (VERIFIED, read back from origin): removed the stray merge markers in `projects/agent-tasks/NEEDS_REVIEW.md`, rewrote the file header, and reworded one line each in `WEB_AGENT_SESSION_START.md` (End of session) and `PLANNING_AGENT_SESSION_START.md` (Step 8). New rule: only OPEN entries stay in `NEEDS_REVIEW.md`; resolved entries move whole to `projects/agent-tasks/archive/NEEDS_REVIEW-archive-YYYY-MM.md` (created on first use). Entries are moved, never deleted.
- Marker cause (VERIFIED): `e6a7af0` (2026-11-03) committed an unresolved conflict in the "Update 2026-10-31 (evening, Claude web review)" paragraph. The two sides had identical bodies; the kept side carries the "to the 'Task-drafting workflow overhead' entry above" header added deliberately in `ac95a6c`. Nothing was lost in that file. The commit has one parent, so the other side of the conflict on Tracy's machine could not be seen.

## In flight (not yet reviewed)

Tracy was sending Qwen one prompt (REPORTED; the run itself is INFERRED to be in progress). It does two edits and a read-only inventory, with no stage, commit or push:
1. Replace `## 7. Housekeeping slice` in `PLANNING_AGENT_CLOSEOUT.md` (the last section of the file) with the exact text of `section7-new.md`: housekeeping applies to every project, not only those with a `HOUSEKEEPING.md`; archive never delete; one slice per session, at most 10 files; handoff retention (keep newest per agent and anything an open task references, rest archive-eligible after 30 days); resolved NEEDS_REVIEW entries archived; `scratch` is the only temp location.
2. In `projects/galaxyGame/HOUSEKEEPING.md`, replace rule 5 ("Where scratch goes", which names `~/agent-out/` and `temp-files/`) with a pointer to section 7, rule 6.
3. Inventory of temp locations (`~`, Desktop, Downloads, `~/agent-out`, `~/scratch`, `temp-files/` in both repos), names, sizes and dates only.

**Next session starts here**: Tracy uploads `/Users/tam0013/scratch/housekeeping-report.txt`. Review the diff against `section7-new.md` and the exact rule 5 replacement line. Expect `git status --short` to show exactly 2 modified files. Then say whether it is ready for Tracy's "commit". Use the inventory to propose a table of temp files to clear; nothing is removed without Tracy's approval.

## Decisions by Tracy this session (REPORTED, 2026-11-18)

- Housekeeping must be one unified standard in the shared docs, not per-project rules. It came up twice in one day (NEEDS_REVIEW entries never removed; temp files in `agent-out`, `scratch` or the Desktop).
- Temp files go in one common location that can be cleared: `scratch`.
- No task or handoff cleanup tonight; workflow update and temp-location cleanup only.
- Start the NEEDS_REVIEW triage with the oldest entry.

## Oldest entry reviewed: "2026-10-13 — Handoff file lifecycle undefined" (still OPEN)

Checked against origin `5afa566` (VERIFIED):
- Q1 consolidation step: not present in any closeout doc. Same as the 10-18 entry's question 6 (new file each time, or update the previous one), still undecided.
- Q2 "NEXT SESSION" section: `TEMPLATE-SESSION-HANDOFF.md` has "Recommended next steps" (line 52). The 10-18 entry still asks whether to match the layout the recent web handoffs use.
- Q3 retention: exists only in the two unapproved per-project `HOUSEKEEPING.md` drafts (keep newest per agent plus anything an open task references; archive after 30 days). Section 7 rule 4 covers it for all projects once that edit is committed.
- Recommended: merge this entry into the 10-18 "Handoff rules conflict" entry (add the consolidation question as a pointer there), then archive it under the new rule. Not done; needs Tracy's yes.
- Also noted: `SESSION_CLOSEOUT.md` lines 9 and 19 still say every research, implementation, web and review session MUST write a handoff, and line 22 still uses the `-SESSION.md` name. That contradicts Tracy's 2026-10-21 decision (implementation agents write no handoff file; reviewers and planners do). Belongs to the 10-18 entry.

## Parked, in suggested order

1. Cut the two `HOUSEKEEPING.md` drafts down to item trackers. Careful with `wvu_knapsack`: its rules 1-3 (`git mv` not `cp`, cleanup steps in task files, intentional files) are not in section 7 and must not be dropped.
2. Point the "Temporary files on the human's machine" section of `WEB_AGENT_SESSION_START.md` at section 7 rule 6, so the rule lives once.
3. `temp-files/` at the agent-tasks root has 2 tracked files (`C3B-ADJUSTMENT-PLAN.md`, `HAIKU-PROMPT-C3B-PHASE1.md`); housekeeping candidates, proposal first.
4. `status.md` for agent-tasks is stale (header says 2026-10-21; session logs out of date order). The "current snapshot, not a log" idea (2026-11-10 entry) is not decided and `GUARDRAILS.md` still describes it as a full log.
5. Merge-and-archive the 10-13 entry as above, then continue with the group of 7 "decided, doc edits not made" entries from the 2026-11-17 handoff.
6. Everything in the 2026-11-17 handoff not mentioned here still stands.

## Constraints to carry forward

- One prompt to an agent at a time; wait for results. Qwen prompts short, pointing to a file; absolute paths for local files.
- Ask Qwen to save raw command output into the file Tracy uploads. Its chat summary left out an edit and the raw output once this session; the diff showed a missing blank line (a line above `---` would have rendered as a heading) that the summary did not mention.
- Output files in `scratch` with a cleanup step. Use `mv`, not `cp`, for downloads. Stage by filename; never `git add .` or `-A`.
- No agent commits or pushes without Tracy's explicit approval in that chat. If Tracy says "commit", that is the approval.
- Reviewers are read-only; only Tracy moves a task from `drafts/` to `backlog/`.

## Temporary files from this session (all safe to delete once the Qwen run is reviewed and committed)

- `/Users/tam0013/scratch/needs-review-rule-edits.diff` (stale)
- `/Users/tam0013/scratch/section7-new.md`
- `/Users/tam0013/scratch/housekeeping-report.txt` (created by Qwen)

## Files left uncommitted

None from this session once this handoff is committed. The Qwen edits above are uncommitted by design until reviewed.
