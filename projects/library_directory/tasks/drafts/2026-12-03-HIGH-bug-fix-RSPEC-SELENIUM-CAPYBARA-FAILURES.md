---
status: draft
resume: false
priority: HIGH
type: bug-fix
system_domain: OTHER
mvp_alignment: developer-experience
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

```
You are **Implementation Agent**.

Project: library_directory
Task: <agent-tasks>/projects/library_directory/tasks/backlog/2026-12-03-HIGH-bug-fix-RSPEC-SELENIUM-CAPYBARA-FAILURES.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/library_directory/tasks/backlog/2026-12-03-HIGH-bug-fix-RSPEC-SELENIUM-CAPYBARA-FAILURES.md
       git ls-files --error-unmatch projects/library_directory/tasks/backlog/2026-12-03-HIGH-bug-fix-RSPEC-SELENIUM-CAPYBARA-FAILURES.md
     If the source is not tracked, stage the source first:
       git add projects/library_directory/tasks/backlog/2026-12-03-HIGH-bug-fix-RSPEC-SELENIUM-CAPYBARA-FAILURES.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/library_directory/tasks/backlog/2026-12-03-HIGH-bug-fix-RSPEC-SELENIUM-CAPYBARA-FAILURES.md \
              projects/library_directory/tasks/active/2026-12-03-HIGH-bug-fix-RSPEC-SELENIUM-CAPYBARA-FAILURES.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/library_directory/tasks/active/2026-12-03-HIGH-bug-fix-RSPEC-SELENIUM-CAPYBARA-FAILURES.md
       test ! -e projects/library_directory/tasks/backlog/2026-12-03-HIGH-bug-fix-RSPEC-SELENIUM-CAPYBARA-FAILURES.md && test -f projects/library_directory/tasks/active/2026-12-03-HIGH-bug-fix-RSPEC-SELENIUM-CAPYBARA-FAILURES.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the synthesis report. Do not begin investigation until Step 0 and the initial synthesis report are complete.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/library_directory/tasks -name "2026-12-03-HIGH-bug-fix-RSPEC-SELENIUM-CAPYBARA-FAILURES.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/library_directory/README.md
  3. <agent-tasks>/projects/library_directory/SESSION_GUIDANCE.md (if exists)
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

## 🟡 DRAFT STATUS NOTE (for tasks in tasks/drafts/)

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting review approval. It has NOT yet been approved for backlog.

**Current State**: In `tasks/drafts/` committed to git  
**Next Step**: Review agent assessment → Human approval → Move to `tasks/backlog/` by human  
**Do NOT dispatch to implementation agents** until this task is in `tasks/backlog/` with `status: backlog`

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

---

## ✅ DRAFT REVIEW CHECKLIST (Human — before approving move from drafts/ to backlog/)

**APPLIES ONLY IF status: draft above. Use this checklist BEFORE moving task to tasks/backlog/.**

After review agent has returned assessment:

- [ ] Acceptance Criteria are clear and measurable (no ambiguity)
- [ ] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [ ] Dependencies listed and verified against status.md (all prerequisites exist)
- [ ] No contradictions in the task specification
- [ ] Architecture aligns with current codebase patterns (review agent verified)
- [ ] Review agent disposition is GO (not REVISE or STOP)

**Once ALL boxes checked:** Approve by moving task from `tasks/drafts/` to `tasks/backlog/` and changing `status: draft → status: backlog`.

---

# TASK: Investigate and Fix RSpec Selenium/Capybara Test Failures

**Status**: DRAFT  
**Priority**: HIGH  
**Type**: bug-fix  
**Created**: 2026-12-03  
**Last Updated**: 2026-12-03

---

## Local Worker Triage Report

- **Template Conformance**: PASS
- **Docker Wrapper Check**: N/A — test investigation, not test execution
- **MVP Alignment**: VALID — test reliability is essential for CI/CD pipeline
- **MVP Impact Note**: CircleCI builds failing with ~20 Selenium/Capybara errors after infrastructure merge (Ruby 3.3.14, Bundler updates)
- **Action Line**: READY FOR LOCAL DISPATCH (after draft approval and move to backlog/)

---

## Agent Assignment (Human-filled)

**Assigned To**: Qwen local via Copilot (primary)  
**Why This Agent**: Test failure investigation requires grep, log analysis, test execution understanding, and repository-specific test framework knowledge  
**Local attempts before cloud**: N/A — first attempt, local only  
**Supervision Level**: standard

---

## Prerequisites — READ FIRST (Sequential Order)

1. **Workflow**: `/path/to/agent-tasks/README.md` (EXECUTOR Role section)
2. **Project Guide**: `/path/to/agent-tasks/projects/library_directory/README.md`
3. **Session Guidance**: `/path/to/agent-tasks/projects/library_directory/SESSION_GUIDANCE.md` (if exists)
4. **This Task File**: Everything below

---

## Background & Context

### What Happened

After merging `develop` into `main` with infrastructure updates (Ruby 3.3.14 upgrade, gem dependency fixes, Gemfile.lock updates), CircleCI runs now show **~20 RSpec failures** in Selenium/Capybara controller acceptance tests.

**Error Pattern**:
```
Selenium::WebDriver::Error::InvalidArgumentError: invalid argument: * is not a valid URL
  (Session info: chrome=158.0.8127.36)
