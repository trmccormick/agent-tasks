---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: library_directory modernization
mvp_alignment: Long-term modernization planning
local_worker_safe: false
target_branch: develop
---

# Task: Assess Rails 8 Modernization Readiness and Existing Upgrade Work

**Created:** 2026-12-18  
**Application:** `wvulibraries/library_directory`  
**Planning repository:** `trmccormick/agent-tasks`

## Status and authorization

This is a **read-only planning and assessment task**. It does not authorize implementation, dependency changes, branch creation or modification, commits, pushes, merges, deployments, database migrations, or production changes.

The owner previously set the boundary that Rails 8 planning/assessment may proceed, but implementation direction must wait for the DevOps discussion and explicit owner approval. Preserve that gate. Rails 7 remains the current application baseline; production is recorded as running `main` on Rails 7.

The Ruby 3.3.14 runtime change was committed and pushed to application `develop` as `68dedd3`. The owner reported that DevOps applied the Ruby and MySQL runtime updates to development and production VMs. Do not repeat those updates or treat them as authorization for Rails 8 work.

## Objective

Produce an evidence-based recommendation for the next stage of Library Directory modernization by:

1. Inspecting existing Rails 8, frontend-modernization, and Rails 7 upgrade work before proposing anything new.
2. Comparing the current application and any existing upgrade work with WVU Moonshot.
3. Evaluating viable upgrade sequencing and dependencies across Rails, Ruby, database, frontend/assets, search, and deployment.
4. Identifying the smallest set of follow-up assessment or implementation task drafts that would be justified after the owner decides direction.

This task creates no application changes. Do not create duplicate implementation tasks for work already present in branches, pull requests, commits, or project documentation.

## Read first

- `projects/library_directory/README.md`
- `projects/library_directory/status.md`
- `projects/library_directory/NEEDS_REVIEW.md`
- `projects/library_directory/tasks/drafts/README.md`
- `projects/library_directory/tasks/drafts/2026-12-02-MODERNIZATION-roadmap.md`
- `projects/library_directory/tasks/drafts/2026-12-02-rails7-dependency-baseline.md`
- The Library Directory project wiki, especially architecture, development environment, deployment, database, search, and testing pages.

For application repository work, use the existing local checkout and inspect it read-only. Confirm the actual repository path, branch, commit, and working-tree state before inspection. Preserve any existing user changes.

## Required investigation

### 1. Inventory existing upgrade work

Inspect, if present, the following application branches and related PRs/commits:

- `upgrade/rails-8`
- `upgrade/frontend-assets`
- `rails_7_upgrade`
- Current `main` and `develop`

These names are leads from prior planning notes, not proof that the branches still exist. Discover the actual branch names and relevant remote refs. Do not create, rename, delete, switch, merge, rebase, reset, stash, or push branches.

For each relevant branch or PR, record:
- existence and latest commit SHA;
- base branch and divergence from current `main` / `develop`;
- Rails and Ruby versions;
- changed files and substantive changes;
- test/CI evidence, known failures, and unresolved conflicts;
- whether work is complete, partial, stale, superseded, or not safely reusable.

Do not rely on branch names or old notes alone. If private repository access is unavailable, record that limitation and leave the corresponding facts unverified.

### 2. Establish current application architecture

Use source files and the project wiki to verify, at minimum:
- Rails and Ruby versions and Gemfile/lockfile state;
- MySQL version/configuration and database-specific application dependencies;
- Elasticsearch version, integration, mappings, indexing and query behavior;
- asset pipeline, CSS/SCSS, JavaScript, jQuery, Slick, and current frontend entry points;
- authentication (including CAS), uploads, background jobs, and other integrations affected by a major upgrade;
- Docker/Compose and CI build/test/deployment assumptions;
- test coverage and the currently reliable test commands.

Distinguish facts from assumptions and note the source file, branch, commit, or wiki page for each material finding. Reconcile against the Rails 7 dependency baseline report if it exists; do not repeat its investigation unnecessarily.

### 3. Compare with WVU Moonshot

