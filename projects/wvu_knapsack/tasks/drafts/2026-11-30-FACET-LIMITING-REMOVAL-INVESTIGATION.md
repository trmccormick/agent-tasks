---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: OTHER
mvp_alignment: SPEC_HEALTH
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

```
You are **Implementation Agent**.

Project: WVU Knapsack
Task: <agent-tasks>/projects/wvu_knapsack/tasks/backlog/2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/wvu_knapsack/tasks/backlog/2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md
       git ls-files --error-unmatch projects/wvu_knapsack/tasks/backlog/2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md
     If the source is not tracked, stage the source first:
       git add projects/wvu_knapsack/tasks/backlog/2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/wvu_knapsack/tasks/backlog/2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md \
              projects/wvu_knapsack/tasks/active/2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md

  3. Verify the move and unique task path:
       git status --short
       git ls-files --error-unmatch projects/wvu_knapsack/tasks/active/2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md
       find projects/wvu_knapsack/tasks -name '2026-11-30-FACET-LIMITING-REMOVAL-INVESTIGATION.md'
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

# TASK: Investigate facet limiting removal impact — git history diff and local A/B comparison

**Status**: DRAFT  
**Priority**: MEDIUM  
**Type**: architecture  
**Created**: 2026-11-30  
**Last Updated**: 2026-11-30  

---

## Problem

During the 7.2.0 upgrade work, facet limiting workaround code was removed from the knapsack. This removal may be causing issues on hykudev that need investigation:

- The facet limiting workaround code was added in Oct 30 commits (f49e39b, 399d4d8, fb6b56a)
- It included: `config/wvu_facet_defaults.yml` (15 lines), facet limit application logic, and a `.zero?` → `== 0` fix for boolean facet fields
- The code was later removed as part of a refactor to remove facet limiting workarounds
- Need to verify if this removal is causing search/display issues on hykudev

**Important**: This task is READ-ONLY investigation. It does NOT implement any fixes, edit tracked application files, commit, or push. A disposable worktree/clone may be used only for an isolated, uncommitted experiment. If the investigation determines that facet limiting code needs to be restored, that would be a separate implementation task.

---



## Dispatch note

The canonical startup and lifecycle contract is provided immediately after the YAML frontmatter above. Task-specific work instructions begin below.

## Investigation Steps

### Step 1 — Git History Diff (Read-Only)

Identify exactly what facet limiting code was added and removed:

```bash
cd /Users/tam0013/Documents/git/wvu_knapsack

# Find the exact commits that added facet limiting code (Oct 30)
git log --oneline --all | grep -i 'facet.*limit\|FACET.*LIMIT\|wvu_facet' | head -20

# Show what was added in the Oct 30 commits
git show --format=fuller --find-renames f49e39b
git show --format=fuller --find-renames 399d4d8
git show --format=fuller --find-renames fb6b56a
# Inspect the actual patch, not only file statistics.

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
OLD_SHA=$(git ls-tree main hyrax-webapp | awk '{print $3}')
git -C hyrax-webapp show ${OLD_SHA}:app/controllers/catalog_controller.rb | grep -A5 'add_facet_field'

# On origin/main (which has newer infrastructure)
UPGRADE_SHA=$(git ls-tree hyku-7.2.4-upgrade hyrax-webapp | awk '{print $3}')
git -C hyrax-webapp show ${UPGRADE_SHA}:app/controllers/catalog_controller.rb | grep -A5 'add_facet_field'

# Check Blacklight version in Gemfile.lock for both
Do not assume Gemfile.lock is tracked: SESSION_GUIDANCE identifies it as a generated runtime artifact. Determine Blacklight versions from the actual resolved bundle/runtime or tracked dependency declarations for each exact submodule SHA.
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
Do not switch the shared checkout or edit tracked files. If an A/B test is justified, use a disposable Git worktree or isolated clone at the exact submodule/repository SHAs. The test must be reproducible and must not commit or push changes. If safely isolating the experiment is not possible, document A/B as not run.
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

## Investigation constraints

- The currently documented architecture in SESSION_GUIDANCE.md says M3 dynamically adds/removes facets, static `to_prepare` hooks may execute too early, and Solr `facet.limit` alone does not create a More link: Solr must receive `limit+1`. The current solution intercepts the Solr request at request time. Treat this as a verified project constraint to investigate against, not a reason to assume the old workaround should return.
- Compare exact parent-repository commits and their recorded submodule gitlink SHAs. Do not assume `origin/main` is the v7.2.4 upgrade branch; use `hyku-7.2.4-upgrade` only after Task 1 creates and verifies it.
- For any A/B experiment, define the indexed-data precondition, exact facet names, configured limit, expected visible count, whether a More link appears, and boolean-facet behavior. Verify the Solr request itself to establish whether `limit+1` was sent. If the test collection is empty or mismatched, mark the result INCONCLUSIVE.
- Keep the experiment read-only with respect to the shared checkout. No checkout of a temporary branch and no manual patching in the shared worktree.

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

## Synthesis Report Template

Save `summaries/2026-11-30-FACET-LIMITING-INVESTIGATION.md` before work. Record Step 0 outputs; exact add/remove commit hashes and full patches; affected paths; exact parent and submodule SHAs for 7.1.3 and 7.2.4; current M3 facet registration path; Solr request parameters including the `limit+1` behavior; the test fixture/data preconditions; A/B procedure and results or why not run; and a conclusion classified YES / NO / INCONCLUSIVE with evidence. No code changes or commits are permitted.

## Suggested Review Agent

**Claude** — Strong on architecture review, can read GitHub repos directly to verify Blacklight/Hyrax facet handling changes between versions.
