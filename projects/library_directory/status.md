# WVU Libraries Directory — Project Status & Task Tracking
**Last Updated:** 2026-12-02

---

## Project Overview
WVU Libraries Directory — Rails 7.0.8 / Ruby 3.3.2 application for managing and displaying faculty/staff directory information. Uses MySQL 8, Elasticsearch 7.17.10, Docker Compose for dev environment.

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
- The local MySQL update is reported complete; directorydev deployment remains unconfirmed. Do not repeat the local update or infer remote completion.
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
