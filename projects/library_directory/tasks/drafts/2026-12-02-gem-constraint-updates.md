---
status: draft
resume: false
priority: MEDIUM
type: maintenance
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `Library Directory`, `library_directory`, `current` and `2026-12-02-gem-constraint-updates` in the file when the task is drafted, so the block carries no other placeholders at dispatch; the only substitution made at dispatch is `<agent-tasks>`. If the project's backlog is flat (no subfolders), omit the `current/` segment from the paths. Change nothing else.

```
You are **Implementation Agent**.

Project: Library Directory
Task: <agent-tasks>/projects/library_directory/tasks/backlog/current/2026-12-02-gem-constraint-updates.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/library_directory/tasks/backlog/current/2026-12-02-gem-constraint-updates.md
       git ls-files --error-unmatch projects/library_directory/tasks/backlog/current/2026-12-02-gem-constraint-updates.md
     If the source is not tracked, stage the source first:
       git add projects/library_directory/tasks/backlog/current/2026-12-02-gem-constraint-updates.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/library_directory/tasks/backlog/current/2026-12-02-gem-constraint-updates.md \
              projects/library_directory/tasks/active/2026-12-02-gem-constraint-updates.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/library_directory/tasks/active/2026-12-02-gem-constraint-updates.md
       test ! -e projects/library_directory/tasks/backlog/current/2026-12-02-gem-constraint-updates.md && test -f projects/library_directory/tasks/active/2026-12-02-gem-constraint-updates.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the synthesis report. Do not begin investigation or implementation until Step 0 and the initial synthesis report are complete.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/library_directory/tasks -name "2026-12-02-gem-constraint-updates.md"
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

# Task: Gem Constraint Updates Requiring Test Suite Verification

**Created:** 2026-12-02  
**Status:** draft  
**Resume:** Local implementation agent with repo access  
**System Domain:** library_directory dev environment  
**MVP Alignment:** Vulnerability remediation — update gem constraints to get security patches, requires full test suite verification
**Target Branch:** `develop` (deployed on `directorydev.lib.wvu.edu`). Verify the checked-out branch before implementation.

---

## Objective

Review proposed Gemfile constraint changes against the actual application branch, then split approved changes into independent, narrowly scoped implementation tasks. Do not apply all listed changes as one batch. The versions and constraints below are draft claims and must be verified against the current Gemfile, Gemfile.lock, and vendor release notes before approval.

### Gems Requiring Constraint Updates

| Gem | Current Version | Latest Available | Old Constraint | New Constraint | Risk Level |
|-----|----------------|-----------------|---------------|----------------|------------|
| puma | 6.4.3 | 8.1.4 | `~> 6.4.0` | `~> 8.0` | ⚠️ Medium |
| carrierwave | 2.2.7 | 3.1.4 | `~> 2.2` | `~> 3.1` | ⚠️ Medium |
| selenium-webdriver | 4.46.0 | 4.54.0 | `~> 4.4` | `>= 4.4` | 🟡 Low |
| coffee-rails | 4.2.2 | 5.0.0 | `~> 4.2` | `~> 5.0` | 🟡 Medium |
| font-awesome-sass | 5.15.1 | 6.7.2 | `>= 5.15.1, < 6.0` | `>= 5.15.1` | 🟡 Medium |
| spring-watcher-listen | 2.0.1 | 2.1.0 | `~> 2.0.0` | `~> 2.1` | 🟢 Low |

---

## Required Review Before Any Implementation

This draft combines multiple independent upgrades, including major-version changes with different compatibility risks. It is **not ready to dispatch as a single implementation task**.

- Separate Puma, CarrierWave, Font Awesome, Selenium, Spring Watcher, and Coffee Rails decisions.
- Puma 8 and CarrierWave 3 require individual compatibility review and focused tests.
- Font Awesome 5-to-6 is a UI migration, not merely a constraint relaxation; inventory icon usage and test affected pages.
- Selenium and Spring Watcher should be evaluated independently from production runtime dependencies.
- Coffee Rails appears in the version table but is omitted from the Gemfile edit list; decide whether it is in scope or remove it.
- Do not broaden Selenium's constraint to `>= 4.4` without an explicit upper-bound/compatibility rationale.
- Do not describe these upgrades as vulnerability remediation unless a specific advisory applies to the current version.

After review, create separate draft tasks for each approved change. Each task must state its own rollback considerations and focused verification, with a full RSpec run where appropriate.

## Implementation Steps

### Step 1 — Inspect and report only

Do not edit the Gemfile or run bundle updates under this combined draft. Verify the actual branch, Gemfile, Gemfile.lock, runtime configuration, and vendor compatibility notes. Produce a recommendation identifying which individual upgrade tasks should be created.

### Reference only — deferred implementation outline (NOT authorized by this draft)

The commands and edits below are retained solely as historical planning context. **Do not execute them under this task.** This draft authorizes inspection and recommendations only. Any implementation requires separate, individually scoped task files, review, and explicit human approval.

### Step 1 — Update Gemfile Constraints

Edit `/Users/tam0013/Documents/git/library_directory/Gemfile`:

```ruby
# Before → After:
gem 'puma', '~> 6.4.0'          → gem 'puma', '~> 8.0'
gem 'carrierwave', '~> 2.2'      → gem 'carrierwave', '~> 3.1'
gem 'selenium-webdriver', '~> 4.4' → gem 'selenium-webdriver', '>= 4.4'
gem 'font-awesome-sass', '>= 5.15.1', '< 6.0' → gem 'font-awesome-sass', '>= 5.15.1'
gem 'spring-watcher-listen', '~> 2.0.0' → gem 'spring-watcher-listen', '~> 2.1'
```

**Note:** coffee-rails constraint update is optional — assess if FA6 migration justifies the change. If uncertain, defer this one.

### Step 2 — Run Bundle Install

```bash
cd /Users/tam0013/Documents/git/library_directory
bundle install
```

Verify Gemfile.lock updates correctly with no conflicts.

### Step 3 — Restart Containers

```bash
docker compose -f docker-compose.dev.yml restart rails
```

### Step 4 — Smoke Test

```bash
curl -s -o /dev/null -w "%{http_code}" http://localhost:3000
# Should return 200
```

### Step 5 — Run Full Test Suite

```bash
cd /Users/tam0013/Documents/git/library_directory
docker exec directory bundle exec rspec
```

### Step 6 — Manual Verification

- [ ] Login page loads correctly
- [ ] Search functionality works
- [ ] File uploads work (carrierwave test)
- [ ] UI renders correctly with font-awesome-sass changes (check for class name changes in FA5 → FA6)
- [ ] Feature tests pass (selenium-webdriver)

---

## Risk Assessment by Gem

### puma 6.4 → 8.0 (⚠️ Medium)
- Puma v7+ changed worker model (cluster mode is now default)
- May need to review `config/puma.rb` for compatibility
- Check for any custom worker lifecycle hooks

### carrierwave 2.2 → 3.1 (⚠️ Medium)
- v3 requires Ruby 3.0+ (we're on 3.3.5 — ✅ compatible)
- Upload behavior may have changed
- Review any custom uploaders for deprecation warnings

### selenium-webdriver 4.46 → 4.54 (🟡 Low)
- Same major version, feature tests must pass
- Check for any deprecated WebDriver API usage

### font-awesome-sass 5.x → 6.x (🟡 Medium)
- **FA6 has breaking CSS class changes** — icons renamed/removed
- Must review all views for icon class names
- Run `grep -r "fa-" app/views/` to find all icon usages
- Test every page that uses icons

### spring-watcher-listen 2.0 → 2.1 (🟢 Low)
- Minor patch within same major — low risk

---

## Verification Checklist

- [ ] Gemfile constraints updated
- [ ] `bundle install` completes without conflicts
- [ ] Gemfile.lock shows expected versions
- [ ] Rails container restarts cleanly (no startup errors)
- [ ] HTTP 200 on localhost:3000
- [ ] Database connection works
- [ ] Full RSpec suite passes
- [ ] Feature tests pass (Capybara/Selenium)
- [ ] File upload functionality verified
- [ ] UI icon rendering verified (font-awesome changes)
- [ ] Puma config reviewed for compatibility

---

## What This Does NOT Cover

- Rails 7 → 8 migration — separate project
- Elasticsearch 7 → 8 migration — separate project
- Rack 2 → 3 migration — separate project
- Production deployment — dev environment only

---

## Scope and Branch Guard

This is an inspection-only planning draft; no application files are authorized for modification. The current project record identifies `develop` as the active branch deployed at `directorydev.lib.wvu.edu`. Confirm the actual checkout and deployed commit before any future implementation. The production host is `directory.lib.wvu.edu` and is not a target for this development review.

## DRAFT STATUS NOTE

This is a **draft task**. It has NOT been reviewed or approved. Follow the standard workflow:
1. Commit this draft to `tasks/drafts/`
2. Send to web-based review agent for assessment
3. Wait for human approval before implementation

---

## Draft Review Checklist

- [x] YAML front matter added using the project task metadata convention
- [x] DRAFT STATUS NOTE included
- [x] Full task specification with all sections
- [ ] Candidate versions and constraints verified against the current application branch
- [x] Implementation steps are concrete and testable
- [ ] Individual risk assessments verified; combined task is not approved for implementation
- [x] Font Awesome 6 migration warning included

---

## Task Readiness Checklist

- [ ] Review agent assessment received
- [ ] Human approval granted
- [ ] Task moved to backlog/ or active/
- [ ] Implementation started from approved task file
