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
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-17-HIGH-BUG-FIX-DUST-STORE-REPRODUCTION.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-17-HIGH-BUG-FIX-DUST-STORE-REPRODUCTION.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-17-HIGH-BUG-FIX-DUST-STORE-REPRODUCTION.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-17-HIGH-BUG-FIX-DUST-STORE-REPRODUCTION.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-17-HIGH-BUG-FIX-DUST-STORE-REPRODUCTION.md \
              projects/galaxyGame/tasks/active/2026-12-17-HIGH-BUG-FIX-DUST-STORE-REPRODUCTION.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-17-HIGH-BUG-FIX-DUST-STORE-REPRODUCTION.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-17-HIGH-BUG-FIX-DUST-STORE-REPRODUCTION.md && test -f projects/galaxyGame/tasks/active/2026-12-17-HIGH-BUG-FIX-DUST-STORE-REPRODUCTION.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-17-HIGH-BUG-FIX-DUST-STORE-REPRODUCTION.md"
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

**Current State**: In `tasks/backlog/drafts/rails-8.1-compatibility/` during independent and human review.  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to the approved backlog destination (normally `tasks/backlog/current/`, unless project guidance documents another destination). Before moving the file, the checker updates all task and dispatch path references.  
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

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, report the exact gap, and leave the task in `backlog/drafts/` with `status: draft`. If all items pass, promote under the authorization already conveyed by the human's final-pass handoff; do not request another approval.

**Task is NOT READY for promotion or implementation dispatch until all checkboxes are completed.**

Draft location during review: `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/`. Approved promotion destination: `projects/galaxyGame/tasks/backlog/current/`, unless the final checker confirms another destination explicitly documented for this workstream. The final checker updates all task and dispatch path references before moving the file. Draft-location paths are intentional during review and must not be rewritten prematurely.

---


# TASK: Reproduce the Atmosphere `dust` store behaviour (evidence only, no code changes)
**Status**: BACKLOG
**Priority**: HIGH
**Type**: bug-fix
**Created**: 2026-12-17
**Last Updated**: 2026-12-17

---

## Prerequisites — READ FIRST (Sequential Order)

1. **Workflow**: `<agent-tasks>/README.md` (EXECUTOR Role section)
2. **Project Guide**: `<agent-tasks>/projects/galaxyGame/README.md`
3. **This Task File**: Everything below

---

## Context

`projects/galaxyGame/tasks/active/2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md` started on branch `upgrade/rails-8.2` and stopped after a baseline run whose reproduction produced no usable output (the script failed or its output was swallowed by `grep` filters). It reported conclusions that nothing visible supports. This task belongs to the Rails compatibility workstream and supports its Task 3 (Atmosphere dust JSON behavior): the workstream README says that task must not be dispatched until its technical direction is reconciled, because the December 13 review recommends restoring `store :dust, accessors: [...]` while the current draft proposes native JSON with explicit Ruby accessors, and string-encoded YAML rows have been observed. Read `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/README.md` for phase boundaries; Rails 8.1 claims only, and the December 13 runtime findings are historical (reviewed at `6f7491cf`). This task redoes only the reproduction, in one small step, and writes the raw results to a file for human and reviewer upload. **It changes no application code and decides nothing about the fix.** The output informs one later decision: whether that task should restore `store :dust, accessors: [...]` or use native JSON with explicit accessors or type guards.

Background (unverified leads until the output confirms them): `Atmosphere` (`galaxy_game/app/models/celestial_bodies/spheres/atmosphere.rb`) is reported to have gone from `store :dust` to `store_accessor :dust` in commit `9aff814`, with `ff6aeef` touching the same line earlier. The column is reported as `t.json "dust", default: {}`. Step 3 collects the git evidence.

> If a doc doesn't exist for this area, do not create one. Flag the gap in the handoff instead.

---

## Critical Information for This Task

### Architecture Gotchas (read BEFORE starting)

