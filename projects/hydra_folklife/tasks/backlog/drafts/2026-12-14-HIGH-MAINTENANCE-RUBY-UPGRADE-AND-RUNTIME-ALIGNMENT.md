# TASK: Ruby 3.4 Upgrade and Local Runtime Alignment for Folklife
**Status**: BACKLOG  
**Priority**: HIGH  
**Type**: maintenance  
**Created**: 2026-12-14  
**Last Updated**: 2026-12-14  

---

## Objective

Upgrade Hydra Folklife's local Docker testing environment to Ruby 3.4.13 and align service versions with the already-deployed production stack (fcrepo 7-tomcat10, Solr 9.8.0). This brings Folklife's local development/testing parity with PEC, WVCP, and Strother without modifying production VMs or introducing architectural changes.

**Context**: These legacy Hydra collections are maintained until data migration to WVU Knapsack (Hyku). Changes are limited to reliable operation and migration readiness — no infrastructure, architectural, or feature work.

---

## Investigation Reference

The supporting read-only investigation is at:
`projects/hydra_folklife/tasks/backlog/current/2026-12-14-READ-ONLY-HYDRA-RUNTIME-SETUP-COMPARISON.md`

Read that file first for the full comparison evidence. This task implements the recommended changes from that investigation.

---

## Agent Assignment (Human-filled, not seen by agents)

**Assigned To**: [to be assigned]  
**Why This Agent**: Local Ollama agent with read/write access to Folklife working copy  
**Supervision Level**: watched carefully  

---

## File Scope (Exact — 6 files)

| # | File (Folklife path) | Change Type |
|---|---------------------|-------------|
| 1 | `Dockerfile` | Ruby image, system packages, JEMALLOC fix, ImageMagick guard |
| 2 | `Dockerfile.dev` | Same as #1 |
| 3 | `hydra/Gemfile` | Ruby version, fiddle→benchmark, active-fedora fork, blacklight pin |
| 4 | `hydra/Gemfile.lock` | Regenerate via bundle install inside Docker after Gemfile changes |
| 5 | `docker-compose.dev.local.yml` | fcrepo image, Solr version, remove memcached service |
| 6 | `docker-compose.prod.local.yml` | fcrepo image, Solr version, remove memcached service |

**No other files need changes.** If inspection reveals a file does not need changing, document why and exclude it.

---

## Required Changes per File

### Files 1 & 2: `Dockerfile` and `Dockerfile.dev`

#### Change A — Ruby base image
- **Line 4**: `FROM ruby:3.3.5` → `FROM ruby:3.4.13`

#### Change B — System packages (ADD, do NOT replace)
Folklife's existing packages must be preserved. Add PEC's additional packages to the existing list.

- **Current** (line 7): `build-essential libpq-dev nodejs vim cron imagemagick ghostscript ffmpeg pdftk qpdf`
- **Add**: `curl gnupg2 libyaml-dev pkg-config libxml2-dev libxslt-dev libffi-dev zlib1g-dev liblzma-dev libgmp-dev git`
- **Result**: `build-essential libpq-dev nodejs vim cron imagemagick ghostscript ffmpeg pdftk qpdf curl gnupg2 libyaml-dev pkg-config libxml2-dev libxslt-dev libffi-dev zlib1g-dev liblzma-dev libgmp-dev git`

Rationale: Folklife's existing packages (ImageMagick, Ghostscript, FFmpeg, pdftk, qpdf) support the collection's document processing pipeline. PEC uses a different layout (separate imagemagick/ghostscript install after ADD), but Folklife's combined approach is valid and must not be changed without evidence of a problem.

#### Change C — JEMALLOC path fix
- **Current** (lines 33-34): Static path `/usr/lib/x86_64-linux-gnu/libjemalloc.so`
- **Replace with**: PEC's dynamic approach (Dockerfile lines 38-44):
  ```dockerfile
  RUN apt-get install -y libjemalloc2 && \
      JEMALLOC_PATH=$(find /usr -name 'libjemalloc.so.2' | head -1) && \
      echo "Found jemalloc at $JEMALLOC_PATH" && \
      echo "export LD_PRELOAD=$JEMALLOC_PATH" >> /etc/profile.d/jemalloc.sh && \
      ln -sf $JEMALLOC_PATH /usr/local/lib/libjemalloc.so.2

  ENV LD_PRELOAD=/usr/local/lib/libjemalloc.so.2
  ```

