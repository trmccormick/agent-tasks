# WVU Libraries Directory — Project Status & Task Tracking
**Last Updated:** 2026-12-03

---

## Project Overview
WVU Libraries Directory — Rails 7 application for managing and displaying faculty/staff directory information. The local development environment has now been validated with Ruby 3.3.14 on the Debian Bookworm Ruby image, MySQL 8.4.13.1, Elasticsearch 7.17.10, and Docker Compose. Owner reports the Ruby and MySQL runtime updates have now been applied on both the development and production VMs; see the December 3 rollout confirmation below.

**Context**: Project tracking for the WVU Libraries Directory application. The `develop` branch is deployed on the `directorydev.lib.wvu.edu` VM. Project is a library employee/department directory rebuild application with search indexing capabilities.

---

## Current Status
- **Last implementation status (2026-07-24):** DEV/CI environment stabilized; CI was passing after environment alignment at that time. This is historical verification, not a claim that CI was rerun in December.
- **Active Branch:** `develop` — deployed on the `directorydev.lib.wvu.edu` VM
- **Last Session:** 2026-07-24
- **Last implementation session:** 2026-07-24 — CI recovered; Docker and CircleCI environment updates validated
- **Current tracking activity:** 2026-12-02 — reviewing eight local draft tasks, their execution sequence, and the project wiki. No dependency implementation, deployment, or production change is authorized by this planning work.

---

## Current Planning Review (2026-12-02)

**Status:** Draft review and wiki reconciliation in progress. The current work is planning only.

- The active application branch is recorded as `develop`, deployed to `directorydev.lib.wvu.edu`; verify the actual deployed commit before relying on that relationship for a specific change.
- Production is `directory.lib.wvu.edu`. No production deployment is authorized.
- `databases` and `databasesdev` are separate and must not be included in this project's environment map.
- The eight-file local drafts inventory is being reorganized into a thin-task sequence. The drafts README defines assessment, human review, implementation, local verification, development validation, documentation, and separate production authorization gates.
- The dependency baseline remains unverified against the actual application checkout. Historical Rails/Ruby patch-version discrepancies and candidate gem/security claims are recorded in `NEEDS_REVIEW.md`.
- Superseded by the 2026-12-03 DevOps rollout confirmation below: owner reports the Ruby and MySQL updates were applied to both development and production VMs.
- Durable runtime, dependency, advisory, and environment findings belong in the project wiki. Tasks should contain bounded actions and link to the relevant reference.

## 🆕 INITIALIZED — Agent Tasks Setup (2026-07-23)

**Objective**: Create project tracking structure for WVU Libraries Directory in the agent-tasks repository.

**Actions Taken**:
- Created `projects/wvulibraries_library_directory/` folder
- Created subdirectories: `tasks/active/`, `tasks/backlog/`, `tasks/completed/`, `summaries/`
- Created `README.md` with project context (Rails 7, Ruby 3.3, MySQL, Elasticsearch)
- Created `status.md` for progress tracking

**Next Steps**:
- Add active tasks as they are assigned
- Document blockers and completed work in status.md
- Create synthesis reports in summaries/ for each session

---

## ✅ RESOLVED — Dev + CI Environment Updates (2026-07-24)

**Objective**: Align local Docker and CircleCI execution environments and stabilize failing CI runs.

**Key Changes Applied**:
- Updated MySQL to `8.4.10` in local compose and pinned CircleCI MySQL image to `cimg/mysql:8.4.10`
- Switched Selenium image to `selenium/standalone-chromium:132.0` for Apple Silicon compatibility
- Removed obsolete `version` key from `docker-compose.dev.yml`
- Removed duplicate `bundler` gem entry and added `ostruct` gem for Ruby 3.5 compatibility warning
- Updated startup flow to ensure yarn dependencies are installed at container start (`yarn install --check-files`)
- Upgraded CircleCI config to `version: 2.1` and modernized cache syntax
- Fixed CI instability by lowering Elasticsearch heap in CircleCI (`ES_JAVA_OPTS: -Xms512m -Xmx512m`)

