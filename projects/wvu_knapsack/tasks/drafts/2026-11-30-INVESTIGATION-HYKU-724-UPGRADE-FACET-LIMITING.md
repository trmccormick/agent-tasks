---
status: draft
resume: false
priority: HIGH
type: investigation
system_domain: DEPLOYMENT | OPERATIONS | OTHER
mvp_alignment: SPEC_HEALTH | OTHER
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

# TASK: Investigate hykudev issues — branch from main → 7.2.4 + verify facet limiting removal impact

**Status**: DRAFT  
**Priority**: HIGH  
**Type**: investigation  
**Created**: 2026-11-30  
**Last Updated**: 2026-11-30  

---

## Problem

Two concurrent issues need investigation:

### Issue A — Hyku 7.2.4 Critical Security Vulnerability (GHSA-cgm5-xvgr-jq5g)
Hyku 7.2.4 was released with a **Critical (9.1/10)** security fix: tenant admins can reset passwords of users in other tenants through the Activate button on Manage Users. All releases from 5.1.0 to 7.2.3 are affected. Multi-tenant sites should upgrade.

**Current state**:
- `main` branch is pinned to Hyku **7.1.3** (working correctly)
- A 7.2 branch was pushed and works locally but has unresolved issues on the hykudev VM
- The hykudev VM needs upgrading to 7.2.4 to address this vulnerability

### Issue B — Facet Limiting Code Removal May Be Causing hykudev Issues
During the 7.2.0 upgrade work, facet limiting code was removed from the knapsack. This removal may be causing issues on hykudev that need investigation:

- The facet limiting workaround code was originally added in commits `f49e39b`, `399d4d8`, `fb6b56a` (Oct 30)
- It included: `config/wvu_facet_defaults.yml` (15 lines), facet limit application logic, and a `.zero?` → `== 0` fix for boolean facet fields
- The code was later removed as part of the refactor to remove facet limiting workarounds
- Need to verify if this removal is causing search/display issues on hykudev

### Planned Approach
1. Create a new branch from `main` (7.1.3) and update it to Hyku 7.2.4
2. Test locally with Stack Car to confirm the upgrade works
3. Investigate whether facet limiting removal is causing issues on hykudev
4. Determine if facet limiting code needs to be restored or if upstream changes in 7.2.4 handle this differently

---

## Investigation Steps

### Step 1 — Verify Current State
- Confirm `main` branch is at Hyku 7.1.3 (verify via submodule commit)
- Identify which 7.2 branch was pushed and its current state
- Check hykudev VM version if accessible
- Review what facet limiting code was removed and when

### Step 2 — Create Upgrade Branch
- Create a new branch from `main` (e.g., `hyku-7.2.4-upgrade`)
- Update the hyrax-webapp submodule to Hyku v7.2.4 tag
- Resolve any conflicts or compatibility issues
- Document what changed between 7.1.3 and 7.2.4 in the knapsack context

### Step 3 — Test Locally
- Start local stack with Stack Car (`sh up.sc.local.sh`)
- Verify the application starts without errors
- Test search functionality, facets, and user management
- Check if the Activate button behavior is fixed (security fix)

### Step 4 — Investigate Facet Limiting Impact
- Compare facet configuration between 7.1.3 and 7.2.4 upstream
- Check if upstream Hyku now handles facet limiting differently
- Test on local stack: do facets display correctly? Are limits applied?
- If issues found, determine if knapsack needs to restore facet limiting logic

### Step 5 — Document Findings
- Create a synthesis report with all findings
- Document the upgrade path for hykudev VM
- Note any additional work needed before production deployment

---

## Acceptance Criteria

- [ ] A new branch `hyku-7.2.4-upgrade` (or similar) exists, branched from `main`, with hyrax-webapp updated to v7.2.4
- [ ] Local Stack Car test passes: application starts, search works, facets display correctly
- [ ] Clear determination of whether facet limiting removal is causing issues on hykudev
- [ ] Synthesis report saved to `summaries/` folder with findings documented
- [ ] Upgrade path for hykudev VM documented (if ready for deployment)

---

## Architecture Gotchas

1. **Submodule Gemfile.lock**: When switching branches, always remove `hyrax-webapp/Gemfile.lock` before checkout (per SESSION_GUIDANCE.md)
2. **Never modify hyrax-webapp directly**: It's a git submodule — any changes will be lost on update
3. **Facet limiting was upstream-dependent**: The original workaround was needed because upstream Blacklight/Hyrax didn't handle facet limits correctly in certain versions
4. **hykudev VM may have pre-existing Solr data issues**: Previous sessions found UUID collection mismatch; this could still be a factor
5. **Multi-tenant considerations**: The 7.2.4 security fix specifically affects multi-tenant setups — hykudev is multi-tenant

---

## Dependencies

- Depends on: None (can start immediately)
- Blocks: Production upgrade to 7.2.4 on hykudev VM
- Related: Active task `2026-11-19-HIGH-BUG-HYKU-7.2.0-SEARCH-RESULTS-NOT-DISPLAYING.md` (search results issue)

---

## Suggested Review Agent

**Claude** — Strong on architecture review, can read GitHub repos directly to verify Hyku 7.2.4 changelog and compare with knapsack state.
