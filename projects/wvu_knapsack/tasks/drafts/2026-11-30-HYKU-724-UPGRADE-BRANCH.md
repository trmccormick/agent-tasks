---
status: draft
resume: false
priority: HIGH
type: bug-fix
system_domain: OTHER
mvp_alignment: SPEC_HEALTH
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

```
You are **Implementation Agent**.

Project: WVU Knapsack
Task: <agent-tasks>/projects/wvu_knapsack/tasks/backlog/2026-11-30-HYKU-724-UPGRADE-BRANCH.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/wvu_knapsack/tasks/backlog/2026-11-30-HYKU-724-UPGRADE-BRANCH.md
       git ls-files --error-unmatch projects/wvu_knapsack/tasks/backlog/2026-11-30-HYKU-724-UPGRADE-BRANCH.md
     If the source is not tracked, stage the source first:
       git add projects/wvu_knapsack/tasks/backlog/2026-11-30-HYKU-724-UPGRADE-BRANCH.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/wvu_knapsack/tasks/backlog/2026-11-30-HYKU-724-UPGRADE-BRANCH.md \
              projects/wvu_knapsack/tasks/active/2026-11-30-HYKU-724-UPGRADE-BRANCH.md

  3. Verify the move and unique task path:
       git status --short
       git ls-files --error-unmatch projects/wvu_knapsack/tasks/active/2026-11-30-HYKU-724-UPGRADE-BRANCH.md
       find projects/wvu_knapsack/tasks -name '2026-11-30-HYKU-724-UPGRADE-BRANCH.md'
     Exactly one result must exist at active/.

  4. Change YAML status from backlog to active and verify it.
  5. Record all Step 0 outputs in the synthesis report before proceeding.

If resume: true, read Progress / Resume first, continue at Next step, and set resume: false.

READ FIRST:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/wvu_knapsack/README.md
  3. <agent-tasks>/projects/wvu_knapsack/SESSION_GUIDANCE.md
  4. This task file.

CRITICAL: Save the initial synthesis report in projects/wvu_knapsack/summaries/ before investigation. Update after Step 0, after investigation, and after verification.
Closeout: follow SESSION_CLOSEOUT.md only.
```

## 🟡 DRAFT STATUS NOTE

This file remains a draft in tasks/drafts/. It is not approved for backlog or dispatch. Human review and approval are required before moving it to the flat tasks/backlog/ directory and changing status: draft to status: backlog.

## 🟡 DRAFT REVIEW CHECKLIST

- [ ] Acceptance criteria and evidence requirements are clear.
- [ ] Dependencies and task boundaries are verified.
- [ ] Architecture agrees with SESSION_GUIDANCE.md.
- [ ] Reviewer disposition is GO.
- [ ] Human approves promotion to backlog.

# TASK: Create hyku-7.2.4-upgrade branch from origin/main and update submodule to v7.2.4

**Status**: DRAFT  
**Priority**: HIGH  
**Type**: bug-fix  
**Created**: 2026-11-30  
**Last Updated**: 2026-11-30  

---

## Security mitigation while upgrade is pending

The upstream advisory identifies Hyku releases 5.1.0 through 7.2.3 as affected. If the dev or production instance remains on an affected version while upgrade work is pending, coordinate with Tracy/DevOps to block `POST /admin/users/*/activate` at the reverse proxy as an interim mitigation. Do not change proxy configuration as part of this branch task; record whether the mitigation is already in place and escalate if not. This task does not authorize deployment or production changes.

## Repository and Local Runtime Context

This task operates on the WVU parent repository `wvulibraries/wvu_knapsack`. Its `hyrax-webapp/` directory is a Git submodule sourced from `https://github.com/samvera/hyku.git`; it supplies the Hyku application. The WVU parent repository contains WVU Knapsack customizations, configuration, deployment scripts, and the submodule gitlink.

The WVU `.gitmodules` entry currently declares `branch = 7.1-stable`, but that is not the checked-out version. The exact Hyku revision for a given WVU commit is the gitlink SHA recorded by that parent commit. Record the parent commit, `.gitmodules` URL/branch, gitlink SHA, and runtime footer separately.

