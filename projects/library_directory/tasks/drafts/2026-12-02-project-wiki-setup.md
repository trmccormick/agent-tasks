---
status: draft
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

## Agent Dispatch Interface

```bash
cd /Users/tam0013/Documents/git/agent-tasks
git mv projects/library_directory/tasks/drafts/2026-12-02-project-wiki-setup.md projects/library_directory/tasks/backlog/[SUBFOLDER]/2026-12-02-project-wiki-setup.md
```

**Lifecycle Rules:**
- This task moves from `drafts/` → `backlog/` (human only) → `active/` (implementation)
- Do NOT move to backlog yourself — human decides
- Do NOT dispatch to implementation until in active/ AND both reviewer GO + human approval received

**READ FIRST:**
1. `/Users/tam0013/Documents/git/agent-tasks/projects/library_directory/tasks/drafts/TASK_TEMPLATE.md` (if available)
2. `/Users/tam0013/Documents/git/agent-tasks/projects/library_directory/tasks/drafts/REVIEW_AGENT_GUIDE.md` (if available)
3. This task file

**Summaries Path:** `/Users/tam0013/Documents/git/agent-tasks/projects/library_directory/summaries/`

**Synthesis Contract:** Record all investigation findings before writing any docs. Document versions from source files, not stated facts. If versions differ, record actual values and flag in completion report.

---

## Agent Assignment

- **Role:** Local implementation agent
- **Access:** Full repo read/write on `library_directory`
- **Safety:** `local_worker_safe: true` — no production impact, documentation only

## Prerequisites

- Access to `/Users/tam0013/Documents/git/library_directory` (or the repo cloned locally)
- Agent-tasks repo at `/Users/tam0013/Documents/git/agent-tasks`
- Ability to run `git status --short` and file system commands

## Context

WVU Libraries Directory is a Rails 7.0.10 / Ruby 3.3.5 application for managing and displaying faculty/staff directory information. It uses MySQL 8.4, Elasticsearch 7.17, Docker Compose for dev environment, CAS authentication, and CarrierWave file uploads.

**Current branch:** `feature/dev-environment-updates` (not main)  
**No wiki or docs folder currently exists** — only root-level README.md, CONTRIBUTING.md, CODE_OF_CONDUCT.md  
**NEEDS_REVIEW.md** exists in `agent-tasks/projects/library_directory/` with a gem audit organized by priority

## Objective

Create a `docs/` folder with a structured wiki for the library_directory project. This follows the pattern established for other WVU Libraries projects (knapsack, acda_portal) where a docs/wiki directory provides onboarding, architecture, and operational guidance.

### Target Structure

```
docs/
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

This task is explicitly authorized to create files under `docs/`. Per the template rule "do not create docs during this task," this exception applies because the entire objective is wiki creation. No files outside `docs/` may be modified. If any non-docs file would need changes, stop and report.

---

## Acceptance Criteria

All of the following must pass for this task to be considered complete:

- [ ] All 10 specified files exist under `docs/` (verified with `ls docs/`)
- [ ] Each page contains required headings: Title, Purpose, Body, Related Pages
- [ ] `docs/README.md` links to all 9 other wiki pages
- [ ] Internal relative links resolve (verified with grep over `.md` files for broken `[text](path)` patterns)
- [ ] Secret scan returns 0 matches: `grep -rniE '(password|secret|token|key)\s*[=:]' docs/`
- [ ] `git status --short` shows modifications exclusively under `docs/`
- [ ] All version numbers documented are traceable to source files (Gemfile.lock, docker-compose.dev.yml, Dockerfile.dev)
- [ ] No `.env` values are pasted into any document — only variable names listed

---

## Synthesis Report (Investigation Stage)

**Before writing any documentation**, complete this investigation stage and record findings:

1. **Derive versions from source files** — do not rely on stated facts:
   ```bash
   grep -E '^  rails |^  ruby |^RUBY VERSION' Gemfile.lock
   cat .ruby-version 2>/dev/null || echo "no .ruby-version"
   grep 'image:' docker-compose.dev.yml
   grep 'image:' Dockerfile.dev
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

Run the commands listed in the Synthesis Report above. Record all findings in a synthesis report section at the top of your working notes. If versions differ from stated values, note them explicitly.

### Stage 2 — Create `docs/` Directory

```bash
cd /Users/tam0013/Documents/git/library_directory
mkdir -p docs
```

### Stage 3 — Create Wiki Pages (docs/ only)

Write each page using the consistent heading structure: **title → purpose → body → Related pages**.

#### `docs/README.md`
- Project overview (link to root README.md)
- Table of contents linking to all wiki pages
- "Where to start" section for new developers
- Link to NEEDS_REVIEW.md if it exists; otherwise note "Gem audit not yet created"

#### `docs/getting-started.md`
- Prerequisites derived from investigation stage (Docker, Ruby version, MySQL)
- Clone and setup steps
- Docker compose workflow (derive exact command from docker-compose.dev.yml)
- Database seeding procedure (read from existing seeds.rb or bin/rails commands)
- Common issues and troubleshooting

