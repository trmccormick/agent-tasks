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

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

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
  4. If the task is later placed in a documented workstream/phase folder rather than current, read that folder's README.md and follow its dispatch/deployment sequence.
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

# TASK: Hydra Folklife Ruby 3.4 and Local Runtime Alignment
**Status**: DRAFT
**Priority**: HIGH
**Type**: maintenance
**Created**: 2026-12-14
**Last Updated**: 2026-12-14

## Prerequisites — READ FIRST

1. `rules/GUARDRAILS.md` in the agent-tasks repository.
2. `projects/hydra_folklife/README.md`.
3. `projects/hydra_folklife/SESSION_GUIDANCE.md`, if present; verify at dispatch.
4. The supporting read-only investigation identified below.
5. This task's scope, gotchas, data safeguards, and acceptance criteria.

## Context

Hydra Folklife is a legacy Hydra collection application being maintained for operational reliability while its data is prepared for migration to WVU Knapsack (Hyku). This task aligns its **local Docker test environment** with Ruby and service versions reported as deployed, without changing production VMs, application architecture, features, or data models.

**Relevant project context and evidence**
- `projects/hydra_folklife/README.md` — project workspace and scope entry point.
- `projects/hydra_folklife/tasks/backlog/current/2026-12-14-READ-ONLY-HYDRA-RUNTIME-SETUP-COMPARISON.md` — dated comparison and investigation leads; claims must be re-verified in the private repository.
- The project README currently identifies no Folklife-specific architecture/wiki page, and no `SESSION_GUIDANCE.md` was present at the inspected agent-tasks revision. Verify whether either exists at dispatch. Read any applicable existing wiki/design page discovered in the private repository. Do not invent or create architecture documentation as part of this task.

## Architecture Gotchas

- This is temporary legacy-application maintenance pending migration to Knapsack, not a modernization program.
- Fedora 7 production compatibility is already established. Do not reopen Fedora 6-to-7 compatibility research or modify production VM configuration.
- `docker-compose.*.local.yml` files are local test configurations, not production deployment manifests.
- Preserve document-processing support: ImageMagick, Ghostscript, FFmpeg, pdftk, and qpdf. Verify the effective ImageMagick policy in the new image; do not silently skip it.
- Existing Fedora, Solr, and Postgres volumes may contain valuable local data. Do not start upgraded services against those volumes until a verified backup/snapshot or explicit human disposable-data waiver is recorded.
- Solr index compatibility is not assumed across versions. Never point Solr 9.8 at the only copy of a Solr 9.5 index.
- No schema, Solr configset, application feature, infrastructure, or production change is authorized. If any is required, stop for human scope approval.
- `fiddle` and `benchmark` are distinct libraries. Do not substitute one for the other or change either without independent evidence.
- Keep the six-file implementation boundary. Repo-wide searches are read-only discovery; findings outside the boundary are reported, not silently edited.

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
**Why This Agent**: Human-selected agent/session with verified access to the private Folklife repository, Docker environment, and required local data  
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

**The implementation boundary is these six files.** Do not assume all six require edits. If inspection reveals a file does not need changing, document why and exclude it. If another file must change, stop and request human scope approval.

---

## Required Changes per File

### Files 1 & 2: `Dockerfile` and `Dockerfile.dev`

#### Change A — Ruby base image
- **Line 4**: `FROM ruby:3.3.5` → `FROM ruby:3.4.13`

#### Change B — System packages (ADD, do NOT replace)
Folklife's existing packages must be preserved. Add PEC's additional packages to the existing list.

- **Current** (line 7): `build-essential libpq-dev nodejs vim cron imagemagick ghostscript ffmpeg pdftk qpdf`
- **Add when required by actual Ruby build or existing Dockerfile commands**: `libyaml-dev pkg-config libxml2-dev libxslt-dev libffi-dev zlib1g-dev liblzma-dev libgmp-dev git`.
- **Optional only when an existing build step needs them**: `curl gnupg2`.
- **Add explicitly**: `libjemalloc2`, because Change C requires a deterministic lookup of the package-owned library.
- Preserve the complete existing package list, including ImageMagick, Ghostscript, FFmpeg, pdftk, and qpdf. Do not replace it with a peer's list.

Rationale: Folklife's existing packages (ImageMagick, Ghostscript, FFmpeg, pdftk, qpdf) support the collection's document processing pipeline. PEC uses a different layout (separate imagemagick/ghostscript install after ADD), but Folklife's combined approach is valid and must not be changed without evidence of a problem.

#### Change C — JEMALLOC path fix
- Replace the architecture-specific hard-coded path with a deterministic lookup of the installed `libjemalloc2` package contents.
- The Docker build must fail if the package is absent, no `libjemalloc.so.2` file is found, or the selected file is unreadable. Do not select an arbitrary first match from an unrestricted filesystem search.
- Create a stable symlink at `/usr/local/lib/libjemalloc.so.2` pointing to the verified package-owned library, and set `LD_PRELOAD` to that absolute symlink path for the application container.
- Do not claim `/usr/local/lib` is automatically searched by the dynamic linker; the absolute `LD_PRELOAD` path makes the configured target explicit.
- Avoid adding a profile script unless testing demonstrates that the application launch path needs it; Docker `ENV` should cover container processes.
- Install `libjemalloc2` explicitly and use its package file list (for example, `dpkg -L libjemalloc2`) to locate the exact library; do not use an unrestricted filesystem search.
- Place `LD_PRELOAD` Docker `ENV` after build-time dependency installation/compilation so it does not affect Bundler or native-gem build steps. Confirm the symlink points to the package-owned file.
- Verify the actual Rails/web process with `/proc/<PID>/maps` and, where permissions permit, `/proc/<PID>/environ`. Record whether cron-launched jobs are used; Docker `ENV` may not reach an independently managed cron daemon/job. Verify separately if cron processing is in scope, or record the limitation.
- Verify the lookup and symlink on the actual target image architecture. Preserve all other existing Dockerfile behavior.