⚠️ **GOTCHA 1**: Do not change the test or any other database.
- ❌ Wrong: `db:create`, `db:migrate`, `db:schema:dump`, raw `INSERT`/`UPDATE`/`delete_all`
- ✅ Right: read-only calls. The script builds records in memory with `instantiate` and runs every probe inside its own rolled-back transaction, in case a dust method saves.
- Why: the previous run's `db:migrate` rewrote `galaxy_game/db/schema.rb` (Rails 8.1 dumper noise) on the upgrade branch.

⚠️ **GOTCHA 2**: Do not touch production.
- ❌ Wrong: any `RAILS_ENV=production` command
- ✅ Right: `RAILS_ENV=test` only. If the test DB is missing or has no `atmospheres` table, STOP and report; do not create it.

⚠️ **GOTCHA 3**: Do not leave files in the application repo.
- ❌ Wrong: scripts under `galaxyGame/scripts/` or anywhere in the repo
- ✅ Right: all scratch files live in `~/scratch/` (host) and `/tmp/` (container)

⚠️ **GOTCHA 4**: Do not pipe the runner through `grep`/`head`/`tail`. Redirect everything to the output file and let the human read it.

---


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


---

## Problem Statement

We do not yet have observed evidence of what the `dust` attribute loads as, and what the callers do with it, for each shape of stored value.

**Current behavior**: unknown. Earlier claims ("save succeeded", "returns nil") are unverified.
**Expected behavior**: one output file with the raw observed behaviour for every case below, plus the git and task-body facts.

---

## Files Involved

### Primary Files — you will create these (outside the repo)
| File | Purpose |
|---|---|
| `~/scratch/dust_repro.rb` | the reproduction script (host copy) |
| `~/scratch/dust-repro-output.txt` | raw output, the deliverable |
| `~/scratch/baseline-status.txt`, `~/scratch/baseline-schema.md5` | pre-run repo baseline for Step 4 |

### Reference Files — read but do not edit (paths are unverified leads until read)
| File | Why You Need It |
|---|---|
| `galaxy_game/app/models/celestial_bodies/spheres/atmosphere.rb` | the `store_accessor :dust` line |
| `galaxy_game/app/models/concerns/atmosphere_concern.rb` | `increase_dust` / `decrease_dust` and other dust readers |
| `galaxy_game/app/services/terra_sim/geosphere_simulation_service.rb` | dust caller |
| `galaxy_game/app/services/terra_sim/biosphere_simulation_service.rb` | dust caller |
| `galaxy_game/app/services/resource/atmospheric_harvester.rb` | dust caller |

### Migration (if needed)
- [x] No migration needed

---

## Implementation Steps

> ⚠️ **BEFORE YOU START**: Complete Step 0 first. No synthesis report is required for this task (N/A); the output file is the evidence.

All agents: follow these steps exactly in order.
- Do not skip steps or reorder them.
- Do not proceed to the next step if the current step has not produced a clean result.
- Script rule: write the script exactly as given. If it errors for a reason unrelated to the cases (a typo or syntax error), you may correct it once: keep the original as `~/scratch/dust_repro.rb`, save the fix as `~/scratch/dust_repro_v2.rb`, and append `diff -u` of the two to the output file. If it still fails, STOP and report the exact error.


### Step 0 — Move task file to active/ and update status (MANDATORY FIRST STEP)

This must be done before reading the task content, before synthesis, before any other action.

```bash
# From inside agent-tasks repo root:
git mv projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-17-HIGH-BUG-FIX-DUST-STORE-REPRODUCTION.md \
       projects/galaxyGame/tasks/active/2026-12-17-HIGH-BUG-FIX-DUST-STORE-REPRODUCTION.md
```

Then open the moved file and change the YAML status field:
```
status: backlog  →  status: active
```

Then verify only one copy exists:
```bash
find <agent-tasks>/projects/galaxyGame/tasks \
     -name "2026-12-17-HIGH-BUG-FIX-DUST-STORE-REPRODUCTION.md"
```

**Paste the output of the find command in chat before proceeding.**
Expected: exactly one result, at the `active/` path.

