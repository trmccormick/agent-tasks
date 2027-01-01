# Galaxy Game — Session Guidance

Project-specific guidance for any agent working on Galaxy Game, read at startup once the project is named. Universal rules live in `rules/GUARDRAILS.md` and `SESSION_CLOSEOUT.md`; this file does not repeat them.

Moved and adjusted from `GALAXY_GAME_CONTEXT.md` (last updated 2026-07-08). The original is preserved verbatim at `projects/galaxyGame/archive/GALAXY_GAME_CONTEXT-2026-07-08.md`, including the sections not carried over (dated state, machine and model setup, tool-use troubleshooting).

Evidence label: everything below is **REPORTED** (carried over from the original, from the former `CLAUDE_SESSION_START.md` for the path-mapping table, or from the former `GROK_SESSION_START.md` for section 8; both former docs are in git history) unless an agent re-checks it and says so. Where this file and the live repo disagree, the live repo wins; report the difference.

---

## 1. Startup

1. Do the universal startup in your session-start doc.
2. Read this file, then `projects/galaxyGame/README.md`, `projects/galaxyGame/status.md`, and the latest handoff in `projects/galaxyGame/handoffs/`. Exception: a local agent started from a direct-session prompt reads a handoff only when the human or the prompt names one.
3. When the session is assigned to the recurring review-queue cleanup and draft-consolidation work, read `projects/galaxyGame/workflows/REVIEW_QUEUE_CLEANUP_AND_DRAFT_CONSOLIDATION.md` before triage. It defines the continuing work sequence and disposition process; it is a workflow reference, not a new governance rule or dispatch authorization.
3. **Test log check.**
   - Find the latest completed full-suite test log. The usual host location is `<galaxyGame>/data/logs/` (`log/` inside the container; see section 2).
   - If the logs are not there, read the Docker Compose configuration and volume mappings to find them. Do not ask first.
   - Separate completed, interrupted and running logs.
   - Report the latest completed run's date and results as historical evidence. If you ran a fresh full suite this session, report that separately as current evidence.
   - Ask whether a fresh full-suite run is wanted. Never start one automatically, and never run tests while another RSpec process is running.

---

## 2. Documentation and work-tracking boundary

The GalaxyGame wiki at `<galaxyGame>/docs/wiki/` is the project's durable knowledge base for design intent, architecture, technical explanations, and verified implementation context. `agent-tasks` is a separate internal workspace for task tracking, review queues, planning, status records, and agent handoffs. It is not part of the GalaxyGame documentation architecture.

**Keep references one-way:** tasks and handoffs in `agent-tasks` may link to relevant GalaxyGame wiki pages. GalaxyGame wiki pages must not link to, name, or otherwise reference `agent-tasks`, its repository, or its paths. Do not add work-queue/status links to the wiki; keep the wiki self-contained and focused on project knowledge.

### GalaxyGame branch lifecycle

The GalaxyGame application repository uses this explicit branch topology:

- `rails7-deprecated`: preserved previous `main` history (the Rails 7 baseline); historical baseline only.
- `main`: current release/default branch, promoted from the existing `upgrade/rails-8.2` branch.
- `develop`: shared development and integration branch, created from the promoted Rails-upgraded `main`.
- Task branches: one isolated branch per implementation task, created from the current `develop` tip.

**Required task workflow:** Every new implementation task must name its exact task branch, base branch, starting SHA, and PR/integration target. Create the task branch from the verified current `develop` tip; never implement directly on `develop` or `main`. Implement and run task-scoped verification on the task branch. Obtain the required independent review and explicit human approval for integration. Only then merge the approved task branch into `develop`, using the project's authorized PR/merge process. Verify the resulting code and relevant tests on `develop`.

**Release workflow:** Promoting `develop` to `main` is a separate release decision and requires separate explicit human authorization after integration verification. A task-branch review or approval to merge into `develop` does not authorize a release to `main`.

