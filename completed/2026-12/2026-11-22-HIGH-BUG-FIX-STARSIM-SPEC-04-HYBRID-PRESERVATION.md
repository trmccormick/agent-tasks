---
status: completed
resume: false
priority: HIGH
type: bug-fix
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: Galaxy Game
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/current/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/current/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/current/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/current/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/current/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md \
              projects/galaxyGame/tasks/active/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md
       test ! -e projects/galaxyGame/tasks/backlog/current/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md && test -f projects/galaxyGame/tasks/active/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/galaxyGame/tasks -name "2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If current is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read the project wiki/design pages linked by this task before acting. They hold durable design intent and technical context.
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


## 🟡 DRAFT STATUS NOTE

**This section applies only while YAML says `status: draft`.**

This task remains in draft status and has NOT been approved for promotion or dispatch.

**Current location**: `projects/galaxyGame/tasks/drafts/01-starsim-stabilization/`  
**Next step**: Human review of the revised destination → final-pass handoff to the designated repository-aware checker → checker verifies readiness and promotes to the default `backlog/current/` destination on PASS.  
**Do NOT dispatch implementation** while this file remains in `tasks/drafts/` or YAML says `status: draft`.

The draft-area README explicitly identifies this folder as an organization/review area, not a dispatch queue; it does not establish a dispatch phase. The intended default backlog destination is `projects/galaxyGame/tasks/backlog/current/`. The final checker must verify the destination path and current repository conventions before promotion. Create the `current/` directory only as part of the authorized promotion if it is still absent; do not create a phase folder or invent phase sequencing.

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



## 🔴 CRITICAL: Task Readiness Checklist (final repository verification before promotion; reconfirm before implementation dispatch)

**The checklist is completed by the designated final checker with repository access after the human's review and final-pass handoff, before the task moves out of drafts. The checker owns this verification record: do not leave a box unchecked merely because the author did not check it. Verify each item against direct evidence; correct safe in-scope defects and re-verify. Human authorization or reviewer GO does not itself prove an item passes. The human's handoff of the revised task for the final pass authorizes promotion if all checks pass; no second approval is required.**

- [x] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [x] All Step 0-N instructions are clear and actionable (not vague)
- [x] A synthesis/evidence report template is provided only if this task's risk or workflow requires one; otherwise mark N/A
- [x] No unresolved placeholders remain in any included task-specific steps
- [x] All concrete paths claimed as existing files/directories are verified; investigation leads are labeled as unverified
- [x] Relevant architecture constraints are linked to the project wiki and any task-specific gotchas are concise
- [x] Acceptance criteria are measurable and proportionate to the task
- [x] Dependencies and Blocked/Blocks relationships are stated only where they are real; otherwise mark none

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, report the exact gap, and leave the task in `backlog/drafts/` with `status: draft`. If all items pass, promote under the authorization already conveyed by the human's final-pass handoff; do not request another approval.

**Task is NOT READY for promotion or implementation dispatch until all checkboxes are completed.**

# TASK: StarSim Spec Part 4 of 4 — Hybrid Seed Preservation and Final Comparison

**Status:** DRAFT  
**Priority:** HIGH  
**Type:** bug-fix (tests-only contract coverage)  
**Created:** 2026-11-22  
**Last Updated:** 2026-12-06  
**Revision 5 (2026-12-06):** Applied Claude's GO review wording fixes: confirmed active wiki references (no link to the retired `OUTPUT_CONTRACT.md`), clarified copying setup `let`s into the new describe block, and prohibited force-pushing. Remains DRAFT.  
**Author:** Planning revision based on Claude's draft and Perplexity's independent review

Final part of the four-part StarSim output-contract series. SPEC-01, SPEC-02, and SPEC-03 are completed. This task adds three hybrid seed-preservation regression examples and records the final comparison against the Part 1 baseline.

## Problem Statement

The generic hybrid output contract needs explicit regression coverage that:

1. preserves every original field and nested value on each seed body;
2. marks seed bodies with `from_seed: true` while never marking generated bodies as seed bodies; and
3. produces no duplicate JSON object keys anywhere in the hybrid result.

