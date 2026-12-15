# WVU Libraries Directory — Domain Context Guide
**Last Updated**: 2026-12-03
**Populated By**: GitHub Copilot & Agent Tasks System
**Source**: `docs/agent/`

> This file provides context for any agent working on the WVU Libraries Directory project.
> `@file` this into your Continue session for any WVU-specific task.

> **Runtime rollout update (2026-12-03):** The owner confirms DevOps applied the Library Directory Ruby `3.3.14` and MySQL `8.4.13.1` updates to both development (`directorydev.lib.wvu.edu`) and production (`directory.lib.wvu.edu`) VMs. See `status.md` and `NEEDS_REVIEW.md` for scope and remaining evidence gaps. Do not dispatch old drafts to repeat this rollout.

---

## Agent Tasks Folder Structure (This Repository)

**This agent-tasks project folder** (`projects/library_directory/`) contains:

| Folder/File | Purpose |
|---|---|
| `README.md` | This file — project context and domain knowledge |
| `status.md` | Living document — progress tracking, completed work, active tasks, blockers |
| `tasks/drafts/` | Proposed tasks awaiting independent review and human approval |
| `tasks/backlog/` | Approved work awaiting assignment (currently includes `current/`) |
| `tasks/active/` | Intended location for approved tasks in progress; create/populate when needed |
| `tasks/completed/` | Intended archive location, organized by month; create/populate when needed |
| `summaries/` | Intended location for agent reports and evidence; create/populate when needed |

**Key Pattern**: Agents save synthesis reports to `summaries/` folder as `SYNTHESIS-[DESCRIPTION].md` BEFORE starting work. This allows data sharing between agents without copy-pasting from chat.

**Example workflow**:
1. Agent reads task file → creates synthesis report
2. Agent saves synthesis to `summaries/SYNTHESIS-[DESCRIPTION].md`
3. Agent implements fixes, saves results to `summaries/RESULTS-[DESCRIPTION].md`
4. Next agent reads both files to understand what was done and test results
5. All summaries committed to agent-tasks repo for continuity

---

## What the Library Directory Is
The WVU Libraries Directory is a Rails application that manages and displays faculty/staff directory information for West Virginia University Libraries. It provides search, browse, and contact information capabilities for library employees and departments.

**Key aspects**:
- **Repository**: Hosted at https://github.com/wvulibraries/library_directory
- **Framework**: Rails 7 application. The pushed `develop` lockfile resolves Rails `7.0.10`; both Dockerfiles still declare `ENV RAILS_VERSION=7.0.8`, and that discrepancy needs inspection. The Gemfile and Dockerfiles now specify Ruby `3.3.14` / `ruby:3.3.14-bookworm` in commit `68dedd3`.
- **Database**: MySQL 8 (exact local/development/production versions must be recorded separately from current evidence)
- **Search**: Elasticsearch 7.x in the historical project baseline; verify the exact configured and running versions.
- **Testing**: RSpec, Capybara, Selenium, SimpleCov, CircleCI, Code Climate
- **Docker**: docker-compose for dev environment (Rails, MySQL, Elasticsearch, Selenium). The Ruby 3.3.14 Bookworm image has passed a local build and basic page smoke test; deployed runtime parity is not verified.

---

## Current environment and evidence boundaries

- Application repository: `wvulibraries/library_directory`
- Active application branch: `develop`
- Development host: `directorydev.lib.wvu.edu`
- Production host: `directory.lib.wvu.edu`
- `databases` is a separate application; `databasesdev` is not a Library Directory environment.
- The branch-to-host relationship does not prove that a particular change was deployed. Record the deployed commit and runtime evidence independently.
- The `develop` runtime checkpoint is committed and pushed as `68dedd3`. Its `Gemfile.lock` also contains multiple resolved gem updates and drops `aarch64-linux`, retaining only `x86_64-linux`; these changes require review before being treated as an intentional dependency update set. Treat older candidate tables in `NEEDS_REVIEW.md` as historical inputs until reconciled.

Durable dependency, runtime, security, and deployment findings belong in the project wiki. Execution tasks should remain thin and reference those records rather than duplicate long inventories.

---

## Repository / Project Structure
- **Core Rails Structure**:
  - `app/` — Controllers, models, views, helpers, serializers, uploaders
  - `config/` — Application config, database, routes, Elasticsearch
  - `db/` — Schema, seeds, migrations
  - `lib/` — Custom rake tasks (search indexing)
  - `exporting/` + `importing/` — Employee data import/export scripts
  - `spec/` — RSpec test suite (controllers, factories, features, models, requests, routing, views)

- **Key Components**:
  - **Elasticsearch** — Search and indexing of Rails data via callbacks; reindex via `rake search_index:all`
  - **MySQL** — Primary database with Docker-based dev setup
  - **Docker Compose** — Dev environment with Rails, MySQL, Elasticsearch, Selenium containers
  - **CircleCI** — CI/CD pipeline for test automation

- **Data Persistence**: Docker volumes (`mysql`, `search_data`) for DB and Elasticsearch data.

---

## Key Workflows
- **Run tests**: `RAILS_ENV=test bundle exec rspec`
- **Reindex search**: `rake search_index:all`
- **Import employees**: `bin/rails r importing/import-employees.rb` (inside container)
- **Export employees**: `bin/rails r exporting/export-employees.rb` (inside container)
- **Load MySQL backup**: `docker exec -i db mysql -u root -pdocker library_directory_development < ./mysql-files/{backup}.sql`

---

## Known Issues / Gotchas
- Test dependencies can be flaky inside Docker containers — try removing env vars from docker-compose if dependencies appear missing
- JavaScript is difficult to test independently
- Elasticsearch default rake tasks may index disabled models — use custom rake tasks in `lib/` instead


## Current checkpoint — 2026-12-03

- Local Ruby 3.3.14 / Debian Bookworm Docker build and basic directory-page smoke test succeeded.
- Commit `68dedd3` is pushed to `develop`; this does not confirm deployment to `directorydev.lib.wvu.edu`.
- The lockfile diff includes dependency version changes beyond the Ruby metadata and removes the `aarch64-linux` platform. Review platform support and the complete diff before further dependency updates.
- The Dockerfiles' `RAILS_VERSION=7.0.8` setting does not match Rails `7.0.10` in the lockfile. Determine whether the setting is used; do not silently change it.
- No Rails upgrade, production change, or development rollout is authorized. Confirm the intended deployment strategy with DevOps first.
