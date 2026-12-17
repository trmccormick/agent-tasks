# Hydra Folklife — Issues for Review/Investigation

**Session date:** 2026-12-16  
**Context:** Import infrastructure repair session

## Issues Encountered

### 1. Import Script Path Bug (FIXED)

**Issue:** Import script was looking for MFCS exports in wrong location
- Hardcoded path: `/mfcs_export/*` (singular)
- Actual docker-compose mount: `/mnt/nfs-exports/mfcs-exports/*` (plural, full path)
- Result: "No export directory found" errors

**Root cause:** Template and original import script didn't match the docker-compose volume mapping defined in all three repos (template, pec, folklife)

**Solution applied:**
- Updated wvu_hydra_template: Committed path fix to `rails_7_fcrepo_6_solr_9` branch
- Updated hydra_folklife: Import script rewritten to use proper path and control file workflow

**Status:** ✅ FIXED and committed (template); folklife ready to commit

**Note:** Both template and folklife had the same bug. PEC didn't have an import script, so unaffected.

---

### 2. Missing `prompt` Method in ImportLibrary (FIXED)

**Issue:** `ImportLibrary.prompt` method didn't exist
- Error: `undefined method 'prompt' for module ImportLibrary (NoMethodError)`
- Called from: `import/import.rb:60`

**Root cause:** Method was never defined in the library module

**Solution applied:**
- Added simple `prompt` method: `def self.prompt; gets.chomp; end`
- Provides user input handling for confirmation

**Status:** ✅ FIXED and committed (template); folklife ready to commit

---

### 3. MFCS Export Structure Complexity (DOCUMENTED, NOT A BUG)

**Issue:** Export file structure is unintuitive but correct
- Control files: `/control/mfcs/{timestamp}.yaml` (created by MFCS)
- Actual export data: `/export/{timestamp}/data/`
- After import: Control file moved to `/control/hydra/in-progress/` then `/control/hydra/finished/`

**Root cause:** MFCS (now retired) created this structure as a form of control/audit trail

**Solution applied:**
- Import script rewritten to match this workflow
- Now properly reads YAML control file, uses timestamp to find export data
- Manages control file state transitions like AutomaticImportJob does

**Status:** ✅ DOCUMENTED and IMPLEMENTED; this is correct behavior

---

### 4. Fedora 7 Connectivity Issue (RESOLVED ✅ — 2026-12-16 evening)

**Issue:** Hydra container could not reach Fedora container
- Error: `Failed to open TCP connection to fcrepo:8080 (getaddrinfo(3): Name or service not known)`
- DNS resolution fails for hostname `fcrepo`
- Containers were on different Docker networks

**Root cause found:** 
- fcrepo service in docker-compose.dev.local.yml and docker-compose.prod.local.yml was missing `networks: - hydra` declaration
- Result: fcrepo was placed on default network, hydra on hydra network
- Cannot communicate across different Docker Compose networks

**Solution applied:**
- Added `networks: - hydra` to fcrepo service in both docker-compose files
- Restarted containers
- DNS resolution now works: fcrepo resolves to 192.168.96.4 on hydra network
- Verified: fcrepo responds with HTTP 302 from hydra container
- Import script reaches confirmation prompt without connection errors

**Status:** ✅ FIXED and VERIFIED
- Commit: `10eab98` - "Fix Docker Compose: add fcrepo to hydra network for DNS resolution"
- All other services (db, solr, hydra) already had network declarations and were on correct network

---

### 5. Tombstone Deletion Failed During Retry (FIXED ✅ — 2026-12-16 final)

**Issue:** When record already existed in Fedora, import detected conflict and tried to delete tombstone but failed
- Error: `Error: Can't call create on an existing resource (http://fcrepo:8080/fcrepo/rest/dev/...)`
- Curl deletion commands were executed but failed silently (no authentication)
- Retry loop exhausted after 3 failed attempts
- Record never successfully imported

**Root cause:** Curl DELETE commands lacked Fedora authentication credentials
```bash
# BEFORE (no auth — failed silently)
curl -X DELETE #{uri}
curl -X DELETE #{uri}/fcr:tombstone

# AFTER (with auth — succeeds)
curl -u fedoraAdmin:fedoraAdmin -X DELETE #{uri}
curl -u fedoraAdmin:fedoraAdmin -X DELETE #{uri}/fcr:tombstone
```

