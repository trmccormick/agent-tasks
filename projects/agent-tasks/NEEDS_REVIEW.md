# Needs Review

Short-list of items flagged for Claude (planning review) or human decision.
Implementation agents: add an entry here instead of just noting something in status.md when an escalation trigger below fires. Only OPEN entries live in this file. When an entry is resolved and any doc edits it called for are committed, move the whole entry, unchanged, to `projects/agent-tasks/archive/NEEDS_REVIEW-archive-YYYY-MM.md` (month of resolution, created on first use). Do not leave RESOLVED entries or RESOLVED addenda here. Entries are moved, never deleted. This file should stay small.

---

## Escalation triggers — add an entry here when:

- A workflow procedure produces consistent friction across 3+ sessions (e.g., handoff file proliferation)
- A tool or pattern is working well but needs documentation for future adoption
- A session discovers a gap in guidance that would help future sessions avoid debugging
- Two projects use contradictory patterns for the same task type (standardization needed)
- A procedure worked well — add an entry to recommend it for adoption elsewhere

---

## Entry template

### [DATE] — [topic]
**What happened**: 
**Observed in**: [project/session]
**What I already checked**: 
**What needs a second opinion**: 
**Status**: OPEN / RESOLVED (date + how)

---

## Current entries

### 2026-12-19 — Claude review/tuning: direct-session downloadable prompt workflow

**What happened**: A direct interactive execution pattern worked well in testing: Claude prepared a downloadable Markdown prompt, the user gave Qwen a short instruction to read and execute that exact file from Downloads, and Qwen performed the work. The intended follow-up is for Qwen to remove only that prompt file after successful completion. The existing `DIRECT_SESSION_TEMPLATE.md` and Guardrails Rule 13b already define direct sessions, but assumed inline prompt delivery and did not specify this file-based transport and cleanup behavior.

**Observed in**: agent-tasks workflow discussion and direct Qwen execution testing, 2026-12-19.

**What I already checked**:
- VERIFIED: `DIRECT_SESSION_TEMPLATE.md` already distinguishes direct sessions from formal tasks, includes a prompt structure, and requires fresh-session startup reading of global and project guidance.
- VERIFIED: `rules/GUARDRAILS.md` Rule 13b already defines direct sessions, formal tasks, and approved-task handoffs as separate modes.
- VERIFIED: root `README.md` already points agents to Rule 13b and `DIRECT_SESSION_TEMPLATE.md`.
- VERIFIED: `prompts/README.md` indexes other dispatch/review templates but did not list the direct-session template.
- VERIFIED: the current agent-tasks project README contains older audit-only/approval language and legacy workspace assumptions that may conflict with current authorized workflow maintenance; this was not changed as part of the initial narrow implementation.

**What I changed for the initial usable workflow**:
- Extended `DIRECT_SESSION_TEMPLATE.md` to support inline and downloadable Markdown delivery using one shared structure, explicit required reading, exact-file handling, and safe cleanup only after successful completion.
- Updated Guardrails Rule 13b to establish downloadable prompt files as a delivery method—not a new workflow—and require independent reading of applicable guardrails and project guidance.
- Added concise pointers in the root README and `prompts/README.md`.
- No formal task lifecycle, reviewer sequence, or approval gate was added to direct work. Existing repository safety rules remain in force.

**What needs a second opinion (Claude)**:
1. Review the modified template and Rule 13b for contradictions with other global rules, especially the prompt/template-first procedure, session-start files, local-agent capabilities, and repository/branch safety requirements.
2. Determine whether `projects/agent-tasks/README.md` should be updated or retired/consolidated: it still says workflow changes require a separate approval/task after audit, hardcodes one machine's absolute path, and contains older task/synthesis requirements. Reconcile it with current governance without weakening the read-only-audit principle where it still applies.
3. Check `WEB_AGENT_SESSION_START.md`, `PLANNING_AGENT_SESSION_START.md`, `AGENT_SESSION_START/PLANNING_LOCAL.md`, and any relevant agent startup instructions for missing or conflicting references to direct sessions and required guardrail reading.
4. Confirm whether cleanup should occur after successful execution and report preparation (current wording), or after the user has reviewed the report; preserve the rule that incomplete/blocked work retains the prompt.
5. Check whether project-specific `SESSION_GUIDANCE.md` files need a short pointer to the shared direct-session workflow, without copying global instructions into each project.
6. Verify that root README, `prompts/README.md`, Rule 13b, and `DIRECT_SESSION_TEMPLATE.md` have one consistent terminology and clear workflow-selection guidance.

**Scope boundary**: This is a review/tuning request for Claude. Do not redesign the formal task workflow, create a second direct-session template, or make unrelated changes. Preserve the distinction between global rules and project-specific session guidance. Claude should inspect the actual current files and propose/implement only the narrowly justified reconciliation, then report the diff and any unresolved decisions.

**Priority**: MEDIUM — improves a working direct-execution pattern and prevents confusion with formal task dispatch.

**Status**: OPEN — initial documentation changes are on `main`; Claude review/tuning remains pending.

---


### 2026-10-13 — Handoff file lifecycle undefined
**What happened**: During Hyku 7.2.0 upgrade session, three intermediate handoff files accumulated (`2026-10-13-HYKU-7.2.0-*` variations). No guidance on consolidation, archiving, or which one is "the real" handoff for next session.
**Observed in**: wvulibraries_knapsack project, implementation session
**What I already checked**: SESSION_CLOSEOUT.md (no consolidation guidance); SESSION_GUIDANCE.md (no handoff lifecycle); galaxy_game NEEDS_REVIEW.md (no equivalent friction reported)
**What needs a second opinion**: (1) Should SESSION_CLOSEOUT.md add a "Handoff Consolidation" step? (2) Should handoff template have a "NEXT SESSION" section? (3) Should old intermediate handoffs be archived or deleted (and when)?
**Priority**: MEDIUM — affects all future multi-session projects
**Status**: OPEN

### 2026-10-13 — SESSION_GUIDANCE checklists missing for routine tasks
**What happened**: Added "Hyku Submodule Upgrades (7.2.0+ specific)" architectural gotchas to SESSION_GUIDANCE, but no actionable checklist. Future sessions will repeat same debugging steps.
**Observed in**: wvulibraries_knapsack project, implementation session
**What I already checked**: Current SESSION_GUIDANCE has "Critical Rules" + "Testing Constraints" + "Known Gotchas" sections (all prose, no checklists); galaxy_game PROJECT_GUIDANCE includes checklists for celestial body definition and contract creation
**What needs a second opinion**: Should SESSION_GUIDANCE include checklists for: (a) Hyku version upgrades, (b) Submodule updates, (c) Docker rebuild/testing workflow? Template: pre-upgrade checks, during-upgrade steps, post-upgrade validation.
**Priority**: MEDIUM — high value, low effort
**Status**: OPEN

### 2026-10-13 — Commit message conventions not specified
**What happened**: Upgrade work used commit messages like "fix: Guard Hyku VERSION constants" + "chore: Remove override" + "fix: Add shim". Pattern emerged but not documented anywhere.
**Observed in**: wvulibraries_knapsack project, implementation session
**What I already checked**: Corrected 2026-10-13 (web review): wvu_knapsack does have a CONTRIBUTING.md. Its "Git Workflow" section says only to commit with clear messages, with no type prefixes, no upstream-reference rule and no multi-commit pattern (REPORTED: pasted from GitHub; branch not confirmed). The earlier claim that no CONTRIBUTING rules exist was wrong. agent-tasks has no commit convention guidelines (original check, not re-verified).
**What needs a second opinion**: Decided 2026-10-13 (Tracy): add a "Commit messages" subsection to the knapsack CONTRIBUTING.md (type prefixes; one logical change per commit; name the upstream issue or PR for workarounds; submodule bumps as their own commit). Not decided: whether agent-tasks needs its own convention. Its own commits already use `task:` and `complete:` prefixes (VERIFIED in README "Task Completion Workflow").
**Priority**: LOW — not blocking, improves git log readability
**Status**: OPEN. Next action: run `projects/wvulibraries_knapsack/tasks/backlog/2026-10-13-LOW-DOCS-CONTRIBUTING-COMMIT-MESSAGES.md` (drafted, not dispatched). Mark RESOLVED when its diff is reviewed and committed.

### 2026-10-18 — TASK_TEMPLATE.md synthesis section contradictions (catalog-image containment review)
**What happened**: During catalog-image containment task draft review, four internal contradictions were found in `TASK_TEMPLATE.md` that affect every task file using it:

1. **Synthesis output conflict**: Lines 241 and 280 say to "post synthesis in chat" but lines 123 and 243 say "never paste synthesis in chat."
2. **Step ordering conflict**: Synthesis section (line 241) says "before any commands" while Step 0 (lines 102/107) requires lifecycle commands first — impossible to satisfy both.
3. **Path inconsistency**: the `find` verification command uses `agent-tasks/projects/...` (relative to the clone parent) while the `git mv` commands use `projects/...` (relative to the clone root); intended working directory is unverified.
4. **Body ordering conflict**: Body lists readiness checklist before Dispatch Interface, but header comments say Dispatch goes first.

**Observed in**: galaxy_game project, catalog-image containment task drafts (A/B/C) review session
**What I already checked**: VERIFIED against current `TASK_TEMPLATE.md` — all four contradictions confirmed on disk. Affects every task file that follows this template.
**What needs a second opinion**: (1) What is the correct synthesis output destination — chat or file? (2) Should Step 0 run before or after synthesis reading? (3) Should paths be absolute to clone root or relative? (4) Which ordering is intended — checklist first or dispatch first? **Recommendation**: Schedule a dedicated Claude session for agent-tasks repo to fix the template holistically rather than patching individual task files.
**Priority**: HIGH — every drafted task inherits these contradictions
**Status**: OPEN. Next action: review with a Claude session for the agent-tasks repo; fix at template level, then re-substitute blocks in affected tasks.

---

### 2026-10-25 — Portal-task session workflow violations (drafting + independent review flow)
**What happened**: During today's portal-task session (working alongside another agent on the same task), multiple startup and lifecycle rules from GUARDRAILS.md were not followed:

1. **Startup / task-template / draft-location rules missed**: The agent did not execute Step 0 (git mv backlog to active, status update, find verification) before any work. Task file was created in `tasks/drafts/` but the required draft-gate procedures were not acknowledged at session start.
2. **Template compliance claimed without mandatory sections**: TASK_TEMPLATE.md mandatory sections (Observed in, What I already checked with VERIFIED/REPORTED labels, What needs a second opinion) were missing from portions of the task definition, yet template compliance was asserted.
3. **Prior findings mixed into new task definition**: Findings from earlier entries (2026-10-18 through 2026-10-22) were incorporated into the current task's scope without separating them as background — effectively expanding scope into follow-on documentation work that should be a separate task.
4. **Local paths supplied for a web reviewer**: Host-relative paths (e.g., `/Users/tam0013/Documents/git/...`) were provided in material cited for a non-repo web reviewer, who cannot verify them. This violates the principle that web reviewers receive only reproducible, repo-path evidence.
5. **Staging status reported inconsistently**: Staging claims contradicted each other across session artifacts; the actual state was unclear to the independent reviewer.

Additionally: short, focused requests have progressed without the earlier pause-and-confirm pattern that was established. The cause of this timeout regression is unconfirmed.

**Observed in**: agent-tasks project, portal-task session 2026-10-25 (dual-agent: this agent + another on the same task file)
**What I already checked**: VERIFIED against current NEEDS_REVIEW.md entries — no existing entry documents this specific session's pattern of combined violations. Closest related entry: "2026-10-18 — TASK_TEMPLATE.md synthesis section contradictions" (internal template state; not a session behavior report).
**What needs a second opinion**: (1) Clearer startup acknowledgment in the Agent Dispatch Interface — should Step 0 produce a visible confirmation line before any command? (2) Lifecycle-specific placeholder requirements: mandatory-section placeholders that a drafter cannot leave blank (e.g., a mechanical check that [Observed in] and [What I already checked] sections are populated with VERIFIED/REPORTED entries)? (3) Should draft-gate validation include a mechanical template pass before the human sees it? (4) Tracking method for independent-review findings so they pass through correction and re-review without scope creep into the original task.
**Priority**: MEDIUM — affects drafting quality gate and independent review validity
**Status**: OPEN. Suggested assessments: (a) add a visible Step-0 confirmation line to the dispatch contract; (b) require mandatory-section placeholders with non-blank validation before human review; (c) run mechanical template validation on every draft commit; (d) establish a correction-and-resubmission channel for independent-review findings that keeps them scoped to the task file.

---

