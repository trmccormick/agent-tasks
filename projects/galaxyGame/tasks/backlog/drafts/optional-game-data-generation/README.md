# Optional Game-Data Generation

**Status:** Draft workstream — capability definition and planning only  
**Design authority:** GalaxyGame wiki, [Optional Game-Data Generation](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/technical/optional_game_data_generation.md) and [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/unit_and_manufacturing_blueprints.md#124-data-generation-and-technology-progression).

## Purpose

Reconcile the experimental GameDataGenerator and related generation experiments into a coherent, optional data-preparation capability. The current implementation had mixed results and should not be treated as a completed service or as an architecture that must be preserved unchanged.

This workstream is broader than blueprint and operational-data generation. It should identify other structured data domains only where there is a concrete use case and sufficient authoritative context to make generation useful.

## Non-negotiable boundary

The game must remain runnable and testable on systems that cannot run an LLM. No core game boot, simulation, or ordinary test path may require Ollama, a local model, or another live LLM provider. Generation is optional and may be unavailable without affecting normal game operation. Generated records may be prepared in advance and then consumed as ordinary game data.

Generated technology must build on existing handcrafted designs, equipment, materials, processes, and capabilities. The generator must not be treated as an unconstrained invention mechanism.

## Evidence already reviewed

The 2026-12-30 source review (historical baseline) found:

- Generators::GameDataGenerator directly constructs an Ollama client during initialization and combines prompt construction, response extraction, retries, and file persistence.
- Its response extraction can return a parsed Ruby object, while the persistence method attempts to parse its input as a JSON string. The current spec stubs a JSON string and does not exercise that complete response path.
- BlueprintDependencyGenerator has an experimental missing-dependency generation path, hardcoded paths, and a separate direct Ollama client.
- ComponentTransformer mixes deterministic conversion with template-based generation/enrichment and hardcoded substitutions.
- MaterialGeneratorService currently loads and merges existing material data; its inspected implementation does not use GameDataGenerator to create missing material records.
- AIManager::LlmPlannerService has an LLM plan-generation path, but the plan application method remains placeholder logging.
- AIManager::Manager constructs GameDataGenerator unconditionally, coupling that initialization path to Ollama availability.
- The December 6 RSpec triage retained the GameDataGenerator failure for exception-level investigation because the available failure inventory did not include the exact exception and backtrace. It did not authorize a speculative bug-fix task.

These observations need to be refreshed against current source and actual runtime reachability before implementation decisions are made. The older component-generation planning document is historical input only; its fixed material list, crafting-depth limit, and automatic missing-component creation assumptions are not owner-approved requirements.

## Current-source recheck — 2027-01-01

GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b` was rechecked after the audit report:

- `Generators::GameDataGenerator` still constructs an Ollama client in its initializer. `extract_json` can return a parsed Ruby object, while `save_content` and `generate_item` still call `JSON.parse` on the returned value. The existing spec stubs `generate_content` with JSON text and does not exercise the real extraction-to-persistence path.
- `AIManager::Manager#initialize` still constructs GameDataGenerator unconditionally. Current tracked code search still finds no production `AIManager::Manager.new` call; the visible references are specs, docs, and a commented HLT bootstrap example. The separate class method `AIManager::Manager.fulfill_material_request` is called by MaterialRequestService but does not instantiate Manager or the generator.
- This remains a source-level type-contract defect candidate and provider-coupling risk, not a reproduced runtime failure or proof that normal game startup requires Ollama. The December 6 generator spec remains protected/flaky; no test or provider was run.

The completed audit report remains a historical snapshot at its recorded main revision. Draft 01 should assess that report and this narrow current-source delta rather than repeat the full audit.

## Research drafts

The following focused drafts define the research package. They are planning/review material, not an implementation queue:

1. [Generator history and current-state audit](01-generator-history-and-current-state-audit.md) — reconstruct intent, history, callers, tests, runtime reachability and current behavior. The audit report is present at `summaries/2026-12-31-GAMEDATA-GENERATOR-CURRENT-STATE-AUDIT.md`.
2. [Potential generation domains and use cases](02-potential-generation-domains-and-use-cases.md) — identify evidence-backed opportunities beyond blueprints and operational data. The research report is present at `summaries/2026-12-31-POTENTIAL-GAME-DATA-GENERATION-DOMAINS.md`.
3. [Generation pipeline, contract, and validation research](03-generation-pipeline-contract-and-validation-research.md) — examine data flow, validation, relationships, persistence and reproducibility.
4. [Optional provider and runtime architecture research](04-optional-provider-and-runtime-architecture-research.md) — preserve operation and testing without an LLM while evaluating optional provider approaches.

Drafts 01 and 02 have research reports, but their completion does not authorize Drafts 03 or 04 to start automatically. The workstream is not the current implementation focus: current code work is directed at the HLT Prototype craft and the first Luna precursor landing. Keep this package maintained as future planning, and resume a specific research draft only when the owner selects it or when its findings are needed to resolve a concrete decision. Numbering is organizational, not a parallel-work instruction.

## Planned work

1. **Capability definition and source reconciliation — first.** Inventory current generator implementations, call sites, tests, runtime reachability, and older plans. Classify each as maintained, experimental, placeholder, obsolete, or unverified. Identify concrete candidate data domains and define the optional-provider boundary. This is a read-only research/design task; it must not modify runtime code or game data.
2. **Provider optionality and dependency isolation — only if the first review confirms the need.** Remove unintended coupling between ordinary game initialization and a live LLM. Keep provider use explicit and injectable, with a clear unavailable-provider outcome.
3. **Generation contract and validation/persistence — only after the first review defines the contract.** Reconcile raw provider text, parsed structured data, template/schema checks, cross-record relationships, compatibility, and persistence. Verify the real response-to-file path with deterministic tests.
4. **Context-aware generation — only for selected data domains.** Determine how authoritative existing records, technology relationships, and relevant capabilities are supplied to generation. Avoid one generic prompt path that lacks domain context.
5. **Caller integration or retirement — based on evidence.** Reuse, replace, isolate, or retire old call sites according to their actual role and value. Do not preserve an experimental path solely because it exists.

The first task should derive which later tasks are genuinely needed. The list above is a planning outline, not authorization to create or dispatch all implementation tasks.

## Dependencies and sequencing

- The GalaxyGame wiki is the durable design authority. Update it first when review establishes a new owner-approved design decision.
- The first capability-definition review precedes any implementation tasks in this workstream.
- Provider isolation and generator contract work may have a dependency relationship; establish it from the current source rather than assuming they can proceed in parallel.
- Domain-specific generation and caller integration depend on the capability review and the resulting contract.
- No work here is a prerequisite for running the game, preparing current mission data, or testing existing game behavior.
- The owner selects each task. The presence of this folder or its outline does not authorize dispatch or parallel work.

## Verification direction

The capability review should identify the exact targeted checks needed for each current caller and distinguish ordinary deterministic tests from any explicitly opt-in provider integration test. No ordinary test should require a live Ollama service. No full-suite test is authorized by this planning record.

## Historical work disposition

Older GameDataGenerator bug records that were completed remain historical; do not reopen them merely because the overall generator is experimental. The current RSpec failure remains exception-level triage until its exact failure details are available. The April component-generation plan is not a current implementation contract. No existing task is promoted or dispatched by this workstream.

## Scope exclusions

- No generated game data or new blueprints/operational records.
- No live LLM integration into core gameplay or ordinary tests.
- No immediate rewrite or deletion of the existing generator.
- No automatic generation of missing dependencies during normal game operation.
- No assumed fixed list of generatable data categories, technology tiers, crafting depth, or model/provider.
- No StarSim procedural world-generation work; that is a separate subsystem and design boundary.

## Completed research reports and review sequence — 2027-01-01

- [GameDataGenerator current-state audit](../../../../summaries/2026-12-31-GAMEDATA-GENERATOR-CURRENT-STATE-AUDIT.md) and [potential game-data generation domains](../../../../summaries/2026-12-31-POTENTIAL-GAME-DATA-GENERATION-DOMAINS.md) are available as completed research reports.
- The current-state audit distinguishes the top-level MaterialGeneratorService from Generators::MaterialGeneratorService, identifies provider construction and response/persistence type concerns in source, and leaves production Manager reachability unresolved. These are source-level findings, not runtime-reproduced failures.
- Draft 01 now packages the current-state audit for independent review. Read both reports, but do not repeat the full audit unless a reviewer identifies a specific material evidence gap.
- A 2027-01-01 source cross-check against GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb` rechecked `GameDataGenerator`, `AIManager::Manager`, `LlmPlannerService`, and the existing spec. The parsed-object/JSON-text response-persistence mismatch and unconditional generator construction remain present. The earlier tracked-source caller search found no production Manager constructor/tick caller; that reachability remains unverified and was not re-proven by this targeted recheck. No test or provider was run.
- Drafts 03 and 04 remain future research proposals. Reconsider them after Draft 01's independent review and owner direction; the numbering does not authorize automatic sequencing or parallel dispatch.
- This workstream is not the current implementation focus. The current owner-selected focus remains the HLT Prototype and Precursor Landing 1. All generator work remains planning/research only.
