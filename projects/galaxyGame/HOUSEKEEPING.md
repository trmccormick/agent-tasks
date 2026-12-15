# Housekeeping tracker (GalaxyGame + agent-tasks)

**Status: ACTIVE POLICY / INVENTORY REQUIRES REFRESH.** Updated 2026-12-10 to reflect the agreed retention and legacy-harvesting approach. This tracker does not authorize bulk deletion. Every cleanup batch requires a read-only inventory, a bounded proposal, and human approval.

Purpose: keep task, summary, handoff, and scratch-file accumulation manageable without losing project knowledge. Work in small slices alongside deployment work; housekeeping must not displace the current deployment priority.

**Important:** The counts and observations below are historical inventory notes from October 2026, not current verified counts. Re-inventory a specific area before acting. The older material predates the wiki-as-source-of-truth workflow and must be treated as potential knowledge, not presumed disposable.

## Standing rules

1. **Tracked files are recoverable.** Anything committed stays in git history, and Tracy also has Time Machine. Removing or archiving a tracked file loses nothing. **Untracked files are the only ones at risk:** copy them out first (for example to `~/agent-out/`), then remove.
2. **When unsure, leave the file untouched and investigate.** Archiving is only for material with a defined short-term audit or transition need; it is not a permanent dumping ground. Confirm the destination, retention period, and eventual disposition before moving anything. Do not assume the legacy `projects/galaxy_game/archive/` path is current without verifying it.
3. **Read-only inventory first, then one proposal table, then Tracy approves.** The planning agent proposes; it never deletes on its own. Same table format as `PLANNING_AGENT_CLOSEOUT.md`.
4. **One slice per session:** at most one item below, or at most 10 files, whichever is smaller. Record it in the Session log. Stop there.
5. **Where scratch goes:** scripts and logs inside a repo go only in `temp-files/` (gitignored, see H1). Output files Tracy must upload go only in `~/agent-out/`, never the home folder root, and are cleared once the work they served is committed.
6. **Retention:** ordinary completed tasks and ordinary summaries are reviewed after 180 days (six months); quarterly housekeeping reviews identify candidates. This is a review threshold, not automatic deletion. Preserve durable decisions and useful technical findings in the wiki. Pre-wiki legacy tasks and summaries must first be inventoried and knowledge-harvested; do not retire them solely due to age. Keep the newest useful handoff per agent and anything referenced by active work.

## Items

Status: `todo`, `in progress`, `done`. Each item should become its own small task file in `tasks/drafts/` when it is picked up.

