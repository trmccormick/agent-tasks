---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: false
---

# TASK: Shared Astronomy and Planetary-Science Package Investigation

**Status:** DRAFT — future read-only architectural investigation; not approved for promotion or dispatch.

## Purpose

Evaluate whether stable code currently used by StarSim, together with existing astronomy services and future survey capabilities, should be extracted into one managed, reusable package. The goal is to let StarSim and survey operations reuse common scientific/domain capabilities rather than independently reimplement them.

This is an option to evaluate, not a decision that a package, gem, or separate repository is required. Begin with existing code and task history. Do not redesign a capability simply because it is unfamiliar or its original task is old.

## Design authority and prior work

- [Astronomy System Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/system_blueprints.md)
- [Astronomy Shared Services — Integration Boundaries](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/shared_services_integration_boundaries.md)
- [Survey, Body Characterization & Resource Discovery](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/survey_and_resource_discovery.md)
- [Celestial Body & Sphere Data Model](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/celestial_body_and_sphere_data_model.md)
- [StarSim stabilization drafts](../01-starsim-stabilization/README.md)
- [Survey-driven characterization draft](2026-12-07-HIGH-FEATURE-SURVEY-DRIVEN-BODY-CHARACTERIZATION-AND-RESOURCE-DISCOVERY.md)

Existing completed work to inspect and reuse:
- `Astronomy::BaseTapClient` / `Astronomy::Result`: `tasks/completed/2026-11-25-HIGH-FEATURE-ASTRONOMY-SHARED-TAP-BASE-CLIENT.md`.
- `Astronomy::SimbadClient`: `tasks/completed/2026-11-25-HIGH-FEATURE-ASTRONOMY-SIMBAD-CLIENT.md`.
- `Astronomy::NasaExoplanetArchiveClient`: `tasks/completed/2026-11-25-HIGH-FEATURE-ASTRONOMY-NASA-EXOPLANET-ARCHIVE-CLIENT.md`.
- Shared-service boundaries: `tasks/completed/2026-11-25-MEDIUM-DOCUMENTATION-ASTRONOMY-SHARED-SERVICES-INTEGRATION-BOUNDARIES.md` and the wiki page above.
- StarSim SPEC-01 through SPEC-03 are completed. SPEC-04 and generator stabilization drafts are separate existing work; do not duplicate or absorb them.

The astronomy clients and isolated unit specs exist, but live provider query/response compatibility and consumer integration remain open. `Astronomy::BaseTapClient` is new and not fully validated. Do not call it production-ready based only on isolated specs, and do not recreate its transport implementation.

## Coordination constraint

Current StarSim implementation/stabilization work is already underway. Defer this investigation until that work settles:
- Do not dispatch competing work that edits StarSim generator paths or shared files currently being changed.
- Do not ask another agent to extract or implement shared code in parallel.
- After current work completes, inspect its resulting code, tests, decisions, and handoff before recommending package boundaries.
- Keep the task model-agnostic; do not hardcode an agent/model name.

## Investigation questions

### 1. What is genuinely shared?

Inventory actual code, callers, and tests. Candidate areas to assess include:
- Astronomy provider transport, response handling, and existing TAP/provider clients.
- Coordinate systems, unit conversions, physical calculations, and neutral astronomical representations.
- Celestial-body physical properties and constrained derivations.
- Material/composition representations and scientific calculations that are distinct from game inventory rules.
- Uncertainty, confidence, measurement, and observation primitives, only where existing or demonstrably needed by both consumers.
- Reusable StarSim generation helpers that survey interpretation or other consumers genuinely need.

For each candidate, record source paths, tests, callers, and evidence. Classify it as reusable as-is, reusable with a narrow adapter, StarSim-specific, survey/gameplay-specific, legacy/duplicated, incomplete/unverified, or requiring an owner decision. Similar names are not evidence of shared responsibility.

### 2. What must remain outside the package?

Test these starting boundaries against the code:
- StarSim owns system creation, procedural generation, seed completion, and simulation-specific generation orchestration.
- Survey/gameplay owns mission execution, instrument availability, survey coverage, observation collection, and gameplay discovery flow.
- GalaxyGame owns Rails/ActiveRecord persistence where game-specific, player/faction knowledge, authoritative resource inventory, extraction/depletion, AI Manager decisions, and mission orchestration.
- A shared package may own stable scientific/domain calculations, neutral data representations, or reusable source adapters only where multiple consumers need the same contract.

