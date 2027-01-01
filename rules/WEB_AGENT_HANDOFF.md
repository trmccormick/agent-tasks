# Web Agent Hand-off: Delivering Files and Writing Prompts for the Implementation Agent

**Status:** Foundational rule (applies to ALL projects)
**Applies to:** Web agents (also called review or planning agents in a chat session) and the implementation agent they are paired with.
**Decided by:** Human project owner (Tracy), 2026-12-18. Updated 2026-12-19: delete-the-prompt step (section 3, item 11). Updated 2026-12-20: summary versus handoff (section 6). Updated 2026-12-21: clarified direct GitHub file writes versus local Downloads hand-offs.
**Model-neutral:** this rule names roles, not models. The web agent may be any model. The implementation agent may be any local or cloud agent, including a small local model.

---

## 0. Select the correct web-agent session packet

Before preparing or dispatching a web-agent session, classify the recipient by the capabilities of that exact session and send only the materials for its assigned role. Follow `WEB_AGENT_SESSION_START.md` as the packet authority:

- **Packet A — supplied-package reviewer:** send only the complete task with its exact filename and the populated reviewer-specific prompt. The reviewer's configured Project/Skill references must provide the current `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md`; verify that setup before dispatch. For re-review, include relevant prior findings and a concise revision summary in the prompt when reconciliation is needed. Do not attach the template or guide. Do not send application-repository URLs or paths, local paths, branches, SHAs, Git status, project wiki/session guidance, source files, runtime details, or access-testing instructions. This reviewer does not validate the live project.
- **Packet B — Git-aware follow-up reviewer:** only after confirming that this exact session can access the actual application repository and relevant project wiki/guidance, send the task, initial disposition and relevant reports, `GIT_AWARE_REVIEW_GUIDE.md`, `REVIEWER_ACCESS_GUIDE.md`, and the repository/revision/wiki details needed for live validation. If access cannot be confirmed, do not call the session Git-aware.
- **Packet C — coordinator/planning agent:** send this handoff rule, the exact canonical prompt/template for the operation, and the project workflow/task-history/status materials needed to coordinate it. Include repository details only when the coordinator's specific operation requires them and its session has that access.

Do not mix the packets or send the coordinator's project context to a package-only reviewer. Capability is session/environment-specific, not inferred from a model or provider name. The same provider may have both package-only and repository-connected sessions. A reviewer must never be asked to perform checks outside its confirmed evidence boundary.

## 1. The pair

A web agent's capabilities are session-specific. Many Free Web agents (including Grok and Claude web in the user's current workflow) can inspect GitHub but cannot write repository files; verify the exact session rather than assuming. GitHub read access is not write access. **ChatGPT with the connected GitHub integration is an explicit exception, including on the Free tier:** it can read and create/update files directly in accessible repositories owned by Tracy's personal GitHub account (`trmccormick`). When Tracy names the personal repository and requests a file change, ChatGPT should perform that edit through GitHub rather than defaulting to a download, terminal command, or implementation-agent hand-off. The GitHub Contents API creates a commit as part of the write; follow GUARDRAILS Rule 26 for the exact authorization boundary. This authority does not extend to WVU/Samvera or other organization-owned repositories without explicit repository-specific authorization. ChatGPT has no local working tree, shell, Docker, or test execution. For sessions without direct write capability, use the appropriate hand-off below. When a read-only web agent identifies a needed change to an authorized personal-repository documentation or tracking file, ChatGPT can apply it directly when the human requests the change. This avoids consuming a local implementation agent such as Qwen for simple repository text edits and preserves local capacity for application code, tests, and work requiring the local environment.

Related: `WEB_AGENT_SESSION_START.md` (role, what you can claim, handing over changes), `rules/GUARDRAILS.md` Rule 26 (shell-based commits/pushes require explicit human approval; its specific GitHub Contents API exception authorizes the named personal-repository file write and its inherent commit) and Rule 28 (never bypass a gitignore boundary).

## 2. How a file reaches the repo

Choose the route by the actual destination and capabilities of this session:

**Direct GitHub file write — personal repositories.** When ChatGPT has a working connected GitHub integration and Tracy requests an exact file change in a repository owned by `trmccormick`, ChatGPT reads the current file, creates or updates it directly through the GitHub Contents API, verifies the resulting file, and reports the exact path and commit SHA. Do not create a download, ask Tracy to copy a file, or route a simple tracking/documentation edit through an implementation agent. The API write creates the commit; this is authorized by the explicit file-change request under GUARDRAILS Rule 26. It does not authorize branches, separate pushes, application implementation, or unrelated edits.

