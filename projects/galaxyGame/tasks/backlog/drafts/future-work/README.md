# GalaxyGame Future Work Inventory

**Status:** Decided work or capabilities whose implementation is deferred; not current priorities and not dispatch-ready.

## Classification boundary

Use this inventory only for items whose underlying need or capability has been
accepted. The implementation may be deferred because of sequencing,
dependencies, or current priorities, but the decision that the work belongs in
the project has already been made.

Keep the categories distinct:

- **Drafts** contain scoped, actionable work being prepared or refined.
- **Unresolved** retains options, proposals, and design questions that are
  intentionally still open. These are not approved requirements and should not
  be presented as future implementation commitments.
- **Future work** records accepted needs or capabilities that are not ready or
  scheduled for implementation and do not yet belong in an active draft
  workstream.

During each legacy-task review, check the selected task against both the
current wiki (for accepted design intent and open decisions) and the relevant
current code (for what actually exists, is called, and remains missing).
Classify the result from that evidence: migrate durable intent to the wiki,
place optional or undecided ideas in Unresolved, and retain in Future Work only
when the need has been decided. Create or update a draft only for bounded,
actionable work that is actually needed.


This folder holds concerns that have been identified during planning but are
not needed for the current development focus. It keeps the active draft
workstreams small and prevents known future work from being mistaken for
current commitments.

The entries below are inventory and disposition notes, not approved task
specifications. Original legacy task files remain in their existing review or
archive locations. Do not move, delete, promote, or dispatch those source files
solely because they are listed here.

## StarSim and terrain

### Terrain quality — unresolved, deferred

Terrain quality in the current system is still poor. Completed quality-assessor
migration and historical rendering work do not mean the quality problem is
solved. However, general terrain-quality improvement is not a current priority:
the active StarSim focus is Earth, Luna, Mars, Venus, and Titan, and real
GeoTIFF terrain data is available and loads for those bodies.

The legacy task
`2026-06-12-LOW-FEATURE-PROCEDURAL-MAP-GENERATION-QUALITY` and related
`enhance_exoplanet_terrain_realism`, `fix_terrain_quality`, and April
terrain-quality investigations belong here as a distinct future workstream.
Do not fold them into SPEC-04, the current hydrosphere drafts, or immediate
generator corrections unless a specific defect is demonstrated on the active
five-body path.

When reactivated, first separate four concerns:

1. GeoTIFF source loading and data integrity;
2. procedural terrain generation for bodies or regions without source data;
3. terrain quality assessment/scoring;
4. frontend rendering, resolution, and presentation.

The old quality tasks overlap in pattern selection, elevation scaling,
smoothing, planet-type matching, fallback, and visual-quality concerns. Do not
create multiple broad replacement tasks. Reassess and consolidate only when
there is an active requirement and current code/data evidence.

### Other deferred terrain and StarSim concerns

| Legacy item / cluster | Disposition | Reason / future handling |
|---|---|---|
| `geosphere_initializer_procedural_architecture` | Deferred design concern | Physical derivation of geosphere attributes and confidence/provenance is distinct from current hybrid-system and hydrosphere corrections. Revisit when a concrete generation requirement needs it. |
| StarSim small-body population/materialization audit | **Pulled into `01-starsim-stabilization/` as a deferred draft (2026-12-08).** | Keep it out of the current stabilization sequence. It covers population definitions and physical-body materialization; terrain generation and resource-deposit discovery remain separate. |
| `implement_protoplanet_terrain_generation`, `implement_small_body_terrain_generation` | Future capability | Expands supported body classes and terrain physics; not required for current playable systems. Reassess after current StarSim generation is reliable and gameplay need is established. |
| `extract_reusable_terrain_patterns` | Historical; verify before revival | Proposes a GeoTIFF-to-pattern pipeline. Later completed work and current pattern files mean it must not be reimplemented from the old task. Retain only a demonstrably missing extraction/provenance requirement. |
| `complete_terrain_data_system`, `create_terrain_data_operations`, NASA acquisition pipeline | Broad future operations | Combines coverage, storage, monitoring, downloads, admin tools, and maintenance. No current evidence establishes a need for an automated acquisition/maintenance platform. |
| `validate_sol_system_terrain_recreation` | Historical resilience/verification idea | Check whether current data custody or backup work still lacks a tested reconstruction path before reviving. |
| `separate_biome_data_from_geosphere` | Deferred architecture decision | Cross-domain geosphere/biosphere data-model refactor; not a procedural generator bug fix. Requires a current design decision and evidence from consumers. |
| `fix_terrain_grid_rendering_mismatch`, `fix_terrain_pixelation_resolution` | Separate rendering/quality lane | Historical grid/rendering and pixelation concerns. Reconcile with current code and completed Surface View pipeline work before creating any narrow bug task. |
| `2026-08-07-HIGH-FEATURE-TERRAIN-DATA-BUILDER-EXPORT-GAMEPLAY-FIELDS`, generic terrain improvements, missing biome tile assets | Not StarSim generator scope | Gameplay-field export, surface-view overlays, or frontend assets. Keep in their existing gameplay/UI/deferred-cleanup lanes. |