**Branch transition safety:** The intended normalization is to rename the old `main` branch to `rails7-deprecated` (preserving its Rails 7 baseline history), promote the existing `upgrade/rails-8.2` branch to `main`, and create `develop` from that promoted Rails-upgraded `main`. This follows the same branch-role convention used for the Hydra heads: the previous Rails-major baseline is explicitly named for its deprecated Rails version. Preserve all other existing branches unless the human explicitly authorizes their disposition. Before performing the transition, inspect local and remote branch lists, current checkout, working-tree status, branch tips, unique commits, default-branch settings, and protections. Do not reset, force-push, discard, or silently delete any branch or commit. If the transition cannot be performed as a true rename with the available tools, report the exact limitation and use a verified, history-preserving procedure; do not claim the old branch was renamed merely because a new branch points to the same commit.


---

## 2. Paths

`<galaxyGame>` is the root of the Galaxy Game code repo and `<agent-tasks>` is the root of this repo, wherever each is checked out on the machine you are on. Never use another machine's absolute path.

| Purpose | Path |
|---|---|
| App code | `<galaxyGame>/galaxy_game/` |
| JSON data root | `<galaxyGame>/data/json-data/` (at the repo root, not inside `galaxy_game/`) |
| V2 mission files | `<galaxyGame>/data/json-data/missions_v2/` (gitignored; local and Time Machine only) |
| Task files | `<agent-tasks>/projects/galaxyGame/tasks/` (`backlog/`, `active/`, `completed/`) |
| Status | `<agent-tasks>/projects/galaxyGame/status.md` |
| Context docs | `<agent-tasks>/projects/galaxyGame/context/` (including `PATTERNS.md`) |
| Handoffs | `<agent-tasks>/projects/galaxyGame/handoffs/` |
| Docker commands | `<agent-tasks>/projects/galaxyGame/DOCKER_COMMAND_GUIDE.md` |
| RSpec | Full suite (human authorization required): `docker exec web bash -c 'log=/home/galaxy_game/log/rspec_full_$(date +%s).log; unset DATABASE_URL && RAILS_ENV=test bundle exec rspec > "$log" 2>&1; echo "EXIT=$?" >> "$log"'` — Specific file: same pattern with `rspec_<unique-name>.log` and the spec path before `>`. Inspect with `tail -50`; do not paste the full log into chat. Host log dir is `data/logs/` (container `log/`). |
| Git | On the host only, never inside Docker |

**Repo locations (all three MacBooks):** code is `~/Documents/git/galaxyGame`; rules and tasks are `~/Documents/git/agent-tasks`. Use these tilde-based paths directly in every local prompt and shell command; `~` resolves to the current Mac user's home directory. Do not hard-code `/Users/tam0013`, `/Users/tracymccormick`, or any other username-specific path. Run agent-tasks Git commands from `~/Documents/git/agent-tasks`. Verify each required repository/file exists before proceeding. If a required file cannot be read, stop and report the exact path; do not guess another location. Do not use a `docs/new_agent` link.

**Host path to container path** (from `docker-compose.dev.yml`; container working directory `/home/galaxy_game`):

| Host (`<galaxyGame>/`) | Container (`web`) |
|---|---|
| `data/json-data/` | `app/data/` |
| `data/maps/` | `app/data/maps/` |
| `data/tilesets/` | `app/data/tilesets/` |
| `data/geotiff/` | `app/data/geotiff/` |
| `data/images/` | `app/data/images/` |
| `data/logs/` | `log/` |

`data/json-data/` and `galaxy_game/app/` are both at the repo root, not nested in each other. `galaxy_game/data/json-data/` and `galaxy_game/app/data/` do not exist on the host, so a search there always comes back empty. Search from the repo root.

