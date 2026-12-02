# Library Directory — Draft Task Workflow

**Last updated:** 2026-12-02

This folder contains proposed work only. A task in drafts/ is not approved for implementation or deployment.

## Environment map

| Environment | Branch / role | Host |
|---|---|---|
| Local | Developer checkout and local test environment | Local machine / Docker |
| Development | develop branch deployment | directorydev.lib.wvu.edu |
| Production | Production deployment | directory.lib.wvu.edu |

The application is recorded as a Rails 7 application. Project notes currently say Rails 7.0.8 and Ruby 3.3.2; verify these against the actual checkout and runtime before relying on them.

**Important separation:** databases is a different application with separate tracking. databasesdev is not a Library Directory environment and must not appear as a deployment target for this project.

## Draft task order

Follow this sequence. Do not skip gates or bundle unrelated changes.

1. **2026-12-02-rails7-dependency-baseline.md — first.** Inspection only. Establish actual Rails/Ruby, Gemfile/lockfile, Docker/CI, advisory, and MySQL deployment state. No changes.
2. **Review and reconcile existing gem drafts.** Use baseline evidence to correct safe-gem-security-bumps and gem-constraint-updates. Create small independent implementation tasks only for justified changes.
3. **Implement approved dependency changes locally.** One coherent change set at a time; review the complete lockfile diff and run appropriate tests.
4. **2026-12-02-directorydev-validation-and-rollout.md.** Only after a specific change set is approved and locally verified. Validate deployment to directorydev.lib.wvu.edu; record exact commit and test evidence.
5. **2026-12-02-vulnerability-documentation.md.** Document only verified local and development remediation, with specific advisory references and evidence. Keep unknown deployment status explicitly unknown.
6. **2026-12-02-production-deployment-plan.md.** Planning only after development validation. Prepare production backup, deployment, validation, monitoring, and rollback details for directory.lib.wvu.edu.
7. **Production deployment.** Requires its own explicit approval for the exact change set and deployment window. Passing development tests is necessary but not sufficient.

## Standard task lifecycle

- Drafts are reviewed before approval.
- The owner approves scope and target branch/environment.
- Approved tasks move to the appropriate active/backlog location according to repository conventions.
- Implement only the approved scope. Stop if actual repository state differs from the task.
- Record commit SHA, environment, versions, test results, deployment evidence, and rollback details.
- Move completed tasks to the appropriate completed archive and update project status.

## Change and deployment safeguards

- Confirm branch, commit SHA, working-tree state, and target host before work.
- Never infer a remote deployment from a branch-to-host association.
- Keep local, development, and production evidence separate.
- Do not label a gem update a security fix without an applicable vendor advisory/CVE and affected-version evidence.
- Do not assume latest means compatible with Rails 7.
- Treat major upgrades and UI migrations (for example Puma 8, CarrierWave 3, Font Awesome 6) as separate compatibility work.
- Review the entire Gemfile.lock diff, including transitive dependencies.
- Back up persistent data and verify rollback before database or production changes.
- No production action without explicit owner authorization.
- Keep the separate databases application and databasesdev environment out of this project.

## Existing drafts

- 2026-12-02-safe-gem-security-bumps.md
- 2026-12-02-gem-constraint-updates.md
- 2026-12-02-vulnerability-documentation.md

These drafts contain candidate versions and historical claims that must be checked against the baseline task before implementation. They are not a validated dependency inventory.
