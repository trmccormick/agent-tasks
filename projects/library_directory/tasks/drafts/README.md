# Library Directory — Draft Task Sequence

**Last updated:** 2026-12-18

This folder contains proposed work only. Every task remains a draft until the owner reviews and approves it. Independent review does not authorize implementation, dependency changes, commits, pushes, merges, or deployment.

## Project and environment boundaries

| Environment | Recorded branch / role | Host |
|---|---|---|
| Development | `develop` | `directorydev.lib.wvu.edu` |
| Production | `main` / production | `directory.lib.wvu.edu` |

The application repository is `wvulibraries/library_directory`. The separate `databases` application and `databasesdev` host are not part of this project.

The Ruby 3.3.14 Bookworm runtime checkpoint was committed and pushed to application `develop` as `68dedd3`. The owner reported that DevOps applied the Ruby and MySQL runtime updates to both development and production VMs; the recorded MySQL target is `8.4.13.1`. Do not create work to repeat these updates. Exact live version command output and deployed image/build identifiers are not attached.

Rails 7.0.10 remains the current recorded application baseline. Rails 8 work is planning/assessment only until the owner discusses direction with DevOps and explicitly approves a scope. No implementation, dependency changes, branch operations, merges, commits, pushes, or deployments are authorized by these drafts.

See `README.md`, `status.md`, `NEEDS_REVIEW.md`, and the project wiki for durable context. Keep task files bounded and refer to the wiki rather than duplicating technical background.

## Draft inventory

The accessible `agent-tasks/main` tree contains **11 task drafts** plus this README:

| File | Purpose | Current disposition |
|---|---|---|
| `2026-12-02-rails7-dependency-baseline.md` | Read-only current Rails 7/runtime/dependency baseline | Retain; reconcile with commit `68dedd3` and owner-reported VM rollout before review |
| `2026-12-02-safe-gem-security-bumps.md` | Assess advisory-backed updates within existing Gemfile constraints | Retain; wait for verified current baseline |
| `2026-12-02-gem-constraint-updates.md` | Assess candidates needing constraint changes | Retain; wait for baseline; no Gemfile/lockfile edits |
| `2026-12-02-vulnerability-documentation.md` | Read-only investigation of applicable security evidence | Retain; verify branch-specific alerts and deployed image evidence |
| `2026-12-02-vulnerability-remediation-documentation.md` | Record verified remediation evidence | Blocked until investigation and any approved remediation evidence exist |
| `2026-12-02-directorydev-validation-and-rollout.md` | Validate a specific development change set | Do not dispatch to repeat the completed Ruby/MySQL rollout; retain only if a new approved change requires it |
| `2026-12-02-production-deployment-plan.md` | Production planning/rollback | Historical planning only; no further production work authorized |
| `2026-02-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md` | Earlier Ruby 3.4 upgrade proposal | Stale and not approved; do not dispatch. Reassess Ruby target only after the current baseline and Rails 8 direction are known |
| `2026-12-02-MODERNIZATION-roadmap.md` | Long-term modernization roadmap | Reconciled 2026-12-18; Rails 8, PostgreSQL, frontend, and search remain decisions to assess, not approved targets |
| `2026-12-03-HIGH-bug-fix-RSPEC-SELENIUM-CAPYBARA-FAILURES.md` | RSpec/Selenium/Capybara failures | Retain as a separate test-stability draft; verify whether failures remain current before approval |
| `2026-12-18-rails8-modernization-assessment.md` | Read-only inventory of upgrade branches/work and Rails 8 options | New next-step assessment; draft only; no implementation |

**Inventory note:** The Ruby 3.4 filename above is `2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md`; it is listed as a stale proposal, not a recommended action.

## Completed checkpoint — 2026-12-03

