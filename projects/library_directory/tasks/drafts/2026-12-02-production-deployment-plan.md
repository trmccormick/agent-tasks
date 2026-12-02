---
status: draft
resume: false
priority: HIGH
type: maintenance
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

# Task: Prepare Production Deployment and Rollback Plan

**Created:** 2026-12-02  
**Status:** draft — planning only; no production execution authorized  
**Production application:** WVU Libraries Directory  
**Production hostname:** directory.lib.wvu.edu  
**Development hostname:** directorydev.lib.wvu.edu

## Objective

Prepare a production-specific deployment, validation, and rollback plan for dependency or infrastructure changes only after those changes have been implemented and validated in development.

This task does not authorize production changes.

## Preconditions

- Dependency baseline and security claims have been reviewed.
- The exact change set has been implemented and validated on develop.
- Development deployment and test results are documented.
- Production runtime/configuration differences have been inspected.
- The project owner explicitly approves a production change window and exact change set.

## Planning requirements

Document:

1. Current production application commit/branch and deployment mechanism, verified from authoritative deployment records.
2. Production Ruby, Rails, Bundler, MySQL, Elasticsearch, and container/image versions.
3. Differences between development and production configuration, secrets handling, environment variables, and service topology. Do not expose secret values.
4. Database backup/snapshot procedure, retention, restore validation, and migration implications.
5. Required maintenance window, expected user impact, service restart order, and responsible operator.
6. Deployment steps limited to the approved change set.
7. Smoke tests and functional checks appropriate to the change, including directory search and employee/department display.
8. Rollback triggers, exact rollback steps, data compatibility constraints, and decision owner.
9. Post-deployment monitoring and evidence to retain.

## Deliverables

Create a production rollout runbook in the project summaries folder for review. Distinguish verified facts from assumptions and list missing access or operational information.

## Acceptance criteria

- [ ] Production target is explicitly directory.lib.wvu.edu.
- [ ] Production state and development/production differences are evidenced.
- [ ] Backup and restore strategy is documented.
- [ ] Deployment and rollback steps are specific and testable.
- [ ] Validation and monitoring criteria are defined.
- [ ] Project owner review and explicit deployment authorization are recorded separately.

## Guardrails

- Planning only: do not connect to or modify production services as part of this task.
- Do not deploy merely because development validation passed.
- Do not include databasesdev or the separate databases application.
- Do not include unapproved changes or opportunistic upgrades.