**Task folders (Galaxy specifics):** Galaxy's `tasks/backlog/` is organized into topic and phase subfolders (for example `asset-ui/`, `economy/`, `phase09-mars/`). Held or unfinished tasks from a closeout (`SESSION_CLOSEOUT.md` sections 2 and 2a) go to `tasks/backlog/current/`, not the top of `backlog/`. For a stop-early task, still set `status: backlog` and `resume: true` in the YAML.

---

## 3. Critical rules

- **JSON data is gitignored.** Everything under `data/json-data/` is local only; Time Machine is the backup.
- **Nothing under `data/` goes through git, in any form.** No `git add -f`, no `git mv`, no `.gitignore` edits. Use plain `mv`, `cp` or `rm`. See GUARDRAILS Rule 28; host and container path discipline is Rule 10.
- **Use `GalaxyGame::Paths` constants.** Never `Rails.root.join` directly.
- **Chemical formulas in the backend.** Ruby code and JSON data use O2, H2O, CH4, CO2, N2, Ar, CO. Full English names are display-layer only. Flag any violation immediately.
- **Mk1 convention.** All initial blueprint versions are Mk1: blueprint `"id"` fields carry the `_mk1` suffix unless a specific version is named. Deploy lookup normalizes unit names the same way: `unit_name.to_s.downcase.gsub(/[^a-z0-9]+/, "_").gsub(/^_+|_+$/, "")` turns "Comms Equipment Mk1" into `comms_equipment_mk1`.
- **`git mv` only for task files**, never `cp` or plain `mv` (GUARDRAILS Rule 12).
- **No commit without explicit human approval** (GUARDRAILS Rule 26). Show the diff and wait.

---

## 4. Confirmed flaky tests

Never fix them and never touch them.

| Spec | Line |
|---|---|
| `spec/services/generators/game_data_generator_spec.rb` | 13 |
| `spec/services/lookup/material_lookup_service_spec.rb` | 251 |
| `spec/services/star_sim/procedural_generator_spec.rb` | 144 |

Lines are as of 2026-07-08. `status.md` is authoritative: check it before relying on this list, and do not add a spec here without updating `status.md` first.

---

## 5. Locked architectural decisions

This is a quick-flag copy as of 2026-07-08. `rules/DECISIONS.md` is authoritative. If a task file contradicts either one, flag it immediately; if this list and `rules/DECISIONS.md` disagree, report that rather than choosing one.

- Deposits lazy-spawn on survey only. Survey is the canonical MVP deposit spawn trigger.
- `GuaranteedMarketSale`: real GCC only, for NPC-to-player transactions. The Virtual Ledger is for NPC-to-NPC transactions only.
- LDC is the GCC mint and currency anchor. AstroLift is the HLT fleet and cycler logistics provider.
- HLT is the only transport until an L1 shipyard exists. Luna HLT maps to `surface_conveyance` on `Logistics::Contract`.
- Job unification is cancelled. `Job` and `ConstructionJob` stay separate.
- Cape Canaveral Spaceport is the canonical Earth source settlement (seeded, owned by AstroLift).
- The LEO depot and the L1 station (central logistics hub) are planned, not implemented.
- `luna_mission.rake` is an integration test harness, not a simulation driver. It seeds Earth-sourced inventory and does not simulate skimmer missions or the GCC satellite.
- `LegacyPortAdapter` is implemented production code; no new work is needed.
- DAG dependencies are declared in `mission_plans/` only, never in phase or task files.
- `manifest` is reserved for cargo and hardware lists. Mission orchestration files use `mission_plan`.
- `missions_v2/` folder names have no `_v2` suffix.

---

## 6. V2 mission system structure

Locked 2026-07-05. Three tiers under `data/json-data/missions_v2/`:

```
missions_v2/
├── profiles/          — body-specific profiles (luna_base_profile_v2.json)
├── phases/            — phase files (*_v2.json) — NO DAG here
├── mission_plans/     — DAG orchestration (luna_precursor_mission_plan_v2.json)
├── manifests/         — cargo/hardware manifests (lunar_precursor_manifest_v2.json)
├── tasks/             — Luna task files (*_v2.json, template: task_v2.1)
├── task_index/        — all_tasks.json lookup
└── phase_registry.json — AI Manager phase lookup index (not yet created as of 2026-07-05)
```

