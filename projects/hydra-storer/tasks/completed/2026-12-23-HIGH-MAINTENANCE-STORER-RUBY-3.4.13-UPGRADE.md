---
status: completed
resume: false
priority: HIGH
type: maintenance
system_domain: LEGACY_HYDRA_RUNTIME
mvp_alignment: RUBY_VULNERABILITY_REMEDIATION
local_worker_safe: false
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: Storer Hydra Head
Task: <agent-tasks>/projects/hydra-storer/tasks/backlog/current/2026-12-23-HIGH-MAINTENANCE-STORER-RUBY-3.4.13-UPGRADE.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/hydra-storer/tasks/backlog/current/2026-12-23-HIGH-MAINTENANCE-STORER-RUBY-3.4.13-UPGRADE.md
       git ls-files --error-unmatch projects/hydra-storer/tasks/backlog/current/2026-12-23-HIGH-MAINTENANCE-STORER-RUBY-3.4.13-UPGRADE.md
     If the source is not tracked, stage the source first:
       git add projects/hydra-storer/tasks/backlog/current/2026-12-23-HIGH-MAINTENANCE-STORER-RUBY-3.4.13-UPGRADE.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/hydra-storer/tasks/backlog/current/2026-12-23-HIGH-MAINTENANCE-STORER-RUBY-3.4.13-UPGRADE.md \
              projects/hydra-storer/tasks/active/2026-12-23-HIGH-MAINTENANCE-STORER-RUBY-3.4.13-UPGRADE.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/hydra-storer/tasks/active/2026-12-23-HIGH-MAINTENANCE-STORER-RUBY-3.4.13-UPGRADE.md
       test ! -e projects/hydra-storer/tasks/backlog/current/2026-12-23-HIGH-MAINTENANCE-STORER-RUBY-3.4.13-UPGRADE.md && test -f projects/hydra-storer/tasks/active/2026-12-23-HIGH-MAINTENANCE-STORER-RUBY-3.4.13-UPGRADE.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from approved to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record.

LIFECYCLE: draft → backlog (approved) → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/hydra-storer/tasks -name "2026-12-23-HIGH-MAINTENANCE-STORER-RUBY-3.4.13-UPGRADE.md"
    Exactly ONE result should exist.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/wvu_hydra_maintenance/README.md (if present)
  3. <agent-tasks>/projects/wvu_hydra_maintenance/SESSION_GUIDANCE.md (if present)
  4. Read the shared WVU Hydra Maintenance README and relevant reports when this is a shared-maintenance task.
  5. Read the task file and inspect the application repository directly before acting.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention. For routine maintenance, provide a concise evidence-based handoff at closeout.

Closeout: follow SESSION_CLOSEOUT.md only.
```

**IMPORTANT: Do not modify or abbreviate the text above.**
Copy it exactly as-is when dispatching this task to an agent.
This is the startup contract — every element is required.

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the task sections below.

## Objective

Upgrade Ruby runtime from 3.3.0.preview2 to 3.4.13 in `hydra-storer` on a new `develop` branch (created from `rails_7_fcrepo_6_solr_9`) to address critical Ruby security vulnerability.

**This is the 7th of 8 WVU Hydra sites to be updated. The pattern is proven:**
- hydra-wvcp ✅ 3.4.13
- hydra_strother ✅ 3.4.13
- hydra-orcid ✅ 3.4.13
- hydra_folklife ✅ 3.4.13
- hydra-usswv ✅ 3.4.13
- hydra-pec ✅ 3.4.13
- hydra_acda_portal_public ✅ 3.3.14
- **hydra-storer** ← this task (3.3.0.preview2 → 3.4.13)

**Reference implementation:** `/Users/tam0013/Documents/git/hydra-usswv/` (3.4.13, all Docker/Gemfile changes already proven)

## REQUIRED CHANGES — Apply All Four Steps Below

### STEP 1: Create develop branch from rails_7_fcrepo_6_solr_9
```bash
cd /path/to/hydra-storer
git checkout rails_7_fcrepo_6_solr_9
git pull origin rails_7_fcrepo_6_solr_9
git checkout -b develop
git push -u origin develop
```

### STEP 2: Update Gemfile — Exact Changes Required
```bash
cd /path/to/hydra-storer/hydra
# Edit Gemfile:
#   Line 3: change ruby '3.3.0.preview2' → ruby '3.4.13'
#   After line ~18-20 (with other system gems), add:
#     gem 'mutex_m'
#     gem 'base64'
```

**Reference:** `/Users/tam0013/Documents/git/hydra-usswv/hydra/Gemfile` lines 1-25

### STEP 3: Update Dockerfiles — Copy Pattern from hydra-usswv
**Two files to update:**
1. `Dockerfile`
2. `Dockerfile.dev`

**Changes in both files:**
- Line 1 (FROM): Change `FROM ruby:3.3.0.preview2` → `FROM ruby:3.4.13`
- RUN apt-get install line: Ensure it includes these system dependencies (copy from hydra-usswv if missing):
  ```
  gnupg2 libyaml-dev pkg-config libxml2-dev libxslt-dev libffi-dev zlib1g-dev liblzma-dev libgmp-dev
  ```
- JEMALLOC section: Verify it matches hydra-usswv pattern (copy if needed)

**Reference:** `/Users/tam0013/Documents/git/hydra-usswv/Dockerfile` (entire file)

### STEP 4: Regenerate Gemfile.lock and Test
```bash
cd /path/to/hydra-storer/hydra
bundle update