> ❌ Do NOT proceed if two results appear — stop and report both paths to the human. Do not delete, move or overwrite either copy.
> ❌ Do NOT use cp or plain mv — always git mv for tracked files.


### Step 1 — Record the baseline and write the script

```bash
mkdir -p ~/scratch
git -C ~/Documents/git/galaxyGame status --short > ~/scratch/baseline-status.txt
md5 -q ~/Documents/git/galaxyGame/galaxy_game/db/schema.rb > ~/scratch/baseline-schema.md5
```

Create `~/scratch/dust_repro.rb` with exactly this content. Use a quoted heredoc (`cat > ~/scratch/dust_repro.rb <<'RUBY'` ... `RUBY`) so the shell does not interpolate anything. Do not put the file in the repo.

```ruby
require "json"

puts "Rails #{Rails.version}, env=#{Rails.env}"
puts "dust column: #{Atmosphere.columns_hash['dust'].sql_type}, default=#{Atmosphere.columns_hash['dust'].default.inspect}"
puts "dust attribute type: #{Atmosphere.type_for_attribute('dust').class}"

RAW = {
  "sql_null"            => nil,
  "json_empty_object"   => "{}",
  "json_object"         => '{"concentration":0.5,"properties":"x"}',
  "json_string_of_yaml" => JSON.generate("---\nconcentration: 0.3\nproperties: yaml test\n"),
  "json_plain_string"   => '"plain string"',
  "json_array"          => "[1,2,3]",
  "json_number"         => "0.4"
}

# Value of a block, or the exception it raised.
def plain(label)
  r = yield
  puts "  #{label}: #{r.class} #{r.inspect[0, 160]}"
rescue StandardError => e
  puts "  #{label}: RAISED #{e.class}: #{e.message[0, 200]}"
end

# One probe = a fresh record loaded the way ActiveRecord loads a row (instantiate),
# run inside its own transaction that is always rolled back, so a save or a database
# error in one probe cannot affect another.
def probe(klass, raw, label)
  ActiveRecord::Base.transaction(requires_new: true) do
    begin
      r = yield klass.instantiate("id" => 999_999, "dust" => raw)
      puts "  #{label}: #{r.class} #{r.inspect[0, 160]}"
    rescue StandardError => e
      puts "  #{label}: RAISED #{e.class}: #{e.message[0, 200]}"
    end
    raise ActiveRecord::Rollback
  end
end

puts "\n=== SOURCE of increase_dust / decrease_dust (does either save?) ==="
%i[increase_dust decrease_dust].each do |m|
  begin
    loc = Atmosphere.instance_method(m).source_location
    puts "#{m}: #{loc.inspect}"
    puts File.readlines(loc[0])[loc[1] - 1, 25].join if loc
  rescue StandardError => e
    puts "#{m}: RAISED #{e.class}: #{e.message[0, 200]}"
  end
end

puts "\n=== PART A: current model (store_accessor), loaded via instantiate ==="
RAW.each do |name, raw|
  puts "\n-- #{name} (raw=#{raw.inspect})"
  plain("deserialize")                          { Atmosphere.type_for_attribute("dust").deserialize(raw) }
  probe(Atmosphere, raw, "dust")                { |a| a.dust }
  probe(Atmosphere, raw, "dust['concentration']")      { |a| a.dust['concentration'] }
  probe(Atmosphere, raw, "dust['concentration'].to_f") { |a| a.dust['concentration'].to_f }
  probe(Atmosphere, raw, "increase_dust(0.1)")  { |a| a.increase_dust(0.1); a.dust }
  probe(Atmosphere, raw, "decrease_dust(0.1)")  { |a| a.decrease_dust(0.1); a.dust }
end

puts "\n=== PART B: legacy `store :dust, accessors: [...]` declared on the CURRENT column (not proof of historical behaviour) ==="
legacy = nil
begin
  legacy = Class.new(ActiveRecord::Base) do
    self.table_name = "atmospheres"
    self.inheritance_column = nil
    store :dust, accessors: [:concentration, :particle_size]
  end
  Object.const_set("LegacyDustProbe", legacy)
rescue Exception => e
  puts "PART B RAISED at class definition: #{e.class}: #{e.message[0, 300]}"
end
if legacy
  RAW.each do |name, raw|
    puts "\n-- #{name}"
    probe(legacy, raw, "dust") { |a| a.dust }
    probe(legacy, raw, "concentration accessor") { |a| a.concentration }
  end
end
puts "\nDONE"
```