**Outcome**:
- ✅ Local development stack builds and runs
- ✅ Database setup and seeding verified locally
- ✅ Latest CircleCI run passed after Elasticsearch memory tuning

**Notes / Follow-up**:
- Keep CI service memory settings as-is unless test workload significantly changes
- Revisit Elasticsearch service settings if future suite growth causes memory pressure


---

## 🔐 SECURITY UPDATE — MySQL Local Update (2026-12-02)

**Status:** Local update and testing completed. No remote deployment for `library_directory` is confirmed by the current record.

- MySQL was updated in the local environment first and tested locally.
- The planning record currently identifies the version change as `8.4.10` → `8.4.13.1`; confirm exact before/after values against the application configuration and runtime evidence before publishing formal remediation documentation.
- Record local test evidence. Verify the actual `library_directory` remote deployment target and its rollout evidence before documenting any remote completion.
- Do not create an implementation task to repeat the completed local update. The remaining documentation task should document the verified local work and applicable Oracle advisory/CVEs; remote deployment status must be confirmed separately.
- Production deployment requires a separate assessment and explicit authorization.

**Access note:** The connected GitHub integration can read/write this `agent-tasks` repository. The application repository `wvulibraries/library_directory` returned 404 during this review, so its source files and lockfile have not been independently inspected here.


### Branch / Development VM Clarification (2026-12-02)

- The active application branch is `develop`.
- The `develop` branch is deployed on the `directorydev.lib.wvu.edu` VM.
- Treat `feature/dev-environment-updates` references in older task material as stale; do not use that branch name as the current target.
- `databasesdev` belongs to a different application and was incorrectly included in this `library_directory` record. Do not associate its deployment history with this project. The `develop` branch is deployed on `directorydev.lib.wvu.edu`, but that fact alone does not confirm the MySQL update was deployed there.


---

## Local Ruby Runtime Update — 2026-12-03

**Status:** Local Docker build and basic application smoke test successful. At the time this entry was first recorded, the application commit/push was still pending; see the later Application Repository Checkpoint section for the completed commit and push.

- Updated both `Dockerfile` and `Dockerfile.dev` to use `ruby:3.3.14-bookworm`. Pinning Bookworm avoids the Debian Trixie package-name/availability failures encountered with the unqualified `ruby:3.3.14` image.
- Updated the Gemfile Ruby declaration from `3.3.5` to `3.3.14`.
- `bundle install --jobs=4 --retry=3` completed successfully after the Ruby declaration was aligned. The later application commit included `Gemfile.lock`; its broader dependency and platform changes are documented in the Application Commit Review section.
- Docker Compose successfully built the Rails image and started the application, MySQL, Elasticsearch, and Selenium containers.
- Local smoke testing confirmed the directory pages were accessible. Rails logs showed successful HTTP 200 responses for `/buildings/1/employees` and `/employees`, with database queries and view rendering completing.
- The development log included the expected Rails development-console network restriction message for the Docker host address; this did not prevent page rendering.
- Rails remains on the existing Rails 7.0.10 application baseline. No Rails upgrade, general gem updates, dependency cleanup, or application-code changes were part of this checkpoint.
- The Gemfile still reports duplicate declarations for `rspec_junit_formatter` and `simplecov`. These are cleanup items for a later, separate checkpoint.
- This entry records local validation only. The application commit and push were completed later in the same session and are recorded below. No deployment to `directorydev.lib.wvu.edu` or production is confirmed.


## Application Repository Checkpoint — 2026-12-03

**Status:** Ruby runtime changes committed and pushed to the application repository's `develop` branch.

- Application repository: `wvulibraries/library_directory`
- Branch: `develop`
- Commit: `68dedd3` — `Update Docker runtime to Ruby 3.3.14`
- Push confirmed by the user's Git output: `origin/develop` advanced from `4383c5f` to `68dedd3`.
- Commit includes `Dockerfile`, `Dockerfile.dev`, `Gemfile`, and `Gemfile.lock`.
- The lockfile did change beyond the Ruby version metadata: it records multiple gem version/dependency updates and now lists only `x86_64-linux` under `PLATFORMS`, removing `aarch64-linux`. Review the lockfile/platform implications before relying on this commit for other architectures or treating the dependency changes as a deliberate update set.
- The Dockerfiles still declare `ENV RAILS_VERSION=7.0.8`, while the lockfile resolves Rails `7.0.10`. This pre-existing/configuration discrepancy should be checked against the intended build behavior; do not silently change it as part of this checkpoint.
- GitHub reported 110 vulnerabilities on the repository's **default branch** at push time: 4 critical, 24 high, 57 moderate, and 25 low. This is a repository/default-branch alert, not evidence that all findings apply to this `develop` commit. Review Dependabot/security findings separately and establish affected branch/dependency versions before remediation.