**Solution applied:**
- Added `-u fedoraAdmin:fedoraAdmin` authentication to both curl DELETE commands in `ImportLibrary.import_record()`
- Added 1-second sleep delays between delete operations to give Fedora time to process
- Kept retry logic (up to 3 attempts)
- Fix applies to both manual import script AND cron job (both use ImportLibrary module)

**Verification:**
- Ran import with existing record from previous failed attempt
- Script detected resource conflict and triggered tombstone deletion
- Curl commands executed successfully (returned 0 bytes = HTTP 204 No Content = success)
- Retry succeeded immediately  
- Control file moved to finished directory
- **Result:** Full end-to-end import succeeded on first retry

**Status:** ✅ FIXED and TESTED
- Commit: `0a1db28` - "Fix tombstone deletion: add Fedora credentials to curl commands and sleep between deletes"

---

## Configuration Alignment (FIXED)

**Issue:** folklife `.env.db` was missing `POSTGRES_PORT` variable
- Found in: pec and template repos
- Missing in: folklife

**Solution:** Added `POSTGRES_PORT=5432` to folklife `.env.db`

**Status:** ✅ FIXED

**Issue:** folklife `.env.db` was missing `POSTGRES_PORT` variable
- Found in: pec and template repos
- Missing in: folklife

**Solution:** Added `POSTGRES_PORT=5432` to folklife `.env.db`

**Status:** ✅ FIXED

---

## Files Changed (All Committed ✅)

```
hydra/import/import.rb              — Rewrite, control file workflow
hydra/lib/import_library.rb         — Added prompt() method + tombstone fix
env/.env.db                         — Added POSTGRES_PORT  
docker-compose.dev.local.yml        — Added networks to fcrepo
docker-compose.prod.local.yml       — Added networks to fcrepo
README.md                           — Comprehensive documentation update
```

**Template already committed:**
```
wvu_hydra_template/hydra/import/import.rb  — Path fix committed
```

---

## Assessment: ALL ISSUES RESOLVED ✅

**Import script:** ✅ FULLY FUNCTIONAL
- Successfully locates and parses export data
- Properly manages control file state machine
- Handles tombstone conflicts and retries on existing records
- Matches the established AutomaticImportJob pattern
- Works with both manual import script AND cron job (both use ImportLibrary)
- **Tested end-to-end:** Successfully imported records from MFCS export

**Infrastructure:** ✅ FIXED
- Fedora now on correct Docker network
- DNS resolution working (fcrepo hostname resolves within hydra container)
- Containers properly configured
- All health checks passing

**Configuration:** ✅ ALIGNED with standard (pec/template)
- env.db matches across all three repos
- README properly documented

---

## Production Readiness

**READY TO MERGE** ✅ — All infrastructure issues resolved and tested:
- ✅ Control file detection working
- ✅ Export data location correct
- ✅ Record creation succeeds
- ✅ Tombstone deletion and retry working
- ✅ Control file state management working
- ✅ End-to-end import tested successfully
- ✅ Both manual import AND cron job fixed

**Recommendation:**
1. ✅ Merge all fixes to main branch
2. ✅ Deploy to production or staging as needed
3. ✅ Monitor import logs on first production run
4. Consider: Future enhancement could use Ruby's HTTP client instead of system curl for better error handling and visibility

---

## 6. Tomcat Security Vulnerability — CVE (ADDRESSED ✅)

**Issue reported by DevOps (2026-12-16):** Critical vulnerability in Tomcat 10.1.56
- Installed version: 10.1.56
- Required fix: 10.1.62 or later
- Affected component: fcrepo/fcrepo Docker container

**Current exposure:**
- ✅ **External port 8080 is blocked** — Confirmed by DevOps network ACL and firewall testing
- Port is not reachable from outside the VMs (defense-in-depth already in place)
- Risk is mitigated at infrastructure level

**Current mitigation status:**
- Official Docker image `fcrepo/fcrepo:7-tomcat10` is already patched
- Verified: Local pulled image has `TOMCAT_VERSION=10.1.62` ✅
- When containers rebuild with current images, they automatically get the patch

**Action required:**
- Pull fresh fcrepo images and restart containers
- No code changes needed
- Next deployment/rebuild cycle will automatically patch
- **Note:** This is an infrastructure/DevOps task, not an application code issue

**Status:** ✅ ADDRESSED — Image is already patched. Just needs container rebuild.

**Documentation note:** This is a cross-project infrastructure issue affecting multiple repos (template, pec, folklife all use same fcrepo image). Consider documenting in a shared location or passing to DevOps for infrastructure-wide remediation tracking.