### Completed work that constrains future terrain work

- The May terrain-quality-assessor migration/test task is completed. The
  earlier terrain-backlog-alignment investigation records that generic
  `TerrainQualityService` proposals duplicated an existing
  `TerrainQualityAssessor`; do not recreate that service.
- The June procedural-generator template-selection task is completed. Its old
  failing-test report is historical evidence, not an open task.
- The Surface View terrain pipeline refactor is completed. Recheck any rendering
  issue against current implementation rather than reviving stale assumptions.
- SPEC-01 through SPEC-03 and astronomy/NASA/exoplanet archive client work are
  completed; SPEC-04 and the current generator drafts remain in the active
  StarSim workstream, not here.

### Astronomy and survey foundation

The reusable body-characterization, survey/discovery, and shared-science-code work is now grouped under [05-system-expansion-and-terraforming/astronomy-and-survey-foundation](../05-system-expansion-and-terraforming/astronomy-and-survey-foundation/README.md). It is a future capability group, not a current dispatch queue.

The group consolidates the survey-driven characterization audit and the optional managed-package investigation. It explicitly waits for current StarSim work to settle, reuses completed astronomy-client work without treating the new TAP base client as fully validated, and reconciles the earlier resource-deposit design with the rule that surveys reveal pre-existing hidden resources rather than create physical resources.

The Phobos/Deimos outpost draft remains downstream. Do not assign fixed compositions or finalize extraction/processing manifests before survey findings can inform AI Manager planning.

## Financial ledger and currency preparation

The [financial-ledger workstream](financial-ledger/README.md) contains a focused future task to reconcile the in-situ savings conversion in `VirtualLedgerService` with the configured 1:1 USD/GCC peg. This is independent of the current HLT Prototype deployment gate and may be assigned as small background preparation when the owner selects it. It does not authorize a broader exchange-rate or Virtual Ledger redesign.

### Exchange-rate architecture — deferred

The 2026-09-14 in-memory-versus-database reconciliation candidate has been reviewed and its verified implementation boundary migrated to the canonical [Markets, EAP, and GCC/USD Peg](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/markets/markets_eap_and_peg.md) wiki page. The two mechanisms remain independent; current code does not establish the old task's claim that the database model supplies Bond repayment conversion. Do not create a unification or synchronization task now. Reopen this architecture only when additional currencies, non-1:1 rates, or live cross-currency settlement become an active requirement; then audit actual consumers and decide rate ownership, missing-pair behavior, inverse rates, and administration/provenance before implementation.

## Other StarSim-adjacent future work

### Wormhole generation and network systems

Wormhole spawning, topology, pathfinding, AI integration, and documentation
tasks are separate wormhole/network/AI Manager work, not terrain or current
StarSim generator cleanup.

The legacy task to make wormhole generation consume StarSim rules may merit a
later dedicated wormhole-generation review. Keep topology, pathfinding, AI
integration, and documentation work separate; do not pull them into current
StarSim stabilization.

### NASA terrain acquisition and data operations

Older tasks such as `develop_nasa_data_acquisition_pipeline`,
`complete_terrain_data_system`, and `create_terrain_data_operations` assume
a broad automated discovery/download/maintenance platform. Completed
astronomy/NASA/exoplanet archive client work changes that context. Do not
reimplement old acquisition assumptions without verifying a concrete current
gap.

## Post-Snap wormhole, AWS, Hammer Protocol, and portal progression

**Status:** Storyline direction established in the active GalaxyGame wiki (2026-12-05); implementation tasks deferred until this capability program is prioritized.

The revised storyline deliberately delays Eden reconnection and portal technology. Sol first learns to study and stabilize the active natural Sol–System B connection, capture/reinject EM, survey rifts, and demonstrate a small artificial rift. A converted Sol asteroid serves as the experimental EM station. The first full-scale Sol AWS is opposite Saturn with a corresponding System B installation; natural and artificial connections remain available in both systems for continued research.

