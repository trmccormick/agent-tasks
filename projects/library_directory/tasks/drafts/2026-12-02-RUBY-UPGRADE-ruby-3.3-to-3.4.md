---
status: draft
resume: false
priority: HIGH
type: infrastructure
system_domain: library_directory dev environment
mvp_alignment: Critical — Ruby 3.4 is required for security patches and gem compatibility
local_worker_safe: true
---

# Task: Upgrade Ruby from 3.3.5 to 3.4.13

**Filename:** `2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md`  
**Created:** 2026-12-02  

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). This block carries no placeholders at all — every value is filled in. Change nothing else.

```
You are **Implementation Agent**.

Project: WVU Libraries Directory
Task: <agent-tasks>/projects/library_directory/tasks/backlog/2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/library_directory/tasks/backlog/2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md
       git ls-files --error-unmatch projects/library_directory/tasks/backlog/2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md
     If the source is not tracked, stage the source first:
       git add projects/library_directory/tasks/backlog/2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/library_directory/tasks/backlog/2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md \
              projects/library_directory/tasks/active/2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/library_directory/tasks/active/2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md
       test ! -e projects/library_directory/tasks/backlog/2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md && test -f projects/library_directory/tasks/active/2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the synthesis report. Do not begin investigation or implementation until Step 0 and the initial synthesis report are complete.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/library_directory/tasks -name "2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/library_directory/README.md
  3. <agent-tasks>/projects/library_directory/SESSION_GUIDANCE.md (if the project has one)
  4. The task file. It holds what is specific to this task; the files above hold standing rules.

CRITICAL: Save synthesis report as MD file to summaries folder BEFORE starting investigation.
  Summaries path: <agent-tasks>/projects/library_directory/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Update the report after Step 0/before investigation, after investigation/before implementation, and after implementation/verification.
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

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting review approval. It has NOT yet been approved for backlog.

**Current State**: In `tasks/drafts/` committed to git  
**Next Step**: Review agent assessment → Human approval → Move to `tasks/backlog/current/` by human  
**Do NOT dispatch to implementation agents** until this task is in `tasks/backlog/current/` with `status: backlog`

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

---


---

## Agent Assignment (Human-filled, not seen by agents)

**Assigned To:** Local implementation agent (Qwen via Copilot)  
**Why This Agent:** Full repo read/write access needed; infrastructure change requires careful testing  
**Supervision Level:** High — Ruby major version upgrade touches every gem and runtime behavior  

---

## Prerequisites — READ FIRST (Sequential Order)

1. **Workflow**: `/Users/tam0013/Documents/git/agent-tasks/README.md` (EXECUTOR Role section)
2. **Project Guide**: `/Users/tam0013/Documents/git/agent-tasks/projects/library_directory/README.md`
3. **This Task File**: Everything below

> Agent MUST read in this order. Do not skip. Synthesis report goes in chat BEFORE starting work.

---

## Context

WVU Libraries Directory is a Rails 7.0.10 / Ruby 3.3.5 application for managing and displaying faculty/staff directory information. It uses MySQL 8.4, Elasticsearch 7.17, Docker Compose for dev environment, CAS authentication, and CarrierWave file uploads.

**Target branch:** `develop` (all updates apply to the develop branch)  
**Prerequisite tasks:** This task should be executed AFTER:
- `2026-12-02-safe-gem-security-bumps.md` — completed and verified
- `2026-12-02-gem-constraint-updates.md` — completed and test suite passes

**Current state:**
- Ruby 3.3.5 (pinned in Gemfile, Dockerfile.dev)
- Rails 7.0.10 (resolved from `"~> 7.0.8"`)
- All gems resolved against Ruby 3.3.5

---

## Objective

Upgrade the Ruby runtime from **3.3.5** to **3.4.13** across all project files, update dependent gem versions where required by Ruby 3.4 compatibility, and verify the full application stack works correctly.

### Target Versions

| Component | Current | Target |
|-----------|---------|--------|
| Ruby | 3.3.5 | 3.4.13 |
| Rails | 7.0.10 | ≥ 7.0.8.6 (must have Ruby 3.4 backport) |
| nokogiri | 1.15.6 | ≥ 1.16.7+ (required for Ruby 3.4) |
| Bundler | 2.5.1 | latest compatible with Ruby 3.4 |

---

## Risk Assessment

**Risk Level:** 🔴 HIGH

- **Major version upgrade** — Ruby 3.4 introduces breaking changes from 3.3 (deprecated methods removed, behavior changes in core classes)
- **Every gem must be tested** — not just constraint updates; runtime compatibility is the concern
- **Docker image rebuild required** — all containers will restart with new base image
- **Production impact** — this affects dev.lib.wvu.edu when merged

---

## Acceptance Criteria

All of the following must pass for this task to be considered complete:

1. `Gemfile` has `ruby '3.4.13'` (or `'~> 3.4.0'`)
2. `Dockerfile.dev` uses `FROM ruby:3.4.13`
3. `.ruby-version` updated to `3.4.13` (if file exists)
4. `Gemfile.lock` regenerated with no Ruby version conflicts
5. `bundle install` completes without errors or warnings
6. Docker containers rebuild and start cleanly: `docker compose -f docker-compose.dev.yml up --build`
7. Rails boots without deprecation warnings or errors: `curl http://localhost:3000` returns HTTP 200
8. Database connection works (no MySQL adapter errors)
9. Elasticsearch connectivity verified (search index accessible)
10. Full RSpec test suite passes: `docker exec directory bundle exec rspec`
11. Feature tests pass (Capybara/Selenium): `docker exec directory bundle exec rspec spec/features/`
12. File upload functionality verified (CarrierWave)
13. No `.ruby-version` or Dockerfile references to 3.3.x remain
14. Synthesis report exists in `summaries/` matching pattern `YYYY-MM-DD-infrastructure-ruby-upgrade.md`

