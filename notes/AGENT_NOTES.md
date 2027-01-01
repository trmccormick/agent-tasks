# Agent Notes

Model- and tool-specific facts live here and nowhere else. The universal docs (session starts, `SESSION_CLOSEOUT.md`, `rules/GUARDRAILS.md`) do not name models.

- Everything here is guidance, not a rule (MAG-5). The human chooses the agent at dispatch; there is no fixed routing ladder (MAG-3).
- Evidence is **REPORTED** (stated by the human or taken from an older doc) unless an entry says otherwise.
- Entries are dated and append-only. When a fact changes, add a new entry that says which one it supersedes. The planning agent archives old entries with a note; it does not silently delete them.

---

## Current stack (as of 2026-10-09)

| Agent | Where and how | Notes |
|---|---|---|
| Local Qwen | Copilot's local-model feature, served by Ollama on the Ryzen 7 and the M4 MacBook | qwen3.6 in use (27B and 35B sizes exist for qwen3.6 only); qwen3.8 in testing. The 2014 and 2018 laptops run no models; they connect to those two machines. |
| Claude (web) | Chat session; reads the public repos by calling `add_repo` and cloning (plain GitHub URLs and `gh` are blocked in the session). Cannot write to the repo unless GitHub is linked to the account | Planning and review. No shell on the project machine, Docker or tests. See the 2026-10-09 entry on where work goes. |
| ChatGPT (web) | Chat session with connected GitHub integration: can read and directly update files in accessible personal repositories. No local shell, local working tree, Docker or test execution | For repositories owned by Tracy's personal GitHub account (`trmccormick`), including `agent-tasks`, directly creates/updates named files when Tracy requests the repository, path and action. GitHub Contents API writes create a commit; they do not provide an uncommitted local edit. This authority does not extend to WVU/Samvera or other organization repositories without separate, explicit repository-specific authorization. |
| Grok (web only) | Chat session; Copilot access was removed | Preferred for Galaxy AI Manager design work, but usable like any web agent. |
| Gemini | Not re-confirmed | Earlier: document analysis, design passes, adversarial task review. |
| Perplexity | Not re-confirmed | Earlier: research handoffs. |
| Continue | Obsolete | Replaced by Copilot's local-model feature. |

---

## 2026-10-09 — Local Qwen stalls and how to recover

Seen again on the Galaxy C2 session. Qwen narrates what it is about to do without making a tool call, or repeats the same search or check. It works best with one step per prompt. Recovery, in order:
1. Send a short redirect that names the single next action, says not to repeat earlier checks, and says what to report and where to stop. A redirect drafted by ChatGPT worked on the C2 session.
2. If it keeps stalling, write a short state note and start a fresh session. A fresh session has cleared stalls before.

## 2026-10-10 — Local Qwen closeout reached into another session's files

Given the earlier `SESSION_CLOSEOUT.md`, a Qwen closeout on the Galaxy C2 session started to archive another session's untracked drafts (the paused transit-engine work) as "stale". The human stopped it before it acted. The rest of that closeout was scoped correctly: the status entry went in the right project file, it staged explicit paths, and it listed the other files as preserved. The revised `SESSION_CLOSEOUT.md` (section 0) limits closeout to the session's own task work, and maintenance of everything else belongs to the planning agent with the human. When dispatching a closeout to Qwen, name the files the session changed, or tell it to list candidates and wait. Sessions are often paused by usage limits and resumed later, so a task in `active/` or an untracked file with no closeout entry is not abandoned.

## 2026-10-10 — Local Qwen closeout, second run: scoped files, risky git commands

After the section 0 rewrite, a Qwen closeout (Galaxy C2) kept to its own files and staged explicit paths (`f0317b2`: `status.md` and the C2 task file). Reported in its log (REPORTED, not re-run): it ran a plain `git pull origin main` on a dirty tree, then `git stash` twice and `git stash pop` once. The first stash, which held two modified transit summary files, was probably not restored. Check `git stash list` on that machine. It also moved C2 into `completed/` while two other copies existed (`active/`, `backlog/asset-ui/`) and did not report them, and its status entry said "closed out" while a review was pending. `SESSION_CLOSEOUT.md` section 0 now forbids stash, reset, checkout, restore, clean and plain pull during closeout, and requires stopping on duplicate copies. Nothing was lost as far as is known.