**Local working-tree hand-off — when a local file is actually required.** Use the Downloads procedure below only when the destination is a local working tree, the session lacks authorized direct write capability, or the human explicitly requests a downloadable artifact. In that case:
1. Create the file and deliver it. The human clicks download. **It lands in `~/Downloads`. That is the only hand-off point.**
2. Name the file by its **exact name** and its **exact final path**.
3. The implementation agent (or a command the human runs) **moves** it (`mv`, never copy) from `~/Downloads/<exact name>` to the final path. Nothing is left in `~/Downloads`.

`Downloads` is a hand-off point, not storage. A prompt file delivered there is a hand-off file too, and the prompt deletes it when the work is done (section 3, item 11). Any other temporary file goes in the human's `scratch` folder, as set out in `WEB_AGENT_SESSION_START.md`.

**File names:** only letters, digits, spaces and `. _ -`. No `&`, `#`, apostrophes or parentheses. If a browser adds a number (`name (1).md`) the guard will not find it; the human renames it to the plain name first. Always write the full file name, never a shortened one.

**Replacing an existing file:** back up, then move, then verify, in that order. The prompt names the backup path.

**Gitignored data** (for example a project's JSON data folder): the same `mv` applies, but the human or a command the human runs places the file, backups go to the project's backup folder (Galaxy Game: `_to_delete/<same relative path>` inside the data folder), and the file is **never** staged, committed or force-added.

## 2a. Exact task identity in every prompt

Whenever a prompt reviews, promotes, dispatches, or otherwise acts on a saved task, identify that task by its **complete exact filename** (including date, priority/type, descriptive basename, and extension). Never rely on a shortened title or a path alone. A path may accompany the filename as location information.

Before sending the prompt, verify all of the following against the actual task artifact:

- The filename stated in the prompt matches the attachment or repository file character-for-character.
- The prompt title, objective, background, review questions, project/repository, and requested outcome all describe that same task—not a different task whose name or context appeared elsewhere in the conversation.
- Any prior review report being supplied actually identifies the same complete task filename and reviewed revision. A report for another task is mis-scoped and cannot satisfy this task's review stage.
- The attachment is the complete intended artifact, not merely a similarly named or adjacent task.

If any identity check fails or cannot be established, stop and correct the prompt/package before dispatch. Do not improvise, infer intent from the path, or let a task filename embedded in an otherwise unrelated prompt determine the review scope.

For review prompts, also state the review stage and use the canonical review prompt template. The review criteria must be derived from the named task's objective and scope; do not copy criteria from another workstream.

## 3. How to write a prompt for the implementation agent

The web/planning agent produces the complete prompt artifact; deliver it as a file rather than asking the human to reconstruct it from chat. First choose the existing vehicle that matches the work:

- **Small and single-purpose** (one change, a handful of steps): a short inline prompt is fine.
- **Direct-session work with more than a few discrete steps, required subagents, a prior stall/loop on the same objective, or instructions too long/structured for reliable chat:** produce a downloadable Markdown prompt using `DIRECT_SESSION_TEMPLATE.md`. The human saves/places the artifact once if needed; the receiving agent reads the exact named file from the agreed location, normally ~/Downloads/. This is still the direct-session path, not a third workflow.
  The dispatch is one line: `Read ~/Downloads/<exact file name> and execute it in order.` The agent reads the file by path; the human does not attach it, so it works from workspace-limited chat panels such as VS Code.
- **Larger, independently executable, or worth tracking as a task:** use a normal task file (see `TASK_TEMPLATE.md`). The dispatch then points to that task file; the task file is the authoritative execution contract.
- **Never** make the human copy a long ad hoc prompt from chat into Downloads. Do not use a direct-session prompt file to bypass the formal task workflow when the work is task-sized.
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

- For a short continuation or a stalled step in an otherwise small job, send a short inline nudge with only the exact next command or request to show current state and stop. Do not resend the whole job.
- If a substantial inline assignment stalls or loops on the same objective, the next assignment should be a **new session with a downloadable Markdown prompt file**. The web/planning agent produces the complete file (or identifies its explicit agreed artifact path); the human should not have to re-copy the full assignment from chat. The receiving agent reads the exact named file from the agreed location, normally ~/Downloads/.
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

**Summary or handoff?** A **summary** (`projects/<project>/summaries/`) is a saved point about one specific thing that needs recording for a reason, for example to share with another agent. It can be written at any point in a session. A **handoff** (`projects/<project>/handoffs/<agent>/<date>-<topic>-CLOSEOUT.md`) is written when the session closes and covers the whole session, so the next session can pick up. Use an environment-qualified agent folder where the same provider/model has distinct sessions: Free Web agents use the `-free-web` suffix (for example, `chatgpt-free-web`, `grok-free-web`, or `claude-free-web`); a separate Copilot session uses its own folder (for example, `grok-github-copilot`). Look for the existing folder before choosing a path; never merge different environments' handoff histories or assume a folder from memory. Decided by the human project owner, 2026-12-20.