#### Change D — ImageMagick policy handling
- Determine the actual ImageMagick major version, package, policy-file path, and Debian base release in the built Ruby 3.4.13 image; do not assume the ImageMagick 6 path.
- Apply the existing intended PDF coder and disk-limit policy changes to the policy file actually installed (ImageMagick 6 or 7).
- The Docker build must fail clearly if ImageMagick is installed but its policy file cannot be located, or if expected policy entries cannot be updated. Do not silently skip the policy adjustment.
- Verify the effective result inside the built image with `identify -list policy` (or the installed ImageMagick 7 equivalent). Record effective PDF coder rights and disk resource limit, and confirm the PDF coder is available.
- Do not pin a Debian suite or change the base distribution without human approval. If the Ruby image base differs from the established runtime in a way that changes document processing, stop and report.

#### Do NOT add Yarn
Neither Folklife nor PEC uses JS bundling (importmap line is commented out). Adding Yarn would be unnecessary.

### File 3: `hydra/Gemfile`

| Line | Current | Proposed |
|------|---------|----------|
| 3 | `ruby '3.3.5'` | `ruby '3.4.13'` |
| 22 | Existing `fiddle` declaration | No change unless independently justified; assess `fiddle` and `benchmark` separately |
| 52 | Current upstream branch source | Read-only candidate investigation only. Report exact WVU fork URL and immutable commit SHA, fetchability, ancestry/diff against the currently locked upstream revision, and compatibility evidence. Do not change Gemfile source or lockfile until the human explicitly approves that exact URL and SHA. If no suitable candidate is found or approval is not given, leave the source unchanged and record the item as blocked. |
| 54 | `gem 'blacklight'` | Add `~> 7.39.0` only if the current locked version/peer comparison shows the constraint is necessary; otherwise leave unchanged |

**Rationale and verification requirements:**
- **Ruby version**: The investigation reports Folklife on 3.3.5 and peers on 3.4.13; the implementation agent must verify current declarations in the private repository.
- **fiddle / benchmark**: These are different libraries and must not be treated as substitutes. The absence of `require 'fiddle'` in application code does not rule out transitive use. Remove `fiddle` only if no direct or transitive requirement remains. Add `benchmark` only if Ruby 3.4 application or dependency behavior requires it. If neither change is justified, leave the Gemfile entries unchanged and report the scope adjustment before editing.
- **ActiveFedora**: Investigate candidate WVU fork revisions without changing Gemfile or lockfile. Report the exact repository URL and immutable commit SHA, whether that SHA is fetchable, ancestry and relevant diff against the currently locked upstream revision, and compatibility evidence for Folklife's dependency graph. Present the evidence for human approval. Only after the human approves that exact URL and SHA may the implementation agent change the source and resolve the lockfile. If no candidate is suitable or approval is not given, leave the existing source/revision unchanged and record this item as blocked.
- **blacklight pin**: Record the current locked version and peer versions. Apply `~> 7.39.0` only if it is needed and compatible with Folklife's resolved Rails/dependency graph. If the locked version is already suitable, make no Gemfile constraint change.

### File 4: `hydra/Gemfile.lock`

Before editing, confirm the lockfile is tracked and record current `PLATFORMS`, `RUBY VERSION`, `BUNDLED WITH`, ActiveFedora GIT revision/source, and Blacklight version. If it is not tracked or ownership is unclear, stop.

Generate the lockfile only after justified Gemfile edits and in a Ruby 3.4.13 container matching the application image's OS family and target architecture. Use a one-off container with the application Gemfile/lockfile mounted and **no Fedora, Solr, or Postgres data volumes**; record `uname -m`. Do not generate the production lockfile on the macOS host. Run constrained `bundle install`; do not run unrestricted `bundle update`.

Preserve every existing platform entry; do not remove `x86_64-linux` or add an architecture-specific platform unless actual build/deployment targets require it. Explain platform additions and retain all prior supported platforms. Explain any `RUBY VERSION` or `BUNDLED WITH` change.

Allowed lockfile changes are limited to Ruby/Bundler metadata required by Ruby 3.4.13; the ActiveFedora Git source/revision if independently approved; the Blacklight version/constraint only if the pin is necessary; and direct/transitive dependency changes strictly required by those changes. Review the complete diff and stop if unrelated dependency churn occurs.

### Files 5 & 6: `docker-compose.dev.local.yml` and `docker-compose.prod.local.yml`

| Service | Current | Proposed |
|---------|---------|----------|
| fcrepo image | `fcrepo/fcrepo:6.4.0` | `fcrepo/fcrepo:7-tomcat10` |
| Solr image | `solr:9.5.0` | `solr:9.8.0` |
| memcached service | Any service block actually present and proven unused | Remove only the unused block(s) that actually exist; preserve if a consumer is found |

**Memcached removal evidence reported by the investigation (the implementation agent must independently verify):**
- No `dalli` gem in Gemfile or Gemfile.lock
- No memcache config in initializers, environment config, or YAML
- Production cache-store setting reportedly commented out; development reportedly uses `:memory_store`
- Session storage reportedly uses cookie-based `:cookie_store`
- No MEMCACHE/MEMCACHED environment variables reported

Before considering removal, inspect both Compose files and their full effective configuration, including dependencies, links, networks, environment, and service host references. Search application code/configuration, startup scripts, environment files, and direct/indirect dependencies for memcache, memcached, MEMCACHE, MEMCACHED, and dalli. Capture before/after full config and service lists. Record all existing/orphaned Memcached containers. Remove service blocks only when investigation establishes no consumer or runtime dependency remains. If any consumer/reference is found, preserve the service and related configuration, make no removal, mark the Memcached acceptance criterion BLOCKED, and stop for a human decision; the stop condition is not permission to remove it. If no consumer is found, removal may proceed within the six-file boundary. Compare the Folklife Fedora service block with a working peer's Fedora 7 service block; record differences in environment, mounts, and healthcheck, and do not change beyond the six-file boundary without approval.