`notch8/hyku_knapsack` is a separate Knapsack implementation maintained by Notch8; it is not the Hyku application and is not the `hyrax-webapp` submodule.

Local development runs the WVU Knapsack on Stack Car. Use `up.sc.local.sh` / `down.sc.local.sh` and the `sc` commands in SESSION_GUIDANCE.md. Do not use the VM deployment scripts for local development.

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



## Dispatch note

The canonical startup and lifecycle contract is provided immediately after the YAML frontmatter above. Task-specific work instructions begin below.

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

### Step 2 — Verify pinning mode, then create the upgrade branch

Inspect `.gitmodules`, `git submodule status`, and SESSION_GUIDANCE.md before changing the pointer. Record whether this branch is SHA-pinned or branch-following. Do not change pinning mode. Resolve `v7.2.4^{commit}` to a full SHA and record it. If the target tag cannot be applied without changing the configured mode, stop and ask Tracy; do not silently checkout a tag that contradicts `.gitmodules`.

```bash
# IMPORTANT: Branch from origin/main, NOT stale local main
git checkout -b hyku-7.2.4-upgrade origin/main

# Remove Gemfile.lock in submodule before updating (per SESSION_GUIDANCE.md)
rm -f hyrax-webapp/Gemfile.lock

# Resolve and record the upstream release tag before changing the gitlink
git -C hyrax-webapp fetch --tags
git -C hyrax-webapp rev-parse 'v7.2.4^{commit}'

# SHA-pinned mode: after approval, update the submodule to the reviewed full SHA.
# Branch-following mode: preserve the configured stable branch; do not checkout
# a detached tag or rewrite .gitmodules without explicit approval.
# If the v7.2.4 target conflicts with the configured mode, STOP and ask Tracy.

# Record resulting pointer and verify the submodule working tree
git submodule status hyrax-webapp
git -C hyrax-webapp status --short
```

### Step 3 — Verify Local Stack Car Start

```bash
# Start local stack with Stack Car (NOT production scripts)
sh up.sc.local.sh

# Wait for containers to be ready, then verify:
docker exec web bash -c 'rails version'
docker exec web bash -c 'bundle list | grep hyku'
```

### Step 4 — Import/Verify Representative Data, Then Smoke Test Search and Facets

Allow sufficient time for the collection import and Solr indexing; this is not an instantaneous setup step. Use the representative large collection needed to exercise facet limiting. Do not use a small sample as proof that limiting works: it may not contain enough distinct values to reach the configured limit.

Before testing, record the collection identity, imported record count, indexed record count, and evidence that indexing has completed. If the import/index is incomplete, the test is NOT READY and facet results are INCONCLUSIVE.

```bash
# Run a named query with expected result count
docker exec web bash -c "unset DATABASE_URL && RAILS_ENV=production rails runner \"puts Blacklight::SearchService.new(search_service_factory: -> { Blacklight::SearchService }).search(q: '*:*', rows: 0).total_entries\""

# Verify facets load without errors
# Expected: no NameError, no uninitialized constant errors
```

### Step 5 — Document Local Findings

Save synthesis report with:
- Branch creation commit hash
- New hyrax-webapp submodule commit
- Stack Car build/start result (success/failure with error output)
- Search smoke test result (query used, expected vs actual count)
- Facet-limit behavior and any errors or warnings encountered. Current 7.2.0 demo screenshots show five values plus `more »` for Location, People Represented, and Subject. Clicking a facet value also fails to display records. A separate 2026-11-30 collection-page test shows the `Christine Weiss Daugherty Papers` collection's Works (3) and all three work cards successfully. Treat collection-scoped display as a working control case; compare its request path with initial and facet-filtered global search.

### Step 6 — Controlled hykudev VM Validation (Human / DevOps Only)

This step is required before treating the upgrade as ready for production, but it is not agent-executable. Agents must not access or operate the VM; provide the exact branch, revisions, build instructions, test checklist, and expected observations for Tracy/DevOps.