---

## Synthesis Report Template (Three Stages)

Save as MD file to `summaries/` folder. Update after each stage.

**Filename pattern:** `YYYY-MM-DD-infrastructure-ruby-upgrade.md`

### Stage 1 — Before Investigation
Record: current gem versions, any known Ruby 3.4 incompatibilities found in gem documentation, Rails version compatibility with Ruby 3.4.

### Stage 2 — After Investigation / Before Implementation
Record: proposed changes, gems that need version bumps due to Ruby 3.4 requirements, expected breaking changes. **Requires human approval of approach before proceeding.**

### Stage 3 — After Implementation / Verification
Record: all test results, any deprecation warnings encountered, verification steps completed, issues encountered and resolutions.

---

## Synthesis Report (Investigation Stage)

**Before making any changes**, complete this investigation stage and record findings in the synthesis report:

1. **Verify Rails compatibility with Ruby 3.4:**
   ```bash
   grep -n '^    rails \(' Gemfile.lock
   grep -A1 '^RUBY VERSION' Gemfile.lock
   cat .ruby-version 2>/dev/null || echo "no .ruby-version"
   ```

2. **Check all gems for Ruby 3.4 compatibility notes:**
   - Review gem changelogs for known Ruby 3.4 incompatibilities
   - Check puma, carrierwave, selenium-webdriver, coffee-rails specifically (these are the highest-risk gems from the constraint update task)

3. **Identify required gem version bumps** beyond what's in the constraint update task:
   ```bash
   bundle outdated 2>/dev/null | head -30
   ```

4. **Check for deprecated Ruby methods used in codebase:**
   ```bash
   grep -rn 'Hash#keys\|Hash#values\|Hash#has_key\|Hash#has_value' app/ lib/ --include='*.rb' 2>/dev/null | head -20
   grep -rn '\.to_a\b' app/ lib/ --include='*.rb' 2>/dev/null | grep -v 'to_ary\|to_ary!' | head -20
   ```

5. **Check Dockerfile for Ruby-specific configurations:**
   - Any `gem install` commands with version pins that may need updating
   - Any system dependencies tied to specific Ruby versions

### Version Mismatch Protocol

If any derived version differs from what is stated above:
- Record the actual value in the synthesis report
- Use the actual value in documentation
- Do NOT silently correct the draft's stated versions
- Flag as a finding in the completion report

---

## Implementation Steps

### Stage 1 — Investigation (Do NOT make changes yet)

Run the commands listed in the Synthesis Report above. Record all findings in the synthesis report file. **Get human approval of the approach before proceeding to implementation.**

### Stage 2 — Update Version Files