| ID | Item | Evidence | First step (read-only unless noted) | Status |
|---|---|---|---|---|
| H1 | Add `temp-files/` to `.gitignore` in agent-tasks and galaxyGame | `temp-files/` shows as untracked in agent-tasks, not ignored Re-checked 2026-10-19: `.gitignore` in agent-tasks still has no `temp-files` entry. | One-line change per repo; Tracy approves | todo |
| H2 | Confirm what `projects/galaxy_game/archive/`, `status_archive/` and `deprecated/` are for | all three exist at the project root Re-checked 2026-10-19: `archive/` has 3 files, `status_archive/` 2, `deprecated/` 5, no subfolders. | Read their contents and any README; report conventions | todo |
| H3 | Align retention and quarterly housekeeping guidance across planning docs | Updated 2026-12-10: `TASK_MODERNIZATION_AND_RETIREMENT.md`, this tracker, and section 7 of `PLANNING_AGENT_CLOSEOUT.md` now specify six-month review, quarterly cadence, legacy knowledge harvesting, bounded proposals, and human approval. | Revisit only if project-specific guidance changes. | done |
| H4 | Add a "Files I created this session and how to dispose of them" line to `SESSION_CLOSEOUT.md`, so the agent that made scratch says what is safe to remove | agents currently leave this unstated `SESSION_CLOSEOUT.md` now requires a handoff file from every agent (`9283077`, `bb8147f`) but does not ask for temporary files and how to dispose of them. | Add one bullet to its "Handoff file MUST document" list: temporary files created this session and when each is safe to remove. | todo |
| H5 | galaxyGame root: six scratch files added in `d7894ca3` | `2026-10-10-status.md` (terminal paste), two Qwen chat logs (85 KB), three `tools/diag_*` scripts | Tracy's suggestions: delete the paste; copy the two logs to agent-tasks handoffs then `git rm` in galaxyGame; keep the diag scripts until C3b is closed | todo |
| H6 | Handoff duplicates | 42 file names exist in two places inside `galaxy_game/handoffs` (351 KB of extra copies; sizes matched in the 10 sampled, contents NOT compared) Re-checked 2026-10-19: 175 handoff files, 42 names still in more than one folder. | Qwen compares contents of all 42 pairs and reports which are byte-identical | todo |
| H7 | Archive old handoffs, one month per session | 147 of 168 dated handoffs are older than 30 days (Jun 49, Jul 35, Aug 34, Sep 41, Oct 9) Re-checked 2026-10-19: no archiving done; 42 loose files at the top level, 59 in `claude-free-web`. (Commit `3c13f63` mentions "89→8"; its contents were not checked.) | Propose one month's table; keep newest per agent and anything an open task references | todo |
| H8 | Legacy summary knowledge harvest and retention review | Historical count: 246 files in `galaxy_game/summaries` (Jul 90, Aug 60, Sep 40, Oct 37), reported in October 2026; not a current verified count. | Inventory by date/topic, identify pre-wiki decisions and findings missing from canonical wiki pages, then propose small harvest batches. Do not delete or bulk-archive during inventory. | todo |
| H9 | galaxyGame root inventory | 74 root files: 13 `test_*.rb`, 3 `debug_*.rb`, committed `__pycache__`, logs and diffs (`full_run_order.txt` 863 KB, `diff_files.txt` and `filtered_diff.txt` 114 KB each, `fix.log`, `grinder_startup.log`, `monitor_gitlog.txt`) | Qwen classifies each: referenced by anything, code, doc or scratch. Then batches of at most 10 | todo |
| H10 | Normalize handoff folder names to simple slugs (for example `claude-web`, `qwen-planning`, `perplexity`) and fix docs that mention the old names | current names include spaces and parentheses (`claude(free web)`, `claude(hakiu copilot)`, `grok` and `grok(free web)`, `various`); the planning docs say `claude-web` Re-checked 2026-10-19: most folders renamed in `454e3bc`; `qwen(planning agent)/` (1 file) still has parentheses beside `qwen-local-planning-agent/` (23); docs that mention old names not checked. | Do after H6 and H7 so fewer files move | todo |
| H11 | agent-tasks root: three proposal-style docs | `PHASE_1_REVIEW_EXTRACT.md`, `TASK_FILE_AS_EXECUTION_CONTRACT_PROPOSAL.md`, `TASK_FILE_AUTHORITY_AND_MULTI_AGENT_ROUTING_PROPOSAL.md` Re-checked 2026-10-19: all three still at the root, which now has 23 files. | Check whether anything references them, then propose `docs/` or archive | todo |
| H12 | Home folder (Tracy's machine only, not in git) | 15 files from this workflow were moved to `~/agent-out/2026-10-archive/` on 2026-10-18; about 12 older files from Oct 6 to 11 remain in `~` (REPORTED) | Tracy reviews the older files and decides | todo |

## How the planning agent uses this (proposed wording for H3)

At the end of the closeout proposal, add one "Housekeeping slice" row group:
1. Read this file. Pick the first `todo` item that has no open dependency.
2. Do its read-only first step. Propose at most 10 files in the normal proposal table.
3. Wait for Tracy's approval. Act only on approved rows.
4. Record the slice in the Session log below and set the item to `in progress` or `done`.

## Session log

| 2026-12-10 | H3 | Updated shared retention policy and planning closeout guidance: 180-day review threshold, quarterly cadence, legacy knowledge harvesting before retirement, and explicit human approval for bounded cleanup batches. No historical task or summary files were deleted or moved. | `ddcb7e4`, `6d56c58`, `fb932cd` |

| Date | Item | What was done | Commit |
|---|---|---|---|
| 2026-10-18 | (tracker created) | Inventory of both repos and the home folder; 15 workflow output files moved from `~` to `~/agent-out/2026-10-archive/` | |
| 2026-10-19 | (tracker re-checked) | Claude web compared items H1 to H12 with origin `2cf5c92`: H3 moved to in progress, H4 narrowed to one bullet, counts refreshed; no files were moved or removed | |
