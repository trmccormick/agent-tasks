---
status: draft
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

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md \
              projects/galaxyGame/tasks/active/2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md && test -f projects/galaxyGame/tasks/active/2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/galaxyGame/tasks -name "2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If rails-8.1-compatibility is not current, read that folder's README.md and follow its dispatch/deployment sequence.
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

---

## 🟡 DRAFT STATUS NOTE (for tasks in tasks/backlog/drafts/)

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting independent review and the human's final review. It has NOT yet been approved for promotion or dispatch.

**Current State**: In `tasks/backlog/drafts/rails-8.1-compatibility/` (committed only when the human directs)  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to `tasks/backlog/drafts/rails-8.1-compatibility/` by default, or to the applicable documented workstream/phase folder  
**Do NOT dispatch implementation** until the designated checker has completed the authorized final pass and the task is in its approved backlog location with `status: backlog`. Approval does not itself dispatch or move the task to `active/`; it remains in backlog until the human dispatches it.

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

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

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, report the exact gap, and leave the task in `tasks/backlog/drafts/rails-8.1-compatibility/` with `status: draft`. If all items pass, promote under the authorization already conveyed by the human's final-pass handoff; do not request another approval.

**Task is NOT READY for promotion or implementation dispatch until all checkboxes are completed.**

Draft location for this project: `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/`. Promotion target: `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/`.

---

# TASK: Fix Atmosphere dust to use Rails 8.1 native JSON columns
**Priority**: HIGH
**Type**: bug-fix
**Created**: 2026-12-13
**Last Updated**: 2026-12-13

## Context
Rails 8.1 compatibility work (Rails 8.1.4.1, not 8.2) on GalaxyGame branch `upgrade/rails-8.2`, reviewed at `6f7491cf`. The branch name is a label only.
Evidence: `projects/galaxyGame/summaries/2026-12-13-REVIEW-RAILS-8.1-COMPATIBILITY.md`. Sequence and shared boundaries: `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/README.md`.

## 🔴 REVIEW GATE — STOP BEFORE COMMITTING (MANDATORY)

**You MAY NOT commit, push, or mark any task step as "complete" until BOTH of the following conditions are met:**

1. **Reviewer has issued a GO disposition** — a reviewer has assessed your work and disposed it as one of: `GO`, `REVISE`, or `STOP`. See REVIEW_AGENT_GUIDE.md for reviewer authority definitions.
2. **Human authorization** — Requires an explicit human message that authorizes commit (for example, 'commit it') and an explicit human message that authorizes push (for example, 'push it'). Authorization to commit does not imply authorization to push, and authorization to push does not imply authorization to commit.

Confirming a command in an agent's own approval prompt counts as authorization only after a reviewer GO is on record and the human explicitly authorizes that particular operation; before a GO, a click does not authorize commit or push.

### What This Means In Practice

| You CAN do | You CANNOT do |
|---|---|
| Implement changes per task instructions | Commit/push/mark-complete without both conditions above |
| Run tests and verify your changes locally | Assume reviewer GO is sufficient to proceed to commit |
| Create synthesis and evidence artifacts | Proceed to the next task step if review disposition is REVISE or STOP |
| Report results and request review | Override a reviewer's REVISE or STOP disposition |

### Review-Gate Workflow

1. **Complete all implementation and verification steps** listed below this section
2. **Create evidence artifacts** (test output, synthesis reports)
3. **STOP** — save all evidence in the synthesis/evidence report. In chat, provide only the report path and a concise update stating: *"Implementation and verification are complete. Requesting reviewer assessment."* Do not paste the report or raw command output into chat.
4. **Wait for reviewer disposition** (GO / REVISE / STOP)
5. If **REVISE**: address the listed issues, re-test, return to step 3
6. If **STOP**: do not proceed; await human guidance
7. If **GO**: wait for an explicit human message that authorizes commit. Push needs a separate, later human message that authorizes push.
8. Once **both** conditions are satisfied: proceed to Commit Instructions below