#### `Gemfile`
```ruby
# Before:
ruby '3.3.5'

# After:
ruby '3.4.13'
```

#### `Dockerfile.dev`
```dockerfile
# Before:
FROM ruby:3.3.5

# After:
FROM ruby:3.4.13
```

#### `.ruby-version` (if exists)
```
# Before:
3.3.5

# After:
3.4.13
```

### Stage 3 — Update Gemfile Constraints (if needed)

Based on investigation findings, update any gems that require version bumps for Ruby 3.4 compatibility. Common candidates:

- **nokogiri** → `>= 1.16.7` (required for Ruby 3.4)
- **puma** → may need bump if current version doesn't support Ruby 3.4
- **carrierwave** → verify v3.x supports Ruby 3.4
- **coffee-rails** → verify compatibility
- **Bundler** → update to latest compatible version

### Stage 4 — Regenerate Gemfile.lock

```bash
cd /Users/tam0013/Documents/git/library_directory
bundle install
```

Verify:
- No conflicts reported
- Ruby version in lock file is 3.4.13
- All gems resolved successfully

### Stage 5 — Rebuild Docker Environment

```bash
cd /Users/tam0013/Documents/git/library_directory
docker compose -f docker-compose.dev.yml down
docker compose -f docker-compose.dev.yml up --build -d
```

Verify:
- All containers start without errors
- Rails container logs show clean boot (no deprecation warnings)
- Database connection succeeds
- Elasticsearch connection succeeds

### Stage 6 — Smoke Tests

```bash
# HTTP health check
curl -s -o /dev/null -w "%{http_code}" http://localhost:3000
# Should return 200

# Database status
docker exec directory rails db:status 2>/dev/null

# Rails runner test
docker exec directory rails runner "puts 'Ruby version: #{RUBY_VERSION}'"
```

### Stage 7 — Full Test Suite

```bash
# Unit/functional tests
docker exec directory bundle exec rspec

# Feature tests (may take longer)
docker exec directory bundle exec rspec spec/features/

# Model tests
docker exec directory bundle exec rspec spec/models/

# Request tests
docker exec directory bundle exec rspec spec/requests/
```

### Stage 8 — Manual Verification

- [ ] Login page loads correctly (CAS authentication works)
- [ ] Search functionality works (Elasticsearch integration)
- [ ] File uploads work (CarrierWave)
- [ ] UI renders correctly (no CSS/JS errors from deprecated methods)
- [ ] No deprecation warnings in Rails logs
- [ ] All RSpec tests pass
- [ ] Feature tests pass

---

## Gotchas

1. **Deprecated Ruby methods:** Ruby 3.4 removes several deprecated methods:
   - `Hash#keys`, `Hash#values` now return arrays (not iterators)
   - `String#to_str` behavior changes
   - `File#path` on IO objects removed
   - Run `grep` commands in investigation stage to find usages

2. **Gem compatibility:** Some gems may not yet support Ruby 3.4:
   - Check gem GitHub issues for "Ruby 3.4" reports
   - If a gem doesn't support 3.4, note it as a blocker and recommend waiting

3. **Docker layer caching:** Old Docker layers may cache Ruby 3.3 artifacts. Use `--no-cache` if rebuild fails:
   ```bash
   docker compose -f docker-compose.dev.yml build --no-cache rails
   ```

4. **Bundler version:** Bundler 2.5.1 may not support Ruby 3.4. Update to latest:
   ```bash
   gem install bundler
   ```

5. **MySQL adapter compatibility:** Verify `mysql2` gem supports Ruby 3.4. If not, bump version.

6. **CoffeeScript compiler:** coffee-rails 4.2.2 uses the `coffee-script` gem which may have Ruby 3.4 issues. Consider if this is still needed or can be replaced with a modern asset pipeline.

7. **Spring watcher:** spring-watcher-listen may need version bump for Ruby 3.4 file system event API changes.

---

## Stop Conditions

Stop immediately and report if any of these occur:
- A gem has no Ruby 3.4 support and no workaround exists
- Rails 7.0.x does not have a Ruby 3.4 compatible patch version
- Database migration is required (data loss risk)
- Test suite reveals fundamental incompatibility that cannot be resolved

**Note:** Deprecation warnings are NOT a stop condition — document them but do not block on them.

