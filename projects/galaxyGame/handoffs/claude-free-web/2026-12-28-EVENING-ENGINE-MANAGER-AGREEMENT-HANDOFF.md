# GalaxyGame web-agent handoff — 2026-12-28 evening (about 23:00 EST)

Follows `2026-12-28-DEMONSTRATOR-POWER-AND-MINING-CLOSEOUT.md`.

## Role and rules (owner: Tracy, a developer, not an engineer)
- Web agent reviews and plans. Never writes to the repos; Tracy commits and pushes; verify with git fetch and read FETCH_HEAD.
- No engineering-value questions. Choose plausible values from real examples, labelled ASSUMPTION or PROPOSED with a source.
- Plain language, simple examples, one question at a time.
- JSON data and templates only; code findings go to NEEDS_REVIEW.md or a draft task. Don't create drafts Tracy has not selected.
- Label facts VERIFIED / REPORTED / CALCULATED / ASSUMPTION / PROPOSED. An agent report is a claim.
- `data/` is not on GitHub. zsh commands: no # comments, quote globs, stage explicit paths, check `git --no-pager diff --cached --stat`.
- Qwen: one objective per prompt, downloadable prompt file built from `DIRECT_SESSION_TEMPLATE.md` (agent-tasks root).
- Never wipe or reset a database. Don't declare the day finished; read timestamps.

## Git state (galaxyGame)
- `develop` b74315a8. `fix/missions-v2-phase-ref-and-v2-suffix` e4868227 (26 ahead, 0 behind develop).
- `main` c8155036: wiki commits 87a80102, f94e076a, c8155036. These are not on develop or the work branch; main and develop have diverged.
- Work branch full suite: 5076 examples, 0 failures, 56 pending (REPORTED by Tracy's run output). Not to be merged into develop yet (Tracy: only parts that are tested and confirmed).
- One extra pending test, "causes measurable atmosphere loss": possibly run-to-run variation, unconfirmed.

## Decisions today
- Failed mission task: Manager pauses that mission, reports why, retries the same task.
- Engine answers: done, failed (reason), still working (progress), nothing left. Progress counted in game days.
- Pace is admin-configurable. PROPOSED only: numeric seconds per game day; player era 1 real day = 1 game week (about 12,343 s per game day). Offline progression and post-Snap rate stay OPEN.
- Recorded in wiki on main: `docs/wiki/services/ai_manager.md`, `docs/wiki/engineering/game_time_and_simulation_loop.md`.
- Fix JSON correctly first, then code. Code should not hard-code names that exist as data.
- `missions/tasks_v2` are drafts; pull into `missions_v2/tasks` only when needed and tested.
- A Pi share sync script is needed later, once work starts from develop on both laptops.

## Draft review in progress
- `projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md`
- ChatGPT is finishing the review (Tracy). ChatGPT is also the draft's creator.
- Process (`rules/TASK_REVIEW.md`): Perplexity then Gemini until one GO; independent git-aware review (e.g. Grok); human approval; final checker records base SHA and promotes; separate dispatch.
- Web reviewers need only the prompt from `docs/reviews/` and the draft; no session guidance, no repo files.

## Data changes on Tracys-MacBook-Pro only (not in git)
- sol-complete.json (magnetosphere, Ganymede distance), HRV-400 mobility_type, demonstrator profile, mission plan, five phases, seven tasks, images copied from 2018 laptop.
- Backups: `~/Downloads/json-backup/`; bundle `~/Downloads/data-changes-2026-12-28.zip` (13 files, images not included).
- The 2018 laptop originals are untouched; do not overwrite cleaned files with them.

## Open items
1. Offered, not yet answered: list which drafts fit, need change or are missing against the Manager/engine agreement.
2. Likely missing drafts (titles/text check only): prerequisite and done checks; handlers for release_satellite, install_module, survey_area, work_area, set_status_flag; Manager runs one task at a time with pause/report/retry; still-working progress; admin pace setting.
3. Group drafts in folders, each README noting Touches, Depends on, Tested by.
4. NEEDS_REVIEW candidates: old `crypto_mining_satellite` name in admin celestial_bodies_controller.rb, ai_manager_sol_test.rake, gcc_mining_sat.rake; atmosphere test skip; cleaned sol-complete lacks some orbital_elements; GameSimulationJob stops rescheduling when under one game day passed; Manager#advance_time is not told days passed.
5. Not checked: port/slot names against unit blueprints; install_module slot ids against hub connection_schema.
6. Arrived on GitHub at 23:01 (agent-tasks 8dc5ed28), not yet reviewed by the web agent: research report `summaries/2026-12-25-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md`, closeout `handoffs/ollama/2026-12-28-RESEARCH-CLOSEOUT.md`, updated EngineV2 drafts and work plan. Read these first.
