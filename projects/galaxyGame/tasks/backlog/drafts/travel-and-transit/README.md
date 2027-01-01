# Travel and Transit

**Purpose:** Consolidate GalaxyGame's existing travel, transit, mobile-entity movement, position reporting, and related UI/API planning. This is a workstream for reconciling existing work, not a proposal to replace the current transit engine or create a universal physics simulator.

## Scope

This workstream covers:
- In-system spacecraft travel, launch/departure, transit, rendezvous, docking, arrival, and landing.
- Cycler schedules and the relationship between transit estimates, persistent execution state, cargo movement, and game time.
- Surface-unit orders, route/worksite movement, and authoritative surface position.
- The shared concepts needed by mobile entities (movement intent, origin/current position, destination, progress, state, and time basis), while retaining domain-specific movement behavior.
- Spatial-location semantics and the data needed by GalaxyGame APIs and galaxy-game-ui to display authoritative current and last-known positions.
- The boundary between natural celestial-body orbital motion and manufactured craft/unit movement.

It does not combine Space Operations and Planetary Surface Operations into one player-facing activity model. It does not make the UI authoritative for movement, and it does not assume that every entity needs per-tick database writes.

## Existing work retained as inputs

- `source-material/2026-06-08-MEDIUM-FEATURE-DYNAMIC-ORBITAL-POSITION-SIMULATION.md` — historical proposal for natural celestial-body orbital motion. Its suggested `SpatialLocation` extension and velocity-vector arithmetic are unverified historical ideas, not approved implementation instructions.
- `source-material/2026-08-07-RESEARCH-UNIT-ORDER-TRACKING-OPTIONS.md` — historical survey of unit work/order patterns. Its suggested schemas and recommendations predate current robot runtime and active-unit findings; treat as research input only.
- `source-material/2026-12-19-HIGH-ARCHITECTURE-MOBILE-ENTITY-MOVEMENT-AND-POSITION-TRACKING-REVIEW-initial-draft.md` — superseded initial ChatGPT draft. Preserved only to retain the reasoning trail; the corrected consolidated task is the active draft in this folder.
- [TransitEngine Orbital Data workstream](../transit-engine-orbital-data/README.md) — focused existing draft for the JSONB orbital-data contract and transfer-duration defect. Keep it distinct; do not duplicate its repair.
- [HLT Prototype launch workstream](../03-hlt-prototype-launch/README.md) — existing deployment scenario and readiness context. Its broad pre-Rake audit has already been synthesized and must not be repeated.
- [Space Operations live API and spatial-data readiness](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxy-game-ui/tasks/hold_for_review/2026-12-12-HIGH-SPACE-OPERATIONS-LIVE-API-AND-SPATIAL-DATA-READINESS.md) — downstream UI/API consumer review; it does not authorize UI-side movement simulation.

## Workstream sequence and gates

1. **Capability reconciliation (this folder's first task):** read-only, evidence-based review of the current Rails 8 branch, canonical wiki, source-material inputs, related drafts, and UI requirements. Establish what is implemented, callable, connected to authoritative game time, persisted, and exposed. Recommend the smallest dependency-ordered follow-up work. No implementation or automatic task creation.
2. **Existing TransitEngine repair:** retain the separate `transit-engine-orbital-data` draft as a focused repair. Its readiness and execution remain subject to its own review and owner selection; it is not a substitute for travel execution.
3. **Spatial-reference data and read API:** the owner-directed draft `2026-12-21-HIGH-FEATURE-GALAXY-REFERENCE-DATA-API.md` defines a follow-up capability for sourcing/preparing the minimum useful system/grouping reference data and exposing it through a bounded read-only GalaxyGame API. It is blocked by completion and owner review of the capability reconciliation task, current Rails 8 branch readiness, and any source/grouping decisions that require owner direction. It must inspect EVE Dashboard's actual data build/load path, distinguish astronomical constellations from GalaxyGame-defined map groupings, and avoid duplicating existing astronomy-provider or spatial-position work.
4. **Other bounded execution work:** only after the capability review and owner selection, create or revise narrowly scoped tasks for spacecraft transit execution or surface-unit movement execution where the evidence demonstrates distinct deliverables. Reuse existing models/services and avoid parallel movement engines.
5. **UI integration:** use GalaxyGame's authoritative current/last-known state and events. The live Galaxy View consumes the spatial-reference API when available; craft movement and HLT operational views consume their own authoritative state contracts. UI work follows the availability of the required source data and API contracts.

This is a planning sequence, not authorization to dispatch tasks in parallel. Rails 8 stabilization remains the immediate implementation priority. Read-only review must not delay it; any code-dependent conclusions must identify the exact branch and commit inspected and be rechecked after stabilization.

## Review and promotion

The first task remains in `backlog/drafts/` until independent review, owner final review, and the designated final-pass check. GalaxyGame's review sequence is Perplexity, then Gemini, then repository-aware review (Claude, ChatGPT, and/or Grok as selected). Copilot is not part of the GalaxyGame review sequence.

No task in this folder is automatically selected for implementation. Approved tasks move to `tasks/backlog/current/` unless a later documented workstream rule explicitly defines another destination. Implementation begins only after owner dispatch.

## Evidence and documentation rules

- The current project wiki at `docs/wiki/` is the durable design and knowledge source. The `docs/wiki_reorganization/` tree is historical planning/archaeology, not the live navigation home.
- Distinguish source inspection, tests actually executed, runtime behavior, design intent, historical proposals, and unresolved questions.
- Do not infer a launch, transit, route, trajectory, or arrival operation from a Rake message, JSON mission description, model association, isolated method, or UI fixture.
- Do not conflate natural celestial orbital motion with craft transit or surface-unit movement.
- Update the canonical wiki only with durable, verified findings or owner-confirmed design intent. Keep task files thin and link to the wiki.

## Inter-system wormhole pathfinding — separate from physical transit

The [Wormhole route-finding research draft](2026-12-31-MEDIUM-RESEARCH-WORMHOLE-ROUTE-FINDING-AND-ALTERNATIVES.md) is a separate read-only investigation of inter-system graph traversal and alternative paths. Keep graph adjacency, bidirectional route eligibility, and alternative-path discovery distinct from physical craft transit, launch/arrival behavior, and surface-unit movement. It does not replace the existing Travel and Movement Capability Review or TransitEngine orbital-data repair.