Path constants in `game_data_paths.rb`: `MISSIONS_V2_PATH`, `MISSIONS_V2_PROFILES_PATH`, `MISSIONS_V2_PHASES_PATH`, `MISSIONS_V2_PLANS_PATH`, `MISSIONS_V2_TASKS_PATH`, `MISSIONS_V2_REGISTRY_PATH`, `MISSIONS_V2_MANIFESTS_PATH`.

---

## 7. Code patterns

Source of truth: `projects/galaxyGame/context/PATTERNS.md`. The short list carried over from the original:

- Unit subclasses follow the Robot/Battery pattern: inherit `Units::BaseUnit`, no `attr_accessor`, no `initialize` override, all configuration from `operational_data`.
- Sphere data separation: geosphere is ground volatiles only, atmosphere is gases, hydrosphere is liquids.
- All persistence uses `save!`.
- `operational_data` on settlements is JSONB: use string keys or `with_indifferent_access`, never bare symbol keys.

---

## 8. AI Manager work

Which agent does this is a preference, not a fixed assignment. AI Manager design work has usually gone to Grok, and any web agent can take it. These constraints apply to whichever agent does it.

Items 1-4 are carried over from the archived Grok start doc (2026-09-06) and have not been re-checked; check them against the latest handoff. Item 5 was stated by the human on 2026-10-09.

1. The FootholdPlanner architecture and the Super-Mars test case are done. Extend them only for an explicit new mission; do not redo them.
2. No location-keyed material sourcing (`lunar`, `martian` or `earth` blocks on JSON).
3. The acquisition follow-on extends `EscalationService` and the existing spine, after a read-only code inventory. Do not build a parallel procurement system.
4. AI Manager task files live under `tasks/backlog/ai-manager/`, outside the phase settlement folders.
5. Live game-loop wiring is in progress and is being tested with rake tasks. Check the latest handoff and `status.md` for where it stands before treating any part of it as unstarted.

---

## 9. Who usually does what (preference)

REPORTED (Tracy, 2026-10-31). A preference, not a fixed assignment, like section 8. It covers all Galaxy Game work, including the galaxy-game-ui prototype, which takes its models and data from the main game.

| Area | Usually |
|---|---|
| Assets and UI (views, CSS, design tokens) | ChatGPT |
| AI Manager | Grok |
| Main backend | Claude |
| Cross-agent support; plans when needed | Perplexity |
| Brainstorming, general work, wiki rebuild | Gemini |

- The usual agent directs the change in its area, or writes it directly for quick changes. Qwen often implements under that direction. Either way, the change is checked against what is in git, not against the chat.
- A reviewer is a different agent from the writer and has read the repo directly.
- An agent without repo read works from a pasted copy of the file and marks anything it can't see `[FILL IN]`.

---

## 10. GalaxyGame draft-review sequence

**Task identity safeguard:** Every review, revision, final-check, or dispatch prompt must name the complete exact task filename, including date, priority/type, descriptive basename, and `.md` extension. The prompt's title, objective, background, review criteria, project/repository, attachment, and prior review reports must all refer to that same task. Verify the attached filename and its actual contents before dispatch. If a prompt combines another workstream's review questions with this task's filename, stop and correct it; the resulting report is mis-scoped and does not count as review coverage. Use the canonical prompt template and report its path in the handoff.


For GalaxyGame task drafts, use this standing review sequence unless the human explicitly changes it. Every initial draft reviewer applies the same two standards in the same review:

1. **Template compliance:** compare the complete task against the current root `TASK_TEMPLATE.md`, including required sections, metadata, dispatch interface, lifecycle notes, and readiness requirements.
2. **Independent reasonableness:** use the reviewer's own knowledge and expertise to assess whether the task's technical approach, assumptions, investigation, scope, dependencies, acceptance criteria, verification strategy, risks, and proposed work make sense and are sufficiently complete and feasible.

