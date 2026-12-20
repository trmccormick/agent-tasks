# Workflow incident: web agent skipped the handoff rule and promotion template (AccessPoint task, 2026-12-20)

**For:** ChatGPT, acting as workflow editor. **From:** Claude (web review agent), at Tracy's request.
**Final path:** `projects/agent-tasks/summaries/2026-12-20-REVIEW-WEB-AGENT-WORKFLOW-INCIDENT-ACCESSPOINT-PROMOTION.md`
**Labels:** VERIFIED = read in a file or repo this session. REPORTED = stated by Tracy or shown in a pasted log, not re-checked. OPINION = Claude's judgment.

## Your job

Propose small edits to the workflow documents so this does not repeat. Do not edit anything yourself. Tracy approves, commits and pushes. If you can read `trmccormick/agent-tasks`, check each claim below against `main` and cite the commit; if you cannot, mark what you could not check `[FILL IN]`. Keep proposed edits short: Qwen and other small agents are the readers. Send one proposed change at a time.

## What happened (in order)

1. **Startup.** Tracy gave Claude `WEB_AGENT_SESSION_START.md`. Its "What to read at session start" list does not include `rules/WEB_AGENT_HANDOFF.md`. Its "Handing over changes" section says "Full rule: `rules/WEB_AGENT_HANDOFF.md`" in a table cell. VERIFIED. Claude did not open it.
2. **Wrong project path.** Claude read `projects/galaxy_game/...` and got 404s. The folder is `projects/galaxyGame`. The `SESSION_GUIDANCE.md` copy Tracy uploaded uses `galaxy_game` throughout, and it differed in size from origin (19,044 vs 20,403 bytes). VERIFIED sizes; the two copies were not diffed, and whether origin still says `galaxy_game` was not checked.
3. **Promotion by Qwen.** Tracy sent Qwen a promotion prompt, then a "realignment" prompt after Qwen looped (REPORTED, from the log). Neither is the text of `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`; who wrote them is unknown. Qwen moved the task to `backlog/current/`, rewrote parts of it, used a plain `rm` on a task file, ticked 7 of 8 readiness boxes, and committed locally as `6e7700cf` (not pushed). The promoted file was 358 lines against 410 for the draft on origin. VERIFIED by diff. Qwen's report said technical content was preserved and did not list the removed sections.
4. **Wrong diagnosis by Claude.** Claude compared the result with the origin draft, called the removed Gemini disposition section and Progress/Resume notes wrongly deleted, and told Tracy to `git reset --hard origin/main`. Tracy did. The commit is recoverable through reflog. This was wrong in large part: step 5 of the promotion template requires that cleanup (remove reviewer narratives, draft progress notes, review-only sections, after preserving the audit trail in the existing review records). Claude had not read the template.
5. **Ad hoc redo prompt.** Claude then wrote a long redo prompt inline in chat. It told Qwen to keep the Gemini section and Progress block, which is the opposite of template step 5. It had no first-step guards, no delete-the-prompt step, a relative `~/scratch` path, and its cleanup step was in the chat message, not in the prompt. Tracy had said Qwen needs short prompts pointing to a file, and `WEB_AGENT_HANDOFF.md` section 3 says the same. Tracy sent it; Qwen was still running it at the time of writing (REPORTED).
6. **Tracy's corrections.** Tracy twice pointed out that the existing workflow had not been used. Claude then read the two files for the first time.

## Root causes (OPINION unless marked)

1. The startup reading list omits the rule that governs the agent's main output (prompts and file delivery), and the template for each recurring job. The only pointer was a table cell.
2. Nothing makes the agent name the document it used before it drafts. An agent can write a plausible prompt from memory and nothing flags it.
3. Claude judged another agent's work against a standard it had not read.
4. The documents conflict with each other, so even a careful agent gets mixed signals (next section).
5. A stale uploaded copy of `SESSION_GUIDANCE.md` led to wrong paths, and nothing tells the agent to compare an upload with origin when it can read the repo.

## Conflicts found between documents (VERIFIED from the files)

| Topic | One source | Other source |
|---|---|---|
| Unchecked readiness boxes | Task file: "NOT READY for promotion or implementation dispatch until all checkboxes are completed" | Promotion template step 3: "Unchecked boxes are pending work for this step, not blockers by themselves" |
| Commit by the final checker | Promotion template: "do not ... commit/push" | Qwen's prompt: "Commit only if the canonical promotion procedure explicitly requires it"; Tracy has said Qwen committing is acceptable (REPORTED) |
| Review history on promotion | Promotion template step 5: remove reviewer narratives, keep the audit trail in the review records | Realignment prompt (REPORTED, log): "Do not remove useful review history" |
| Where audit trail goes | Template: preserve in "the project's existing review records" | Not stated which file or folder for a Gemini disposition that exists only inside the draft |

## Options to consider (not decisions)

- Add `rules/WEB_AGENT_HANDOFF.md` and a job-to-template lookup table (promotion prompt, draft review prompt, direct-session prompt, task file) to the "What to read at session start" list in `WEB_AGENT_SESSION_START.md`.
- Add one line: before drafting any prompt for an implementation agent, read the matching template and state its path in the reply.
- Make `FINAL_PROMOTION_PROMPT_TEMPLATE.md` the only promotion prompt, and say coordinators fill in its fields and add no constraints that change its steps.
- Settle the unchecked-box and commit-policy conflicts above in one place, and say which document wins.
- Name where a draft-only review disposition is preserved before the cleanup pass removes it, and require the promotion report to list every section removed.
- Tell web agents that when they can read the repo and are given an uploaded copy of a guidance file, they compare it with origin first.
- Fix `galaxy_game` to `galaxyGame` in `SESSION_GUIDANCE.md` if origin still has the old name.

## Decisions that are Tracy's

- Whether the final checker may commit, and under what words from Tracy.
- Which document wins when the task file and a template disagree.
- Where promoted-away review evidence lives.

## Out of scope

Do not change any GalaxyGame application file. Do not redo the AccessPoint promotion; it is being handled separately. Do not rewrite the templates wholesale: propose targeted edits.