> **This checkpoint is NOT optional.** It applies to all implementation tasks regardless of size or perceived risk. The reviewer does not commit directly; only the human authorizes commits.

---

## Problem Statement
`2830fd60` replaced `store :dust` with `store_accessor :dust`. In the development database 48 of 81 rows are JSON strings holding YAML, and they now read as `String`:

    id=4 raw="---\nconcentration: 0.1\nproperties: Sulfuric acid clouds and volcanic ash\n"
      read as String

Inferred, not executed: `dust['concentration']` then returns the text `"concentration"`, giving `0.0` through `.to_f`. The other 33 rows were not inspected.

## Development Data Context
GalaxyGame is an actively developed game, not an established production application whose historical development data must be preserved indefinitely. Source JSON and blueprints are maintained separately and can be adjusted with Claude. Generated database records and experimental development data are reproducible.

Therefore:
- Do **not** preserve obsolete YAML serialization behavior for backward compatibility.
- Implement the correct Rails 8.1 native JSON data contract.
- Adjust source JSON/blueprints when their format needs to change.
- Regenerate or clean disposable development data when necessary.
- Do **not** assume a migration is required simply because old development records use an obsolete format.

## Technical Analysis

### Column type
The `dust` column on the `atmospheres` table is a native `json` column (confirmed in schema). Rails 8.1 automatically maps native JSON columns to Ruby hashes — no explicit `attribute :dust, :json` declaration is needed. Adding one would be redundant.

### Current model code
```ruby
store_accessor :dust, :concentration, :particle_size
```

This line must be removed. It serializes to YAML strings (obsolete) and breaks on Rails 8.1.

### The correct Rails 8.1 approach
Remove the `store_accessor :dust, :concentration, :particle_size` line entirely. Rails 8.1 handles native JSON columns automatically — `atmosphere.dust` will return a Ruby `Hash` (or `nil`) without any declaration.

If individual accessor methods are desired for convenience (recommended, since game code likely uses them):

```ruby
# Remove: store_accessor :dust, :concentration, :particle_size

def concentration
  dust&.[]('concentration')
end

def concentration=(value)
  self.dust ||= {}
  dust['concentration'] = value
end

def particle_size
  dust&.[]('particle_size')
end

def particle_size=(value)
  self.dust ||= {}
  dust['particle_size'] = value
end
```

**Key points:**
- JSON object keys are always strings in Ruby. Use string keys exclusively — no dual symbol/string writes.
- No explicit `attribute :dust, :json` declaration is needed; Rails handles it from the schema.
- The accessor methods provide the same convenience interface that `store_accessor` previously provided.

### Canonical data contract

From the existing application behavior (`store_accessor :dust, :concentration, :particle_size`) and development database evidence (YAML strings with `concentration` and `particle_size` keys), the intended structure is:

```json
{
  "concentration": <numeric>,
  "particle_size": <string>
}
```

Two string-keyed entries. No other keys are referenced in the application codebase. This is the contract to implement — not a new design, just the correct Rails 8.1 realization of what already existed.

### Source JSON / blueprint implications

If source JSON/blueprints currently use a YAML string for `dust`, they need to be updated to native JSON objects:

**Before (obsolete):**
```yaml
dust: "---\nconcentration: 0.1\nparticle_size: fine\n"
```

**After (correct):**
```json
"dust": {
  "concentration": 0.1,
  "particle_size": "fine"
}
```

Document the expected change for a separate authorized data update. Do not modify source JSON or blueprints during this task.

If the intended source JSON format is unclear, identify the uncertainty rather than inventing a contract.

## Files Involved
- `galaxy_game/app/models/celestial_bodies/spheres/atmosphere.rb` (**not** `app/models/atmosphere.rb`)
- `galaxy_game/spec/models/celestial_bodies/spheres/atmosphere_spec.rb`

## Implementation Steps
1. Inspect the actual `dust` column type in schema.rb and confirm it is native `json`.

