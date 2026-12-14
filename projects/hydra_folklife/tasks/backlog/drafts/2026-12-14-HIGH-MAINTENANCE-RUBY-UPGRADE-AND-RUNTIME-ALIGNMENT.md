---
status: draft
resume: false
priority: HIGH
type: maintenance
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: false
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `Hydra Folklife`, `hydra_folklife`, `current` and `2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT` when drafting the task. Use `current` as the default `current`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: Hydra Folklife
Task: <agent-tasks>/projects/hydra_folklife/tasks/backlog/current/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/hydra_folklife/tasks/backlog/current/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md
       git ls-files --error-unmatch projects/hydra_folklife/tasks/backlog/current/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md
     If the source is not tracked, stage the source first:
       git add projects/hydra_folklife/tasks/backlog/current/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/hydra_folklife/tasks/backlog/current/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md \
              projects/hydra_folklife/tasks/active/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/hydra_folklife/tasks/active/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md
       test ! -e projects/hydra_folklife/tasks/backlog/current/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md && test -f projects/hydra_folklife/tasks/active/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/hydra_folklife/tasks -name "2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/hydra_folklife/README.md
  3. <agent-tasks>/projects/hydra_folklife/SESSION_GUIDANCE.md (if the project has one)
  4. If current is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read the project wiki/design pages linked by this task before acting. They hold durable design intent and technical context.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/hydra_folklife/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Record the evidence required by the task and update it at the specified checkpoints. For routine low-risk work where no report is required, provide a concise evidence-based handoff at closeout. Never create a report solely to satisfy a generic template when the task and guardrails do not require one.
  In chat, provide only the report path and concise status; do not paste the report or raw command output.