Use `wvulibraries/wvu-moonshot` as a reference implementation, not as an automatic target specification. Prior notes identify it as using Rails 8.1.3, PostgreSQL 16, Tailwind CSS 4, Stimulus/Turbo, and Importmaps; verify current values from its source before relying on them.

Compare only relevant architectural decisions:
- Rails/Ruby version and upgrade approach;
- database choice and migration implications;
- frontend and asset pipeline;
- JavaScript strategy;
- authentication and institutional integrations;
- search/indexing approach;
- testing, Docker, CI, and deployment patterns;
- dependency footprint and maintenance burden.

Identify what can be reused as a pattern versus what is specific to Moonshot and should not be copied.

### 4. Evaluate sequencing and options

Do not assume the existing roadmap's Phase 2-before-Phase 3 sequence is correct. Evaluate at least these questions:

- Should Rails 8 be upgraded while retaining MySQL first, with PostgreSQL considered separately?
- Is frontend modernization a prerequisite for Rails 8, or can it be an independent later phase?
- Which Ruby version is required by the selected Rails 8 target and supported dependencies?
- What compatibility blockers exist in the current gems, asset pipeline, authentication, search, uploads, and test suite?
- Is a MySQL-to-PostgreSQL migration justified, or should it remain a separate optional decision?
- Should Elasticsearch remain, be upgraded independently, or be assessed for replacement only after actual search requirements and performance are understood?
- What deployment, data migration, rollback, and DevOps coordination requirements would materially affect sequencing?

Do not recommend simultaneous Rails, database, frontend, and search migrations unless evidence demonstrates that coupling is necessary and the risks are justified.

### 5. Recommend next task boundaries

Provide a recommended sequence with:
- assessment tasks still needed;
- implementation tasks that should only be drafted after owner direction;
- prerequisites and dependencies;
- explicit decisions requiring owner/DevOps input;
- work already completed or available for reuse;
- work that should be deferred or dropped.

Do not create the downstream implementation tasks as part of this assessment. This task itself is the next planning artifact; the owner will decide whether additional drafts are warranted after reviewing the report.

## Deliverable

Create a dated report in `projects/library_directory/summaries/`:

`YYYY-MM-DD-rails8-modernization-assessment.md`

The report must include:

1. Executive recommendation and confidence level.
2. Repository/branch/PR inventory with commit identifiers and access limitations.
3. Verified current architecture and dependency baseline, with source references.
4. Moonshot comparison and which patterns are applicable.
5. Sequencing options, trade-offs, risks, and dependencies.
6. Explicit unresolved questions for the owner and DevOps.
7. Proposed next task sequence and clear no-go boundaries.
8. A list of existing tasks/docs that should be updated rather than duplicated.

## Acceptance criteria

- [ ] Inspection is read-only; no application or branch state is changed.
- [ ] Existing Rails 8/frontend/Rails 7 upgrade branches and PRs are inventoried where accessible.
- [ ] Unavailable repository evidence is clearly labeled unverified, not guessed.
- [ ] Current Rails 7 / Ruby 3.3.14 baseline is distinguished from proposed Rails 8 targets.
- [ ] Moonshot reference versions and practices are checked against its current source.
- [ ] Rails, database, frontend, and search migrations are evaluated as separable decisions unless evidence supports coupling.
- [ ] The existing modernization roadmap is reviewed for stale facts and sequencing assumptions.
- [ ] The report proposes bounded next steps without creating duplicate implementation tasks.
- [ ] No implementation, branch, commit, push, merge, deployment, or database migration is performed.
- [ ] Report is saved to the specified summaries path.

## Stop conditions

Stop and report if:
- the application checkout is dirty in a way that makes inspection unsafe;
- the repository or branch state is ambiguous;
- required private repository access is unavailable;
- an operation would modify application state;
- the investigation would require deploying, migrating, or changing dependencies.

Do not resolve these conditions by guessing or making changes.

## Draft lifecycle

This file remains in `tasks/drafts/` until independent review and explicit human approval. A review-agent GO is not authorization to promote or execute it.