- `Dockerfile` and `Dockerfile.dev` use `ruby:3.3.14-bookworm`.
- `Gemfile` declares Ruby `3.3.14`.
- The runtime change and `Gemfile.lock` were committed to application `develop` as `68dedd3`.
- The lockfile includes multiple gem/dependency changes beyond Ruby metadata and lists `x86_64-linux` only; review platform portability and the full diff before further dependency work.
- Dockerfiles record `RAILS_VERSION=7.0.8`, while the lockfile resolves Rails `7.0.10`; whether the variable is consumed remains unresolved.
- Local Docker startup and basic page smoke tests succeeded. This is not a full test-suite result.
- GitHub reported 110 vulnerabilities on the repository's default branch at push time (4 critical, 24 high, 57 moderate, 25 low). This does not establish that all alerts apply to `develop` or commit `68dedd3`.
- The owner subsequently reported that DevOps applied Ruby 3.3.14 and MySQL 8.4.13.1 to both development and production VMs. Do not treat this as independently captured live command output.

## Recommended next sequence

### 1. Reconcile and verify the Rails 7 baseline

Use `2026-12-02-rails7-dependency-baseline.md` as the existing read-only task. Confirm actual application checkout, branch, commit, working tree, Gemfile/lockfile, Docker/Compose, CI configuration, and test commands. Reconcile the completed runtime commit and owner-reported VM rollout. Record the lockfile changes already present; do not run `bundle update` or repeat runtime changes.

The task's existing baseline notes must not be read as proof that VM rollout is unconfirmed; the owner reported completion on December 3.

### 2. Assess Rails 7 security and dependency candidates

After the baseline report is reviewed:
- `2026-12-02-safe-gem-security-bumps.md`: assess candidates within existing constraints using applicable vendor advisories and actual resolved versions.
- `2026-12-02-gem-constraint-updates.md`: assess candidates that require constraint changes, separately from routine security updates.
- `2026-12-02-vulnerability-documentation.md`: verify Dependabot alert scope and actual affected versions. The historical 110-alert notice referred to the default branch.
- `2026-12-02-vulnerability-remediation-documentation.md`: remains downstream of verified investigation and implementation evidence.

These are assessment/documentation drafts. They do not authorize `bundle update`, Gemfile/lockfile changes, or remediation.

### 3. Assess Rails 8 direction and existing work

Use `2026-12-18-rails8-modernization-assessment.md` to inventory the previously noted `upgrade/rails-8`, `upgrade/frontend-assets`, and `rails_7_upgrade` branches/PRs if they exist, compare the current application with WVU Moonshot, and evaluate sequencing. The names are leads only; actual existence and state must be verified in the application repository.

The roadmap no longer assumes frontend modernization must precede Rails 8 or that PostgreSQL is a mandatory part of the Rails upgrade. Evaluate Rails, database, frontend, and search as separate decisions unless evidence demonstrates coupling.

No Rails 8 implementation task should be created or dispatched until the owner reviews the assessment, discusses direction with DevOps, and explicitly approves the scope.

### 4. Hold deployment and production drafts

The owner reported the Ruby/MySQL VM rollout complete. Do not dispatch the old development rollout draft to repeat it. Keep production planning downstream and historical; these drafts authorize no new deployment or production inspection.

## Wiki and task responsibilities

The Library Directory project wiki was built on application `main` and pulled to `develop`, as confirmed by the owner. A wiki-creation task appears in both `tasks/active/` and `tasks/backlog/current/` with stale claims that no wiki exists. Do not recreate the wiki. Reconcile the duplicate lifecycle entries and verify the delivered wiki separately.

**Tasks contain:** one bounded objective, exact scope/exclusions, prerequisites, stop conditions, measurable acceptance criteria, evidence location, and wiki links.

**The wiki contains:** durable architecture, runtime/dependency inventories, environment topology, deployment details, and technical findings. Update the wiki when assessment discovers durable facts.

## Lifecycle and safeguards

- All files in `tasks/drafts/` remain unapproved. Do not promote or dispatch without independent review and explicit human approval.
- Do not dispatch the stale Ruby 3.4 draft.
- Confirm repository, branch, commit, and working-tree state before application inspection.
- Preserve dirty worktrees; no reset, stash, clean, branch switching, or branch mutation without explicit authorization.
- Never infer deployment from branch-to-host mapping.
- Do not call a dependency update a security fix without applicable advisory and affected-version evidence.
- No implementation, dependency changes, branch operations, commits, pushes, merges, or deployments until explicitly authorized.
- Do not modify the separate `databases` application or use `databasesdev` as a Library Directory target.
