---
status: draft
resume: false
priority: HIGH
type: implementation
system_domain: DEPLOYMENT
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

# TASK: Create hyku-7.2.4-upgrade branch from origin/main and update submodule to v7.2.4

**Status**: DRAFT  
**Priority**: HIGH  
**Type**: implementation  
**Created**: 2026-11-30  
**Last Updated**: 2026-11-30  

---

## Problem

Hyku 7.2.4 was released with a **Critical (9.1/10)** security fix: tenant admins can reset passwords of users in other tenants through the Activate button on Manage Users (GHSA-cgm5-xvgr-jq5g). All releases from 5.1.0 to 7.2.3 are affected. Multi-tenant sites should upgrade.

**Current state**:
- `main` branch is pinned to Hyku **7.1.3** (working correctly)
- `origin/main` has 299 commits ahead of local `main` with infrastructure, scripts, and profile updates
- A previous 7.2 branch exists but needs evaluation against the new origin/main state
- hykudev VM needs upgrading to address this vulnerability

## Objective

Create a new branch from `origin/main` (not stale local main) and update the hyrax-webapp submodule to Hyku v7.2.4, then verify it starts correctly on local Stack Car.

---

## DRAFT REVIEW CHECKLIST — PLANNER SELF-CHECK

- [x] YAML fields complete: `system_domain: DEPLOYMENT`, `mvp_alignment: SPEC_HEALTH` (single values, not menus)
- [x] DRAFT STATUS NOTE present with clear next steps
- [x] Agent Dispatch Interface block complete (Step 0–N, lifecycle, READ FIRST, synthesis template)
- [x] Task Readiness Checklist present for human review
- [x] Scope is bounded: branch creation + submodule bump only (no facet investigation)
- [x] Dependencies correctly list the 299-commit divergence and dirty submodule
- [x] Acceptance Criteria are measurable with named commands

---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

```
You are **Implementation Agent**.

Project: WVU Knapsack
Task: <agent-tasks>/projects/wvu_knapsack/tasks/backlog/[SUBFOLDER]/2026-11-30-HYKU-724-UPGRADE-BRANCH.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/wvu_knapsack/tasks/backlog/[SUBFOLDER]/2026-11-30-HYKU-724-UPGRADE-BRANCH.md
       git ls-files --error-unmatch projects/wvu_knapsack/tasks/backlog/[SUBFOLDER]/2026-11-30-HYKU-724-UPGRADE-BRANCH.md
     If the source is not tracked, stage the source first:
       git add projects/wvu_knapsack/tasks/backlog/[SUBFOLDER]/2026-11-30-HYKU-724-UPGRADE-BRANCH.md

  2. Move the task:
       git mv projects/wvu_knapsack/tasks/backlog/[SUBFOLDER]/2026-11-30-HYKU-724-UPGRADE-BRANCH.md \
              projects/wvu_knapsack/tasks/active/2026-11-30-HYKU-724-UPGRADE-BRANCH.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/wvu_knapsack/tasks/active/2026-11-30-HYKU-724-UPGRADE-BRANCH.md
       test ! -e projects/wvu_knapsack/tasks/backlog/[SUBFOLDER]/2026-11-30-HYKU-724-UPGRADE-BRANCH.md && test -f projects/wvu_knapsack/tasks/active/2026-11-30-HYKU-724-UPGRADE-BRANCH.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record all Step 0 outputs in your synthesis report before proceeding.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/wvu_knapsack/README.md
  3. <agent-tasks>/projects/wvu_knapsack/SESSION_GUIDANCE.md
  4. The task file (this file)

CRITICAL: Save synthesis report as MD file to summaries folder BEFORE starting work.
  Summaries path: <agent-tasks>/projects/wvu_knapsack/summaries/
  Filename pattern: 2026-11-30-HYKU-724-UPGRADE-BRANCH.md
  Update the report: after Step 0, after branch creation, before testing.

Closeout: follow projects/wvu_knapsack/SESSION_CLOSEOUT.md only.
```

---

## Investigation Steps

### Step 1 — Preflight (Hard Stop Condition)

Run from `/Users/tam0013/Documents/git/wvu_knapsack`:

```bash
# 1. Fetch latest from origin
git fetch origin

# 2. Record divergence between local main and origin/main
echo "=== DIVERGENCE ==="
git log --oneline HEAD..origin/main | wc -l
git log --oneline origin/main..HEAD | wc -l

# 3. Capture dirty submodule state (DO NOT DISCARD)
echo "=== DIRTY SUBMODULE ==="
git -C hyrax-webapp status
git diff HEAD -- hyrax-webapp

# 4. Record current submodule commit
echo "=== CURRENT SUBMODULE ==="
git submodule status hyrax-webapp

# STOP CONDITION: If the dirty submodule cannot be explained (uncommitted changes with no clear source), stop and ask Tracy before proceeding.
```

### Step 2 — Create Upgrade Branch from origin/main