Reviewer-specific skills may require small setup or reference-loading adjustments. They do not divide these two standards among reviewers or create different review methodologies.

1. **Perplexity — first independent draft reviewer.** Verify the actual session's Project/reference setup and required materials; this is preflight, not the review. Prepare the review using `docs/reviews/PERPLEXITY_DRAFT_REVIEW_PROMPT_TEMPLATE.md` and confirm the configured Perplexity Project references. The supplied-package reviewer does not need a repository-access profile. Send only the populated Perplexity prompt and complete task draft. The Perplexity Project references must provide the current `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md`; verify they are accessible before dispatch. Do not attach either reference.
2. **Continue the draft-review cycle only if no GO has been issued.** If Perplexity returns REVISE, update the same task file in `tasks/backlog/drafts/` to address its mandatory findings, verify the corrections, and record the new task revision plus a finding-by-finding summary. Then send only the populated Gemini prompt and revised task draft using `docs/reviews/GEMINI_DRAFT_REVIEW_PROMPT_TEMPLATE.md`. Gemini's configured `draft-task-review` Skill must provide the current `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md`; include prior findings and the revision summary in the prompt text when reconciliation is needed. Do not attach the template or guide. Gemini applies both shared standards independently; it is not limited to a separate technical-only or template-only role. If Gemini returns REVISE, correct the mandatory findings and repeat with an independent reviewer as needed. Stop the initial draft-review cycle as soon as any independent reviewer issues GO. Do not require both reviewers to issue GO or unanimous agreement. If no reviewer reaches GO after two unsuccessful re-check cycles, stop and ask the human how to proceed.
3. **Git-aware project validation.** After the first independent draft-review GO, send the task to an independent Git-aware agent with direct access to the GalaxyGame application checkout. The agent reads the task, relevant GalaxyGame wiki pages under `docs/wiki/`, and applicable project guidance, then checks the actual code and project context. It determines whether the task's implementation claims are correct, whether the wiki is accurate/current, whether the proposed work is actually needed, and whether it aligns with GalaxyGame's architecture, goals, and constraints. It records the application repository, branch/commit, working-tree state, wiki pages, source paths, and evidence inspected. It reports discrepancies and recommended task corrections; it does not implement, promote, or dispatch. If corrections are required, revise the draft and obtain a targeted Git-aware re-check. Do not describe attachment-only analysis as Git-aware verification.
4. **Human final review and Qwen final-pass handoff.** After Git-aware validation and any required corrections, the human reviews the revised task and consolidated findings. The human sends the task to Qwen with the final-pass prompt. Qwen completes the task's readiness record from established review evidence, consolidates implementation-relevant conclusions, removes reviewer-specific narratives and draft/review-only material while preserving the audit trail in the existing review records, verifies promotion paths and location-dependent references, and moves the task on PASS. This is administrative finalization and content curation, not another technical review.

**Project boundary:** Copilot is reserved for WVU/Samvera work. Do not recommend, dispatch, or use Copilot for GalaxyGame reviews or implementation.

**Draft lifecycle:** The task remains in `tasks/backlog/drafts/` with `status: draft` through draft review, Git-aware validation, revisions, and the human final review/handoff. Draft-location paths in the dispatch block are expected during this period. Qwen updates every affected path reference to the approved destination as part of the authorized promotion; no reviewer should require premature path rewrites.

## 11. Keeping this file current

This file holds stable guidance only. Dated state (suite counts, active queues, what was last built) belongs in `status.md` and handoffs, never here. The planning agent proposes changes to this file; the human approves them.


---

## 12. Project-Specific Execution Rules and Historical Lessons

The following rules are intentionally local to Galaxy Game. They were moved out of the cross-project `rules/GUARDRAILS.md`; they do not govern other projects.

### Docker and command execution