**Preserved as-is:** Container names (`folklife`, `db`, `fcrepo`, `solr`), network name (`br-hydra-fl`), port assignments, fcrepo healthcheck (no auth — Folklife's local Fedora may not require it).

---

## Subagent Delegation Requirements

The implementation agent MUST delegate suitable bounded, read-only independent checks to local Ollama subagents when those subagents are actually available in the execution environment. The primary implementation agent retains responsibility for edits, Docker builds, service startup, and data-affecting actions. If no suitable local Ollama subagent is available, or a proposed check is not suitable for delegation, record the actual limitation or reason and do not claim delegation.

### Required delegation 1: Pre-change baseline and overlap check
**Assignment**: Before edits, independently capture `git status --short`, `git rev-parse HEAD`, and status/diff for each of the six target paths. Identify pre-existing changes. A globally clean tree is not required. If any target file already has modifications, or unrelated state prevents reliable attribution, stop and report; do not overwrite or reset anything.

**Evidence authority and discrepancy reconciliation**

Delegated findings are independent corroborating evidence, not authoritative verification or permission to proceed. The primary implementation agent MUST independently inspect and verify every delegated finding that affects the repository baseline, target-file scope, data protection, dependency decisions, or acceptance criteria.

For this delegation, compare the subagent's reported `git status --short`, `git rev-parse HEAD`, and six target-file status/diffs with the primary agent's own captured results.

If any discrepancy exists:
- Identify the exact conflicting observation and affected file or repository state.
- Re-run the relevant read-only check directly in the primary agent's session.
- Preserve both reported results and record the reconciliation and final verified state.
- Do not edit, overwrite, stage, or proceed past the affected safety gate until the discrepancy is resolved.

If the discrepancy cannot be resolved, stop and report the affected check as BLOCKED. A subagent's conclusion must never override contradictory primary-agent evidence.

### Required delegation 2: Independent source and evidence review
**Assignment**: Read-only review of the broader memcached/dalli reference search, ActiveFedora fork resolution evidence, lockfile diff, actual Rails-process jemalloc mapping evidence, and Fedora/Solr/Blacklight test evidence. Do not edit files, build images, start/stop containers, or access/mutate application data.

**Delegation outcome and evidence-state handling**

For each required delegation, record one actual outcome:

- **UNAVAILABLE:** No suitable local Ollama subagent was available in the execution environment.
- **DISPATCH FAILED:** A suitable subagent was available, but the invocation or dispatch did not complete successfully.
- **RESPONSE INACCESSIBLE:** The subagent was invoked, but its response or required evidence could not be retrieved or inspected.
- **COMPLETED — UNVERIFIED:** A response was received, but its findings have not yet been independently checked by the primary agent.
- **COMPLETED — VERIFIED:** A response was received and the relevant findings were independently checked and reconciled by the primary agent.

A dispatch failure or inaccessible response is not a completed check. A response containing unverified findings cannot satisfy a required verification or acceptance criterion.

When delegation does not produce usable evidence, the primary agent remains responsible for completing the check directly using available read-only methods. If direct verification is not possible, record the check as BLOCKED or UNVERIFIED, identify the missing evidence, and stop wherever that check is a prerequisite or safety gate. Do not claim that delegation or verification succeeded merely because an invocation was attempted.

For each delegation, record the subagent identity, exact assignment, invocation outcome, response availability, verification outcome, and any discrepancy or limitation.

---

## Before-and-After Working-Tree Check

### Before changes
1. Run `git status --short` and `git rev-parse HEAD` from the root of the checked-out `hydra_folklife` repository.
2. Record complete status output, HEAD SHA, and per-target-file status/diff.
3. Preserve all pre-existing changes. A globally clean tree is not required.
4. Stop if any target file already has changes, if a pre-existing change overlaps the task, or if reliable before/after attribution is impossible. Do not reset, stash, discard, or overwrite user changes.

### After changes
1. Record `git status --short`, `git diff --stat`, and `git diff --name-only`.
2. Verify only approved target files changed relative to the recorded baseline. If a target did not need modification, explain why; if an additional file appears necessary, stop for approval rather than expanding scope.
3. Record `git rev-parse HEAD` again and confirm it is unchanged from baseline.
4. **Do NOT commit or push** — leave all changes uncommitted for human inspection.

---

## Implementation Steps

Perform these steps in order after the task has passed review, been promoted, and been dispatched.

### Step 1 — Establish repository and version baseline (read-only)
- Record `git status --short`, `git rev-parse HEAD`, and status/diff for each of the six target files. Preserve all pre-existing changes. Stop if any target has pre-existing modifications or attribution is unreliable.
- Confirm `hydra/Gemfile.lock` is tracked.
- Search the entire Folklife repository for `3.3.5`, `6.4.0`, `9.5.0`, and `fedora6`. Record every hit and explain why it remains unchanged; request scope approval if a non-target file must change.
- Record actual Ruby, Rails, Fedora, Solr, ImageMagick, and Bundler versions/configuration currently used by the local test stack.

### Step 2 — Capture pre-change functional baseline (read-only)
- On the existing Fedora 6.4 / Solr 9.5 stack, record one known Fedora object retrieval, one representative Solr query and result count, and one Blacklight search route/query/result.
- Record exact object identifier, query, route, HTTP status, and result evidence so the same checks can be repeated after the upgrade.
- Record Solr core status at `/solr/admin/cores?action=STATUS` and inspect startup logs for core initialization/load errors.
- If no known object or suitable search is available, stop and ask for direction; do not invent identifiers, data, or fixtures.
- Do not perform write/index testing unless the human explicitly authorizes a throwaway-object round trip. Otherwise record write/index compatibility as an untested risk.

### Step 3 — Protect local data before any upgraded service starts
- Identify actual named volumes and bind mounts used by Fedora, Solr, and Postgres from effective Compose configuration.
- Before the first start of upgraded images against existing data, create and verify a restorable backup/snapshot of all three data stores, or obtain an explicit human statement that local data is disposable and may be recreated.
- Preserve the pre-upgrade Solr index separately; do not assume Solr 9.8 data can be reopened by Solr 9.5.
- If backup/snapshot cannot be completed or verified and no human waiver exists, stop. Do not run upgraded services against the only copy of existing data.

### Step 4 — Verify proposed changes before editing
- Verify actual Dockerfile base distribution and ImageMagick version/policy location.
- Verify ActiveFedora fork commit availability and compare the proposed revision with the currently locked upstream revision; document relevant ancestry/diff and compatibility evidence.
- Record current locked Blacklight version and explain whether the proposed pin is necessary. No pin change is acceptable if the current resolved version is already suitable.
- Record Rails version. Check Ruby 3.4 bundled-gem behavior for `base64`, `bigdecimal`, `csv`, `drb`, `mutex_m`, `observer`, and `getoptlong`. Search application and relevant dependency code for requires/usage; identify existing document-processing, CSV/export, derivative, or scheduled paths that should be exercised. Add a Gemfile dependency only when an actual app/dependency path requires it.
- Assess `fiddle` and `benchmark` independently. Make no change to either unless justified.

### Step 5 — Edit only justified in-scope files
Apply only changes described above, retaining existing behavior and package support. Any additional file requirement, schema/configset change, or unapproved data operation is a stop-and-escalate condition.

### Step 6 — Generate and review the lockfile
Follow the constrained container/platform sequence in File 4. Record architecture, platform list before/after, Ruby/Bundler metadata, source/revision changes, and complete material dependency diff.

### Step 7 — Validate image builds and effective Compose configuration
Build the development web image and validate both local Compose files without starting the production-local stack. Confirm resolved Fedora/Solr image tags and digests. Verify effective ImageMagick policy and package-owned jemalloc path in the built image.

### Step 8 — Start only the protected development stack and run post-change checks
Proceed only after Step 3 data protection is satisfied. Run the tests below, compare the three functional checks with the pre-change baseline, and record differences. Do not run destructive cleanup commands.

### Step 9 — Close out without committing
Record before/after status, diffs, test evidence, subagent use, unresolved risks, and remaining human decisions. Leave the Folklife working tree uncommitted and do not push.

## Local Integration Test Sequence

Run commands from the Folklife repository root. Use existing container names and actual configured endpoints; do not assume default routes or anonymous access.

## Environment-Adaptive Command Requirements

Do not assume a particular host shell, Docker Compose generation, or utility set. Detect and record available tools before running tests.

- Prefer Docker Compose v2 (docker compose) when its version command succeeds; otherwise use legacy docker-compose only when command -v confirms it exists. If neither is available, stop and report the limitation.
- Use POSIX sh unless Bash is explicitly detected and required. Do not assume bash, ps, or curl exists.
- Check each required utility before relying on it. Use available equivalents; if no safe equivalent exists, record the exact gap and leave the affected verification blocked rather than silently skipping it.
- If ps is absent, identify processes through Docker/container inspection or /proc/<PID>/cmdline; if /proc is unavailable or unreadable, report that limitation.
- Derive the application route, host/port mapping, authentication requirements, and Fedora/Solr endpoints from actual Compose configuration and application settings. Do not assume port 3002 or a particular URL.
- Do not use curl -f as the sole success criterion. Record HTTP status and relevant response; interpret redirects, 401, 403, and 404 against the configured route/authentication contract instead of treating them automatically as application failure. Use another available HTTP client if curl is absent.
- Record exact command variants and tool versions so evidence is reproducible.

### Test 0 — Pre-change functional baseline (before any edits)
On the existing Fedora 6.4 / Solr 9.5 stack, record:
- One known Fedora object retrieval (identifier, endpoint, auth mode, status/result).
- One representative Solr query against the configured core (query and result count).
- One Blacklight search route/query/result.
- Solr core STATUS response from `/solr/admin/cores?action=STATUS` and startup-log evidence for core initialization/load errors.

Repeat these exact read-only checks after the upgrade. If no known object or suitable search is available for the pre-change baseline, stop before making edits and ask the human to identify a safe target or authorize an alternate read-only baseline. Do not invent identifiers, data, or fixtures. In that case, Criterion 18 remains blocked/unverified; do not treat the missing baseline as a pass. Do not perform a write/index round trip unless the human explicitly authorizes a throwaway-object test; otherwise record write/index compatibility as untested.

### Test 1 — Docker development image build
Use the detected Compose v2 or legacy command; do not assume either executable name. Build the web service only after verifying it exists in effective configuration. Record base OS, Ruby 3.4.13, ImageMagick version/policy location, libjemalloc2 package path, and built image ID/digest. Verify effective ImageMagick policy and record Fedora/Solr image digests.

### Test 2 — Validate both local Compose configurations and production-local build without starting it
Using the detected Compose command, validate both local configurations. If the production-local configuration defines a web build service, build it; do not start that stack. Record effective service lists and image references.

### Test 3 — Protect data, then start only the development stack
Identify and record every named volume and bind mount used by Fedora, Solr, and Postgres from effective Compose configuration and container inspection. For each store, record its source volume/path, backup method and destination, artifact identifier and timestamp, and consistency procedure (such as service quiescence or a storage-level consistent snapshot). Verify backup integrity using the backup tool's verification/checksum facility. Document a concrete restore procedure and rollback point for each store. Preserve the pre-upgrade Solr index separately; do not assume Solr 9.8 data can be reopened by Solr 9.5. Perform an isolated restore test where safe without overwriting original volumes. If a restore test is unsafe or impractical, record the exact limitation and residual risk and obtain explicit human acceptance before upgraded services access existing data. An explicit human disposable-data waiver remains an alternative but must identify the data that may be recreated.

Do not start upgraded services against existing data until backup/restore evidence is complete or the human has explicitly accepted the documented verification gap or disposable-data waiver. If neither condition is met, stop.

After the data-protection decision and evidence are recorded, start the development stack using the environment-adaptive Compose command defined below. Memcached may be absent only if its removal was justified by the no-consumer investigation. Healthchecks must pass, and no unexpected empty/reinitialized data stores may appear.

### Test 4 — Verify Ruby version
```bash
docker exec folklife ruby --version
```
**Expected:** `ruby 3.4.13`.

### Test 5 — Verify JEMALLOC in the actual application process
Check which inspection utilities exist in the host and container before using them. Use ps when available; otherwise identify the Rails/web-server process through container runtime inspection or /proc/<PID>/cmdline. Do not assume PID 1 is Ruby. Verify package ownership and symlink target using available package/file inspection utilities; if a utility is absent, use an available equivalent and record it. Inspect /proc/<RUBY_PID>/maps and /proc/<RUBY_PID>/environ from inside the container when mounted and readable. POSIX sh is sufficient; do not require Bash. Record PID, command line, mapped path, and environment evidence. A separate ruby -e process or ldconfig output alone does not pass. If /proc inspection is unavailable, report the exact limitation and leave the criterion unverified. If cron-launched jobs are used, separately verify their environment or record the limitation.

### Test 6 — Verify gem resolution
Use the available POSIX shell; do not require Bash. Run bundle check from /home/hydra inside the Folklife container. If the image lacks sh or the required command, record the limitation and use an available equivalent.

### Test 7 — Verify ActiveFedora candidate and Blacklight resolution
Record the current ActiveFedora lockfile source/revision and complete the read-only WVU fork candidate investigation described above. Present the exact candidate URL/SHA, fetchability, ancestry/diff, and compatibility evidence for human approval. Until the human approves that exact URL and SHA, do not change the Gemfile source or lockfile; retain the existing source and record the proposed switch as blocked. If approved, verify the lockfile records the exact approved remote and SHA and independently confirm that SHA is fetchable. Record the resolved Blacklight version and explain whether a new Gemfile constraint was needed. bundle info is supplemental evidence, not proof of the source revision.

### Test 8 — Verify Rails boots without mutating the database
Use the detected available shell inside the container, preferring POSIX `sh`. Execute `bundle exec rails runner "puts Rails.version"` from `/home/hydra` without running database migrations or schema mutations. Do not assume Bash is installed. If no suitable shell or execution method is available, record the limitation and leave the Rails boot verification BLOCKED/UNVERIFIED.

**Expected:** Rails boots and prints the verified Rails version. Do not run `db:migrate`, schema dumps, or any database/schema mutation as a boot test.

### Test 9 — Verify Folklife connectivity to Fedora 7
Derive the Fedora REST URL and authentication requirements from Folklife's actual application configuration and effective Compose configuration; do not assume `/fcrepo` is the REST root or that anonymous access is enabled. Run the request with configured credentials, record the exact URL (redact secrets) and HTTP status, and verify a representative authenticated REST response. Interpret redirects/401 responses against the configured endpoint/auth contract.

### Test 10 — Application and representative regression checks
Derive the application URL from effective Compose port mapping and application configuration; do not assume port 3002. Check whether curl or another HTTP client is available. Record HTTP status, redirect behavior, and response. Do not use curl -f alone or treat redirects/401/403/404 automatically as application failure; assess them against the configured route and authentication contract. Compare the application response and exact Fedora object retrieval, Solr query/result count, and Blacklight route/query/result captured in Test 0. Report differences. Re-check Solr core STATUS and inspect startup logs for core initialization/load errors. If an existing document-processing, PDF/derivative, or CSV/export path is available and safe to exercise with existing data, run one representative path and record the result. If none exists or none can be safely exercised, document the searches/paths checked and why no safe path was available; do not create fixtures or new test frameworks. A passing HTTP route alone is insufficient. Use existing data/routes only. Do not write/index an object unless the human authorized a throwaway round trip; otherwise record that behavior as untested.

### Test 11 — Verify Memcached use or justified removal
Capture full effective Compose configuration and service lists for both Compose files before and after edits. Search effective configuration for memcache, memcached, dependencies, links, host environment references, and dalli; record existing/orphaned Memcached containers. Search application/config/scripts/env and dependency manifests. Verify application startup configuration; an empty log grep alone is not proof of non-use. If any consumer/reference exists, preserve the service/configuration, do not delete an orphan container, record the evidence, and mark Criterion 9 BLOCKED pending human decision. If no consumer/reference exists, document the evidence supporting removal and verify effective configuration after removal. Do not delete an existing/orphaned container without human approval.

## Acceptance Criteria

| # | Criterion | How Verified |
|---|-----------|-------------|
| 1 | No task-attributable changes outside the six target files; any target file not changed is accounted for | Before/after `git status --short` and `git diff --name-only`, compared with the recorded baseline; explain excluded target files |
| 2 | Ruby version is 3.4.13 in Dockerfile, Dockerfile.dev, and Gemfile | File content inspection and runtime `ruby --version` |
| 3 | Existing document-processing packages are preserved | Dockerfile package list includes ImageMagick, Ghostscript, FFmpeg, pdftk, and qpdf |
| 4 | JEMALLOC is mapped into the actual long-running Rails/web-server process | Test 5: `/proc/<PID>/maps` must show `libjemalloc.so.2` mapped into the process. Record `/proc/<PID>/environ` when readable as corroborating evidence of the expected `LD_PRELOAD` configuration; environment configuration alone does not prove mapping. If process mapping cannot be inspected, leave the criterion BLOCKED/UNVERIFIED. |
| 5 | ActiveFedora source remains unchanged unless the human approves the exact candidate WVU fork URL and immutable SHA; if approved, the lockfile resolves to that exact approved revision | Read-only candidate report with exact URL/SHA, fetchability, ancestry/diff, and compatibility evidence; explicit human approval; then lockfile remote/revision and independent fetchability verification. Without approval, unchanged source is the required outcome and the proposed switch remains blocked. |
| 6 | Blacklight is constrained only if necessary and the resolved version is recorded | Current lock version, peer comparison, Gemfile constraint, and lockfile resolution; document no-change if already suitable |
| 7 | Fedora container uses intended `7-tomcat10` image and reports Fedora 7 at runtime | `docker inspect` image reference/image ID/digest plus authoritative runtime version endpoint/file; healthcheck alone is insufficient |
| 8 | Solr container runs 9.8.0 and its core loads successfully | `docker inspect` image reference/image ID/digest plus Solr system-info endpoint, core STATUS response, and startup logs |
| 9 | Memcached is removed only when investigation finds no consumer/reference; if any consumer exists, preserve it and leave this criterion BLOCKED pending human decision | Test 11: before/after effective configs and service lists, application/config/dependency searches, startup configuration, and runtime/orphan evidence |
| 10 | Tracked Gemfile.lock is consistent with justified Gemfile changes, retains supported platforms, and has no unrelated dependency churn | Complete lockfile diff, before/after PLATFORMS/RUBY VERSION/BUNDLED WITH, container architecture, and explanation of material changes |
| 11 | Application and the same representative Fedora retrieval, Solr query, and Blacklight search work relative to the pre-change baseline; Solr core initializes | Test 0/Test 10 exact baseline-to-post-change comparison, including object identifier, query/result count, route/query/result, core STATUS, and startup logs. This is the single functional-regression acceptance criterion; Criterion 18 covers completeness of the evidence record. |
| 12 | All pre-existing working-tree changes are preserved and no target-file overlap was overwritten | Recorded pre-change status/diffs compared with final state |
| 13 | No commits or pushes made | Before/after `git rev-parse HEAD` is identical; working changes remain uncommitted |
| 14 | Ruby 3.4 bundled-gem usage is checked and any added dependency is justified | Rails version and requires/usage scan for `base64`, `bigdecimal`, `csv`, `drb`, `mutex_m`, `observer`, and `getoptlong`; exercise one existing document-processing/CSV/derivative path when one exists and can be run safely. If none is available, record the paths searched and why none was safe; do not create fixtures. The bundled-gem usage analysis remains mandatory. |
| 15 | ImageMagick policy is applied and effective in the built image | ImageMagick version, policy-file path, `identify -list policy`, PDF coder availability, and disk limit evidence |
| 16 | Existing Fedora, Solr, and Postgres data is protected before upgraded services start, with recoverability demonstrated or any verification gap explicitly accepted by the human | Per-store volume/bind-mount inventory, backup method/location, consistency procedure, artifact ID/time, integrity verification, restore procedure/rollback point, isolated restore test where safe, or explicit human acceptance of documented residual risk/disposable-data waiver |
| 17 | Repository-wide old-version references are accounted for | Recorded search results for `3.3.5`, `6.4.0`, `9.5.0`, and `fedora6`; out-of-scope edits require approval |
| 18 | All required baseline and post-change functional evidence is recorded, with no invented targets or fixtures | Confirm the evidence record contains the exact pre-change and post-change Fedora object retrieval, Solr query/result count, Blacklight route/query/result, HTTP status, and Solr core initialization evidence. If a valid baseline target cannot be identified, stop before edits and leave functional verification BLOCKED/UNVERIFIED pending human direction; do not invent targets or treat missing evidence as a pass. |

## Data and Environment Safeguards

- The first start of upgraded Fedora/Solr images against existing data is gated by per-store backup evidence including identified volume/bind mount, method/location, consistency procedure, artifact ID/time, integrity verification, and restore procedure/rollback point. Perform an isolated restore test where safe. If not safe/practical, document the exact gap and residual risk and obtain explicit human acceptance before startup. An explicit human disposable-data waiver is also valid. This gate is mandatory, not advisory.
- Do not run `rails db:migrate`, `db:schema:dump`, `db:structure:dump`, or any database/schema mutation as a boot test. No schema change is authorized.
- Do not run `docker-compose down -v`, `docker volume rm`, prune commands, or any operation that deletes or reinitializes existing Fedora/Solr/Postgres volumes.
- Preserve existing local repository data. If an image upgrade requires a migration, volume reset, data conversion, or other potentially destructive action, stop and request separate human direction.
- `docker-compose.prod.local.yml` is a local testing configuration only; it is not production VM deployment configuration.
- Never modify production VMs, production services, or production data as part of this task.

## Stop Conditions

Stop and report if a required human data-protection decision is missing; backup integrity cannot be verified or a documented verification gap has not been explicitly accepted; a baseline check cannot be captured; any target file has pre-existing edits; a required change falls outside the six-file scope; the lockfile is not tracked or cannot be safely updated; an ActiveFedora source change is proposed without explicit approval of the exact URL and immutable SHA; dependency resolution requires broad unrelated upgrades; bundled-gem/document-processing compatibility cannot be assessed; Memcached has an actual consumer (preserve it, mark Criterion 9 BLOCKED, and request a human decision); ImageMagick policy cannot be applied and verified; existing data may be affected; runtime tests require destructive actions; or the required local environment is unavailable.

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

## 🔴 REVIEW GATE — STOP BEFORE COMMITTING (MANDATORY)

Implementation and verification may proceed only after this draft has passed independent review, human review, and the designated final readiness check/promotion.
1. Complete authorized implementation and verification steps and preserve evidence.
2. Request reviewer assessment with the evidence package. The reviewer issues GO, REVISE, or STOP.
3. If REVISE, address listed issues, re-test, and request another assessment. If STOP, cease work and await human direction.
4. Even after reviewer GO, do not commit, push, or mark the task complete without separate explicit human authorization for the specific action. Authorization to commit does not imply authorization to push.
5. Leave all Folklife changes uncommitted and unpushed for human inspection.

## Commit Instructions

**No commit or push is authorized by this task.** Leave all Folklife changes uncommitted. A later human instruction must explicitly authorize a commit; push requires a separate explicit instruction. Reviewer GO is not commit/push authorization. Do not stage or commit application changes as part of closeout.

Task lifecycle movement in `agent-tasks` is governed by the Agent Dispatch Interface and `SESSION_CLOSEOUT.md`. Do not independently move this task to `completed/`; completion movement/status changes require the project workflow's review and human authorization chain.

## Documentation

- No project wiki/architecture document is currently identified by the project README. Read any applicable existing design page discovered in the private repository.
- Do not create or expand architecture documentation as part of this bounded maintenance task.
- Record newly discovered documentation gaps or version-reference inconsistencies in the handoff only; a separate documentation task requires human approval.

## Workstream / Phase Context

- **Phase folder**: none — standalone maintenance task.
- **Phase README**: none.
- **Feature branch**: N/A; preserve the currently checked-out Folklife branch and do not create/switch branches without human authorization.
- **Base/integration branch**: N/A for this uncommitted local validation task.

## Development and Review Path

- **Task type**: standalone local runtime maintenance.
- **Development branch**: preserve the currently checked-out branch; do not switch branches.
- **Local verification**: development Compose stack and tests in this task.
- **Development VM review**: none; no shared VM or production environment changes are authorized.
- **Review confirmation**: independent reviewer assesses evidence; human inspects uncommitted working tree and runtime results.
- **PR target**: none in this task; no commit or push.

## Independent Draft Review History

This task follows the staged external-review sequence. Each reviewer receives the current draft revision; the task is updated between review stages. The shared `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md` are maintained as standing references in the relevant review workspace and should not be repeatedly re-uploaded when already available there.

| Stage | Review outcome | Disposition / follow-up |
|---|---|---|
| Copilot — initial technical review | GO WITH REQUIRED CHANGES | Required findings were incorporated into the revised draft. |
| Perplexity — second technical review | REVISE | The original review identified 17 findings. The draft was revised to address its actionable findings, including baseline checks, data safeguards, runtime verification, lockfile controls, and review/dispatch boundaries. |
| Gemini — third technical review | REVISE | The review identified dispatch-path/status, Ollama delegation, readiness-checklist, template-order/type, and test-fallback concerns. Direct comparison with `TASK_TEMPLATE.md` at the reviewed commit confirms the dispatch block's `backlog/current/` source, `backlog` → `active` transition, and `find agent-tasks/...` command match the canonical block; these are intentional because dispatch occurs only after promotion. The draft checklists correctly remain unchecked until the designated final checker performs repository verification. The task was revised for clearer Ollama availability language and explicit safe-unavailable outcomes for Criteria 14 and 18. The `maintenance` value is listed in the template's filename-type convention but omitted from its frontmatter example enum; this is a shared-template inconsistency, not a reason to misclassify this maintenance task. |
| Copilot — current rotation, first review of revision `5fe1c986943aa6c64171f1d530589109aca7aaee` | REVISE (provisional) | The task-only review could not access the saved Skill instructions, shared review guide/template, project guidance, or private application repository, and could not verify the requested commit directly. Reconciliation: the stale Gemini-next handoff/Progress references are valid and are corrected below. The ActiveFedora and Memcached findings are not accepted as contradictions: their verification/consumer conditions are explicit stop gates, while the acceptance criteria define the successful completion state. The build/backup concern is not a demonstrated sequencing defect: image/config validation precedes service startup, and the data-protection gate explicitly precedes upgraded services accessing existing volumes. Repository-dependent facts remain assigned to later direct verification. |
| Perplexity — attempted second-stage review of revision `15f71e2d5931cec423e1e7bccbcdd26aa9b6b715` | Unable to complete — no disposition | Perplexity Free-plan constraints prevented reliable delivery/review of the complete task: the daily upload allowance and task text-length limit made the full task impractical to paste, while the complete task still required an upload. This is an access/capacity limitation, not a technical REVISE or GO. The review proceeded to Gemini; Perplexity's stage remains recorded as incomplete. |
| Copilot — latest technical review of the pre-update draft (file blob SHA `6e7fa987e82a064eaa907caa93c6f3bcb09392f4`) | REVISE | Five mandatory corrections are incorporated in this revision: explicit human approval of an exact ActiveFedora fork URL/SHA before source changes; separation of required runtime objectives from conditional dependency changes; consistent Memcached no-consumer/removal and BLOCKED behavior; operational per-store backup/integrity/recovery evidence with explicit acceptance of any restore-test gap; and environment-adaptive Compose/shell/utility/endpoint/HTTP verification. |
| Gemini — third-stage technical review of revision `15f71e2d5931cec423e1e7bccbcdd26aa9b6b715` | REVISE | Gemini re-raised template concerns about `type: maintenance`, section order, and unchecked readiness boxes. Reconciliation: `maintenance` is explicitly permitted by the template's filename convention but omitted from its type examples, so this is a shared-template inconsistency rather than a reason to misclassify the task; the review guide requires the readiness checklist section to be present, while the task assigns completion of its boxes to the final checker; neither the guide nor template makes section order a mandatory GO condition. The actionable workflow correction is to replace the stale all-three-reviewers-GO rule with the human-defined one-GO threshold and accurately record the incomplete Perplexity stage. Gemini's REVISE is recorded; the rotation now repeats with Copilot on the next revision. |
| Copilot — next technical review of revision `b1546da4c39d7e6ee641447156f25fc13f168563` | REVISE | Two moderate findings: primary-agent reconciliation was not explicit when delegated baseline findings disagreed; delegation outcomes did not adequately distinguish unavailable, failed dispatch, inaccessible response, completed-but-unverified, and completed-verified evidence. Both were incorporated with explicit discrepancy-resolution and evidence-state rules. Acceptance checks were also refined for jemalloc mapping proof, functional-test criterion overlap, and the Test 8 shell assumption. |

**Review boundary:** These are draft-specification reviews only. Reviewers must follow the shared review guide and their agent-specific instructions, use GO / REVISE / STOP, distinguish evidence from assumptions, and must not execute the task, edit repository files, dispatch agents, commit, push, promote, or authorize implementation. A reviewer disposition does not replace human review or the designated final readiness check.

**Current handoff:** Copilot reviewed revision `b1546da4c39d7e6ee641447156f25fc13f168563` and returned REVISE with two moderate evidence-handling findings: require primary-agent reconciliation of consequential discrepancies in delegated findings, and distinguish unavailable/failed/inaccessible/unverified subagent outcomes from completed verified checks. Both findings have been incorporated. The revision also tightens acceptance evidence: jemalloc process mapping is proven by `/proc/<PID>/maps` with environment as corroboration; duplicated functional-regression criteria 11 and 18 now have distinct roles; and Test 8 no longer assumes Bash. The earlier five Copilot corrections remain in place. The next reviewer is Copilot, restarting the Copilot → Perplexity → Gemini rotation after REVISE. Continue until one reviewer returns GO on the current revision; that GO completes the technical-review gate and permits handoff to Haiku. It does not itself promote the task or authorize implementation. Keep this task in tasks/backlog/drafts/ with status: draft pending the separate human/final-readiness workflow.


## Progress / Resume

Update this block at session closeout if work stops before completion.

- **Done so far**: Draft specification only; no Folklife implementation has been authorized or performed. Copilot's two latest REVISE findings and the associated acceptance-criteria refinements have been incorporated.
- **Next step**: Submit the revised current draft to Copilot, then continue Copilot → Perplexity → Gemini in rotation. If Perplexity cannot complete a full review because of its Free-plan upload/text limits, record the limitation and no disposition, then proceed to Gemini. Any REVISE requires reconciliation and restarts the rotation with Copilot. One GO from any reviewer on the current revision is sufficient to pass the technical-review gate and hand the task to Haiku; unanimous or three-reviewer GO is not required. The GO does not itself promote the task or authorize implementation; retain the separate human review and final-readiness process.
- **Last verified fact (with command)**: The immediately preceding verified draft revision was blob SHA `9c240d8a8fa6ddad05d821e09cea3dd877dc1ca2`; the final revision incorporating this closeout's progress-pointer correction was re-fetched from `main` and verified. Copilot's two latest REVISE findings and the acceptance-criteria refinements are incorporated. Private Folklife repository/runtime facts remain unverified.
- **Local-only commits**: N/A — no Folklife repository changes.
- **Owning session / window label**: planning/revision session.

## Completion Report

To be filled by the implementation agent after authorized work and verification.

- **Completed by / date**:
- **Final test results**:
- **Evidence basis**: direct verification, supplied evidence, or reported result (identify source).
- **Files changed**: list each approved path actually changed and explain any excluded path.
- **Data protection**: verified backup/snapshot or human disposable-data waiver reference.
- **Pre/post baseline comparison**: Fedora object, Solr query/result count, Blacklight route/query/result.
- **Image/runtime evidence**: Ruby, Rails, Fedora, Solr, ImageMagick policy, jemalloc process mapping, image digests.
- **Dependency evidence**: ActiveFedora revision/diff, Blacklight resolution, Ruby bundled-gem assessment, lockfile platforms and material diff.
- **Subagent delegation**: exact subagent identity, assignment, invocation/result status, and findings; or precise reason unavailable.
- **Issues / follow-up / untested risks**:
- **Authorization state**: no commit/push unless separate human authorizations are documented.

## Handoff Summary

At closeout provide one concise evidence-based line covering files changed, baseline comparison, data-protection status, test status, untested risks, and next required human/reviewer action. Do not claim completion if any mandatory check is blocked or unverified.

## Dependencies

- **Prerequisite**: Read-only investigation `2026-12-14-READ-ONLY-HYDRA-RUNTIME-SETUP-COMPARISON.md` is available in `backlog/current/`; its claims still require direct verification.
- **Blocked by**: Human review/approval of this draft and designated final readiness check/promotion. After dispatch, first upgraded-stack startup is separately blocked by verified data backup/snapshot or explicit human disposable-data waiver.
- **Blocks**: none known.
- **Related tasks**: `2026-12-14-READ-ONLY-HYDRA-RUNTIME-SETUP-COMPARISON.md`.

---

## Closeout Requirements

1. Record the before-and-after working-tree state (git status, git diff --stat)
2. Record all test results (pass/fail/blocked for every test, with exact evidence)
3. Record subagent invocations: which was used, assignment given, completion status, findings
4. Leave all changes uncommitted in the Folklife working tree for human inspection
5. Save a closeout summary to `projects/hydra_folklife/summaries/YYYY-MM-DD-IMPLEMENTATION-RUBY-UPGRADE.md` only if the project workflow requires one; otherwise provide the concise evidence-based handoff required by the dispatch interface

