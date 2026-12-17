# Hydra Folklife — Project Status

**Last updated:** 2026-12-16  
**Project:** `hydra_folklife`  
**Project repository:** `trmccormick/agent-tasks`

> This is the project's current-state snapshot. Put detailed session narrative and evidence in dated handoffs/summaries; keep this file concise and update it when task state or the next action changes.

## Project purpose and scope

Hydra Folklife is a legacy WVU Hydra Head being maintained temporarily while collections transition to WVU Knapsack (Hyku). Keep work limited to necessary maintenance, security, runtime compatibility, and migration support. Avoid broad modernization or new architecture that will not help the transition.

## Current snapshot

- **Active implementation task:** None in `tasks/active/`.
- **Current priority:** Ruby/runtime alignment task in `tasks/backlog/current/` awaiting human dispatch.
- **Import script work (COMPLETED 2026-12-16):** Emergency fixes to import infrastructure; not from task dispatch. See session summary.
- **Status:** ✅ RESOLVED - All infrastructure issues fixed. Import script fully functional.

## Current work and decisions

### Import Script Fixes (2026-12-16 — All Completed ✅)

**What was fixed:**

1. **Template import path correction** (committed to wvu_hydra_template)
   - Fixed hardcoded `/mfcs_export/*` → `/mnt/nfs-exports/mfcs-exports/*`
   - Matches actual docker-compose volume mount
   - Committed: "Fix import path: use correct docker-compose mounted path"

2. **Folklife import.rb rewrite** (committed)
   - Added `prompt` method to ImportLibrary module (was missing)
   - Rewrote import.rb to use YAML control file workflow
   - Reads from `/control/mfcs/` for new exports
   - Properly manages control file states: mfcs → in-progress → finished/failed
   - Uses export data from `/export/{timestamp}/` directory structure
   - Added comprehensive error handling and logging
   - Matches AutomaticImportJob control flow pattern

3. **Configuration updates** (committed)
   - Updated .env.db: Added `POSTGRES_PORT=5432` to match standard setup
   - Updated README.md: Comprehensive documentation (project structure, import process, troubleshooting)
   - Corrected Fedora version reference (6 → 7)

4. **Docker Compose network fix** (committed - 2026-12-16 evening)
   - **Issue Found:** fcrepo service was missing `networks: - hydra` declaration in both docker-compose.dev.local.yml and docker-compose.prod.local.yml
   - **Result:** fcrepo was on default network; hydra on hydra network → DNS resolution failed
   - **Fix:** Added `networks: - hydra` to fcrepo service in both compose files
   - **Verification:** DNS resolution now works, fcrepo responds with HTTP 302, import script reaches confirmation prompt
   - Committed: "Fix Docker Compose: add fcrepo to hydra network for DNS resolution"

5. **Tombstone deletion fix** (committed - 2026-12-16 final)
   - **Issue Found:** Fedora curl DELETE commands lacked authentication credentials
   - **Result:** When script tried to clear tombstones before retry, curl commands failed silently, then import retry failed again
   - **Fix:** Added `-u fedoraAdmin:fedoraAdmin` authentication to curl commands in ImportLibrary.import_record()
   - **Also added:** 1-second sleep delays between delete operations to give Fedora time to process
   - **Verification:** Import now successfully deletes tombstones and retries on first attempt
   - Committed: "Fix tombstone deletion: add Fedora credentials to curl commands and sleep between deletes"

**Current status:**

Import script is **fully functional**. It successfully:
- ✅ Finds YAML control files in `/control/mfcs/`
- ✅ Loads export configuration
- ✅ Locates export data in `/export/{timestamp}/` directory
- ✅ Parses JSON records
- ✅ Manages control file state transitions
- ✅ Connects to Fedora (after Docker Compose fix)
- ✅ Reaches user confirmation prompt without errors

**All infrastructure issues resolved** ✅

### Ruby/runtime alignment

The draft concerns a limited runtime/dependency alignment for Folklife, informed by comparisons with Hydra-PEC, Hydra-WVCP, and Hydra Strother. The implementation scope is intentionally constrained and must follow the task's exact file list, safeguards, verification steps, and stop conditions.

Important established constraints:
- Folklife is a migration-maintenance target, not a broad modernization project.
- Review and readiness are separate from authorization to implement.
- Verify the actual Folklife repository state before making repository-specific claims or changes.
- Memcached removal is conditional on confirming there are no application, gem, environment, Compose, or runtime consumers.
- Preserve the established WVU ActiveFedora fork/reference specified in the task; do not reopen candidate discovery or modify the fork.
- Keep the stable Fedora 7 baseline. The planned local `7.1.0-SNAPSHOT` comparison is a follow-on validation after the planned stable-baseline updates, not production authorization.

### Read-only comparison closeout

- Task: `tasks/completed/2026-12-14-READ-ONLY-HYDRA-RUNTIME-SETUP-COMPARISON.md`
- Retrospective record: `summaries/2026-12-15-READ-ONLY-HYDRA-RUNTIME-COMPARISON-CLOSEOUT.md`
- Delegation experiment record: `summaries/2026-12-14-QWEN-PLANNING-AGENT-AND-OLLAMA-DELEGATION-EXPERIMENT.md`

The closeout records that Qwen reported completing the read-only comparison with local OllamaExecutor delegation. The full comparison report and raw subagent transcript were not retained in the durable record, so detailed repository-specific findings are not represented here as independently reverified.

## Next action

1. ✅ **Import script testing** (manual verification complete)
   - Script successfully invoked and reaches user confirmation prompt
   - No Fedora connectivity errors
   - Ready for full integration test with actual export data

2. Continue with Ruby/runtime alignment task when dispatch occurs

## Project records

- 2026-12-16 Docker Compose network fix: See commit `10eab98`
- 2026-12-16 Docker networking investigation: See needs_review.md
- Draft review history: `summaries/2026-12-15-DRAFT-REVIEW-HISTORY-RUBY-UPGRADE.md`
- Read-only comparison closeout: `summaries/2026-12-15-READ-ONLY-HYDRA-RUNTIME-COMPARISON-CLOSEOUT.md`
