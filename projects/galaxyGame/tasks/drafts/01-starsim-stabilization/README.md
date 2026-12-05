# StarSim Planetary Generation Stabilization

**Priority:** Immediate foundation work; proceeds in parallel with JSON data review  
**Status:** Draft organization only; contents not yet reconciled

This workstream is specifically about StarSim planetary generation. Collect and review the work needed to diagnose and fix the current planetary-generation bug, then add API access to NASA data as part of the planetary-generation data workflow.

Keep this work separate from JSON blueprint/material corrections. Review current StarSim wiki specifications, the actual generation code and failure evidence, existing tests, and the intended NASA data API integration. Do not broaden this into unrelated system-generation or JSON cleanup.

This folder is not a dispatch queue. Individual tasks must be revalidated and narrowed before dispatch.


## First task: capability and data definition

Before implementation tasks are drafted, the first task in this phase must define the StarSim capabilities and data requirements: affected generation domains, current architecture and data sources, NASA API needs, existing code/tests, known defects, missing data, provenance/refresh expectations, and unresolved decisions. It must distinguish existing capabilities from revisions and new work, then derive bounded implementation tasks and validation. This is the phase's required definition task, not an instruction to serialize independent StarSim work.


## StarSim output-contract series index

- **SPEC-01 Helper + procedural path** → `completed/…` — done; examples pass.
- **SPEC-02 Template path** → `completed/2026-12/…` — done; expected atmosphere key-collision failures by design.
- **SPEC-03 Hybrid identifiers** → `completed/2026-11/…` — done; expected empty/duplicate ID failures by design.
- **SPEC-04 Hybrid preservation** → this folder — **DRAFT; next**. Review gate required before dispatch.

SPEC-04 is tests-only contract examples. Application-code fixes belong to a later series, after the contract specs land. Do not pull the hydrosphere audit, wormhole/StarSim rules, or NASA API work into SPEC-04.

This index is not a dispatch queue. Workstreams 01 (StarSim) and 02 (JSON data) remain parallel. Define capability before broadening the StarSim work; keep durable design detail in the wiki and task files thin.
