# Galaxy Game handoff: demonstrator power and mining fixed, mission execution next

**Agent:** claude-free-web (review and planning agent)
**Session:** 2026-12-27 to 2026-12-28
**Task file:** none. Direct session with Tracy; Qwen made the code edits from prompt files.

## What was done

Branch `fix/missions-v2-phase-ref-and-v2-suffix`. Commits VERIFIED on GitHub unless noted.

| Commit | Change |
|---|---|
| `87d1e77c` | Demonstrator handoff scenario; Luna parent link fix in the rake |
| `c7d0b503` | Unit lookup prefers exact matches |
| `dbc56c7c` | Power use follows each part's current mode |
| `7f94c1c3` | Satellite mining pays once, to the owner's GCC account |
| `bc746474` | Blueprint lookup prefers exact matches; launch charge now 10,154,546.56 |
| `f85923a6` | Satellites use fitted batteries and draw only the shortfall |
| `6a9860e9` | GCC mining scenario added |

Last scenario results (REPORTED by Qwen): handoff 5 PASS, mining 3 PASS. The handoff scenario was last run before `f85923a6`. The full RSpec suite was not run; only targeted specs.

In agent-tasks: full paths instead of the `docs/new_agent` link (`ed7c8bee`), subagent rule in the direct session template (`0ef1a893`), mining draft (`752ff649`).

## Data changes: only on the laptop used tonight

`data/` is not on GitHub. Tracys-MacBook-Pro has these changes; other laptops do not:

- `solar_panel_mk1` data and blueprint: 4.4 kW, 147 kg, 11 m2 (PROPOSED; the 10 percent margin is an ASSUMPTION).
- `gcc_mining_comms_satellite_mk1` data: `power_consumption_kw` 0.58, now the craft's own load only.

Originals are in `~/Downloads/json-backup/`. The scenarios need the new files. Copy them before running on another laptop, including the 2014 demonstration laptop.

## Not done: mission tasks do not run

VERIFIED by reading code, and by the run output "Executed 0 tasks": `missions_v2_demonstrator.rake` calls `execute_next_task`, which exists only in the version 1 engine. The error is caught and the rake still prints "Mission Complete!". Surface assets are not deployed; the handoff scenario only checks that they sit in settlement inventory. NEEDS_REVIEW already records this.

**Owner decision (2026-12-28):** the AI Manager should run the tasks. Build this out properly from the draft tasks. A test-only deployment of the surface power set was offered and not taken up.

## Next session

1. Read the drafts and agree an order. Do not write new drafts where one exists.
   - `tasks/backlog/drafts/missions-v2-profile-loading/` (README gives a sequence: schema evidence, contract decision, profile and plan loader, then the items below)
   - `tasks/backlog/drafts/03-hlt-prototype-launch/`: the `2026-12-24-HIGH-FIX-ENGINE-V2-*` drafts (ordered phases, phase task references, parameters, unknown effect, aggregate results, public settle), `2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md`, and `bootstrap-and-manager-handoff/`
   - `tasks/backlog/drafts/02-json-data-review/2026-12-12-MEDIUM-DEMONSTRATOR-DEPLOY-PATH-AND-ROBOT-DISPATCH.md`
   - `tasks/backlog/drafts/ai-manager/` (`03-luna-task-execution.md`, `2026-12-25-HIGH-RESEARCH-LUNA-V2-TASK-EFFECT-COVERAGE.md`)
   - NEEDS_REVIEW entries of 2026-12-13 (AI Manager takes over after landing)
2. Check the drafts against current code; some predate tonight's commits.
3. `lib/tasks/luna_mission.rake` already resolves plan, phases and tasks. Compare before adding a second loader, and keep its mission-specific code out of the engine.

Known gaps for the demonstrator (from NEEDS_REVIEW, not rechecked tonight except the first): no settlement or mission passed to the engine; `$` parameters not filled in; `release_satellite`, `install_module`, `survey_area`, `work_area` have no handler; radiator connection looks for the wrong port type; cargo loses the metadata deployment needs.

## Still open from earlier

- `fix/factory-before-build` is now at `08c80472` (was `c76a992e`); `develop` is still `2d9245aa`. Check, merge into develop, merge develop into the work branch, run the full suite.
- Qwen rules file and shorter reading list; subagent wording in the direct session template; database wording in GUARDRAILS.md (it allows clearing local databases, which contradicts Tracy's rule).

## Findings to record in NEEDS_REVIEW or the mining draft

- Module, craft, rig and other lookups may have the same "first loose match wins" flaw fixed for units and blueprints.
- Sunlight scaling applies only if a unit's `subcategory` contains "solar"; the new panel uses "renewable". The moon factor is 0.9, which would leave a 4.4 kW panel at 3.96 kW, below the 4.0 kW running load, if scaling were applied.
- Five unit data files fail to load (duplicate JSON keys): `computers/adaptive_control_unit_data.json`, `energy/nuclear_reactor_fusion_data.json`, `habitats/starship_habitat_data.json`, `robots/construction/acr_100_space_constructor_mk1_data.json`, `robots/construction/ecr_300_lava_tube_constructor_mk1_data.json`.
- `operational_data/units/energy/_to_delete/` is inside the scanned folders.
- One game tick is treated as one hour (ASSUMPTION); battery efficiency is ignored.

## Files left uncommitted

`galaxy_game/integration-tests/test_scenario_exit.rb` and `test_scenario_fixes.rb`: present before this session, left as they were.

## Working notes

- Short downloadable prompts with exact edits worked well with Qwen. Long or open ones looped.
- Ask him to paste results as text; he sometimes sends links or leaves lines out.
