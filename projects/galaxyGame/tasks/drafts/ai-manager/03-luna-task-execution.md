---
status: draft
resume: false
priority: HIGH
type: feature / integration
system_domain: ai-manager / task-execution
mvp_alignment: Luna operational benchmark — task definitions must produce real, verifiable game operations
last_updated: 2026-12-09
---

# Make the Luna-selected V2 task effects authoritative and verifiable

## Objective

Make the exact task definitions selected by the current Luna mission profile/plan produce their intended game outcomes through existing domain operations. The executor must report success only when the requested result is reflected in authoritative game state.

The source-backed 2026-11-23 review remains relevant: V2 can persist deployed units and selected connection/state metadata, but construction, transfer, and manufacturing handlers are log-only; state checks can report success without checking; unknown actions are skipped as success; some handlers return success without a settlement; and unsupported verification can count as a pass.

## Required work

1. Read the canonical AI Manager wiki and the separate draft `tasks/drafts/missions-v2-profile-loading/`. Keep generic profile loading separate from effect execution.
2. Resolve the exact local Luna profile → mission plan → phase → task reference chain from the current working checkout. The local V2 fixture tree may be gitignored; do not substitute the reusable `missions/tasks_v2` library.
3. Build an effect coverage table for every action in the selected task set: handler, current behavior, authoritative domain service/model/job, persisted outcome, and independent verification.
4. Reuse existing construction, manufacturing, material-processing, inventory, logistics, and unit-operation paths. Do not create parallel services.
5. Replace log-only or unsupported success with explicit failure/unsupported/in-progress outcomes until the authoritative operation is implemented.
6. Verify state checks against actual unit/settlement state. Missing settlement/target/prerequisite must not return success.
7. Distinguish deployed equipment from equipment that the normal simulation/operational path actually recognizes and operates.
8. Keep the Luna Rake as the integration benchmark. Preserve its selected task references and mission-specific setup; do not move its hardcoded phase order into generic strategic planning.
9. Add focused handler tests and an integration test for the selected Luna task set using a safe test database. The Rake's inventory reset must not run against valuable development data.
10. Report exactly what the benchmark proves: persisted records, completed domain operations, asynchronous work, and sustained simulation are separate claims.

## Acceptance criteria

- [ ] Every effect in the exact selected Luna task set has an explicit execution contract.
- [ ] Existing authoritative domain operations are reused where available.
- [ ] Unknown, unsupported, missing-target, log-only, and unverified effects cannot pass as completed.
- [ ] Construction, transfer, manufacturing, and verification reflect real persisted outcomes.
- [ ] Deployed units are distinguished from units proven operational by the normal game loop.
- [ ] The Rake preserves the intended Luna selection and reports truthful per-task/phase outcomes.
- [ ] Focused specs cover success, failure, missing prerequisites, and persisted outcomes.
- [ ] Wiki implementation status and remaining blockers are updated.

## Boundaries

- Do not migrate the full reusable task library.
- Do not implement generic V2 profile/plan/phase/task loading here.
- Do not rewrite the Luna mission design or invent a new mission sequence.
- Do not create new domain frameworks where an existing service owns the operation.
- Do not commit local/gitignored JSON fixtures or overwrite the user's uncommitted data.
- Stop for review if an effect's intended physical/domain outcome is ambiguous or no authoritative operation exists.

**Related draft:** `tasks/drafts/missions-v2-profile-loading/2026-12-07-MEDIUM-FEATURE-TASK-EXECUTION-ENGINE-V2-PROFILE-LOADER.md`.

**Status:** Draft — not approved for dispatch.