```

The error occurs during Capybara session reset between tests (in `capybara/rspec.rb:20`), **not** during the actual test execution.

### Failing Test Examples

- `Admin::Employees accepts nested attributes for websites`
- `Admin::Employees fails creating a new employee because of no wvu username`
- Multiple other admin/controller tests following a similar pattern

### Root Cause Hypothesis

The failures are likely one of:

1. **Pre-existing test fixture issue** — Tests have invalid URL data (e.g., website fixtures with `*` as a placeholder) that now fail stricter Selenium validation
2. **Selenium version change** — The merge may have updated Selenium WebDriver version, introducing stricter URL validation
3. **Chrome version incompatibility** — CircleCI image upgrade to `cimg/ruby:3.3.14-browsers` pulls a newer Chrome, which Selenium version doesn't handle properly
4. **Bundler/gem dependency cascade** — The Gemfile changes inadvertently broke the Capybara/Selenium interaction layer

### Known Facts

- Tests pass during local development (presumed, not verified in this session)
- CircleCI image updated from `cimg/ruby:3.3.5-browsers` to `cimg/ruby:3.3.14-browsers`
- Selenium WebDriver version: 4.54.0 (from CircleCI error trace)
- Chrome version in CircleCI: 158.0.8127.36
- Capybara version: 3.40.0 (from CircleCI error trace)
- Build log file: `/Users/tam0013/Documents/git/library_directory/build_630_step_112_container_0.txt`

---

## Acceptance Criteria

**Investigation Phase** (all must be completed):

- [ ] Root cause identified (fixture issue, version incompatibility, Chrome/Selenium mismatch, or other)
- [ ] Repro steps documented (how to reproduce locally or in CircleCI)
- [ ] Evidence collected (gem versions, Chrome version, test fixture contents, error logs analyzed)
- [ ] Synthesis report filed with findings and recommendation (fix vs. skip vs. downgrade decision)

**Resolution Phase** (depends on root cause):

- If fixture issue: [ ] Website/URL test fixtures corrected to use valid placeholder URLs
- If version incompatibility: [ ] Gem versions pinned or compatibility wrapper added
- If Selenium/Chrome mismatch: [ ] CircleCI config updated to use compatible versions OR Capybara configuration adjusted
- [ ] RSpec suite re-runs in CircleCI with <5 failures (expected known failures, not regressions)
- [ ] All changes committed and evidence of passing tests documented

---

## Implementation Steps

### Phase 1: Investigation & Evidence Collection

1. **Clone/Update Repository**
   - Ensure you have latest `library_directory` repository at `/Users/tam0013/Documents/git/library_directory`
   - Verify on `main` branch after the merge (commit `9012028` or later)

2. **Analyze Failed Tests**
   - Examine the full CircleCI build log: `build_630_step_112_container_0.txt`
   - Identify all unique failure patterns (not just the first 3)
   - Extract stack traces showing where failure originates (app code vs. test framework)

3. **Inspect Test Fixtures & Code**
   - Locate website/URL test fixtures in `spec/factories/` or `spec/support/`
   - Search for placeholder URLs or invalid data like `*`, `http://*, "example.com/*"`, etc.
   - Find the failing test file: `spec/features/admin/employees_spec.rb` (or similar)
   - Review the test setup and what data it creates

4. **Check Gem Versions & Dependencies**
   - Compare `Gemfile` and `Gemfile.lock` before/after merge
   - Specifically check: selenium-webdriver, capybara, rake, bundler versions
   - Use `git show develop:Gemfile` vs. `git show main:Gemfile` to diff
   - Run `bundle list | grep -E 'selenium|capybara|rack'` locally to see current versions

