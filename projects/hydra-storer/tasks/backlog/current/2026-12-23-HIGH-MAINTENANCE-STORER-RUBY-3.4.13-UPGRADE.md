---
status: approved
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

**Current state:**
- Ruby: 3.3.0.preview2 (VULNERABLE)
- Current branch: rails_7_fcrepo_6_solr_9
- Missing gems: mutex_m, base64 (required for Ruby 3.4+)
- Reference implementation: hydra-wvcp (3.4.13, all gems correct)
- Related completed work: hydra-usswv, hydra-orcid already at 3.4.13

**Storer is a Fedora/metadata repository focused on institutional data storage.** It follows the standard Hydra Head architecture with Dublin Core metadata, Fedora backend, and Solr indexing.

## Acceptance Criteria

✅ New `develop` branch created from `rails_7_fcrepo_6_solr_9`  
✅ Ruby version upgraded to 3.4.13 in Gemfile  
✅ mutex_m and base64 gems added to Gemfile  
✅ Dockerfile and Dockerfile.dev updated to Ruby 3.4.13 (match hydra-usswv pattern)  
✅ Gemfile.lock regenerated and committed  
✅ Docker build succeeds without errors  
✅ All services (Fedora, Solr, app, db) start and report healthy status  
✅ Application responds with 200 OK on catalog endpoint  
✅ Changes committed and pushed to `develop` branch  

## Implementation Steps

### 0. Branch workflow - Create develop from rails_7_fcrepo_6_solr_9
```bash
cd /path/to/hydra-storer

# Verify current state
git branch -a | grep rails_7_fcrepo_6_solr_9

# Check out rails_7_fcrepo_6_solr_9 and pull latest
git checkout rails_7_fcrepo_6_solr_9
git pull origin rails_7_fcrepo_6_solr_9

# Create new develop branch from rails_7_fcrepo_6_solr_9
git checkout -b develop

# Verify you're on develop
git branch
# Should show: * develop

# Push develop to origin
git push -u origin develop
```

### 1. Update Gemfile
- Change `ruby '3.3.0.preview2'` → `ruby '3.4.13'`
- Add `gem 'mutex_m'` and `gem 'base64'` near other system gems (after line ~18-20, same location as hydra-usswv)
- Reference: `/Users/tam0013/Documents/git/hydra-usswv/hydra/Gemfile` lines 1-20

### 2. Update Dockerfile and Dockerfile.dev
- Change base image: `FROM ruby:3.3.0.preview2` → `FROM ruby:3.4.13`
- Ensure all system dependencies match hydra-usswv's pattern (gnupg2, libyaml-dev, pkg-config, libxml2-dev, libxslt-dev, libffi-dev, zlib1g-dev, liblzma-dev, libgmp-dev)
- Verify JEMALLOC configuration matches hydra-usswv
- Reference: `/Users/tam0013/Documents/git/hydra-usswv/Dockerfile`

### 3. Regenerate Gemfile.lock
```bash
cd /path/to/hydra-storer/hydra
bundle update
# or if that fails: bundle install --redownload
```

### 4. Test Docker build
```bash
cd /path/to/hydra-storer
docker-compose build
docker-compose up -d
# Wait 30-60 seconds for services to initialize
docker-compose ps  # Verify all services healthy
curl -s http://localhost:3000/ | head -20  # Verify 200 OK response
```

### 5. Commit and push to develop
```bash
cd /path/to/hydra-storer

# Verify you're on develop branch
git branch
# Should show: * develop

git add hydra/Gemfile hydra/Gemfile.lock Dockerfile Dockerfile.dev
git commit -m "Ruby 3.3.0.preview2 → 3.4.13: add mutex_m, base64 gems; update Docker dependencies

- Upgraded Ruby to 3.4.13 to address security vulnerability
- Added mutex_m and base64 gems (required for Ruby 3.4+)
- Updated Dockerfile/Dockerfile.dev with necessary system dependencies
- Regenerated Gemfile.lock with updated dependencies"

# Push to develop branch (created in Step 0)
git push origin develop
```

## Gotchas & Notes

- **Branch creation:** You MUST create `develop` as a new branch from `rails_7_fcrepo_6_solr_9`, not checkout an existing develop. Use `git checkout -b develop` to create it fresh.
- **Preview version warning:** 3.3.0.preview2 is a release candidate, not stable. This upgrade to 3.4.13 is mandatory.
- **Gemfile.lock:** May be large (200+ gems). Do not edit manually; let bundler regenerate it.
- **Bundle failures:** If `bundle install` fails, try `bundle update` to resolve transitive dependencies.
- **Docker build time:** Initial build takes 5-10 minutes; subsequent builds are faster if layers are cached.
- **Services startup:** Fedora and Solr typically take 20-30 seconds to initialize. If `docker-compose ps` shows services starting, wait and retry rather than failing immediately.

## References

- Working baseline: `/Users/tam0013/Documents/git/hydra-usswv/` (3.4.13, all gems correct, Docker fully configured)
- Ruby 3.4 migration guide: https://ruby-doc.org/3.4.0/
- Mutex_m and base64 (std-lib removal in 3.4): https://github.com/ruby/ruby/commit/d9f4b1d6c8

## Additional Gotchas from ORCID Implementation

The ORCID Ruby 3.4.13 upgrade (completed Dec 22) encountered these additional issues beyond basic Ruby/gem updates:

1. **Quirks Mode Parameter Error**: Rails SearchBar component in newer versions broke backward compatibility with Blacklight 7.39.0's `render_search_bar` helper (passes specific parameters, not all). Fixed by ensuring Gemfile.lock resolved to compatible versions (rails-dom-testing 2.2.0, loofah 2.22.0).

2. **ActiveFedora Branch Reference**: ORCID was pointing to a deleted upstream samvera branch (`fedora6-cjcolvar-rebase`). Fixed by switching to `wvulibraries/active_fedora` fork at commit `9b5352009407a6254b9e3db408d2c9554efeaf55` (same as other WVU Hydra sites use).

3. **Navigation Template Issue**: ORCID's `app/views/shared/_navigation.html.erb` required minor updates for Rails 7 compatibility.

**For storer**: Monitor for similar issues. If `bundle install` or Docker startup fails with parameter errors, check if Gemfile.lock needs regeneration to resolve transitive dependencies correctly (don't edit manually). If tests show navigation or SearchBar rendering issues, verify Blacklight compatibility with active Rails/gem versions.