Rationale: The static path works on x86_64 Debian bookworm but is architecture-fragile (ARM64 would need `/usr/lib/aarch64-linux-gnu/`). PEC's dynamic approach discovers the library at build time and symlinks it to `/usr/local/lib/` which is always on `ld.so`'s search path. This is required for cross-platform reliability, not optional.

#### Change D — ImageMagick policy guard
- **Current**: Unconditional `sed` commands on `/etc/ImageMagick-6/policy.xml`
- **Replace with**: Conditional guard:
  ```dockerfile
  RUN if [ -f /etc/ImageMagick-6/policy.xml ]; then \
      sed -i -E 's/name="disk" value=".+"/name="disk" value="4GiB"/g' /etc/ImageMagick-6/policy.xml && \
      sed -i 's/policy domain="coder" rights="none" pattern="PDF"/policy domain="coder" rights="read|write" pattern="PDF"/' /etc/ImageMagick-6/policy.xml; \
      fi
  ```

#### Do NOT add Yarn
Neither Folklife nor PEC uses JS bundling (importmap line is commented out). Adding Yarn would be unnecessary.

### File 3: `hydra/Gemfile`

| Line | Current | Proposed |
|------|---------|----------|
| 3 | `ruby '3.3.5'` | `ruby '3.4.13'` |
| 22 | `gem 'fiddle' # no longer be part of the default gems starting from Ruby 3.4.0` | `gem 'benchmark' # no longer be part of the default gems starting from Ruby 3.4.0` |
| 52 | `gem 'active-fedora', git: 'https://github.com/samvera/active_fedora.git', branch: 'fedora6-cjcolvar-rebase'` | `gem 'active-fedora', git: 'https://github.com/wvulibraries/active_fedora.git', ref: '9b5352009407a6254b9e3db408d2c9554efeaf55'` |
| 54 | `gem 'blacklight'` | `gem 'blacklight', '~> 7.39.0'` |

**Rationale for each:**
- **Ruby version**: Folklife is the only repo on 3.3.5; all peers on 3.4.13.
- **fiddle→benchmark**: `fiddle` is not required anywhere in Folklife code (verified: no `require 'fiddle'`). `benchmark` was removed from Ruby default gems in 3.4.0 (confirmed by PEC and Strother Gemfiles with identical rationale comments). Neither gem is actively required in code, but `benchmark` is the correct forward-compat precaution for Ruby 3.4.
- **active-fedora**: The upstream branch `fedora6-cjcolvar-rebase` was deleted (merged to main Dec 4, 2025). Folklife will fail to resolve it. PEC/WVCP/Strother all use the wvulibraries fork successfully.
- **blacklight pin**: All peers pin to `~> 7.39.0`; Folklife's unpinned gem risks unexpected major upgrades.

### File 4: `hydra/Gemfile.lock`

Regenerate by running `bundle install` inside the Docker container after Gemfile changes. The lockfile will reflect:
- Ruby directive change (line 3)
- `fiddle` removed, `benchmark` added in resolved specs
- active-fedora git source and revision updated
- blacklight version pinned in resolved specs
- All transitive dependency versions recalculated

### Files 5 & 6: `docker-compose.dev.local.yml` and `docker-compose.prod.local.yml`

| Service | Current | Proposed |
|---------|---------|----------|
| fcrepo image | `fcrepo/fcrepo:6.4.0` | `fcrepo/fcrepo:7-tomcat10` |
| Solr image | `solr:9.5.0` | `solr:9.8.0` |
| memcached service | Full service block (bitnami/memcached, container_name: memcached) | **Remove entire service block** |

**Memcached removal evidence:**
- No `dalli` gem in Gemfile or Gemfile.lock
- No memcache config in any initializer, environment config, or YAML
- Production.rb line 59: `# config.cache_store = :mem_cache_store` — commented out (default)
- Development.rb line 26: `config.cache_store = :memory_store` — uses Ruby memory store
- Session storage: cookie-based (`:cookie_store` in session_store.rb line 3), not cache-backed
- No MEMCACHE/MEMCACHED env vars in any config or env file