5. **CircleCI Config Analysis**
   - Review `.circleci/config.yml` for the Docker image, environment variables, and test command
   - Verify Chrome version matches Selenium WebDriver version compatibility matrix
   - Check for any recent changes to test environment setup

6. **Local Reproduction Attempt**
   - Run RSpec locally: `bundle exec rspec spec/features/admin/employees_spec.rb --seed 6690`
   - Note: Use seed from CircleCI log to match failure order
   - Document success/failure — if tests pass locally, it's environment-specific

### Phase 2: Diagnosis & Recommendation

7. **Synthesize Findings**
   - File synthesis report with:
     - Root cause identified
     - Evidence supporting the diagnosis
     - Reproduction steps
     - Recommended fix(es) with pros/cons
     - Risk assessment (is the fix safe? will it break anything else?)

8. **Determine Fix Strategy**
   - **If fixture issue**: Update test factories to use valid URLs; example: `website_url: "https://example.com/#{@employee.id}"` instead of `*`
   - **If Capybara/Selenium mismatch**: Pin versions in Gemfile or add compatibility wrapper
   - **If Chrome/Selenium incompatibility**: Downgrade Chrome in CircleCI config or pin Selenium to compatible version
   - **If Bundler-induced**: Identify which gem dependency chain broke the interaction; revert or fix

---

## Architecture Gotchas & Constraints

1. **Capybara Session Reset Timing**
   - The error occurs in `capybara/rspec.rb` during teardown, not during test execution
   - This suggests Capybara is trying to navigate to or validate a URL during cleanup
   - Fix might be in RSpec configuration or test fixture data, not test code

2. **CircleCI Docker Image Versioning**
   - `cimg/ruby:3.3.14-browsers` is a moving target — it may include different Chrome/Chromium versions between pulls
   - Consider pinning to a specific digest if reproducibility is critical
   - Verify Chrome version is compatible with Selenium WebDriver 4.54.0

3. **Gem Locking Behavior**
   - Bundler 4.1.1 (from CircleCI) may resolve gems differently than local version
   - Gemfile.lock should freeze versions; verify lock file is up-to-date after the merge

4. **Test Framework Interaction**
   - RSpec, Capybara, Selenium, and ChromeDriver are tightly coupled
   - A version mismatch in any one breaks the whole test run
   - Do not update one without verifying the others remain compatible

---

## Success Criteria (Verification)

- [ ] Root cause documented and confirmed
- [ ] At least one test passes in CircleCI after fix attempt
- [ ] No new test failures introduced (regression safety)
- [ ] Synthesis report filed with evidence (screenshots, gem versions, stack traces)
- [ ] Recommendation documented (action on backlog, bug in test framework, infrastructure decision, etc.)

---

## Notes for Executor

- **Build Log**: The CircleCI build output is provided at `/Users/tam0013/Documents/git/library_directory/build_630_step_112_container_0.txt`. Start by reading the full log and extracting all unique failure messages.
- **Test Seed**: CircleCI uses `--seed 6690` for randomization. Use this when running locally to match the failure order.
- **Avoid Scope Creep**: This task is **investigation first**, fix second. If the fix is complex (e.g., multi-step gem downgrade with testing), file a follow-up task instead of doing it inline.
- **Report to Humans**: If you determine this is a pre-existing failure (unrelated to the merge), state this clearly in the synthesis report with evidence.

---

## Related Files & References

- **CircleCI Config**: `.circleci/config.yml` (Ruby image, test environment)
- **Test Helper**: `spec/spec_helper.rb` (RSpec configuration, SimpleCov setup)
- **Failed Build Log**: `/Users/tam0013/Documents/git/library_directory/build_630_step_112_container_0.txt`
- **Merge Commits**: 
  - `e3b4e2e` (Merge develop into main)
  - `9012028` (Add require: false to simplecov-console)
- **Gemfile Changes**: `git diff e3b4e2e^..9012028 -- Gemfile Gemfile.lock`

---

## Progress / Resume

**None yet — task is in draft status.**

If this task is dispatched and later resumed, update this section with:
- Current investigation phase
- Findings so far
- Next step to continue from

---

## Synthesis Report Location (after Step 0)

After moving to `active/` and updating YAML, file synthesis reports at:

```
<agent-tasks>/projects/library_directory/summaries/2026-12-03-bug-fix-RSPEC-FAILURES-INVESTIGATION.md
```

Include:
- Step 0 Git verification output
- Investigation findings (gem versions, test fixture contents, error analysis)
- Root cause hypothesis and evidence
- Recommended fix(es)
- Risk assessment
- Blockers (if any)