# Test Docker build
cd /path/to/hydra-storer
docker-compose build
docker-compose up -d
sleep 30
docker-compose ps  # All services should report healthy
curl -s http://localhost:3000/ | head -20  # Should return 200 OK
```

### STEP 5: Commit and Push to develop
```bash
cd /path/to/hydra-storer
git add hydra/Gemfile hydra/Gemfile.lock Dockerfile Dockerfile.dev
git commit -m "Ruby 3.3.0.preview2 → 3.4.13: add mutex_m, base64 gems; update Docker dependencies

- Upgraded Ruby to 3.4.13 to address security vulnerability
- Added mutex_m and base64 gems (required for Ruby 3.4+)
- Updated Dockerfile/Dockerfile.dev with necessary system dependencies
- Regenerated Gemfile.lock with updated dependencies"

git push origin develop
```

## Acceptance Criteria (All Required)

✅ New `develop` branch created from `rails_7_fcrepo_6_solr_9`  
✅ Ruby version: `ruby '3.4.13'` in Gemfile  
✅ Gemfile includes: `gem 'mutex_m'` and `gem 'base64'`  
✅ Dockerfile and Dockerfile.dev: base image `ruby:3.4.13`, system dependencies present, JEMALLOC configured  
✅ Gemfile.lock regenerated (no manual edits)  
✅ Docker build succeeds without errors  
✅ All services healthy: `docker-compose ps` shows all running  
✅ 200 OK response from http://localhost:3000/  
✅ All changes committed and pushed to `develop` branch  

## Potential Additional Issues (Monitor But Not Required)

Based on ORCID implementation (Dec 22), watch for:

1. **Parameter error during bundle/startup**: If you see `ArgumentError: unknown keyword: quirks_mode`, it means Gemfile.lock resolved incorrectly. Run `bundle update` to force clean resolution.

2. **ActiveFedora branch reference**: Check `hydra/Gemfile` for ActiveFedora source. If it points to a deleted upstream branch, switch to `wvulibraries/active_fedora` fork (same as other sites use).

3. **Navigation template errors**: If Rails startup fails with template render errors, minor updates to `app/views/shared/_navigation.html.erb` may be needed.

**Most likely:** These will not appear. The 6 prior successful upgrades followed this exact pattern. Report any issues with full error traces in your closeout handoff.

## References

- **Working baseline:** `/Users/tam0013/Documents/git/hydra-usswv/hydra/Gemfile` and `/Users/tam0013/Documents/git/hydra-usswv/Dockerfile` (use as copy reference)
- **ORCID notes:** `/Users/tam0013/Documents/git/hydra-orcid/docs/changes/2026-12-orcid-runtime-alignment.md` (reference implementation document)
- **Ruby 3.4 migration guide:** https://ruby-doc.org/3.4.0/
- **Mutex_m and base64 (std-lib removal in 3.4):** https://github.com/ruby/ruby/commit/d9f4b1d6c8
