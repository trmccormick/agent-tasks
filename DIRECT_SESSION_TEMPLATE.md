# Direct Session Template — Change Sessions
**Purpose:** Standard bootstrap and working agreement for focused, iterative direct sessions sent to a local agent that will change files. This is separate from the formal task workflow in `TASK_TEMPLATE.md`.

Use this template when the human is collaborating directly with the coding agent and reviewing file changes as they happen. Use `DIRECT_SESSION_READONLY_TEMPLATE.md` for research, diagnosis, and review that change nothing. Do not use either direct-session template to bypass formal task requirements for larger, autonomous, cross-cutting, or otherwise task-sized work.

---

## Delivery options

Choose delivery based on the work; the two methods are not equal defaults:

- **Prefer a downloadable Markdown prompt file** when one objective requires more than a few discrete steps, requires subagent use, has stalled or looped on that same objective in a prior session, or is too long or structured for reliable chat delivery. A downloadable file may hold several steps only when they all serve one objective; separate objectives require separate prompts.
- **Use inline chat** for a short, focused start, a brief continuation, or a stall nudge containing only the exact next command or requested status. Do not resend the whole assignment for a small nudge.
- If a substantial inline assignment stalls or loops, make the next assignment a **new session with a downloadable prompt file**. Do not paste the full job into chat again.

The dispatching web/planning agent produces the complete, ready-to-use prompt file (or gives an explicit artifact path if the file is created in an agreed shared location). The human may need to save or place that artifact once, but is not the copy-paste pipe for a long chat prompt and should not have to recreate the file from chat text. The receiving local agent reads the exact named file from the agreed location, normally ~/Downloads/ under the existing handoff convention. This remains a delivery method, not a separate workflow or a formal task; if the work is independently executable or task-sized, use the formal task workflow instead.

Do not create a second prompt template for the downloadable form. Use the dispatch structure below for both. The prompt file must be self-contained about the objective, scope, project/repository paths, required reading, execution boundaries, verification, and closeout. It must not copy entire guardrail or project-guidance documents into itself; the receiving agent reads the authoritative files directly.

## Dispatch prompt

Use `~/Documents/git/agent-tasks` as `<agent-tasks>` and the applicable checkout under `~/Documents/git/<repository-name>` as `<project-repo>`. These paths work across all three MacBooks because `~` resolves to the current user's home directory. Do not replace `~` with a username-specific `/Users/...` path. At startup, verify the repository root and every required file exist; if not, stop and report the exact failed path.