These are **proposed SPEC-04 examples**, not existing passing tests. The working hypothesis is that all three new examples will pass on the current implementation; the executor must verify that hypothesis and report actual results.

This task tests `generate_hybrid_system_from_seed_generic`. It does not validate the separate Alpha Centauri-specific standalone runner. The generic local-bubble runner is a separate script path that calls the generic method; neither script is executed by this tests-only task.

## Scope and Non-goals

- **Tests only:** edit one contract spec file; no application-code fixes.
- Add three examples to the existing output-contract spec only.
- No NASA/SIMBAD enrichment wiring.
- No hydrosphere audit, wormhole/StarSim rules, or NASA API work.
- No generator bugfix implementation; that belongs to a later series after the contract specs land.
- Do not broaden or refactor earlier SPEC-01 through SPEC-03 examples.
- Do not read, modify, stage, or commit JSON/blueprint data. Test fixtures remain inline or in temporary test directories only.

## Files Involved

### Primary — edit only this file

| File | Purpose |
|---|---|
| `galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb` | Add the SPEC-04 hybrid seed-preservation describe block. |

### References — read only

| File | Purpose |
|---|---|
| `galaxy_game/app/services/star_sim/procedural_generator.rb` | Inspect `generate_hybrid_system_from_seed_generic` and its seed/generated-body handling. |
| `galaxy_game/spec/services/star_sim/procedural_generator_spec.rb` | Compare current example/failure counts with the documented Part 1 baseline. |
| `scripts/generate_hybrid_system.rb` | Confirm the standalone runner calls the Alpha Centauri-specific `generate_hybrid_system_from_seed`; this path is out of scope for SPEC-04. |
| `scripts/local_bubble_expand.rb` | Confirm the local-bubble runner calls `generate_hybrid_system_from_seed_generic`; do not execute or modify it. |

**Path convention:** Paths in this table are relative to the GalaxyGame repository root. The two runner scripts are at the repository-root `scripts/` directory, not under `galaxy_game/scripts/`.

No migrations or data-file changes.

## Context and Contract History

The completed series establishes the current test-contract conventions and decisions. Read these references rather than reconstructing their history here:

- Investigation and series overview: `projects/galaxyGame/summaries/2026-11-21-INVESTIGATION-STARSIM-OUTPUT-CONTRACT-SPECS.md`
- SPEC-01 baseline and helper evidence: `projects/galaxyGame/summaries/2026-11-28-INVESTIGATION-STARSIM-SPEC-01-HELPER-BASELINE.md`
- SPEC-02 synthesis: `projects/galaxyGame/summaries/2026-12-01-SYNTHESIS-STARSIM-SPEC-02-TEMPLATE-PATH.md`
- SPEC-03 synthesis: `projects/galaxyGame/summaries/2026-12-01-SYNTHESIS-STARSIM-SPEC-03-HYBRID-IDENTIFIERS.md`
- SPEC-01 completed task: `projects/galaxyGame/tasks/completed/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-01-HELPER-AND-PROCEDURAL.md`
- SPEC-02 completed task: `projects/galaxyGame/tasks/completed/2026-12/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md`
- SPEC-03 completed task: `projects/galaxyGame/tasks/completed/2026-11/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-03-HYBRID-IDENTIFIERS.md`

### Authoritative design and architecture references

- [System Blueprints & Procedural Generation](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/system_blueprints.md) — canonical StarSim generation paths, seed completion intent, and current code-alignment audit.
- [Generating Star Systems](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/generating_star_systems.md) — operational generation entry points and boundaries; it links back to the canonical system-blueprints page.
- [StarSim World Generation, JSON Loading, and Small-Body Population](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/starsim_world_generation_and_population.md) — progressive astronomical accuracy and playability principle; StarSim responsibility boundary (population vs. materialization vs. survey/discovery knowledge).

The active wiki is the intent source. Use code to establish current implementation behavior; record conflicts with the wiki rather than silently changing design intent. Do not reopen frozen architecture documents.

### Part 1 historical baseline — documented evidence

The Part 1 investigation report records the following baseline before the output-contract spec was created:

| Item | Recorded value |
|---|---|
| Spec | `galaxy_game/spec/services/star_sim/procedural_generator_spec.rb` |
| Command | `docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/star_sim/procedural_generator_spec.rb --format documentation 2>&1'` |
| Result | **51 examples, 0 failures**; exit status 0 |
| Date | 2026-11-28 |
| Machine | `LIB-DCL-TRACYM4` |
| Container | Docker container `web`; RSpec via the Rails bundle |
| Evidence source | `2026-11-28-INVESTIGATION-STARSIM-SPEC-01-HELPER-BASELINE.md` |

This is a historical reference baseline, not a substitute for a fresh pre-edit run. The executor must run the existing spec before editing and compare the current result with 51/0. Do not rely on the old machine-local `~/scratch/starsim-baseline.txt` file.

### Known intentional failures from SPEC-02 and SPEC-03

The completed contract series intentionally committed examples that expose current contract defects. The expected failures below are known, not new regressions:

| Part | Example | Expected result | Recorded failure evidence |
|---|---|---|---|
| SPEC-02 | `template path — has no key collisions on template planets` | FAIL (intentional) | `expected: [], got: ["$.atmosphere", "$.atmosphere", "$.atmosphere"]` |
| SPEC-03 | `hybrid identifiers — gives every terrestrial planet a non-empty identifier` | FAIL (intentional) | `expected: [], got: ["Proxima Centauri b", "Proxima Centauri c"]` |
| SPEC-03 | `hybrid identifiers — has unique identifiers across stars, bodies and moons` | FAIL (intentional) | `expected: [], got: ["AC-01-b"]` |

The SPEC-03 synthesis report records **8 examples, 3 failures**, identical across three runs. This is the known combined output-contract state before SPEC-04. The Part 1 **51 examples, 0 failures** figure is from a different spec file and must not be confused with the combined contract-spec count.

At Step 1, record the fresh pre-edit contract-spec result. The known expected-failure set is exactly the three examples above. Any additional failure, missing expected failure, changed failure message/count, or non-reproducible result must be investigated and reported as a changed result; do not automatically label it expected.

### Test helper and semantic conventions

- The `key_collisions` helper was introduced in SPEC-01 in the output-contract spec. It recursively traverses hashes and arrays and reports paths where two keys become equal after `to_s` (for example, `:atmosphere` and `"atmosphere"`). Reuse the existing helper; do not define a second copy.
- SPEC-03 tests identifier presence and uniqueness. SPEC-04's collision example tests JSON key integrity; it is not a duplicate of identifier uniqueness.
- Seed bodies in the inline fixture must have unique `[name, parent_star]` pairs. Match each input seed body to exactly one output body using that pair.
- For seed-field preservation, compare the complete nested key/value structure of each input seed body with its matched output body after removing only the output-added `from_seed` marker. Do not silently normalize or omit any other field. If the actual method legitimately transforms another field, stop and report the discrepancy rather than weakening the assertion.
- For `from_seed` semantics, every seed body must have the explicit boolean `true`. A generated body must not have `from_seed == true`; either explicit `false` or an absent/nil marker is acceptable because the contract is that generated content is not seed content.
- Test the full returned hybrid system with the existing `key_collisions(system)` helper and expect an empty array.

### Hybrid method and runner distinction

The canonical wiki distinguishes the generic seed-completion method from the Alpha Centauri-specific method. Current source inspection establishes:

- `scripts/generate_hybrid_system.rb` calls `generate_hybrid_system_from_seed` (the Alpha Centauri-specific method).
- `scripts/local_bubble_expand.rb` calls `generate_hybrid_system_from_seed_generic` (the generic method tested by SPEC-04).

SPEC-04 validates only the generic method through the RSpec spec. It does not run or validate either standalone script, and it must not claim that the Alpha Centauri-specific runner is covered.

### Architecture and environment gotchas

