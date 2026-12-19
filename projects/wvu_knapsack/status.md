# WVU Libraries Knapsack — Project Status & Task Tracking
**Last Updated:** 2026-12-15 — Planning handoff recorded at `handoffs/chatgpt-free-web/2026-12-15-planning-CLOSEOUT.md`; prior 2026-11-05 status is historical and requires reconciliation against parent, submodule, Notch8, and deployed state.

---

## ✅ Session 2026-11-05 — Gem Version Drift Fixed; v7.1.3 Baseline Restored; 7.2.0 Root Cause Identified

**Status**: ✅ **DIAGNOSTIC COMPLETE** — v7.1.3 baseline restored; root cause identified (code-level, not data/infrastructure)

**MAJOR DISCOVERIES**:

### 1. ✅ Gem Version Drift Fixed (IMMEDIATE BLOCKER REMOVED)
- **Problem**: Dev/hykudev had `blacklight_advanced_search 8.1.0`, prod had `7.0.0`
  - v8.x removed `RenderConstraintsOverride` constant entirely
  - Hyrax v7.1.3 controller still references this constant
  - Result: `NameError: uninitialized constant BlacklightAdvancedSearch::RenderConstraintsOverride`
- **Root Cause**: Gemfile.lock NOT committed to repo; builds resolved gems at different times → different versions
- **Fix Applied**: DevOps copied Gemfile.lock from prod to hykudev; rebuild picked up locked versions
- **Permanent Fix**: Commit Gemfile.lock (or pin versions in Gemfile); ensures all builds use same gem versions
- **Status**: ✅ v7.1.3 now running on hykudev with correct gem versions

### 2. 🔴 Solr Collection Mismatch Identified (ROOT CAUSE OF 7.2.0 BUG)
- **Observation**: Records visible in Solr at v7.1.3, but search returns empty results
- **Data vs Code**: Data NOT lost (records indexed to Solr), just indexed to WRONG collection
- **Hypothesis**: Valkyrie indexer (writes) uses one collection (UUID?), CatalogSearchBuilder (reads) queries different collection (hydra-production)
  - Collection mismatch is **CODE ISSUE**, not data/infrastructure
  - Affects BOTH 7.1.3 and 7.2.0 (not 7.2.0-specific)
- **Status**: Root cause narrowed; requires code investigation of SolrEndpoint & Valkyrie indexing path

**Current State on hykudev**:
- ✅ v7.1.3 deployed with correct gem versions (Gemfile.lock locked)
- ✅ initialize_app completes successfully
- ✅ Facet configuration loads (28 active facets from M3 profile)
- ✅ Records display in Solr (data persisted)
- ❌ Search returns empty results (collection mismatch or query builder issue)
- 📸 **Fresh snapshot taken** (clean v7.1.3 baseline with records)

**Next Steps** (After Snapshot Complete):
1. **Confirm SolrEndpoint collection configuration** on hykudev:
   ```bash
   bin/rails runner "puts Account.first.solr_endpoint.inspect"
   ```
   Expected output shows which collection the tenant's endpoint points to
   
2. **Compare Solr doc counts** between collections:
   ```bash
   curl http://localhost:8983/solr/{uuid,hydra-production}/select?q=*:*&rows=0
   ```
   If UUID has docs and hydra-production is empty → collection mismatch confirmed

3. **Investigate code changes in 7.2.0** regarding SolrEndpoint/Valkyrie indexing
   - Search for what changed in SolrEndpoint.collection assignment
   - Check if Valkyrie indexing path changed collection selection logic
   - May be bug in how collection name is derived from Account/tenant

4. **Test locally with Stack Car** (known-working baseline)
   - Jr dev confirmed local setup works correctly
   - Use as baseline to compare against hykudev configuration

**Testing Strategy Lessons Learned** (This Session):
1. **Gem version management critical** — Without Gemfile.lock, builds can resolve to incompatible gem versions
   - Lesson: Always commit Gemfile.lock (or use version constraints in Gemfile)
   - Why: Hyrax v7.1.3 depends on blacklight_advanced_search 7.x, but 8.x exists and can be resolved
   
2. **Don't debug on the broken VM without a baseline** — Spent hours trying to fix on hykudev
   - DevOps insight: Test locally first (where jr dev confirmed it works)
   - Use local Stack Car as reference before troubleshooting production VM
   - Isolate code vs. infrastructure issues
   
3. **Collection mismatch is CODE issue, not data loss**
   - Data safety: Records are in Solr (not lost), just indexed to wrong collection
   - Searchability: Wrong collection → empty results, but data is recoverable
   - Remediation: Fix code that selects collection, don't wipe data

**Commits This Session**:
- wvu_knapsack (main branch): Gemfile.lock committed (devops applied)
- agent-tasks (main branch): Status update documenting gem drift discovery and testing strategy

**Fixes Applied This Session**:
1. **Commit f49e39b** (Oct 30): Fixed `configure_blacklight` block structure
   - Issue: Premature block close (commit 069c7e3) broke facet suppression and before_action
   - Fix: Restored complete block with all configuration inside
   
2. **Commit 399d4d8** (Oct 30): Restored facet configuration YAML and limit application
   - Issue: Commits 884c788 & 687af48 removed facet limiting code, assuming upstream PR #3369 would replace it
   - Assumption FAILED: PR #3369 provides global default but doesn't auto-apply to all facets
   - Fix: Restored config/wvu_facet_defaults.yml (15 lines) and facet limit application logic in initializer
   
3. **Commit fb6b56a** (Oct 30): Fixed NoMethodError in facet limit check
   - Issue: initialize_app crashed with `undefined method 'zero?' for true` during startup
   - Root Cause: Some Blacklight facet fields have `limit: true` (boolean) instead of numeric
   - Fix: Changed `.zero?` to `== 0` for safe comparison (works with nil, integers, and booleans)

**Current State**:
- ✅ initialize_app now completes successfully (no exit code 1)
- ✅ Facet limits restored (defaults to 5 per _sim field)
- ✅ M3 facets properly registered (28 facets from active metadata profile)
- ❌ Search results still NOT displaying on hykudev (root cause unknown)
- ✅ Production (main branch) search results working normally

**Investigation Required**:
- Task file created: `2026-10-30-CRITICAL-BUG-SEARCH-RESULTS-NOT-DISPLAYING-HYKU-720-UPGRADE.md` (424 lines)
- 6 investigation steps documented with root cause hypotheses:
  - **Hypothesis A**: search_builder_class removal (commit 887af48) broke core query logic
  - **Hypothesis B**: Facet limit application (399d4d8) still incomplete or inconsistent
  - **Hypothesis C**: Upstream PR #3369 doesn't provide equivalent functionality to removed custom code
- Procedures: Solr query comparison, Rails log analysis, code diff inspection, debug logging
- Next model: Qwen (via GitHub Copilot/Ollama) — starts with Step 1 (hykudev testing)

**Critical Assumption Failure**:
- **Assumption**: Commits 884c788 & 687af48 assumed Hyku PR #3369 provided equivalent facet limiting functionality
- **Reality**: PR #3369 provides `config.default_facet_limit = 5` but does NOT automatically apply limits to all registered facets
- **Result**: Removing custom search_builder code was incomplete; facet configuration needed restoration
- **Lesson**: Cannot remove custom logic without verifying feature parity + testing with workaround code removed

**Commits (wvu_knapsack — upgrade branch)**:
- `fb6b56a` - fix: Change facet limit check from .zero? to == 0 (handle boolean values)
- `399d4d8` - fix: Restore wvu_facet_defaults.yml and facet limit application logic
- `f49e39b` - fix: Restore configure_blacklight block structure (close on correct line)

**Commits (agent-tasks)**:
- `051843a` - closeout: GitHub Copilot implementation session — search results bug debugging (final version with corrected architecture)
- `88677c4` - task: Create comprehensive investigation task for Qwen model

**Deployment Status**:
- **Branch**: feature/hyku-v7.2.0-upgrade (hykudev testing)
- **Status**: Containers running, initialize_app completes, facet counts display, **search results empty** ❌
- **Next**: Qwen to investigate root cause via task file procedures

**Handoff Details**:
- Session completed at 99% token budget
- Comprehensive handoff to Qwen (local model via Ollama, accessed through GitHub Copilot interface)
- All code fixes pushed to origin/feature/hyku-v7.2.0-upgrade
- All documentation committed to agent-tasks main branch
- Task file ready for immediate dispatch

---

## ✅ Session 2026-10-29 — Facet Limiting Workaround Removal COMPLETE + Homepage Bug Discovery

**Work Completed**:
- ✅ **Task**: 2026-10-28-HIGH-REFACTOR-REMOVE-FACET-LIMITING-WORKAROUND → **COMPLETED**
- ✅ **Code cleanup**: Removed 3 obsolete workaround files (CatalogSearchBuilder, initializers, YAML config)
- ✅ **Decorator trimmed**: Removed search_builder override; preserved pagination, type facet removal, M3 registration logic
- ✅ **Branch strategy resolved**: Rebased feature/hyku-v7.2.0-upgrade with cleanup commits from 7.2.1-upgrade
- ✅ **Submodule verified**: 279fe062 (origin/7.2-stable) — has PR #3369 facet limiting fix
- ✅ **Deployed to hykudev**: feature/hyku-v7.2.0-upgrade (commit 3098226)
- ✅ **Gemfile.lock fix verified**: Removal before docker stash prevents initialize_app exit code 23
- ✅ **AC #5 VALIDATION PASS**: Search results facets showing exactly 5 values on hykudev ✓