Do not move all listed logic merely to make the package comprehensive.

### 3. What package form and lifecycle are justified?

Compare the smallest viable options:
1. Keep shared code as an internal GalaxyGame service/library.
2. Create a well-bounded in-repository package with explicit ownership and interfaces.
3. Extract a separately versioned Ruby gem or other managed package.

Assess dependency direction, Rails coupling, release/versioning overhead, test ownership, compatibility, documentation, and how StarSim and survey consume it. Prefer the least complex option that provides real reuse and manageable change control. Do not choose a separate repository or gem simply because it appears more reusable.

### 4. What is a safe migration path?

If extraction is justified, propose an incremental path that preserves StarSim behavior/output contracts and existing astronomy-client behavior/failure semantics; avoids simultaneous consumer rewrites; retains a compatibility facade where useful; adds focused contract tests before moving callers; and can be staged without blocking StarSim stabilization or survey implementation.

If extraction is not justified, document how shared code should be organized and governed in the current application so later consumers still reuse it.

## Required prior-task reconciliation

Inspect, at minimum:
- Completed astronomy TAP, SIMBAD, NASA Exoplanet Archive, and shared integration-boundary tasks.
- Current StarSim stabilization drafts and completed SPEC-01..03 references.
- The survey-driven characterization draft and its linked wiki.
- The review-folder resource-deposit cluster: ResourceDeposit model/persistence, plausibility engine, trigger/equipment gating, DepositSpawner, and task-breakdown records. These contain earlier survey-triggered deposit-creation assumptions that must be compared with current intent.
- `tasks/review/phase09-mars/2026-07-15-HIGH-FEATURE-SEISMIC-SURVEY-MODE.md`. This is asteroid structural-integrity survey for relocation/hollowing/station conversion, not general mineral/resource survey. Reuse only genuinely generic patterns.
- Any other review/draft/completed records that specify a common library, shared science service, observation/result contract, or similar extraction.

For each relevant task, state whether it is completed, superseded, still useful, conflicting, or unrelated. Do not move, delete, promote, or rewrite legacy review tasks. Record unresolved conflicts in the appropriate `NEEDS_REVIEW.md`.

## Deliverables

1. Existing-code reuse map with source paths, tests, callers, and evidence.
2. Prior-task reconciliation table showing what was built/planned and how it affects package boundaries.
3. Package-boundary recommendation: shared responsibilities, consumer-owned responsibilities, and exclusions.
4. Packaging/lifecycle recommendation comparing internal library, in-repository package, and separately versioned package.
5. Dependency/migration plan that does not overlap current StarSim work.
6. Open decisions and risks, including anything that remains unverified because StarSim work has not settled or astronomy providers have not been validated.

## Acceptance criteria

- [ ] Completed astronomy client work and integration-boundary documentation are inspected and reused; no duplicate TAP/provider-client implementation is proposed.
- [ ] Current StarSim implementation is inspected only after its in-progress work settles; no parallel modification is made.
- [ ] Candidate shared code is traced to actual callers and tests.
- [ ] StarSim, survey/gameplay, and GalaxyGame ownership boundaries are explicit.
- [ ] Existing review-folder resource-deposit and seismic-survey tasks are reconciled with current survey intent; conflicts are recorded rather than silently overwritten.
- [ ] Internal library, in-repository package, and separately versioned package options are compared against actual project needs.
- [ ] The recommendation states whether extraction is justified now, later, or not at all.
- [ ] No code, dependency, packaging, migration, task-lifecycle, or wiki changes are made during this read-only investigation.
- [ ] Unresolved conflicts are recorded in `NEEDS_REVIEW.md` with evidence and a clear owner decision request.

## Completion boundary

Future architectural investigation only. No package creation, code movement, API redesign, consumer rewrites, dependency changes, or dispatch is authorized. Any implementation proposal must be separately reviewed and split into bounded tasks after current StarSim work has settled.

**Handoff summary:** Reconcile prior astronomy/StarSim/survey work first | evaluate genuinely shared science code | recommend managed package only if evidence justifies it
