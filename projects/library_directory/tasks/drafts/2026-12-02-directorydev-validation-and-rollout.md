---
status: draft
resume: false
priority: HIGH
type: maintenance
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

# Task: Verify and Validate Library Directory Development Rollout

**Created:** 2026-12-02  
**Status:** draft — gated on dependency baseline review  
**Target branch:** develop  
**Development environment:** directorydev.lib.wvu.edu  
**Production environment:** directory.lib.wvu.edu (not in scope for deployment)

## Objective

Define and, after separate approval, validate a controlled development rollout for the specific dependency or infrastructure changes approved after the Rails 7 baseline inventory. This is not blanket authorization to apply every proposed gem update.

## Preconditions

- The Rails 7 dependency baseline task is completed and reviewed.
- A separate, narrowly scoped implementation task identifies exact changes, advisories, compatibility notes, and tests.
- The project owner approves the specific change set and confirms the intended deployment window.
- A known-good development state and rollback method are documented.

## Procedure

1. Confirm the application checkout, develop branch, commit SHA, clean working tree, and exact target deployment commit.
2. Confirm the deployed application at directorydev.lib.wvu.edu corresponds to the expected branch/commit. Record evidence.
3. Establish recovery points for relevant persistent data and configuration before any database or service change.
4. Apply only the approved change set using the project's established deployment procedure. Do not combine unrelated dependency upgrades.
5. For Gemfile/lockfile changes, inspect the complete lockfile diff, rebuild/restart only required development services, and capture logs.
6. For MySQL changes, verify the actual server/container version and application connectivity after rollout. Record SELECT VERSION() and deployment evidence. Do not claim the previously completed local update was deployed unless verified.
7. Run the agreed test suite and targeted smoke/feature checks. Include search, authentication, uploads, and other affected paths where relevant.
8. Verify the development site and record deployed commit, service versions, test results, warnings, and any rollback.
9. Stop and report if deployed branch/commit, configuration, or runtime differs materially from the approved task.

## Acceptance criteria

- [ ] Exact approved change set is applied; no unrelated upgrades included.
- [ ] Deployment branch and commit are verified.
- [ ] Development deployment evidence is recorded.
- [ ] Full relevant test suite and targeted checks pass, or failures are documented.
- [ ] Logs and service health are reviewed.
- [ ] Rollback path is known and was not compromised.
- [ ] Results are recorded in project status and task summary.
- [ ] Production has not been changed.

## Explicit exclusions

No production deployment, no unapproved dependency changes, no Rails 8 migration, and no changes to the separate databases application or databasesdev environment.

This task is a draft. It requires review and explicit approval before any rollout.
