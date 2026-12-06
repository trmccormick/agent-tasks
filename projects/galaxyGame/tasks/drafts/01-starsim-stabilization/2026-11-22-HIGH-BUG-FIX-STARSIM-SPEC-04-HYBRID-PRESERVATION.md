---
status: draft
resume: false
priority: HIGH
type: bug-fix
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required)

**Do not dispatch this task while it remains in `tasks/drafts/`.** Human review and approval must move it to `tasks/backlog/` and change YAML status to `backlog` first.

**Current task path:** `projects/galaxyGame/tasks/drafts/01-starsim-stabilization/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md`

When a human later promotes this task to backlog, update the `Task:` path in this interface to its new tracked backlog path as part of that promotion. Do not dispatch until that path and the task's YAML status are current.

Before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone (`pwd` from repo root). No other placeholder substitutions are permitted.

```
You are **Implementation Agent**.

Project: Galaxy Game
Task: <agent-tasks>/projects/galaxyGame/tasks/drafts/01-starsim-stabilization/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md

LIFECYCLE — HUMAN PROMOTION REQUIRED:
  This task is currently DRAFT. Do not move it or change its status.
  After human approval promotes it to backlog/current/ with status: backlog,
  follow the normal lifecycle: backlog → active → completed.
  Use git mv for every tracked task move; never plain mv or cp.
  At dispatch, verify the actual tracked path and use that path as the source.
  Never leave stale copies; find exactly one task file and record the result.

READ FIRST, in order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if present)
  4. This task file
  5. <agent-tasks>/README.md — EXECUTOR role

Before investigation, create the Markdown synthesis report in
<agent-tasks>/projects/galaxyGame/summaries/ using
YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md.
Update it after initial review, investigation, and implementation/verification.
Do not begin implementation until the investigation report is complete and
the human has approved the proposed approach.

Closeout: follow SESSION_CLOSEOUT.md only. In chat, provide the report path
and concise status; do not paste the report or raw command output.
```

The lifecycle above is not authorization to promote or dispatch this draft. At dispatch, the task must already have been human-approved and promoted to backlog.

---

## 🟡 DRAFT STATUS NOTE

**Status:** DRAFT — awaiting human review; not approved for backlog or dispatch.  
**Current location:** `tasks/drafts/01-starsim-stabilization/`  
**Next step:** Review assessment → human approval → human moves to backlog and changes status to `backlog`.

Do not dispatch while this file is in drafts/ or while YAML says `status: draft`.

## 🟡 DRAFT REVIEW CHECKLIST

- [ ] Acceptance criteria are clear and measurable.
- [ ] Scope is limited to the one contract spec file.
- [ ] SPEC-01 through SPEC-03 dependencies and reference paths are verified.
- [ ] No unresolved contradiction or product decision is hidden in the task.
- [ ] Review assessment is GO and human approves promotion.

## 🔴 READINESS CHECKLIST (for later dispatch; applies only after promotion)

- [ ] Agent Dispatch Interface and actual lifecycle paths are accurate.
- [ ] Synthesis report plan and validation commands are clear.
- [ ] Required reference files exist.
- [ ] Acceptance criteria and stop conditions are understood.
- [ ] Human has promoted the task to backlog and set `status: backlog`.

---

# TASK: StarSim Spec Part 4 of 4 — Hybrid Seed Preservation and Final Comparison

**Status:** DRAFT  
**Priority:** HIGH  
**Type:** bug-fix  
**Created:** 2026-11-22  
**Last Updated:** 2026-12-05  
**Revision 3 (2026-12-05):** Thinned for the human review gate under `drafts/01-starsim-stabilization/`; lifecycle references corrected; remains DRAFT.  
**Author:** Claude (draft for human review)

Final part of the four-part StarSim output-contract series. SPEC-01, SPEC-02, and SPEC-03 are completed. This task adds hybrid seed-preservation regression examples and records the final comparison against the Part 1 baseline.

## Problem Statement

The hybrid output contract needs explicit regression coverage that seed bodies retain their input fields, are marked `from_seed`, and do not introduce key collisions. The three proposed SPEC-04 examples are currently PASSING; this task records reproducible results and compares the existing generator spec with the Part 1 baseline.

## Scope and Non-goals

