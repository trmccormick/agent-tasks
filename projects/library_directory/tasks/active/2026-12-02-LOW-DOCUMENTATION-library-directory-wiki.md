---
status: active
resume: false
priority: LOW
type: documentation
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

# Task: Create Project Wiki for library_directory

**Filename:** `2026-12-02-LOW-DOCUMENTATION-library-directory-wiki.md`  
**Created:** 2026-12-02  

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). This block carries no placeholders at all — every value is filled in. Change nothing else.

```
You are **Implementation Agent**.

Project: WVU Libraries Directory
Task: <agent-tasks>/projects/library_directory/tasks/backlog/2026-12-02-LOW-DOCUMENTATION-library-directory-wiki.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/library_directory/tasks/backlog/2026-12-02-LOW-DOCUMENTATION-library-directory-wiki.md
       git ls-files --error-unmatch projects/library_directory/tasks/backlog/2026-12-02-LOW-DOCUMENTATION-library-directory-wiki.md
     If the source is not tracked, stage the source first:
       git add projects/library_directory/tasks/backlog/2026-12-02-LOW-DOCUMENTATION-library-directory-wiki.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/library_directory/tasks/backlog/2026-12-02-LOW-DOCUMENTATION-library-directory-wiki.md \
              projects/library_directory/tasks/active/2026-12-02-LOW-DOCUMENTATION-library-directory-wiki.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/library_directory/tasks/active/2026-12-02-LOW-DOCUMENTATION-library-directory-wiki.md
       test ! -e projects/library_directory/tasks/backlog/2026-12-02-LOW-DOCUMENTATION-library-directory-wiki.md && test -f projects/library_directory/tasks/active/2026-12-02-LOW-DOCUMENTATION-library-directory-wiki.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the synthesis report. Do not begin investigation or implementation until Step 0 and the initial synthesis report are complete.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/library_directory/tasks -name "2026-12-02-LOW-DOCUMENTATION-library-directory-wiki.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/library_directory/README.md
  3. <agent-tasks>/projects/library_directory/SESSION_GUIDANCE.md (if the project has one)
  4. The task file. It holds what is specific to this task; the files above hold standing rules.

CRITICAL: Save synthesis report as MD file to summaries folder BEFORE starting investigation.
  Summaries path: <agent-tasks>/projects/library_directory/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Update the report after Step 0/before investigation, after investigation/before implementation, and after implementation/verification.
  In chat, provide only the report path and concise status; do not paste the report or raw command output.

Closeout: follow SESSION_CLOSEOUT.md only.
```

**IMPORTANT: Do not modify or abbreviate the text above.**
Copy it exactly as-is when dispatching this task to an agent.
This is the startup contract — every element is required.

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the sections below.
The dispatch interface above is ONLY the bootstrap instructions.


---

## 🟡 DRAFT STATUS NOTE

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting review approval. It has NOT yet been approved for backlog.

**Current State**: In `tasks/drafts/` committed to git  
**Next Step**: Review agent assessment → Human approval → Move to `tasks/backlog/` by human  
**Do NOT dispatch to implementation agents** until this task is in `tasks/backlog/` with `status: backlog`

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

---

## Agent Assignment (Human-filled, not seen by agents)

**Assigned To:** Local implementation agent (Qwen via Copilot)  
**Why This Agent:** Full repo read/write access needed; documentation task is low-risk and well-bounded  
**Supervision Level:** Standard — local Qwen on a well-specified repeat task type  

---

## Prerequisites — READ FIRST (Sequential Order)

1. **Workflow**: `/Users/tam0013/Documents/git/agent-tasks/README.md` (EXECUTOR Role section)
2. **Project Guide**: `/Users/tam0013/Documents/git/agent-tasks/projects/library_directory/README.md`
3. **This Task File**: Everything below

> Agent MUST read in this order. Do not skip. Synthesis report goes in chat BEFORE starting work.

---

## Context

WVU Libraries Directory is a Rails 7.0.10 / Ruby 3.3.5 application for managing and displaying faculty/staff directory information. It uses MySQL 8.4, Elasticsearch 7.17, Docker Compose for dev environment, CAS authentication, and CarrierWave file uploads.

**Target branch:** `develop` (deployed on `directorydev.lib.wvu.edu`)  
**No wiki or docs folder currently exists** — only root-level README.md, CONTRIBUTING.md, CODE_OF_CONDUCT.md  
**NEEDS_REVIEW.md** exists in `agent-tasks/projects/library_directory/` with a gem audit organized by priority

---

## Objective

Create a `docs/wiki/` folder with a structured wiki for the library_directory project. This follows the pattern established for other WVU Libraries projects (knapsack, acda_portal) where a docs/wiki directory provides onboarding, architecture, and operational guidance.

