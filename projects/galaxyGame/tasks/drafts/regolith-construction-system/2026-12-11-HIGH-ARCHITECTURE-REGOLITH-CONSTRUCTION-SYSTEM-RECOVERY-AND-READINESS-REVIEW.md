---
status: draft
priority: HIGH
type: architecture
system_domain: CONSTRUCTION / ISRU / MANUFACTURING
mvp_alignment: LUNA_SETTLEMENT_INFRASTRUCTURE
local_worker_safe: true
---

# TASK: Regolith Construction System — Intent Recovery and Readiness Review

**Created:** 2026-12-11  
**Status:** DRAFT — read-only review; not dispatched  
**Workstream:** `tasks/drafts/regolith-construction-system/`

## Purpose

Recover the original tank-protection intent, reconcile the historical construction tasks and specifications with current code, and recommend the smallest useful next development scope.

The initial shell-printing implementation was deliberately built for an early need: printing a protective regolith shell around deployed inflatable tanks. It was expected that the capability could expand later. Do not mistake the narrow first use for the final intended scope, and do not assume the broader capability already exists.

## Read first

1. [Regolith Construction and Printed Enclosures wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/regolith_construction_and_printed_enclosures.md) — durable owner-confirmed direction.
2. [Preliminary recovery synthesis](../../../../summaries/2026-12-11-PRELIMINARY-REGOLITH-CONSTRUCTION-SYSTEM-RECOVERY.md) — initial historical map and source-code observations.
3. The current source files and historical records listed below. Re-fetch the current default branch; do not rely on line numbers or completion claims from old reports.

## Review boundaries

- Read-only. Do not edit application code, tests, schemas, blueprints, operational data, mission JSON, or existing GalaxyGame architecture/wiki files.
- Do not create a feature branch, dispatch implementation work, or derive a large implementation backlog.
- Distinguish owner-confirmed intent, historical plans, current code, test coverage, runtime-verified behavior, and unresolved proposals.
- Preserve the tank-shell use case as the valid initial application.
- Keep this at game-simulation fidelity. Do not invent detailed physics or unsupported engineering values.
- Do not assume all printers can produce every geometry or material.
- Do not create a universal printer/construction abstraction unless the evidence shows the existing shared model cannot support the required applications.

## Historical records to reconcile

Start with the records in the preliminary synthesis, then search completed, draft, review, on-hold, deprecated, summary, and handoff areas for related work:

- GalaxyGame `docs/architecture/systems/job_system_mechanics_spec.md` — geometry-driven `ConstructionJob` intent.
- Agent-tasks Phase 8 construction-job columns and Phase 8b shell/seal service migration (April 2026).
- `2026-06-27-MEDIUM-FEATURE-INFLATABLE-TANK-SHELL-STATUS-TRACKING` and its synthesis.
- `2026-08-03-HIGH-BUGFIX-SHELL-PRINTING-THICKNESS-USes-CONSTRUCTION-TIME-SHIELDING` and its August 6 synthesis.
- `2026-08-06-MEDIUM-BUGFIX-SHELL-PRINTING-SERVICE-PREEXISTING-TEST-FAILURES` and its August 9 synthesis.
- Related regolith feedstock, 3D-printed fabricator, shell-printer Mk1–Mk3, worldhouse/covering, and lunar construction drafts.

Treat completed task files as historical records. If their folder placement, front-matter status, body status, or completion claims disagree, report the discrepancy rather than silently rewriting history.

## Current implementation to trace

At minimum, inspect and follow the real callers and tests for:

- `Manufacturing::ShellPrintingService` — request, tank/printer validation, thickness calculation, material calculation/consumption, job creation, and completion.
- `ConstructionJob` — associations, fields, status transitions, progress, pause/resume, and completion.
- `GameService`, `Game`, workers, and any other active job processors.
- `AIManager::TaskExecutionEngineV2#advance_deployment_stages_from_effect` — mission/deployment-stage handling of the tank's `print_shell` stage.
- Tank blueprint and operational data, printer Mk1–Mk3 blueprints and operational data, material definitions, and the relevant RSpec/integration coverage.

The preliminary synthesis reports two distinct shell representations: the deployment-stage path writes a fixed shell status/thickness marker, while the manufacturing service creates a construction job with a calculated millimetre thickness. Establish whether these are both active, how they relate, and which path owns the authoritative physical result.

## Questions the review must answer

1. **Initial tank workflow:** What is the actual end-to-end path from the request to completed physical enclosure? Is the deployment-stage marker connected to successful construction, or is it a separate shortcut?
2. **Geometry and thickness:** Where does the default originate? Can the player/AI override it? Is thickness validated and persisted as a build-time property?
3. **Material and time calculations:** Does thickness affect feedstock quantity, resulting mass, and construction duration consistently? Are dimensions/surface geometry measured, or is volume used as a proxy?
4. **Job lifecycle:** Which worker/game-loop path is active? Does it progress pending jobs, consume resources at the intended time, pause/resume, and call completion? Reconcile the mechanics spec's `advance!` contract with actual model and callers.
5. **Printer capability:** What do the regolith shell printers and 3D-printed fabricators actually produce? Identify feedstock, additives, supported geometry, throughput, and Mk1–Mk3 differences from code/data—not names alone.
6. **Result state:** What physical properties are retained on the tank after completion? Check consistency between job fields, `operational_data['shell']`, thickness units, material composition, and enclosure status.
7. **Reuse boundary:** Assess, without designing new blueprints, whether the existing workflow can reasonably extend to inflatable habitats, protective over-shells around facilities, variable-thickness sections, reinforcement, and radiation/impact/thermal protection. Identify where distinct construction workflows may be required.
8. **Documentation:** Identify technical documents that remain valid, are stale, duplicate one another, or have broken references. The wiki is the durable owner-intent source; keep implementation contracts and historical task reports distinct.

## Required output

Create a concise evidence-based synthesis in `projects/galaxyGame/summaries/` before proposing any implementation task. Include:

- Recovered original intent and historical task/status/dependency map.
- Current code path with exact files/methods and real callers.
- Verified test coverage versus unverified runtime behavior.
- Findings on thickness, geometry, material demand, time, job lifecycle, and persistent result state.
- Printer-generation capability map and the boundary between component fabrication, shell printing, and covering/construction services.
- Application matrix: tank, habitat, facility, and general enclosure.
- Documentation disposition: retain, update after approval, thin to wiki pointers, or preserve as history.
- The smallest coherent next step, with explicit deferrals and unresolved owner decisions.

Do not create implementation tasks automatically. Recommend only the next bounded task that is justified by the deployment sequence and verified findings.

## Stop and escalate if

- Historical sources conflict with current owner intent.
- More than one active path appears to own shell construction or completion.
- The actual construction-job lifecycle cannot be established.
- Shared geometry/material changes would affect unrelated construction systems.
- A new general construction abstraction appears necessary but is not already supported.

## Acceptance criteria

- [ ] Original tank-protection scope and intended expansion are accurately recovered.
- [ ] Relevant historical tasks, summaries, architecture notes, and current drafts are reconciled.
- [ ] The two observed tank-shell representations are traced and their relationship established.
- [ ] Current job lifecycle and actual callers are verified.
- [ ] Thickness-to-material/time/result consistency is evaluated.
- [ ] Printer generations and their supported outputs are identified.
- [ ] Potential extensions are assessed without premature blueprint or framework design.
- [ ] Wiki and technical-document boundaries are clear.
- [ ] One evidence-based synthesis recommends the smallest useful next step.
- [ ] No code, test, schema, blueprint, operational-data, mission, or existing-document changes are made.