- Follow the existing Part 3 seed/system setup style without refactoring earlier examples. The `templates`, `seed`, and `system` `let` definitions are scoped inside SPEC-03's describe block; copy those three `let` definitions into the new SPEC-04 describe block and adapt only what the actual API requires.
- Seeds belong in temporary test setup; templates remain inline/stubbed. Do not read or write `data/json-data`.
- All RSpec commands run inside the GalaxyGame `web` container and must include `unset DATABASE_URL`. The container working directory is already `/home/galaxy_game`; do not add a `cd`.
- Run only targeted specs, one RSpec process at a time. Do not run the full suite.
- The redirected-output commands below intentionally omit `-it` so the process can run non-interactively while preserving output in a log file.
- Report exact results; do not claim tests or comparisons that were not run.
- The former monolithic task is **SUPERSEDED** by the four-part series: `projects/galaxyGame/tasks/superseded/2026-11-20-HIGH-BUG-FIX-STARSIM-OUTPUT-CONTRACT-SPECS.md`. It is not an active dependency.

## Implementation Steps

### Step 0 — Lifecycle and startup

This task remains DRAFT until the authorized final readiness check. Do not move it, change its YAML status, create a feature branch, or dispatch implementation while it remains in `tasks/drafts/`. After the human sends the final-pass handoff, the designated repository-aware checker verifies the actual tracked path and default backlog destination. On a passing final check, the checker promotes it to `projects/galaxyGame/tasks/backlog/current/` and sets `status: backlog`. At later implementation dispatch, follow the exact Agent Dispatch Interface above, use `git mv` for backlog → active, update YAML to `status: active`, and record exact Git evidence in the synthesis report. Do not perform lifecycle changes before the applicable authorization.

### Step 1 — Verify the starting point

1. Confirm the contract spec contains the completed SPEC-01 through SPEC-03 blocks.
2. Run the output-contract spec once before editing. Record the exact command, exit status, example count, failure count, and full names/messages of failed examples.
3. Compare the result with the documented pre-SPEC-04 expectation of **8 examples, 3 intentional failures**. The expected failures are only the three listed above.
4. Run `procedural_generator_spec.rb` and record the fresh result. Compare it with the Part 1 historical baseline of **51 examples, 0 failures**. If the current result differs, stop and report the difference before editing.
5. Record the GalaxyGame and agent-tasks branch/revision, machine, Docker container state, and any pre-existing working-tree changes. Do not overwrite or clean pre-existing work.

### Step 2 — Add three hybrid preservation examples

Add one describe block inside the top-level RSpec example group, after the existing contract blocks. Reuse the Part 3 seed/system setup style; adapt to the real API without refactoring earlier blocks.

The examples must assert:

1. **Seed fields preserved:** for every seed fixture body, find exactly one matching output body by the unique `[name, parent_star]` pair. Remove only the output-added `from_seed` marker, then compare the remaining complete nested hash to the original fixture body. Every original key and value must remain unchanged.
2. **Seed/generated flags:** every matched seed body has `from_seed == true`. Every generated body in the output has `from_seed != true`; an explicit `false` or absent/nil marker is acceptable. Identify generated bodies as output bodies that do not match any seed fixture body.
3. **No hybrid key collisions:** `key_collisions(system)` returns an empty array for the entire returned hybrid system. Reuse the helper introduced in SPEC-01; do not add identifier-uniqueness assertions already covered by SPEC-03.

Use an inline seed fixture written to a temporary directory as in SPEC-03; templates remain inline/stubbed. Do not read or write local JSON data files.

### Step 3 — Reproduce and compare

Run the output-contract spec three times, recording exact commands, exit statuses, example/failure counts, failed example names/messages, and whether all three runs match. The three SPEC-04 examples are expected to pass on first run, but this is a hypothesis, not an established result. The three intentional failures from SPEC-02/SPEC-03 should remain exactly as documented unless the task's changes unexpectedly affect them.

Use the project's Docker RSpec wrapper from the Galaxy Game container (working directory already `/home/galaxy_game`):

```bash
mkdir -p ~/scratch
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/star_sim/procedural_generator_output_contract_spec.rb --format documentation' > ~/scratch/starsim-spec-04-run-1.txt 2>&1
status=$?
echo "rspec exit status: $status"
tail -60 ~/scratch/starsim-spec-04-run-1.txt
```

Repeat the contract-spec run twice more, changing the log filename to `starsim-spec-04-run-2.txt` and `starsim-spec-04-run-3.txt`. Capture the exit status immediately after each RSpec command, as shown.