**Preserved as-is:** Container names (`folklife`, `db`, `fcrepo`, `solr`), network name (`br-hydra-fl`), port assignments, fcrepo healthcheck (no auth — Folklife's local Fedora may not require it).

---

## Subagent Delegation Requirements

The implementation agent MUST delegate bounded investigation to a local Ollama subagent for independent verification before making changes:

### Required delegation 1: Before-and-after working-tree check
**Assignment**: After all changes are made, run `git diff --stat` and `git diff --name-only` to verify exactly the expected files are modified. Report any unexpected modifications. Record the full output.

### Required delegation 2: Post-change verification
**Assignment**: Verify that no application code references memcached/dalli (re-check with broader grep patterns), confirm active-fedora fork ref resolves, and verify Gemfile.lock consistency. Use `grep` across all `.rb`, `.yml`, and `.env*` files in the hydra/ directory. Record findings.

### Required delegation 3: Docker build smoke test
**Assignment**: Run `docker-compose -f docker-compose.dev.local.yml build web` and verify it completes without errors. Report any build failures with full error output.

**Record actual invocations:** Document which subagent was invoked, the assignment given, completion status, and useful findings. If delegation fails, report why and note what was completed without it.

---

## Before-and-After Working-Tree Check

### Before changes
1. Run `git status --short` from `/Users/tam0013/Documents/git/hydra_folklife/`
2. Record the output — must show clean working tree (no uncommitted changes)
3. Run `git rev-parse HEAD` and record the SHA

### After changes
1. Run `git status --short` — must show exactly 6 modified files (or fewer if inspection reveals a file does not need changing; document why)
2. Run `git diff --stat` — record full output
3. Run `git diff --name-only` — verify only expected files are listed
4. **Do NOT commit or push** — leave all changes uncommitted for human inspection

---

## Local Integration Test Sequence

All commands use Folklife's actual container names and compose file paths.

### Test 1: Docker build
```bash
cd /Users/tam0013/Documents/git/hydra_folklife
docker-compose -f docker-compose.dev.local.yml build web
```
**Expected:** Build completes without errors. Ruby image is 3.4.13. JEMALLOC resolves.

### Test 2: Start services
```bash
docker-compose -f docker-compose.dev.local.yml up -d
```
**Expected:** All four containers (`folklife`, `db`, `fcrepo`, `solr`) start. No memcached container. Healthchecks pass for fcrepo and solr.

### Test 3: Verify Ruby version
```bash
docker exec folklife ruby --version
```
**Expected:** `ruby 3.4.13`

### Test 4: Verify JEMALLOC loads in running Ruby process
```bash
docker exec folklife bash -c 'ruby -e "puts RbConfig::CONFIG[\'host\']" && ldconfig -p | grep jemalloc'
```
**Expected:** `ldconfig -p` shows `libjemalloc.so.2` found; no segfaults or library errors from Ruby startup.

### Test 5: Verify gem resolution
```bash
docker exec folklife bash -c 'cd /home/hydra && bundle check'
```
**Expected:** "The Gemfile's dependencies are satisfied" (no missing gems)

### Test 6: Verify active-fedora resolves to wvulibraries fork
```bash
docker exec folklife bash -c 'cd /home/hydra && bundle info active-fedora'
```
**Expected:** Shows `wvulibraries/active_fedora` at ref `9b5352009407a6254b9e3db408d2c9554efeaf55`

### Test 7: Verify Rails boots
```bash
docker exec folklife bash -c 'cd /home/hydra && bundle exec rails db:migrate RAILS_ENV=test'
```
**Expected:** Migration completes without errors. Rails boots successfully.

### Test 8: Verify Folklife connectivity to Fedora 7
```bash
curl -f http://localhost:8080/fcrepo
```
**Expected:** HTTP 200 response (Fedora 7 root endpoint)

### Test 9: Application smoke test
```bash
curl -f http://localhost:3002/
```
**Expected:** HTTP 200 response (Folklife application loads at dev port)

### Test 10: Verify no memcached dependency errors
```bash
docker logs folklife 2>&1 | grep -i 'memcache\|dalli' | head -5
```
**Expected:** No memcache/dalli errors in application logs

---

## Acceptance Criteria

| # | Criterion | How Verified |
|---|-----------|-------------|
| 1 | Exactly the expected files modified (6 or fewer if inspection justifies) | `git status --short` shows only target files |
| 2 | Ruby version is 3.4.13 in Dockerfile, Dockerfile.dev, and Gemfile | File content inspection |
| 3 | Folklife's existing system packages preserved (ImageMagick, Ghostscript, FFmpeg, pdftk, qpdf) | `grep` for each package name in Dockerfile apt-get line |
| 4 | JEMALLOC loads in the running Ruby process (not just file exists) | Test 4: no library errors from Ruby startup + `ldconfig -p` shows jemalloc |
| 5 | active-fedora resolves to wvulibraries fork (not samvera upstream) | Test 6: `bundle info active-fedora` output |
| 6 | blacklight is pinned to ~> 7.39.0 in Gemfile and resolved in lockfile | File content + `bundle info blacklight` output |
| 7 | fcrepo container runs version 7-tomcat10 | Healthcheck passes or `docker exec fcrepo cat /usr/local/fcrepo/version.properties` |
| 8 | Solr container runs version 9.8.0 | Healthcheck passes or `docker exec solr solr status` |
| 9 | No memcached service running | `docker ps | grep memcached` returns nothing |
| 10 | Gemfile.lock regenerated and consistent with Gemfile | Test 5: `bundle check` reports satisfied |
| 11 | Application loads at dev port without errors | Test 9: `curl -f http://localhost:3002/` returns HTTP 200 |
| 12 | No uncommitted changes outside the target files | `git status --porcelain` shows only expected files |
| 13 | No commits or pushes made | Working tree remains uncommitted for human inspection |

---

## What Is Explicitly NOT Changed

| Item | Reason |
|------|--------|
| Yarn / JS bundling | Neither repo uses it; adding it is unnecessary |
| Port assignments | Production port mapping; do not change |
| Network name (`br-hydra-fl`) | Collection-specific identifier; must stay unique |
| Container names | Folklife-specific naming convention |
| fcrepo healthcheck (no auth) | Folklife's local Fedora may not require auth; leave as-is |
| `fcrepo_wrapper` / `solr_wrapper` in Gemfile dev/test group | Folklife's local dev CLI tooling; needed for development workflow |
| Production VM deployment | This task is local testing environment only |
| Schema or solr9-setup changes | Solr 9.8.0 is backward-compatible with 9.5.0 schemas; no schema changes needed unless testing reveals issues |

---

## Dependencies

- **Prerequisite**: Read-only investigation `2026-12-14-READ-ONLY-HYDRA-RUNTIME-SETUP-COMPARISON.md` must be complete (it is, in `backlog/current/`)
- **Blocked by**: Human approval of this task before any changes are made

---

## Closeout Requirements

1. Record the before-and-after working-tree state (git status, git diff --stat)
2. Record all test results (pass/fail for each of the 10 tests)
3. Record subagent invocations: which was used, assignment given, completion status, findings
4. Leave all changes uncommitted in the Folklife working tree for human inspection
5. Save a closeout summary to `projects/hydra_folklife/summaries/YYYY-MM-DD-IMPLEMENTATION-RUBY-UPGRADE.md`

---

## DRAFT STATUS NOTE (for tasks in tasks/backlog/drafts/)

This task is in draft status and awaiting independent review and the human's final review. It has NOT yet been approved for promotion or dispatch.

**Current State**: In `tasks/backlog/drafts/` (committed only when the human directs)  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to `tasks/backlog/current/` by default  
**Do NOT dispatch implementation** until the designated checker has completed the authorized final pass and the task is in its approved backlog location with `status: backlog`.

---

## HUMAN DRAFT REVIEW CHECKLIST (before authorizing the final readiness check)

After review agent has returned assessment:

- [ ] Acceptance Criteria are clear and measurable (no ambiguity)
- [ ] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [ ] Dependencies listed and verified against status.md (all prerequisites exist)
- [ ] No contradictions in the task specification
- [ ] Architecture aligns with current codebase patterns (review agent verified)
- [ ] Review agent disposition is GO (not REVISE or STOP)

**Once satisfied:** Send the revised task to the designated final checker with `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`. That handoff authorizes promotion on PASS. Do not perform a separate manual move or require a second approval after PASS.

---

## CRITICAL: Task Readiness Checklist (final repository verification before promotion; reconfirm before implementation dispatch)

- [ ] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [ ] All Step 0-N instructions are clear and actionable (not vague)
- [ ] A synthesis/evidence report template is provided only if this task's risk or workflow requires one; otherwise mark N/A
- [ ] No unresolved placeholders remain in any included task-specific steps
- [ ] All concrete paths claimed as existing files/directories are verified; investigation leads are labeled as unverified
- [ ] Relevant architecture constraints are linked to the project wiki and any task-specific gotchas are concise
- [ ] Acceptance criteria are measurable and proportionate to the task
- [ ] Dependencies and Blocked/Blocks relationships are stated only where they are real; otherwise mark none

**Task is NOT READY for promotion or implementation dispatch until all checkboxes are completed.**