### Step 2 — Run it (no `-t`, no filters, no `db:*` tasks)

```bash
docker exec -i web bash -c 'cat > /tmp/dust_repro.rb' < ~/scratch/dust_repro.rb
docker exec -i web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rails runner /tmp/dust_repro.rb' > ~/scratch/dust-repro-output.txt 2>&1
echo "exit: $?"
wc -l ~/scratch/dust-repro-output.txt
```

If the output shows a connection error or a missing `atmospheres` table, STOP and report. If every Part A probe raises `MissingAttributeError` (or a similar error from `instantiate` with partial attributes), STOP and report; do not change the approach on your own. Do not create or migrate anything.

### Step 3 — Append git and task-body facts to the same output file

Set `AT` to the absolute path of the agent-tasks clone first, and use `"$AT"` in every command below (never type `<agent-tasks>` into the shell).

```bash
AT="$HOME/Documents/git/agent-tasks"
GG="$HOME/Documents/git/galaxyGame"
ORIG="$(find "$AT/projects/galaxyGame/tasks" -name '2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md' | head -1)"
[ -n "$ORIG" ] && echo "original task: $ORIG" || echo "ORIGINAL TASK FILE NOT FOUND"
{
  echo; echo "=== GIT: commits touching the dust store line ==="
  git -C "$GG" log --oneline -S"store :dust" -- galaxy_game/app/models/celestial_bodies/spheres/atmosphere.rb
  echo; echo "=== GIT: full messages for 9aff814 and ff6aeef ==="
  git -C "$GG" show --no-patch --format='%h %s%n%b' 9aff814 ff6aeef
  echo; echo "=== GIT: dust column in schema.rb before and at 9aff814 ==="
  echo "--- 9aff814^ ---"; git -C "$GG" show 9aff814^:galaxy_game/db/schema.rb 2>&1 | grep -n "dust"
  echo "--- 9aff814 ---";  git -C "$GG" show 9aff814:galaxy_game/db/schema.rb 2>&1 | grep -n "dust"
  echo "--- commits touching dust in schema.rb ---"
  git -C "$GG" log --oneline -S"dust" -- galaxy_game/db/schema.rb
  echo; echo "=== BRANCH ==="
  git -C "$GG" branch --show-current
  echo; echo "=== ORIGINAL TASK: Problem Statement through Implementation Steps (verbatim) ==="
  sed -n '/^## Problem Statement/,/^## Implementation Steps/p' "$ORIG" | grep -q . || echo "NOT FOUND: Problem Statement section"
  sed -n '/^## Problem Statement/,/^## Implementation Steps/p' "$ORIG"
  echo; echo "=== ORIGINAL TASK: Acceptance Criteria (verbatim) ==="
  sed -n '/^## Acceptance Criteria/,/^## Stop Conditions/p' "$ORIG" | grep -q . || echo "NOT FOUND: Acceptance Criteria section"
  sed -n '/^## Acceptance Criteria/,/^## Stop Conditions/p' "$ORIG"
  echo; echo "=== SOURCE OF THE '48 of 81' DUST COUNT (search only, no DB access) ==="
  grep -rniw "dust" "$AT/projects/galaxyGame" --include=*.md | grep -wE "48|81" | cut -c1-300 | head -20
  echo "(end of 48/81 search)"
} >> ~/scratch/dust-repro-output.txt 2>&1
```

### Step 4 — Confirm nothing leaked into the repo

