---
status: draft
resume: false
creator: "Claude (web coordinator session, 2026-12-29)"
priority: MEDIUM
type: bug-fix
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**Path convention:** `<agent-tasks>` is the literal shorthand for `~/Documents/git/agent-tasks` on all three MacBooks. Do not substitute a username-specific absolute path or replace the tilde with `/Users/...`. Verify the checkout exists before dispatch; if absent, stop and report the exact expected path. Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, make only those bracketed task/project substitutions. Change nothing else.

```
You are **Implementation Agent**.

Project: galaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/01-starsim-stabilization/2026-12-29-MEDIUM-BUG-FIX-STARSIM-SEED-PLANETS-USE-GENERATED-STAR.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/01-starsim-stabilization/2026-12-29-MEDIUM-BUG-FIX-STARSIM-SEED-PLANETS-USE-GENERATED-STAR.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/01-starsim-stabilization/2026-12-29-MEDIUM-BUG-FIX-STARSIM-SEED-PLANETS-USE-GENERATED-STAR.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/01-starsim-stabilization/2026-12-29-MEDIUM-BUG-FIX-STARSIM-SEED-PLANETS-USE-GENERATED-STAR.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/01-starsim-stabilization/2026-12-29-MEDIUM-BUG-FIX-STARSIM-SEED-PLANETS-USE-GENERATED-STAR.md \
              projects/galaxyGame/tasks/active/2026-12-29-MEDIUM-BUG-FIX-STARSIM-SEED-PLANETS-USE-GENERATED-STAR.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-29-MEDIUM-BUG-FIX-STARSIM-SEED-PLANETS-USE-GENERATED-STAR.md
       test ! -e projects/galaxyGame/tasks/backlog/01-starsim-stabilization/2026-12-29-MEDIUM-BUG-FIX-STARSIM-SEED-PLANETS-USE-GENERATED-STAR.md && test -f projects/galaxyGame/tasks/active/2026-12-29-MEDIUM-BUG-FIX-STARSIM-SEED-PLANETS-USE-GENERATED-STAR.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-29-MEDIUM-BUG-FIX-STARSIM-SEED-PLANETS-USE-GENERATED-STAR.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If 01-starsim-stabilization is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read <project-repo>/docs/wiki/README.md first; it is the required project wiki and documentation index. Follow relevant links into docs/wiki/ and other docs/ material before acting. The project repository's root README.md must link to this index.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/galaxyGame/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Record the evidence required by the task and update it at the specified checkpoints. For routine low-risk work where no report is required, provide a concise evidence-based handoff at closeout. Never create a report solely to satisfy a generic template when the task and guardrails do not require one.
  In chat, provide only the report path and concise status; do not paste the report or raw command output.

Closeout: follow SESSION_CLOSEOUT.md only.
```

**IMPORTANT: Do not modify or abbreviate the text above.**
Copy it exactly as-is when dispatching this task to an agent.
This is the startup contract — every element is required.

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the sections below.
The dispatch interface above is ONLY the bootstrap instructions.

---

## 🟡 DRAFT STATUS NOTE

Awaiting independent review and Tracy's final review. Not approved for promotion or dispatch.
**Creator is Claude, so Claude must not be the independent reviewer of this task.**

---

## 📝 HUMAN DRAFT REVIEW CHECKLIST (before authorizing the final readiness check)

**Applies only while `status: draft`. This records the human's substantive review; it does not direct the human to move the file. The final checker performs the authorized promotion after the human sends the final-pass handoff.**

After review agent has returned assessment:

- [ ] Acceptance Criteria are clear and measurable (no ambiguity)
- [ ] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [ ] Dependencies listed and verified against status.md (all prerequisites exist)
- [ ] No contradictions in the task specification
- [ ] Architecture aligns with current codebase patterns (review agent verified)
- [ ] Review agent disposition is GO (not REVISE or STOP)

**Once satisfied:** Send the revised task to the designated final checker with `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`. That handoff authorizes promotion on PASS. Do not perform a separate manual move or require a second approval after PASS.

---

## 🔴 CRITICAL: Task Readiness Checklist (final repository verification before promotion; reconfirm before implementation dispatch)