2. Remove the `store_accessor :dust, :concentration, :particle_size` line from `Atmosphere`. Rails 8.1 automatically maps native JSON columns to Ruby hashes — no explicit type declaration is needed.

3. Add individual accessor methods for convenience (since game code likely uses them):

       def concentration
         dust&.[]('concentration')
       end

       def concentration=(value)
         self.dust ||= {}
         dust['concentration'] = value
       end

       def particle_size
         dust&.[]('particle_size')
       end

       def particle_size=(value)
         self.dust ||= {}
         dust['particle_size'] = value
       end

   Use string keys exclusively — no dual symbol/string writes. JSON object keys are always strings in Ruby.

4. Inspect how `dust`, `concentration`, and `particle_size` are read and written throughout the application:
   - Search all callers of `atmosphere.dust`, `.concentration`, `.particle_size`
   - Identify any code that expects a YAML string (e.g., `YAML.load(atmosphere.dust)`)
   - Identify any code that writes to `dust` expecting YAML serialization
   - Document each finding

5. Inspect source JSON/blueprints for the `dust` field format:
   - If they use YAML strings, document the expected change to native JSON objects
   - If the intended format is unclear, document the uncertainty

6. Add specs that verify:
   - Setting `dust` as a Ruby hash and saving loads it back correctly
   - Reading `concentration` and `particle_size` returns the expected values (not `nil` or `0.0`)
   - Writing through individual accessors persists correctly
   - Setting raw JSON via SQL (JSON object) reads as a hash with string keys

7. Run:

       docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/models/celestial_bodies/spheres/atmosphere_spec.rb 2>&1 | tail -20'

8. Read-only check of development rows:

       docker exec web bin/rails runner 'p CelestialBodies::Spheres::Atmosphere.find_each.map { |a| a.dust.class.name }.tally'

   If any rows still contain YAML strings, document them for cleanup (regenerate or remove disposable development data). Do not write to development data.

No migration or bulk rewrite.

## Acceptance Criteria
- [ ] `dust` column is accessed as a native JSON hash (not YAML string)
- [ ] `concentration` and `particle_size` read and write correctly through the model
- [ ] Source JSON/blueprint format documented (updated if needed, or uncertainty noted)
- [ ] Specs verify hash access, individual key access, and round-trip persistence
- [ ] No migration or bulk rewrite
- [ ] Development data incompatibilities documented for cleanup (not fixed here)

## Stop Conditions
- A migration, data rewrite or design decision turns out to be needed.
- The fix needs files outside this task's list.
- The same failure persists after two attempts.

## Commit Instructions
Only after the review gate above. Host git only, specific files only, never `git add .`. No new branches or pull requests.

## Dependencies
**Blocked by**: none
**Blocks**: none
**Related tasks**: none

## Workstream / Phase Context
**Phase folder**: `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/`
**Phase README**: `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/README.md`
**Feature branch**: `upgrade/rails-8.2` (existing)
**Base/integration branch**: `main`

---

## Progress / Resume

*Updated by the session whenever it stops before the task is finished (SESSION_CLOSEOUT.md section 2a).*

- **Done so far:**
- **Next step:**
- **Last verified fact (with command):**
- **Local-only commits (`git log --oneline origin/main..HEAD`):**
- **Owning session / window label:**

---

## Completion Report
*Filled in by the implementing agent after completion*

**Completed by**: [agent name]
**Completion date**: YYYY-MM-DD
**Final test result**: X examples, Y failures
**Evidence basis:** [direct verification / review of pasted evidence / reported by agent / human assertion] — [one-line source or note when not direct verification]

### What was changed
- `[file]` — [description of change]

### Issues discovered
[Any problems found during implementation that weren't in the original task]

### Follow-up tasks needed
[Any new backlog items identified — do not create the files, just list them here]

### Lessons learned
[What worked, what didn't, what future tasks in this area should know]

---

## Handoff Summary
*Filled in at end of session — one scannable line for next agent*

HANDOFF SUMMARY: [files updated] | [structural changes] | [next action needed]
