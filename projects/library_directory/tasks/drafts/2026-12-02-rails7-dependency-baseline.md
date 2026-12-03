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

Establish the verified application/runtime and dependency baseline before approving changes. Existing gem-version tables and vulnerability labels in NEEDS_REVIEW.md and related drafts are historical planning inputs, not authoritative current state.

Inspection and reporting only. Do not edit application files, change dependencies, rebuild/restart services, or deploy anything. Detailed advisory research and remediation evidence belong in the separate vulnerability investigation task.

## Required inspection

1. Confirm repository, checked-out branch, commit SHA, working-tree state, and Rails version from the actual application checkout.
2. Record Ruby version from application configuration and runtime; inspect Gemfile, Gemfile.lock, and relevant Bundler configuration.
3. Record resolved versions and direct/transitive relationships for every gem listed in NEEDS_REVIEW.md and existing gem drafts.
4. Compare candidate versions/constraints with the actual Rails 7 / Ruby baseline. Flag mismatches, major-version changes, and compatibility questions; do not make upgrade recommendations that require deeper research.
5. Record Docker base images and service versions from actual Compose and CI configuration, including MySQL, Elasticsearch, Selenium/Chromium, and Ruby. Record image tags only; image CVE research belongs in the separate vulnerability investigation.
6. Record available local and development checkout/deployment identifiers without claiming that a particular service update was deployed. Detailed MySQL remediation verification belongs in the vulnerability investigation.
7. Run read-only checks where practical (for example bundle check, bundle outdated, configuration inspection). Do not run bundle update.

## Deliverables

Create a dated report in the agent-tasks project summaries folder containing:
- checkout and runtime baseline;
- dependency inventory with installed, proposed, and constrained versions;
- Docker/CI image and service-version inventory;
- compatibility discrepancies and open questions;
- discrepancies in NEEDS_REVIEW.md and existing drafts;
- recommended order of narrowly scoped follow-up tasks.

Do not modify the application repository. Update NEEDS_REVIEW.md only through a separately authorized documentation change, preserving confirmed findings versus unresolved claims.

## Acceptance criteria

- [ ] Actual Rails and Ruby versions are evidenced, not copied from planning notes.
- [ ] Actual Gemfile and lockfile state is captured.
- [ ] Every listed dependency is tied to the actual resolved version and dependency source.
- [ ] Compatibility discrepancies and major-version changes are identified for follow-up assessment.
- [ ] Local, development, and production environments are kept distinct.
- [ ] Local and development identifiers are distinguished; no remote deployment is inferred.
- [ ] No application code, Gemfile, lockfile, Docker configuration, or deployed service is changed.
- [ ] Follow-up work is recommended as small, independent tasks.

## Guardrails

- Do not upgrade Rails to 8 as part of this work.
- Do not assume a gem's newest release is compatible with this Rails 7 application.
- Do not broaden dependency constraints without a documented compatibility reason.
- Do not treat Puma 8, CarrierWave 3, Font Awesome 6, or other major migrations as routine security bumps.
- Do not deploy to directory.lib.wvu.edu.

This draft requires review and explicit approval before execution. See drafts/README.md for the staged workflow and deployment gates.
