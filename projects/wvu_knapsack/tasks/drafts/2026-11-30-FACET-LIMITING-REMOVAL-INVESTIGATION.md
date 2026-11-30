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

## Repository and Local Runtime Context

This task operates on the WVU parent repository `wvulibraries/wvu_knapsack`. Its `hyrax-webapp/` directory is a Git submodule sourced from `https://github.com/samvera/hyku.git`; it supplies the Hyku application. The WVU parent repository contains WVU Knapsack customizations, configuration, deployment scripts, and the submodule gitlink.

The WVU `.gitmodules` entry currently declares `branch = 7.1-stable`, but that is not the checked-out version. The exact Hyku revision for a given WVU commit is the gitlink SHA recorded by that parent commit. Record the parent commit, `.gitmodules` URL/branch, gitlink SHA, and runtime footer separately.

`notch8/hyku_knapsack` is a separate Knapsack implementation maintained by Notch8; it is not the Hyku application and is not the `hyrax-webapp` submodule.

Local development runs the WVU Knapsack on Stack Car. Use `up.sc.local.sh` / `down.sc.local.sh` and the `sc` commands in SESSION_GUIDANCE.md. Do not use the VM deployment scripts for local development.

## Problem

The investigation must establish the replacement history and integration of facet limiting across the WVU Knapsack and its Hyku submodule. The known sequence is: WVU-specific facet-limiting code was used on 7.1.3, then removed from the WVU customization layer for 7.2.0 because equivalent functionality had been incorporated upstream. Verify this sequence against exact commits and the upstream PR; do not describe 7.2.0 as having lost facet limiting.

**Known behavior reported by Tracy:**
- **7.1.3 production baseline** at `digitalhistory.lib.wvu.edu`: catalog homepage loads; search results show records; facet navigation is populated. Location and People Represented facets show five initial values with a `More »` link and result counts. This version uses WVU's own/custom facet-limiting implementation.
- **7.2.0 demo environment** at `demo-hykudev.lib.wvu.edu`: runtime footer identifies Hyku v7.2.0 with Hyrax v5.3.0. The application boots; the search-results view loads; facets are populated and facet limiting is present; however, the main result-document area is empty. Screenshots supplied 2026-11-30 show five visible values plus `more »` for Location, People Represented, and Subject, with substantial facet counts (e.g. Subject Folk music 891; Location Morgantown 382). This confirms that facet data and the upstream five-value/More-link behavior are working in the observed view despite the empty main pane. Tracy clarifies that the WVU-specific facet-limiting code used on 7.1.3 was removed for 7.2.0 because equivalent functionality had been incorporated upstream.
- **7.2.1 tested revision**: the separate Samvera facet-limiting pull request may not have been included in the exact revision tested. Verify the PR merge commit and the precise `hyrax-webapp` gitlink used in that test; do not infer inclusion or absence from the version label alone.
- The 7.1.3 and 7.2.0 observations are separate environment/version evidence. The 2026-11-30 screenshots demonstrate working facet limiting in the 7.2.0 view. Clicking a facet value also fails to display records. However, a separate collection-page test shows `Christine Weiss Daugherty Papers` with Works (3) and all three work cards rendered with thumbnails and metadata. Thus collection-scoped work display succeeds while initial and facet-filtered global result views fail. Do not treat facet limiting as the presumed cause; compare the collection-scoped retrieval path with the global search query/filter path. This is not yet proof of whether the fault is in Solr query selection, indexing, or result rendering.

The investigation must trace: (a) WVU parent-repository history and gitlink changes, (b) the exact `hyrax-webapp` Hyku commits used for each tested version, and (c) the relevant Samvera pull request/merge history. The current WVU parent repository's `.gitmodules` points to `samvera/hyku.git` and declares `branch = 7.1-stable`; verify the historical `.gitmodules` and gitlink separately for each tested parent commit. Determine when the upstream replacement was introduced and merged, which source repository/commit supplied it, whether the upstream implementation was present in the exact 7.2.0 and tested 7.2.1 revisions, and whether any local WVU facet code remained or was fully removed. Separately assess whether any facet behavior is causally related to missing search-result documents.

**Important**: This task is READ-ONLY investigation. It does NOT implement any fixes, edit tracked application files, commit, or push. A disposable worktree/clone may be used only for an isolated, uncommitted experiment. If the investigation determines that facet limiting code needs to be restored or changed, that would be a separate implementation task.

---



## Dispatch note

The canonical startup and lifecycle contract is provided immediately after the YAML frontmatter above. Task-specific work instructions begin below.

## Investigation Steps

### Step 1 — Git History Diff (Read-Only)

Identify exactly what WVU-specific facet-limiting code was added and removed, and identify the upstream implementation that replaced it:

```bash
cd /Users/tam0013/Documents/git/wvu_knapsack

# Find the exact commits that added facet limiting code (Oct 30)
git log --oneline --all | grep -i 'facet.*limit\|FACET.*LIMIT\|wvu_facet' | head -20

# Show what was added in the Oct 30 commits
git show --format=fuller --find-renames f49e39b
git show --format=fuller --find-renames 399d4d8
git show --format=fuller --find-renames fb6b56a
# Inspect the actual patch, not only file statistics.

# Find the commit(s) that removed the WVU-specific customization for the 7.2.0 upgrade
# Search for removals of wvu_facet_defaults or facet limit logic

# Separately identify the Samvera Hyku/Hyrax PR and merge commit that supplied
# equivalent upstream behavior. Verify whether the exact 7.2.0 and tested 7.2.1
# submodule gitlink SHAs contain that merge commit.
git log --all -p -- '**/wvu_facet*' | head -100
git log --all -p -- '**/*facet*limit*' | head -100

# Record the exact files that were added and removed
```

### Step 2 — Compare Facet Configuration Between Versions

Compare facet configuration and facet-limiting implementation across the exact source revisions used for 7.1.3, the tested 7.2.0 environment, the tested 7.2.1 revision (if available), and the Task 1 7.2.4 candidate. Start by recording each WVU parent commit and its `hyrax-webapp` gitlink SHA. Do not equate `origin/main` with a 7.2.4 Hyku source revision:

```bash
# On the verified WVU 7.1.3 baseline parent commit (replace BASELINE_PARENT with verified SHA)
OLD_SHA=$(git ls-tree BASELINE_PARENT hyrax-webapp | awk '{print $3}')
git -C hyrax-webapp show ${OLD_SHA}:app/controllers/catalog_controller.rb | grep -A5 'add_facet_field'

# On Task 1's verified upgrade branch after it exists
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
- Exact commits that added/removed the WVU-specific facet-limiting code
- Exact upstream Samvera PR, merge commit, and source repository that supplied the replacement
- Evidence that the upstream replacement is present in the exact 7.2.0 gitlink and whether it is present in the tested 7.2.1 gitlink
- List of files affected by the WVU customization removal
- Comparison of facet-limiting implementation across the exact 7.1.3, tested 7.2.0, tested 7.2.1 (if available), and 7.2.4 candidate source revisions
- Local A/B comparison results (if Stack Car test was possible)
- Determination: Is facet limiting removal causing issues? If yes, which specific facets are affected?
- Recommendation: Confirm whether the upstream implementation fully replaces the WVU customization in each tested revision; do not recommend restoring the old workaround unless evidence demonstrates a specific regression or missing upstream behavior.

---

## Investigation constraints

- The currently documented architecture in SESSION_GUIDANCE.md says M3 dynamically adds/removes facets, static `to_prepare` hooks may execute too early, and Solr `facet.limit` alone does not create a More link: Solr must receive `limit+1`. The current solution intercepts the Solr request at request time. Treat this as a verified project constraint to investigate against, not a reason to assume the old workaround should return.
- Compare exact parent-repository commits and their recorded submodule gitlink SHAs. Do not assume `origin/main` is the v7.2.4 upgrade branch; use `hyku-7.2.4-upgrade` only after Task 1 creates and verifies it.
- For any A/B experiment, use a representative large collection. Importing records and completing Solr indexing can take substantial time, so schedule that time explicitly and do not start facet conclusions until indexing is complete. A small sample may not contain enough distinct values to exercise the limit and More link; it is insufficient evidence. Record imported and indexed record counts, indexing completion, exact facet names, configured limit, expected visible count, whether a More link appears, and boolean-facet behavior. Verify the Solr request itself to establish whether `limit+1` was sent. If the collection is empty, small, still indexing, or mismatched, mark facet-limit results INCONCLUSIVE.
- Keep the experiment read-only with respect to the shared checkout. No checkout of a temporary branch and no manual patching in the shared worktree.

## Acceptance Criteria

- [ ] Git history diff identifies exact commits that added and removed facet limiting code (with commit hashes)
- [ ] List of all files affected by the facet limiting removal is documented
- [ ] Facet-limiting implementation comparison uses exact WVU parent commits and Hyku gitlink SHAs for 7.1.3, tested 7.2.0, tested 7.2.1 (if available), and the 7.2.4 candidate (with pasted evidence)
- [ ] Local A/B comparison results are documented (if Stack Car test was possible)
- [ ] Existing 7.2.0 screenshot evidence is recorded as showing five values plus `more »` for Location, People Represented, and Subject, while collection-scoped Works (3) displays three work cards. Any further A/B facet test uses a representative large collection after import/indexing; small or incomplete datasets are INCONCLUSIVE.
- [ ] Clear determination: Does exact-revision history confirm the upstream replacement of WVU-specific code? Record the observed 7.2.0 screenshot behavior as working facet limiting, and the follow-up observation that selecting a facet still does not display records. Only claim a facet-specific regression if reproducible evidence contradicts that observation (YES/NO/INCONCLUSIVE with evidence).
- [ ] Recommendation provided: Confirm upstream replacement or identify a narrowly scoped missing behavior; restoration is not presumed.
- [ ] Synthesis report saved to `summaries/2026-11-30-FACET-LIMITING-INVESTIGATION.md` with pasted command output as evidence

---

## Architecture Gotchas

1. **This is READ-ONLY investigation**: Do NOT implement any fixes or restore code permanently. If restoration is recommended, that's a separate implementation task.

2. **Facet history spans multiple repositories**: Oct 30 WVU Knapsack commits (f49e39b, 399d4d8, fb6b56a) are reported as adding local facet-related code, but the user also identifies a separate Samvera pull request. Trace both histories and identify the exact PR, merge commit, and submodule gitlink at each tested version. The known sequence is that the WVU-specific implementation was removed for 7.2.0 because the equivalent feature was incorporated upstream. Verify the exact upstream PR/merge commit and confirm that it is contained in the tested 7.2.0 gitlink. The 7.2.1 test may have used a revision predating that separate PR; verify rather than infer.

3. **Known-good and observed-regression evidence**: 7.1.3 production has records and limited facets with More links using WVU's custom implementation. For 7.2.0, that WVU customization was removed because equivalent facet limiting was incorporated upstream; the tested 7.2.0 demo shows populated, limited facets but no result documents. These are user-reported observations from screenshots, not a controlled same-data A/B test. Preserve the distinction between the local implementation and upstream replacement; do not claim causation for the empty result area.

4. **Separate collection-scoped display from global search**: the 2026-11-30 screenshots show 3 works rendering on the collection page/Works listing, while initial global results and facet-filtered global results remain empty. Compare the collection-scoped request with both global search requests; capture endpoints, Solr collection/core, query/filter parameters, document counts, returned documents, and rendering. Do not assume these views share the same retrieval path.
5. **Do not conflate facets with result documents**: populated facet values/counts and the More link do not establish that the normal search request returns result documents. Inspect the Solr request, selected collection, indexed records, response documents, and facet parameters separately.

5. **Decorator pattern for any restored code**: If restoration is recommended, use the decorator/override pattern — prepend modules or copy views with override comments. Never monkey-patch upstream classes inline.

6. **Gems go in bundler.d/**: Any new gem dependencies must go in `bundler.d/`, never edit the top-level Gemfile directly to prevent drift during submodule updates.

7. **Solr collection mismatch as precondition for search testing**: Previous sessions found UUID collection mismatch on hykudev — records indexed to one collection but queries hit another. On local Stack Car, verify Solr has data before concluding "search works." If Solr is empty, the test is inconclusive.

8. **Relationship to active task**: Coordinate with `2026-11-19-HIGH-BUG-HYKU-7.2.0-SEARCH-RESULTS-NOT-DISPLAYING.md`. That task owns the primary diagnosis of missing result documents on hykudev (including Solr collection/index and dependency drift). This task traces facet-limiting history and tests whether facet request behavior is a contributing factor; do not duplicate the active task's general search-results diagnosis.

---

## Dependencies

- **Depends on**:
  - Local Stack Car running for A/B comparison (optional but recommended)
  - Access to git history (local repo must have all branches)
- **Blocks**: Decision on whether facet limiting code needs to be restored (separate implementation task if needed)
- **Related**: 
  - Active task `2026-11-19-HIGH-BUG-HYKU-7.2.0-SEARCH-RESULTS-NOT-DISPLAYING.md` (search results issue — complementary investigation)
  - Task `2026-11-30-HYKU-724-UPGRADE-BRANCH.md` (upgrade branch — history tracing can proceed independently; any A/B experiment that needs the 7.2.4 candidate must wait until Task 1 creates and verifies that branch and its submodule gitlink. Do not switch the shared checkout or run concurrent branch-dependent tests.)

---

## Synthesis Report Template

Save `summaries/2026-11-30-FACET-LIMITING-INVESTIGATION.md` before work. Record Step 0 outputs; exact add/remove commit hashes and full patches; affected paths; exact parent and submodule SHAs for 7.1.3 and 7.2.4; current M3 facet registration path; Solr request parameters including the `limit+1` behavior; the test fixture/data preconditions; A/B procedure and results or why not run; and a conclusion classified YES / NO / INCONCLUSIVE with evidence. No code changes or commits are permitted.

## Suggested Review Agent

**Claude** — Strong on architecture review, can read GitHub repos directly to verify Blacklight/Hyrax facet handling changes between versions.