After local Stack Car validation:
1. Coordinate with Tracy/DevOps to take down the current hykudev deployment.
2. Switch the VM deployment to the newly prepared branch using the documented VM procedure. Record the deployed WVU parent commit and `hyrax-webapp` gitlink SHA.
3. Rebuild and bring up the VM using the established deployment procedure.
4. Allow the required time to import the representative large collection and complete Solr indexing on the VM. Data can be reimported, but the import/indexing duration must be included in the test schedule. Record imported and indexed counts and confirm indexing is complete.
5. Verify application startup, search returning records, and facet limiting on the VM using that large collection. Record evidence and compare with the Stack Car results. Do not treat a small dataset as a valid facet-limit test.
6. If the test requires returning hykudev to its 7.1.3 VM snapshot/baseline, stop and request the infrastructure group to perform that restoration. The development data can be reimported; preserving the current dataset is not a prerequisite for branch testing.
7. Record whether the VM result matches local behavior. A successful Stack Car run alone does not satisfy VM validation.

---

## Acceptance Criteria

- [ ] Branch `hyku-7.2.4-upgrade` exists, branched from `origin/main` (verified by `git merge-base --is-ancestor origin/main hyku-7.2.4-upgrade` exiting 0 and `git rev-list --count hyku-7.2.4-upgrade..origin/main` returning 0)
- [ ] hyrax-webapp points to the reviewed v7.2.4 commit SHA, using the existing `.gitmodules` pinning mode; record the full SHA and verify the parent repo diff contains only the intended gitlink update.
- [ ] Local Stack Car starts without errors (`sh up.sc.local.sh` completes, containers running)
- [ ] Compare the working collection-scoped Works listing (3 visible records in the 2026-11-30 screenshots) against the failing initial global search and facet-filtered global search. Capture each request/endpoint, selected Solr collection/core where applicable, query and filters, document count/returned documents, and rendering outcome. Do not assume the collection view uses the same retrieval path as global search.
- [ ] Before interpreting global search, verify the queried Solr collection is the expected collection and contains indexed records. If empty or mismatched, mark the search test inconclusive. Record initial query and actual result count; click at least one populated facet and record its URL/request, selected filter, Solr document count, and whether result documents render.
- [ ] Import and indexing of the representative large collection are complete before any additional facet-limit validation; record imported/indexed counts. Existing 7.2.0 screenshots already demonstrate populated, five-value limited facets with `more »` for Location, People Represented, and Subject. Do not reopen facet limiting as the presumed cause of the empty main results pane.
- [ ] No NameError or uninitialized constant errors in application logs
- [ ] Human/DevOps VM validation on hykudev is completed and documented after local validation; startup, search records, and facet limiting are checked there. If not yet performed, task remains incomplete for production-readiness purposes.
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
- **Blocks**: Production upgrade to 7.2.4. Controlled hykudev VM validation is required after Stack Car testing and must be performed by Tracy/DevOps, not an agent.
- **Related**: 
  - Active task `2026-11-19-HIGH-BUG-HYKU-7.2.0-SEARCH-RESULTS-NOT-DISPLAYING.md` (search results issue — this task does NOT investigate facet limiting, only verifies search works after upgrade)
  - Task `2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md` (separate investigation task for facet limiting impact)

---

## Synthesis Report Template

Save `summaries/2026-11-30-HYKU-724-UPGRADE-BRANCH.md` before work and update it after preflight, branch/submodule update, and Stack Car validation. Include Step 0 outputs; local/origin divergence; `.gitmodules` pinning mode; full tag and submodule SHAs; parent-repo diff; Stack Car build/log result; Solr collection identity, imported/indexed record counts and indexing completion evidence; query/result count or reason inconclusive; facet limit and More-link observations on the representative large dataset; and each acceptance criterion disposition.

## Suggested Review Agent

**Claude** — Strong on architecture review, can read GitHub repos directly to verify Hyku 7.2.4 changelog and compare with knapsack state.