The next Sol AWS is opposite Neptune or Uranus and targets Alpha Centauri. A temporary opening carries stabilization satellites and survey craft; imported EM from Sol sustains it during survey. The team selects a better destination, closes and reopens the rift with improved targeting, and uses a tug to reposition an asteroid for conversion into the destination AWS. Eden identification proceeds in parallel using historical observations and astronomy API/catalog data. The AI Manager manages at most 10 plausible real-star candidates, with pool size dependent on actual data availability; unsuccessful surveys refine the search, and eventual identification is guaranteed by the main-story progression. The final Sol AWS in the initial three-installation program is reserved for Eden, followed by the already-established Eden reconnection operation.

Hammer Protocol runs in parallel using the active System B connection so the far side can report the effects of a controlled natural-wormhole shift. A shift may require a new System B AWS connection or relocation/reassignment of its existing AWS to a suitable natural aperture; the correct response depends on resulting geometry and network needs. Portals are a later, lower-powered miniaturized offshoot of mature AWS technology. A fourth Sol AWS is a later emergent opportunity from survey or Hammer discoveries, not a fixed destination. If built, Sol's network has one natural and four artificial connections.

### Existing legacy task material requiring intent/code audit before reuse

Search identified older draft/review material that predates this revised direction. These files remain in their current review/archive locations; do not promote, dispatch, or copy their implementation plans without checking current code and wiki intent:

- `tasks/review/oldest-tasks-to-check/ai_wormhole_integration.md` — broad AI multi-system routing/coordination proposal.
- `tasks/review/oldest-tasks-to-check/ai_multi_wormhole_learning_event.md` — old multi-wormhole story-learning event.
- `tasks/review/oldest-tasks-to-check/backlog_april_2026/wormhole_factory_and_injection.md` — old targeted-injection and natural-spawning proposal, with assumptions tied directly to an Eden recovery arc.
- `tasks/review/phase17-snap-crisis/2026-03-29-HIGH-REFACTOR-WORMHOLE-EXPANSION-SERVICE-AWS-CONSTRUCTION.md` — old AWS construction decision tree, including a Hammer/abandon option and assumptions about newly discovered systems.
- `tasks/review/oldest-tasks-to-check/backlog_april_2026/wormhole_documentation_update.md` — broad mixed documentation and logic task; contains obsolete/unsupported assumptions and must not be treated as an implementation contract.

The legacy material may contain reusable code-path clues or capabilities, but its old fixed phase numbers, Eden-first sequencing, exact implementation steps, and assumptions are not authoritative. When this program is activated, first inventory current implementation and completed tasks, then map only verified gaps to the revised wiki. The completed SIMBAD, NASA Exoplanet Archive, and shared TAP client work should be reused; do not recreate those clients. The current StarSim setup/API integration task remains separately sequenced after generator corrections.

The first future task should be a bounded read-only capability audit, not a broad refactor. It should identify existing natural/artificial wormhole models, EM and stability logic, AWS construction and targeting paths, tug/asteroid capabilities, AI Manager network decisions, mission validation, and astronomy data integration. The audit should recommend a dependency-aware task breakdown without assuming that every storyline beat needs a new subsystem.

## Craft human-rating and habitation capabilities — deferred draft

The HLT-specific onboard crew-fit prerequisite is handled separately in [HLT Mk1 onboard habitat and crew readiness](../04-luna-mvp-and-sol-infrastructure/human-rated-hlt/README.md) and must precede finalization of the human-rated HLT Mk1 mission. The broad capability research below remains a later cross-craft architecture concern; it must not delay that HLT-specific planning.

The [craft human-rating and habitation workstream](craft-human-rating/README.md) captures the accepted direction that craft and orbital-structure behavior should depend on declared capabilities rather than specific habitat technology names. It also separates human rating, atmosphere requirements, life-support functions, physical volume, and occupant capacity; generic `capacity` must not automatically mean crew/passenger capacity.

The habitat-alone versus separate-life-support requirement remains an owner decision. The workstream remains a separate deferred cross-craft architecture concern. It is not part of the HLT Mk1 onboard habitat planning prerequisite and must not block that mission-specific work. When separately prioritized, its read-only research task must revalidate current code and owner-local operational data before recommending small implementation tasks. Do not dispatch or implement it yet.

## Revisit criteria

Promote an item from this inventory into an active draft only when:

- a current gameplay, simulation, or data requirement makes it necessary;
- current code, data, tests, and completed work have been checked;
- the scope is separated from adjacent concerns (for example, source loading
  versus procedural generation versus rendering);
- the wiki or other authoritative project documentation is updated with any
  durable design decision; and
- a bounded task can state its target, dependencies, and acceptance criteria.

Until then, this README is a parking place for identified future work, not a
backlog to execute in order.