#### `docs/architecture.md`
- Tech stack derived from Gemfile.lock, docker-compose.dev.yml, Dockerfile.dev
- Docker Compose service diagram (text-based, derived from compose file)
- Key models and their relationships (from app/models/ listing and db/schema.rb)
- Search indexing flow (from elasticsearch-model/rails usage in codebase)
- Authentication flow (from rack-cas config in codebase)

#### `docs/development-environment.md`
- Derive from docker-compose.dev.yml, Dockerfile.dev, .env.* files
- Document `.env.*` variable names only — NEVER paste values
- Startup flow details from startup.sh or Dockerfile CMD/ENTRYPOINT

#### `docs/database-schema.md`
- Read db/schema.rb directly (do NOT run rails db:schema:dump)
- Document key tables and their columns
- List models in app/models/ that map to tables
- Note any models without corresponding tables (STI, concerns, etc.)

#### `docs/search-indexing.md`
- Document elasticsearch-model/rails usage patterns found in codebase
- Index names, mapping strategies, search methods
- Any custom search queries or configurations

#### `docs/authentication.md`
- Document rack-cas configuration from codebase
- Authentication flow (CAS server URL, session handling)
- Any custom authentication controllers or middleware

#### `docs/testing.md`
- RSpec/Capybara/Selenium test suite structure
- Test directory layout and key patterns
- How to run the test suite
- Any known test infrastructure requirements

#### `docs/operations.md`
- Document only what exists in the codebase
- If monitoring/backups are not configured, state "Not currently configured" — do NOT invent procedures
- Note any existing operational scripts or configurations found

#### `docs/deployment.md`
- If deployment procedures are discoverable from the repository (CI config, Dockerfiles, scripts), document them
- If deployment process is not documented in the repository, state: "Deployment process not documented in repository" — do NOT infer or invent procedures

---

## Gotchas

1. **Secrets:** List `.env.*` variable names only, never values. Run `grep -rniE '(password|secret|token|key)\s*[=:]' docs/` before committing — must return 0 matches. Never paste `.env` contents into the synthesis report or any doc.
2. **No non-docs changes:** `git status --short` must show changes only under `docs/`. If any other file would need changes, stop and report.
3. **Branch ambiguity:** This task documents the state of `feature/dev-environment-updates`, not main. State this clearly in docs/README.md.
4. **NEEDS_REVIEW.md may not exist:** If it does not exist when you check, note "Gem audit not yet created" rather than creating a broken link.
5. **External references:** Do not reference `/Users/tam0013/Documents/git/galaxyGame/docs/` or other local paths — they are machine-specific and inaccessible to reviewers.
6. **Operations docs:** Only document what exists. If monitoring/backups are not configured, state "Not currently configured" — do NOT invent procedures.
7. **Deployment docs:** Only document what is discoverable from the repository. If no deployment process is documented, state "Deployment process not documented in repository."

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

**Write-only (docs/):**
- `docs/README.md`
- `docs/getting-started.md`
- `docs/architecture.md`
- `docs/deployment.md`
- `docs/development-environment.md`
- `docs/database-schema.md`
- `docs/search-indexing.md`
- `docs/authentication.md`
- `docs/testing.md`
- `docs/operations.md`

---

## Dependencies

- **NEEDS_REVIEW.md** — referenced in docs/README.md if it exists (may not exist yet)
- **Root README.md** — linked from docs/README.md
- **Other WVU Libraries project wikis** — pattern reference only, not a hard dependency (knapsack, acda_portal)

---

## Commit Instructions

After completing all docs and passing verification:

```bash
cd /Users/tam0013/Documents/git/library_directory
git add docs/
git status --short  # verify ONLY docs/ files are staged
git commit -m "docs: add project wiki with onboarding, architecture, and operational guides"
```

**Do NOT push without separate human approval.** This is a review gate — commit only, wait for GO.

---

## Documentation

- All pages use consistent heading structure: title → purpose → body → Related pages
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

### Synthesis Report
[Record investigation findings from Stage 1]

### Handoff Summary
[Any notes for next agent or reviewer]
```

---

## Review Gate

**This task requires TWO separate approvals before implementation:**

1. **Review Agent GO** — confirms the task spec is complete and accurate
2. **Human (Tracy) approval** — authorizes commit and push

Neither alone is sufficient. Do NOT dispatch to implementation until both are received.

---

## DRAFT STATUS NOTE

This is a **draft task**. It has NOT been reviewed or approved. Follow the standard workflow:
1. Commit this draft to `tasks/drafts/`
2. Send to web-based review agent for assessment
3. Wait for BOTH reviewer GO AND human approval before implementation
4. Do NOT dispatch until in backlog

---

## Draft Review Checklist (Template Version — Unticked)

- [ ] Acceptance criteria are measurable and verifiable
- [ ] Scope is bounded and appropriate
- [ ] Dependencies are identified
- [ ] No contradictions between task sections
- [ ] Architecture alignment verified against source files
- [ ] GO disposition recommended by reviewer

---

## Task Readiness Checklist (Template Version — Unticked)

- [ ] Review agent assessment received with GO disposition
- [ ] Human approval granted
- [ ] Task moved to backlog/ or active/
- [ ] Implementation started from approved task file