**The checklist is completed by the designated final checker with repository access after the human's review and final-pass handoff, before the task moves out of drafts. The checker owns this verification record: do not leave a box unchecked merely because the author did not check it. Verify each item against direct evidence; correct safe in-scope defects and re-verify. Human authorization or reviewer GO does not itself prove an item passes. The human's handoff of the revised task for the final pass authorizes promotion if all checks pass; no second approval is required.**

- [ ] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [ ] All Step 0-N instructions are clear and actionable (not vague)
- [ ] A synthesis/evidence report template is provided only if this task's risk or workflow requires one; otherwise mark N/A
- [ ] No unresolved placeholders remain in any included task-specific steps
- [ ] All concrete paths claimed as existing files/directories are verified; investigation leads are labeled as unverified
- [ ] Relevant architecture constraints are linked to the project wiki and any task-specific gotchas are concise
- [ ] Acceptance criteria are measurable and proportionate to the task
- [ ] Dependencies and Blocked/Blocks relationships are stated only where they are real; otherwise mark none

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, report the exact gap, and leave the task in `backlog/drafts/` with `status: draft`. If all items pass, promote under the authorization already conveyed by the human's final-pass handoff; do not request another approval.

**Task is NOT READY for promotion or implementation dispatch until all checkboxes are completed.**

---

# TASK: StarSim seed-file terrestrial planets must use the generated star

**Status**: BACKLOG
**Priority**: MEDIUM
**Type**: bug-fix
**Created**: 2026-12-29
**Last Updated**: 2026-12-29

## Prerequisites
Follow the startup sequence in the Agent Dispatch Interface, then read this file in full.

## Context
`StarSim::ProceduralGenerator#generate_system_seed` generates stars and planets for a new system. The planet step never receives the generated star, so terrestrial planets are calculated as if they orbit a Sun-like star.

This is generator tuning under the workstream README (output loads, but is unrealistic). It matters because the initial system must offer better terraforming targets than Sol.

### Related hybrid-completion experiments (2026-12-30)

The owner has since shared earlier Alpha Centauri experiments in which a partial
seed containing Alpha Centauri A/B, Proxima Centauri, and known Proxima planets
was completed by StarSim into a playable system. A later test marked retained
planets with `from_seed: true` and template-derived additions with
`from_template: true`; generated planets were associated with different
parent stars. These examples establish useful project intent and historical
test evidence, but are not the current JSON contract or proof of current source
behavior.

Keep this task's scope narrow: it addresses generated-star properties for the
new-system terrestrial-planet path. It does not fix hybrid seed completion,
the hybrid `generate_planet_at_orbit` path, identifier assignment, atmosphere
normalization, or multi-star orbital stability. The examples raised follow-up
questions about duplicate generated identifiers, missing seed-body identifiers,
top-level versus nested orbital-period consistency, and host-star-specific
physics. Recheck those against current source before creating separate fixes.
See the wiki's [historical hybrid-completion experiment record](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/system_blueprints.md#hybrid-completion-experiments-are-converging--historical-evidence-2026-12-30).

## Problem Statement
Found by static reading of `develop` at `b74315a8`, plus one generated file. Nothing was executed.

- `generate_terrestrial_planets` reads `@solar_system&.stars&.first`, which is nil when the generator is built without a solar system. The stars generated for `"stars"` are not passed in.
- `calculate_orbital_period` ignores stellar mass.
- `calculate_surface_temperature` ignores luminosity.
- `generate_optimized_orbital_parameters` varies by a fixed ±0.3 AU with a 0.5 AU floor, which cannot reach a red dwarf's habitable zone.

**Evidence** (`fr-488530.json`, gitignored): star 0.157 solar masses, luminosity 0.00154. Planet at 1.171 AU lists 462.8 days and 256.9 K, which are exactly the 1-solar-mass, 1-luminosity values. Both orbits say `"around": "Primary Star"`.

**Expected** (M in solar masses, L in solar luminosities, a in AU):
- period_days = sqrt(a^3 / M) * 365.25
- temperature_K = 278 * L**0.25 / sqrt(a) (same simple model, unchanged when L = 1)
- terraformable template planets: a = sqrt(L) * rand(0.9..1.1)