- **Tests only:** edit one contract spec file; no application-code fixes.
- No NASA/SIMBAD enrichment wiring.
- No hydrosphere audit, wormhole/StarSim rules, or NASA API work.
- No generator bugfix implementation; that belongs to a later series after the contract specs land.
- Do not broaden or refactor earlier SPEC-01 through SPEC-03 examples.

## Files Involved

### Primary — edit only this file

| File | Purpose |
|---|---|
| `galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb` | Add the SPEC-04 hybrid seed-preservation describe block. |

### References — read only

| File | Purpose |
|---|---|
| `galaxy_game/app/services/star_sim/procedural_generator.rb` | Understand the generic hybrid method under test. |
| `galaxy_game/spec/services/star_sim/procedural_generator_spec.rb` | Compare existing spec results with the Part 1 baseline. |
| `galaxy_game/scripts/generate_hybrid_system.rb` | Identify the hybrid method the script actually calls; do not imply the generic spec validates that script path. |

No migrations or data-file changes.

## Context and Contract History

The completed series establishes the current test-contract conventions and decisions. Read these references rather than reconstructing their history here:

- Investigation and series overview: `projects/galaxyGame/summaries/2026-11-21-INVESTIGATION-STARSIM-OUTPUT-CONTRACT-SPECS.md`
- SPEC-02 synthesis: `projects/galaxyGame/summaries/2026-12-01-SYNTHESIS-STARSIM-SPEC-02-TEMPLATE-PATH.md`
- SPEC-03 synthesis: `projects/galaxyGame/summaries/2026-12-01-SYNTHESIS-STARSIM-SPEC-03-HYBRID-IDENTIFIERS.md`
- SPEC-01 completed task: `projects/galaxyGame/tasks/completed/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-01-HELPER-AND-PROCEDURAL.md`
- SPEC-02 completed task: `projects/galaxyGame/tasks/completed/2026-12/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md`
- SPEC-03 completed task: `projects/galaxyGame/tasks/completed/2026-11/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-03-HYBRID-IDENTIFIERS.md`

Relevant constraints:
- Follow the existing Part 3 seed/system setup style; do not refactor earlier examples.
- Seeds belong in temporary test setup; templates remain inline/stubbed. Do not read or write `data/json-data`.
- Report exact results; do not claim tests or comparisons that were not run.
- Expected failures were intentionally committed in SPEC-02 and SPEC-03 as contract examples. That established series practice resolves the old pending question about committing expected-failure examples. SPEC-04's three proposed examples are currently PASSING regression guards.

The former monolithic task is **SUPERSEDED** by the four-part series: `projects/galaxyGame/tasks/superseded/2026-11-20-HIGH-BUG-FIX-STARSIM-OUTPUT-CONTRACT-SPECS.md`. It is not an active dependency.

## Implementation Steps

### Step 0 — Lifecycle and startup

This task remains DRAFT until human approval. After it is promoted to backlog, follow the Agent Dispatch Interface lifecycle instructions. Verify the actual tracked path, use `git mv` for the backlog → active move, update YAML to `status: active`, and record the exact Git evidence in the synthesis report. Do not perform lifecycle changes while it remains draft.

### Step 1 — Verify the starting point

Confirm the contract spec contains the completed SPEC-01 through SPEC-03 blocks. Run it once and record the baseline result before editing.

### Step 2 — Add three hybrid preservation examples

Add one describe block inside the top-level RSpec example group, after the existing contract blocks. Reuse the Part 3 seed/system setup style; adapt to the real API without refactoring earlier blocks.

Minimal example outline (not a paste-ready implementation):
1. **Seed fields preserved:** every seed body's original fields and values remain present on its matching hybrid output body.
2. **Seed/generated flags:** seed bodies have `from_seed: true`; generated bodies are not marked as seeded.
3. **No hybrid key collisions:** `key_collisions(system)` returns an empty array.

Match Part 3's seed/system setup and assertion conventions. Do not copy a speculative full RSpec sketch into the file.

### Step 3 — Reproduce and compare

Run the output-contract spec three times, recording exact commands, example/failure counts, and whether results match. Then run `procedural_generator_spec.rb` and compare its example counts and failures with the Part 1 baseline.

Use the project's Docker RSpec wrapper from the Galaxy Game container (working directory already `/home/galaxy_game`):

```bash
mkdir -p ~/scratch
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/star_sim/procedural_generator_output_contract_spec.rb --format documentation' > ~/scratch/starsim-spec-04-run.txt 2>&1
echo "rspec exit status: $?"
tail -40 ~/scratch/starsim-spec-04-run.txt
```