### Target Structure

```
docs/wiki/
├── README.md                    # Wiki index / table of contents
├── getting-started.md           # Developer onboarding guide
├── architecture.md              # System architecture overview
├── deployment.md                # Deployment procedures
├── development-environment.md   # Docker/dev setup details
├── database-schema.md           # Key models and relationships
├── search-indexing.md           # Elasticsearch integration
├── authentication.md            # CAS/Rack-CAS setup
├── testing.md                   # Test suite overview
└── operations.md                # Monitoring, backups, troubleshooting
```

### Authorization to Create Docs

This task is explicitly authorized to create files under `docs/wiki/`. The entire objective is wiki creation; no files outside `docs/wiki/` may be modified. If any non-docs file would need changes, stop and report.

---

## Risk Assessment

**Risk Level:** 🟢 LOW

- Documentation-only changes, no code modifications
- `docs/`-only scope enforced by stop conditions
- Branch state is documented in docs (will be stale after merge)

---

## Acceptance Criteria

All of the following must pass for this task to be considered complete:

1. All 10 specified files exist under `docs/wiki/` (verified with `ls docs/wiki/`)
2. Each page contains literal headings `# Title`, `## Purpose`, and `## Related pages`, with prose content between (no `## Body` heading)
3. `docs/wiki/README.md` links to all 9 other wiki pages
4. Internal relative links resolve — verified by extracting `](x.md)` targets and running `test -f docs/wiki/x.md` on each
5. Secret scan returns 0 matches: `grep -rniE '(password|secret|token|key)\s*[=:]' docs/wiki/` — any match must be inspected manually; also scan for long hex/base64 strings
6. `git status --short` shows modifications exclusively under `docs/wiki/`
7. All version numbers documented are traceable to source files (Gemfile.lock, docker-compose.dev.yml, Dockerfile.dev)
8. No `.env` values are pasted into any document — only variable names listed
9. A synthesis report file exists in `summaries/` matching the pattern `YYYY-MM-DD-documentation-wiki-setup.md`
10. Each model named in `database-schema.md` matches a file in `app/models/` and a table in `db/schema.rb`

---

## Synthesis Report Template (Three Stages)

Save as MD file to `summaries/` folder. Update after each stage.

**Filename pattern:** `YYYY-MM-DD-documentation-wiki-setup.md`

### Stage 1 — Before Investigation
Record: versions derived from source files, models found, schema overview, any discrepancies from stated values.

### Stage 2 — After Investigation / Before Implementation
Record: proposed outline, version mismatches, missing documentation gaps (e.g., no deployment process in repo). **Requires human approval of approach before proceeding.**

### Stage 3 — After Implementation / Verification
Record: files created, verification results (secret scan, link check, git status), any issues encountered.

---

## Synthesis Report (Investigation Stage)

**Before writing any documentation**, complete this investigation stage and record findings in the synthesis report:

1. **Derive versions from source files** — do not rely on stated facts:
   ```bash
   grep -nE '^    rails \(' Gemfile.lock
   grep -A1 '^RUBY VERSION' Gemfile.lock
   cat .ruby-version 2>/dev/null || echo "no .ruby-version"
   grep 'image:' docker-compose.dev.yml
   grep -n '^FROM' Dockerfile.dev
   ```
2. **List all models** in `app/models/` (exclude ActiveRecord base classes)
3. **Read `db/schema.rb`** — do NOT run `rails db:schema:dump` (it rewrites the file and can cause drift from MySQL version changes)
4. **Read `config/routes.rb`** — note main route groups
5. **Check NEEDS_REVIEW.md exists** in `agent-tasks/projects/library_directory/` — if missing, note it in synthesis report

### Version Mismatch Protocol

If any derived version differs from what is stated above:
- Record the actual value in the synthesis report
- Use the actual value in documentation
- Do NOT silently correct the draft's stated versions
- Flag as a finding in the completion report

---

## Implementation Steps

### Stage 1 — Investigation (Do NOT write docs yet)

Run the commands listed in the Synthesis Report above. Record all findings in the synthesis report file. If versions differ from stated values, note them explicitly. **Get human approval of the approach before proceeding to implementation.**

### Stage 2 — Create `docs/` Directory

```bash
cd /Users/tam0013/Documents/git/library_directory
mkdir -p docs/wiki
```

### Stage 3 — Create Wiki Pages (docs/ only)

Write each page using the consistent heading structure: **Title → Purpose → Body → Related pages**. Use literal headings `# Title`, `## Purpose`, `## Related pages`. "Body" is prose content, not a heading.

#### `docs/wiki/README.md`
- Project overview (link to root README.md)
- Table of contents linking to all wiki pages
- "Where to start" section for new developers
- Link to NEEDS_REVIEW.md if it exists; otherwise note "Gem audit not yet created"