Related: `NEEDS_REVIEW.md` entry 2026-11-06 (Eden JSON) asked whether period and temperature still assume a Sun-like star.

## Files Involved
| File | Change |
|---|---|
| `galaxy_game/app/services/star_sim/procedural_generator.rb` | `generate_system_seed`, `generate_terrestrial_planets`, and the three helpers above |
| `galaxy_game/spec/services/star_sim/procedural_generator_spec.rb` | add examples |
| `galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb` | run, do not edit |

No migration needed.

## Architecture Gotchas
- A generated star is a Hash with string keys and solar units. `@solar_system.stars` returns model records, which may use other units (check before touching). Do not mix them.
- The helpers have other callers (gas giants, ice giants, dwarf planets, hybrid paths). Give new arguments defaults of mass 1.0 and luminosity 1.0 so those callers behave as before.
- Passing the star also gives the atmosphere step a star type and sets `orbits[].around` to the star name. Check what reads both before changing them.
- Check that nothing after the orbit step overwrites `surface_temperature`.

## Out of scope (list as follow-ups, do not fix)
- Gas giants, ice giants, dwarf planets and asteroids.
- `generate_planet_at_orbit` (hybrid path): its temperature formula looks wrong, and `(1/4)` is integer division, which gives exponent 0.
- The `use_accretion` branch reads `system_data["stars"]` before `system_data` is assigned.
- Template top-level `orbital_period` disagreeing with the orbit's period; atmosphere JSON shape differences.
- Spacing of non-template planets, moon densities, and multi-star orbital stability/host-selection rules. This task remains limited to one generated primary star; do not treat first-star-only handling as the final multi-star design.
- Existing JSON files. No regeneration or editing.

## Implementation Steps
1. Add spec examples first. Stub `generate_stars` to return one fixed red dwarf (mass 0.16, luminosity 0.0015). For every terrestrial planet, assert period and temperature match the formulas. For a template planet, assert `a` is within 10% of sqrt(L). Run them and confirm they fail.
2. In `generate_system_seed`, generate the stars before building `system_data`, and pass the first one to `generate_terrestrial_planets`.
3. Use that star's mass, luminosity, name and type for orbit, period and temperature.
4. Run both specs, using the command in `SESSION_GUIDANCE.md`:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/star_sim/procedural_generator_spec.rb spec/services/star_sim/procedural_generator_output_contract_spec.rb > /home/galaxy_game/log/rspec_starsim_$(date +%s).log 2>&1'
```

Check first that no other RSpec run is active in the container.

## Acceptance Criteria
- [ ] New examples fail before the fix and pass after it
- [ ] Seed-file terrestrial planets name the generated star in `orbits[].around`
- [ ] Both spec files finish with results recorded; no existing example weakened
- [ ] Follow-ups listed in the completion report

## Stop Conditions
Stop and report if a fix needs files beyond those listed, if other specs fail, or if the same failure persists after two attempts.

## Commit Instructions
No commit or push without reviewer GO and Tracy's explicit authorization.

## Documentation
- [ ] Check `docs/wiki/astronomy/starsim_world_generation_and_population.md`; record the formulas only if it describes this step

## Dependencies
**Blocked by**: none
**Blocks**: none
**Related tasks**: StarSim SPEC-01 to SPEC-04 (completed, tests only)

## Git Branch Setup
**Task starting/base branch**: `develop` (historical draft reference: `b74315a8`; re-verify the current branch head and source before any promotion or dispatch).
Create a feature branch `fix/starsim-seed-star-physics`. Do not work on the missions branch.

## Workstream / Phase Context
**Phase folder**: `01-starsim-stabilization`
**Phase README**: `projects/galaxyGame/tasks/backlog/drafts/01-starsim-stabilization/README.md`
**Phase integration branch**: none
**Position in phase sequence**: standalone

## Development and Review Path
**Local verification**: the two spec files above
**Development/review environment**: local Docker `web` container
**Review confirmation**: independent reviewer (not the creator or implementer), then Tracy
**PR target**: `develop`

## Progress / Resume
Not started.

## Completion Report
*Filled in by the implementing agent after completion*