```bash
# IMPORTANT: Branch from origin/main, NOT stale local main
git checkout -b hyku-7.2.4-upgrade origin/main

# Remove Gemfile.lock in submodule before updating (per SESSION_GUIDANCE.md)
rm -f hyrax-webapp/Gemfile.lock

# Update submodule to v7.2.4 tag
git submodule update --init --recursive hyrax-webapp
cd hyrax-webapp && git checkout v7.2.4 && cd ..

# Record the new submodule commit
git submodule status hyrax-webapp
```

### Step 3 — Verify Local Stack Car Start

```bash
# Start local stack with Stack Car (NOT production scripts)
sh up.sc.local.sh

# Wait for containers to be ready, then verify:
docker exec web bash -c 'rails version'
docker exec web bash -c 'bundle list | grep hyku'
```

### Step 4 — Smoke Test Search and Facets

```bash
# Run a named query with expected result count
docker exec web bash -c "unset DATABASE_URL && RAILS_ENV=production rails runner \"puts Blacklight::SearchService.new(search_service_factory: -> { Blacklight::SearchService }).search(q: '*:*', rows: 0).total_entries\""

# Verify facets load without errors
# Expected: no NameError, no uninitialized constant errors
```

### Step 5 — Document Findings

Save synthesis report with:
- Branch creation commit hash
- New hyrax-webapp submodule commit
- Stack Car start result (success/failure with error output)
- Search smoke test result (query used, expected vs actual count)
- Any errors or warnings encountered

---

## Acceptance Criteria

- [ ] Branch `hyku-7.2.4-upgrade` exists, branched from `origin/main` (verified via `git log --oneline origin/main..hyku-7.2.4-upgrade | wc -l` showing 0 commits behind)
- [ ] hyrax-webapp submodule points to Hyku v7.2.4 tag (verified via `git submodule status hyrax-webapp` showing `v7.2.4`)
- [ ] Local Stack Car starts without errors (`sh up.sc.local.sh` completes, containers running)
- [ ] Search returns non-zero result count on a named query (`q: '*:*'`)
- [ ] No NameError or uninitialized constant errors in application logs
- [ ] Synthesis report saved to `summaries/2026-11-30-HYKU-724-UPGRADE-BRANCH.md` with pasted command output as evidence

---

## Architecture Gotchas

1. **Branch from origin/main, NOT stale local main**: Local main (043c988) is 299 commits behind origin/main (6aaae52). Branching from stale local main would miss new infrastructure, scripts, and profile changes that landed on origin/main. The upgrade branch must include:
   - New deployment scripts (`scripts/setup.sh`, `scripts/cleanup-dev.sh`, `scripts/cleanup-prod.sh`)
   - Updated docker-compose files with Solr stage
   - M3 profile updates (controlled vocabularies, flexible classes)
   - GitHub Actions build pipeline for arm64/amd64

2. **Submodule pointer bump only**: When updating hyrax-webapp, ONLY change the submodule pointer (`git submodule update`). Do NOT modify any files inside hyrax-webapp directly — it's a git submodule and changes will be lost on update. Per SESSION_GUIDANCE.md: "The entire submodule directory is pulled from upstream and can be discarded at will."

3. **Gemfile.lock removal**: Always remove `hyrax-webapp/Gemfile.lock` before switching branches or updating submodules. It gets regenerated during Docker build/bundle install. Without this, git checkout will fail with "Your local changes would be overwritten" error.

4. **Decorator pattern for any restored code**: If facet limiting code needs to be restored later, use the decorator/override pattern — prepend modules or copy views with override comments. Never monkey-patch upstream classes inline.

5. **Gems go in bundler.d/**: Any new gem dependencies must go in `bundler.d/`, never edit the top-level Gemfile directly to prevent drift during submodule updates.

6. **Gem version drift is a known blocker**: Earlier sessions found that without committed Gemfile.lock, builds resolve incompatible gem versions (e.g., blacklight_advanced_search 8.x vs 7.x). Ensure Gemfile.lock is committed after any gem changes.

7. **Solr collection mismatch as precondition for search testing**: Previous sessions found UUID collection mismatch on hykudev — records indexed to one collection but queries hit another. On local Stack Car, verify Solr has data before concluding "search works." If Solr is empty, the test is inconclusive.

8. **Hypothesis (not verified)**: The earlier facet limiting workaround was needed because upstream Blacklight/Hyrax mishandled limits in certain versions. This is a hypothesis from previous sessions, not verified fact. The `.zero?` → `== 0` boolean-facet fix is also an unverified detail.

---

## Dependencies

- **Depends on**:
  - Resolution of dirty hyrax-webapp submodule state (must be explained or stashed)
  - Fetch from origin/main to get latest infrastructure changes
  - Human authorization for commit and push after reviewer GO
- **Blocks**: Production upgrade to 7.2.4 on hykudev VM
- **Related**: 
  - Active task `2026-11-19-HIGH-BUG-HYKU-7.2.0-SEARCH-RESULTS-NOT-DISPLAYING.md` (search results issue — this task does NOT investigate facet limiting, only verifies search works after upgrade)
  - Task `2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md` (separate investigation task for facet limiting impact)

---

## Suggested Review Agent

**Claude** — Strong on architecture review, can read GitHub repos directly to verify Hyku 7.2.4 changelog and compare with knapsack state.
