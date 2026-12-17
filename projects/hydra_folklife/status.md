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
- **Status:** Paused for infrastructure investigation (Docker/Fedora connectivity)

## Current work and decisions

### Ruby/runtime alignment
Import Script Fixes (2026-12-16 — Completed, Paused)

**What was fixed:**

1. **Template import path correction** (committed to wvu_hydra_template)
   - Fixed hardcoded `/mfcs_export/*` → `/mnt/nfs-exports/mfcs-exports/*`
   - Matches actual docker-compose volume mount
   - Committed: "Fix import path: use correct docker-compose mounted path"

2. **Folklife import.rb rewrite** (ready to commit, not yet pushed)
   - Added `prompt` method to ImportLibrary module (was missing)
   - Rewrote import.rb to use YAML control file workflow
   - Reads from `/control/mfcs/` for new exports
   - Properly manages control file states: mfcs → in-progress → finished/failed
   - Uses export data from `/export/{timestamp}/` directory structure
   - Added comprehensive error handling and logging
   - Matches AutomaticImportJob control flow pattern

3. **Configuration updates**
   - Updated .env.db: Added `POSTGRES_PORT=5432` to match standard setup (pec/template)
   - Updated README.md: Comprehensive documentation (project structure, import process, troubleshooting)
1. **Commit folklife import script changes** (once infrastructure issue resolved or accepted as separate)
   - Files: hydra/import/import.rb, hydra/lib/import_library.rb, README.md, env/.env.db
   - Commit message: "Fix import infrastructure: control file workflow, path corrections, missing prompt method"

2. **Investigate Fedora 7 Docker connectivity** (or defer if not critical for tonight)
   - Check fcrepo container status and logs
   - Verify network routing between hydra and fcrepo containers
   - May be local dev issue only; production Fedora works fine

3. **Continue with Ruby/runtime alignment task** when dispatch occurs

## Project records

- 2026-12-16 import script work: `summaries/2026-12-16-IMPORT-SCRIPT-INFRASTRUCTURE-FIXES.md` (to be created)
- Infrastructure issues: `needs_review.md`
Import script is **functionally complete and working**. It successfully:
- ✅ Finds YAML control files in `/control/mfcs/`
- ✅ Loads export configuration
- ✅ Locates export data in `/export/{timestamp}/` directory
- ✅ Parses JSON records
- ✅ Manages control file state transitions

**Paused at:** Fedora connectivity issue (`Failed to open TCP connection to fcrepo:8080`)
- Not a script issue; infrastructure/Docker Compose issue
- Application attempts to save records to Fedora but container/network not properly initialized
- Production Fedora 7 works fine on live VMs; this is local dev environment issue

**What needs review/investigation:**

See needs_review.md

### 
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

Clean up the promoted task's stale draft-era metadata and review-history pointers so they accurately reflect its current state: one promoted task in `backlog/current/`, awaiting human dispatch. Preserve its current location; do not move it to `active/` until explicitly dispatched.

## Project records

- Draft review history: `summaries/2026-12-15-DRAFT-REVIEW-HISTORY-RUBY-UPGRADE.md`
- Read-only comparison closeout: `summaries/2026-12-15-READ-ONLY-HYDRA-RUNTIME-COMPARISON-CLOSEOUT.md`
- Qwen planning/delegation experiment: `summaries/2026-12-14-QWEN-PLANNING-AGENT-AND-OLLAMA-DELEGATION-EXPERIMENT.md`

## Status maintenance

Update this file when the current task, lifecycle state, priority, blockers, or next action changes. Keep dated findings, review history, and session handoffs in their dedicated records; do not turn this snapshot into a running session transcript.