#### `docs/wiki/getting-started.md`
- Prerequisites derived from investigation stage (Docker, Ruby version, MySQL)
- Clone and setup steps
- Docker compose workflow (derive exact command from docker-compose.dev.yml)
- Database seeding procedure (read from existing seeds.rb or bin/rails commands)
- Common issues and troubleshooting

#### `docs/wiki/architecture.md`
- Tech stack derived from Gemfile.lock, docker-compose.dev.yml, Dockerfile.dev
- Docker Compose service diagram (text-based, derived from compose file)
- Key models and their relationships (from app/models/ listing and db/schema.rb)
- Search indexing flow (from elasticsearch-model/rails usage in codebase)
- Authentication flow (from rack-cas config in codebase)

#### `docs/wiki/development-environment.md`
- Derive from docker-compose.dev.yml, Dockerfile.dev, .env.* files
- Document `.env.*` variable names only — NEVER paste values
- Startup flow details from startup.sh or Dockerfile CMD/ENTRYPOINT

#### `docs/wiki/database-schema.md`
- Read db/schema.rb directly (do NOT run rails db:schema:dump)
- Document key tables and their columns
- List models in app/models/ that map to tables
- Note any models without corresponding tables (STI, concerns, etc.)

#### `docs/wiki/search-indexing.md`
- Document elasticsearch-model/rails usage patterns found in codebase
- Index names, mapping strategies, search methods
- Any custom search queries or configurations

#### `docs/wiki/authentication.md`
- Document rack-cas configuration from codebase
- Authentication flow (CAS server URL, session handling)
- Any custom authentication controllers or middleware

#### `docs/wiki/testing.md`
- RSpec/Capybara/Selenium test suite structure
- Test directory layout and key patterns
- How to run the test suite
- Any known test infrastructure requirements

#### `docs/wiki/operations.md`
- Document only what exists in the codebase
- If monitoring/backups are not configured, state "Not currently configured" — do NOT invent procedures
- Note any existing operational scripts or configurations found

#### `docs/wiki/deployment.md`
- If deployment procedures are discoverable from the repository (CI config, Dockerfiles, scripts), document them
- If deployment process is not documented in the repository, state: "Deployment process not documented in repository" — do NOT infer or invent procedures

---

## Gotchas

1. **Secrets:** List `.env.*` variable names only, never values. Run `grep -rniE '(password|secret|token|key)\s*[=:]' docs/` before committing — must return 0 matches (inspect any match manually). Also scan for long hex/base64 strings. Never paste `.env` contents into the synthesis report or any doc.
- No non-docs changes: `git status --short` must show changes only under `docs/wiki/`. If any other file would need changes, stop and report.
- **Branch scope:** This task documents the `develop` branch deployed on `directorydev.lib.wvu.edu`. State this clearly in `docs/wiki/README.md`.
4. **NEEDS_REVIEW.md may not exist:** If it does not exist when you check, note "Gem audit not yet created" rather than creating a broken link.
5. **External references:** Do not reference `/Users/tam0013/Documents/git/galaxyGame/docs/` or other local paths — they are machine-specific and inaccessible to reviewers.
6. **Operations docs:** Only document what exists. If monitoring/backups are not configured, state "Not currently configured" — do NOT invent procedures.
7. **Deployment docs:** Only document what is discoverable from the repository. If no deployment process is documented, state "Deployment process not documented in repository."

## Architecture Gotchas

Project-specific risks for this documentation task:

- **Derive all versions from source files only** — never state a version without citing the exact file and line (Gemfile.lock, docker-compose.dev.yml, Dockerfile.dev). If a source file is missing or ambiguous, document the gap rather than guessing.
- **Do not document inferred deployment procedures** — if no deployment process exists in the repository, state "Deployment process not documented in repository." Never invent CI/CD steps from assumptions.
- **Never expose `.env` values** — list variable names only. Run a secret scan before committing. Inspect any grep match manually; false positives are possible on prose text.
- **Treat branch-specific behavior as branch-specific documentation** — this wiki documents `develop`, deployed on `directorydev.lib.wvu.edu`. State this clearly in docs/README.md so future readers understand the scope.
- **Synthesis reports may reference files outside `docs/wiki/`** — the synthesis report is saved to `agent-tasks/projects/library_directory/summaries/`, which is outside the app repo. This is allowed; only wiki content under `docs/wiki/` is restricted.

---

## Stop Conditions

Stop immediately and report if any of these occur:
- A secret appears in a file you would document (stop, do not include it)
- Any non-`docs/` file would need to change
- You cannot derive version information from source files