**Checkpoint complete:** The local runtime smoke test, application commit, and push to `origin/develop` are confirmed. No deployment to `directorydev.lib.wvu.edu` or production is confirmed. Keep dependency cleanup and security remediation as separate reviewed steps.


## Planning Review — 2026-12-03

The Ruby 3.3.14 runtime checkpoint is complete on application `develop` (commit `68dedd3`). The next work is not another broad upgrade batch:

1. Human-led local follow-up: review lockfile platform portability, already-resolved gem changes, the Docker `RAILS_VERSION=7.0.8` / Rails `7.0.10` discrepancy, and duplicate Gemfile declarations. Keep any corrections separate.
2. Re-establish the Rails 7 baseline from the current pushed checkout.
3. Assess remaining security candidates and constraint changes independently; no update is authorized by the drafts.
4. Investigate MySQL, Docker/CI, and branch-specific Dependabot evidence. The 110-alert notice referred to the repository default branch and is not a verified `develop` count.
5. Hold development rollout until the owner has discussed the deployment/runtime plan with DevOps and separately approves a specific change set. Production planning remains downstream and planning-only.

**Wiki task reconciliation:** The owner confirms the Library Directory wiki was built on application `main` and pulled to `develop`. The task at `tasks/backlog/current/2026-12-02-LOW-DOCUMENTATION-library-directory-wiki.md` still contains stale "no wiki exists" context and remains in backlog. Do not repeat the wiki creation; archive/reconcile that task after checking its delivered acceptance criteria. Its status has not been changed in this update.

**Draft inventory:** Seven draft tasks are present on the accessible `agent-tasks/main` branch. The Ruby 3.4 and modernization roadmap files mentioned in the draft README are not present on that branch; do not reconstruct them without the owner's local copies.


---

## End-of-Session Handoff — 2026-12-03

**Session closed for now:** The owner is shifting focus to a different application. No further Library Directory work is underway today.

- Completed: Ruby 3.3.14 Bookworm runtime update locally validated, committed, and pushed to application develop as 68dedd3.
- Not completed: remote deployment, production changes, dependency/security remediation, duplicate Gemfile cleanup, and wiki-task archival.
- Outstanding review items and restart instructions are recorded in NEEDS_REVIEW.md.
- All draft tasks remain drafts. Nothing was promoted, dispatched, or authorized for execution.
- On resumption, read README.md, this file, NEEDS_REVIEW.md, and tasks/drafts/README.md before choosing the next bounded step.


## DevOps rollout confirmation — 2026-12-03

**Status:** The owner reports that DevOps updated both the Library Directory development VM (`directorydev.lib.wvu.edu`) and production VM (`directory.lib.wvu.edu`) with the Ruby and MySQL runtime updates.

- Ruby target recorded by the project work: `3.3.14` (Bookworm image; application commit `68dedd3` on `develop`).
- MySQL target recorded by the local update notes: `8.4.13.1` (the prior local baseline was recorded as `8.4.10`).
- Treat the VM rollout as owner-confirmed. The exact deployed image/build identifiers and live `ruby -v` / `SELECT VERSION()` output have not been attached to this task record; capture them from DevOps if exact runtime evidence is needed for a future audit.
- This confirmation supersedes earlier statements that directorydev and production deployment were unconfirmed. It does not imply that the broader gem-security audit, Rails version declaration cleanup, lockfile/platform review, or unrelated draft tasks are complete.
- ACDA is a separate application and uses PostgreSQL; do not apply the Library Directory MySQL version to ACDA.