```bash
git -C ~/Documents/git/galaxyGame status --short | diff - ~/scratch/baseline-status.txt && echo "STATUS UNCHANGED"
test "$(md5 -q ~/Documents/git/galaxyGame/galaxy_game/db/schema.rb)" = "$(cat ~/scratch/baseline-schema.md5)" && echo "SCHEMA.RB UNCHANGED"
```

Expected: both `... UNCHANGED` lines. The baseline already contains the pre-existing `galaxy_game/db/schema.rb` change (Rails 8.1 dumper noise; belongs to the upgrade branch; leave it). Any difference: report it, do not delete or revert anything.

### Step 5 — Handoff (chat)

Report only: the path `~/scratch/dust-repro-output.txt`, the exit code, line count, the two Step 4 results, and one line saying whether Part A and Part B ran to `DONE`. Do **not** paste results into chat and do **not** draw conclusions or propose a fix.

---

## Acceptance Criteria
- [ ] `~/scratch/dust-repro-output.txt` exists and ends Part A and Part B with `DONE`
- [ ] For each of the 7 Part A cases: six result lines (deserialize, dust, concentration, concentration.to_f, increase_dust, decrease_dust), each a value or a `RAISED` line
- [ ] Part B: two result lines per case (`dust` and `concentration accessor`, 14 total), or a single `PART B RAISED at class definition` line (that is valid evidence, not a failure)
- [ ] The source of `increase_dust` / `decrease_dust` is printed, and the git, schema-history, branch, original-task and 48/81 sections are appended
- [ ] Step 4 shows both `UNCHANGED` lines; no files created or modified in the application repo; no `db:*` commands; no production command
- [ ] No fix proposed and no application code edited

---

## Stop Conditions — escalate to user immediately if:
- The test DB is missing, or `atmospheres` does not exist
- Every Part A probe fails at `instantiate`
- The script fails again after the one allowed correction
- Any step seems to need a migration, a DB write, or production access
- The result suggests anything beyond reproduction is needed (report it; do not act)

---

## Commit Instructions

No commit for this task. It produces no repository changes. Do not commit or push.

**Task file move on completion:** leave the file in `active/` until the human says to close it.

---

## Cleanup (human, after the output file has been uploaded for review)

```bash
rm -f ~/scratch/dust_repro.rb ~/scratch/dust_repro_v2.rb ~/scratch/dust-repro-output.txt ~/scratch/baseline-status.txt ~/scratch/baseline-schema.md5
docker exec web rm -f /tmp/dust_repro.rb
```

---

## Documentation
- [x] No doc changes needed

---

## Dependencies
**Blocked by**: none
**Blocks**: `2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md` (workstream Task 3; its implementation should wait for this evidence)
**Related tasks**: none

## Git Branch Setup and Development PR Path (required for every implementation task)
Not an implementation task: no application files are edited, no branch is created, nothing is committed or pushed. Work happens on the existing checkout of `upgrade/rails-8.2`; the output file records its current branch.

## Workstream / Phase Context
**Phase folder**: `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/`
**Phase README**: `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/README.md`
**Phase integration branch**: `upgrade/rails-8.2` (existing; retain the name)
**Position in phase sequence**: evidence pre-step for Task 3 (Atmosphere dust JSON behavior); not listed in the README dispatch order

## Development and Review Path
**Local verification**: the output file itself
**Development/review environment**: local `web` container, `RAILS_ENV=test`, read-only
**Review confirmation**: reviewer reads the uploaded output file and confirms every case has an observed result
**PR target**: none

---


## Progress / Resume

*Updated by the session whenever it stops before the task is finished (SESSION_CLOSEOUT.md section 2a).*

- **Done so far:**
- **Next step:**
- **Last verified fact (with command):**
- **Local-only commits (`git log --oneline origin/main..HEAD`):**
- **Owning session / window label:**

---


---

## Completion Report
*Filled in by the implementing agent after completion*

**Completed by**: [agent name]
**Completion date**: YYYY-MM-DD
**Final test result**: N/A (evidence-only task)
**Evidence basis:** [direct verification / review of pasted evidence / reported by agent / human assertion]
