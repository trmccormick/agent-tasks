# Galaxy Game UI — Session Guidance

Project-specific guidance for any agent working on the Galaxy Game UI prototype, read at startup once the project is named. Universal rules live in `rules/GUARDRAILS.md` and `SESSION_CLOSEOUT.md`; this file does not repeat them.

Created 2026-10-29 by a Claude web session, drafted as text and saved by Tracy. Updated 2026-10-30: section 8 now allows harvesting first-attempt work directly where it is usable. **Evidence label:** items marked VERIFIED were read from GitHub `main` on that date. Everything else is REPORTED (stated by Tracy or carried from `status.md` and the 2026-10-26 handoff) unless an agent re-checks it and says so. Where this file and the live repo disagree, the live repo wins; report the difference.

---

## 1. What this project is

- A **prototype UI** for Galaxy Game, built to develop and test UI choices outside the main game repo (the main repo's docs and code are mid-cleanup).
- Based on `wvu_moonshot` (a Rails 8 prototype that read CSV files); WVU-specific parts are being removed and replaced with Galaxy Game styling and views.
- It is tied closely to Galaxy Game main: what it shows and how it is shaped must follow the main game's models and data, not invent its own.
- Repo: `https://github.com/trmccormick/galaxy-game-ui`. Working branch: `main` (verified). Remote `main` holds the first-attempt dashboard panels, preserved for reference and reuse (see section 8).
- **Local working path:** `/Users/tam0013/Documents/git/galaxy-game-ui/` (the actual git repo — NOT the agent-tasks task tracking folder)
- **Rails application root:** `/Users/tam0013/Documents/git/galaxy-game-ui/galaxy-game-ui` (nested inside the Git repo; NOT a separate repository)
- **Docker Compose files:** at the prototype Git root (`docker-compose.yml`, `docker-compose.dev.yml`)

---

## 2. Startup and session workflow

### Fresh Qwen session

If this is a **fresh Qwen session**, read these files in this exact order before proceeding:

1. `<agent-tasks>/rules/GUARDRAILS.md`
2. `<agent-tasks>/projects/galaxy-game-ui/README.md`
3. `<agent-tasks>/projects/galaxy-game-ui/SESSION_GUIDANCE.md`

For a local agent started from a direct-session prompt, read a handoff in `projects/galaxy-game-ui/handoffs/<agent>/` only when the human or prompt names it; do not read the latest handoff by default. Web-agent and formal task sessions are unchanged.

Follow the repository and environment instructions in those files. After startup, read `NEEDS_REVIEW.md` and the first screen of `status.md` when the current work requires project review/status context; check the "Do not implement" and "Stale docs" lists before relying on older task or plan files.

### Continued session

If this is a **continuation of the existing session**, STEP 0 is already complete. Do not repeat the startup reading sequence or reread the handoff unless the user asks, the session context has been lost, or a specific instruction requires it. Continue from the current approved objective and the work already reviewed with Tracy.

### Direct collaboration versus formal tasks

Choose the workflow to match the size and autonomy of the work. The universal distinction and dispatch requirements are in `<agent-tasks>/rules/GUARDRAILS.md` Rule 13b; use `<agent-tasks>/DIRECT_SESSION_TEMPLATE.md` when preparing a direct-session prompt.

- **Direct Qwen session:** Use for small, iterative, one-on-one adjustments where Tracy is reviewing the work as it progresses. Use the shared direct-session template, but follow this project's startup sequence and handoff conventions below. State one clear objective and keep the prompt concise. Work on that objective only; pause for Tracy's review before moving to the next distinct objective. Do not create a task file, separate report, or handoff unless Tracy asks or the work genuinely grows beyond direct collaboration.
- **Formal task:** Use for larger, well-bounded work intended for more autonomous execution. The task file is the detailed execution contract: include scope, relevant wiki/design references, constraints, acceptance criteria, and required verification. Follow the task lifecycle and review gates in GUARDRAILS.md. Do not turn small conversational adjustments into formal tasks merely for the sake of documentation.

The shared template supplies the prompt structure; this file supplies Galaxy Game UI-specific startup reading, handoff location, and project constraints. A direct session prompt should not repeat the full project guidance or become a multi-step formal task specification. A continued-session prompt should not repeat startup reading.
---

## 3. Documentation and work-tracking boundary

The Galaxy Game UI wiki in this repository (`docs/wiki/`) documents durable UI/product intent, design rationale, architecture, and verified implementation context. `agent-tasks` is the separate internal workspace for task tracking, review queues, planning, status records, and agent handoffs; it is not part of this project's documentation architecture.

**Keep references one-way:** UI tasks and handoffs in `agent-tasks` may link to relevant GalaxyGame or galaxy-game-ui wiki pages. Neither project's wiki may link to, name, or otherwise reference the `agent-tasks` repository or its paths. Keep the wiki self-contained; do not add task-queue or work-status pointers to it.

---

## 3. UI choices come from the wiki (project rule)

Galaxy Game main is consolidating its documentation into the live wiki at `docs/wiki/` in the `galaxyGame` repo. That wiki is where design intent lives. Any UI choice made in this prototype must trace to it.

For every UI choice (layout, panel contents, names, colors, fixture shapes):

1. **Look for the intent in the wiki first** (`docs/wiki/README.md` is the front door; `status-and-gaps.md` says how far each page can be trusted).
2. **If the wiki does not cover it, research the deeper docs** (`docs/design/`, `docs/architecture/`, `docs/gameplay/`, `docs/developer/`) to find the intent. Those trees are uneven in quality; prefer the wiki when they disagree.
3. **If no intent exists anywhere, do not decide it in the prototype.** Use a clearly marked placeholder value, add an OPEN entry to `NEEDS_REVIEW.md` ("proposed wiki update: <choice>"), and let Tracy decide where it gets documented.
4. **Conflicts go to Tracy; he has the final say.** Where the wiki, the deeper docs and the code disagree, do not pick a winner silently. Add an OPEN entry to `NEEDS_REVIEW.md` stating what each source says, and discuss it to get at the core design intent. Until Tracy decides, use the main game's actual models and JSON for data shapes (the wiki itself says to verify against code), and mark the choice as provisional.
5. **Task files link to the wiki.** A UI task cites the wiki pages its choices come from. Work orders reference the wiki; they are not design truth.

Current placeholders awaiting intent (see `NEEDS_REVIEW.md` entry 6): accent color (`--accent` is `#4aa8ff`), Eden identifier `AOL-732356`, wormhole link types (fixtures use `unknown`).

---

## 4. Paths and names

`<galaxy-game-ui>` is the root of the UI app repo and `<agent-tasks>` is the root of this repo, wherever each is checked out. Never use another machine's absolute path.

| Purpose | Path |
|---|---|
| Task files | `<agent-tasks>/projects/galaxy-game-ui/tasks/` (`drafts/`, `completed/`; `active/` only while dispatched) |
| Status | `<agent-tasks>/projects/galaxy-game-ui/status.md` |
| Review queue | `<agent-tasks>/projects/galaxy-game-ui/NEEDS_REVIEW.md` |
| Handoffs | `<agent-tasks>/projects/galaxy-game-ui/handoffs/<agent>/` |
| Tailwind entry (tokens) | `<galaxy-game-ui>/app/assets/tailwind/application.css` |
| Built CSS | `<galaxy-game-ui>/app/assets/builds/tailwind.css` (rebuilt with `rails tailwindcss:build`) |
| Fixtures | `<galaxy-game-ui>/db/mock_data/` (tracked). Not `data/`. |
| Logos | `<galaxy-game-ui>/app/assets/images/logos/` (resized copies; originals live in the main repo under `data/images/logos`) |
| Container | The UI app runs in `galaxy_game`. `web` is the main game server, not this app. |

---

## 5. Critical rules

- **Run commands in the container, never on the host.** `bundle`, `rails`, `rake`, `rspec`, `tailwindcss`, `node` and `yarn` all run with `docker exec -it galaxy_game bash -c '...'`, for example the CSS build: `docker exec -it galaxy_game bash -c 'rails tailwindcss:build'`. GUARDRAILS Rule 1 shows `web`; that is the main game's container, not this app's.
- **`projects/galaxy_game/` is the main game's folder, and the container `galaxy_game` is this app's.** The names collide. Commands and containers in the main game's docs do not apply here; this file wins for running this app.
- **Architecture (approved 2026-10-24, REPORTED):** JSON fixtures read by `GameDataJsonLoader`; no `GameState`; no world data in user metadata. `UserCsvLoader` is kept (login works).
- **Fixtures go under `db/mock_data/`.** The root `.gitignore` has `/data/` anchored to the repo root, so `data/` is not tracked (GUARDRAILS Rule 28). Nothing is routed around a gitignore boundary.
- **Tailwind v4 drops unused `@theme` variables.** New design tokens go in an `@theme static { ... }` block. The WVU `@theme` block is left alone until the layout task replaces it.
- **Body background and text color are set in the layout view, not in CSS.** A `body` color rule in CSS made all default text light gray on the still-light WVU layout.
- **Check each step by running it.** After each task: rebuild, load the live page, and review a screenshot or pasted output. The first attempt failed because nothing was checked between tasks, CSS never loaded, and view/route helpers did not match.
- **No commit without explicit human approval** (GUARDRAILS Rule 26). Stage explicit paths only, never `git add -A` or `git add .`.
- **`git mv` only for task files** (GUARDRAILS Rule 12). Agents do not move tasks between `drafts/` and `backlog/`; only the human does.
- **Synthesis report before implementation for shared concerns** (GUARDRAILS Rule 17).
- **Chemical formulas and display names (REPORTED from galaxy_game guidance, confirm before relying on it):** backend data uses formulas (O2, H2O, CO2); full English names are display-layer only. Fixtures mirror backend data, and the UI turns formulas into names.

---

## 6. Working order

- Dependency order: **T3a (CSS tokens) → T3a-2 (layout shell) → T3b (JSON fixture loader) → T3c (dashboard overview)**, then the seeds task if still needed, then the landing page. T3b can run any time after T3a; T3c needs all three.
- **One task at a time.** Dispatch the next only after the previous one's output or screenshot is approved. Do not dispatch on top of unreviewed work.
- Tracy assigns the agent for each task. Planning and review agents may recommend; they do not dispatch.
- Commit messages should carry an `Agent: <name>` line so history shows which agent acted (proposed, not yet adopted; see `NEEDS_REVIEW.md` entry 8).
- Agent reports paste raw command output, not summaries of it.

---

## 7. Known stale or held items

- `tasks/drafts/2026-10-23-HIGH-DASHBOARD-EVE-CSS-FOUNDATION.md` and `TASK-3-REVISION-NOTES.md`: do not implement (GameState design).
- `INCREMENTAL-TASK-PLAN.md` Tasks 4-8: stale until rewritten after T3c.
- Seeds task: held. Its criterion 2 deletes `UserCsvLoader`, which contradicts the decision to keep it.
- Local first-attempt tree (git-ignored): reference and reuse source, see section 8.

---

## 8. First attempt: examples and reusable work

The first attempt at the dashboard was broken by running all tasks too fast, then backed up and replaced by a clean `wvu_moonshot` base. Its work is still useful: read it before writing something new, and **harvest it directly into the new version wherever it can be used**, rather than rewriting it from scratch.

Where it lives:

- **App repo, remote `main` of `galaxy-game-ui`:** first-attempt dashboard panels, preserved. Commit `8ce1250` holds `eve_dashboard.scss` (buttons, forms, bars, badges, utilities) and `dashboard.scss` (topbar, panel base). A small task after T3a-2 will port those into the Tailwind entry file as plain CSS using tokens only.
- **agent-tasks side, `projects/galaxy-game-ui-first-attempt/`:** its task files and notes, kept for reference. For example `tasks/backlog/2026-10-22-HIGH-FIX-SESSION-LOGIN-AND-DASHBOARD-STYLING.md` (VERIFIED on `main`, 245 lines) covers the WVU branding in the session view and describes that attempt's intended look ("glassmorphic cards, cyan accents"). That look is the first attempt's direction, not a decision for the rebuild.
- **Local first-attempt tree (git-ignored):** `<first-attempt path> [FILL IN: Tracy to confirm where the backup lives]`. Check it for examples (panel markup, fixtures, helpers) before inventing new ones.
- **Existing early Galaxy Game UI in the main game repo (REPORTED, not yet inventoried):** another possible source of domain-specific layouts and information organization.
- `landing.scss` from the first attempt does not match the current landing view's classes (`hero-section`, `status-grid`, `stat-large`, ...). Treat it as a style reference, not a drop-in.

How to harvest:

1. **Copy out, never write in.** Copy the file or piece you want into the new version; never edit, stage or commit the first-attempt tree.
2. **Record the source.** The task (and the commit message) names where it came from: path and commit.
3. **Adapt only what is needed.** If it works as it is, use it as it is. Replace hard-coded colors and sizes with the Galaxy Game tokens from T3a.
4. **It still passes the checks.** The choice traces to the wiki or becomes a placeholder entry (section 3), and the section 5 checks apply: rebuild, load the live page, screenshot. The first attempt's failures were unchecked steps, CSS that never loaded, and view/route helpers that did not match the app, so harvested pieces are verified like new work.
---

## 9. Known environment issues

### Git commands fail in VS Code terminal on macOS (sandboxing issue)

**Symptom:** Git commands return errors like "not a git repository" or fail silently despite `.git/` directory existing.

**Cause:** macOS VS Code terminal sandboxing restricts git access. The issue appears intermittently and is not a project problem.

**Workaround for agents:**
- **Avoid git commands in the VS Code terminal** for this project
- Use **file system inspection tools** instead:
  - Read file contents directly to check status
  - Use `find`, `ls`, file readers instead of `git status`, `git log`, etc.
  - Inspect `.git/HEAD`, `.git/config`, `.git/index` if needed for manual verification
- **Run git commands outside VS Code** if absolutely necessary:
  - Use native macOS terminal or iTerm
  - Push/pull from there, then refresh VS Code
- **For commits/stage operations:** Use VS Code's Source Control UI (left sidebar) — it has better permission handling than terminal

**Do not report this as a project blocker** — it's an environment issue that doesn't prevent work. File operations and the UI remain reliable.