---

## Files Involved

**Read-only:**
- `Gemfile.lock` — current gem versions
- `.ruby-version` — Ruby version (if exists)
- `docker-compose.dev.yml` — service definitions
- `Dockerfile.dev` — build process
- `app/models/` — model listing for compatibility check
- `config/routes.rb` — route structure

**Write-only:**
- `Gemfile` — update ruby version line
- `Gemfile.lock` — regenerated by bundle install
- `Dockerfile.dev` — update base image
- `.ruby-version` — update if exists

---

## Dependencies

- **Blocked by:** 
  - `2026-12-02-safe-gem-security-bumps.md` (must be completed first)
  - `2026-12-02-gem-constraint-updates.md` (must be completed and tested first)
- **Blocks:** N/A
- **Related:** NEEDS_REVIEW.md (gem audit), root README.md

---

## Commit Instructions

After completing all changes and passing verification:

```bash
cd /Users/tam0013/Documents/git/library_directory
git add Gemfile Gemfile.lock Dockerfile.dev .ruby-version 2>/dev/null
git status --short  # verify only version files are staged
git commit -m "upgrade: Ruby 3.3.5 → 3.4.13, update base image and constraints"
```

**Review Gate — Before Implementation:**
1. **Review Agent GO** — confirms the task spec is complete and accurate
2. **Human approval of approach** — authorizes investigation findings review

Neither alone is sufficient. Do NOT dispatch to implementation until both are received.

**Post-Implementation Authorization (separate approvals, after work is done):**
3. **Separate human message for commit** — "commit it"
4. **Separate human message for push** — "push it"

---

## Documentation

- All version changes documented with before/after values
- Synthesis report includes full test results
- Any deprecation warnings documented but not blocking
- No secrets or sensitive data in any document

---

## Progress / Resume

If work is interrupted at any point:
1. Note which files have been modified
2. Record the synthesis report findings (gem compatibility, known issues)
3. Note which verification steps remain incomplete
4. The next agent can resume from the synthesis report without re-investigating

**Done so far:** [to be filled by agent]  
**Next step:** [to be filled by agent]  
**Last verified fact:** [to be filled by agent]

---

## Completion Report Template

After finishing, provide:

```markdown
### Completion Summary
- Files modified: Gemfile, Gemfile.lock, Dockerfile.dev, .ruby-version (if exists)
- Ruby version: 3.3.5 → 3.4.13
- Rails version: [current] → [target]
- Gems requiring version bumps: [list any beyond constraint update task]
- Test results: RSpec [X/Y passed], Feature tests [X/Y passed]
- Deprecation warnings: [count and list critical ones]
- Any blockers or known issues: [list if any]

### Synthesis Report (Stage 3)
[Record investigation findings, approach approval status, verification results]

### Handoff Summary
[Any notes for next agent or reviewer]
```

---

## 🟡 DRAFT REVIEW CHECKLIST (Human — before approving move from drafts/ to backlog/)

**APPLIES ONLY IF status: draft above. Use this checklist BEFORE moving task to tasks/backlog/.**

After review agent has returned assessment:

- [x] Acceptance Criteria are clear and measurable (no ambiguity)
- [x] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [x] Dependencies listed and verified against status.md (all prerequisites exist)
- [x] No contradictions in the task specification
- [x] Architecture aligns with current codebase patterns (review agent verified)
- [x] Review agent disposition is GO (not REVISE or STOP)

**Once ALL boxes checked:** Approve by moving task from `tasks/drafts/` to `tasks/backlog/current/` and changing `status: draft → status: backlog`.

---

## 🔴 CRITICAL: Task Readiness Checklist (Human — before dispatching to implementation)

**APPLIES ONLY IF status: backlog. STOP. Do not send this task to an agent until ALL boxes are checked.**

- [x] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [x] All Step 0-N instructions are clear and actionable (not vague)
- [x] Synthesis report template is provided (copy/paste ready, not as example)
- [x] No placeholder text remains in Implementation Steps
- [x] All file paths are verified to exist
- [x] Architecture Gotchas are specific (not generic)
- [x] Acceptance Criteria are measurable
- [x] Dependencies and Blocked/Blocks relationships are clear

**Task is NOT READY until all checkboxes are completed.**