Repeat the contract-spec run twice more, saving separate output files. Then run the existing spec similarly:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/star_sim/procedural_generator_spec.rb --format documentation' > ~/scratch/starsim-after.txt 2>&1
echo "rspec exit status: $?"
tail -40 ~/scratch/starsim-after.txt
```

Compare with `~/scratch/starsim-baseline.txt` from Part 1. If Docker requires a different invocation, record the exact command and reason. Never fabricate results.

### Step 4 — Confirm and report

Read `scripts/generate_hybrid_system.rb` (read only) and identify the hybrid method it calls. State explicitly that the generic method under test is not necessarily the method used by the script, and that these results do not validate the script's execution path.

The synthesis report must include a compact pass/fail table for examples across SPEC-01 through SPEC-04, with exact failure messages for any failures, and the Part 1 comparison result.

## Acceptance Criteria

- [ ] The contract spec contains the three hybrid preservation examples: seed fields preserved, correct `from_seed` flags, and no key collisions.
- [ ] The contract spec is run three times; results and exact counts are recorded and reproducible (current expectation: all three new examples pass).
- [ ] `procedural_generator_spec.rb` counts and failing examples are compared with the Part 1 baseline and recorded.
- [ ] The synthesis report identifies the hybrid method called by `scripts/generate_hybrid_system.rb` and distinguishes it from the generic method under test.
- [ ] The synthesis report contains a pass/fail table for all examples across Parts 1–4, including exact failure messages where applicable.
- [ ] No application code, seed files, or data files are modified.
- [ ] The report identifies the machine/environment used to run the specs.
- [ ] A synthesis report is completed and submitted for reviewer assessment.

## Stop Conditions

Stop and escalate to the human if:
- The examples cannot be added without changing application code.
- A load/syntax error or missing constant cannot be resolved within the one spec file.
- Results differ across the three runs or unrelated specs begin failing.
- Any architectural or product decision is required.
- Work begins to expand into NASA/SIMBAD enrichment, hydrosphere audit, wormhole/StarSim rules, NASA API work, or generator implementation.

A reproducible expected failure is reportable contract evidence; do not silently skip or relabel it.

## Review Gate

After implementation and verification, save all evidence in the synthesis report and stop for reviewer assessment (GO / REVISE / STOP). Do not commit, push, move to completed, or mark the task complete without reviewer GO and separate explicit human authorization for each Git operation. Follow `REVIEW_AGENT_GUIDE.md` and `SESSION_CLOSEOUT.md`.

## Commit Instructions

Only after reviewer GO and explicit human authorization:

- Commit the one edited contract spec file in the Galaxy Game repository; do not include application-code or data changes.
- Use a specific `git add` path, never `git add .`.
- Do not push without separate explicit human authorization.

When the task itself is later completed, move its tracked file with `git mv` from its then-current `tasks/active/` location to `projects/galaxyGame/tasks/completed/[YYYY-MM]/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md`. Do not use a stale `tasks/backlog/current/` source path.

## Human Decisions

- **Resolved by completed series practice (SPEC-02 / SPEC-03):** expected-failure contract examples may be committed by design when exposing the intended contract behavior. Record their exact results; do not treat an expected failure as an automatic stop.
- **No new product decision is requested by SPEC-04.** Its three examples are currently described as passing regression guards; verify rather than assume.

## Dependencies

- **Blocked by:** SPEC-03, completed at `projects/galaxyGame/tasks/completed/2026-11/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-03-HYBRID-IDENTIFIERS.md`.
- **Blocks:** none; this is the final output-contract spec. Any generator implementation work is a later series.
- **Superseded predecessor:** `projects/galaxyGame/tasks/superseded/2026-11-20-HIGH-BUG-FIX-STARSIM-OUTPUT-CONTRACT-SPECS.md` (not active).
- **Related evidence:** SPEC-01 through SPEC-03 summaries and completed tasks linked under Context and Contract History.

## Progress / Resume

*Updated by the implementing agent if a session stops before completion.*

- **Done so far:**
- **Next step:**
- **Last verified fact (with command):**
- **Local-only commits (`git log --oneline origin/main..HEAD`):**
- **Owning session / window label:**

## Completion Report

*Filled in by the implementing agent after implementation and verification.*

**Completed by:**  
**Completion date:**  
**Final test result:**  
**Evidence basis:**  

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