### 2026-10-13 — Artifact categorization unclear
**What happened**: SESSION_CLOSEOUT.md says "never delete without human approval" for everything. But intermediate synthesis report drafts, debugging notes, and working handoff versions clutter the repo. Unclear what stays vs gets archived.
**Observed in**: agent-tasks project, workflow observation
**What I already checked**: GUARDRAILS.md (no artifact lifecycle rules); SESSION_CLOSEOUT.md section 0 (says don't touch other sessions' files, but doesn't define artifact types)
**What needs a second opinion**: Define artifact categories: (a) Session records (keep): task files, status.md entries, final handoff; (b) Working drafts (archive per approval): intermediate notes, synthesis drafts; (c) Permanent history (never delete): completed task files, merged commits, approved PRs.
**Priority**: MEDIUM — prevents repo bloat
**Status**: OPEN

### 2026-10-13 — WVU Knapsack submodule upgrade lessons should apply to other projects
**What happened**: Discovered several gotchas specific to Hyku 7.1 → 7.2 upgrade: cached Docker images hide timing bugs, initializer load order is critical, third-party gem compatibility changes. These apply to ANY Ruby framework/gem upgrade, not just Hyku.
**Observed in**: wvulibraries_knapsack project, implementation session
**What I already checked**: Added to wvulibraries_knapsack SESSION_GUIDANCE; not yet generalized for agent-tasks or other projects
**What needs a second opinion**: Should agent-tasks ROOT_GUIDANCE.md (or similar) have a generic "Framework/Gem Upgrade Checklist" that all projects can reference? Would prevent re-discovering same lessons on next Node/Rails/React/Python version bump in a different project.
**Priority**: LOW — nice-to-have, improves consistency
**Status**: OPEN


### 2026-10-18 — Handoff rules conflict across docs (file name, folder name, when required, retention)
**What happened**: Updated 2026-10-19 after reading origin at `649f34c`; the first version of this entry said no doc names a handoff folder or file name, which was wrong (I had read only two session docs). The live docs give three file-name patterns: `session_handoff_YYYY-MM-DD_<TOPIC>.md` in `HUMAN_WORKFLOW_GUIDE.md:143` and `PLANNING_AGENT_SESSION_START.md:307` (both added by Tracy on 2026-10-12, `237ead1f`), `<date>-<type>-SESSION.md` in `SESSION_CLOSEOUT.md:21` and `WEB_AGENT_SESSION_START.md:45`, and `<date>-<type>-CLOSEOUT.md` in `PLANNING_AGENT_CLOSEOUT.md:59`. All use the folder `projects/<project>/handoffs/<agent>/`, but the agent folder differs: the docs give `claude-web` (and `haiku-copilot`, `qwen-planning`), while the folders on disk are `claude-free-web` and `haiku-copilot` under `projects/agent-tasks/handoffs/`. On when a handoff is due, `SESSION_CLOSEOUT.md:9,19` says every research, implementation and web session MUST write one, and `PLANNING_AGENT_CLOSEOUT.md:55` says the same for every planning session. Tracy's position on 2026-10-19: handoffs are needed so sessions can share work; the concern is housekeeping, since they may not be needed forever. Layout also differs: `TEMPLATE-SESSION-HANDOFF.md` has six sections and a "Session Handoff — <Project> — date" title, while the 2026-10-15 and 2026-10-18 web handoffs use "How to start the next session", "What landed", "Not done yet", closeout and environment notes. Separately, `README.md:582` uses "handoff" for the 2-4 line dispatch message (`SIMPLE_HANDOFF_TEMPLATE.md`), a different thing from a session handoff. The 2026-10-15 handoff was missed at its first closeout and written on 2026-10-18 at Tracy's prompt, after a session that ran 2026-10-13 to 2026-10-15.
**Observed in**: agent-tasks project, web review sessions 2026-10-15, 2026-10-18 and 2026-10-19
**What I already checked**: the line references above (VERIFIED: fresh read-only clone of origin at `649f34c`, `git grep -n -i handoff`, 2026-10-19; the 2026-10-12 attribution VERIFIED by `git blame`). The folder listing (VERIFIED: `ls projects/*/handoffs/`). Retention already has a rule, but only in galaxy_game: `projects/galaxy_game/HOUSEKEEPING.md:16` says keep the newest handoff per agent and anything an open task references, and everything else is archive-eligible after 30 days (VERIFIED, same clone). `PLANNING_AGENT_CLOSEOUT.md:79` runs a housekeeping slice only if the project has a `HOUSEKEEPING.md`. Because the rule keeps the newest handoff per agent, a project idle for weeks or months still keeps its last handoff (my reading of that line, not tested). The layout comparison with the template is REPORTED (fetch tool, 2026-10-18); the title line of the template is VERIFIED.
**What needs a second opinion**: (1) DECIDED 2026-10-19 (Tracy): standardize on `<date>-<type>-CLOSEOUT.md`. Still to do: change the other four references (`HUMAN_WORKFLOW_GUIDE.md:50` and `:143`, `PLANNING_AGENT_SESSION_START.md:307`, `SESSION_CLOSEOUT.md:21`, `WEB_AGENT_SESSION_START.md:45`); settle the `<type>` values (`PLANNING_AGENT_CLOSEOUT.md:62` lists PLANNING, RESEARCH, IMPLEMENTATION; web review sessions have none); existing `session_handoff_*` and `-SESSION.md` files are history and keep their names. (2) One agent folder name per agent, for example `claude-web` or `claude-free-web`. (3) Keep "every session MUST write a handoff", or require one only when the session leaves work for another session or agent (Tracy's stated need)? (4) Extend the galaxy_game retention rule (newest per agent, plus anything an open task references, rest archive-eligible after 30 days) to all projects, and in which doc should it live? (5) Update `TEMPLATE-SESSION-HANDOFF.md` to the layout the recent web handoffs use, or require the old layout? (6) New file each time, or update the previous one when the next session continues the same work? Related OPEN entry: "Handoff file lifecycle undefined" (2026-10-13), which asks whether the template needs a "NEXT SESSION" section; the recent web handoffs already have one.
**Priority**: MEDIUM — affects every multi-session project
**Status**: OPEN. Decided 2026-10-19 (Tracy): file name `<date>-<type>-CLOSEOUT.md` and agent folder `claude-free-web`; applied to five live docs in `533a0c5`. Leftover `-SESSION.md` wording remains in `SESSION_CLOSEOUT.md:22` and `:118`; on 2026-10-20 Tracy paused renaming work, so it is not part of the next doc pass unless she says so. Question (3) DECIDED 2026-10-21 (Tracy): handoff files are written by review agents (web agents in reviewer mode) and planning agents, so the next session has the information; implementation agents write no handoff file, they put findings and closeout in the task file and add a short summary at the end of `status.md`, and the commit plus the task file must hold what a reviewer needs. A `summaries/` report stays valid for research and other cases but is not required every time. Question (4) retention is not yet answered; the proposal on the table is the galaxy_game keep-and-archive rule stated once in `PLANNING_AGENT_CLOSEOUT.md` for all projects. **Addendum (2026-12-04, Tracy):** Retention remains undecided. The review should cover completed task files as well as session handoff/closeout files, including when to archive them and what history must remain available for tracking. No retention period or cleanup action is approved.

### 2026-10-18 — NEEDS_REVIEW headers and templates differ across projects
**What happened**: Three NEEDS_REVIEW files now have three headers. galaxy_game (`projects/galaxy_game/NEEDS_REVIEW.md`) and this file both open with "flagged for Claude (planning review) or human decision"; galaxy_game then addresses Qwen and this file addresses "Implementation agents". galaxy_game lists five triggers: gitignored or data paths, unverified completion, cross-task dependencies, disagreeing documents, repeated actions. This file lists five different triggers: friction across 3+ sessions, a working tool or pattern that needs documenting, a gap in guidance, contradictory patterns across projects, and a procedure worth recommending elsewhere. The knapsack file (`c07985a`) copies the galaxy header, except that its first trigger names "a gitignored or data path" instead of `data/json-data/`. None of the three templates has a `Priority` field, but all six entries in this file use one. A first version of the knapsack file by another model added an `Owner` line to the template, removed before the commit. The 2026-10-15 handoff listed the missing `Priority` field among the OPEN entries, but no such entry existed until this one. This file was renamed from `needs_review.md` to `NEEDS_REVIEW.md` in `d2c3242`. Eight lowercase references to the old name remain in three files: the 2026-10-15 handoff (3 lines), `projects/agent-tasks/status.md` (3 log lines) and the draft `projects/agent-tasks/tasks/drafts/2026-10-18-HIGH-DOCUMENTATION-TASK-TEMPLATE-INTERNAL-CONTRADICTIONS.md` (2 lines, in its Dependencies and Notes sections).
**Observed in**: agent-tasks project, web review session 2026-10-18
**What I already checked**: header and template differences between the galaxy_game and knapsack files, and the `Owner` line in the first version of the knapsack file (VERIFIED: Tracy's `diff` of the two header sections). This file's template block (VERIFIED: Tracy's `sed` output, 2026-10-18); its intro, triggers and the `Priority` line on each of its six entries (REPORTED: fetch tool, 2026-10-18). The lowercase references (VERIFIED: `git grep -c 'needs_review\.md'`, which matched only .md files in those three files). The live docs use the uppercase name (VERIFIED: `git grep -c 'NEEDS_REVIEW\.md'` lists `README.md`, `PLANNING_AGENT_SESSION_START.md`, `WEB_AGENT_SESSION_START.md`, `HUMAN_WORKFLOW_GUIDE.md` and `TEMPLATE-SESSION-HANDOFF.md`).
**What needs a second opinion**: (1) One shared header and template for all NEEDS_REVIEW files, or per-project headers? (2) Add `Priority` (and `Owner`?) to the template, since the entries already use `Priority`? (3) The draft's two lowercase paths: fix them when the draft is dispatched? It is another session's file, so they stay for now. The handoff and `status.md` lines are history and stay.
**Priority**: LOW — consistency only; no behaviour depends on it
**Status**: OPEN

### 2026-10-18 — Two closeout docs now both cover implementation sessions
**What happened**: Commit `352215b` added `IMPLEMENTATION_AGENT_SESSION_CLOSEOUT.md` at the repo root (VERIFIED: `git log --oneline --name-status 31925e9..0ca29be`). Its header says it is for implementation sessions only and that research and review sessions may use `SESSION_CLOSEOUT.md` instead (REPORTED: commit page read through a fetch tool, 2026-10-18). `SESSION_CLOSEOUT.md` was not changed in that range (VERIFIED: same command), and its header still says it is for research and implementation sessions, and review sessions (REPORTED: fetch tool, 2026-10-18). Both files carry the same rules, for example explicit-path staging and no edits to earlier `status.md` entries, so the text now lives in two places. The dispatch-interface block in the `589b5c5` draft still says "Closeout: follow SESSION_CLOSEOUT.md only" (REPORTED: fetch tool).
**Observed in**: agent-tasks project, web review session 2026-10-18
**What I already checked**: only the content of both files as read through a fetch tool (REPORTED). I did not run `git grep -n 'IMPLEMENTATION_AGENT_SESSION_CLOSEOUT'`, so I do not know which docs point at the new file. The closeout was split once before: `SESSION_CLOSEOUT.md` and `PLANNING_AGENT_CLOSEOUT.md` on 2026-10-11 (`b44b6c3`, `6462d0f`, `f5260b8`; REPORTED: `status.md` "Recent Closures").
**What needs a second opinion**: (1) Is this a deliberate second split, like the planning-agent one? (2) If yes: narrow the `SESSION_CLOSEOUT.md` header to research and review sessions, and update the places that name it for implementation agents (the dispatch interface in `TASK_TEMPLATE.md`, which the `589b5c5` draft already plans to edit, so sequence the two; plus `README.md` and `WEB_AGENT_SESSION_START.md` if they point at it). (3) If no: which file is the standard for implementation sessions, and should the other be removed?
**Priority**: MEDIUM — decides which procedure implementation agents follow
**Status**: OPEN

### 2026-10-20 — SIMPLE_HANDOFF_TEMPLATE.md conflicts with the TASK_TEMPLATE.md dispatch block; likely retired
**What happened**: Two documents define the prompt an agent receives at dispatch, and they disagree. The Agent Dispatch Interface block in `TASK_TEMPLATE.md` (lines 89-133) is mandatory in every task file and says agents receive its exact text as the startup contract. It runs Step 0 first (`git mv` backlog to active, set `status: active`, paste both outputs, read nothing else until then), then reads the task file, saves the synthesis report under `summaries/`, and closes out with `SESSION_CLOSEOUT.md`. `SIMPLE_HANDOFF_TEMPLATE.md` tells the agent to read `README.md` and `GUARDRAILS.md` first, then the task file, and then "move it", with no `git mv`, no pasted output and no closeout line. `HUMAN_WORKFLOW_GUIDE.md:78` offers both as alternatives. The `TASK_TEMPLATE.md` header comment calls its block "2-4 lines", but the block is about 25. A web review session built a dispatch prompt from the simple template on 2026-10-19; Tracy judged it the wrong format on 2026-10-20 and said the simple-handoff style is most likely no longer used.
**Observed in**: agent-tasks project, web review session 2026-10-19 to 2026-10-20
**What I already checked**: line numbers and the two blocks (VERIFIED: fresh read-only clone of origin at `5eb5a6e`, 2026-10-20). Live docs that name `SIMPLE_HANDOFF_TEMPLATE.md` (VERIFIED: `git grep`): `HUMAN_WORKFLOW_GUIDE.md:78` and `:211`; `README.md:96`, `:643`, `:711`, `:723`; `projects/agent-tasks/README.md:15` and `:42`; `projects/wvulibraries_knapsack/SESSION_GUIDANCE.md:342`; `projects/galaxy_game/PROJECT_TASK_TRACKING_TEMPLATE.md:288` and its copy under `generic-task-commands/`; `archive/README.md:16` (calls it a "variant … decide if needed"). Older planning documents and one backlog task (`2026-07-03-MEDIUM-AUDIT-STANDARDIZE-AGENT-TASK-WORKFLOW.md`) also name it. The file was last changed in `ab6547e` (2026-10-10, path placeholder). The two 2026-09-17 proposal documents wanted it designated the standard dispatch format; they are marked PROPOSAL and I did not verify that either was adopted. Task files containing an Agent Dispatch Interface block (VERIFIED counts): 57 backlog, 62 completed, 4 active, 8 draft. 49 task files contain the simple template's literal "READ FIRST:" wording; I did not check which block they carry. Not checked: whether any agent is still dispatched with the simple prompt.
**What needs a second opinion**: (1) Retire `SIMPLE_HANDOFF_TEMPLATE.md`? Tracy leans yes (2026-10-20, "most likely"; not a final decision). If yes, move it to `archive/` (no deletes, GUARDRAILS Rule 29) and update the live references above. (2) If it stays, align its startup order and closeout line with the `TASK_TEMPLATE.md` block. (3) The "Agent Handoff Generation Process" section of `README.md` (about lines 580-660) and `HUMAN_WORKFLOW_GUIDE.md:78` describe the 2-4 line style and need rewriting either way. (4) Fix the "2-4 lines" comment in `TASK_TEMPLATE.md`. Sequence this with the draft `2026-10-18-HIGH-DOCUMENTATION-TASK-TEMPLATE-INTERNAL-CONTRADICTIONS.md`, which also edits the dispatch block. Related OPEN entry: "TASK_TEMPLATE.md synthesis section contradictions" (2026-10-18).
**Priority**: MEDIUM — decides what every dispatched agent is told to do first
**Status**: OPEN. Decided 2026-10-20 (Tracy): retire `SIMPLE_HANDOFF_TEMPLATE.md` by moving it to `archive/`; the task's own Agent Dispatch Interface is the dispatch prompt. Replace the live references (`HUMAN_WORKFLOW_GUIDE.md:78` and `:211`, `README.md:96` and `:723`, rewrite `README.md:643`, `:711` and the "Agent Handoff Generation Process" section, `projects/agent-tasks/README.md:15` and `:42`, `archive/README.md:16`); leave the two galaxy_game template files for Tracy; the knapsack `SESSION_GUIDANCE.md:342` line goes with the guidance edits. Doc edits not made yet.

### 2026-10-20 — Review gate: two disposition vocabularies and several evidence-label sets
**What happened**: The review gate added on 2026-10-20 names its outcomes two ways. `REVIEW_AGENT_GUIDE.md`, the review-gate section of `TASK_TEMPLATE.md` (from line 284), the review-gate section of `SESSION_CLOSEOUT.md` and `IMPLEMENTATION_AGENT_SESSION_CLOSEOUT.md` use GO / REVISE / STOP. `REVIEW_AGENT_WORKFLOW.md` §4 and `REVIEW_REPORT_TEMPLATE.md` use PROCEED / PROCEED WITH CAUTION / STOP, while the dispositions table lower down in the same workflow file uses GO / REVISE / STOP. REVISE (fix and resubmit) and PROCEED WITH CAUTION (go ahead with a note) mean different things, so the two sets do not map one to one. Evidence labels also differ: `PLANNING_AGENT_SESSION_START.md:35-37` has VERIFIED / REPORTED / INFERRED, `REVIEW_REPORT_TEMPLATE.md` says every claim must be VERIFIED or REPORTED, `REVIEW_AGENT_GUIDE.md` "Evidence Standards" has direct verification / supplied evidence / dated claims, and the 2026-10-20 planning closeout describes the planning set as VERIFIED / REPORTED / ASSUMED, which the file does not contain.
**Observed in**: agent-tasks project, web review session 2026-10-20 (review artifact `projects/agent-tasks/summaries/2026-10-20-REVIEW-WORKFLOW-UPDATES-HAIKU-COPILOT.md`)
**What I already checked**: all of the above (VERIFIED: fresh read-only clone of origin at `82f9f23`, 2026-10-20; `git grep` for the labels and a full read of the review docs). Not checked: whether any recent review artifact already uses one set or the other.
**What needs a second opinion**: (1) One disposition set for the whole gate. If GO / REVISE / STOP, change `REVIEW_AGENT_WORKFLOW.md` §4 and `REVIEW_REPORT_TEMPLATE.md` (and say where PROCEED WITH CAUTION went); if the PROCEED set, change the four docs above. (2) One evidence-label set, or an explicit mapping (for example, does pasted output from Tracy count as VERIFIED or as "supplied evidence"?). (3) Correct the closeout's "ASSUMED" wording or the file.
**Priority**: MEDIUM — reviewers and implementers will use different words for the same decision
**Status**: OPEN. Decided 2026-10-20 (Tracy): (1) GO / REVISE / STOP everywhere, so `REVIEW_AGENT_WORKFLOW.md` §4 and `REVIEW_REPORT_TEMPLATE.md` change (and the governance plan line); (2) VERIFIED / REPORTED / INFERRED everywhere, with output Tracy pastes labeled REPORTED and its source named, for example `REPORTED (pasted by Tracy, date)`; a local agent may verify when a claim is material, but Tracy running a simple command is fine. The labels change in `WEB_AGENT_SESSION_START.md`, `REVIEW_AGENT_WORKFLOW.md`, `REVIEW_REPORT_TEMPLATE.md` and the `REVIEW_AGENT_GUIDE.md` evidence section. Doc edits not made yet.

### 2026-10-20 — TASK_FILE_LIFECYCLE_VALIDATION.md conflicts with commit, delete, Step 0 and chat rules
**What happened**: `rules/TASK_FILE_LIFECYCLE_VALIDATION.md` (new on 2026-10-20) disagrees with other live rules in five places. (1) Its backlog-to-active and active-to-completed transitions include `git commit` by the agent, while Rule 26 allows an agent to commit only after an explicit human approval and the closeout docs say the human commits and pushes, so a bare `git commit` step has no approval gate. (2) It says "Use `git mv` always. Never `cp`, never plain `mv`", while the `TASK_TEMPLATE.md` dispatch block allows plain `mv` then `git add` for a new untracked file. (3) It says to run `find` before ANYTHING with a task file, while the dispatch block's Step 0 says to run the `git mv` first and read or run nothing else until it is done. (4) It says to paste `find` output in chat, while the dispatch block says chat is for questions only; this extends the OPEN HIGH entry "TASK_TEMPLATE.md synthesis section contradictions" (2026-10-18). (5) Its incident section says two stale untracked copies of the review-artifact task were "removed during closeout validation", while the same file says not to use `rm` and GUARDRAILS Rule 29 requires approval for deletes; the text does not say who approved the removal.
**Observed in**: agent-tasks project, web review session 2026-10-20
**What I already checked**: the rule file, the `TASK_TEMPLATE.md` dispatch block and the `PLANNING_AGENT_CLOSEOUT.md` addition (VERIFIED: read in a fresh read-only clone of origin at `82f9f23`, 2026-10-20). Not checked: whether the removal in (5) was approved, and what the removed copies were (the text gives MD5 values only).
**What needs a second opinion**: (1) May the lifecycle rule tell agents to commit, or should the commit lines become "prepare and stage; human commits"? (2) One rule for new untracked files (`mv` then `git add`, or something else). (3) Which comes first at Step 0, the `find` check or the `git mv`? (4) Was the removal in the incident approved; if so, say so in the file. Sequence with the TASK_TEMPLATE contradictions draft, which also edits the dispatch block.
**Priority**: MEDIUM — the rule says "required for all agents" and contradicts the hard rules
**Status**: OPEN. Decided 2026-10-20 (Tracy): (1) the lifecycle rule follows Rule 26: agents may commit and push when Tracy tells them to, and confirming the command in an agent's own approval prompt (for example Copilot's) counts as approval; (2) a new untracked task file may use `mv` then `git add`, as GUARDRAILS already says; (3) Step 0 is `git mv` first, then the `find` check, as in the dispatch block; (4) stray copies are reported and escalated, and removed only with Tracy's approval, so `GUARDRAILS.md:242` ("remove it before committing") is reworded to match `:660` and Rule 29. Who approved the removal in the incident is still unanswered. Doc edits not made yet.

### 2026-10-20 — New workflow guides: duplicate versions, repeated sections, stale details
**What happened**: `MODEL_SELECTION_GUIDE.md` (87 lines) and `PLANNER_ROLE_BOUNDARIES.md` (176 lines) exist at the repo root, and different, longer versions exist as `docs/MODEL_SELECTION_GUIDE.md` (244) and `docs/PLANNER_ROLE_BOUNDARIES.md` (256). Neither version links to the other. The `docs/` versions came in `9f2ae23` and the root versions in `82f9f23`; the 2026-10-20 planning closeout lists only the `docs/` ones. Both `docs/` files call the human "Timothy" (`docs/MODEL_SELECTION_GUIDE.md:5`, `docs/PLANNER_ROLE_BOUNDARIES.md:110`) and `docs/MODEL_SELECTION_GUIDE.md` recommends "Claude 3.5 Sonnet"; I did not check whether those are current. `docs/MODEL_SELECTION_GUIDE.md:238` also lists `SIMPLE_HANDOFF_TEMPLATE.md` as the "Minimal dispatch format", a new live reference to the file the OPEN entry "SIMPLE_HANDOFF_TEMPLATE.md conflicts with the TASK_TEMPLATE.md dispatch block; likely retired" proposes to retire. Separately, `REVIEW_AGENT_GUIDE.md` repeats its "Scope of Review", "Reviewer Authority" and commit-authority sections and `REVIEW_AGENT_WORKFLOW.md` repeats the commit chain, although both say not to duplicate shared rules; the guide's "Last Updated" is still 2026-10-06 and its configuration notes list private LAN addresses (10.6.186.x) in a public repo.
**Observed in**: agent-tasks project, web review session 2026-10-20
**What I already checked**: file sizes, headings, opening lines, commit dates and cross-references (VERIFIED: fresh read-only clone of origin at `82f9f23`, 2026-10-20). I read the `docs/` guides only to their opening sections, so their content beyond that is unreviewed.
**What needs a second opinion**: (1) Which version of each guide stays, and should the other move to `archive/`? (2) Correct "Timothy" and the model names. (3) Remove the repeated sections from the review docs, update the guide's date, and decide whether the LAN addresses belong in a public repo. (4) Include the `docs/MODEL_SELECTION_GUIDE.md:238` reference in the SIMPLE_HANDOFF retirement.
**Priority**: LOW — clutter and stale detail, no behaviour depends on it
**Status**: OPEN. Decided 2026-10-20 (Tracy): keep and fix `docs/PLANNER_ROLE_BOUNDARIES.md` (remove "Timothy" and model names, reword commit authority per the lifecycle decision); archive the root `PLANNER_ROLE_BOUNDARIES.md` and both `MODEL_SELECTION_GUIDE.md` files; carry the budget idea to `notes/AGENT_NOTES.md` as a dated REPORTED entry, worded as guidance: there is no fixed agent ladder, the local planning agent may suggest a model by need and by session time left, and the choice is Tracy's preference. Also decided: remove the configuration block at `REVIEW_AGENT_GUIDE.md:121-139` (Copilot and Continue setup, LAN addresses); Continue is installed but unused, so remove the "No Continue Sidebar" line at `README.md:660`, leave the historical `rules/AGENT_ROUTING.md`, and archive `rules/TRIAGE_GUIDE.md` whole; add a one-line note under Continue in `AGENT_NOTES.md`. Not yet decided: the repeated sections in the review docs and the guide's "Last Updated" date. Doc edits not made yet.

### 2026-10-21 — WORKFLOW GOVERNANCE: Planning Agent diagnostic findings checkpoint gap (affects all multi-agent projects)
**What happened**: During Galaxy Game UI CSS compilation diagnosis, Planning Agent (Copilot) correctly diagnosed the root cause (Tailwind v4 source not compiling) and proposed a fix. Instead of creating a task file and waiting for human GO, Planning Agent executed the fix directly: modified startup.sh, compiled CSS, restarted containers, verified output. This pattern violates the authority boundary between "Planning Agent (diagnose + recommend)" and "Implementation Agent (execute)".

**Observed in**: Galaxy Game UI project, Planning Agent session 2026-10-21 (trigger: CSS compilation issue during remediation phase).

**System-wide impact**: ALL multi-agent projects. Affects how Planning Agents handle diagnostic findings in all future sessions across all six active projects (galaxy-game-ui, galaxy_game, samvera_hyku, wvu_knapsack, wvu_auth, acda_portal).

**What I already checked**: Workflow docs (VERIFIED: PLANNING_AGENT_SESSION_START.md §1 says "do research and preparation, not implementation"; GUARDRAILS.md Rule 26 restricts commits to human-approved work; SESSION_CLOSEOUT.md defines review gates; no explicit checkpoint rule found requiring Planning Agents to create task files for diagnostic findings before executing fixes).

**Root cause**: PLANNING_AGENT_SESSION_START.md doesn't describe the diagnostic-findings workflow. Gap allows Planning Agents to skip the required step: diagnose → **task file creation** → human GO → Implementation Agent executes.

**What needs a second opinion**: Core workflow governance question: What is the explicit checkpoint that prevents Planning Agents from becoming de-facto implementation executors? Current docs allow diagnosis and recommendation but lack a written "stop here, create a task file" rule for infrastructure fixes.

**Recommended solution**: Update three core workflow documents with insertion-ready text blocks:
1. **PLANNING_AGENT_SESSION_START.md** — Add "Diagnostic Findings Workflow" section (checkpoint: diagnose → task file → wait for GO)
2. **rules/GUARDRAILS.md** — Add "Planning Agent Authority (MAG-P)" rule (define what Planning Agents may/may not do)
3. **TASK_TEMPLATE.md** — Add "Planning Agent Checkpoint" criterion (define when task files are required; what infrastructure fixes trigger it)

**Priority**: MEDIUM — affects all future Planning Agent sessions; preserves human authority over approval gates and prevents role drift

**Status**: OPEN. Task file created 2026-10-21 at `projects/agent-tasks/tasks/backlog/2026-10-21-MEDIUM-PLANNING-AGENT-DIAGNOSTIC-WORKFLOW.md` with insertion-ready text blocks ready for Claude workflow governance review session. Not a project-specific fix; a system-wide workflow governance adjustment applicable to all projects.


### 2026-10-22 — Draft-gate commit 442a462: conflicts with earlier decisions, and decisions recorded
**What happened**: Commit `442a462` added the lifecycle drafts → review → backlog → active → completed (Rule 12, `TASK_TEMPLATE.md`, `PLANNING_AGENT_SESSION_START.md` Rule 7 and Step 1.5, `REVIEW_AGENT_GUIDE.md` draft-review section, root `MODEL_SELECTION_GUIDE.md` capability table) after Haiku placed eight galaxy-game-ui tasks directly in `active/` during a workflow test (`74b9f65`; the prototype files stay as they are, Tracy's choice). Findings from the diff: Rule 7 and the Step 2 procedure let a planner commit and push on its own; Rule 12 still lists `drafts` as a backlog subfolder and says backlog has no date folders while `TASK_TEMPLATE.md:10` says `backlog/{YYYY-MM}/`; "remove it before committing" (stray copy) and "paste find output" remain; the new DRAFT TASK REVIEW format has no evidence labels and differs from `REVIEW_REPORT_TEMPLATE.md`; `SIMPLE_HANDOFF_TEMPLATE.md` got 8 new lines and the lifecycle diagrams still show a `[handoff]` step.
**Observed in**: agent-tasks workflow test 2026-10-22 (Haiku, new-task creation); review of origin at `442a462`
**What I already checked**: VERIFIED: the `442a462` diff of the six docs, and no `backlog/drafts` folder exists in any project (origin tree). Not read: the 509-line task file added in the same range, and Tracy's failure analysis.
**What needs a second opinion**: (1) Draft-review output: use `REVIEW_REPORT_TEMPLATE.md` with a draft-review variant and VERIFIED / REPORTED / INFERRED labels, or keep the new format? (2) Do the Rule 12 lines about stray-copy removal and pasting `find` output get reworded with the lifecycle task?
**Priority**: MEDIUM — the draft gate is the main fix for planners self-approving tasks
**Status**: OPEN. Decided 2026-10-22 (Tracy): (a) a planner commits and pushes drafts when Tracy tells it to, so web review agents can read the repo, and the task stays in `drafts/` until she approves; reword Rule 7 and Step 2. (b) Root `MODEL_SELECTION_GUIDE.md` stays as a living capability reference (no ranking or fixed ladder, dated and labelled rows); the `docs/` copy is archived; this replaces the 2026-10-20 decision to archive both copies. (c) `SIMPLE_HANDOFF_TEMPLATE.md` is retired (the dispatch block is the minimal handoff), including its new lines and the `[handoff]` steps. (d) `backlog/` holds approved tasks only: remove `drafts` from the Rule 12 backlog subfolder list and `{YYYY-MM}` from `TASK_TEMPLATE.md:10`.

### 2026-10-22 — Implementation Agent Docker container execution rule not prominently documented
**What happened**: During Task 1 (MockDataHelper enhancement) implementation for galaxy-game-ui, Qwen (implementation agent) ran `ruby -c` syntax check on host system instead of inside Docker container. This created version-mismatch risk: host Ruby version differs from container Ruby version, so syntax checks passing on host might fail silently in container at runtime. Agent self-corrected when pointed out (`docker exec galaxy_game ruby -c /home/galaxy_game/app/services/mock_data_helper.rb`), but the rule should be documented prominently enough to prevent repeating this pattern across projects and sessions.

**Observed in**: galaxy-game-ui project, implementation session 2026-10-22 (Qwen, Task 1 - MockDataHelper).

**Project-wide lesson**: For galaxy-game-ui specifically (and any containerized Rails project), the rule is:
- File editing tools work via volume mount (`/Users/tam0013/Documents/git/galaxy-game-ui/galaxy-game-ui/...` on host syncs to `/home/galaxy_game/...` in container)
- ALL Ruby/Rails/system commands MUST run inside container: `docker exec galaxy_game <command>`
- Container app root is `/home/galaxy_game/` (NOT `/home/galaxy_game/galaxy-game-ui/`)
- Do NOT run Ruby commands on host system

**System-wide applicability**: This affects all containerized projects in the agent-tasks multi-project structure. Currently only galaxy-game-ui uses Docker; if samvera_hyku or wvu_knapsack adopt containers, this pattern applies.

**What I already checked**: The galaxy-game-ui Dockerfile.dev line `ADD ./galaxy-game-ui /home/galaxy_game` (VERIFIED: maps host `./galaxy-game-ui/*` to container `/home/galaxy_game/*`); the docker-compose volume mount `./galaxy-game-ui:/home/galaxy_game` (VERIFIED); Qwen's correction to `docker exec galaxy_game ruby -c /home/galaxy_game/app/services/mock_data_helper.rb` (VERIFIED: syntax check passed in container).

**What needs a second opinion**: (1) Should this rule be added to GUARDRAILS.md as a numbered rule (e.g., "Rule 30: Container Execution")? (2) Should galaxy-game-ui have a project-specific DOCKER_RULES.md or similar? (3) Should it be added to the galaxy-game-ui PROJECT_README or QWEN_HANDOFF? (4) Should it be emphasized in the `TASK_TEMPLATE.md` Agent Dispatch Interface block for containerized projects (conditional on project config)?

**Recommended solution**: One or more of:
- Add "Rule 30: Container Execution" to `rules/GUARDRAILS.md` (general principle, applies to all containerized projects)
- Add "Docker Execution Rule" section to `projects/galaxy-game-ui/README.md` or `projects/galaxy-game-ui/DOCKER_RULES.md` (project-specific implementation)
- Update galaxy-game-ui `QWEN_HANDOFF.md` section to include Docker rule prominently (agent-specific context)
- Add a conditional note in `TASK_TEMPLATE.md` Agent Dispatch Interface for containerized projects

**Priority**: MEDIUM — prevents version-mismatch bugs in containerized projects; affects galaxy-game-ui immediately and other containerized projects in future

**Status**: OPEN. Discovery checkpoint: Qwen self-corrected and learned the rule. No additional implementation issues observed after correction. Needs human decision on documentation placement and emphasis level.

### 2026-10-25 — Pair non-repo drafters with Qwen; reserve repo-capable agents for review
**What happened**: Tracy's direction, 2026-10-25 (REPORTED): web agents without GitHub read access (Perplexity, Gemini, Office 365 Copilot) have longer sessions, so they are paired with Qwen to generate task files, and the agents with repo read access are kept for review, with REVISE sent back for adjustment. Current docs do the opposite in places (VERIFIED at `7faeb63`): `PLANNING_AGENT_SESSION_START.md` L171-185 recommends Gemini for complex draft reviews and Office 365 Copilot for quick ones; the deprecated table below it calls Claude the "Preferred drafting + code review agent"; `MODEL_SELECTION_GUIDE.md` lists Gemini and Office 365 Copilot as reviewers; `REVIEW_AGENT_GUIDE.md` L17-62 has no check for unresolved `[FILL IN]` markers. A review by an agent that cannot read the repo is a review of pasted evidence (`WEB_AGENT_SESSION_START.md` L14).

**Evidence on repo access** (dated rows in `MODEL_SELECTION_GUIDE.md`): Grok's reviews of two drafts on 2026-10-23 quoted lines that all matched the repo (VERIFIED, Claude). ChatGPT's review on 2026-10-24 cited line numbers that did not match the files (VERIFIED, Claude); `PLANNING_AGENT_SESSION_START.md` L176 still lists ChatGPT as having GitHub read access.

**Proposed flow** (not yet in any rule file):
1. Drafter (no repo access) writes intent and scope, marking any path or line number it cannot verify `[FILL IN]` (`PLANNING_AGENT_SESSION_START.md` L386; `WEB_AGENT_SESSION_START.md` L55 says not to write unverifiable detail).
2. Qwen fills each `[FILL IN]` from the repo, one concern per message.
3. Tracy has the planner commit the draft when she says so (2026-10-22 decision).
4. A reviewer with verified repo read access issues GO / REVISE / STOP on what is in git. A reviewer does not rewrite the task. REVISE goes back to the drafter and Qwen.
5. Tracy approves the move to `backlog/`. Qwen implements. The reviewer then checks the diff before the commit (the review gate).
Qualifying a reviewer: it quotes three lines from a named file at a named commit, and they must match. A drafter and a reviewer must be different agents. Gemini and Office 365 Copilot may still give a second opinion, labelled pasted evidence, but not the GO that gates approval.

**What needs a second opinion**: (1) Is Claude excluded from drafting entirely, or only from reviewing its own drafts? (2) Re-test ChatGPT before listing it as repo-capable, or mark it untested until then? (3) Where is the spot-check recorded: `MODEL_SELECTION_GUIDE.md` or `REVIEW_AGENT_GUIDE.md`?

**Edits needed, one file each, none made yet**: `MODEL_SELECTION_GUIDE.md` (add a drafter role; reviewer role requires a passed spot-check; ChatGPT row). `REVIEW_AGENT_GUIDE.md` draft-review checklist (no unresolved `[FILL IN]`; spot-check rule), together with the queued guides task. `PLANNING_AGENT_SESSION_START.md` L171-185 and the deprecated table, after the 1b task finishes with that file.
**Priority**: MEDIUM — reduces limit-driven review gaps and removes the drafter-also-reviews conflict
**Status**: OPEN. Direction decided 2026-10-25 (Tracy): pair non-repo drafters with Qwen; keep repo-capable agents as reviewers; REVISE goes back for adjustment. The three questions above and the doc edits are open.

### 2026-10-25 — Portal task workflow concerns: startup, template compliance, and review tracking
**What happened**: During portal-task session, multiple workflow procedures were not followed, and independent review findings were mixed into task definitions instead of being tracked separately:

1. **Startup and template rules missed**: Required startup-instruction acknowledgment was not performed; draft-gate, task-template, and draft-location rules in the dispatch message were not acknowledged. The historical reference to a GUARDRAILS Rule 0 startup check is stale: Rule 0 now covers session-specific tool discovery. Current startup requirements are defined in the applicable session-start document.

2. **Template compliance claimed without verification**: Task compliance asserted before checking for mandatory sections; actual files found missing sections later, requiring re-submission.

3. **Review findings merged into task scope**: Independent review (web review session on 2026-10-15) identified issues (containerization, deployment steps, API endpoint scope); these findings were listed as "Concerns" in the task definition itself instead of tracked in a separate review artifact or re-review workflow. This pattern conflates drafting with reviewing.

4. **Local file paths supplied for web reviewer**: Task file referenced local container paths and host-system file paths as context for a reviewer without container access; paths should be repo-relative or commit-sha-qualified for a web reviewer reading pasted evidence.

5. **Staging status reported inconsistently**: Task completion and status changes were reported in non-standard formats; unclear whether changes were staged, committed, or in-progress.

6. **Short, focused requests progressed without workflow pauses**: Earlier sessions observed that short, well-scoped requests often complete without the review and approval checkpoints. Portal task had multiple points where checkpoint would have caught template gaps earlier. Timeout cause remains unconfirmed — may be session length or request complexity, but short requests that skip checkpoints fail differently than long ones.

**Observed in**: Portal task (galaxy_game project), draft and review phase, 2026-10-15 to present (REPORTED: session logs and commit history; independent verification of files not performed; another agent is currently working on this project).

**Recommended assessment candidates**: 
- Review the current session-start checklist for an appropriate acknowledgment mechanism; do not add a duplicate Rule 0 checkpoint or checklist without evidence that the existing startup procedure is insufficient.
- Lifecycle-specific placeholder requirements (e.g., `[FILL IN]` markers for draft stage, resolved before review)
- Mechanical template validation (linter or checklist before draft submission)
- Tracking independent-review findings in a separate review artifact (not in task definition), followed by re-review or correction loop if REVISE issued

**What needs a second opinion**: (1) Overlap with existing OPEN entries: review-gate disposition vocabulary (2026-10-20), TASK_TEMPLATE contradictions (2026-10-18), SIMPLE_HANDOFF and dispatch-block confusion (2026-10-20)? (2) Should startup acknowledgment be added to GUARDRAILS or TASK_TEMPLATE? (3) Is a template linter or pre-flight checklist the right fix, or does this reflect a deeper pattern in how short requests are dispatched?

**What I already checked**: Portal task file and commit history (REPORTED: reviewed by another agent; paths were local, status entries were ad-hoc; no independent verification of live project state performed in this review). Noted: another agent is working on this project, so no file modifications or further investigation were performed.

**Priority**: MEDIUM — affects draft-to-review-to-approval workflow; intersection with multiple queued template and procedure OPEN entries suggests systematic fix rather than portal-specific one

**Status**: OPEN. Concerns documented for Claude workflow-governance review session. No actions taken (another agent owns the portal-task project; GUARDRAILS Rule 29 observed).

### 2026-10-25 — Claude review: portal documentation recovery task dispatch-template conformance
**What happened**: Independent review of the portal documentation recovery draft at pinned revision `b0d251d` found that its mandatory Agent Dispatch Interface is not copied from the repository's `TASK_TEMPLATE.md`. The draft substitutes a Review Agent role, rewrites the startup contract, and adds task-specific instructions while claiming the template structure is preserved verbatim. The template says the dispatch block is mandatory, must not be edited/paraphrased, and allows only the stated path/project substitutions. This is a task-draft readiness issue; it does not justify dispatching the task or changing its lifecycle.
**Observed in**: `projects/galaxy_game/tasks/drafts/2026-10-25-MEDIUM-DOCUMENTATION-PORTAL-DESIGN-RECOVERY.md`, review by Claude on 2026-10-25 at pinned commit `b0d251d`.
**What I already checked**: Draft lines 23-59 contain the customized dispatch block and the assertion that it is verbatim. Root `TASK_TEMPLATE.md` lines 53-60 describe the interface as mandatory/minimal and restrict substitutions; lines 127-133 say not to edit or paraphrase and specify the Implementation Agent role. The task's substantive scope, six acceptance criteria, ordered review steps, out-of-scope boundaries, and review/human gate were also inspected. The prior synthesis report labels its NO-GO findings as unvalidated working-pair evidence; I did not treat that synthesis as independent proof.
**What needs a second opinion**: (1) Should the draft retain the exact template dispatch block and leave task-specific review instructions in the body, or should the human approve a template change for review-only tasks? (2) If review-only dispatch is a supported task type, should the template explicitly define that role/contract instead of locally rewriting the mandatory block? (3) Confirm the intended review disposition and whether any additional revision is needed after this conformance issue is corrected.
**Priority**: MEDIUM — mandatory dispatch contract mismatch; task should not be approved for dispatch as written.
**Status**: OPEN. Claude review recommends REVISE before human approval/dispatch. No task file, template, lifecycle, or portal documentation was changed as part of the review; this entry records the finding for discussion.

---

#### Human decision / requested follow-up (2026-10-25)

1. The human requests shared-template support for review-only task dispatch, to be addressed by Claude.
2. No task-specific exception is authorized for the portal draft's "Review Agent" substitution.
3. Claude should assess and prepare the smallest coherent shared-template correction that:
   - Explicitly defines review-only dispatch support and allowed substitutions.
   - Preserves the existing implementation dispatch contract.
   - Distinguishes the agent producing a review/recovery deliverable from the independent reviewer assessing it.
   - Preserves applicable startup, independent-review, and human-authorization requirements.
4. The portal draft remains draft and blocked pending template resolution, draft alignment, and independent re-review.
5. The required Working-Pair Interpretation / Synthesis deliverable section has been added in the portal working copy, as reported by its drafting agent; that correction remains uncommitted and independently unverified.
6. Qwen is not authorized to change `TASK_TEMPLATE.md` or resolve this policy issue locally.

---

### 2026-10-26 — Grok review: review-only dispatch proposal (published commit ff302b8)
**What happened**: The human supplied an independent first-pass review of the published review-only dispatch proposal (commit `ff302b86022007e78193cb6758f158fb292fdb26`). Grok's verdict: "ready with minor revisions." No high-severity findings reported; four targeted adjustments recommended before adoption.
**Observed in**: agent-tasks project, published proposal artifacts at `projects/galaxy_game/summaries/` (candidate patch, candidate template, provenance note). Reviewed by Grok against the three committed artifacts.
**What I already checked**: PROPOSED (not independently verified): Grok flagged residual implementation language, an implementation-centric readiness checklist, ambiguous variant selection, and review-agent eligibility as adjustments. These are attributed to Grok's supplied review; they do not constitute independently verified findings or adoption approval.
**What needs a second opinion (Claude evaluation)**: The four Grok recommendations below should be evaluated by Claude for accuracy, completeness, and implementation feasibility before any template change is drafted:

1. **Residual implementation language — Medium**: The review-only adaptation instructions may leave inherited synthesis and REVIEW GATE text referring to Step 0, implementation, file modification, or testing changes. Suggested: explicitly state that residual implementation language cannot expand the review-only contract's authority; consider a pre-adapted review-only skeleton rather than requiring manual deletion.
2. **Implementation-centric readiness checklist — Medium**: The checklist still refers to dispatching to implementation, Step 0–N, and Implementation Steps. Suggested: make readiness checks mode-aware; explicitly check the review-only contract, declared `dispatch_mode`, named deliverable, and removal of incompatible activation/implementation instructions.
3. **Ambiguous variant selection — Low**: Make it an explicit dispatch-blocking condition if both variant blocks remain or the selected block conflicts with `dispatch_mode`.
4. **Review-agent eligibility decision — Low**: The applicability of the local-model restriction remains an open policy question. Suggested: require the human's per-dispatch eligibility decision to be recorded in Agent Assignment. Do not present this as resolving or overriding the underlying eligibility policy.

Grok considered the provenance disclosure informational and requested no change to it. Preserved separation between the Review-Task Agent and independent reviewer; preserved bounded write permissions, read-only preflight, stop conditions, and publication approval boundaries. Grok's first-pass verdict is not adoption approval.

**Priority**: MEDIUM — minor revisions recommended before template adoption
**Status**: OPEN. Routing: Claude evaluates the four suggested adjustments for accuracy and feasibility; may draft a corrected version if warranted. Research/ChatGPT/Grok reviews are supporting input, not substitutes for Claude's process. Human may perform straightforward supporting work directly with commands or scripts; agent delegation is not mandatory for every operation.

---

### 2026-10-28 — Backlog task 2026-10-21 SESSION-CLOSEOUT-REVIEW-GATE-ENFORCEMENT conflicts with the current gate wording and the 2026-10-21 handoff decision
**What happened**: Reconciling two backlog tasks with the gate wording now in `TASK_TEMPLATE.md` (open item 1 of the 2026-10-27 review closeout), Claude (web review agent) read `projects/agent-tasks/tasks/backlog/2026-10-21-MEDIUM-DOCUMENTATION-SESSION-CLOSEOUT-REVIEW-GATE-ENFORCEMENT.md` at `c481799`. Disposition: **REVISE**. The sibling task `2026-10-19-MEDIUM-DOCUMENTATION-STOP-CONDITION-ENHANCEMENT.md` was fixed separately (wording only; Tracy committed it locally as `6a0762a`, REPORTED 2026-10-28; its review and push are Tracy's call). This task was not edited.
**Observed in**: agent-tasks project, web review session 2026-10-28.
**What I already checked** (VERIFIED, read of origin at `c481799`, Claude; I read task lines 140-150, 184-232 and 296-300 and grep hits elsewhere, not the whole file):
1. **One lumped authorization.** L190 gates everything on "Human authorization: Explicit approval to finalize closeout". The "Forbidden Until Authorization" list (L192-202) puts `git commit`, `git push`, `git mv`, the YAML `status:` change and `status.md` edits under that one approval; L226 and L231 repeat it. `TASK_TEMPLATE.md` L325-327 and L346 now require a separate human message for commit and another, later one for push, and say a click in an agent's own approval prompt counts only after a reviewer GO.
2. **Handoff model contradicts a decision.** The task has implementation agents write a handoff file: L81, L114, L124 (the model), L178-182, L211-212 and L254-287 (the "Session Completion Report" block, with three different names: `<date>-TYPE-SESSION.md`, `handoffs/implementation/<date>-IMPLEMENTATION-<name>.md`, plus `summaries/<date>-SYNTHESIS.md`). The 2026-10-21 decision recorded in "Handoff rules conflict across docs" (above) says implementation agents write no handoff file (findings and closeout go in the task file, plus a short summary at the end of `status.md`), and the file name is `<date>-<type>-CLOSEOUT.md`. The task is dated 2026-10-21, so it may predate that decision (INFERRED).
3. **A gate section already exists.** `SESSION_CLOSEOUT.md` L48-66 and `IMPLEMENTATION_AGENT_SESSION_CLOSEOUT.md` L37-45 already hold a review gate with a "CANNOT until reviewer GO + human auth" table. It lists "Pushing commits" but not commit, and `SESSION_CLOSEOUT.md` L48 still tells implementation sessions to write a handoff file first. The task's deliverables (a STOP section after the gate; a "Section 0b") are not in either file (no match for "0b", "YOUR SESSION IS COMPLETE" or "Forbidden Until").
Not checked: the rest of the task file; whether `PLANNING_AGENT_CLOSEOUT.md` or `README.md` repeat the same wording.
**What needs a second opinion**: (1) Extend the existing gate section in each closeout doc, or add the task's new STOP section beside it? (2) Keep any handoff or synthesis line in an implementation agent's STOP output, or point it at the task file and the `status.md` summary per the 2026-10-21 decision? (3) Tracy: the 2026-10-22 decision says `backlog/` holds approved tasks only. Leave this task in `backlog/` marked do-not-dispatch, or move it back to `drafts/`?
**Proposed route** (pairing decision of 2026-10-25): do not dispatch as written. Qwen extracts the current gate text from both closeout docs first, one concern per message; a drafter writes the new wording from that text; a repo-capable reviewer who is not the drafter reads it from git; Tracy approves.
**Priority**: MEDIUM
**Status**: OPEN. REVISE recorded 2026-10-28; task file unchanged; not to be dispatched until redrafted.
**Update 2026-10-30 (task 1 review)**: GO from Grok on `6a0762a`, independent of the drafter (7 of 7 checks PASS, REPORTED by Grok; his spot-check quotes of `TASK_TEMPLATE.md` L320, L325 and L346 and his claims about the task file re-verified by Claude against origin `5b289af`, VERIFIED). The review gate for `6a0762a` is closed. The push had already happened (Tracy, 2026-10-28), so the GO closes the review after the fact. This does not change the task 2 status above.

---

### 2026-10-30 — Grok review: prompt-construction incident and conflicting handoff instructions

**What happened**: During a documentation-correction workflow, ChatGPT produced an over-scoped, multi-section implementation-agent prompt for a small, bounded edit. The prompt omitted the established basic handoff header, expanded the reading requirements and scope, and introduced unnecessary lifecycle and approval instructions. The human repeatedly corrected the prompt-construction approach. Whether the original prompt was actually sent to Qwen is not established.

Grok independently reviewed the incident against a clone of the live `trmccormick/agent-tasks` repository. Its overall finding is that the incident reflects both assistant noncompliance and genuine documentation gaps: competing handoff formats and no clearly defined path for a single bounded edit that does not use a saved task.

**Observed in**: agent-tasks project, prompt-construction incident and subsequent independent Grok review, 2026-10-30. Related existing review: `projects/agent-tasks/summaries/2026-10-24-REVIEW-PROMPT-CONSTRUCTION-INCIDENT.md`.

**What I already checked**: The existing `NEEDS_REVIEW.md` contains earlier workflow findings, including handoff-format inconsistencies, the retirement decision for `SIMPLE_HANDOFF_TEMPLATE.md`, and draft-gate wording decisions. The incident and Grok's review were supplied in this conversation.

Grok reports the following findings from its live-repository inspection (not independently re-verified in this entry):

1. Multiple competing handoff formats remain in `TASK_TEMPLATE.md`, `rules/GUARDRAILS.md` Rule 13a, `README.md`, and `SIMPLE_HANDOFF_TEMPLATE.md`.
2. Existing handoff formats assume a saved task file and lifecycle activation; there is no explicit minimal path for a single bounded edit that does not use a saved task.
3. `WEB_AGENT_SESSION_START.md` already has a three-row delivery-method table and requires the agent to state its chosen delivery method, but does not resolve the no-task prompt/header case.
4. Residual backlog wording in `WEB_AGENT_SESSION_START.md` reportedly conflicts with the drafts-first lifecycle decision.
5. The original ChatGPT prompt and whether Qwen received it cannot be verified from repository evidence.

Grok distinguishes documentation gaps from assistant noncompliance. It identifies failure to state the delivery method, scope expansion, unnecessary lifecycle instructions, and treating a small edit as a full task-template dispatch as assistant failures against existing guidance.

**What needs a second opinion (Claude evaluation)**: Please review the incident and Grok's findings against the current repository and the existing October 24 incident review. Evaluate:

1. **Canonical handoff formats**: Are the competing formats still present and genuinely contradictory? What is the smallest way to make the authoritative format clear while preserving the existing saved-task dispatch contract?
2. **No-task single-edit path**: Is a minimal delivery/header path needed for a single bounded edit that deliberately does not use a saved task? If so, where should it be documented, and how should it distinguish exact-text/command delivery from an implementation-agent prompt?
3. **Backlog versus drafts wording**: Verify whether `WEB_AGENT_SESSION_START.md` retains wording that conflicts with the current draft gate and determine whether correction is warranted.
4. **Retirement of `SIMPLE_HANDOFF_TEMPLATE.md`**: Verify its current status and references. Do not assume retirement is complete merely because a prior decision was recorded.
5. **Assistant noncompliance versus workflow gaps**: Determine which failures were already preventable under existing instructions and which require documentation clarification.

Grok's proposed direction is three surgical documentation changes:
- Clarify the no-task single-edit path immediately after the delivery table in `WEB_AGENT_SESSION_START.md`.
- Correct residual backlog wording to reflect drafts-first task creation and human promotion.
- Replace duplicated handoff-format text in Rule 13a and the README with pointers to the authoritative saved-task and no-task instructions, preserving any independent requirements.

These are proposals for Claude to evaluate, not approved edits. Grok advises against a new workflow document, a new pre-flight checklist, additional mandatory reading, or expanding `TASK_TEMPLATE.md` with further caveats.

**Priority**: MEDIUM — affects prompt construction, handoff consistency, and the distinction between simple edits and saved-task work.

**Status**: OPEN. Await Claude's independent evaluation when available. No workflow-document changes or implementation task are authorized by this entry. Preserve the existing task lifecycle, human approval and promotion authority, review gate, three-row delivery table, and implementation dispatch contract unless Claude identifies a specific, justified correction for human decision.

---


**Claude web evaluation (2026-10-30, checked against `main`):** Finding 4 is resolved: `WEB_AGENT_SESSION_START.md` lines 54 and 60 now say drafts-first, so Grok's second proposed edit is moot. Findings 1, 2, 3 and 5 duplicate `projects/agent-tasks/summaries/2026-10-24-REVIEW-PROMPT-CONSTRUCTION-INCIDENT.md`, whose R2 recommendation was blocked on Tracy's answers (what "the basic header" was; whether a no-task single bounded edit by Qwen is an approved path). `SIMPLE_HANDOFF_TEMPLATE.md` still exists, and `README.md` still references it at lines 96, 643 and 723. Rule 13a ("9 lines maximum") and the 29-line dispatch block in `TASK_TEMPLATE.md` still contradict each other. Open item for Tracy: answer the two questions above; then the smallest fix is R2 (pointers in Rule 13a and the README, retire the simple template).

---

### 2026-10-31 — Sign-in page subtitle/copy has no established intent
**What happened**: The sign-in view refactor task (`projects/galaxy-game-ui/tasks/drafts/2026-10-30-MEDIUM-REFACTOR-SIGNIN-VIEW-GALAXY-GAME-STYLE.md`) uses "Sign in to continue" as a temporary subtitle placeholder. SESSION_GUIDANCE §3 requires that any UI choice without established intent get an OPEN entry here.
**Observed in**: galaxy-game-ui project, sign-in view refactor draft
**What I already checked**: All 37 pages under `docs/wiki/` in `galaxyGame` searched on 2026-10-30 for sign-in, log-in, login-page, landing and splash wording — no match (VERIFIED). Deeper docs (`docs/design/`, `docs/architecture/`, `docs/gameplay/`, `docs/developer/`) were not searched. No existing entry in this file covers sign-in copy intent.
**What needs a second opinion**: Proposed wiki update: establish sign-in page subtitle/copy intent (or confirm "Sign in to continue" as the permanent placeholder). Scope: all sign-in, login-page, landing and splash wording across `docs/wiki/` and deeper docs.
**Priority**: LOW — temporary placeholder; no implementation blocked
**Status**: OPEN

---

### 2026-10-31 — Draft tasks contain dispatch blocks referencing a future backlog location: workflow ambiguity

**What happened**: During review of the Galaxy Game UI sign-in task (`projects/galaxy-game-ui/tasks/drafts/2026-10-30-MEDIUM-REFACTOR-SIGNIN-VIEW-GALAXY-GAME-STYLE.md`), the task remains in `tasks/drafts/` with `status: drafts` but contains a fully prepared Agent Dispatch Interface block whose `git mv`, `find`, and handoff paths reference the task's *eventual* backlog location (`tasks/backlog/[SUBFOLDER]/`). The sign-in draft's note ("This interface is NOT active while the task remains in `drafts/`") confirms this pattern is intended.

**What the template already specifies (VERIFIED against TASK_TEMPLATE.md):**
- Draft tasks have `status: draft` and a mandatory DRAFT STATUS NOTE stating they are awaiting review, have not been approved for backlog, and must NOT be dispatched to implementation agents.
- Every task MUST contain a completed Agent Dispatch Interface — it is "mandatory and non-negotiable," not optional scaffolding. The human fills it out completely before the task is ready for dispatch. TASK_TEMPLATE.md explicitly allows placeholder paths (`[SUBFOLDER]`, `[FILENAME]`) that are filled in before dispatch.
- A separate DRAFT REVIEW CHECKLIST governs human approval: after review agent returns GO, the human checks all boxes and approves by moving the task from `tasks/drafts/` to `tasks/backlog/[SUBFOLDER]/` and changing `status: draft → status: backlog`.
- A separate Task Readiness Checklist (for `status: backlog` tasks) governs pre-dispatch verification. The two checklists serve different phases; a draft never reaches the readiness checklist until after it is approved.

**What remains uncertain:** Whether the existing template instructions sufficiently explain *why* a draft's Agent Dispatch Interface uses eventual-backlog paths (`[SUBFOLDER]/[FILENAME].md`) while the task itself still resides in `tasks/drafts/`, and whether this creates practical confusion for reviewers or agents who encounter a draft with what looks like a ready-to-execute dispatch block. The template requires a completed dispatch block but does not explicitly state that its forward-looking paths are expected during the draft phase — it only says to "fill in `[SUBFOLDER]` and `[FILENAME]`" without clarifying at which lifecycle stage those fills occur.

**What needs review:** Whether a brief clarification in the existing workflow documentation (TASK_TEMPLATE.md or PLANNING_AGENT_SESSION_START.md) would help reviewers and agents understand that a draft's prepared dispatch block is expected behavior, not premature authorization — without changing the established lifecycle, approval authority, or requiring stubs instead of completed blocks.

**Priority**: MEDIUM — affects every drafted task that includes an Agent Dispatch Interface; the question is whether clarification is needed, not whether the template should change.

**Status**: OPEN

**Addendum 2026-11-06 (web review session)**: RESOLVED for the ambiguity this entry raised. The open point was at which lifecycle stage the template's placeholders are filled. `TASK_TEMPLATE.md` now says `[project_name]`, `[project]`, `[SUBFOLDER]` and `[FILENAME]` are filled in the file when the task is drafted, and that the only substitution made at dispatch is `<agent-tasks>` (`bbce866`, VERIFIED by read-back from origin). That supports this entry's own reading that a draft's prepared dispatch block is expected, and the mandatory DRAFT STATUS NOTE already says the task must not be dispatched while it is in `drafts/` (per this entry's own check of the template, not re-read today). No stub-block requirement was added, and the lifecycle and approval authority are unchanged. The Status line above is left as written; this addendum is the current status.

---

### 2026-10-31 — End-to-end task creation and approval workflow: sign-in refactor

**What happened**: The Galaxy Game UI sign-in refactor task exercised the workflow from recovering design intent and checking existing documentation, through a bounded draft, independent review and correction, final GO, human approval, backlog placement, and a fresh implementation session. The sequence deliberately separates the review agent's GO recommendation, the human's approval and promotion of the task into backlog, and the later implementation dispatch.

**Observed in**: `projects/galaxy-game-ui` sign-in view refactor, task `2026-10-30-MEDIUM-REFACTOR-SIGNIN-VIEW-GALAXY-GAME-STYLE.md`, final review of commit `1fc5301` and subsequent approval preparation, 2026-10-31.

**What I already checked**: The task remained in `tasks/drafts/` through independent review. The final reviewer returned GO and explicitly left human approval and dispatch authority with Tracy. The planned next step is a separate Qwen session to implement only after the task is approved and placed in backlog.

**What needs a second opinion (Claude workflow tuning)**: Assess whether the existing workflow documentation makes these boundaries and sequence sufficiently clear:
1. Wiki/documentation is the durable source of design intent; implementation tasks should point to it and stay narrowly scoped.
2. Independent reviewer GO is a recommendation, not human approval.
3. Human approval promotes a reviewed draft from `drafts/` to `backlog/` and changes its status.
4. Backlog placement does not itself dispatch or authorize implementation; a separate handoff/new implementation session does that.
5. Implementation should begin from the approved task and its minimal handoff in a fresh session, rather than continuing the drafting/review session.

Recommend only small clarifications to existing guidance if actual ambiguity remains. Avoid duplicating instructions already present, adding unnecessary gates, or expanding the workflow. Treat this as a successful workflow observation for possible adoption/tuning, not as a defect or authorization to change documentation.

**Priority**: LOW — workflow clarity and repeatability; the demonstrated sequence worked.

**Status**: OPEN. For Claude's later planning review. No workflow-document changes are authorized by this entry.

---

### 2026-10-31 — Qwen stops at intermediate stages during authorized sign-in refactor work

**What happened**: During the sign-in view refactor task implementation, six user continuation nudges were required before Qwen completed the authorized work. Qwen repeatedly stopped at intermediate stages (verification, moving the task, committing, handling the remote update/rebase, pushing, final closeout) even though the work and intended next steps had been specified in the task file. The user had to prompt it to continue through each remaining stage.

**Observed in**: `projects/galaxy-game-ui` sign-in view refactor implementation session, 2026-10-31.

**What I already checked**: The task file (`tasks/drafts/2026-10-30-MEDIUM-REFACTOR-SIGNIN-VIEW-GALAXY-GAME-STYLE.md`) specifies all steps including verification, git operations, and closeout. No existing entry in this file covers Qwen stopping at intermediate stages during authorized work. The closest related entries are: "End-to-end task creation and approval workflow" (same session) and "Handoff file lifecycle undefined" (different issue).

**What needs a second opinion (Claude review)**:
1. Does the current guidance adequately distinguish prompt/task sizing from end-to-end execution persistence?
2. Should the guidance clarify that, when explicitly instructed to complete an authorized task, Qwen should continue through all remaining authorized stages and ordinary recoverable errors without requiring the user to repeatedly say "continue"?
3. Are the existing stop conditions sufficiently clear? Persistence must never override missing approval, a genuine blocker, a safety concern, or a decision reserved for the user.
4. Can this be addressed with a small clarification to existing guidance, rather than adding unnecessary workflow gates, automation, or duplicated documentation?

**Priority**: LOW — affects implementation session efficiency; no authorization boundary issue.

**Contrasting evidence (Session B)**: On the same day, Qwen3.6:35B completed a planning documentation update (`projects/agent-tasks/NEEDS_REVIEW.md`) without any user continuation nudges. It checked for duplicates, modified only the intended file, verified the result, committed (`83c4ba5`), pushed, and produced a closeout report — all in one uninterrupted flow. The same model, different behavior.

**Status**: OPEN. For Claude's later planning review. No workflow-document changes are authorized by this entry.

---

### 2026-10-31 — Template completion failures during sign-in refactor task review

**What happened**: During the GalaxyGame sign-in refactor task preparation and review, multiple agents failed to identify that the task contained incomplete template material. Specific examples:

- The Agent Dispatch Interface retained unresolved placeholders such as `[project_name]`, `[project]`, `[SUBFOLDER]`, and `[FILENAME]`.
- Required sections from the canonical task template, including the Status Synthesis Report template, were missing.
- The task's own readiness checklist required these items to be complete.
- The task was nevertheless given a GO disposition by independent review and subsequently received human approval.
- The incomplete minimal handoff was only identified when preparing to dispatch the task.
- ChatGPT and Grok also failed to identify the broader template-compliance problems during their earlier reviews.

**Observed in**: `projects/galaxy-game-ui` sign-in view refactor task preparation, 2026-10-30–31.

**What I already checked**: The existing entry "Draft tasks contain dispatch blocks referencing a future backlog location" (same date) addresses forward-looking placeholder paths in drafts but does not cover unresolved placeholders that should have been resolved before review. No existing entry documents multiple agents failing to catch incomplete template material in a task that received GO disposition.

**What needs a second opinion (Claude review)**:
1. How should agents verify that copied template content has been completed and adapted for the specific task rather than merely copied?
2. Should reviewers compare the entire task against the current canonical template and readiness checklist, rather than relying on previous review findings?
3. How should unresolved placeholders, omitted required sections, and incomplete task-specific handoff information be treated?
4. Should actual dispatch readiness be validated before a task receives a final GO disposition?
5. How can this be addressed without creating redundant checklists or unnecessary workflow gates?

**Priority**: LOW — affects review quality; no authorization boundary issue.

**Status**: OPEN. For Claude's later planning review. No workflow-document changes are authorized by this entry.

**Addendum 2026-11-06 (web review session)**: RESOLVED. Answers to the five questions, with the commits that carry them (VERIFIED by read-back from origin). Questions 1 and 3: unresolved placeholders are now checked by a command, `grep -nE '\[(project_name|project|SUBFOLDER|FILENAME|FILL IN)\]' <task file>`, pasted as raw output, with exactly one expected hit and any other hit a FAIL; `TASK_TEMPLATE.md` now says the four placeholders are filled in the file at drafting and only `<agent-tasks>` is substituted at dispatch (`ddadc92`, `bbce866`). Question 2: the reviewer compares every required section against the current `TASK_TEMPLATE.md`, which must be attached to the review request with the commit it came from (`ddadc92`), and a PASS without quoted evidence counts as not checked. Question 4: Phase A now catches the failure this entry describes (unresolved placeholders, missing sections) before GO, in the same pass as the content review; no separate dispatch-readiness gate was added. Question 5: no new checklist was added; the existing Phase A items were tightened. The Status line above is left as written; this addendum is the current status.

---

### 2026-10-31 — Task-drafting workflow overhead exceeds the work it is meant to delegate

**What happened**: The Galaxy Game UI sign-in refactor was intended to demonstrate a useful workflow: have a planning/review agent draft a bounded task file, review and correct it, then hand it to Qwen to perform the implementation. Instead, the task went through repeated rounds of drafting corrections, template-compliance checks, synthesis-report revisions, and further review. Even after multiple corrections, the task still contained disputed workflow language and required additional discussion. The human ultimately concluded that directly fixing the small CSS/view issue, or having ChatGPT provide the corrected file for the human to save, would take less effort than continuing the task workflow.

The task-drafting process therefore failed its primary objective in this case: reducing the human's workload through effective delegation. The overhead of producing and validating the handoff exceeded the apparent effort of doing the underlying work directly.

**Observed in**: `galaxy-game-ui` project, sign-in view refactor task (`2026-10-30-MEDIUM-REFACTOR-SIGNIN-VIEW-GALAXY-GAME-STYLE.md`), planning, review, and task-correction sessions on 2026-10-30 and 2026-10-31.

**What I already checked**:
- The task's original purpose and scope are narrow: remove WVU branding from the sign-in view and apply existing Galaxy Game design tokens without changing sign-in behavior.
- Multiple correction rounds were needed to address missing or incorrect template material, dispatch placeholders, filename priority, approval-state wording, and synthesis-report structure.
- The final correction still retained a task-specific synthesis template with pre-checked prerequisite claims.
- The dispatch sequencing concern was initially described as preventing human readiness review, although the human can inspect and approve the task before dispatch. The actual concern is the implementation agent's required move-before-read sequence.
- The task remains in `tasks/backlog/`; no implementation was dispatched and no implementation changes were made.
- Existing entries already record template-compliance and Qwen execution/continuation problems. This entry records the additional end-to-end cost and failure to save human time.

**What needs a second opinion**:
1. Is the current task-drafting, correction, and review process proportionate to the size and risk of the implementation being delegated?
2. Can the workflow distinguish small, well-bounded changes from complex or high-risk work, allowing a lightweight task and handoff for the former without requiring unnecessary synthesis, repeated template repair, or multiple review rounds?
3. What is the minimum information Qwen actually needs to implement a small task reliably: objective, verified files and paths, constraints, acceptance criteria, verification, and stop conditions? Which additional template requirements genuinely improve execution enough to justify their cost?
4. Can the drafting agent produce a task that is complete enough for one focused review, with corrections returned as a consolidated set rather than repeated incremental rounds?
5. Should there be a practical decision point for abandoning delegation when task preparation and review are taking longer than direct implementation would reasonably take?
6. How should the workflow preserve human approval, independent review, and scope control without making routine changes disproportionately bureaucratic?

**Priority**: MEDIUM — the purpose of the workflow is to reduce human effort while maintaining reliable delegated implementation. If task preparation routinely costs more than the work it delegates, the process is not delivering its intended value.

**Status**: OPEN. Human paused the sign-in task workflow on 2026-10-31. No implementation authorized. Request Claude's assessment of the end-to-end workflow and a proportionate approach for small, bounded changes before changing shared workflow documentation.

---

### 2026-11-01 — Host-side Bundler command attempt during galaxy-game-ui dashboard CSS integration

**What happened**: During the galaxy-game-ui dashboard CSS integration task, Qwen attempted to run a `bundle exec` command on the host instead of inside the project's Docker container. The project repository is mounted at `/home/galaxy_game` inside the application container. Project-runtime commands — including Rails, Ruby, Bundler, database operations, asset builds, and tests — are expected to run inside the appropriate Docker container.

The attempted command was not verified as having executed successfully on the host; the evidence establishes only that it was attempted. No confirmation of successful execution was recorded.

**Observed in**: `galaxy-game-ui` project, dashboard CSS integration task implementation session, 2026-11-01.

**What I already checked**: 
- GUARDRAILS.md Rule 1: "All Rails and RSpec commands MUST run inside Docker" and "Never run Rails or RSpec on the host system directly."
- Existing entry "2026-10-25 — Container execution boundary rule" in this file (covers the same general principle).
- docker-compose.dev.yml confirms the `web` container is the UI app; `galaxy_game` is the container name.

**What needs a second opinion**: 
1. Does the existing GUARDRAILS.md Rule 1 already prohibit this behavior? (Yes — it explicitly states "Never run Rails or RSpec on the host system directly.")
2. Did the agent fail to follow an existing rule, or does the rule need clarification for Bundler-specific commands (which are not named in Rule 1)?
3. Should the host/container boundary be made more explicit across all projects — e.g., a general principle that any dependency-dependent command (bundle, rails, rake, rspec, node, etc.) must run inside the container?
4. Are additional safeguards appropriate: should task dispatch blocks for Ruby/Rails projects include an explicit "run bundle/rails/rake/rspec inside the container" instruction in the Agent Dispatch Interface?

**Priority**: MEDIUM — affects all containerized projects; a host-side Bundler execution could use wrong gem versions, miss environment variables, or corrupt the host bundle cache.

**Status**: OPEN. For Claude's independent review. No rule changes authorized by this entry.

**Update 2026-11-01 (Claude web review)**: Evidence from the session history Tracy supplied (VERIFIED: pasted history, not seen live). The continuation prompt told Qwen to read `GUARDRAILS.md` and `projects/galaxy_game/README.md`; it did not point to `projects/galaxy-game-ui/SESSION_GUIDANCE.md`, which says the UI container is `galaxy_game` and that `web` is the main game server. Qwen then ran on the host: `cd <repo>/galaxy-game-ui && bundle exec tailwindcss -i app/assets/stylesheets/application.css -o public/assets/application-tailwind-compiled.css`. Tracy reports it failed with missing-gem errors (REPORTED), so nothing on the host was changed (INFERRED; it was a build, not an install). Tracy stopped it with a message saying the project runs in Docker, the repo is mounted at `/home/galaxy_game`, and to find the container and build command from the compose configuration. Qwen then ran `docker-compose ps` and used `docker exec -it galaxy_game ...` correctly for the rest of the session. The correction worked once the container was discoverable; the gap is that nothing at the start pointed Qwen to it. Finding: Rule 1 names Rails and RSpec only, and its template uses `docker exec -it web`, the main game's container; the UI project's container is `galaxy_game` (VERIFIED: `GUARDRAILS.md` L29-37, UI compose files, UI `SESSION_GUIDANCE.md` L56). Also noted: the session ran the standalone Tailwind CLI against `app/assets/stylesheets/application.css` and added `@import "tailwindcss"` and `@source` there, while at `f07953b` the Tailwind entry file is `app/assets/tailwind/application.css` and the build writes `app/assets/builds/tailwind.css` (VERIFIED: origin); whether the session's edits are in the right file is not established. Recommended: one line in Rule 1 for projects whose container is not `web`; the UI session guidance names `galaxy_game`, and prompts for UI work point to that file. Priority LOW to MEDIUM. Status: OPEN until applied.

---

**Update 2026-10-31 (evening, Claude web review), to the "Task-drafting workflow overhead" entry above**: Outcome of the sign-in change. The task in `backlog/` was bypassed. A direct prompt (written by Claude; passed to ChatGPT by Tracy, REPORTED) produced a replacement view, pushed on `review/qwen-ui-prototype` as `209d37a` (built CSS, 15:19) and `2e10b1d` (view, 15:26) (VERIFIED: origin). The commits are authored as Tracy, so the link to ChatGPT is INFERRED from the matching title and subtitle strings. Elapsed time from prompt to push was about 20 minutes (INFERRED from message and commit times); the task route took 5 commits over about 14 hours with no implementation dispatched. Defect: the pushed view uses `galaxy-*` color classes that are defined nowhere in the tree at `2e10b1d` or at `f07953b`, the head when read at about 19:50 (VERIFIED: origin). Tracy reports ChatGPT fixed it directly, but the fix was not on origin at `f07953b`, and a screenshot Tracy says was taken after the fix still showed no button fill and a white "Forgot password?" link (REPORTED); the cause is not established (a missing Tailwind rebuild is one possibility, INFERRED). Tracy accepted the page and moved on, tweaking CSS in small steps while the work is in progress (REPORTED). A second change followed the same path: `f07953b` (17:39) ported the public landing page (10 files, +1004/-38) with no task file, while `projects/galaxy-game-ui/tasks/drafts/2026-10-23-CRITICAL-LANDING-PAGE-FOR-PUBLIC-ACCESS.md` covers that area and is still in `drafts/`. A mechanical check that the classes a view uses exist in the built CSS would have caught the defect, so the proposed direct-edit lane should keep it. The sign-in task is still in `backlog/` and is superseded; its disposition is Tracy's call.

---

### 2026-11-02 — ChatGPT review: wiki README changes (commit b04cf2f)
**What happened**: ChatGPT reviewed Claude's recent changes to `docs/wiki/README.md` and identified four documentation consistency suggestions. These are review notes for planning consideration, not implemented changes.

#### Rule 5 — No links out of the wiki
- Clarify that no new links to frozen documentation should be added.
- Existing external links are transitional and should be replaced as relevant content is absorbed into the wiki.
- Do not remove links before their useful content is recovered or the links are no longer needed.
- Historical source paths belong in the migration log as plain text.

#### Rule 11 — Moving content
- Clarify that deleting duplicates applies to duplicate wiki content being consolidated.
- Do not interpret this as permission to delete frozen source documents or task files.
- Preserve the migration log's existing owner-approval requirement for archiving or removing source documents.
- Tasks should become thin implementation work orders, not disappear simply because design text moved to the wiki.

#### Rule 6 — Established intent
- Owner-confirmed decisions can be classified as `ESTABLISHED INTENT`.
- Material recovered from older documents must be evaluated against other sources and current owner direction; its presence in an old document alone does not establish approval.
- Conflicting, unsupported, or unconfirmed material should remain qualified as `DIRECTION` or `OPEN` until resolved.

#### README portal navigation statement
- The existing statement that portal topics stay out of the front door is now too broad.
- Player-facing local-system portal travel intent is documented in `player/getting_started.md`.
- Detailed portal technology and implementation documentation may still be under development.
- This is a consistency suggestion, not a request to change the README now.

**Observed in**: galaxyGame project, wiki review session 2026-11-02 (ChatGPT review of Claude's changes at commit b04cf2f).
**What I already checked**: Current `docs/wiki/README.md` content; `player/getting_started.md` portal mobility section; `status-and-gaps.md` portal gap entry.
**What needs a second opinion**: (1) Should Rule 5 be formalized as an explicit wiki standard? (2) Should Rule 11 clarify the boundary between duplicate consolidation and source preservation? (3) Is the portal navigation statement in README's "Section status" section still accurate given player mobility intent is now documented?
**Priority**: LOW — consistency suggestions for planning review; no immediate action required.
**Status**: OPEN. For Claude's later planning review. No documentation changes are authorized by this entry.
---

### 2026-11-03 — Alternating independent review while refining task files

**What happened**: During preparation of the GalaxyGame UI wiki-recovery task (`projects/galaxy_game/tasks/drafts/2026-11-03-MEDIUM-DOCUMENTATION-UI-WIKI-RECOVERY.md`), ChatGPT drafted and revised the task in response to independent reviews from Grok and Claude. Each review was read-only and tied to a specific commit. ChatGPT assessed the findings against the task template, guardrails, and source documentation, then applied justified corrections before sending the next revision to the other reviewer. The reviewers alternated as needed. Grok ultimately returned **PASS — no changes required** on commit `caf383d5e38ebf5beaea4ad24347e980c359d04e`. The task remains subject to Tracy's human review and approval; reviewer approval does not promote or dispatch it.

**Observed in**: GalaxyGame project, UI wiki-recovery task drafting and review, 2026-11-03.

**What I already checked**:
- The task went through multiple correction rounds addressing findings from both reviewers.
- The latest Grok review explicitly confirmed that prior findings were resolved, identified no new blockers or material omissions, and said the task could be approved without further edits.
- The final review target was an exact commit, and the review was read-only.
- This pattern separates independent task-quality review from Tracy's decision about whether the task's scope and intent should be approved.

**What needs a second opinion (Claude workflow review)**:
1. Should alternating Grok and Claude reviews become the recommended pattern for task files that need independent review and correction?
2. Is the sequence clear and proportionate: ChatGPT drafts/edits; one independent reviewer examines an exact commit; ChatGPT evaluates and applies justified findings; the reviewers alternate after corrections until one returns an explicit no-changes-required pass; Tracy then performs the human review?
3. Should the workflow require reviewers to work read-only, cite the exact commit reviewed, distinguish blockers/major/minor/cosmetic findings, and avoid reopening already-resolved findings without new evidence?
4. How should the process avoid unnecessary review churn—for example, by consolidating valid findings into one correction pass and not making cosmetic edits solely to satisfy optional suggestions?
5. Should the workflow be documented in an existing task-review or planning guide, or is recording the pattern here sufficient until it has been used on more than one task?

**Proposed pattern for evaluation**:
- ChatGPT prepares and maintains the task file, checking findings against the actual repository guidance and source material rather than accepting reviewer suggestions automatically.
- Grok and Claude alternate as independent, read-only reviewers. Each review names the exact commit and returns a clear verdict with actionable findings.
- After a review, ChatGPT consolidates and applies justified corrections, then sends the new commit to the other reviewer.
- Continue only while a reviewer identifies valid changes. The stopping condition is an explicit **PASS — no changes required** from either independent reviewer.
- Tracy performs the final human review and decides whether to approve/promote the task. Independent approval does not authorize moving, committing, pushing, or dispatching a task unless separately authorized by the human.
- Optional cosmetic suggestions do not require another edit/review cycle unless Tracy considers them worthwhile.

**Priority**: LOW — promising workflow improvement demonstrated on one task; worth validating before broad adoption.

**Status**: OPEN. Request Claude's assessment before changing shared workflow documentation. The pattern is proposed for evaluation, not yet a mandatory process. Human review and approval remain required.

**Addendum 2026-11-06 (web review session)**: PARTLY ADDRESSED; still OPEN. Recorded in `REVIEW_AGENT_GUIDE.md` (`ddadc92`, VERIFIED by read-back from origin): review requests carry the task file, `TASK_TEMPLATE.md` and the guide as attachments with the commit they came from, and the reviewer states that commit (question 3, exact commit); after REVISE the reviewer re-checks only the listed items, so resolved findings are not reopened without a listed item (questions 3 and 4); each review is one pass with one complete list, which is the consolidation question 4 asks for; and a second failed re-check stops the task and Tracy decides, possibly on the direct lane. Not decided: whether alternating Grok and Claude reviews is the recommended pattern (questions 1, 2 and 5), whether findings carry blocker, major, minor and cosmetic labels, and whether reviewers must be read-only. The "PASS — no changes required" this entry uses corresponds to GO in the guide's vocabulary (INFERRED).

### 2026-11-04 — Cross-project design-intent authority and documentation-sprawl prevention

**What happened**: During GalaxyGame wiki and UI workflow work, Tracy reiterated that documentation sprawl must not recur. The same design intent should not be copied across project READMEs, task files, handoffs, planning notes, and multiple reference documents. Each project should have a clearly identified canonical home for its established design intent and development direction. That home might be a wiki, a project-root document, a README, an architecture/design document set, or another existing project structure; the workflow should not prescribe one format or location. Implementation tasks should reference that source rather than restating or independently redefining it.

**Observed in**: GalaxyGame wiki rebuild and GalaxyGame UI project documentation cleanup, 2026-11-03 to 2026-11-04.

**What I already checked**:
- rules/GUARDRAILS.md contains documentation rules, task lifecycle rules, duplicate-task safeguards, and universal governance rules (MAG-1 through MAG-6).
- MAG-6 says durable universal workflow rules belong in rules/GUARDRAILS.md, and project guidance must not become a duplicate task tracker or duplicate durable records.
- The current documentation rules do not clearly establish a cross-project rule requiring each project to identify and use its canonical source of design intent, regardless of format or location, nor do they explicitly require agents to reuse/update that source instead of creating parallel explanations.
- projects/agent-tasks/README.md describes shared workflow infrastructure but does not establish this project-level design-intent/documentation pattern.

**What needs a second opinion (Claude workflow review)**:
1. Confirm whether this is a genuine gap in the current shared workflow, or whether an existing rule already establishes it sufficiently. Cite the exact rule and explain how agents are expected to apply it across projects.
2. If it is a gap, recommend the smallest change to an existing authoritative workflow document—preferably rules/GUARDRAILS.md—rather than creating another policy or guidance file.
3. Assess a universal development-documentation pattern along these lines:
   - Each project identifies the existing canonical home for established design intent, goals, constraints, rationale, and approved direction. This may be a wiki, a document at the project root, a README, architecture/design documents, or another established structure. Do not assume all projects need a wiki or that the canonical source must live in a particular folder.
   - Review how the other projects currently organize this information before recommending a standard. Determine whether their README, SESSION_GUIDANCE, architecture docs, or other existing files already serve distinct purposes; do not assume any one of them is the design-intent authority without checking.
   - Agents inspect the relevant docs/wiki, current code/data, and existing tasks before drafting or changing development work. Do not treat an old task, handoff, frozen document, or copied summary as independent authority.
   - Code and data define what is currently implemented; when implementation conflicts with documented intent, report the discrepancy for human resolution rather than silently changing either source. (GalaxyGame's stated principle is “code wins; document conflicts” for describing current implementation, while the wiki preserves owner-confirmed intent.)
   - If required design intent is missing or contradictory, surface the gap and resolve it in the appropriate existing canonical source before expanding implementation tasks. Do not invent intent or create a parallel spec. If no suitable source exists, recommend the smallest appropriate home based on that project's structure and ask for human direction before creating or relocating documentation.
   - Keep task files focused on actionable work, scope, dependencies, and acceptance criteria; reference the canonical docs/wiki instead of copying design explanations. Move durable decisions and intent into their proper source, not into repeated task/handoff text.
   - Before creating any README, planning note, status document, reference guide, or other artifact, inspect existing files and determine whether the information belongs in an existing source. Prefer updating that source or linking to it. Do not create a new document merely to describe this anti-sprawl policy.
   - Apply this consistently across all projects, while respecting projects that do not yet have a wiki: use their existing canonical design documentation and do not mandate bulk wiki creation without a project need and human approval.
4. Identify the appropriate existing rule/section and any necessary boundary or wording changes so this principle complements, rather than conflicts with, task-file authority, code reality, project-specific guidance, and human decision authority.

**Priority**: HIGH — cross-project development practice; intended to prevent recurrence of duplicated and conflicting project documentation.

**Status**: OPEN. Claude to assess the existing workflow and recommend the minimal in-place guidance change. No shared workflow documentation changes are authorized by this entry; Tracy will decide whether to approve a follow-up change.

**Update 2026-11-05 (Claude web review)**: Applied as the design-intent paragraph at the end of `rules/GUARDRAILS.md` (`dc1ef40`, VERIFIED on origin). It makes the project's `SESSION_GUIDANCE.md` (or README) name where design intent lives, recommends but does not require a wiki, has drafting agents propose missing intent as unconfirmed wording for Tracy to approve, and says to check for an existing source before creating a README, plan, status or reference document. No new rule or file was added. Status: RESOLVED, except that each project's guidance still has to name its intent source. Galaxy Game's is the wiki rebuild in progress; other projects add the line when they next touch their guidance.

### 2026-11-05 — Planning Agent created handoff doc instead of draft task file (TASK_TEMPLATE.md format gap)

**What happened**: Planning Agent (Qwen) was tasked to research Hyku 7.2.0 testing requirements and create draft task file(s) in `tasks/drafts/` using TASK_TEMPLATE.md format. Instead, Qwen created comprehensive testing plan content but stored it as a handoff-style document (`2026-11-05-HYKU-7.2.0-SEARCH-BUG-LOCAL-TESTING-PLAN.md` in `handoffs/` directory, untracked/uncommitted). The document contains excellent research and testing phases, but violates the planning workflow: wrong location, wrong format (no YAML frontmatter, no DRAFT STATUS NOTE, no DRAFT REVIEW CHECKLIST, no Agent Dispatch Interface block), and wrong artifact type (handoff report vs. task file).

**Observed in**: wvulibraries_knapsack project, planning session 2026-11-05 (Qwen, Hyku 7.2.0 root-cause investigation research).

**What I already checked**:
- PLANNING_AGENT_SESSION_START.md § "Procedure for Creating Draft Tasks" (VERIFIED: requires tasks/drafts/ location, TASK_TEMPLATE.md format, YAML frontmatter with `status: draft`, DRAFT STATUS NOTE section, DRAFT REVIEW CHECKLIST section, full Agent Dispatch Interface block).
- TASK_TEMPLATE.md (VERIFIED: defines mandatory YAML fields `status`, `priority`, `type`, `system_domain`, `mvp_alignment`, `local_worker_safe`, and mandatory post-YAML sections including DRAFT STATUS NOTE, DRAFT REVIEW CHECKLIST, and Agent Dispatch Interface).
- Planning prompt delivered to Qwen (REPORTED: prompt referenced PLANNING_AGENT_SESSION_START.md and TASK_TEMPLATE.md, but did not include concrete example showing YAML frontmatter structure or explicitly contrast task-file format vs. handoff-document format).
- Current Qwen output state (VERIFIED: file at `projects/wvulibraries_knapsack/handoffs/2026-11-05-HYKU-7.2.0-SEARCH-BUG-LOCAL-TESTING-PLAN.md` is untracked, uncommitted; `tasks/drafts/` directory exists and contains previous drafts in correct format).

**Root cause analysis**:
1. **Prompt ambiguity**: The planning prompt said "create draft tasks" but did not sufficiently distinguish between research-output documents (which look like handoff reports or testing plans) and task-file artifacts (which require YAML + specific sections). Qwen appears to have interpreted "create a testing plan" as a deliverable document (which is reasonable from a general perspective) rather than as task file wrapper.
2. **Format specificity gap**: The prompt mentioned TASK_TEMPLATE.md but did not provide a concrete before/after example showing what a draft task file looks like (YAML frontmatter, section headers, DRAFT STATUS NOTE populated, etc.). Without that visual anchor, the distinction between "comprehensive planning document" and "TASK_TEMPLATE.md-formatted draft task" can blur.
3. **Handoff vs. task vocabulary**: The prompt correctly stated "leave uncommitted" (good), but the artifact type was ambiguous. Handoff documents are typically stored in `handoffs/` and often represent research output or session summaries. Draft tasks are structured differently and stored in `tasks/drafts/`. The vocabulary collision (both can contain planning/research content) led to wrong directory and wrong format.

**What needs a second opinion**:
1. Should the planning prompt be enhanced to include a concrete TASK_TEMPLATE.md example showing YAML frontmatter, DRAFT STATUS NOTE section, and DRAFT REVIEW CHECKLIST with sample content? This would give agents a visual anchor for what "task file" means.
2. Is there a gap in PLANNING_AGENT_SESSION_START.md § "Procedure for Creating Draft Tasks" in distinguishing research-output (handoff docs) from task-file (TASK_TEMPLATE.md format)? Should that section explicitly say "DO NOT create a handoff document; create a task file instead"?
3. For this specific session: Should Qwen be asked to convert the existing comprehensive testing-plan content into a proper TASK_TEMPLATE.md-formatted draft task file (moving phases/procedures into task sections, filling YAML frontmatter, populating DRAFT STATUS NOTE/CHECKLIST, adding dispatch interface)? Or should the handoff document be discarded and Qwen start over with the format-correct task file?
4. Is this a one-off misunderstanding or a sign that the planning workflow needs stronger format guidance for all future planning agents?

**Priority**: MEDIUM — affects planning-session output quality and delays task dispatch into review gate; impacts wvulibraries_knapsack Hyku testing workflow immediately; may recur if prompt clarity is not improved before future planning sessions across all projects.

**Status**: OPEN. Immediate action: Determine whether to ask Qwen to convert existing content to task-file format (efficient reuse of research) or re-prompt with improved example + specificity. Longer-term: Consider adding a concrete TASK_TEMPLATE.md example to PLANNING_AGENT_SESSION_START.md or creating a dedicated "Draft Task Format Example" document for planning agents.

### 2026-11-05 — Draft-task review workflow: when human reviews (not documented clearly)

**What happened**: User clarified the actual draft-task review workflow during planning session setup: (1) Planning agent creates draft + pushes to git, (2) Planning agent prepares review prompt, (3) Web agent (Claude/Grok/ChatGPT) reviews and issues disposition (GO/REVISE/STOP), (4) If REVISE: planning agent gets feedback, updates draft, re-pushes, web agent re-reviews (loop with different agents if needed), (5) Once any web agent issues GO: human reviews the finally-approved draft, (6) Human suggests final tweaks, then approves for implementation. Human does NOT review intermediate drafts or iterations — only when a web agent issues GO.

**Observed in**: wvulibraries_knapsack project, planning session 2026-11-05 setup (workflow clarification).

**What I already checked**:
- REVIEW_AGENT_GUIDE.md (VERIFIED: defines GO/REVISE/STOP dispositions, says human authorizes commits after reviewer GO, but does NOT explicitly state that human waits for reviewer GO before reviewing draft)
- PLANNING_AGENT_SESSION_START.md § "Procedure for Creating Draft Tasks" (VERIFIED: describes draft creation and review gates, but does not clearly state the human-review timing: specifically, that human reviews only after web agent GO)
- TASK_TEMPLATE.md (VERIFIED: describes draft status and dispatch, but does not clarify human-review checkpoint)
- Related workflow docs (VERIFIED searches for "human reviews" / "approval workflow" / "disposition timing")

**Root cause**: Workflow timing ambiguity. The docs say:
- "Review agent provides GO/REVISE/STOP" ✅
- "Human authorizes commits after GO" ✅
- But NOT: "Human reviews draft only after web agent GO (not before)" ❌
- And NOT: "Web agents iterate with planning agent until GO; human doesn't see intermediate versions" ❌

This is particularly important because:
1. **Efficiency**: Human doesn't waste review time on drafts that haven't passed web agent quality gate
2. **Sequence clarity**: Planning agent must know to push + prepare review prompt immediately (not wait for human approval first)
3. **Iteration loop**: Planning agent iterates with web agents until GO, then hands off to human
4. **Scope boundary**: Separates "web agent assessment" (GO/REVISE/STOP) from "human approval" (final tweaks + move to backlog)

**What needs a second opinion**:
1. Should PLANNING_AGENT_SESSION_START.md § "Procedure for Creating Draft Tasks" add an explicit step explaining: "Human will not review the draft until a web agent issues GO. Planning agent iterates with web agents (possibly multiple review cycles with different agents) until GO is achieved. Once GO, human reviews the approved draft, suggests final tweaks, then approves for implementation."?
2. Should REVIEW_AGENT_GUIDE.md's "GO disposition" section (currently line 78) be expanded to explicitly say: "When you issue GO, human will review the draft next (no additional review iterations needed). Human approves and the task moves to backlog for implementation dispatch."?
3. Should TASK_TEMPLATE.md (Agent Dispatch Interface section) clarify that planning agent pushes immediately after creating draft, not after human approval?
4. Is a separate "Human Review Checkpoint" section needed in one of the core workflow docs to define: what human is looking for (final tweaks, not fundamental issues), what authority human has (suggest changes, approve, or request revision from web agent), and what "final approval" means?

**Priority**: MEDIUM — affects efficiency and clarity of multi-agent review workflow. Currently working as intended (user confirmed the workflow), but not documented clearly enough for future agents to follow without explicit guidance.

**Status**: OPEN. Recommendation: Add explicit human-review-timing section to PLANNING_AGENT_SESSION_START.md under "Procedure for Creating Draft Tasks," explaining that human reviews only after web agent GO, and planning agent iterates with web agents until that point. Consider adding similar clarification to REVIEW_AGENT_GUIDE.md's GO disposition section.

**Addendum 2026-11-06 (web review session)**: Still OPEN, with one change. The review loop in step (4) now has a cap, recorded in `REVIEW_AGENT_GUIDE.md` (`ddadc92`, VERIFIED by read-back from origin): after REVISE the reviewer re-checks only the listed items, and a second failed re-check stops the task for Tracy to decide, possibly on the direct lane. That is a human checkpoint before any GO, so the wording asked for in question 1 ("the human does not see intermediate versions") needs the exception "unless the re-check cap is reached". Questions 1, 3 and 4 are untouched; question 1 belongs with open item P2 (the `PLANNING_AGENT_SESSION_START.md` Task Creation Workflow). Question 2: the guide's GO outcome does not yet say the human reviews next; that is not in `ddadc92`.

### 2026-11-05 — File creation guidelines not clearly documented (handoffs vs task files vs session prompts)

**What happened**: Session guidance and workflow clarification discovered current documentation gap. Standing workflow practice:
- **Handoff files** (.md in handoffs/) — session work output passed to next session; includes research findings, test results, investigations, recommendations
- **status.md** — current project status, tracking what's done/active/blocked, updated per session
- **NEEDS_REVIEW.md** — workflow uncertainties, documentation gaps, things not ready for formal task files yet (e.g., "should we create a task for this?" or "Claude tuning needed for this workflow")
- **Simple prompts** (chat, not files) — session guidance, clarifications, adjustments; copy-paste to other sessions without file clutter
- **Task files** (TASK_TEMPLATE.md format in tasks/drafts/) — formal work units for larger items, planning agent research output, implementation blocker investigations; reserved for work that needs multi-agent review gates

**Observed issue**: Confusion about when to create files vs. keep guidance as prompts. Result: unnecessary files left in repo (clutter for future cleanup). Examples:
- QWEN-ADJUSTMENT-2026-11-05.txt (should have been prompt-only)
- QWEN-CORRECTION-PROMPT-2026-11-05.txt (should have been prompt-only, OR if kept, should be explicit that it's for dispatch and removed after Qwen executes)

**What I already checked**:
- HUMAN_WORKFLOW_GUIDE.md (VERIFIED: does not document file-creation guidelines)
- PLANNING_AGENT_SESSION_START.md (VERIFIED: does not document when to use files vs. prompts)
- IMPLEMENTATION_AGENT_SESSION_CLOSEOUT.md (VERIFIED: does not document what belongs in handoffs vs. task files)
- README.md (VERIFIED: does not document file-organization principles)

**Root cause**: Standing workflow is well-understood (user has clear mental model) but not documented for agents to follow. Leaves interpretation to individual agents, leading to inconsistency and clutter.

**What needs a second opinion**:
1. Should there be a "File Creation Guidelines" or "Repository Organization" section in one core doc (e.g., HUMAN_WORKFLOW_GUIDE.md, README.md, or new REPOSITORY_STRUCTURE.md)?
2. Should the section include:
   - Explicit decision tree: "Is this a task file, handoff, prompt, or status update?"
   - When to create task files (complexity threshold? multi-agent review needed?)
   - When session prompts suffice (one-off guidance, clarifications, adjustments)
   - When handoffs are appropriate (multi-session work transition)
   - Examples of each (good vs. bad examples)
3. Should there be cleanup guidance for agents: "If you create a file for dispatch (like QWEN-CORRECTION-PROMPT-2026-11-05.txt), explicitly mark it for removal after execution or make clear its lifecycle"?
4. For current session: Should QWEN-CORRECTION-PROMPT-2026-11-05.txt and QWEN-ADJUSTMENT-2026-11-05.txt be removed, or kept as reference/template for future similar prompts? (User decision.)

**Priority**: MEDIUM — affects repo organization, prevents clutter accumulation, and clarifies expectations for agents. Can be resolved in planning session with Qwen to establish standing guidelines.

**Status**: OPEN. Recommendation: Create "File Creation Guidelines" section in HUMAN_WORKFLOW_GUIDE.md or similar, with decision tree + examples. Then update agent-specific docs (PLANNING_AGENT_SESSION_START.md, IMPLEMENTATION_AGENT_SESSION_CLOSEOUT.md) to reference it.


### 2026-11-05 — Planning agent responsibilities for status.md and handoff content not explicitly documented

**What happened**: Workflow clarification revealed standing practices for planning agents:
1. **Update status.md during planning session** — keep current with where project is (not just at closeout)
2. **Purge/archive old data** — keep status.md lean and focused on current work (not historical cruft)
3. **Handoffs contain exact work** — handoff files (.md in handoffs/) should contain completed work output or deliverables (research findings, testing results, analysis); task files go to tasks/drafts/ for review gates

**Observed issue**: This responsibility isn't explicitly stated in PLANNING_AGENT_SESSION_START.md or PLANNING_AGENT_CLOSEOUT.md, leaving it to interpretation. Result: status.md may become cluttered with old entries, or planning agents may not know to update it during the session.

**What I already checked**:
- PLANNING_AGENT_SESSION_START.md (VERIFIED: mentions handoffs briefly but doesn't explicitly state planning agent should update status.md mid-session)
- PLANNING_AGENT_CLOSEOUT.md (VERIFIED: does not specify status.md update responsibility or purge/archive guidance)
- README.md (VERIFIED: project-level status tracking not explained)

**Root cause**: Clear practice (user has mental model) but not written into agent responsibilities. Similar to file-creation guidelines gap.

**What needs a second opinion**:
1. Should PLANNING_AGENT_SESSION_START.md include a step: "Begin by reviewing and updating status.md to reflect current project state (add new items, archive old ones)"?
2. Should PLANNING_AGENT_CLOSEOUT.md specify: "Update status.md before closing session to ensure next session has clean, current state"?
3. Should there be a "Status.md Maintenance" guideline clarifying:
   - What stays in status.md (active work, blockers, current focus)
   - What moves to handoffs or archive (completed work, historical context)
   - When/how to purge old entries
4. Should handoff format guidance clarify: "Handoffs contain the completed work output (research findings, test results, reports); they are NOT task files. Task files go to tasks/drafts/"?

**Priority**: MEDIUM — affects clarity of planning agent role and project tracking cleanliness. Can be bundled with file-creation guidelines work in Qwen planning session.

**Status**: OPEN. Recommendation: Incorporate into "Planning Agent Responsibilities" section (new or updated) covering: session startup (review + update status.md), mid-session (maintain status.md), closeout (finalize status.md), and handoff/task file distinction.


### 2026-11-05 — Planning agent scope and research session separation not explicitly documented

**What happened**: Workflow clarification revealed standing practice for planning agent role boundaries:
1. **Planning agents focus on specific work** — research OR planning, not both simultaneously when possible
2. **Implementation agents do implementation** — not planning agents
3. **Separate research sessions** — can spawn dedicated research session to keep planning session lean and low-context
4. **Keep planning sessions focused** — narrow scope reduces context length, improves quality

**Observed issue**: PLANNING_AGENT_SESSION_START.md describes planning agent role but doesn't clarify:
- Whether planning agents should do deep research + planning in one session (context bloat) or separate them
- When to spawn a separate research session vs. keep research in planning session
- Clear boundary between planning agent and implementation agent responsibilities
- How to recognize when a planning session is becoming too context-heavy and should split

**What I already checked**:
- PLANNING_AGENT_SESSION_START.md (VERIFIED: describes planning role but doesn't address context management or research separation)
- PLANNER_ROLE_BOUNDARIES.md (VERIFIED: exists, but need to check if it addresses research separation)

**Root cause**: Planning agent role is understood in practice (user has clear model) but not documented for agents. Leaves interpretation to individual sessions, risking context bloat and reduced work quality.

**What needs a second opinion**:
1. Should PLANNING_AGENT_SESSION_START.md or PLANNER_ROLE_BOUNDARIES.md include guidance: "If research is deep/extensive, consider spawning separate research session to keep planning session focused"?
2. Should there be a context-length threshold: "If research investigation exceeds X lines, spawn research session instead of combining"?
3. Should handoff format clarify: "Deep research findings go to research handoff; planning session handoff contains only the planning output (task files, recommendations, next steps)"?
4. Should implementation agent docs explicitly state: "Implementation agents execute; planning agents do not implement"?

**Priority**: MEDIUM — affects quality of planning sessions and context efficiency. Can be bundled with other planning agent responsibility improvements in Qwen planning session.

**Status**: OPEN. Recommendation: Clarify in PLANNER_ROLE_BOUNDARIES.md (or new section in PLANNING_AGENT_SESSION_START.md): when to do research in-session vs. spawn separate research session; context-length boundaries; handoff separation for deep research vs. planning output.


### 2026-11-05 — Prompt lifecycle and modification rules not documented for multi-agent workflows

**What happened**: Workflow practice clarified for prompt management in multi-agent sessions (planning + review agent coordination):
1. **Prompts sent to agents are locked** — once sent (to user, another session, or review agent), no modifications to that prompt
2. **Steering can be sent to active sessions** — if an agent is actively running/working, steering/guidance can be sent mid-session to refine work
3. **New full prompts only on explicit request** — if changes needed after sending, require explicit "create new prompt" instruction, not assumed updates

**Observed issue**: This rule isn't documented for review agents or web agents coordinating with planning agents (Qwen + Claude/Grok/M365 workflows). Result: agents may not understand when prompts can be modified vs. when they're locked, or when steering vs. new prompts are appropriate.

**What I already checked**:
- REVIEW_AGENT_GUIDE.md (VERIFIED: does not document prompt lifecycle or modification rules)
- PLANNING_AGENT_SESSION_START.md (VERIFIED: does not document prompt workflow for multi-agent coordination)
- DIRECT_SESSION_TEMPLATE.md (VERIFIED: does not document prompt lifecycle)

**Root cause**: Clear practice in sessions (user enforces it) but not written into agent responsibilities. Affects coordination between planning agents and review/web agents.

**What needs a second opinion**:
1. Should REVIEW_AGENT_GUIDE.md include a "Prompt Workflow" section explaining:
   - Prompts sent to you are final; no modifications after sending
   - Steering/guidance may arrive mid-review if clarification needed
   - If significant changes needed, you'll receive explicit "new prompt" instruction, not assumed updates
2. Should PLANNING_AGENT_SESSION_START.md clarify planning agent's responsibility:
   - Once review prompt is sent (for dispatch to M365/Claude/Grok), it's locked
   - Can only add steering to active agent session or request new prompt
   - When coordinating with review agents, prompt stability is critical
3. Should multi-agent coordination docs (if they exist) document prompt stability as a standing rule?

**Priority**: MEDIUM — affects multi-agent workflow clarity and coordination patterns. Important for planning + review agent workflows (Qwen + M365/Claude pairings).

**Status**: OPEN. Recommendation: Add "Prompt Lifecycle and Modification Rules" section to REVIEW_AGENT_GUIDE.md and PLANNING_AGENT_SESSION_START.md, explaining locked prompts, steering for active sessions, and explicit new-prompt requests.

### 2026-11-05 — Web agent GitHub access capabilities differ; affects dispatch strategy and agent pairing

**What happened**: During wvulibraries_knapsack Hyku 7.2.0 testing task review, M365 Copilot was sent a review prompt with pasted task file and template files (no GitHub URLs). M365 successfully performed rigorous template conformance auditing. Follow-up clarification and capability testing revealed:

**Confirmed GitHub access capabilities:**
- ✅ **Claude**: Can read GitHub directly; provides updated files for download + git commands to apply locally (user runs: move file, commit, push)
- ✅ **Grok**: Can read GitHub directly; provides updated files for download + git commands to apply locally (user runs: move file, commit, push)
- ✅ **ChatGPT**: Full GitHub access — can read + commit/push directly to repo; updates land automatically
- ❌ **M365 Copilot**: Cannot access GitHub URLs (tested 2026-11-05; M365 cannot retrieve files from GitHub direct links, requires copy-paste)
- ❌ **Perplexity**: Cannot access GitHub (confirmed by user knowledge)
- ❌ **Gemini**: Cannot access GitHub (confirmed by user knowledge)

**Workflow impact — agent pairing strategy:**
1. **Non-repo agents + Qwen pair**: M365 Copilot, Perplexity, Gemini draft tasks; Qwen fills verification gaps from repo; repo-capable agents review from git. Pattern works well: drafter provides intent/content structure; Qwen provides verified repo evidence; reviewer confirms against live files.
2. **Claude/Grok (read-only + file delivery)**: Read GitHub directly; review tasks and provide updated files for download + git commands for local apply (user runs: move file, commit, push). Preferred for high-confidence reviews. Follow GUARDRAILS Rule 26 (updates happen only when explicitly authorized).
3. **ChatGPT (full commit access)**: Reads GitHub and commits/pushes directly to repo. Use for task updates, corrections, or implementation work requiring in-place file modifications that can land immediately. Follows Rule 26.
4. **Dispatch prompt construction differs by agent**: 
   - Non-repo agents (M365, Perplexity, Gemini): ALL files must be copy-pasted. URLs alone insufficient.
   - Repo-capable agents (Claude, Grok): Can reference GitHub URLs directly, cite commits, review files.
   - ChatGPT: Can reference GitHub URLs directly, cite commits, and commit changes automatically.

**Observed evidence:**
- M365 review 2026-11-05 (VERIFIED): When pasted files were provided, M365 performed template conformance audit with specific citations to TASK_TEMPLATE.md and REVIEW_AGENT_GUIDE.md. When files were unavailable, M365 earlier proceeded with speculative assessment (without templates). With files: high-quality, specific feedback. Without files: lower confidence.
- Claude and Grok reviews (VERIFIED): Both agents read GitHub directly, provide updated files for download + git commands for local apply (user executes: move file, commit, push). Quoted lines accurately and cited commits across multiple sessions (REPORTED by user as established capability).
- ChatGPT (VERIFIED): Full GitHub access with direct commit/push to repo. Prior review showed accuracy issues (2026-10-24: line numbers cited did not match files); accuracy testing recommended before primary review use. Strength: can implement and commit changes directly.
- Existing multi-agent workflow (Qwen + non-repo reviewers; Claude/Grok file-delivery reviewers; ChatGPT implementer): Currently documented for some flows but not formally codified.

**What I already checked**:
- M365 GitHub access test result (VERIFIED: attempted fetch failed; M365 returned that it cannot access external URLs)
- User's stated knowledge of Perplexity and Gemini capabilities (REPORTED: confirmed by user; test results not independently verified)
- Prior ChatGPT review accuracy (REPORTED in earlier NEEDS_REVIEW.md entry: line-number mismatch observed)
- Existing MODEL_SELECTION_GUIDE.md (VERIFIED: lists agents but does not distinguish repo vs. no-repo capabilities; marked for archival/retirement in earlier OPEN entry 2026-10-20)

**What needs a second opinion**:
1. **ChatGPT accuracy for reviews**: Should ChatGPT be used for high-stakes reviews, or reserved for direct implementation/updates where accuracy of edits is more critical than accuracy of assessment?
2. **ChatGPT commit authority**: Does ChatGPT's commit access fall under GUARDRAILS Rule 26 (human approval before commit), or is the task description + agent decision sufficient?
3. **Dispatch prompt templates**: Should PLANNING_AGENT_SESSION_START.md or WEB_AGENT_SESSION_START.md document that review prompts for non-repo agents MUST include copy-pasted files, and prompts for Claude/Grok MAY reference URLs, while ChatGPT can work directly on the repo?
4. **Documentation scope**: Should this capability information live in:
   - A standalone "Agent Capabilities Matrix" (new file)?
   - An expanded MODEL_SELECTION_GUIDE.md (if kept instead of retired)?
   - A section in WEB_AGENT_SESSION_START.md (one doc per agent type)?
   - A section in PLANNING_AGENT_SESSION_START.md (decision logic for choosing agents)?

**Recommended approach**:
- Document agent capabilities matrix:
  - **Claude/Grok**: Read GitHub directly; provide updated files for download + git commands to apply locally (user runs: move, commit, push). Preferred for high-confidence reviews.
  - **ChatGPT**: Full repo access (read + write); commits/pushes directly. Use for task updates/corrections that can land immediately.
  - **Non-repo agents (M365, Perplexity, Gemini)**: Pair with Qwen for drafting; copy-paste all files in review prompts.
- Create decision logic: 
  - "Task review needed? → Claude or Grok (read files, deliver corrections as download + git commands)"
  - "Task needs immediate changes? → ChatGPT (reads GitHub, commits/pushes directly)"
  - "New task being drafted? → Non-repo agent (M365/Perplexity/Gemini) + Qwen pair"
- Document dispatch-prompt templates per agent type (with/without URLs, file inclusion requirements).
- Establish accuracy verification for ChatGPT: "Test quotes three lines from named file at named commit; lines must match."
- Update MODEL_SELECTION_GUIDE.md or create new capability documentation reflecting these roles and delivery methods.

**Priority**: MEDIUM — affects all future multi-agent workflow designs across all six projects. Proper capability documentation prevents sending review prompts to agents who cannot access required files, and clarifies agent roles (Claude/Grok for reviewed files + delivery; ChatGPT for direct implementation with commit access).

**Status**: OPEN. For Claude's independent review of the capability matrix, agent roles, delivery methods, and dispatch-prompt templating. No immediate action needed; this is documentation planning for multi-agent workflows.

---

### 2026-11-05 — Review-gate artifact provisioning affects review consistency across agents

**What happened**: During Hyku task review work, some agents could read URLs directly while others could not. Review outcomes became more consistent when all required governing artifacts were attached to the review request (task file + TASK_TEMPLATE.md + REVIEW_AGENT_GUIDE.md) rather than referenced by URL. A reviewer without the governing files could not reliably perform template-conformance checks. The key distinction is that this is not fundamentally a tool-access issue; it is about whether the review request itself includes the artifacts necessary for reliable assessment.

**Observed in**: agent-tasks project, Hyku task review session 2026-11-05

**What I already checked**: Review workflows and dispatch guidance do not clearly state whether review requests should always include governing artifacts. No existing NEEDS_REVIEW entry covers this specific concern (VERIFIED: all existing entries address vocabulary conflicts, document duplication, artifact lifecycle, authority boundaries, tool-access limitations, or delegation overhead — none address whether the review request format should mandate including governing artifacts as attachments for consistency).

**What needs a second opinion**: (1) Should the Agent Dispatch Interface (TASK_TEMPLATE.md dispatch block) or REVIEW_AGENT_GUIDE.md explicitly mandate that every review request includes all governing artifacts as attachments rather than URLs? (2) Does this apply universally for consistency, or only to reviewers who may lack direct URL access?
**Priority**: MEDIUM — affects review-gate validity across agents with different tool capabilities
**Status**: OPEN. No governance decision at capture time. Awaiting later Claude workflow-review pass to determine whether this becomes: (a) required review package, (b) recommended review package, or (c) non-issue after future workflow adjustments.

**Addendum 2026-11-06 (web review session)**: RESOLVED. Decision by Tracy, option (a): the review package is required for every reviewer (REPORTED, 2026-11-06). Basis: a Copilot review the day before could review but had no GitHub access, while Claude, Grok and ChatGPT can review against GitHub (REPORTED); a web agent that needs data from the project machine asks for it, and Qwen gathers it and pastes raw output into the package. Recorded in `REVIEW_AGENT_GUIDE.md` (`ddadc92`, VERIFIED by read-back from origin): a section "Review Package (Required Before Review)" and item 6 of the dispatch-prompt block. Question 1: the guide and its dispatch block carry it, and `TASK_TEMPLATE.md` is unchanged, since its dispatch block is the implementation startup contract. Question 2: it applies to every reviewer, whatever its tool access. Open follow-ups: the guide says the dispatch fragment should also be added to any handoff template that ships review prompts, and whether `PLANNING_AGENT_SESSION_START.md` or others carry item 6 has not been checked; line 7 of the guide still says GitHub Copilot is not used for review work (Tracy's call). The Status line above is left as written; this addendum is the current status.

---

### 2026-11-07 — Workflow is still experimental: lanes, review stages, model roles and where design intent lives

**What happened**: A draft task went through review repeatedly until Tracy stopped it; the fix itself took a few minutes (REPORTED, Tracy, 2026-11-06). A Claude web session and Tracy then went through the workflow documents. Tracy's positions, all REPORTED and all provisional (the workflow is being tried out, not fixed):
- A task file carries details and work that cannot be done now. It is not a gate on small work. Small work goes to Qwen after the three-file startup (GUARDRAILS, project README, project SESSION_GUIDANCE), one piece of work per session. Other work noticed along the way is captured for a planning session to turn into a task file.
- For task files: a no-git agent checks format against `TASK_TEMPLATE.md`; a git-capable agent checks content against the code and the design-intent source; a final reviewer; then Tracy. Reviewers fix what they can verify and return the file with a list of changes, which is faster than sending findings back to Qwen. A reviewer that is unsure stops and asks Tracy, and the answer is recorded in the design-intent source.
- An agent may commit and push when Tracy directs it and names the files (ChatGPT with GitHub integration is the example). Not answered: whether that includes moving a task from `drafts/` to `backlog/`.
- Design intent has one home per project. For Galaxy Game it is `docs/wiki` in the galaxyGame repo; the rest of `docs/` and both `wiki_reorganization` folders are frozen. The wiki is updated first and tasks point to it. An agent unsure of intent reads and quotes what exists and shows Tracy any conflict; it does not write a second statement.
- Models: pairing a no-git web model with Qwen works well and sessions last longer; ChatGPT is paired directly with Qwen for the UI prototype. Office 365 / WVU Copilot is limited to WVU and Samvera work by Tracy's choice (no limit seen; little or no repo reading). GitHub Copilot is budget-limited. Claude and Grok read the repos directly; writing has never been tried. A write trial by Claude on 2026-11-07 was refused: "link your GitHub account".

**Observed in**: agent-tasks, web review session 2026-11-06 to 2026-11-07. The document findings below are VERIFIED from reading the files in a clone of origin on 2026-11-07.

**What I already checked**: The entries "Web agent GitHub access capabilities differ" and "Review-gate artifact provisioning" (both 2026-11-05) cover parts of this. Not yet covered:
- `REVIEW_AGENT_GUIDE.md` (`ddadc92`) merged format and content into one pass; a two-stage flow would reverse that.
- `MODEL_SELECTION_GUIDE.md` recommends agents by role, not by stage, and its star ratings have no evidence behind them (the file says so). `notes/AGENT_NOTES.md` says model facts live there and nowhere else, but four other files carry some. "Copilot" names four different things across the docs.
- `HUMAN_WORKFLOW_GUIDE.md` assumes a local planning agent between every step, does not mention the direct lane, and still points to `SIMPLE_HANDOFF_TEMPLATE.md`.
- `PLANNING_AGENT_SESSION_START.md` keeps the pairing patterns under a DEPRECATED heading; `WEB_AGENT_SESSION_START.md` says only the human commits and pushes.
- The three-file startup is in `DIRECT_SESSION_TEMPLATE.md` and the `TASK_TEMPLATE.md` dispatch block only.

**What needs a second opinion**: (1) Where each piece lives so it is stated once: lanes and stage flow in `HUMAN_WORKFLOW_GUIDE.md`, model facts and trial results in `notes/AGENT_NOTES.md`, with the other files pointing to them. (2) Whether to run one real task through the flow before writing any rule. (3) The round cap (a Claude session suggested three; not confirmed). (4) Drafts to backlog by a directed agent. (5) Where intent lives for Samvera work until a documentation PR lands.

**Priority**: MEDIUM — the documents disagree with how the work is being done, but nothing is blocked.
**Status**: OPEN. No workflow-document changes are authorized by this entry.

---

### 2026-11-09 — Wiki and project documentation maintenance as a general development practice

**What happened**: During Galaxy Game UI development, we identified the need to keep the GalaxyGame wiki updated as implementation and design decisions evolve. This raised a broader workflow question: should documentation maintenance alongside development be an expected practice across all projects, or should it remain a project-specific instruction?

**Observed in**: `galaxy-game-ui` development, 2026-11-09. Related workflow discussion: `2026-11-07 — Workflow is still experimental: lanes, review stages, model roles and where design intent lives`.

**What I already checked**: The existing 2026-11-07 entry addresses the location and authority of design intent, including the GalaxyGame wiki-first approach. It does not explicitly resolve whether documentation maintenance should be a general `agent-tasks` workflow practice. No general workflow decision is being assumed here.

**What needs a second opinion (Claude review)**:
1. Should keeping relevant project documentation current as development proceeds be a general development workflow expectation across projects?
2. Should the general guidance establish a principle while each project's `SESSION_GUIDANCE.md` identifies its documentation sources, authority, and applicable practices?
3. How should projects without an established wiki or formal documentation system be handled?
4. How can this avoid unnecessary documentation overhead, duplicate records, and updates that merely repeat implementation details?
5. How should documentation updates fit into different types of work, including small changes, larger implementation tasks, research, and projects where documentation is maintained separately?

Please consider whether this belongs in general workflow guidance, project-specific guidance, or a combination of both. Recommend the smallest coherent approach and identify any existing guidance that would need adjustment.

**Priority**: MEDIUM — potentially affects development practices across all projects, but no immediate implementation work is blocked.

**Status**: OPEN. For Claude's cross-project workflow review. No general rule or project-specific requirement is approved by this entry.

---

### 2026-11-10 — ChatGPT Free Web workflow, GitHub write capability, and current-state documentation

**What happened**: While working across `galaxy-game-ui`, `galaxyGame`, and `agent-tasks`, Tracy clarified that ChatGPT Free Web should not be required to end a conversation at daily closeout. Useful context can persist across turns/sessions; the durable record should be a dated handoff per project touched, while project `status.md` should remain a concise snapshot of the current state. Older status history should not accumulate indefinitely in the current-state file. Tracy also noted that ChatGPT in this role can read and write repository files directly through its connected GitHub integration, unlike agents that can only read GitHub or must return files for a human/local agent to apply.

**Observed in**: `agent-tasks` workflow discussion, 2026-11-10; direct GitHub edits to `agent-tasks` were used in this role in the preceding session (handoffs and `SESSION_CLOSEOUT.md` update).

**What I already checked**:
- **VERIFIED**: `SESSION_CLOSEOUT.md` now requires a separate per-project handoff under `projects/<project>/handoffs/chatgpt-free-web/` for ChatGPT Free Web sessions touching multiple projects. The rule describes closeout, but does not explicitly distinguish recording the day's work from terminating the conversation.
- **HISTORICAL OBSERVATION — RESOLVED 2026-12-20**: An earlier version of `rules/GUARDRAILS.md` Rule 0 enumerated a VS Code-specific tool set. The current Rule 0 is a session-specific capability-discovery rule: agents must verify the tools actually exposed in their current session and must not infer capabilities from model, provider, product, or editor. This finding no longer describes the current file. The broader agent-specific capability/documentation questions below remain open.
- **VERIFIED**: GUARDRAILS Rule 26 (referenced elsewhere in the repository) requires explicit human approval before commits/pushes. Direct GitHub write capability must not be mistaken for blanket authority to commit, push, merge, or change protected workflow state.
- **VERIFIED**: GUARDRAILS' persistent coordination guidance describes `status.md` as a full historical log. Tracy's intended meaning is different: project `status.md` is the current-state snapshot; dated handoffs and/or a designated archive/history location preserve historical detail. This conflict needs reconciliation rather than another parallel convention.
- **VERIFIED**: The existing `NEEDS_REVIEW.md` entry dated 2026-11-07 already asks Claude to tune the broader experimental workflow (lanes, review stages, model roles, and intent authority). This entry adds concrete ChatGPT Free Web capability and status/handoff lifecycle evidence to that review; it does not approve a new workflow or authorize edits to guidance.

**What needs a second opinion (Claude review)**:
1. **Agent-specific capability guidance**: What is the smallest maintainable way to describe agents' actual capabilities, especially ChatGPT Free Web's ability to inspect and directly update GitHub repository files? Should this be a root-level `CHATGPT_FREE_WEB.md`, a shared capability matrix, or a small addition to existing agent notes? Avoid duplicating model facts already assigned to `notes/AGENT_NOTES.md`.
2. **Guardrails scope**: Rule 0's universal capability-discovery wording is now in place (resolved 2026-12-20). Keep agent-specific capability facts in the appropriate agent notes or session documentation; do not reintroduce a fixed tool manifest or imply that GitHub file access grants local shell, project filesystem, Docker, or test execution.
3. **GitHub write authority**: Document that ChatGPT can read and write supported repository files directly through GitHub integration, subject to the same explicit human authorization boundaries for commits, pushes, merges, branch changes, and task-lifecycle gates. Clarify which operations are authorized by a specific instruction naming files/actions and which still require confirmation.
4. **Daily handoff vs. session termination**: A daily handoff is a durable record of the day's work, not a command or requirement to close the ChatGPT conversation. Keep one dated handoff per project touched under `projects/<project>/handoffs/chatgpt-free-web/`; do not create a cross-project catch-all in only one project. Determine whether an existing handoff should be updated during a continuing workstream or a new dated file created for each workday, without creating needless duplicates.
5. **Current-state `status.md`**: Define it as a concise, maintained current snapshot, not an append-only historical journal. Replace stale state when it changes. Put historical detail in dated handoffs or an explicitly designated archive/history mechanism. Reconcile the contradictory instructions that currently tell agents to maintain a full historical log.
6. **Minimal changes and ownership**: Review `SESSION_CLOSEOUT.md`, `GUARDRAILS.md`, `status.md` conventions, `notes/AGENT_NOTES.md`, and the 2026-11-07 workflow entry together. Recommend the smallest coherent set of changes and identify the right owner/location for each rule. Do not create a new root file or change guardrails solely on the basis of this observation; first recommend the design for Tracy's approval.

**Priority**: MEDIUM — affects how ChatGPT Free Web coordinates with local and web agents, how repository changes are authorized, and whether project status remains useful rather than bloated.

**Status**: OPEN. Added for Claude's workflow-tuning review. This entry records observations and questions only; no new workflow policy or guardrail changes are authorized by it.

---

### 2026-11-11 — Small focused direct-session prompts work well for Qwen (wiki work)
**What happened**: On galaxyGame wiki work (EM terminology fix, Sol system reference page), Qwen completed cleanly when given one narrow objective, explicit harvest-only rules, “show work then stop,” and commit/push as a separate minimal follow-up. Larger multi-deliverable prompts previously risked stall or confusion. Fresh sessions still need full STEP 0 (GUARDRAILS → project README → SESSION_GUIDANCE); continuations must not re-run startup.
**Observed in**: galaxy_game wiki sessions (Grok planning + Qwen execution), 2026-11-11
**What I already checked**: DIRECT_SESSION_TEMPLATE.md; GUARDRAILS Rule 13b (direct vs formal task); galaxy_game SESSION_GUIDANCE.md startup order
**What needs a second opinion**: (1) Should DIRECT_SESSION_TEMPLATE.md or galaxy_game SESSION_GUIDANCE.md add a short “Qwen / local coding agent” note: one deliverable, stop after review, commit as separate micro-prompt? (2) Should planning agents default to splitting wiki/doc work into single-page direct sessions rather than multi-page tasks? (3) Any conflict with formal task lifecycle for larger wiki rebuilds?
**Priority**: MEDIUM — improves dispatch quality for Qwen and other local agents; avoids repeated stall patterns
**Status**: OPEN

---

**Addendum (2026-11-11, Tracy; recorded by Claude)**: Workflow needs tuning in three places, found while preparing an outward-link cleanup prompt for a fresh Qwen session.
1. **Fresh-session prompts must include STEP 0 and be self-contained.** A prompt that says "repeat this task for each page" or assumes earlier context is not a direct-work prompt. One page per fresh session, with the startup reading order spelled out (this entry first for wiki work, then GUARDRAILS, project README, SESSION_GUIDANCE).
2. **One prompt at a time.** A planning agent sends one prompt, reviews the executor's reply, then writes the next. Follow-up prompts (commit, push, next page) are not written in advance because the reply decides them. Commit and push stay separate prompts and need explicit human approval, as DIRECT_SESSION_TEMPLATE.md already says.
3. **Planning agents should read this file before drafting executor prompts.** Recent entries here may carry workflow lessons the planner has not seen.
Adds to the open questions above; no template or guardrail change is authorized by this addendum.

---

---

### 2026-11-15 — Task changed during the review chain; Qwen planning session looped on the draft-to-backlog move
**What happened**: A new task-preparation sequence was tried on the Admin Celestial Body View lifecycle bug (galaxy_game): ChatGPT drafted, Qwen aligned the draft to the template, then external review in this order: Perplexity (REVISE, addressed in `8c0dc9f`), Gemini, then Grok (reported as GO). It worked smoothly (REPORTED, Tracy). ChatGPT then assigned a Qwen planning session to review the final version and move it to `backlog/current/`. The move did not happen. Qwen's last output (saved by Tracy as `qwen-stalled.md`) says the file changed since its last read and that it will verify the readiness items and proceed, then repeats the same two paragraphs about 28 times ("I need to stop repeating myself...") with stray `</think>` tags and no tool call (REPORTED, agent output). It recognised the loop but could not break out. In the same window the underlying code bug was fixed directly in galaxyGame (`fe85220`, `7b7ff9f`), so the task was no longer needed for main and was never dispatched.
**Observed in**: agent-tasks, galaxy_game task `2026-11-15-HIGH-BUG-FIX-ADMIN-PLANETARY-MONITOR-TURBO-LIFECYCLE.md`, Qwen planning session, 2026-11-15.
**What I already checked**: Task history on agent-tasks main: 16 commits touched the file between 10:55 and 12:57 on 2026-11-15 (VERIFIED). No copy in `tasks/backlog/current/` on origin at `6a25807` (VERIFIED). Read the excerpt above; not the full session. Qwen's claims about the file's layout match main (VERIFIED). The reviewers' reports and dispositions are not saved in the repo, so the task file could not show a recorded GO.
**What needs a second opinion**: (1) Should an agent asked to review and move a task be given the commit hash it is reviewing, and told to stop and report (not retry) if the file on the branch differs from that version? (2) WEB_AGENT_SESSION_START says only the human moves a task to `backlog/`; here a planning agent was assigned the move. Confirm or adjust that rule. (3) Should the process record each external reviewer's disposition in the repo (a summaries/ or reviews/ file) before the move? (4) Should the process re-check that a task is still needed immediately before the move? Here the code fix landed during the review chain. (5) Is the Perplexity, Gemini, Grok order worth recommending for adoption (see the Escalation triggers entry on procedures that worked well)? (6) Should the stall-ladder guidance cover an agent that announces it will stop repeating and then keeps repeating, and say to end the session and restart with a narrower prompt instead of nudging it?
**Priority**: LOW–MEDIUM — a loop on a moved target costs time; the process itself reportedly worked well
**Status**: OPEN

---

### 2026-11-16 — Qwen prompts must use complete absolute paths for local files

**What happened**: During GalaxyGame UI prototype work, a fresh Qwen prompt referenced task and wiki documents using assumed or repository-relative paths. Qwen responded by searching for the files and reporting that several were missing, delaying the actual implementation task. Tracy clarified that Qwen is running against the local Mac workspace and should be given the complete absolute filesystem paths already established for the three separate repositories. The known local roots are:
- UI prototype: `/Users/tam0013/Documents/git/galaxy-game-ui`
- Main GalaxyGame Rails 7 application: `/Users/tam0013/Documents/git/galaxyGame`
- Agent tasks and project documentation: `/Users/tam0013/Documents/git/agent-tasks`

**Observed in**: `galaxy-game-ui` Qwen direct implementation session, 2026-11-16 (REPORTED, Tracy and pasted Qwen output).

**What I already checked**: The existing 2026-11-11 entry, “Small focused direct-session prompts work well for Qwen (wiki work),” recommends concise, one-deliverable prompts and reading project guidance, but does not state the required path convention. The 2026-11-07 workflow entry says the workflow remains experimental and that design intent has one project-specific home. The present observation is narrower: Qwen is a local coding agent and needs paths that resolve in its actual local workspace. The three local repository roots above were supplied by Tracy in this session; individual file paths still need to be checked against the correct repository tree before being included.

**What needs a second opinion (Claude workflow review)**:
1. Should prompts to Qwen and other local coding agents always use complete absolute filesystem paths for every referenced file, rather than repository-relative paths or assumed working directories?
2. Should each path be qualified by its repository, especially when a task spans the Rails 8 UI prototype, the Rails 7 main application, and the separate `agent-tasks` repository?
3. When the local repository root is known but an individual file path is not, should the planning agent verify the path through the repository tree/GitHub before dispatch, or ask Tracy rather than instructing Qwen to search?
4. Should the absolute path be accompanied by its repository-relative path for clarity, or is the absolute path alone preferable?
5. Where should the smallest durable rule live: `DIRECT_SESSION_TEMPLATE.md`, a shared Qwen/local-agent note, or the relevant project's `SESSION_GUIDANCE.md`? Avoid duplicating the rule across multiple project documents.
6. Make clear that GitHub repository paths are not substitutes for local absolute paths when the executor is Qwen operating on Tracy's Mac. Conversely, web reviewers should receive repository-relative paths and GitHub links they can access, not machine-specific paths they cannot resolve.

**Priority**: MEDIUM — prevents avoidable file discovery, wrong-repository confusion, and repeated investigation loops in local-agent sessions.

**Status**: OPEN. Added for Claude's workflow review. Tracy has emphasized that complete absolute paths are expected in Qwen prompts. The durable placement and any shared-template changes await review; no broader workflow document has been changed in this entry.

---

### 2026-11-20 — Solr security.json credentials in git; credential cycling needed for all Solr projects

**What happened**: While updating `hydra-wvcp` and `hydra_strother` Docker configuration and `.gitignore`, discovered that `solr9-setup/security.json` contains plaintext Solr authentication credentials (user/password hashes) and is committed to git. This applies to both projects. Added to `.gitignore` in both repos to prevent future commits, but existing credentials in git history remain exposed.

**Observed in**: `hydra-wvcp` and `hydra_strother` projects during Docker build fix and `.gitignore` security review (2026-11-20).

**What I already checked**: 
- Both `hydra-wvcp` and `hydra_strother` have `solr9-setup/security.json` tracked in git
- Credentials in the file: Solr admin user and Hydra app user with hashed passwords
- `.gitignore` now excludes `solr9-setup/security.json` going forward
- Dev/test `.env` files remain in git (intentional; used for local testing setup)
- Production `.env.hydra` already excluded from git
- Testing credentials (hydra user password: see the .env.dev files) are confirmed correct in both `.env.dev.local.hydra` and `.env.dev.hydra` files and match the hashed credentials in `security.json`

**What needs a second opinion**: 
1. **Production credential cycling**: New credentials must be generated and deployed for production use. Testing credentials in the repos can be kept for local Docker development/testing only.
2. **All Solr projects**: Are there other WVU projects (Hyku, knapsack, etc.) that also have `solr9-setup/security.json` committed? Should they all be audited and gitignored?
3. **Standard practice**: Should `solr9-setup/security.json` be excluded from git in all future Solr-based projects, with a template file provided instead?
4. **Template approach**: Would it be better to have `solr9-setup/security.json.example` in git showing the structure, with instructions for local generation/deployment, rather than committing real credentials?
5. **Git history cleanup**: Should the old test credentials be removed from git history (via force-push or BFG), or are these repos considered low-risk (private, test/dev credentials only)?

**Priority**: MEDIUM-HIGH — security best practice; affects all Solr-based projects; production credentials cycling is immediate action needed.

**Status**: OPEN. `.gitignore` changes applied to both `hydra-wvcp` and `hydra_strother`. Testing credentials confirmed correct and working. Awaiting decision on production credential cycling strategy and audit of other Solr projects.



---

### 2026-11-23 — TASK_TEMPLATE.md: Prerequisites section contradicts the Agent Dispatch Interface

**What happened**: An independent review of four StarSim spec drafts found a startup reading-order conflict. It comes from TASK_TEMPLATE.md itself, so every task created from the template inherits it.

**Observed in**: `TASK_TEMPLATE.md` at origin/main (2026-11-23).

**What I already checked**:
- Reading order: the Prerequisites section (line 240) lists agent-tasks README, project README, then the task. The dispatch block's READ FIRST (line 124) lists rules/GUARDRAILS.md, project README, SESSION_GUIDANCE.md (if present), then the task. Prerequisites omits GUARDRAILS and SESSION_GUIDANCE.
- Synthesis report: Prerequisites line 246 says "Synthesis report goes in chat BEFORE starting work". The dispatch block (lines 130, 134) and later sections (lines 348, 374) say to save it as an MD file and give only the path in chat.
- In the four StarSim drafts the Prerequisites now defer to the dispatch block. The template itself was not changed.

**What needs a second opinion**:
1. Should the Prerequisites section defer to the dispatch block's READ FIRST list, or be removed as a duplicate?
2. Which is authoritative for the synthesis report: the MD file (dispatch block) or chat (Prerequisites line 246)?
3. Should existing backlog and active tasks that copied the old Prerequisites text be corrected, or left as is?

**Priority**: LOW-MEDIUM. Agents follow the dispatch block, so the effect is confusion and conflicting review findings, not wrong work.

**Status**: OPEN. No template or guardrail change is authorized by this entry.

### 2026-11-25 — EVE Dashboard OAuth client secret committed in project documentation

**What happened**: During review of the EVE Dashboard project records, a live-looking EVE OAuth client secret was found in plaintext in three tracked Markdown files in `projects/eve-dashboard/`. Tracy clarified that she did not put the secret there; an agent likely copied it while documenting or configuring OAuth. Her established practice is to keep credentials in a dedicated local environment folder, exclude that folder in `.gitignore`, and have Docker Compose load the local `.env` files. The newly assembled EVE Dashboard Docker setup did not follow that established pattern. The secret should never have been copied into source code, task files, summaries, handoffs, screenshots, or other tracked documentation. The credential was not repeated in this entry.

**Observed in**: `trmccormick/agent-tasks`, EVE Dashboard project review, 2026-11-25.

**What I already checked**:
- **VERIFIED**: GitHub search found the same secret in three tracked files: `projects/eve-dashboard/tasks/backlog/DISPATCH_README.md`, `projects/eve-dashboard/summaries/2026-09-04-PHASE2-INFRASTRUCTURE-SYNTHESIS.md`, and `projects/eve-dashboard/tasks/completed/2026-09-04-MEDIUM-FUNCTIONAL-TEST-EVE-OAUTH-AND-MINING-CONFIG.md`.
- **VERIFIED**: The secret is present in committed documentation, not merely in a local untracked file. Removing it from the current versions will not remove it from Git history.
- **NOT YET VERIFIED**: Whether the credential is still active, whether it was also committed to the EVE application repository or other branches, and whether any additional credentials were exposed in related files/history.
- **NOT YET DONE**: No credential has been rotated; no files, branches, or Git history have been changed.

**What needs a second opinion (security review)**:
1. Confirm the safest rotation sequence for the EVE developer application: replace/rotate the exposed client secret first, update the local ignored environment/configuration file, and verify OAuth login before treating the old credential as retired.
2. Audit the EVE Dashboard application repository and the relevant `agent-tasks` files/history for additional secrets or copied credential values. Do not print any discovered secret in review output or new documentation.
3. Remove the secret from the three current documentation files, replacing it with a variable reference and a clearly non-secret placeholder in any tracked example. Verify that the actual runtime configuration reads the value from an ignored local environment/configuration file; do not introduce or commit a real `.env` file.
4. Decide whether Git history cleanup is warranted after rotation. If history is rewritten, coordinate all affected repositories/branches and explain the required fetch/reset or reclone steps; do not force-push without explicit approval.
5. **Restore the established local configuration pattern**: use a dedicated local environment folder, exclude it in `.gitignore`, and load the required files through Docker Compose `env_file` (or the appropriate existing runtime mechanism). Tracked examples should contain placeholders only. Do not create a second, inconsistent credential-storage convention for this project.
6. **Add preventive safeguards for agent-authored changes**: review the app's configuration and Docker setup, add an automated secret scan (for example, Gitleaks or an equivalent) to the development/commit workflow, and add checks or explicit agent instructions that reject real credential values in tracked files. The safeguard should catch accidental additions before they are committed; do not rely on agents remembering not to paste secrets.
7. Check ignore rules and templates so future credentials are stored locally and never included in source code, task files, summaries, handoffs, screenshots, or commits.

**Priority**: HIGH — an OAuth client secret is exposed in tracked repository history; rotate promptly if still active.

**Status**: OPEN. Tracy clarified that the exposure was likely caused by an agent and that the project's established standard is a gitignored local environment folder loaded by Docker Compose; the newly assembled setup should be brought back into line with that standard. Review and propose the code/configuration and agent-workflow safeguards before implementation. No credential rotation, file cleanup, history rewrite, or application configuration change has yet been performed.


---

### 2026-12-10 — Container image has json 3.2.0 with Rails 7.0.10: `to_json` raises `unknown keyword: quirks_mode`

**What happened**: During StarSim SPEC-04 on the 2018 Mac (LIB-DCL-TRACYMK), `procedural_generator_spec.rb` ran 51 examples with 7 failures, before and after the SPEC-04 edit (identical). The documented Part 1 baseline recorded on the M4 was 51 examples with 0 failures.

**Observed in**: `web` container: rails 7.0.10, activesupport 7.0.10, json 3.2.0. All seven fail in spec setup (spec lines 137 and 787) with `ArgumentError: unknown keyword: quirks_mode` from `JSON.generate` when `template_data.to_json` is called.

**What I already checked**: the same failures before and after the SPEC-04 edit; the SPEC-04 contract examples are unaffected because they call `JSON.generate` directly.

**What needs a second opinion**:
1. Is json 3.x intended in this image? Rails 7.0 may not support it. Should Gemfile.lock pin json below 3?
2. Do the M4 and 2018 Mac images differ in json version? (`bundle list | grep json` in each)
3. Could `.to_json` calls in application code be affected in this container?

**Priority**: MEDIUM.

**Status**: OPEN. No Gemfile or image change is authorized by this entry.

---

### 2026-12-13 — Enforce main-only branch policy and clean up existing branches

**What happened**: The `agent-tasks` repository is a documentation/task-tracking repository, not an application-development repository. Its work is tracked directly on `main`; feature, draft, review, or other working branches should never be created. An unauthorized branch was created during the HLT handoff preparation. A fresh branch listing also shows two other non-main branches. The repository currently has these refs:
- `main`
- `draft/hlt-prototype-manager-handoff-review` — created without Tracy's authorization during the 2026-12-13 HLT review work.
- `tasks/modernize-multi-system-resource-coordination`
- `workflow/legacy-task-modernization-retirement`

**Observed in**: `trmccormick/agent-tasks`, branch-policy correction and repository review, 2026-12-13.

**What I already checked**:
- **VERIFIED**: GitHub branch listing returned exactly the four branch names above.
- **VERIFIED**: The default-branch review file is `projects/agent-tasks/NEEDS_REVIEW.md` on `main`.
- **VERIFIED**: The unauthorized HLT branch was created in this session; no merge or pull request to `main` was made.
- **NOT YET CHECKED**: Whether either of the two pre-existing non-main branches contains unique work that should be preserved on `main`, whether any of their work is already present on `main`, and whether the HLT branch contains useful changes that should be transferred.

**What needs a second opinion (Qwen cleanup task)**:
1. Have Qwen inspect each non-main branch against current `main`, including its commits and file-level diffs. Identify the purpose, origin if evident, unique useful changes, duplicate/already-integrated changes, obsolete work, and any conflicts. Do not assume that branch names accurately describe their current contents.
2. Reconcile useful work onto `main` only. Preserve useful content by applying the smallest appropriate changes directly to `main`; do not merge blindly, overwrite newer `main` content, or discard unique work. Prepare a clear proposed disposition for each branch and pause for Tracy's approval before any destructive branch deletion or uncertain integration.
3. Once all useful work is safely on `main` (or explicitly rejected by Tracy), remove every non-main branch. The required final repository state is exactly one branch: `main`.
4. Verify the final branch listing contains only `main`, confirm the retained work is present on `main`, and report any branch that could not be deleted or any work that could not safely be reconciled.
5. Add or update the smallest authoritative repository guidance needed to prevent recurrence: `agent-tasks` work is performed directly on `main`; never create branches, feature branches, draft branches, review branches, or pull requests for this repository. Check existing guidance before editing and avoid duplicating the rule across multiple documents.

**Hard constraints**: This repository is not an application repository and must remain main-only. Do not create another branch to perform this cleanup. Do not force-push, rewrite history, or delete a branch containing unreconciled work. No GalaxyGame application code or wiki changes are in scope.

**Priority**: HIGH — repository policy violation and outstanding branch hygiene; prevents further work from being split across unintended refs.

**Status**: OPEN — Tracy has explicitly directed correction of the unauthorized `planning/galaxygame-tracking-reconciliation-2026-12-31` branch, with useful work preserved on `main` and the improper branch removed afterward. The branch is under incremental reconciliation; it must not be merged wholesale. Content reconciliation is complete; deletion remains pending because the available GitHub actions do not expose a branch-delete operation.

**Addendum 2027-01-01**: Live GitHub branch inventory contains exactly `main` and `planning/galaxygame-tracking-reconciliation-2026-12-31`. At this checkpoint the latter is 237 commits ahead and 240 behind `main` (merge base `38947934048f1cda89773c1e5422b54cd12374a2`). Shared task-review workflow documentation, the GalaxyGame cleanup workflow, research drafts/workstream indexes, the 22-entry active NEEDS_REVIEW queue, its context/deferred/resolved/review-history archives, and the concise status snapshot have been reconciled directly onto `main`. The historical Full-suite failure remains resolved; the stale branch-active copy was not carried forward. The existing 2027-01-02 session prompt was preserved as a draft under `prompts/chatgpt-free-web/` and updated for main-only/workflow guidance. The 2027-01-01 handoff was not transferred; no new handoff will be created until actual EOD closeout. No merge, force-update, or branch deletion has occurred.



---

### 2026-12-13 — Review and tune approved-task dispatch, branch execution, and merge workflow

**Intent record**: `projects/agent-tasks/summaries/2026-12-13-INTENT-APPROVED-TASK-DISPATCH-BRANCH-REVIEW-MERGE.md`

**Purpose**: Review the recorded end-to-end intent against the current task lifecycle, templates, governance, review routing, and actual agent execution capabilities. Recommend the smallest coherent workflow adjustments; do not implement policy changes as part of this review.

**Intended flow**:
1. Create a task and complete its required review/approval.
2. Promote the approved task to the project's `tasks/backlog/current/`. This is the approved dispatch queue, not the active-work directory.
3. A model-independent planning agent (Qwen, Haiku, or another capable agent) selects an approved task, checks readiness, decomposes it into action items, identifies dependencies, and dispatches suitable bounded work to subagents. Independent work may run concurrently when the execution environment supports it safely.
4. For application-repository work, the planner creates a dedicated branch from current `main`, coordinates implementation on that branch, integrates subagent contributions, and verifies the result. Do not apply this branch workflow to the `agent-tasks` repository itself; its separate main-only branch rule remains in force.
5. When implementation is complete, the planner adds a review handoff to the project's `NEEDS_REVIEW.md` or another designated review-routing location. Include task/branch/PR references, acceptance criteria, summary, verification evidence, limitations, and review questions.
6. An independent reviewer (selected from suitable available web-aware/premium or specialist agents) reviews the branch. If changes are requested, findings return to the planning agent for correction, re-verification, and resubmission. The implementer must not self-approve.
7. Independent review approval does not authorize merging. The user explicitly approves the merge to `main`.
8. After the authorized merge is verified, the planner performs formal task closeout and moves the task to `tasks/completed/YYYY-MM/` with status/evidence updated.

**Questions for review**:
- Do current lifecycle states and locations represent task approval, dispatch, active execution, independent review, merge approval, and closeout clearly?
- What precisely moves an approved task from `backlog/current/` to `active/`?
- Should review handoffs live in project `NEEDS_REVIEW.md`, a dedicated review queue, or an existing mechanism?
- What reviewer handoff fields and review outcomes are required?
- How are requested changes routed back to the planner and tracked through repeated review?
- How are branch ownership, concurrent subagent edits, integration, and abandoned work handled?
- Which operations are authorized automatically by task approval, and which require separate human approval?
- Can Qwen and Haiku use the same task contract and orchestration protocol?
- Which capabilities (concurrency, retries, recovery, branch/PR operations) are actually supported and verified rather than assumed?

**Authority boundaries**: Human approval is required both before task promotion/dispatch and before merge to `main`. Planning agents own dispatch, coordination, integration, verification, review routing, and lifecycle closeout within the approved scope. Independent reviewers may approve or request changes but cannot authorize the merge. Subagents do not control task lifecycle or approval gates.

**Constraints**: Intent/review only. Do not edit templates, governance, lifecycle rules, session-closeout guidance, application code, branch protections, or agent infrastructure. Do not authorize automatic merging or direct-to-main application changes. Preserve existing project-specific branch rules.

**Priority**: HIGH — this defines the intended operating model for a model-independent approved-task execution and review workflow.

**Status**: OPEN — review and tune against current repository behavior before implementation. No workflow policy changes are authorized by this entry.


**Initial capability-test evidence added 2026-12-13**: Qwen reports that Explore was dispatched twice for the directory-convention investigation, but both large outputs (~9 KB) were written to transient files and were not directly readable by the planning session. Qwen then performed sequential independent verification and reported 112 Markdown files under `tasks/drafts/` and 1 under `tasks/backlog/drafts/`, identifying the documented-versus-used path discrepancy. The report was saved locally as `~/scratch/qwen_test2.md` (5,367 bytes, 105 lines, per Qwen). This provides initial evidence of dispatch, independent verification, and synthesis, but does not establish successful raw-result handoff, concurrency, implementation-task decomposition, branch execution, review routing, or end-to-end completion. Treat the findings as reported pending independent repository review.

---

### 2026-12-14 — Persistent cross-repository agent access in VS Code

**What happened**: Agents frequently request permission to access another repository when their current VS Code workspace is open in a different repository. For example, an agent working in a project repository needs to read or update coordination files in `agent-tasks`, resulting in repeated folder-access prompts. This interrupts task deployment and coordination across projects.

The previous approach used a symlink at `galaxyGame/docs/new_agent/` pointing to the `agent-tasks` repository. That indirection appeared to confuse agents about repository boundaries and file ownership. Recent experience suggests that opening VS Code directly in `agent-tasks` works better for planning, review, and task-lifecycle work, but agents still need reliable access to application repositories when dispatched work requires them.

**Observed in**: Cross-repository agent workflow, including GalaxyGame planning and final-readiness review. This affects all projects using `agent-tasks` and may affect local and premium agents operating through VS Code.

**What I already checked**:
- **VERIFIED**: `agent-tasks` is the shared coordination repository for all projects.
- **VERIFIED**: `projects/agent-tasks/README.md` currently documents `galaxyGame/docs/new_agent/` as a symlink to the canonical repository and instructs agents to use the canonical `agent-tasks` path.
- **OBSERVED**: Opening VS Code directly in `agent-tasks` worked for the recent Qwen planning-session final-readiness check.
- **REPORTED**: Repeated permission prompts occur when an agent needs to access a repository folder outside its current workspace.
- **NOT YET VERIFIED**: Whether the repeated prompts originate from VS Code workspace trust, a specific agent extension/model host, filesystem permissions, or a combination of these.

**What needs a second opinion**:
1. Can VS Code and its supported agent environments be configured to grant persistent access to the local `agent-tasks` repository without repeated folder-access approvals?
2. Would a multi-root VS Code workspace containing `agent-tasks` and the active application repository provide a reliable solution?
3. Can local Ollama agents, GitHub premium agents, Claude, and other supported agents use the same repository-access convention?
4. Which permissions are controlled by VS Code workspace trust, the agent extension, the model host, or filesystem permissions?
5. Should `agent-tasks` be the default coordination workspace for planning, task review, dispatch, and promotion, with application repositories added when needed?
6. Should the existing `docs/new_agent/` symlink convention be retired after a replacement is verified?
7. How can persistent file access be provided without granting blanket authority to execute arbitrary commands, commit, push, or modify unrelated repositories?

**Priority**: HIGH — repeated access prompts interrupt the shared agent deployment workflow across projects.

**Status**: OPEN. Review the actual VS Code and agent permission mechanisms and recommend the smallest model-independent access convention. Do not change agent permissions, remove the existing symlink, or rewrite workflow guidance until the proposed approach has been reviewed and approved.

---

### 2026-12-15 — Continuous implementation-ready task pipeline for Qwen

**What happened**: Tracy clarified the intended operating flow while GalaxyGame implementation is already underway with Qwen and a Hydra Folklife task is ready for implementation. The goal is to use implementation time productively by preparing and independently reviewing subsequent tasks in parallel, so that another well-prepared task is ready to dispatch when the current implementation finishes. This is not an attempt to make workflow tuning a prerequisite for ongoing implementation.

**Observed in**: Cross-project planning and workflow-tuning discussion, 2026-12-15; current examples are the GalaxyGame Qwen execution and the ready Hydra Folklife task.

**What I already checked**:
- **VERIFIED**: The current `TASK_TEMPLATE.md` requires a complete Agent Dispatch Interface, measurable acceptance criteria, dependencies, concrete path checks, project guidance, and a final readiness checklist before promotion/dispatch.
- **VERIFIED**: The current `SIMPLE_HANDOFF_TEMPLATE.md` requires the task to be in an approved backlog location with `status: backlog` before dispatch and keeps implementation detail in the task file rather than the short handoff.
- **VERIFIED**: The current `rules/SUBAGENT_POLICY.md` is an active experimental policy. Tracy explicitly clarified that it has only recently been introduced and is still being tested; do not treat its current restrictions as a defect or change it as part of this entry.
- **USER-INTENT CONFIRMED**: Properly prepared Qwen tasks should contain the context, decisions, prerequisites, exact paths, implementation boundaries, dependencies, acceptance criteria, and verification instructions needed to proceed without avoidable clarification pauses.
- **USER-INTENT CONFIRMED**: Qwen should use subagents for smaller, focused work where the current experimental policy and actual environment permit it. The planner/Qwen remains responsible for task decomposition, delegation decisions, integration, synthesis, and verification.
- **NOT YET VERIFIED**: Which task-contract omissions most often cause Qwen to pause; which subagent delegation patterns are supported reliably; whether independent subagent results can be handed back in manageable, directly readable form; and whether parallel work improves throughput without introducing merge/edit conflicts.

**What needs a second opinion**:
1. Review the existing task template, dispatch interface, project guidance, and planning-agent instructions to identify the minimum task information Qwen needs to start and continue safely without avoidable clarification requests. Prefer concrete, actionable task requirements over simply making task files longer.
2. Define a task-readiness standard for implementation dispatch: verified repository and file paths; exact starting branch/ref and working-tree constraints where relevant; authoritative project guidance; known current state and prior decisions; explicit scope and non-goals; prerequisites and dependency order; bounded implementation steps; measurable acceptance criteria; targeted and broader verification commands; expected evidence/report locations; stop/escalation conditions; and explicit authorization boundaries for Git, deployment, and other consequential actions.
3. Clarify that task authors should resolve uncertainties before dispatch where possible. Genuine unresolved decisions must be stated explicitly with the exact question and stop point; do not disguise unknowns as instructions or require Qwen to rediscover already-established project context.
4. Establish a practical decomposition pattern for Qwen: identify independent, bounded subproblems; delegate only where the current experimental subagent policy permits; give each subagent a precise objective, allowed files/actions, expected concise result/evidence, and stop conditions; avoid concurrent edits to the same files or shared Git state; and have Qwen independently inspect/integrate and verify all returned work. Do not modify `rules/SUBAGENT_POLICY.md` or assume capabilities beyond observed tests.
5. Define the continuous pipeline across independent workstreams: while one approved task is executing, the planning/review workflow may prepare and review later drafts; a task is not dispatchable until its own approval and final-readiness gates pass; unrelated review or agent-maintenance work must not block an already-authorized implementation task.
6. Determine whether task templates need a compact, explicit Qwen execution plan or delegation plan, while keeping the Agent Dispatch Interface as the bootstrap contract and keeping task-specific implementation detail in the task body.
7. Identify useful operational measures: clarification/pause count and causes, time from dispatch to first productive action, subagent assignments completed and independently verified, integration rework, acceptance-criteria completion, and review rework. Use actual task evidence rather than assuming that more subagents or longer task files are automatically better.
8. Recommend the smallest documentation changes and a staged test using real upcoming tasks. Keep the GalaxyGame and Folklife work already underway separate from this workflow assessment; do not interrupt, rewrite, or silently expand either task.

**Priority**: HIGH — the objective is a reliable queue of fully prepared, implementation-ready tasks so Qwen can continue productive work while subsequent tasks are prepared and reviewed.

**Status**: OPEN. Assessment and recommendations are requested. This entry does not authorize changes to the experimental subagent policy, task templates, agent configuration, or active project tasks. Any proposed workflow edits should be identified precisely and reviewed before implementation. Preserve the repository's main-only branch policy.


### 2026-12-24 — Cross-project task/workstream organization and single-active-task invariant

**Purpose**: Align the shared `agent-tasks` workflow across all projects. This is a repository-wide workflow concern and belongs here, not solely in GalaxyGame's project-specific `NEEDS_REVIEW.md`.

**Confirmed workflow rules**:
- `tasks/active/` must contain exactly one task at a time across the project being worked. The active directory identifies the single assignment currently being executed; it is not a staging area for a batch of related tasks.
- A draft folder may represent either (a) a standalone, independently dispatchable task such as a small bug fix or adjustment, or (b) a larger feature/workstream containing a coordinated group of tasks.
- For grouped feature work, the folder's `README.md` is the workstream plan: describe the problem and intended outcome, architecture/design decisions, scope and exclusions, task inventory, dependencies, dispatch order, shared feature-branch strategy, and integration/final verification expectations.
- Each task within a workstream remains a separate, narrowly focused assignment with one objective, explicit implementation direction, file/class/method scope, exclusions, concrete RSpec examples/expected behavior, acceptance criteria, verification commands, and completion evidence. Qwen should not need to rediscover the architecture or guess the intended test shape.
- Multiple focused tasks may be completed sequentially on one shared feature branch. A shared branch does not combine those tasks into one monolithic assignment.
- Promote only tasks that are individually ready. Keep later or unresolved tasks in the workstream's draft folder. Move exactly one dispatched task into `active/`; after completion and review, close it and then activate the next task in the documented dispatch order.

**Alignment work requested**:
1. Audit the shared workflow documentation, root/project task templates, dispatch interface, Qwen guidance, and any queue/status instructions. Identify contradictions or missing rules and propose the smallest coherent edits. Do not edit those policy files as part of this assessment without review/authorization.
2. Define how a workstream README records task readiness, dependencies, branch identity, dispatch order, completed tasks, and remaining work without duplicating task bodies or confusing workstream status with individual task status.
3. Review the task lifecycle and queue rules so the exactly-one-task-in-`active/` invariant is explicit, mechanically checkable where practical, and consistently applied.
4. Plan staged project reconciliation rather than attempting to update every project at once. GalaxyGame is likely the largest task inventory and should be audited first when the shared rules are settled. Other projects can be reviewed later, one at a time, with project-specific reconciliation tasks recorded as needed.
5. During reconciliation, inspect actual execution state before changing locations or statuses. Do not blindly move, duplicate, archive, or rewrite files to make directory counts conform. Preserve provenance and distinguish local checkout state from verified GitHub state.
6. Keep standalone bug fixes and small adjustments eligible for opportunistic dispatch when individually ready; do not force them into feature workstreams. Keep large features in planned workstream folders with a clear README and sequenced focused tasks.

**Boundaries**:
- This is a shared workflow alignment item, not authorization to interrupt or restructure currently executing project work.
- Do not audit or migrate all projects immediately. First settle the shared conventions; then prioritize GalaxyGame; address other projects later.
- Do not change the experimental subagent policy or assume Qwen capabilities beyond the separately verified policy.
- Preserve the repository's main-only branch policy.

**Status**: OPEN — shared workflow audit and proposed documentation alignment required; staged project-by-project reconciliation to follow. No project task files are authorized for bulk movement or rewriting by this entry.

### 2026-12-26 — Consider a test-database guard across projects
**What happened**: Qwen ran galaxyGame specs without `unset DATABASE_URL`, despite the README rule (his prompt omitted the startup reading). The URL pointed at the dev database, where suite cleanup deletes most tables. Dev data only.
**Observed in**: galaxyGame, fix/factory-before-build
**What I already checked**: Fixed there in 8b085278: an explicit test `url` in database.yml, plus a guard in spec/rails_helper.rb that aborts unless the database name ends in `_test`. Qwen reported all three verification checks passing.
**What needs a second opinion**: Whether other projects need the same. Check each read-only first; database names, cleanup setup and environment variables differ, and Hyku tenancy needs its own look. Keep personal and WVU projects as separate tasks.
**Status**: OPEN