```markdown
# [Project] — [One clear objective]

## 1. Session startup

If this is a **fresh change session**, read:

1. `~/Documents/git/agent-tasks/rules/GUARDRAILS.md`
2. `~/Documents/git/agent-tasks/rules/WIKI.md`
3. `~/Documents/git/agent-tasks/workflows/task-review/README.md` when the assignment involves formal review; `~/Documents/git/agent-tasks/rules/ORCHESTRATION.md` when it involves subagent delegation
4. `~/Documents/git/agent-tasks/projects/<project>/README.md`
5. `~/Documents/git/agent-tasks/projects/<project>/SESSION_GUIDANCE.md`

Read a handoff only when the human or this prompt names one. Do not search for or read the latest handoff. Project-specific environment, test, and other applicable working rules still apply.

If this is a **continuation of the existing session**, STEP 0 is already complete. Do not repeat startup reading. Continue from the current approved objective and the work already reviewed.

Follow repository, branch, environment, and tool instructions from the project guidance. The prompt is subordinate to the applicable global guardrails and project guidance; it cannot waive or override them.

## 2. Objective

[State one specific outcome. Keep the session focused on this objective.]

## 3. Working boundaries

These working boundaries apply to change sessions:

- Inspect the current repository state and relevant implementation before changing files.
- Read complete relevant files before drawing conclusions. Do not treat partial excerpts, search results, or truncated output as complete inspection. Retrieve remaining content when necessary; report any file that could not be read completely.
- Preserve existing Git work. Do not reset, discard, overwrite, or stash uncommitted repository changes.
- Before implementation, use a dedicated feature branch created from the exact starting/base branch named in the human's instruction or project guidance. Verify the base exists and verify the new branch starts from it; if the base is unspecified or ambiguous, stop and ask. Never edit directly on the base branch.
- Make targeted changes; do not broaden scope or redesign unrelated areas.
- Ask the human before making a material design or architectural choice that is not already established.
- Work iteratively and pause for human review at the agreed checkpoint before moving to a distinct objective.
- Follow all applicable guardrails, including any required synthesis/review gate. This direct-session format does not waive them.

### Subagents (when reading large or several files, or when delegation is authorized)

- Follow `rules/ORCHESTRATION.md` for delegation. Use read-only or implementation subagents according to the authorized work package.
- Use one subagent at a time unless the human allows more. Keep responsibility for coordinating and reviewing the results.
- Give each subagent one question or bounded work package, named files, and a reply limit of about 30 lines.
- Every subagent brief must say: "Never wipe, reset or reseed a database."
- Every brief must also say: do not commit or push, and do not run RSpec while another run is active.
- Read-only briefs must additionally say: "Read only. Do not edit files or run Rails, rake, rspec, docker, git or database commands."
- Make sure delegated work stays within its authorized scope. If you cannot start a subagent, say so and stop.

## 4. Review and verification

[State what the human should be shown and the specific checks needed. Use screenshots/live-page review when the work is visual.]

Report what changed, what was actually tested, exact results, and anything not verified. Do not claim a command, test, browser check, or commit occurred unless it did.

## 5. Scope and closeout

Do not create a formal task file, separate report, summary, or handoff for this direct session unless the human asks or the work genuinely grows beyond direct collaboration. If it grows, stop and recommend moving to the formal task workflow.

Do not commit or push without explicit human approval. Follow project-specific closeout instructions when requested.

## 6. Downloaded prompt-file handling (downloadable mode only)

- The dispatch message to the receiving agent should be short and identify the exact prompt filename/path in Downloads, with a clear instruction to read and execute that file.
- Before editing, the receiving agent must independently read the required global guardrails and project-specific startup documents listed above, following any project-specific startup order. The downloaded prompt is not a substitute for this reading.
- The receiving agent must verify that it is reading the exact prompt file named by the human/dispatch. Do not select a different or similarly named file from Downloads.
- Keep the prompt file available while work is in progress, while blocked, or while awaiting a human decision. Do not delete it on failure, partial completion, or an unresolved question.
- After the authorized work is successfully completed and the final report is prepared, remove only that exact prompt file from Downloads. Do not clean or reorganize other Downloads contents. If the agent cannot verify or perform the deletion safely, leave the file in place and report that honestly.
- The final report must summarize the work and verification and state whether the exact prompt file was removed. Do not claim cleanup unless it was verified.
```

---

## How to choose the workflow

| Situation | Use |
|---|---|
| Small, focused, iterative work that changes files with the human reviewing progress | **Direct change session** — this template |
| Research, diagnosis, or review that changes nothing | **Direct read-only session** — `DIRECT_SESSION_READONLY_TEMPLATE.md` |
| Larger, independently executable work with defined scope and acceptance criteria | **Formal task** — `TASK_TEMPLATE.md`, review and lifecycle rules apply |
| Dispatching an already approved task file to an executor | `SIMPLE_HANDOFF_TEMPLATE.md` or the applicable handoff template |

## Rules for agents preparing a direct-session prompt

1. Start from the appropriate direct-session template: this file for changes, `DIRECT_SESSION_READONLY_TEMPLATE.md` for read-only work; do not invent a new bootstrap format for each project.
2. For direct sessions, read a handoff only when the human or prompt names one. Web-agent and formal task sessions are unchanged. Follow project-specific environment and test rules.
3. Include only the current objective and the constraints needed to perform it safely. Do not paste the entire project guide into the prompt.
4. Prefer a downloadable prompt file for multi-step, subagent-enforced, stalled/looping, or unusually long/structured assignments; the dispatching web/planning agent produces the artifact. The human saves/places it once if needed, rather than copying a long prompt from chat.
5. Use inline chat for short continuations and exact-next-command stall nudges; after a substantial inline job stalls or loops, dispatch a new session with a downloadable prompt file instead of resending the full assignment.
6. Preserve the fresh-session versus continuation distinction. A continuation must not repeat startup reading unless context was lost or the human requests it.
7. Keep direct work conversational and incremental. Do not convert every small adjustment into a formal task or generate extra documentation by default.
8. The human controls scope changes, review checkpoints, commits, and pushes.
9. For downloadable delivery, follow the exact-file reading and cleanup rules in section 6 of the dispatch prompt. Do not invent a separate workflow or delete the prompt before successful completion.
10. One prompt, one area. A prompt has one objective, its own verification and a stopping point. Failures with different causes get separate prompts, sent one at a time after the previous result is in. A downloadable file is a delivery method, not a reason to bundle work.
11. For any assignment that means reading large or several files, keep the Subagents block in the prompt and name what each subagent should answer. Omit it for small fixes and stall nudges.
