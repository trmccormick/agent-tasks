---
status: draft
resume: false
priority: HIGH
type: maintenance
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

# Task: Establish Rails 7 Dependency and Environment Baseline

**Created:** 2026-12-02  
**Status:** draft — inspection only  
**Application:** WVU Libraries Directory (wvulibraries/library_directory)  
**Framework baseline in project records:** Rails 7.0.8; verify actual checkout  
**Development:** develop deployed at directorydev.lib.wvu.edu  
**Production:** directory.lib.wvu.edu

## Objective

Establish an evidence-based baseline before approving dependency changes or deployment. Existing gem-version tables and vulnerability labels in NEEDS_REVIEW.md and related drafts are unverified planning inputs, not authoritative current state.

Inspection and reporting only. Do not edit application files, change dependencies, rebuild/restart deployed services, or deploy anything.

## Required inspection

1. Confirm repository, checked-out branch, commit SHA, working-tree state, and Rails version from the actual application checkout.
2. Record Ruby version from application configuration and runtime; inspect Gemfile, Gemfile.lock, and relevant Bundler configuration.
3. Record resolved versions and direct/transitive relationships for every gem listed in NEEDS_REVIEW.md and existing gem drafts.
4. Compare proposed versions and constraints with the actual Rails 7 / Ruby baseline. Flag unsupported combinations, major/minor changes, changed runtime requirements, and mismatches with the lockfile.
5. Identify security claims with specific vendor advisories/CVEs and affected installed versions. Separate confirmed vulnerabilities from merely outdated dependencies.
6. Record Docker base images and service versions from actual Compose and CI configuration, including MySQL, Elasticsearch, Selenium/Chromium, and Ruby.
7. Verify local MySQL version and test evidence. Separately determine whether the change was deployed to directorydev.lib.wvu.edu; do not infer deployment from the branch being deployed.
8. Capture current development deployment commit/version evidence where accessible. Production is directory.lib.wvu.edu; do not inspect or change production services in this task.
9. Run read-only checks where practical (for example bundle check, bundle outdated, configuration inspection). Do not run bundle update.

## Deliverables

Create a dated report in the agent-tasks project summaries folder containing:
- checkout and runtime baseline;
- dependency inventory with installed, proposed, and constrained versions;
- advisory references and confidence for each security claim;
- Docker/CI image inventory;
- local versus directorydev MySQL status with evidence;
- discrepancies in NEEDS_REVIEW.md and existing drafts;
- recommended order of narrowly scoped follow-up tasks.

Do not modify the application repository. Update NEEDS_REVIEW.md only through a separately authorized documentation change, preserving confirmed findings versus unresolved claims.

## Acceptance criteria

- [ ] Actual Rails and Ruby versions are evidenced, not copied from planning notes.
- [ ] Actual Gemfile and lockfile state is captured.
- [ ] Every proposed gem update is classified as security fix, maintenance update, compatibility change, or unsupported claim.
- [ ] Rails 7 compatibility is assessed for proposed upgrades.
- [ ] Local, development, and production environments are kept distinct.
- [ ] MySQL local and directorydev status are separately evidenced.
- [ ] No application code, Gemfile, lockfile, Docker configuration, or deployed service is changed.
- [ ] Follow-up work is recommended as small, independent tasks.

## Guardrails

- Do not upgrade Rails to 8 as part of this work.
- Do not assume a gem's newest release is compatible with this Rails 7 application.
- Do not broaden dependency constraints without a documented compatibility reason.
- Do not treat Puma 8, CarrierWave 3, Font Awesome 6, or other major migrations as routine security bumps.
- Do not deploy to directory.lib.wvu.edu.

This draft requires review and explicit approval before execution. See drafts/README.md for the staged workflow and deployment gates.
