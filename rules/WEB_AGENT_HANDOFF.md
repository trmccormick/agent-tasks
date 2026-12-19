# Web Agent Hand-off: Delivering Files and Writing Prompts for the Implementation Agent

**Status:** Foundational rule (applies to ALL projects)
**Applies to:** Web agents (also called review or planning agents in a chat session) and the implementation agent they are paired with.
**Decided by:** Human project owner (Tracy), 2026-12-18.
**Model-neutral:** this rule names roles, not models. The web agent may be any model. The implementation agent may be any local or cloud agent, including a small local model.

---

## 1. The pair

A web agent usually cannot edit the repo, run git or run code. The human works as the go-between, and the **implementation agent is the web agent's hands**: it moves files, edits, runs checks and (when the human approves) commits and pushes. Everything the web agent wants done must therefore reach the implementation agent as a file the human downloads and a prompt the human sends. The web agent writes for the weakest implementation agent it might be paired with.

Related: `WEB_AGENT_SESSION_START.md` (role, what you can claim, handing over changes), `rules/GUARDRAILS.md` Rule 26 (no commit or push without the human's explicit approval in the current session) and Rule 28 (never bypass a gitignore boundary).

## 2. How a file reaches the repo

1. You create the file and deliver it. The human clicks download. **It lands in `~/Downloads`. That is the only hand-off point.**
2. Your reply names the file by its **exact name** and its **exact final path**.
3. The implementation agent (or a command the human runs) **moves** it (`mv`, never copy) from `~/Downloads/<exact name>` to the final path. Nothing is left in `~/Downloads`.

`Downloads` is a hand-off point, not storage. Any other temporary file goes in the human's `scratch` folder, as set out in `WEB_AGENT_SESSION_START.md`.

**File names:** only letters, digits, spaces and `. _ -`. No `&`, `#`, apostrophes or parentheses. If a browser adds a number (`name (1).md`) the guard will not find it; the human renames it to the plain name first. Always write the full file name, never a shortened one.

**Replacing an existing file:** back up, then move, then verify, in that order. The prompt names the backup path.

**Gitignored data** (for example a project's JSON data folder): the same `mv` applies, but the human or a command the human runs places the file, backups go to the project's backup folder (Galaxy Game: `_to_delete/<same relative path>` inside the data folder), and the file is **never** staged, committed or force-added.

## 3. How to write a prompt for the implementation agent

Deliver the prompt as a file, like any other file.

1. **Self-contained.** Put every exact string, path and command in the prompt. Never write "as in my earlier message" or "the text from step 3 of the previous prompt". The agent may not have that text.
2. **One prompt, one change.** Do not bundle unrelated work.
3. **Say which files it may change, and that nothing else may change.** Warn that unrelated uncommitted work may be in the working tree and must be left alone.
4. **First-step guards.** Before moving or editing, check the preconditions (the file is in `~/Downloads`, a target line matches exactly once). If a guard fails: stop and report, do not recreate or improvise.
5. **Numbered short steps.** Exact strings in code blocks. Prefer replacing whole lines or blocks identified by an exact opening phrase.
6. **Checkpoints on long jobs.** After a risky or multi-part step: "show the output, then stop and wait". A long list of edits in one go tends to stall; split it.
7. **Stage by explicit path only.** Never `git add -A` or `git add .`. The prompt requires `git status` and a diff check before committing, and a stop-and-report if anything outside the expected files changed.
8. **Commit and push only with approval.** A prompt the human sends that says "commit and push" is the human's approval for that run. Write it as an instruction the human approves by sending, never as something done on your own authority. If the push is rejected: `git pull --rebase`, recheck, push once, then stop and report. No retry loops.
9. **Ask for a report you can verify:** commit hash, final `git status`, the paths touched.
10. **Validation.** If you cannot run code yourself, put the check in the prompt (a parse check, a check script, a `git diff`). If you can, validate before delivering.

## 4. When the agent stalls or hits a surprise

- A stall (it says what it will do, then makes no tool call, or stops partway) gets a short nudge that holds the exact next command, or a "show me the current state, then stop" prompt. Do not resend the whole job.
- A surprise (unrelated changes, a guard that does not match, a rejected push, a file that is not where expected) is reported, not fixed on the agent's own judgment. You decide the next step and write a new prompt. Do not tell the agent to discard or commit someone's unrelated work; ask the human.

## 5. Verifying the result

What you can see decides what you may claim:

- If you can read the repo on GitHub, read the pushed commit and confirm the files, the diff and that nothing else changed. Cite the commit hash. Remember a freshly pushed commit may take a moment to appear.
- If you can only see what the human pastes, say so ("review of pasted evidence") and ask for the commit hash, `git status` and `git show --stat`.
- Never say a change was pushed, placed or passed a check unless you saw the evidence.

## 6. After the work

List any files you caused to be created in `scratch`, by full path, marked "safe to delete". Record durable decisions where the project keeps them (`NEEDS_REVIEW.md`, task files, summaries), and close tasks that are finished even when they are only drafts.