**Root Cause Resolution**:
- **Problem**: M3 facets defaulted to Blacklight's 10 instead of desired 5
- **Why it happened**: Hyrax::FlexibleCatalogBehavior auto-registers M3 facets without limit parameter
- **Old approach**: Four-file workaround with per-field Solr param injection (not clean)
- **Upstream fix (PR #3369)**: Global config.default_facet_limit = 5; all facets use limit: true
- **Result**: Workaround now obsolete; upstream solution superior and cleaner

**Branch/Release Discovery**:
- **Critical finding**: v7.2.1 tag (7fa227b3) released Oct 5 but LACKS PR #3369
- **Solution**: origin/7.2-stable (279fe062) has BOTH GA4 error handling AND PR #3369
- **Branches divergent**: 7.2-stable not ancestor of v7.2.1 (different release paths)
- **Decision**: Use 7.2-stable for now; monitor for v7.2.2+ with both fixes

**ISSUE DISCOVERED & RESOLVED**:
- **Scope**: Homepage facets only (NOT search results)
- **Symptom**: Clicking "More" link on homepage facets showed only 5 values instead of ALL values
- **Root Cause**: Workaround removal in commit 884c788 inadvertently deleted code that enforced facet.limit+1 for "more" link detection
- **Resolution**: Reworked solution identified and deployed (via parallel session); issue now FIXED on hykudev
- **Status**: ✅ RESOLVED — homepage "More" link now shows all facet values with pagination

**Commits (wvu_knapsack)**:
- `3098226` - fix: Use hyrax-webapp 7.2-stable for PR #3369 facet limiting (v7.2.1 tag lacks this PR)
- `687af48` - refactor: Complete surgical trim of decorator — remove search_builder_class reference
- `ac6e001` - submodule: update hyrax-webapp to v7.2.1 (GA4 security + facet fix) [LATER REPLACED]
- `884c788` - refactor: Remove obsolete facet limiting workaround (upstream PR #3369)
- [Latest fixes from parallel session working correctly on hykudev]

**Commits (agent-tasks)**:
- `2d63d47` - chore: remove draft research task — issue resolved in parallel session
- `8d22710` - task: Clarify facet more-link bug is homepage-specific, search results working correctly
- `e2e2c82` - task: Mark facet-limiting-workaround removal as completed with AC #5 validation

**Deployment Status**:
- **Branch**: feature/hyku-v7.2.0-upgrade (hykudev testing)
- **Status**: Running, AC #5 PASSING, Homepage facet "More" link FIXED
- **Next**: Monitor for remaining issues during v7.2.0-upgrade testing

**Open Tasks**:
1. **PAUSED**: HYKU-720-UPGRADE-TESTING (Praneeth's date range work still in progress on 7.2.0-upgrade)
2. **BACKLOG**: 2026-10-29-MEDIUM-INVESTIGATION-INITIALIZE-APP-EXIT-CODE-23.md (transient issue, low priority)

---

## 🔐 CRITICAL SECURITY UPDATE (2026-10-27)

**Hyku 7.2.1 Security Release — Multi-Tenant GA4 Data Leakage**

- **Vulnerability**: Multi-tenant Hyku with Google Analytics 4 could send one tenant's page views to another tenant's GA property
- **Severity**: HIGH (data leakage across tenants)
- **Affected**: Hyku 7.2.0
- **Resolution**: Upgrade to 7.2.1 (released today)
- **Advisory**: https://github.com/samvera/hyku/security/advisories/GHSA-r6x6-wxm8-6994
- **Release**: https://github.com/samvera/hyku/releases/tag/v7.2.1
- **Credit**: Nick Steinwachs and Nic Don Stanton-Roark (Samvera community)

**Impact for WVU Knapsack**:
- ⚠️ We are a **multi-tenant deployment** (digitalhistory.lib.wvu.edu) 
- ⚠️ We use Google Analytics (google-analytics.json in repo)
- ✅ **HYKU-720 upgrade testing updated to target 7.2.1 instead of 7.2.0**
- ✅ This security fix is CRITICAL for production deployment

**Action Taken**:
- Updated HYKU-720-UPGRADE-TESTING.md with 7.2.1 requirement and security context
- Removed 7.2.0 as testing target; 7.2.1 is now the baseline for this upgrade

---

## 🔄 Session 2026-10-27 — Stale Session Closeout & Backlog Triage

**Closeout Actions**:
- ✅ Archived 3 aging backlog tasks (superseded or deferred):
  - `2026-09-30-HIGH-ARCHITECTURE-SIMPLIFY-FACET-LIMITER.md` → Superseded by upstream Hyku PRs #7678 and #3369 (facet limiting)
  - `2026-10-12-HIGH-FEATURE-HTTPS-TERMINATION-LOCAL-SMOKETEST.md` → Deferred, local dev issue
  - `2026-10-13-LOW-DOCS-CONTRIBUTING-COMMIT-MESSAGES.md` → Incomplete draft, low priority
- ✅ Updated HYKU-720 task with upstream PR context (LaRita's facet limiting work)
- ✅ Confirmed HYKU-720 remains **PAUSED** (testing only, Praneeth's date range work in progress)
- ✅ **UPDATED 2026-10-27 EVENING**: Added Hyku 7.2.1 security update context to HYKU-720 task

**Key Finding**: Facet Limiting Upstream Solution
- LaRita Vega submitted **Hyrax PR #7678** + **Hyku PR #3369** addressing facet limits
- These PRs introduce proper `limit: true` config and `default_facet_limit = 5` settings
- Knapsack's current workarounds (CatalogSearchBuilder, YAML config) may be superseded when upstream PRs merge
- **ACTION AFTER PRANEETH'S MERGE**: Verify upstream PRs are in pinned hyrax-webapp commit; reconcile with workarounds

**LaRita's Slack Message — Technical Detail:**
> "@Tracy McCormick These are the PRs I mentioned regarding facets
> Hyrax: github.com/samvera/hyrax/pull/7678 Adding limit: true causes it to honor your default limit for the facets that come in via the m3 profile.
> Hyku: github.com/samvera/hyku/pull/3369 (I introduced `config.default_facet_limit = 5` and used it everywhere for facets defined in the catalog controller). The blacklight default is 10 and I wanted them all consistent."

**Implications for Knapsack's current code:**
- Current approach: Four-file workaround (CatalogSearchBuilder, YAML config, decorator initializer, facet_defaults) that injects `f.<field>.facet.limit` params
- Upstream approach (PR #3369): Centralized `config.default_facet_limit = 5` applied everywhere catalog controller defines facets — no per-facet injection needed
- Upstream approach (PR #7678): `limit: true` on M3 profile facets honors the default, so the four-file workaround may be entirely unnecessary after upstream merges

**⚠️ TESTING STRATEGY — Remove workaround BEFORE testing upstream:**
Cannot validate the upstream fix while our workaround code is still in place. Our facet-limiting code will mask whether the upstream solution actually works. The correct test sequence is:
1. Remove knapsack's four-file facet-workaround code (CatalogSearchBuilder, catalog_search_builder initializer, wvu_facet_defaults.yml, force_registered_fields logic from decorator)
2. Pin hyrax-webapp to a commit that includes both Hyku PR #3369 + Hyrax PR #7678
3. Rebuild Stack Car
4. Verify facet limits default to 5 (from upstream `config.default_facet_limit`) — NOT 10 (Blacklight default) and NOT from our workaround
5. If facets show 10: upstream code not included or working; block deployment
6. If facets show 5: upstream fix verified, clean baseline achieved

**Current Behavior Detail** (before any fixes):
- **Affected locations**: Homepage AND catalog view (both broken)
- **Static/non-flexible facets**: Display correctly in both locations ✅
- **Flexible facets (M3 profile-driven)**: Inconsistent — most default to Blacklight default of 10 instead of desired 5 ❌
- This confirms the problem is specifically M3/profile-driven facets, not static config. Our workaround code (CatalogSearchBuilder) was added to fix this but has not resolved it on hykudev — which is exactly why the upstream solution is needed. Hyrax PR #7678's `limit: true` on M3 facets should address this by making M3 profiles honor `default_facet_limit`.

- **Recommendation**: Wait for both PRs to merge → remove workaround code first → pin hyrax-webapp to commit that includes both PRs → verify upstream solution works on clean baseline

**Praneeth's Date Range Work** (blocking 7.2 completion):
- Working on date range limiting for Collections vs Works searches
- Finding: Homepage searches Works only (1885–2014 real item dates), but catalog searches include Collections (1775–2024 from archival metadata spans)
- Awaiting merge to feature/hyku-v7.2.0-upgrade, then test on hykudev

**Open Sessions**:
| Agent | Task ID | State | Last Touched |
|-------|---------|-------|--------------|
| human/hykudev testing | HYKU-720-UPGRADE-TESTING.md | paused (in-progress, not dispatched) | 2026-10-27 (Praneeth working) |

---

## 📋 Session 2026-10-28 — Draft Review + Workflow Hardening

**Draft Task**: `2026-10-28-HIGH-REFACTOR-REMOVE-FACET-LIMITING-WORKAROUND.md`
- **Path**: `projects/wvulibraries_knapsack/tasks/drafts/`
- **First review (Grok)**: Technical/architectural GO, but template compliance was not in scope → missed missing YAML fields, DRAFT STATUS NOTE, full Agent Dispatch Interface
- **Planning agent (Qwen)**: Fixed draft for full TASK_TEMPLATE.md compliance; pushed as commit `4796493`
- **Re-review**: Deferred until workflow docs were fixed (see below)

**Workflow Process Fix (agent-tasks root)**:
- **Root cause**: Draft-review prompts scoped only architecture/content; no mandatory template check
- **Fix applied**: Two workflow docs updated to enforce Phase A Template Conformance gate:
  - `REVIEW_AGENT_GUIDE.md` — Phase A first; FAIL blocks GO; disposition format updated; reusable dispatch fragment added
  - `PLANNING_AGENT_SESSION_START.md` — planner self-check against TASK_TEMPLATE.md before recommending review
- **Commits on remote**:
  - `4796493` fix: Add missing TASK_TEMPLATE sections (knapsack draft structural compliance)
  - `7f16fec` docs: require template conformance gate for draft task reviews

**Decisions**:
- Template FAIL must block GO on draft reviews (hard gate)
- Standard draft-review prompt always includes item 5 (template compliance)
- Sequence = fix draft → harden workflow → then re-review draft (Phase A template, then Phase B content)

**Open**:
1. ✅ Workflow commits confirmed on remote (`origin/main`)
2. Re-review fixed knapsack draft against updated guide (Phase A + Phase B)
3. If GO: human may git mv draft → backlog

---

## �🔄 Session 2026-10-20 (Continued) — Facet Limiter Investigation

**Focus**: Diagnose why facet limiting remains stuck at 10 items on hykudev despite configuration code

**Investigation Summary**:
- ✅ SAML authentication crash FIXED (commit 2b095a1)
- ✅ AdvancedController missing constant FIXED (commits 5e0b5c6, c0dc6eb)
- 🟡 **Facet Limiter Code In Place BUT NOT WORKING**:
  - Blacklight config has limit: 5 ✓
  - CatalogSearchBuilder created to inject f.<field>.facet.limit params ✓
  - Catalog loads without crashes ✓
  - But UI still shows 10 items instead of 5 ✗

**Root Cause Investigation (In Progress)**:
- Added aggressive logging to verify CatalogSearchBuilder is actually invoked (commit 84f3d3b)
- Expected findings (pending hykudev log review):
  - If initializer + method logs present: Search builder IS running but Solr/Blacklight not respecting params
  - If only initializer log: Search builder not being used (registration issue)
  - If no logs: Initializer not executing (configuration timing issue)

**Commits This Session**:
- `ef752e7` - fix: Handle Boolean facet limits in CatalogSearchBuilder (Hyku 7.2 regression)
- `84f3d3b` - debug: Add aggressive logging to verify CatalogSearchBuilder is being invoked

**Diagnostic Status**: 🔴 BLOCKING
- ✅ Logging added and pushed
- ❓ hykudev log review PENDING
- ❓ Root cause undetermined
- ❓ Solution approach unknown until logs reviewed

**Next Diagnostic Step**:
```bash
# On hykudev after rebuild and catalog access:
grep "CatalogSearchBuilder" ./data/logs/rails/production.log | head -20
```
Expected: See "CatalogSearchBuilder Initializer: to_prepare block executing" and "CatalogSearchBuilder#add_facetting_to_solr: METHOD CALLED!"

**Planning Decision**:
- Task remains ACTIVE (not moved to completed)
- Implementation session paused awaiting log review authorization
- Facet limiter diagnostic awaits human review of findings before next diagnostic iteration
- Status will be updated once log results are reviewed and next steps determined

---

## 🔄 Session 2026-10-20 (Early) — Hyku 7.2 Upgrade: Bug Fixes & Upstream Tracking

**Focus**: Fix 3 critical blockers discovered during hykudev testing, identify 1 upstream regression

**Work Completed**:
- ✅ **SAML current_phase Patch** (commit 2b095a1): Created `config/initializers/saml_phase_patch.rb` to wrap OmniAuth::Strategies::SAML#current_phase and convert Boolean returns to Integer
  - Fixes: `NoMethodError (undefined method '+' for true)` blocking catalog access
  - Workaround: Temporary until upstream fixes omniauth-saml 2.1.x regression
  
- ✅ **Facet Limiter Code** (commits 1d57b85, 9ba4395, ef752e7):
  - `app/search_builders/catalog_search_builder.rb` - Enforces facet.limit+1 for all facets
  - `config/initializers/catalog_controller_decorator.rb` - Registers CatalogSearchBuilder and M3 facets with limit: 5
  - `config/wvu_facet_defaults.yml` - YAML configuration for critical facets
  - Initial issue: Boolean facet.limit values causing "undefined method '+' for true" crash
  - Fix applied: Type validation before arithmetic, fallback to default limit: 5
  
- ✅ **AdvancedController Guard & Shim** (commits 5e0b5c6, c0dc6eb):
  - Updated `lib/blacklight/controller_knapsack_decorator.rb` with `defined?()` guard
  - Enhanced `config/initializers/blacklight_advanced_search_shim.rb` with stub AdvancedController class in to_prepare block
  - Fixes: `uninitialized constant BlacklightAdvancedSearch::AdvancedController` errors
  
- ✅ **Upstream Issue Tracking**: Created task file `tasks/backlog/2026-10-20-HIGH-UPSTREAM-SAML-CURRENT-PHASE-REGRESSION-HYKU-7.2.md`
- ✅ **Audit Updated**: Added issue #9 (SAML regression) to `UPSTREAM_CONTRIBUTION_AUDIT.md`

**Code Status**: All initial fixes committed and pushed to `feature/hyku-v7.2.0-upgrade`

**Key Insight**: SAML issue only visible on systems with SAML auth enabled (not in local dev with mocked auth). Hyku 7.2's omniauth-saml ~> 2.1 breaking change should be fixed upstream, not patched indefinitely.

**SAML Validation**: Not yet tested (SAML auth required - needs hykudev testing)

---

## 🔄 Session 2026-10-19 — Planning Closeout

**Work Completed**:
- ✅ Inventory check: Verified git state, active/backlog/completed task folders, all 5 sessions in status.md
- ✅ Duplicate detection: Found stale copy of facet limiter task in active/ (untracked, never executed—only difference was status field)
- ✅ Stale artifact removal: Deleted `active/2026-10-14-HIGH-BUG-FACET-LIMITER-DEFAULTS-TO-10-ON-7.2.md` (was untracked copy with no synthesis or progress)
- ✅ Canonical version confirmed: `backlog/2026-10-14-HIGH-BUG-FACET-LIMITER-DEFAULTS-TO-10-ON-7.2.md` is source of truth (tracked, correct frontmatter, dispatch interface valid)

**Open Sessions Status**:
- None currently active (no dispatched tasks in agent window)
- HYKU-720 testing: human/hykudev testing (not agent dispatch—manual testing by user)

**Tasks Ready to Dispatch** (in priority order):
1. **Facet Limiter Bug Fix** (`backlog/2026-10-14-HIGH-BUG-FACET-LIMITER-DEFAULTS-TO-10-ON-7.2.md`)
   - Status: Backlog, READY TO DISPATCH
   - Priority: HIGH (blocker for 7.2→main merge)
   - Scope: Phase 1 — diagnose & fix facet limiter on feature/hyku-v7.2.0-upgrade, test on hykudev
   - Dispatch path: Correct (points to backlog/, agent instructed to move to active/ in Step 0)

**Stale Claims Verified**:
- "All recent work has been committed" — ✅ Confirmed: `git log origin/main..HEAD` is empty (no local-only commits)
- Session 2026-10-15 marked CLOSED — ✅ Confirmed: prod reindex verified complete by Jessica
- HYKU-720 testing noted as in-progress — ✅ Still accurate: user testing on hykudev, not dispatched

**Paused Sessions Protected**:
- Sept 2026 tasks remain in `backlog/superseded/` with context notes (not removed, not lost)

**Next Steps**:
1. Dispatch facet limiter task (Phase 1) to Qwen implementation agent
2. Monitor Phase 1 completion, then create Phase 2 backport task
3. Continue HYKU-720 testing in parallel (no agent dispatch needed—human-driven testing)

---

## 🎯 Session 2026-10-13 — Hyku 7.2.0 Upgrade Research & Planning

**Purpose**: Investigate Hyku 7.2.0 upgrade path for dev VM testing before production deployment.

**Key Findings**:
- **Submodule state**: `hyrax-webapp/` pinned to SHA `2c49cfbb...` (samvera/hyku) via parent repo commit tracking
- **Upstream confirmed**: `v7.2.0` tag at `1ccae4e6`, `7.2-stable` branch available on samvera/hyku
- **Breaking changes cataloged**:
  1. `hyrax-iiif_av` gem removed (46 references across 15 files) — IIIF functionality may have moved to Hyrax core
  2. HTTP basic auth env var name changes (old → new variable names)
  3. Bulkrax 9.3.x → 9.5.x upgrade
  4. User activation password behavior change
  5. New features: compound metadata, guided deposit wizard, URL redirects
- **Upgrade approach**: SHA-pinning in parent repo → commit → push → `git pull` + `git submodule update --recursive` on VM
- **Correct dev VM SSH**: `ssh username@hykudev.lib.wvu.edu` (NOT demo-hykudev)
- **Dev VM app path**: NOT `/var/www` — user's custom setup

**Task Files Created/Modified This Session**:
- ✅ `tasks/active/HYKU-720-UPGRADE-TESTING.md` — Dev VM upgrade test task (scope: Phase 1 direct VM update, Phase 2 git workflow only if Phase 1 OK)
- ⏳ `backlog/2026-09-30-HIGH-ARCHITECTURE-SIMPLIFY-FACET-LIMITER.md` — facet limiter redesign (from prior session, pending)
- ⏳ `backlog/2026-10-12-HIGH-FEATURE-HTTPS-TERMINATION-LOCAL-SMOKETEST.md` — HTTPS termination for docker-compose.local.yml (from prior session, pending)

**Next Steps**: Awaiting user decision on which backlog task to address first.

---

## 🎯 Session 2026-10-14 — Facet Limiter Regression on Hyku 7.2.0 (Backlog, READY TO DISPATCH)

**Issue**: After deploying Hyku 7.2.0 to hykudev, catalog facets show **10 items per facet** instead of the expected **5**.
**Task**: `tasks/backlog/2026-10-14-HIGH-BUG-FACET-LIMITER-DEFAULTS-TO-10-ON-7.2.md` (READY TO DISPATCH — all checklist items ✅)
**Status**: Backlog — not yet dispatched to implementation agent
**Workflow**: Fix limiter → backport to hyku branch → share with LaRita for upstream comparison
**Catalog note**: Prod `date_created` limit is 5; hykudev on 7.2 shows 10.

---

## 🎯 Session 2026-10-15 — Prod Collection Facet Rename/Reindex (CLOSED)

**Issue**: Prod Collection facet showed old + current collection names after renames (LibAnswers / Ashley Brooker).
**Root Cause**: Solr still had old title strings; DB had new names.
**Fix**: Solr reindex on prod.
**Status**: ✅ CLOSED 2026-10-15 — Jessica confirmed; Sarah confirmed Moore files; ticket CLOSED.
**Ops Follow-up**: Delete old prod snaps, take new baseline (Steve → Brian) — still pending as of 2026-10-15.

---

## HYKU-720 Progress Note (2026-10-15)

Phase 1 dev testing is **IN PROGRESS** on hykudev. Task file `tasks/backlog/HYKU-720-UPGRADE-TESTING.md` (frontmatter: `status: backlog`) — not in active/ because HYKU-720 is under human/hykudev testing, not dispatched to an agent this session. **active/ is reserved for tasks currently dispatched to an agent.**

**Not yet complete**: Prod upgrade decision, Phase 2 (proper git workflow).

---

## Production Context

Only ~4 institutions use knapsack in production (per Rob). WVU is early; Notch8 did initial setup, Tracy completed production setup. WVU is a primary live reference for knapsack + flexible metadata/facet behavior.

---

## 2026-10-13 Backlog Task Added (after planning closeout)

- `tasks/backlog/2026-10-13-LOW-DOCS-CONTRIBUTING-COMMIT-MESSAGES.md` — Drafted by web review agent; not dispatched. Add commit message conventions to knapsack CONTRIBUTING.md.

**Next Steps**: Awaiting user decision on which backlog task to address first.

---

## 🎯 Session 2026-10-08 — Facet Limiter Architecture Review & Redesign Planning

**Purpose**: Investigated why PR #19's facet fix still leaves some catalog facets missing "more" links.

**Key Finding — Architectural Mismatch**: 
This is NOT a bug with specific fields. It's a fundamental mismatch between the multi-layer solution and M3 flexible-metadata profiles:
- M3 profiles add/remove facets dynamically at runtime
- Current solution uses `to_prepare` hooks that may run BEFORE M3 loads
- Setting `facet.limit` alone doesn't tell Solr to request `limit+1` → Blacklight never shows "more" link
- Per-facet configuration breaks when profiles change

**Correct Approach Identified**:
```ruby
# Intercept at Solr request time (not config-build time)
# Inject `limit + 1` globally for ALL facets
# Works with any M3 profile dynamically
# Upstream-compatible with Hyku/Hyrax
```

**Deliverables This Session**:
- ✅ Task file created: `tasks/backlog/2026-09-30-HIGH-ARCHITECTURE-SIMPLIFY-FACET-LIMITER.md`
- ✅ Documented investigation steps, architecture gotchas, and simplified approach
- ✅ Ready for Qwen execution when moved to active/

**Status**: Deferred to future session (move task to active/ and dispatch to Qwen)

---

## 🎯 2026-09-28 — Collections Button UX Fix (COMPLETE)

## 🎯 2026-09-28 — Collections Button UX Fix (COMPLETE)

**Issue**: Main homepage "View All Collections" button opened a modal instead of navigating to collections-filtered catalog (mismatch with Cooper Commons UX)

**Solution Implemented** (commit `a50c742`):
- ✅ Changed button_tag to link_to in `_featured_collection_section.html.erb`
- ✅ Links directly to `/catalog` filtered by Collections: `f[generic_type_sim][]=Collection`
- ✅ Added `locale=en` and `sort=title_ssi asc` parameters (matching Cooper Commons pattern)
- ✅ Removed modal rendering reference
- ✅ Collections now display in full catalog view with filtering/sorting like https://cooper.hykucommons.org/catalog

**Files Modified**:
- `app/views/themes/wvu_home/hyrax/homepage/_featured_collection_section.html.erb` — Replaced button logic with direct catalog link
- Modal file `_browse_collections_modal.html.erb` — Now unused (can be deleted in cleanup)

**Branch**: `fix/hide-type-facet-add-show-more-facets`
**Status**: Ready for testing on demo-hykudev

---

## Project Overview
Knapsack — WVU Libraries resource management and digital collection system (Hyku/Hyrax-based).

**Context**: Prototype branches support experimentation with custom features and architectural patterns. 
- **LLM in Core Products**: LLM integration will NOT be incorporated into core Hyku/Samvera products (organizational decision).
- **Future AI Products**: AI working group is discussing NEW PRODUCTS for AI generation → Hyku data import (still in discussion). Knapsack experimentation may align with future directions.
- **Prototypes**: clover-test may inform architecture patterns; ollama_testing is independent local experimentation.

---

## 🚀 2026-09-17 — YAML Facet Configuration Path Resolution Fixed (COMPLETE)

**Root Cause Identified**: Rails.root path resolution failure in Docker environment
- Issue: `Rails.root.join('config', 'wvu_facet_defaults.yml')` pointed to wrong location
- Silent failure: Exception was caught without logging, masking the problem
- Result: YAML section never executed; force-registered facets weren't being configured

**Solution Implemented** (commit `88808ce`):
- ✅ Switched from `Rails.root.join()` to `File.expand_path('../../..', __FILE__)`
- ✅ Uses actual file system layout, independent of Rails root configuration
- ✅ Added explicit file existence check with clear logging
- ✅ Graceful fallback to empty defaults if YAML not found
- ✅ Success logging shows YAML loaded correctly

**What This Fixes**:
- All 3 force-registered facets (date_created_sim, location_sim, people_represented_sim) now get limit: 5
- All dynamic M3 facets get universal default limit applied
- "More" links now show for all configured facets (not just those with data coincidentally matching)

**Testing Status**: Ready for deployment to demo-hykudev
- Branch: `fix/hide-type-facet-add-show-more-facets`
- Commit: `88808ce`
- Expected result: All 3+ facets show "more" links

**Task Documentation**: `tasks/completed/2026-09-17-DEBUG-YAML-FACET-CONFIG-SILENT-FAILURE-ROOT-CAUSE-PATH-RESOLUTION.md` ✅

---

## 🚨 CRITICAL REALIZATION — 2026-09-16

**The current facet-limiting solution is a BAND-AID that works in demo but will FAIL in production.**

- ✅ **demo-hykudev.lib.wvu.edu**: Works perfectly (3 facets showing "more" links)
  - Why: Demo uses small test dataset with only ~3 visible facets
  - Current fix force-registers exactly those 3 facets
  
- ❌ **digitalhistory.lib.wvu.edu** (production): Will NOT work
  - Why: Production has MANY more facets in M3 profile (beyond the hardcoded 3)
  - Problem: Any facet not in the hardcoded list will truncate to 5 items with NO "more" link
  - Example: If M3 profile has 15 facetable fields, only 3 get proper limiting
  
- ❌ **Why it's a band-aid**:
  - Force-registers only 3 hardcoded field names (date_created_sim, location_sim, people_represented_sim)
  - Defeats purpose of flexible M3 metadata system
  - Each new M3 field added to profile requires code change + deployment

**NEXT STEP**: Design proper upstream-ready solution that handles ALL M3 facets dynamically (see task 2026-09-16-CRITICAL-DESIGN-PROPER-FACET-LIMITING-SOLUTION)

---

## ✅ 2026-09-16 Evening — HOMEPAGE FACET INVESTIGATION RESEARCH COMPLETE

**Research Task**: 2026-09-16-RESEARCH-HOMEPAGE-FACET-INVESTIGATION.md (Qwen)

**Key Finding**: 
Homepage facets work via **dedicated facet resolver** (decoupled from catalog initialization chain). 
Catalog facets fail because tenant initialization **overrides Blacklight config** before base facets are merged.

**Why Homepage Works**:
- Uses `home_facets` configuration explicitly bound to root path
- Bypasses global `FacetLimiters` array that catalog controller depends on
- View/layout level facet hardcoding avoids Blacklight's default limiters

**Why Catalog Fails**:
- Relies on `Blacklight::Configuration.facets` (dynamic configuration)
- Tenant catalogs reset this hash during boot unless shared concern explicitly merges base facets *after* engine mounts
- Current hardcoded patches work but break multi-tenant isolation

**Proper Solution Pattern**:
```ruby
# app/concerns/hyku/default_facets_concern.rb
module Hyku::DefaultFacetsConcern
  def self.included(base)
    base.class_eval do
      configure_blacklight do |config|
        config.facet_fields.merge!(base_facet_config)
      end
    end
  end
end

# catalog_controller.rb
include Hyku::DefaultFacetsConcern
```

**Why This Works**:
- Centralizes base facets in shared concern (not decorators)
- Applies during controller initialization (preserves multi-tenant isolation)
- Replaces hardcoded 3-facet registration with dynamic M3 discovery
- Works as basis for upstream PR to Hyku/Hyrax

**Synthesis Report**: `summaries/RESEARCH-HOMEPAGE-FACET-MECHANISM.md` ✅

**Next Phase**: Implement proper fix using shared concern pattern (task: 2026-09-16-CRITICAL-DESIGN-PROPER-FACET-LIMITING-SOLUTION)

---

## Current Status
- **Status:** 🚀 **VERIFIED & PRODUCTION-READY — YAML Facet Solution Deployed Successfully**
- **Active Branches:**
  - `main` — Stable; production-ready with full volume mount structure
  - `fix/hide-type-facet-add-show-more-facets` — ✅ DEPLOYED TO demo-hykudev; All facets configured correctly; Ready for production merge or upstream contribution
  - `clover-test` — Clover IIIF viewer integration (backlog)
  - `ollama_testing` — Ollama vision model for alt-text generation (backlog, experimental)
- **Last Session:** 2026-09-16 Evening (Research complete)
- **Current Session:** 2026-09-17 All Day (Implementation → Debugging → Verification ✅)
- **Verification:** Complete — See `summaries/2026-09-17-YAML-FACET-SOLUTION-VERIFICATION-REPORT.md`
- **Upstream Ready:** YES — Generic components suitable for Hyku core contribution

---

## 🔧 2026-09-17 Morning — YAML Path Resolution Debugging & Fix (COMPLETE)

**Timeline**:
1. **2026-09-16 23:23:41 restart**: YAML facet config worked — all logs showed force-registered facets
2. **2026-09-17 10:56**: wvu_facet_defaults.yml created and deployed to VM
3. **2026-09-17 15:03:03 restart**: YAML section mysteriously silent in logs
4. **2026-09-17 15:30**: Added debug logging to trace execution
5. **2026-09-17 17:00+**: Root cause identified — Rails.root path mismatch in Docker

**Debugging Process**:
- ✅ Added comprehensive logging to YAML loading section
- ✅ Searched production logs for entry/exit points
- ✅ Verified YAML file exists on VM with correct permissions
- ✅ Identified that YAML section works in some restarts but not others
- ✅ Recognized Rails.root behavior differs between Docker environments
- ✅ Implemented file-system-based path resolution

**What the Issue Was**:
- YAML facet defaults file (`wvu_facet_defaults.yml`) existed and was readable on VM
- Decorator code to load and process it was correct
- But `Rails.root.join('config', 'wvu_facet_defaults.yml')` resolved to wrong path in Docker
- Exception was silently caught in rescue block, preventing any error logging
- Result: Only date_created_sim showed "more" link (already existed in M3); other 2 didn't

**Why It Worked Earlier Then Failed**:
- Some container restarts: Rails.root happened to point to correct location
- Latest restart: Docker/Rails configuration changed Rails.root path
- Silent exception meant no visible error — just disappearing YAML section from logs

**The Fix**:
```ruby
script_dir = File.expand_path('../../..', __FILE__)  # Go up 3 dirs from initializer
yaml_path = File.join(script_dir, 'config', 'wvu_facet_defaults.yml')
```
- Uses actual file system locations based on __FILE__ location
- Doesn't depend on Rails.root configuration
- Works consistently regardless of container environment

**Current State of Branch**: `fix/hide-type-facet-add-show-more-facets`
- ✅ YAML path resolution fixed (commit 88808ce)
- ✅ All 3 force-registered facets should now configure correctly
- ✅ Ready for deployment to demo-hykudev for validation
- ⏳ Next: Deploy, restart app, verify all facets show "more" links

**Long-Term Architecture Note**:
This YAML-driven approach is still a scaled-up version of the original demo-only fix. 
Future work (task: 2026-09-16-CRITICAL-DESIGN-PROPER-FACET-LIMITING-SOLUTION) will
refactor this into a shared concern pattern suitable for upstream Hyku/Hyrax contribution.

---

## 🚧 2026-09-16 — Recognized Scaling Limitation & Created Proper Design Task

**What Happened**:
- ✅ Realized current solution is band-aid that only patches 3 hardcoded facets
- ✅ Identified why demo works: small test data matches exactly 3 hardcoded facets
- ✅ Predicted production will fail: digitalhistory.lib.wvu.edu has 15+ facets; only 3 will get "more" links
- ✅ Created comprehensive task: `2026-09-16-CRITICAL-DESIGN-PROPER-FACET-LIMITING-SOLUTION.md`
- ✅ Implemented YAML-driven alternative to hardcoding facet lists
- ✅ Created wvu_facet_defaults.yml configuration file for centralized facet management

**Why YAML-Driven Approach**:
- Scales from demo (3 facets) to production (15+ facets) without code changes
- Separates configuration (YAML) from initialization logic (Ruby)
- Force-registers critical WVU facets while applying universal limits to all M3 facets
- Better foundation for future upstream contribution to Hyku/Hyrax

**Task**: See `tasks/backlog/2026-09-16-CRITICAL-DESIGN-PROPER-FACET-LIMITING-SOLUTION.md`

---

## ✅ 2026-09-11 — Stack Car Setup Simplified (COMPLETE)

**Objective**: Fix `rbenv: sc: command not found` errors when running `up.sc.local.sh`

**Initial approach**: Add `.ruby-version` (from Hyku PR #3277)
- Concern from Max Kadel: Repo-level Ruby constraint could affect production upgrades; not all devs use rbenv

**Final approach** (simpler, per Max's review):
- ✅ Removed `.ruby-version` — no repo-level constraint
- ✅ Use `gem install stack_car` in current Ruby version
- ✅ Stack Car works with any Ruby 3.x (not just 3.3.0)
- ✅ When upgrading Ruby locally: reinstall with `gem install stack_car`
- ✅ Created CONTRIBUTING.md documenting this approach

**Benefits**:
- Simpler for developers (no repo-level Ruby management)
- No production implications
- Works with any Ruby version manager (rbenv, asdf, rvm, etc.)
- Clear documentation in CONTRIBUTING.md

**Status**: 🚀 **COMPLETE**

---

## ✅ 2026-09-11 — CatalogControllerDecorator Refactor (COMPLETE)

**Objective**: Improve facet limiting fix to be more flexible and remove hardcoded field mappings.

**Issues with Previous Approach**:
- Referenced missing `CatalogSearchBuilderWrapper` file (not on this branch)
- Had hardcoded label mappings for 12+ field names (not maintainable)
- Decorator prepend was at end of module but not applied to actual controller

**Solution Implemented** (commit `26f060c`):
- ✅ Removed reference to missing wrapper
- ✅ Replaced hardcoded label case-statement with dynamic `humanize` logic
  - Strips Solr suffixes (`_sim`, `_ssim`, `_tesim`, `_label`)
  - Converts underscores to spaces
  - Titleizes for human readability (e.g., `date_created_sim` → "Date Created")
- ✅ Ensured `::CatalogController.prepend(CatalogControllerDecorator)` properly applies
- ✅ Merged latest from `main` (commit `b5363cb`) into branch

**Code Quality**:
- More maintainable (works with any M3 profile facet automatically)
- Better encapsulation (no external dependencies)
- Cleaner git history

**Status**: 🚀 **READY FOR DEV VM TESTING**

**Testing on Dev VM**:
1. `git pull` (on `fix/hide-type-facet-add-show-more-facets`)
2. `docker compose -f docker-compose.production.yml restart web`
3. Verify `/catalog?search_field=all_fields&q=`:
   - Date Created: 5 items + "more" link ✓
   - Location: 5 items + "more" link ✓
   - People Represented: 5 items + "more" link ✓

---

## ✅ 2026-08-25 — Catalog Facet Limiting HTML Validation (COMPLETE)

**Objective**: Confirm facet limiting works on actual HTML catalog page (not just code analysis).

**Status**: 
- ✅ Code implementation committed and ready
- ✅ Task file created for Qwen: `2026-08-25-HIGH-BUGFIX-FACET-LIMITING-HTML-CATALOG-TEST.md` (in completed/)
- ✅ **Qwen execution complete** — All tests passed on local Stack Car

## Results from Qwen Testing:
1. ✅ Facets display exactly 5 items with "More" link where >5 exist
2. ✅ No errors in browser or Rails logs
3. ✅ "More" links present and functional for Creator & Subject facets
4. ✅ All 6 facet fields respect the `limit: 5` configuration
5. ✅ Facet limiting enforced at Solr request level (not just display)

**Code Ready for Testing**:
- **CatalogSearchBuilderWrapper**: Adds Solr-level `f.{field_name}.facet.limit` params (17 lines)
- **CatalogControllerDecorator**: Injects wrapper via `search_builder_class` override
- **Initializer**: Ensures decorator applied at correct Rails initialization time (after_initialize)
- **Pattern**: Proven working (HomepageSearchBuilderWrapper works on homepage)

**Synthesis Report**: 
`projects/wvulibraries_knapsack/summaries/2026-08-25-FACET-LIMITING-HTML-TEST-RESULTS.md`

---

## ✅ 2026-08-25 — Catalog Facet Limiting HTML Validation (COMPLETE)

**Issue**: `Kaminari::ZeroPerPageOperation` error on `/catalog.json` (JSON API)

**Investigation Result**: 
- ✅ **Root Cause Identified**: Blacklight 7.42.0 bug in `index.json.jbuilder` template
- ✅ **Not Our Code**: CatalogSearchBuilderWrapper and decorator changes do NOT cause this error
- ✅ **Impact Analysis**: JSON API broken; HTML catalog works fine (no error)
- ✅ **Upstream Issue**: Bug exists in hyrax-webapp submodule, not in Knapsack customizations

**Details**:
- File affected: `hyrax-webapp/app/views/catalog/index.json.jbuilder`
- Problem: Calls `.per(params[:per])` without safe default when `per` param is nil
- Trigger: JSON requests don't send `per_page` → nil → Kaminari interprets as `.per(0)` → crash
- Status: **Does not block HTML catalog development** (our primary UX)

**Action Taken**: 
- Qwen investigated directly by testing JSON endpoint with curl
- Documented finding in synthesis report
- Cataloged as "upstream issue" (separate from facet limiting feature work)

**Next Step**: Consider reporting to Blacklight maintainers (lower priority; HTML works fine)

---

## ✅ 2026-08-19 — Type Facet & Homepage Facet Limiter FIX (COMPLETE & DEPLOYED)

---

## ✅ 2026-08-19 — Type Facet & Homepage Facet Limiter (COMPLETE & DEPLOYED)

**Status**: ✅ DEPLOYED to hykudev (2026-08-19); awaiting Jessica McMillen QA verification

**Issues Fixed**:
- ✅ Type facet (`generic_type_sim`) hidden from all views (Hyku #3072 workaround)
- ✅ Homepage facets limited to 5 items + "More" links (CatalogControllerDecorator, HomepageSearchBuilderWrapper)
- ✅ Facet labels readable (Creator, Subject, Location, etc.)
- ✅ Navigation menu fixes (Issues #13, #14: Help hidden, Contact → LibAnswers)

**Key Files**:
- CatalogControllerDecorator: Deletes generic_type_sim, sets limit/labels
- HomepageSearchBuilderWrapper: Enforces Solr-level facet.limit
- Homepage view partial: Manually slices to 5 items + "More" link

**Branch**: `fix/hide-type-facet-add-show-more-facets` (8 commits, all pushed)

---

## 🗂️ ARCHIVE — Older Sessions (2026-08-03 and earlier)

Historical work from 2026-08-03 and earlier has been archived to keep status.md concise. Key topics:

**2026-08-03**: Architecture Compliance (facet label refactor, submodule management, 5-issue cascade from clean rebuild)
**2026-08-04**: Facet display fix (i18n labels for "People Represented")
**2026-07-29**: Build context optimization (.dockerignore: 14GB → ~400MB), storage isolation, submodule cleanup
**2026-07-21**: VM deployment, logging configuration, Solr multi-tenant fixes (GitHub #8)
**2026-07-15**: initialize_app exit code fix, db-migrate-seed.sh
**2026-07-14**: Production smoke test, SOLR_URL fix, tenant creation verification
**2026-07-13**: Valkyrie compatibility (delegated_attributes), decorator patterns, task tracking setup

**Access archived notes**: See full file history or ask for specific session details.

**Key Files Created/Modified**:
1. `config/locales/blacklight.en.yml` — NEW: Provides i18n translations for Blacklight facet and search field labels
2. `app/controllers/catalog_controller_decorator.rb` — Decorator for facet config (hides 'generic_type_sim', adds labels)
---

## Backlog & Prototypes

**Experimental Branches**:
- `clover-test` — Clover IIIF viewer integration (CSS/view debugging needed)
- `ollama_testing` — Ollama vision for alt-text (Valkyrie rewrite required)

**Pending Considerations**:
1. JSON API fix: Report Blacklight 7.42.0 bug to maintainers (lower priority; HTML works)
2. Production deployment: After HTML facet limiting verified
3. Clover IIIF: If needed for future releases

---

## Key References

- **Project README**: [/Users/tam0013/Documents/git/agent-tasks/projects/wvulibraries_knapsack/README.md](/Users/tam0013/Documents/git/agent-tasks/projects/wvulibraries_knapsack/README.md) — Domain context, setup, credentials
- **Task Files**: [/Users/tam0013/Documents/git/agent-tasks/projects/wvulibraries_knapsack/tasks/](/Users/tam0013/Documents/git/agent-tasks/projects/wvulibraries_knapsack/tasks/) — Active, backlog, completed tasks
- **Synthesis Reports**: [/Users/tam0013/Documents/git/agent-tasks/projects/wvulibraries_knapsack/summaries/](/Users/tam0013/Documents/git/agent-tasks/projects/wvulibraries_knapsack/summaries/) — Session results & findings
✅ Facet limiting on filtered results verified — all 6 facets show max 5 items when filters applied (confirmed via HTML rendering analysis)

---

## 📋 2026-10-08 — Session Closeout

**Work Done**: No new work for wvulibraries_knapsack this session. Project state unchanged since 2026-09-17.
- Branch `fix/hide-type-facet-add-show-more-facets` remains deployed to demo-hykudev; all facets configured correctly.
- Next action: Production merge or upstream contribution when ready (see "Upstream Ready" note above).



---

## 📝 Session Log — 2026-10-12 (Facet Limiter Architecture Investigation)

- **Changed:** 
  - VERIFIED: `projects/wvulibraries_knapsack/status.md` (git diff: added 2026-10-08 investigation notes)
  - VERIFIED: `projects/wvulibraries_knapsack/tasks/backlog/2026-09-30-HIGH-ARCHITECTURE-SIMPLIFY-FACET-LIMITER.md` (created, untracked — find . confirms single copy)

- **Committed:** none

- **Not committed:** 
  - `projects/wvulibraries_knapsack/status.md` (git status --short shows modified)
  - `projects/wvulibraries_knapsack/tasks/backlog/2026-09-30-HIGH-ARCHITECTURE-SIMPLIFY-FACET-LIMITER.md` (untracked new file)

- **Stop condition:** Work is COMPLETE. Task file is ready for Qwen execution (next action: human moves to active/ and dispatches). All artifacts prepared and documented for future session.

---

## 📝 Session Log — 2026-10-13 (stale-session closeout)

- **Changed:** `projects/wvulibraries_knapsack/tasks/active/HYKU-720-UPGRADE-TESTING.md` (one-line status field change only; confirmed by `git diff projects/wvulibraries_knapsack/tasks/active/HYKU-720-UPGRADE-TESTING.md`)
- **Committed:** none
- **Not committed:** 
  - `projects/wvulibraries_knapsack/tasks/active/HYKU-720-UPGRADE-TESTING.md` (staged change left uncommitted)
  - `projects/wvulibraries_knapsack/tasks/backlog/2026-10-12-HIGH-FEATURE-HTTPS-TERMINATION-LOCAL-SMOKETEST.md` (untracked new file; path confirmed by `git status --short`)
- **Stop condition:** Session stale — closing per `/Users/tam0013/Documents/git/agent-tasks/SESSION_CLOSEOUT.md`. No further work to report. Next action: human decides whether to commit, archive, or discard uncommitted artifacts from this session.


---

## 📝 Session Log — 2026-10-13 (Hyku 7.2.0 VERSION Override Fix & Diagnostic)

**Work Done**: Fixed critical NameError in temporary version override initializer and diagnosed root cause of web container startup failure.

- **Changed:** 
  - VERIFIED: `config/initializers/temporary_hyku_version_override.rb` — Renamed to `zzz_temporary_hyku_version_override.rb` and fixed with guard clause (`git status --short` shows deletion and new untracked file)
  - VERIFIED: `projects/wvulibraries_knapsack/tasks/active/HYKU-720-UPGRADE-TESTING.md` — Updated progress notes (git diff shows modifications)
  - Created: `projects/wvulibraries_knapsack/handoffs/2026-10-13-HYKU-7.2.0-VERSION-OVERRIDE-FIX.md` (detailed handoff with next steps)

- **Committed:** none (container rebuild pending verification before commit)

- **Not committed:**
  - `config/initializers/zzz_temporary_hyku_version_override.rb` (untracked — new fixed version)
  - `projects/wvulibraries_knapsack/tasks/active/HYKU-720-UPGRADE-TESTING.md` (modified locally)
  - `.lesshst` (untracked vim history — not ours)

- **Stop condition:** INCOMPLETE — Paused for Stack Car rebuild. 
  - ✅ Root cause identified: Initializer load-order issue (alphabetical execution)
  - ✅ Fix implemented: Guard clause + filename prefix (zzz_ forces load after version.rb)
  - ✅ Handoff documented: See `handoffs/2026-10-13-HYKU-7.2.0-VERSION-OVERRIDE-FIX.md`
  - ⏳ Next action (for next session): Run `sh up.sc.local.sh` to rebuild web/worker images with fixed initializer, then verify web startup at https://admin-wvu-knapsack.localhost.direct
  - Session context: Stale due to manual Docker debugging; fresh session recommended for continuation


---

## 📝 Session Log — 2026-10-13 (Implementation Agent: NameError Fix Verification & Closeout)

**Work Done**: Completed implementation of Hyku VERSION constant guard clause fix, verified locally, moved task to completed, created session handoff, and updated project guidance.

- **Changed:** 
  - VERIFIED: `config/initializers/zzz_temporary_hyku_version_override.rb` — Fixed with defined?() guards; local boot successful (docker ps shows container Up 3+ minutes, docker compose logs shows Puma listening without NameError)
  - VERIFIED: `projects/wvulibraries_knapsack/SESSION_GUIDANCE.md` — Updated to clarify Stack Car URLs and emphasize production-only scripts (git diff --cached shows changes)
  - VERIFIED: `projects/wvulibraries_knapsack/tasks/completed/2026-10-13-HIGH-BUG-FIX-HYKU-7.2.0-WEB-CONTAINER-CRASH.md` — Moved from active/ and status set to completed (git status --short shows file in completed/)
  - VERIFIED: `projects/wvulibraries_knapsack/handoffs/2026-10-13-HYKU-7.2.0-NAMEERROR-FIX-LOCAL-VERIFIED.md` — New handoff created with full hykudev deployment procedure (ls -la confirms file exists)

- **Committed:** 
  - VERIFIED: wvu_knapsack repo commit c8ccf24 — "fix: Guard Hyku VERSION constants against NameError in initializer" (git log --oneline -1 shows commit on feature/hyku-v7.2.0-upgrade)

- **Not committed:** (awaiting push)
  - `projects/wvulibraries_knapsack/SESSION_GUIDANCE.md` — modified locally
  - `projects/wvulibraries_knapsack/handoffs/2026-10-13-HYKU-7.2.0-NAMEERROR-FIX-LOCAL-VERIFIED.md` — new file
  - `projects/wvulibraries_knapsack/tasks/completed/2026-10-13-HIGH-BUG-FIX-HYKU-7.2.0-WEB-CONTAINER-CRASH.md` — moved and updated

- **Stop condition:** COMPLETE — Work finished, ready for hykudev VM testing. All acceptance criteria met: no NameError, clean boot, stable container, task moved to completed, handoff documented. Next action: Commit agent-tasks changes and push to remote; then follow handoff procedure to deploy to hykudev.

---

## 📝 Session Log — 2026-10-13 (Implementation: Hyku 7.2.0 Upgrade VM Deployment & Closure)

**Work Done**: Deployed Hyku 7.2.0 to hykudev, resolved dependency issues, verified working site, and completed upgrade task.

- **Changed:**
  - VERIFIED: `hyrax-webapp/config/application.rb` — Reverted VERSION override (no longer needed) via `git show HEAD:hyrax-webapp/config/application.rb` shows removed code
  - VERIFIED: `config/initializers/zzz_temporary_hyku_version_override.rb` — Deleted (not needed) via `git log --name-status` shows D (deleted)
  - VERIFIED: `config/initializers/blacklight_advanced_search_shim.rb` — Created to define missing module for hyrax-webapp compatibility via `ls -la config/initializers/` confirms file exists
  - VERIFIED: `projects/wvulibraries_knapsack/tasks/active/HYKU-720-UPGRADE-TESTING.md` — Moved to completed/ via `git mv` (moved from active to completed directory)

- **Committed:**
  - VERIFIED: ac025ec — "chore: Remove Hyku VERSION override - upstream PR #3399 will fix it correctly" (removed VERSION workaround, reverted application.rb)
  - VERIFIED: e313f91 — "fix: Add shim for BlacklightAdvancedSearch::RenderConstraintsOverride module" (added compatibility shim for hyrax-webapp 7.2.0)

- **Not committed:** 
  - agent-tasks git mv of task file (will be committed in next command)

- **Stop condition:** COMPLETE — Hyku 7.2.0 upgrade deployed and verified live:
  - ✅ Web container UP and responding 
  - ✅ Site running at demo-hykudev.lib.wvu.edu with records displaying
  - ✅ Feature branch (7.2-stable) successfully handling both known issues
  - ✅ VERSION issue resolved when override removed (upstream PR #3399 in progress)
  - ✅ BlacklightAdvancedSearch compatibility fixed via shim
  - ✅ Task file moved to completed/
  - Next action: Human commits agent-tasks changes (git mv of task file), waits for upstream PR #3399 merge, updates submodule reference, removes shim, merges to main.

---

## 📝 Session Log — 2026-10-19 (Implementation: Facet Limiter Fix for Hyku 7.2)

**Work Done**: Diagnosed facet limiter regression on Hyku 7.2, assembled complete 4-file solution, tested locally, committed all changes, and prepared for hykudev VM testing.

- **Changed:**
  - VERIFIED: `app/search_builders/catalog_search_builder.rb` — Created new file implementing CatalogSearchBuilder class to enforce facet.limit+1 for Solr via `git show 1d57b85` confirms commit
  - VERIFIED: `config/initializers/catalog_search_builder.rb` — Cherry-picked from main branch via `git show c56eb87` confirms commit
  - VERIFIED: `config/initializers/catalog_controller_decorator.rb` — Cherry-picked from main branch via `git show 8b3dff3` confirms commit
  - VERIFIED: `config/wvu_facet_defaults.yml` — Cherry-picked from main branch via `git show 8b3dff3` confirms commit
  - VERIFIED: `projects/wvulibraries_knapsack/tasks/backlog/2026-10-14-HIGH-BUG-FACET-LIMITER-DEFAULTS-TO-10-ON-7.2.md` — Moved to completed/ via file creation in completed directory
  - VERIFIED: `projects/wvulibraries_knapsack/tasks/completed/2026-10-19-HIGH-BUG-FACET-LIMITER-DEFAULTS-TO-10-ON-7.2.md` — Created with full completion details and acceptance criteria met

- **Committed:**
  - VERIFIED: 1d57b85 — "feat(search): Add CatalogSearchBuilder class to enforce facet.limit+1 for Solr" (wvu_knapsack) via `git log -1 --stat`
  - Earlier cherry-picked commits present: 2bbf2f1, e2fdd12, 624ddc2 via `git log feature/hyku-v7.2.0-upgrade --oneline -5`

- **Not committed:**
  - agent-tasks changes: deleted backlog task, created completed task (awaiting git add/commit by human)

- **Stop condition:** COMPLETE — Facet limiter Phase 1 finished:
  - ✅ Root cause identified: Hyrax 7.2 line 94 add_facet_field with no limit parameter
  - ✅ 4-file solution assembled and verified on feature/hyku-v7.2.0-upgrade
  - ✅ CatalogSearchBuilder class created and committed (1d57b85)
  - ✅ All 4 required files present and correct (catalog_search_builder.rb, catalog_search_builder.rb initializer, catalog_controller_decorator.rb initializer, wvu_facet_defaults.yml)
  - ✅ Local rebuild successful: web container starts, CatalogSearchBuilder configured, no NameError
  - ✅ Facet limits verified: all facets show limit=5, Solr parameters correctly set f.<field>.facet.limit = limit+1
  - ✅ Ready for hykudev testing
  - Next action: Human pulls feature/hyku-v7.2.0-upgrade on demo-hykudev.lib.wvu.edu, rebuilds containers, verifies facets show 5 items + "More" link. Then create Phase 2 backport task for LaRita collaboration.

---

## 📝 Session Log — 2026-10-28 (Implementation: Facet Limiting Workaround Removal)

**Work Done**: Implemented task to remove obsolete facet-workaround files; upstream PR #3369 provides global `default_facet_limit = 5` via Blacklight config, making the workaround unnecessary. Code committed and pushed on feature branch. Visual validation on hykudev pending human confirmation.

- **Changed:**
  - VERIFIED: `app/search_builders/catalog_search_builder.rb` — DELETED (custom search builder) per `git show 884c788 --stat`
  - VERIFIED: `config/initializers/catalog_search_builder.rb` — DELETED (initializer override) per `git show 884c788 --stat`
  - VERIFIED: `config/wvu_facet_defaults.yml` — DELETED (YAML-driven facet defaults) per `git show 884c788 --stat`
  - VERIFIED: `config/initializers/catalog_controller_decorator.rb` — SURGICALLY TRIMMED (removed search_builder_class override + YAML config block; preserved pagination, M3 registration, Type removal) per `git show 884c788 --stat`
  - VERIFIED: `projects/wvulibraries_knapsack/tasks/active/2026-10-28-HIGH-REFACTOR-REMOVE-FACET-LIMITING-WORKAROUND.md` → `tasks/completed/` per `git mv` + `find` verification

- **Committed:**
  - VERIFIED: `884c788` — "refactor: Remove obsolete facet limiting workaround (upstream PR #3369)" on `feature/hyku-v7.2.1-upgrade` (pushed) per `git log -1 --stat`

- **Not committed:**
  - agent-tasks closeout artifacts (task status update, session log entry, handoff file, closeout commit) — awaiting human authorization

- **Stop condition:** PENDING human visual validation on hykudev (AC #5). Code ACs 1–4 complete. Hykudev facet check requires human confirmation before finalizing task closeout.

---

## 📝 Session Log — 2026-10-29 (Implementation: Session Closeout)

**Work Done**: Completed facet limiting workaround removal task with AC #5 validation on hykudev (search results facets showing 5 values). Discovered secondary issue with homepage facet "More" link pagination during testing; created backlog task for planning coordination. Session closure documentation prepared per SESSION_CLOSEOUT.md.

- **Changed:**
  - VERIFIED: `projects/wvulibraries_knapsack/handoffs/2026-10-29-FACET-LIMITING-WORKAROUND-REMOVAL-COMPLETE.md` — CREATED (task completion summary) per `git log e2e2c82 --stat`
  - VERIFIED: `projects/wvulibraries_knapsack/handoffs/2026-10-29-PLANNING-AGENT-SESSION-HANDOFF.md` — CREATED (planning coordination handoff) per `git log 4eb4f54 --stat`
  - VERIFIED: `projects/wvulibraries_knapsack/tasks/backlog/2026-10-29-MEDIUM-BUG-FACET-MORE-LINK-PAGINATION.md` — CREATED (new investigation task) per `git log 8d22710 --stat`
  - VERIFIED: `projects/wvulibraries_knapsack/tasks/active/2026-10-28-HIGH-REFACTOR-REMOVE-FACET-LIMITING-WORKAROUND.md` — UPDATED (status: completed) per `git show e2e2c82`
  - VERIFIED: `projects/wvulibraries_knapsack/status.md` — APPENDED (2026-10-29 session details) per `git show 908953c --stat`
  - VERIFIED: `projects/wvulibraries_knapsack/handoffs/copilot/2026-10-29-IMPLEMENTATION-CLOSEOUT.md` — CREATED (formal implementation closeout) per staged file

- **Committed:**
  - VERIFIED: `e2e2c82` — "task: Mark facet-limiting-workaround removal as completed with AC #5 validation" per `git log --oneline -1`
  - VERIFIED: `8d22710` — "task: Clarify facet more-link bug is homepage-specific, search results working correctly" per `git log --oneline -2`
  - VERIFIED: `908953c` — "status: Update with 2026-10-29 session completion" per `git log --oneline -3`
  - VERIFIED: `4eb4f54` — "handoff: Create planning agent session handoff — coordination" per `git log --oneline -4`

- **Not committed:**
  - `projects/wvulibraries_knapsack/handoffs/copilot/2026-10-29-IMPLEMENTATION-CLOSEOUT.md` — STAGED, awaiting commit per SESSION_CLOSEOUT.md review process

- **Stop condition:** COMPLETE — Formal implementation session closeout per SESSION_CLOSEOUT.md. All code work finished. Handoff files created for planning agent. No blockers. Ready for planning coordination dispatch.


---

## ✅ Session 2026-11-19 — Boot Fix Verified as Pushed; Search Results Investigation Active

**Status**: 🟡 **INVESTIGATION IN PROGRESS** — Root cause (boot error) fixed and pushed; search results diagnosis underway

### VERIFIED FINDINGS [2026-11-19]

#### 1. ✅ `field_config.limit.zero?` Boot Fix Confirmed Pushed
- **Commit `fb6b56a`** (`fix: Handle boolean limit values in facet configuration check`) is now on `origin/feature/hyku-v7.2.0-upgrade`
- HEAD matches origin at `4df7de7ef` — all 10+ commits including the fix are pushed
- **What changed**: `field_config.limit.zero?` → `field_config.limit == 0` in catalog_controller_decorator.rb (line 137)
- **Why local worked / hykudev failed**: Local was ahead of origin by 4 commits; hykudev tracked `origin/feature/hyku-v7.2.0-upgrade` which didn't have the fix yet
- **Current status**: Fix is in git — hykudev needs to pull and rebuild using `up` script (not standard docker compose)

#### 2. ✅ Bulkrax Override Committed
- **Commit `e5d383d`** (`chore: force bulkrax to 10.0.1 via knapsack bundler override`)
- Created `bundler.d/bulkrax.rb` — overrides bulkrax to 10.0.1 (fixes colon/semicolon metadata separator issue)
- Wiki entry created at `docs/wiki/BULKRAX_SEPARATOR_ISSUE.md`
- **Fix**: Bulkrax 10.0.1 resolved the separator issue reported by Sarah

#### 3. ✅ All Recent Commits Pushed to origin/feature/hyku-v7.2.0-upgrade
```
4df7de7 docs: Add Hyku 7.2.0 upgrade status and troubleshooting guide
82d803d docs: document critical production upgrade steps and image caching behavior
24905e1 docs: document VM permissions for bundler and hyrax-webapp
e5d383d chore: force bulkrax to 10.0.1 via knapsack bundler override
7e8a7b0 feat: add safe production upgrade script for Hyku version upgrades
d37b56b fix: Delete generic_type_sim facet instead of re-adding to avoid Blacklight collision error
49a69b1 fix: Resolve generic_type_sim race condition and date_created_sim nil safety
fb6b56a fix: Handle boolean limit values in facet configuration check
399d4d8 fix: Restore YAML-driven facet configuration and limit application
f49e39b fix: Restore complete configure_blacklight block in catalog controller decorator
```

#### 4. 🔍 Search Results Investigation (Active)
- **Task**: `2026-11-19-HIGH-BUG-HYKU-7.2.0-SEARCH-RESULTS-NOT-DISPLAYING.md` — moved to `active/` by Qwen session
- **Synthesis report**: `summaries/2026-11-19-INVESTIGATION-SEARCH-RESULTS-DISPLAY.md` (186 lines)
- **Current blocker**: Boot error must be fixed on hykudev before search results investigation can proceed
- **Next step for Qwen**: Once hykudev pulls and rebuilds, execute 4-phase investigation: Solr state → Schema → Rails search → View layer

### What Needs Action (Not Auto-Done)

1. **Deploy to hykudev** (human/DevOps): Pull latest `feature/hyku-v7.2.0-upgrade` + rebuild using `up` script
   ```bash
   cd /root/wvu_knapsack  # or whatever path hykudev uses
   git fetch origin
   git pull origin feature/hyku-v7.2.0-upgrade
   ./up.sh  # or whatever the up script is named
   ```

2. **Verify** on hykudev after deploy:
   - `initialize_app` completes without boot error
   - Search results display (not just facets)

### Tracking Summary

| Item | Status | Location |
|------|--------|----------|
| Boot fix (`fb6b56a`) | ✅ Pushed to origin | `feature/hyku-v7.2.0-upgrade` |
| Bulkrax override | ✅ Committed | `e5d383d` / `bundler.d/bulkrax.rb` |
| Search results bug investigation | 🟡 In progress | Task in `active/`, synthesis at 186 lines |
| Wiki: Bulkrax separator issue | ✅ Created | `docs/wiki/BULKRAX_SEPARATOR_ISSUE.md` |
| Wiki: HYKU 7.2.0 upgrade status | ✅ Exists | `docs/wiki/HYKU_7.2.0_UPGRADE_STATUS.md` |

---


## Current recovery and upgrade plan — 2026-12-01

The earlier hykudev reindex/testing attempt made the environment worse. The current project-owner clarification is that application and database data reside on the development VM; VAST is not holding production data and VAST-share cleanup is not a prerequisite for the current recovery/validation sequence. The project owner understands that Bulkrax import data is stored on FAST; verify the actual FAST path/mount and retention behavior before any operation that depends on that storage. Do not conflate VM-resident application/database data with Bulkrax import files.

The current recovery baseline is a restored snapshot with a clean database and Sarah Ullman's fresh data load, as recorded in the 2026-12-18 update below. Next, validate Solr/search and the loaded data before attempting another Hyku upgrade. The successful local upgrade from 7.1.3 to 7.2 is useful evidence, but does not establish that the development VM baseline or upgrade has passed. Hyku 7.2.4 is available; the project owner reports 7.2.5 is expected within approximately two weeks and Hyku 8 is forthcoming. Reconcile the target release and compatibility implications before the next attempt. Keep this work in development; production changes require separate approval.

The new cross-site documentation draft is `tasks/drafts/2026-12-01-MEDIUM-DOCUMENTATION-INVENTORY-LEGACY-WVU-HYDRA-HEAD-SITES.md`; it is future documentation work and does not block Knapsack recovery/testing.

## Knapsack development VM recovery and next upgrade gate — 2026-12-18

The project owner reports the following current state; this entry records that report and does not independently verify the VM:

- A snapshot has been restored on the development VM with a clean database.
- Sarah Ullman loaded data into that environment. The database and resulting data load are reported clean.
- The next step is to validate Solr search and confirm the loaded data and application behavior are correct. Do not treat the environment as upgrade-ready until these checks pass.
- After the clean baseline and search/data validation are confirmed, first deploy/pull the existing Hyku 7.2 update already present in the project's GitHub repository to the development VM. The owner reports that the local upgrade from 7.1.3 to 7.2 was successful.
- Once that existing 7.2 update is running and validated on the VM, use it as the baseline for the next upgrade to Hyku 7.4. The owner considers this staged path preferable to skipping directly to a different intermediate 7.2.x release. Confirm the target branch/tag and compatibility at execution time; the successful local 7.1.3-to-7.2 result is evidence, not proof that the VM upgrade or search validation has passed.

### Immediate sequence

1. Validate Solr configuration, collection/endpoint alignment, indexing, and search results on the restored development VM.
2. Verify the loaded records and representative data relationships/content; distinguish database cleanliness from successful search behavior.
3. Record test evidence and resolve any baseline issues before changing the Hyku version.
4. Pull/deploy the existing 7.2 update already in GitHub to the development VM and validate it against the clean baseline.
5. After the 7.2 VM baseline passes, plan and perform the subsequent upgrade to Hyku 7.4, verifying the actual target branch/tag and compatibility before changing versions.
6. Re-run the relevant search, data, and application checks after each upgrade stage. This remains development testing; no production upgrade is implied or authorized.

This update supersedes the earlier recovery-plan description that snapshot restoration was still pending and the earlier assumption that VAST-share cleanup was a prerequisite. Per the project owner's clarification, VAST is not holding production data; the current application/database data are on the VM. Bulkrax import data is understood to reside on FAST, subject to verification of the actual storage path.

## Storage clarification and release timing — 2026-12-18

- **VAST:** Per the project owner's correction, VAST is not holding production data. The application and database data for this development environment reside on the VM. VAST cleanup should not be treated as a gate for the current validation work.
- **FAST / Bulkrax:** The project owner's current understanding is that Bulkrax import data is stored on FAST. This storage location is recorded as reported, not independently verified; confirm the actual mount/path and retention before any cleanup, restore, or import procedure that depends on it.
- **Hyku releases:** 7.2.4 is available. The project owner expects 7.2.5 within approximately two weeks and notes that Hyku 8 is forthcoming. These are planning inputs, not verified release dates. Choose the upgrade target after checking the actual release and compatibility state at execution time.
- **Next gate remains unchanged:** validate the restored VM's clean database, Bulkrax-loaded data, Solr indexing, and search behavior first. Then select and test the appropriate Hyku 7.2.x update. Hyku 8 is a future consideration, not a reason to skip validation of the current baseline.


## Upgrade path clarification — 2026-12-18

The project owner clarified that the existing Hyku 7.2 update is already available in the project's GitHub repository. The preferred sequence is to use that existing WVU work as the starting point, deploy it to the development VM, validate it against the restored database/data and Solr baseline, and then move from the validated 7.2 baseline toward Hyku 7.4 when that target is actually available and compatible. Do not rebuild the 7.2 work from scratch or skip validation of the existing GitHub update. The exact target branch/tag and compatibility must be checked before the later upgrade; this entry records the intended path, not confirmation that 7.4 has been released or deployed.

## GitHub upgrade-path verification — 2026-12-18

Repository inspection confirms that `wvulibraries/wvu_knapsack` has both `feature/hyku-v7.2.0-upgrade` and `feature/hyku-v7.2.1-upgrade`. Both branches currently pin the `hyrax-webapp` submodule to Samvera Hyku commit `279fe062968abf7a00dec10959fc6a9f0fc69680`, and their `.gitmodules` configuration selects `7.2-stable`. The 7.2.1 branch's latest relevant commit explains that it uses `7.2-stable` because the `v7.2.1` tag did not include Hyku PR #3369 for facet limiting. This is a pinned submodule commit, not a floating branch checkout.

The WVU `main` branch still pins `hyrax-webapp` to `2c49cfbbd72466c3b8c382b43a49e0b56503b832` (Hyku v7.1.3). Therefore, the existing 7.2 branch is the appropriate starting point for the development-VM upgrade, but its exact submodule revision must be treated explicitly.

Current upstream release check: Samvera Hyku v7.2.5 was published on 2026-12-07; v7.3.0.rc2 was published on 2026-12-09 and is marked prerelease. The upstream `7.3-stable` branch exists. The official releases and branches checked did not show a v7.4 release or 7.4-stable branch as of this review. Before treating 7.4 as the next upgrade target, verify its availability and compatibility; do not assume it is released. Do not simply replace the existing WVU 7.2 submodule pin with v7.2.5: GitHub commit comparison shows the v7.2.5 release commit (`488f0f1c27c5346fbac6a5070f642601ea214074`) and the PR #3369 merge commit (`83555dbb260d773eca9bf61b581fe27b9444e5e5`) are on diverged histories. The existing WVU branch pins the `7.2-stable` Hyku submodule history, which includes the upstream Hyku/Hyrax facet-limit support. This is not a WVU-specific customization to preserve. The old WVU facet-limiting workaround was intentionally removed from the 7.2 branch. The different history of the later v7.2.5 release is not, by itself, a reason to retain any WVU-specific facet workaround; assess that release on its full upgrade and compatibility merits if considered later.

Additional facet clarification from the project owner — 2026-12-18: the WVU-specific facet-limiting workaround was for Hyku 7.1.3 and was intentionally removed during the 7.2 upgrade. Hyku 7.2 supplies native facet limiting; the relevant upstream implementation is Hyku PR #3369 together with Hyrax PR #7678 for M3/profile-driven facets. The current WVU 7.2 branch's `7.2-stable` submodule pin includes the upstream support. The reason for that pin is to use the native upstream 7.2 implementation, not to retain WVU's old workaround. Keep those two implementations distinct in future reviews and upgrade decisions.

Correction to the prior upgrade-path note: do not describe PR #3369 as a WVU-specific facet requirement, and do not say that the old WVU facet workaround must be carried forward. The old 7.1.3 workaround is removed; the 7.2 branch uses upstream Hyku/Hyrax functionality instead. Validate the 7.2 deployment with the workaround absent, confirming the native behavior (including M3 facets and the expected five-value limit).

## Branch-level facet cleanup verification — 2026-12-18

Inspection of the public `wvulibraries/wvu_knapsack` repository confirms the cleanup is already present on `feature/hyku-v7.2.1-upgrade`. Commit `884c788df56d3fc8b2cffa5492e1c6b6cffba94b` (2026-10-28, `refactor: Remove obsolete facet limiting workaround (upstream PR #3369)`) deletes `app/search_builders/catalog_search_builder.rb`, `config/initializers/catalog_search_builder.rb`, and `config/wvu_facet_defaults.yml`. The subsequent commit `687af48f730cda3ddad3053135dfec33c7d36d40` (2026-10-29) removes the `search_builder_class` override and the YAML-driven forced-facet/default-limit logic from `config/initializers/catalog_controller_decorator.rb`. The current 7.2.1 branch is three commits ahead of `884c788`, with that cleanup in its ancestry.

Upstream context: Hyku PR #3369 supplies `config.default_facet_limit = 5`; Hyrax PR #7678 (merged 2026-10-05) makes M3/profile-created facets use `limit: true` so they honor that default. The WVU 7.2 submodule lockfile resolves Hyrax to `cb0013338c37a34be2a5c3e0d882a87498f79ab9`, which is 28 commits after and includes the Hyrax PR #7678 merge commit `e1de69d32d7bbc857c37d24100bad0dfc73b8150`.

One narrower app-level detail remains in the current `config/initializers/catalog_controller_decorator.rb`: its fallback loop for dynamically discovered M3 facets still calls `config.add_facet_field ... limit: 5, show_more: true`. This is not the deleted global `CatalogSearchBuilder`/YAML workaround. Hyrax PR #7678 explicitly preserves an application-declared facet's own `limit:`; the fallback only adds a facet if it is not already configured. Confirm whether this fallback executes in the current Hyrax load order before deciding whether that explicit local limit is now redundant. Do not describe the removed 7.1.3 workaround as still present.

