# StarSim Planetary Generation Stabilization

**Priority:** Immediate foundation work; proceeds in parallel with JSON data review  
**Status:** Draft organization only; contents not yet reconciled

This workstream is specifically about StarSim planetary generation. Collect and review the work needed to diagnose and fix the current planetary-generation bug, then add API access to NASA data as part of the planetary-generation data workflow.

Keep this work separate from JSON blueprint/material corrections. Review current StarSim wiki specifications, the actual generation code and failure evidence, existing tests, and the intended NASA data API integration. Do not broaden this into unrelated system-generation or JSON cleanup.

This folder is not a dispatch queue. Individual tasks must be revalidated and narrowed before dispatch.


## First task: capability and data definition

Before implementation tasks are drafted, the first task in this phase must define the StarSim capabilities and data requirements: affected generation domains, current architecture and data sources, NASA API needs, existing code/tests, known defects, missing data, provenance/refresh expectations, and unresolved decisions. It must distinguish existing capabilities from revisions and new work, then derive bounded implementation tasks and validation. This is the phase's required definition task, not an instruction to serialize independent StarSim work.