**Note:** Version mismatches are NOT a stop condition — use the Version Mismatch Protocol to document discrepancies instead.

---

## Files Involved

**Read-only:**
- `Gemfile.lock` — gem versions
- `.ruby-version` — Ruby version (if exists)
- `docker-compose.dev.yml` — service definitions
- `Dockerfile.dev` — build process
- `.env.*` — variable names only
- `db/schema.rb` — database structure
- `app/models/` — model listing
- `config/routes.rb` — route structure
- `elasticsearch-model/rails` usage in codebase
- `rack-cas` configuration in codebase

**Write-only (docs/wiki/):**
- `docs/wiki/README.md`
- `docs/wiki/getting-started.md`
- `docs/wiki/architecture.md`
- `docs/wiki/deployment.md`
- `docs/wiki/development-environment.md`
- `docs/wiki/database-schema.md`
- `docs/wiki/search-indexing.md`
- `docs/wiki/authentication.md`
- `docs/wiki/testing.md`
- `docs/wiki/operations.md`

---

## Dependencies

- **Blocked by:** None
- **Blocks:** N/A
- **Related:** NEEDS_REVIEW.md (gem audit), root README.md (linked from docs/README.md)
- **Pattern reference only:** Other WVU Libraries project wikis (knapsack, acda_portal) — not a hard dependency

---

## Commit Instructions

After completing all docs and passing verification:

```bash
cd /Users/tam0013/Documents/git/library_directory
git add docs/wiki/
git status --short  # verify ONLY docs/wiki/ files are staged
git commit -m "docs: add project wiki with onboarding, architecture, and operational guides"
```

**Review Gate — Before Implementation:**
1. **Review Agent GO** — confirms the task spec is complete and accurate
2. **Human approval of approach** — authorizes investigation findings review

Neither alone is sufficient. Do NOT dispatch to implementation until both are received.

**Post-Implementation Authorization (separate approvals, after work is done):**
3. **Separate human message for commit** — "commit it"
4. **Separate human message for push** — "push it"
5. **Human approval of move from drafts/ to backlog/current/** — required before task can be dispatched

---

## Documentation

- All pages use consistent heading structure: `# Title`, `## Purpose`, prose body, `## Related pages`
- Internal links between wiki pages use relative paths (e.g., `[Architecture](architecture.md)`)
- No secrets or sensitive data in any document
- External links use full URLs, not local paths
- Version numbers derived from source files, not stated as facts

---

## Progress / Resume

If work is interrupted at any point:
1. Note which docs/ files have been created
2. Record the synthesis report findings (versions, models, etc.)
3. Note which pages remain unwritten
4. The next agent can resume from the synthesis report without re-investigating

**Done so far:** [to be filled by agent]  
**Next step:** [to be filled by agent]  
**Last verified fact:** [to be filled by agent]

---

## Completion Report Template

After finishing, provide:

```markdown
### Completion Summary
- Files created: [list all 10 files]
- Versions documented (derived from): Gemfile.lock line X, docker-compose.dev.yml line Y, etc.
- Any version mismatches found: [none or list them]
- Secret scan result: [grep output — must be empty]
- Broken internal links: [count — must be 0]
- Non-docs files changed: [must be none]

### Synthesis Report (Stage 3)
[Record investigation findings, approach approval status, verification results]

### Handoff Summary
[Any notes for next agent or reviewer]
```

---

## 🟡 DRAFT REVIEW CHECKLIST (Human — before approving move from drafts/ to backlog/)

**APPLIES ONLY IF status: draft above. Use this checklist BEFORE moving task to tasks/backlog/.**

After review agent has returned assessment:

- [x] Acceptance Criteria are clear and measurable (no ambiguity)
- [x] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [x] Dependencies listed and verified against status.md (all prerequisites exist)
- [x] No contradictions in the task specification
- [x] Architecture aligns with current codebase patterns (review agent verified)
- [x] Review agent disposition is GO (not REVISE or STOP)

**Once ALL boxes checked:** Approve by moving task from `tasks/drafts/` to `tasks/backlog/current/` and changing `status: draft → status: backlog`.

---

## 🔴 CRITICAL: Task Readiness Checklist (Human — before dispatching to implementation)

**APPLIES ONLY IF status: backlog. STOP. Do not send this task to an agent until ALL boxes are checked.**

- [x] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [x] All Step 0-N instructions are clear and actionable (not vague)
- [x] Synthesis report template is provided (copy/paste ready, not as example)
- [x] No placeholder text remains in Implementation Steps
- [x] All file paths are verified to exist
- [x] Architecture Gotchas are specific (not generic)
- [x] Acceptance Criteria are measurable
- [x] Dependencies and Blocked/Blocks relationships are clear

**Task is NOT READY until all checkboxes are completed.**