Then run the existing spec similarly:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/star_sim/procedural_generator_spec.rb --format documentation' > ~/scratch/starsim-spec-04-after.txt 2>&1
status=$?
echo "rspec exit status: $status"
tail -60 ~/scratch/starsim-spec-04-after.txt
```

Compare its example/failure counts and failed example names with the fresh Step 1 run and the historical Part 1 baseline (51 examples, 0 failures). Do not refer to a missing machine-local baseline file. If Docker requires a different invocation, record the exact command and reason. Never fabricate results.

### Step 4 — Confirm and report

Read-only inspection of both runner scripts is limited to identifying their method calls:

- `scripts/generate_hybrid_system.rb` calls the Alpha Centauri-specific `generate_hybrid_system_from_seed`.
- `scripts/local_bubble_expand.rb` calls the generic `generate_hybrid_system_from_seed_generic`.

State explicitly that the output-contract spec tests the generic method directly and does not validate execution of either script. The synthesis report must include a compact pass/fail table for examples across SPEC-01 through SPEC-04, exact failure messages for all remaining failures, the three-run reproducibility result, and the Part 1 baseline comparison.

## Acceptance Criteria

- [ ] The contract spec contains the three hybrid preservation examples: complete seed-field preservation using the defined matching key; explicit `from_seed: true` on seed bodies and `from_seed != true` on generated bodies; and no key collisions across the hybrid result.
- [ ] The contract spec is run three times; exact commands, exit statuses, counts, failed examples/messages, and reproducibility are recorded.
- [ ] The three existing intentional failures are distinguished by example and exact failure message; any changed or additional failure is investigated rather than presumed expected.
- [ ] The fresh pre-edit and post-edit `procedural_generator_spec.rb` results are compared with each other and with the documented Part 1 baseline (51 examples, 0 failures).
- [ ] The synthesis report identifies the methods called by both runner scripts and states that SPEC-04 tests the generic method only.
- [ ] The synthesis report contains a pass/fail table for all examples across Parts 1–4, including exact failure messages where applicable.
- [ ] No application code, seed files, or data files are modified.
- [ ] The report identifies the machine/environment used to run the specs and records repository revisions and pre-existing changes.
- [ ] A synthesis report is completed and submitted for reviewer assessment.

## Stop Conditions

Stop and escalate to the human if:
- The examples cannot be added without changing application code.
- A load/syntax error or missing constant cannot be resolved within the one spec file.
- The pre-edit output-contract result differs from the documented 8 examples / 3 intentional failures, or the fresh `procedural_generator_spec.rb` result differs from the documented Part 1 baseline; investigate before editing.
- Results differ across the three post-edit runs, an intentional failure changes unexpectedly, or any additional failure appears.
- Seed matching is ambiguous, a seed field is transformed, or the `from_seed` semantics conflict with the documented contract.
- Any architectural or product decision is required.
- Work begins to expand into NASA/SIMBAD enrichment, hydrosphere audit, wormhole/StarSim rules, NASA API work, script execution, or generator implementation.

A reproducible expected failure is reportable contract evidence; do not silently skip or relabel it.

## Review Gate

After implementation and verification, save all evidence in the synthesis report and stop for reviewer assessment (GO / REVISE / STOP). Do not commit, push, move to completed, or mark the task complete without reviewer GO and separate explicit human authorization for each Git operation. Follow `REVIEW_AGENT_GUIDE.md` and `SESSION_CLOSEOUT.md`.

## Commit Instructions

Only after reviewer GO and explicit human authorization:

- Commit the one edited contract spec file in the Galaxy Game repository; do not include application-code or data changes.
- Use a specific `git add` path, never `git add .`.
- Do not push without separate explicit human authorization. Never force-push, even if a push is authorized; stop and report if a non-fast-forward or history-rewrite situation arises.

When the task itself is later completed, move its tracked file with `git mv` from its then-current `tasks/active/` location to `projects/galaxyGame/tasks/completed/[YYYY-MM]/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md`. Do not use a stale `tasks/backlog/current/` source path.

## Human Decisions

- **Resolved by completed series practice (SPEC-02 / SPEC-03):** expected-failure contract examples may be committed by design when exposing the intended contract behavior. Record their exact results; do not treat an expected failure as an automatic stop.
- **No new product decision is requested by SPEC-04.** The three new examples are hypotheses expected to pass; the executor must verify rather than assume.
- **Implementation branch:** Qwen's review did not inspect the GalaxyGame branch listing. Verify available branches and select the appropriate development/feature branch when implementation is authorized; this task does not authorize branch creation.

## Dependencies

- **Blocked by:** SPEC-03, completed at `projects/galaxyGame/tasks/completed/2026-11/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-03-HYBRID-IDENTIFIERS.md`.
- **Blocks:** none; this is the final output-contract spec. Any generator implementation work is a later series.
- **Superseded predecessor:** `projects/galaxyGame/tasks/superseded/2026-11-20-HIGH-BUG-FIX-STARSIM-OUTPUT-CONTRACT-SPECS.md` (not active).
- **Related evidence:** SPEC-01 through SPEC-03 summaries and completed tasks linked under Context and Contract History.

## Documentation
- [x] No wiki changes are requested by this tests-only task; the active wiki links above are required intent references.
- [ ] Flag any discrepancy discovered between the active wiki and implementation in the synthesis report and add it to `NEEDS_REVIEW.md` only if it represents an unresolved design decision. Do not edit the wiki as part of this task.

## Workstream / Phase Context

**Backlog destination:** `projects/galaxyGame/tasks/backlog/current/` (default `current/` destination; create at authorized promotion if still absent)  
**Draft/review README:** `projects/galaxyGame/tasks/drafts/01-starsim-stabilization/README.md` (organization context only; not a backlog phase README)  
**Implementation branch:** Not verified by this review; inspect the current GalaxyGame branch listing and confirm the branch plan before implementation.  
**Base/integration branch:** `main` (repository branch visible on 2026-12-06; re-verify at final check).

> The draft-area README is an organization/review note, not a documented backlog phase README. This task therefore uses the default `backlog/current/` destination rather than a phase-specific folder. The README does not define a feature-branch name or base. Confirm the appropriate branch arrangement when implementation is authorized; do not create a branch as part of draft review.

## Development and Review Path

**Task type:** Standalone tests-only contract task; final increment in the completed four-part output-contract series.  
**Development branch:** Confirm the appropriate existing development branch or a short-lived implementation branch when implementation is authorized; no branch is selected or created by this draft.  
**Local verification:** Run the two targeted RSpec files through the GalaxyGame `web` container using the commands in Step 3.  
**Development VM review:** Not applicable; this task adds automated test coverage only and does not change running application behavior.  
**Review confirmation:** Confirm the new examples and existing baseline comparison from the synthesis report and actual RSpec output.  
**PR target:** `main`, subject to the development branch selected and confirmed when implementation is authorized.

## Progress / Resume

*Updated by the implementing agent if a session stops before completion.*

- **Done so far:** Draft revised after Perplexity's independent review; technical and template corrections incorporated.
- **Next step:** Human review of the `backlog/current/` destination correction, followed by a final repository-aware readiness check. Qwen's review found the technical specification sound; branch availability remains to be checked before implementation.
- **Last verified fact (with command):** GitHub source inspection on 2026-12-06 confirmed `scripts/generate_hybrid_system.rb` calls `generate_hybrid_system_from_seed`, while `scripts/local_bubble_expand.rb` calls `generate_hybrid_system_from_seed_generic`.
- **Local-only commits (`git log --oneline origin/main..HEAD`):** Not inspected in this review-only update.
- **Owning session / window label:** Planning revision session; no implementation session started.

## Completion Report

*Filled in by the implementing agent after implementation and verification.*

**Completed by:**  
**Completion date:**  
**Final test result:**  
**Evidence basis:** Direct verification / supplied evidence / agent report / human assertion — identify the source.

### What was changed
- 

### Verification
- 

### Issues discovered
- 

### Follow-up tasks needed
- 

## Handoff Summary

*Filled in at end of session — one scannable line for the next agent.*

HANDOFF SUMMARY: [files updated] | [verification/evidence] | [next action]