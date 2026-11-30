---
status: draft
resume: false
priority: MEDIUM
type: investigation
system_domain: OTHER
mvp_alignment: SPEC_HEALTH
local_worker_safe: true
---

## 🟡 DRAFT STATUS NOTE (for tasks in tasks/drafts/)

**This task is in draft status and awaiting review approval. It has NOT yet been approved for backlog.**

**Current State**: In `tasks/drafts/` committed to git  
**Next Step**: Review agent assessment → Human approval → Move to `tasks/backlog/` by human  
**Do NOT dispatch to implementation agents** until this task is in `tasks/backlog/` with `status: backlog`

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

## 🟡 DRAFT REVIEW CHECKLIST (Human — before approving move from drafts/ to backlog/)

After review agent has returned assessment:

- [ ] Acceptance Criteria are clear and measurable (no ambiguity)
- [ ] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [ ] Dependencies listed and verified against status.md (all prerequisites exist)
- [ ] No contradictions in the task specification
- [ ] Architecture aligns with current codebase patterns (review agent verified)
- [ ] Review agent disposition is GO (not REVISE or STOP)

**Once ALL boxes checked:** Approve by moving task from `tasks/drafts/` to `tasks/backlog/[SUBFOLDER]/` and changing `status: draft → status: backlog`.

---

## 🔴 CRITICAL: Task Readiness Checklist (Human — before dispatching to implementation)

- [ ] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [ ] All Step 0-N instructions are clear and actionable (not vague)
- [ ] Synthesis report template is provided (copy/paste ready, not as example)
- [ ] No placeholder text remains in Implementation Steps
- [ ] All file paths are verified to exist
- [ ] Architecture Gotchas are specific (not generic)
- [ ] Acceptance Criteria are measurable
- [ ] Dependencies and Blocked/Blocks relationships are clear

**Task is NOT READY until all checkboxes are completed.**

---

# TASK: Investigate facet limiting removal impact — git history diff and local A/B comparison

**Status**: DRAFT  
**Priority**: MEDIUM  
**Type**: investigation  
**Created**: 2026-11-30  
**Last Updated**: 2026-11-30  

---

## Problem

During the 7.2.0 upgrade work, facet limiting workaround code was removed from the knapsack. This removal may be causing issues on hykudev that need investigation:

- The facet limiting workaround code was added in Oct 30 commits (f49e39b, 399d4d8, fb6b56a)
- It included: `config/wvu_facet_defaults.yml` (15 lines), facet limit application logic, and a `.zero?` → `== 0` fix for boolean facet fields
- The code was later removed as part of a refactor to remove facet limiting workarounds
- Need to verify if this removal is causing search/display issues on hykudev

**Important**: This task is READ-ONLY investigation. It does NOT implement any fixes. If the investigation determines that facet limiting code needs to be restored, that would be a separate implementation task.

---

## DRAFT REVIEW CHECKLIST — PLANNER SELF-CHECK

- [x] YAML fields complete: `system_domain: OTHER`, `mvp_alignment: SPEC_HEALTH` (single values, not menus)
- [x] DRAFT STATUS NOTE present with clear next steps
- [x] Agent Dispatch Interface block complete (Step 0–N, lifecycle, READ FIRST, synthesis template)
- [x] Task Readiness Checklist present for human review
- [x] Scope is bounded: git history diff + local A/B comparison only (no implementation)
- [x] Dependencies correctly list relationship to active search-results task
- [x] Acceptance Criteria are measurable with named files and commands

---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

```
You are **Investigation Agent**.

Project: WVU Knapsack
Task: <agent-tasks>/projects/wvu_knapsack/tasks/backlog/[SUBFOLDER]/2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/wvu_knapsack/tasks/backlog/[SUBFOLDER]/2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md
       git ls-files --error-unmatch projects/wvu_knapsack/tasks/backlog/[SUBFOLDER]/2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md
     If the source is not tracked, stage the source first:
       git add projects/wvu_knapsack/tasks/backlog/[SUBFOLDER]/2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md

  2. Move the task:
       git mv projects/wvu_knapsack/tasks/backlog/[SUBFOLDER]/2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md \
              projects/wvu_knapsack/tasks/active/2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/wvu_knapsack/tasks/active/2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md
       test ! -e projects/wvu_knapsack/tasks/backlog/[SUBFOLDER]/2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md && test -f projects/wvu_knapsack/tasks/active/2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record all Step 0 outputs in your synthesis report before proceeding.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/wvu_knapsack/README.md
  3. <agent-tasks>/projects/wvu_knapsack/SESSION_GUIDANCE.md
  4. The task file (this file)

CRITICAL: Save synthesis report as MD file to summaries folder BEFORE starting investigation.
  Summaries path: <agent-tasks>/projects/wvu_knapsack/summaries/
  Filename pattern: 2026-11-30-FACET-LIMITING-INVESTIGATION.md
  Update the report: after Step 0, after git history diff, after local A/B comparison.

Closeout: follow projects/wvu_knapsack/SESSION_CLOSEOUT.md only.
```

---

## Investigation Steps

### Step 1 — Git History Diff (Read-Only)

Identify exactly what facet limiting code was added and removed:

```bash
cd /Users/tam0013/Documents/git/wvu_knapsack

# Find the exact commits that added facet limiting code (Oct 30)
git log --oneline --all | grep -i 'facet.*limit\|FACET.*LIMIT\|wvu_facet' | head -20

# Show what was added in the Oct 30 commits
git show f49e39b --stat
git show 399d4d8 --stat
git show fb6b56a --stat

# Find the commit(s) that removed facet limiting code
# Search for removals of wvu_facet_defaults or facet limit logic
git log --all -p -- '**/wvu_facet*' | head -100
git log --all -p -- '**/*facet*limit*' | head -100

# Record the exact files that were added and removed
```

### Step 2 — Compare Facet Configuration Between Versions

Compare facet configuration in catalog_controller.rb between 7.1.3 and 7.2.4:

```bash
# On main (7.1.3) - check what facets are configured
git show main:hyrax-webapp/app/controllers/catalog_controller.rb | grep -A5 'add_facet_field'

# On origin/main (which has newer infrastructure)
git show origin/main:hyrax-webapp/app/controllers/catalog_controller.rb | grep -A5 'add_facet_field'

# Check Blacklight version in Gemfile.lock for both
git show main:hyrax-webapp/Gemfile.lock | grep blacklight
git show origin/main:hyrax-webapp/Gemfile.lock | grep blacklight
```

### Step 3 — Local A/B Comparison (If Stack Car Is Running)

Test facet behavior on local Stack Car with and without the workaround code:

```bash
# Baseline: current state (without facet limiting workaround)
docker exec web bash -c "unset DATABASE_URL && RAILS_ENV=production rails runner \"puts Blacklight::Config.new.facet_fields.keys.join(', ')\""

# Test a specific query with facets
# Expected: facets load, result count is non-zero
# Record any errors or missing facets

# If the investigation determines facet limiting code should be restored:
# Create a temporary branch to test restoration (DO NOT commit)
git checkout -b temp-facet-test main
# [Apply facet limiting code changes here for testing]
# Test again and compare results
```

### Step 4 — Document Findings

Save synthesis report with:
- Exact commits that added/removed facet limiting code
- List of files affected by the removal
- Comparison of facet configuration between 7.1.3 and current origin/main
- Local A/B comparison results (if Stack Car test was possible)
- Determination: Is facet limiting removal causing issues? If yes, which specific facets are affected?
- Recommendation: Restore workaround code, or is upstream handling this differently now?

---

## Acceptance Criteria

- [ ] Git history diff identifies exact commits that added and removed facet limiting code (with commit hashes)
- [ ] List of all files affected by the facet limiting removal is documented
- [ ] Facet configuration comparison between 7.1.3 and origin/main is included (with pasted grep output)
- [ ] Local A/B comparison results are documented (if Stack Car test was possible)
- [ ] Clear determination: Is facet limiting removal causing issues? (YES/NO with evidence)
- [ ] Recommendation provided: Restore workaround code, or upstream handles it differently now?
- [ ] Synthesis report saved to `summaries/2026-11-30-FACET-LIMITING-INVESTIGATION.md` with pasted command output as evidence

---

## Architecture Gotchas

1. **This is READ-ONLY investigation**: Do NOT implement any fixes or restore code permanently. If restoration is recommended, that's a separate implementation task.

2. **Facet history may be incomplete in git log**: The facet limiting code was added in Oct 30 commits (f49e39b, 399d4d8, fb6b56a) per status.md. The removal commit is not clearly named in the divergence between local main and origin/main. Search all branches for the removal.

3. **Hypothesis (not verified)**: The earlier facet limiting workaround was needed because upstream Blacklight/Hyrax mishandled limits in certain versions. This is a hypothesis from previous sessions, not verified fact. The `.zero?` → `== 0` boolean-facet fix is also an unverified detail.

4. **Upstream may now handle facet limiting differently**: Hyku 7.2.x may have changed how Blacklight handles facet limits. Compare the upstream catalog_controller.rb between versions to see if defaults changed.

5. **Decorator pattern for any restored code**: If restoration is recommended, use the decorator/override pattern — prepend modules or copy views with override comments. Never monkey-patch upstream classes inline.

6. **Gems go in bundler.d/**: Any new gem dependencies must go in `bundler.d/`, never edit the top-level Gemfile directly to prevent drift during submodule updates.

7. **Solr collection mismatch as precondition for search testing**: Previous sessions found UUID collection mismatch on hykudev — records indexed to one collection but queries hit another. On local Stack Car, verify Solr has data before concluding "search works." If Solr is empty, the test is inconclusive.

8. **Relationship to active task**: This investigation does NOT overlap with `2026-11-19-HIGH-BUG-HYKU-7.2.0-SEARCH-RESULTS-NOT-DISPLAYING.md`. That task investigates why search results don't display on hykudev (Solr collection mismatch, gem drift). This task investigates whether facet limiting removal is a contributing factor. They are complementary, not overlapping.

---

## Dependencies

- **Depends on**:
  - Local Stack Car running for A/B comparison (optional but recommended)
  - Access to git history (local repo must have all branches)
- **Blocks**: Decision on whether facet limiting code needs to be restored (separate implementation task if needed)
- **Related**: 
  - Active task `2026-11-19-HIGH-BUG-HYKU-7.2.0-SEARCH-RESULTS-NOT-DISPLAYING.md` (search results issue — complementary investigation)
  - Task `2026-11-30-HYKU-724-UPGRADE-BRANCH.md` (upgrade branch — this task can run in parallel)

---

## Suggested Review Agent

**Claude** — Strong on architecture review, can read GitHub repos directly to verify Blacklight/Hyrax facet handling changes between versions.