- Run Rails, RSpec, Rake, Bundler, Node, Yarn, and project asset-tool commands inside the project's Docker container; never run them on the host.
- The main app container is `web`; the Galaxy Game UI prototype container is `galaxy_game`. Use direct execution, `docker exec -it <container>`, not `docker compose exec`.
- The main `web` container working directory is `/home/galaxy_game`. Do not add a redundant `cd /home/galaxy_game` prefix.
- Use the project-approved test environment prefix where applicable: `unset DATABASE_URL && RAILS_ENV=test`.
- Containers are expected to be running during development sessions. Do not run Compose up, restart, stop, down, or build operations. If a command fails because of container state, report it to the human; do not attempt lifecycle changes. Read-only `docker-compose ps` and `docker-compose logs` are permitted.

### RSpec execution

- Agents run targeted specs by default. Do not run the full RSpec suite unless the human explicitly requests it and provides exact instructions.
- Do not run RSpec in the background or run broad exclusion-pattern suites.
- Before every RSpec command, state the exact command and scope. For targeted runs, state the target spec path and confirm it is not a full suite. For full-suite runs, obtain explicit human authorization and exact instructions before execution. If anything is unclear, stop and ask.
- Each run writes to a uniquely named log under `/home/galaxy_game/log/`. Capture RSpec's exit status inside the attached container command by appending `EXIT=$?` to that same log immediately after RSpec returns. A missing marker means execution is indeterminate. `EXIT=0` plus a complete, expected result summary establishes successful test execution even if the Docker client does not return.
- Existing full-suite logs are under `<galaxyGame>/data/logs/` on the host and `/home/galaxy_game/log/` inside the container. Historical names use `rspec_full_*.log`; inspect existing logs rather than generating new ones unless the human explicitly authorizes a new full-suite run.
- Record the exact command, log path, exit marker, and result summary. Never claim successful verification when evidence is incomplete.
- Only one implementation agent runs RSpec at a time. Documentation, task creation, and read-only research may proceed in parallel.
- If execution hangs or progress stalls, preserve available output, identify what remains unknown, and avoid repeatedly retrying the same approach. Use permitted diagnostics or escalate. Follow GUARDRAILS Rule 19 for repeated unsuccessful attempts.

### Migration generation

Generate Rails migration files using the Rails generator inside the appropriate Docker container; do not create timestamped migration files manually. If a migration becomes necessary mid-task and is not already authorized, stop and report it before proceeding.

### Galaxy Game-specific synthesis and test policies

- Any task touching `BaseUnit`, shared concerns, or services used across multiple models requires an approved Synthesis Report before code changes.
- Do not assign work on integration specs until the unit/service layer is clean. Record integration-spec failures without modifying those specs under this policy; re-evaluate them after the lower-level failures are resolved. The task or human may explicitly authorize an exception.
- For shared architectural decisions, consult `rules/DECISIONS.md` and the relevant project wiki before changing implementation.

### Financial and economic constants

All financial calculations must follow the authoritative Galaxy Game decisions and game constants:
- 1:1 USD/GCC peg; no conversion logic.
- SCC surcharge: 0.5%.
- Broker fee: 0.3%.
- Sales tax: 3.37%.
- Lunar loss rate: 15% on iron and silicate sourcing.

Never hardcode these values in Ruby; read them from the game's authoritative constants.

### Historical incidents explaining local guardrails

- **2026-07-31, 2026-08-02, 2026-09-06 — gitignored `data/` boundary:** agents attempted to force-add assets/blueprints or use `git mv` on an untracked file under gitignored data paths. The project rule is that nothing under `data/` goes through Git; do not use force-add, `git mv`, or edit `.gitignore` to bypass that boundary.
- **2026-09-12 — summary artifact location:** an audit report was saved under a summaries folder in the application repository instead of the task-management repository. Save synthesis, audit, and handoff artifacts only in the task-management repository's documented project summaries location.