Closeout: follow SESSION_CLOSEOUT.md only.
```

**IMPORTANT: Do not modify or abbreviate the text above.**
Copy it exactly as-is when dispatching this task to an agent.
This is the startup contract — every element is required.

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the sections below.
The dispatch interface above is ONLY the bootstrap instructions.


---

## 🟡 DRAFT STATUS NOTE (for tasks in tasks/backlog/drafts/)

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting independent review and the human's final review. It has NOT yet been approved for promotion or dispatch.

**Current State**: In `tasks/backlog/drafts/` (committed only when the human directs)  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to `tasks/backlog/current/` by default, or to the applicable documented workstream/phase folder  
**Do NOT dispatch implementation** until the designated checker has completed the authorized final pass and the task is in its approved backlog location with `status: backlog`. Approval does not itself dispatch or move the task to `active/`; it remains in backlog until the human dispatches it.

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

## 📝 HUMAN DRAFT REVIEW CHECKLIST (before authorizing the final readiness check)

**Applies only while `status: draft`. This records the human's substantive review; it does not direct the human to move the file. The final checker performs the authorized promotion after the human sends the final-pass handoff.**

After review agent has returned assessment:

- [ ] Acceptance Criteria are clear and measurable (no ambiguity)
- [ ] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [ ] Dependencies listed and verified against status.md (all prerequisites exist)
- [ ] No contradictions in the task specification
- [ ] Architecture aligns with current codebase patterns (review agent verified)
- [ ] Review agent disposition is GO (not REVISE or STOP)

**Once satisfied:** Send the revised task to the designated final checker with `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`. That handoff authorizes promotion on PASS. Do not perform a separate manual move or require a second approval after PASS.

---

## 🔴 CRITICAL: Task Readiness Checklist (final repository verification before promotion; reconfirm before implementation dispatch)

**The checklist is completed by the designated final checker with repository access after the human's review and final-pass handoff, before the task moves out of drafts. The checker owns this verification record: do not leave a box unchecked merely because the author did not check it. Verify each item against direct evidence; correct safe in-scope defects and re-verify. Human authorization or reviewer GO does not itself prove an item passes. The human's handoff of the revised task for the final pass authorizes promotion if all checks pass; no second approval is required.**

- [ ] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [ ] All Step 0-N instructions are clear and actionable (not vague)
- [ ] A synthesis/evidence report template is provided only if this task's risk or workflow requires one; otherwise mark N/A
- [ ] No unresolved placeholders remain in any included task-specific steps
- [ ] All concrete paths claimed as existing files/directories are verified; investigation leads are labeled as unverified
- [ ] Relevant architecture constraints are linked to the project wiki and any task-specific gotchas are concise
- [ ] Acceptance criteria are measurable and proportionate to the task
- [ ] Dependencies and Blocked/Blocks relationships are stated only where they are real; otherwise mark none

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, report the exact gap, and leave the task in `backlog/drafts/` with `status: draft`. If all items pass, promote under the authorization already conveyed by the human's final-pass handoff; do not request another approval.

**Task is NOT READY for promotion or implementation dispatch until all checkboxes are completed.**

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
| 3 | `hydra/Gemfile` | Ruby version, independently justified `fiddle`/`benchmark` dependency changes if needed, ActiveFedora fork, Blacklight pin |
| 4 | `hydra/Gemfile.lock` | Update via constrained `bundle install`; preserve unrelated locked dependencies and explain material diff |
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
- Replace the architecture-specific hard-coded path with a deterministic lookup of the installed `libjemalloc2` package contents.
- The Docker build must fail if the package is absent, no `libjemalloc.so.2` file is found, or the selected file is unreadable. Do not select an arbitrary first match from an unrestricted filesystem search.
- Create a stable symlink at `/usr/local/lib/libjemalloc.so.2` pointing to the verified package-owned library, and set `LD_PRELOAD` to that absolute symlink path for the application container.
- Do not claim `/usr/local/lib` is automatically searched by the dynamic linker; the absolute `LD_PRELOAD` path makes the configured target explicit.
- Avoid adding a profile script unless testing demonstrates that the application launch path needs it; Docker `ENV` should cover container processes.
- Verify the lookup and symlink on the actual target image architecture. Preserve all other existing Dockerfile behavior.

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

**Rationale and verification requirements:**
- **Ruby version**: The investigation reports Folklife on 3.3.5 and peers on 3.4.13; Haiku must verify current declarations in the private repository.
- **fiddle / benchmark**: These are different libraries and must not be treated as substitutes. The absence of `require 'fiddle'` in application code does not rule out transitive use. Remove `fiddle` only if no direct or transitive requirement remains. Add `benchmark` only if Ruby 3.4 application or dependency behavior requires it. If neither change is justified, leave the Gemfile entries unchanged and report the scope adjustment before editing.
- **active-fedora**: Verify the upstream branch state and that the specified WVU fork revision exists, is accessible, and resolves against Folklife's dependency graph. Peer usage is supporting evidence, not proof of Folklife compatibility.
- **blacklight pin**: Verify the proposed constraint against current peer versions and Folklife's resolved Rails/dependency graph before applying it.

### File 4: `hydra/Gemfile.lock`

Update with `bundle install` inside the Docker container after justified Gemfile edits. Do not run an unrestricted `bundle update` or intentionally refresh unrelated dependencies. Preserve existing locked versions wherever the changed constraints permit. Review the complete lockfile diff and explain every material direct or transitive version/source change. Confirm the lockfile is tracked before editing; if it is not tracked or its ownership is unclear, stop and report rather than silently changing scope.

### Files 5 & 6: `docker-compose.dev.local.yml` and `docker-compose.prod.local.yml`

| Service | Current | Proposed |
|---------|---------|----------|
| fcrepo image | `fcrepo/fcrepo:6.4.0` | `fcrepo/fcrepo:7-tomcat10` |
| Solr image | `solr:9.5.0` | `solr:9.8.0` |
| memcached service | Full service block (bitnami/memcached, container_name: memcached) | **Remove entire service block** |

**Memcached removal evidence reported by the investigation (Haiku must independently verify):**
- No `dalli` gem in Gemfile or Gemfile.lock
- No memcache config in initializers, environment config, or YAML
- Production cache-store setting reportedly commented out; development reportedly uses `:memory_store`
- Session storage reportedly uses cookie-based `:cookie_store`
- No MEMCACHE/MEMCACHED environment variables reported

Before removing a service, inspect both Compose files and their effective service configurations, all application code/configuration, startup scripts, environment files, and direct/indirect dependencies. Remove only service blocks that actually exist and have no remaining consumer. Capture before/after `docker-compose -f <file> config --services` output for each Compose file. If any dependency or reference is found, stop and report rather than removing it.

**Preserved as-is:** Container names (`folklife`, `db`, `fcrepo`, `solr`), network name (`br-hydra-fl`), port assignments, fcrepo healthcheck (no auth — Folklife's local Fedora may not require it).

---

## Subagent Delegation Requirements

The implementation agent MUST delegate bounded investigation to a local Ollama subagent for independent verification before making changes:

### Required delegation 1: Pre-change baseline and overlap check
**Assignment**: Before edits, independently capture `git status --short`, `git rev-parse HEAD`, and status/diff for each of the six target paths. Identify pre-existing changes. A globally clean tree is not required. If any target file already has modifications, or unrelated state prevents reliable attribution, stop and report; do not overwrite or reset anything.

### Required delegation 2: Post-change independent verification
**Assignment**: Verify that no application code references memcached/dalli (re-check broader patterns), confirm the ActiveFedora fork ref resolves, verify the lockfile diff is limited and consistent, inspect the actual Rails process mappings for jemalloc, and verify the representative Fedora/Solr/Blacklight checks. Record exact commands and findings.

### Required delegation 3: Docker build smoke test
**Assignment**: Run `docker-compose -f docker-compose.dev.local.yml build web` and verify it completes without errors. Report any build failures with full error output.

**Record actual invocations:** Document which subagent was invoked, the assignment given, completion status, and useful findings. If delegation fails, report why and note what was completed without it.

---

## Before-and-After Working-Tree Check

### Before changes
1. Run `git status --short` and `git rev-parse HEAD` from `/Users/tam0013/Documents/git/hydra_folklife/`.
2. Record complete status output, HEAD SHA, and per-target-file status/diff.
3. Preserve all pre-existing changes. A globally clean tree is not required.
4. Stop if any target file already has changes, if a pre-existing change overlaps the task, or if reliable before/after attribution is impossible. Do not reset, stash, discard, or overwrite user changes.

### After changes
1. Record `git status --short`, `git diff --stat`, and `git diff --name-only`.
2. Verify only approved target files changed relative to the recorded baseline. If a target did not need modification, explain why; if an additional file appears necessary, stop for approval rather than expanding scope.
3. Record `git rev-parse HEAD` again and confirm it is unchanged from baseline.
4. **Do NOT commit or push** — leave all changes uncommitted for human inspection.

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

### Test 4: Verify JEMALLOC is mapped into the running application process
First identify the actual Rails/web-server process; do not assume PID 1 is Ruby:
```bash
docker exec folklife ps -eo pid,args
```
Then substitute the verified application Ruby PID:
```bash
docker exec folklife sh -lc 'grep -i jemalloc /proc/<RUBY_PID>/maps'
```
**Expected:** The actual long-running Rails/web-server Ruby process has a mapped `libjemalloc.so.2` entry. Record PID, command line, and mapped library path. A separate `ruby -e` process or `ldconfig -p` output alone does not pass this test.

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

### Test 9: Application and representative regression checks
```bash
curl -f http://localhost:3002/
```
**Expected:** HTTP 200 response. In addition, identify an existing known Fedora object and verify retrieval through the application/client; execute a representative Solr query against the configured core; and load/submit the existing Blacklight search interface and verify expected results. Use existing test data and documented application routes—do not invent identifiers or introduce new fixtures/frameworks. Record the object identifier, query, route, and outcomes. If no suitable known object exists in the local dataset, document the limitation and request direction rather than claiming the check passed.

### Test 10: Verify Memcached is absent from effective configuration and runtime
```bash
docker-compose -f docker-compose.dev.local.yml config --services
docker-compose -f docker-compose.prod.local.yml config --services
docker logs folklife 2>&1 | grep -Ei 'memcache|dalli' | head -5
```
**Expected:** Neither effective service list contains a Memcached service, and application logs show no Memcached/dalli errors. Retain pre-change reference/configuration search evidence as well.

---

## Acceptance Criteria

| # | Criterion | How Verified |
|---|-----------|-------------|
| 1 | Exactly the expected files modified (6 or fewer if inspection justifies) | `git status --short` shows only target files |
| 2 | Ruby version is 3.4.13 in Dockerfile, Dockerfile.dev, and Gemfile | File content inspection |
| 3 | Folklife's existing system packages preserved (ImageMagick, Ghostscript, FFmpeg, pdftk, qpdf) | `grep` for each package name in Dockerfile apt-get line |
| 4 | JEMALLOC is mapped into the actual long-running Rails/web-server Ruby process | Test 4: `/proc/<PID>/maps` shows jemalloc mapped into the verified application process |
| 5 | active-fedora resolves to wvulibraries fork (not samvera upstream) | Test 6: `bundle info active-fedora` output |
| 6 | blacklight is pinned to ~> 7.39.0 in Gemfile and resolved in lockfile | File content + `bundle info blacklight` output |
| 7 | fcrepo container runs version 7-tomcat10 | Healthcheck passes or `docker exec fcrepo cat /usr/local/fcrepo/version.properties` |
| 8 | Solr container runs version 9.8.0 | Healthcheck passes or `docker exec solr solr status` |
| 9 | No Memcached service remains in either effective Compose configuration, and the application operates without it | Test 10: both `config --services` outputs plus pre/post reference checks and application logs |
| 10 | Tracked Gemfile.lock is consistent with justified Gemfile changes, without unrelated dependency churn | Test 5 plus complete lockfile diff review and explanation of material version/source changes |
| 11 | Application starts and representative Fedora retrieval, Solr query, and Blacklight search continue to work | Test 9: HTTP response plus recorded functional results |
| 12 | No new changes outside the approved scope; pre-existing changes are preserved | Before/after status and per-target baseline comparison |
| 13 | No commits or pushes made | Before/after `git rev-parse HEAD` is identical; working changes remain uncommitted |

---

## Data and Environment Safeguards

- Do not run `docker-compose down -v`, `docker volume rm`, prune commands, or any operation that deletes or reinitializes existing Fedora/Solr/Postgres volumes.
- Preserve existing local repository data. If an image upgrade requires a migration, volume reset, data conversion, or other potentially destructive action, stop and request separate human direction.
- `docker-compose.prod.local.yml` is a local testing configuration only; it is not production VM deployment configuration.
- Never modify production VMs, production services, or production data as part of this task.

## Stop Conditions

Stop without making further changes and report evidence if a target file has pre-existing edits; a required change falls outside the six-file scope; the lockfile is not tracked or cannot be safely updated; the ActiveFedora revision cannot be verified; dependency resolution requires broad unrelated upgrades; Memcached has an actual consumer; existing data may be affected; the Docker build or runtime tests require destructive actions; or the required local environment is unavailable.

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
| Schema or solr9-setup changes | Do not assume schema compatibility solely from version numbers; retain existing schema/configuration and validate representative searches. Any schema/configuration change is outside this task and requires separate approval |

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
5. Save a closeout summary to `projects/hydra_folklife/summaries/YYYY-MM-DD-IMPLEMENTATION-RUBY-UPGRADE.md` only if the project workflow requires one; otherwise provide the concise evidence-based handoff required by the dispatch interface

---