## 2026-10-10 — Local Qwen on Galaxy C3: looped, then closed out with gaps

Seen in the C3 session log (REPORTED, checked against origin where noted). Qwen read the same spec file range about ten times and said it would continue without acting, until the human told it it was repeating itself; it then recovered. It committed galaxyGame `b816d8e` and agent-tasks `359e490` (VERIFIED on origin) and staged only its own files. Gaps: it ran `git reset HEAD` on paths another session had staged (including that session's task move), which changes that session's index; it never wrote its C3 `status.md` entry and did not say so; it ran RSpec through `| tail -80` where `projects/galaxy_game/SESSION_GUIDANCE.md` requires a log-file redirect; it triple-added `completed_date` to the task's front matter; it marked "catalog render displayed" as met on stubbed tests and did not run the check its own plan listed ("verify with actual RH-400 data"). Two sessions were using the same agent-tasks working tree at once, which is how another session's staged changes ended up in the closeout. `SESSION_CLOSEOUT.md` section 0 now covers staged changes by other sessions and 1b item 8 covers a missing status entry.

## 2026-10-11 — Infrastructure and budget facts that supersede the June routing docs

Stated by the human on 2026-10-11 (REPORTED, not re-verified), plus the home-server README as summarized from its GitHub page.
- **Pi 4 home server:** the reload has not happened. It still runs as a microserver and is not broken, only due a refresh. Low priority. Its plan lives in the separate `trmccormick/home-server` repo (Docker Compose; the README lists DuckDNS, Jellyfin, Samba, Pi-hole and Portainer, plus NUT for UPS shutdown).
- **Open WebUI aggregator:** abandoned in the current plan. The home-server README does not mention Open WebUI or Ollama. This supersedes the "Current State Notice" and "Pending Infrastructure" statements in `ROUTING_LOGIC.md`.
- **Copilot budget:** the target is at most about 25% of the budget per week, which fits a month, and spending whatever premium is left as month end approaches. This supersedes the "15% per week, 60% per month" figures in `rules/AGENT_ROUTING.md` and the thresholds in `docs/COPILOT_BUDGET_MANAGEMENT.md`. The Copilot plan itself is unchanged, and Claude Haiku is still the go-to premium model, but the human notes this changes often, so treat the model as a snapshot as of 2026-10-11 and ask before relying on it.

## 2026-10-09 — Where work goes

Direct file edits by Claude (web) are often more efficient than dispatching Qwen for single-file text edits. Use Qwen when the job needs a live repo check, Docker or a test run. Claude can read the public repos (`agent-tasks`, `galaxyGame`) directly when they are attached to the session.

## 2026-10-09 — Grok

Galaxy Game AI Manager design work has usually gone to Grok. That is a development preference, not an assignment; Grok can be used for other things like any other web agent. The AI Manager design constraints themselves are in `projects/galaxy_game/SESSION_GUIDANCE.md`, section 8, so any agent doing that work gets them.

## 2026-10-09 — Older model and routing docs (historical)

These predate this file, are dated May–June 2026 and describe the Qwen3.5 era. They have not been reconciled with this file. Where they disagree, this file is more recent.
- `ROUTING_LOGIC.md` (2026-06-17) and `rules/AGENT_ROUTING.md`
- `docs/MODEL_SYSTEM_SELECTION_GUIDE.md` (2026-06-06)
- `docs/COPILOT_BUDGET_MANAGEMENT.md` (2026-05-31)
- `projects/galaxy_game/AGENT_ASSIGNMENT_GUIDE.md` (2026-06-01)
- `docs/ollama_copilot_agent_template.md` (undated)

## 2026-07-08 (carried over) — Ollama configuration and Copilot tool-use failures

From the former Galaxy context file (archived verbatim at `projects/galaxy_game/archive/GALAXY_GAME_CONTEXT-2026-07-08.md`, sections "Multi-Agent Hardware Setup" and "Known Tool Use Failure Modes"). Not re-verified.
- Reported configuration rule: base tags plus `/set nothink` in Modelfiles; never set `num_ctx` explicitly.
- The same file's failure table tells the reader to restore the context length in Ollama's settings after an update reset it. The two statements are in tension. Check which is current before relying on either.
- The failure table covers tool calls printed as text, "Response too long", "Response contained no choices", `ERR_EMPTY_RESPONSE`, version-mismatch warnings and agents looping on task-file edits. Read the archived file for the symptoms and fixes.

## 2026-07-08 (carried over) — Image generation

From the former `CLAUDE_SESSION_START.md` (removed in `a74b5f3`; see git history). Not re-verified.
- ChatGPT image-generation session time is limited. When asset work comes up, check early what can be generated that day and plan around it.
- Asset creative direction is driven by the human with ChatGPT: prompt refinement, style, and the ChatGPT vs Gemini comparison. Claude's part is to record design decisions, flag real data or architecture inconsistencies, and cross-check claims against the files when asked. It does not second-guess creative direction.


## 2026-12-04 — Qwen often serves as planning agent

Current operating observation (REPORTED by the human, 2026-12-04):
- Qwen often acts as the planning agent because its local environment gives it visibility across the relevant repositories, files, and project state.
- That makes Qwen a useful coordination and repository-awareness resource; it does not make planning an exclusive Qwen role.
- Qwen may also perform reviews, implementation, final readiness checks, or other assigned work. Likewise, another capable agent may plan or coordinate when its access and context are sufficient.
- Use actual session capabilities and available evidence to decide assignments. Do not assume every Qwen session has identical access, or that other models cannot plan.

This is an operating observation and current preference, not a fixed routing rule.

## 2026-12-04 — Current preference for final readiness checks

The final readiness-check and promotion workflow is model-agnostic. The human chooses the agent/session for each handoff; model names are not workflow requirements.

Current operating preference (REPORTED by the human, 2026-12-04):
- Most of the time, use a **new Qwen session** for the final readiness check and promotion.
- Sometimes, give the final-pass prompt to the **agent already running the planning session**.
- Another model or agent may be used when appropriate; reassess as models and capabilities change.

This is a current preference only, not a fixed routing rule. In every case, the final-pass handoff itself authorizes the designated checker to promote the task on PASS, with no second approval required.


## 2026-12-04 — Reassess model assignments when work stalls

Current operating guidance (REPORTED by the human, 2026-12-04):
- The human chooses models/tools based on the task, how quickly the result is needed, availability, cost, and observed progress.
- If Qwen or another assigned model struggles, stalls, or produces weak results, consider switching to another model or tool rather than retrying indefinitely.
- Difficulty may indicate that the task needs to be split into smaller bounded pieces, or that it is too broad or complex for the local model currently being used. It may also reflect missing context/access, a model/tool mismatch, or accumulated session context.
- Diagnose the likely cause before choosing a response: switch to a better-fitting or stronger model, use another environment with the required access, supply missing evidence, start a clean session when context is the issue, or decompose/replan the work.
- This is not a Qwen-only rule. Apply the same reassessment to any agent, model, or tool.

This is a flexible operating principle, not a fixed model ranking or mandatory escalation sequence.



## 2027-01-01 — Free Web and direct GitHub write capability

The human clarified that Free Web agents and GitHub Copilot/local agents are separate environments, and that the same provider/model may appear in more than one environment. This is a reported capability snapshot; verify each session rather than treating it as a permanent provider-level property.

- **ChatGPT Free Web with the connected GitHub integration** can directly create and update authorized files in accessible personal repositories owned by `trmccormick`, including `agent-tasks`. This is useful for applying documentation, task-tracking, and workflow changes surfaced by other agents. The GitHub Contents API write creates a commit. ChatGPT does not thereby gain a local working tree, shell, Docker, or test execution.
- **Grok and Claude Free Web** are not able to update repository files in the user's current workflow. They can still provide research and review; when they identify a needed change, ChatGPT can make the explicitly requested authorized GitHub edit directly rather than spending local Qwen capacity on simple documentation work.
- **Gemini and Perplexity Free Web** remain separate web-review/research sessions. Verify actual GitHub visibility and any connected tools in the session; do not infer write capability.
- Keep environment-specific handoff histories separate. Use the `-free-web` suffix for Free Web sessions (for example, `chatgpt-free-web`, `grok-free-web`, `claude-free-web`); use a distinct folder for the same provider/model used through GitHub Copilot.
- This division preserves local Ollama/Qwen capacity for code implementation, local workspace operations, tests, and execution that require those tools. It is a workflow efficiency preference, not a restriction on assigning other work when their capabilities fit.


## 2026-12-21 — ChatGPT direct GitHub write authority clarified

The human explicitly confirms that ChatGPT's connected GitHub integration is intended to write directly to Tracy's personal GitHub repositories; this is a core reason the `agent-tasks` repository is maintained on that account. This supersedes any interpretation that ChatGPT must hand every repository edit to a local implementation agent or ask Tracy to apply it manually.

- For repositories owned by Tracy's personal GitHub account (`trmccormick`), ChatGPT should use the connected GitHub integration to create or update the exact repository files when Tracy names the repository/file and requests the edit. For `agent-tasks`, this is the expected workflow for authorized tracking and workflow-document changes.
- A direct GitHub Contents API write creates a Git commit as part of the operation. A clear instruction to create or update the named file in the named personal repository authorizes that file-level API write and its inherent commit; do not ask for a redundant separate "yes, commit" confirmation. Do not interpret it as authorization to push separately, create branches, deploy, or modify unrelated files.
- This standing authority is limited to repositories owned by `trmccormick`. It does **not** grant write authority over WVU, Samvera, employer, client, or other organization-owned repositories. Those require explicit authorization for the specific repository and action.
- ChatGPT still has no access to Tracy's local working tree, local shell, Docker, or test execution. Be clear that a GitHub API update is a committed remote change, not an uncommitted local working-tree edit.

## 2026-12-21 — Observed web-agent capability profiles and workflow audit

This entry records the concrete session setups discussed and exercised on 2026-12-20/21. It is a capability snapshot, not a permanent model-routing ladder. The human selects the agent at dispatch. Re-check the actual tools, repository access, supplied materials, and permissions in the specific session before assigning work. A provider may have multiple session types with different capabilities.

| Agent/session as observed | Confirmed or reported capability boundary | Correct workflow use |
|---|---|---|
| **Copilot web reviewer** | Treated as supplied-package-only for the external draft-review workflow; cannot be assumed to discover private repository materials or project files. | Packet A only: complete task, current root template, canonical supplied-package review instructions, and any reviewer-specific references. No Git paths, branches, SHAs, worktree, source, or runtime checks. |
| **Perplexity web reviewer** | No GitHub access was confirmed in the December 20 review setup; supplied-package review only. | Packet A. Supply the complete evidence it needs. Do not ask it to validate private repository state. |
| **Gemini web reviewer** | Supplied-package-only in the December 20 setup. Its configured reference bundle was recorded as REVIEW_AGENT_GUIDE.md, workflows/task-review/REVIEW_WORKFLOW.md, docs/reviews/REVIEW_REPORT_TEMPLATE.md, docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md, and docs/web-agents/WEB_AGENT_ROLES.md. This bundle is session/configuration-specific; the current canonical review README and prompt govern if references differ. | Packet A. Include the full task and current root TASK_TEMPLATE.md; for re-review include prior reports and a finding-by-finding revision summary. Do not send repository/runtime material. |
| **Claude web session** | A recent session could read the relevant GitHub repositories, but had no local shell, Docker, or test execution and was not authorized to implement, dispatch, commit, or push. These were observed limits of that session, not assumptions about every Claude session. | Suitable for repository-aware planning/review only when the current session confirms repository and wiki access. Keep implementation and local validation with an environment that actually has those tools. |
| **Grok web session** | Copilot access had been removed; Grok was used as a read-only GitHub reviewer/auditor. The December 20 audit prompt was tightened to GitHub URLs and repository-relative paths only, one pinned main commit snapshot, no local paths/checkouts/terminal assumptions, evidence URLs/paths/line references, and stop if GitHub access fails. | Packet B/read-only audit only after confirming GitHub access in that session. Never infer local shell or project-machine access. No edits, commits, pushes, branch changes, or dispatches during an audit. |
| **ChatGPT web with connected GitHub integration** | This session can read and write accessible personal repositories through GitHub Contents API. It has no local working tree, shell, Docker, or test execution. Direct file-write authority is limited to the trmccormick personal repositories under GUARDRAILS Rule 26; it does not grant WVU/Samvera organization-repository write access. | Coordinator and repository-documentation work. For an explicitly requested file change in a personal repository, edit and verify the remote file directly; do not create a Downloads hand-off. For organization repositories, obtain the specific authorization and use an actually available authorized route. |
| **Local Qwen/Ollama or other local executor session** | Capabilities depend on the machine, workspace, model/runtime integration, and tools actually exposed to that session. Do not assume every local model session has the same repository, shell, Git, Docker, or subagent access. | May plan, inspect, implement, or execute bounded subagent work only to the extent the actual session supports it and the task authorizes it. Use the capability/access preflight; do not assign by model name alone. |

**Project-specific review sequence:** for WVU/Samvera initial external draft reviews, the standing order is Copilot first, then Perplexity, then Gemini. This is a project workflow sequence, not a claim that those products have identical skills or capabilities. A Git-aware follow-up is a separate stage and must use a session whose actual application-repository and wiki access has been confirmed.

**Grok workflow-audit outcome (2026-12-20):** the end-to-end audit returned **PASS WITH MINOR ISSUES** after the governance cleanup. Its only concrete defect claim was that a root PLANNER_ROLE_BOUNDARIES.md remained. A direct check of the live GitHub tree showed the root file absent (404), the replacement preserved under archive/historical/PLANNER_ROLE_BOUNDARIES-root-2026-12-21.md with an archived/non-policy banner, and docs/PLANNER_ROLE_BOUNDARIES.md explicitly marked historical/non-authoritative. The root-file finding was therefore a false alarm; no corrective edit was needed. The audit snapshot/cleanup is recorded in projects/agent-tasks/handoffs/chatgpt-free-web/2026-12-20-CHATGPT-FREE-WEB-CLOSEOUT.md.

**Operating rule:** capability profiles are evidence to help select and configure a session, not permission grants and not permanent assignments. Before every handoff, record the actual session's role, tools, repository/wiki visibility, permitted actions, evidence boundary, and expected output. Send Packet A, B, or C accordingly; do not combine them or leak Git-aware context into a package-only review.

## 2026-12-21 — Review-agent setup and Git-aware fallback clarified

The human reconfirmed the configured two-stage review workflow. These are setup-specific operating facts, not a fixed model-routing ladder; verify the actual session and follow the project guidance.

**Packet A — independent supplied-package draft reviewers:**
- **Copilot (web), Perplexity (web), and Gemini (web)** are three distinct reviewer sessions. Each has its own configured review skills/reference setup. Each review applies the supplied complete task, current root `TASK_TEMPLATE.md`, canonical review guide/instructions, its own configured reviewer skill/reference materials, and its own knowledge.
- Do not treat Copilot (web) as GitHub Copilot (VS Code). Do not assume the three web reviewers have identical skill bundles or access.
- For WVU/Samvera initial external draft reviews, preserve the sequence: **Copilot (web) → Perplexity (web) → Gemini (web)**. This is project-specific.
- **One GO from any one of the three is sufficient** to advance to the separate Packet B Git-aware review. Do not require unanimous GO. Follow the configured sequence until the first GO unless the human requests broader coverage.

**Packet B — Git-aware follow-up:**
- For a public application repository, use **Grok (web)** or **Claude (web)** when the specific session can access the repository and relevant project wiki/guidance.
- If those web sessions are unavailable, use **GitHub Copilot (VS Code plugin)** with the pulled local application-repository checkout. This is a distinct environment from Copilot (web). Any model available through the configured VS Code plugin may be used, including available premium agents and configured local/network Ollama models; the VS Code workspace and its tools provide the repository access, not the model identity.
- GitHub Copilot (VS Code) can inspect the local working tree, including uncommitted changes. The reviewer must record the resolved checkout path, branch, HEAD commit, and working-tree status, and clearly distinguish committed content from uncommitted changes. Do not imply the checkout matches origin or another machine unless checked.
- For private repositories or unavailable web access, use the VS Code local-checkout route when available. If no independent session can inspect both the application repository and relevant project wiki/guidance, stop and report the access gap.

All Packet B reviewers remain read-only for the review assignment. A GO at either review stage is a review disposition only; it does not itself authorize task promotion or implementation.
