# Web Agent Hand-off: Delivering Files and Writing Prompts for the Implementation Agent

**Status:** Foundational rule (applies to ALL projects)
**Applies to:** Web agents (also called review or planning agents in a chat session) and the implementation agent they are paired with.
**Decided by:** Human project owner (Tracy), 2026-12-18. Updated 2026-12-19: delete-the-prompt step (section 3, item 11).
**Model-neutral:** this rule names roles, not models. The web agent may be any model. The implementation agent may be any local or cloud agent, including a small local model.

---

## 1. The pair

A web agent usually cannot edit the repo, run git or run code. The human works as the go-between, and the **implementation agent is the web agent's hands**: it moves files, edits, runs checks and (when the human approves) commits and pushes. Everything the web agent wants done must therefore reach the implementation agent as a file the human downloads and a prompt the human sends. The web agent writes for the weakest implementation agent it might be paired with.

Related: `WEB_AGENT_SESSION_START.md` (role, what you can claim, handing over changes), `rules/GUARDRAILS.md` Rule 26 (no commit or push without the human's explicit approval in the current session) and Rule 28 (never bypass a gitignore boundary).

## 2. How a file reaches the repo

1. You create the file and deliver it. The human clicks download. **It lands in `~/Downloads`. That is the only hand-off point.**
2. Your reply names the file by its **exact name** and its **exact final path**.
3. The implementation agent (or a command the human runs) **moves** it (`mv`, never copy) from `~/Downloads/<exact name>` to the final path. Nothing is left in `~/Downloads`.

`Downloads` is a hand-off point, not storage. A prompt file delivered there is a hand-off file too, and the prompt deletes it when the work is done (section 3, item 11). Any other temporary file goes in the human's `scratch` folder, as set out in `WEB_AGENT_SESSION_START.md`.

**File names:** only letters, digits, spaces and `. _ -`. No `&`, `#`, apostrophes or parentheses. If a browser adds a number (`name (1).md`) the guard will not find it; the human renames it to the plain name first. Always write the full file name, never a shortened one.

**Replacing an existing file:** back up, then move, then verify, in that order. The prompt names the backup path.

**Gitignored data** (for example a project's JSON data folder): the same `mv` applies, but the human or a command the human runs places the file, backups go to the project's backup folder (Galaxy Game: `_to_delete/<same relative path>` inside the data folder), and the file is **never** staged, committed or force-added.

## 3. How to write a prompt for the implementation agent

Deliver the prompt as a file, like any other file. First choose the vehicle:

- **Small and single-purpose** (one change, a handful of steps): a short prompt, as set out below.
- **Anything larger, touching several files, or worth tracking:** a normal task file (see `TASK_TEMPLATE.md`). The prompt then only says to read and execute that task file. The task file is the authoritative execution contract, and implementation agents do better with it than with a long ad hoc prompt.
- **Never** one long ad hoc prompt holding many separate edits. Split it into focused prompts, or make it a task file.
- **Subagents:** the prompt tells the implementation agent to follow `rules/ORCHESTRATION.md` and to give each bounded work package (one move, one edit, one validation) to a subagent where its environment supports them. The implementation agent integrates the results and does the steps that need the human's approval (staging, commit, push) and the final report itself. Reference the policy; do not copy it into the prompt. If the agent has no subagents it says so and works in the same small steps. Subagent results are reported, not verified, until the implementation agent checks the consequential ones (for example with `git diff`).

1. **Self-contained.** Put every exact string, path and command in the prompt. Never write "as in my earlier message" or "the text from step 3 of the previous prompt". The agent may not have that text.
2. **One prompt, one change.** Do not bundle unrelated work.
3. **Say which files it may change, and that nothing else may change.** Warn that unrelated uncommitted work may be in the working tree and must be left alone.
4. **First-step guards.** Before moving or editing, check the preconditions (the file is in `~/Downloads`, a target line matches exactly once). If a guard fails: stop and report, do not recreate or improvise.
5. **Numbered short steps.** Exact strings in code blocks. Prefer replacing whole lines or blocks identified by an exact opening phrase.
6. **Checkpoints on long jobs.** After a risky or multi-part step: "show the output, then stop and wait". A long list of edits in one go tends to stall; split it.
7. **Stage by explicit path only.** Never `git add -A` or `git add .`. The prompt requires `git status` and a diff check before committing, and a stop-and-report if anything outside the expected files changed.
8. **Commit and push only with approval.** A prompt the human sends that says "commit and push" is the human's approval for that run. Write it as an instruction the human approves by sending, never as something done on your own authority. If the push is rejected: `git pull --rebase`, recheck, push once, then stop and report. No retry loops.
9. **Make the report its own numbered final step**, not a trailing line: commit hash, final `git status`, the paths touched, and whether subagents were used. Agents that finish the work often stop before an unnumbered report. If the prompt has a delete step (item 11), that step comes immediately before the report so the report can state its result.
10. **Validation.** If you cannot run code yourself, put the check in the prompt (a parse check, a check script, a `git diff`). If you can, validate before delivering.
11. **Delete the prompt when the work is done.** The prompt's second-to-last step deletes the prompt file, and only if every earlier step succeeded: run exactly `rm ~/Downloads/<exact prompt file name>`, then `ls` the same path and expect "No such file". If any earlier step failed or stopped, do not delete it; leave it for the retry. The report (item 9) stays the final step and states the result of the delete step. Proven once on 2026-12-19. In that run the delete step came after the report, so the agent ran it but left it out of its report; hence the order here.

## 4. When the agent stalls or hits a surprise

- A stall (it says what it will do, then makes no tool call, or stops partway) gets a short nudge that holds the exact next command, or a "show me the current state, then stop" prompt. Do not resend the whole job.
- If the agent says the work is done but sends no report, check the repo (on GitHub if you can read it, otherwise ask the human for `git log -1` and `git status`) before nudging. The work is probably complete. Then send a short nudge: `Report now: the commit hash, git status, and git diff HEAD~1 --stat.`
- An agent's report is a claim, not evidence. A hash, a "clean" status or a diff size that does not match what the repo shows means the report is wrong. Trust the repo.
- A surprise (unrelated changes, a guard that does not match, a rejected push, a file that is not where expected) is reported, not fixed on the agent's own judgment. You decide the next step and write a new prompt. Do not tell the agent to discard or commit someone's unrelated work; ask the human.

## 5. Verifying the result

What you can see decides what you may claim:

- If you can read the repo on GitHub, read the pushed commit and confirm the files, the diff and that nothing else changed. Cite the commit hash. Remember a freshly pushed commit may take a moment to appear.
- If you can only see what the human pastes, say so ("review of pasted evidence") and ask for the commit hash, `git status` and `git show --stat`.
- Never say a change was pushed, placed or passed a check unless you saw the evidence.

## 6. After the work

List any files you caused to be created in `scratch`, by full path, marked "safe to delete". Record durable decisions where the project keeps them (`NEEDS_REVIEW.md`, task files, summaries), and close tasks that are finished even when they are only drafts.
