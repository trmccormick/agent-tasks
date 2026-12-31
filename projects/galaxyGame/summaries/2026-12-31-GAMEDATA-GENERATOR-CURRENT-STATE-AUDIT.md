# GameDataGenerator Current-State Audit — 2026-12-31

**Status:** Read-only source/history audit; no implementation or data changes  
**Application repository:** `trmccormick/galaxyGame`  
**Application branch/revision inspected:** `main` at `8f3ee8028249e55b5e61d9daf45f85275d043495`  
**Task repository:** `trmccormick/agent-tasks`  
**Task branch/revision at report creation:** `main` at `94c1f411c0b912c5801fffe77cbda5215de5c4ba`

## 1. Evidence boundary and method

This audit inspected tracked files through the GitHub repository interface, including the active GalaxyGame wiki, the optional-generation workstream draft, generator implementation and specs, related callers, selected historical commits, and the December 6 RSpec failure inventory.

The remote repository interface does not expose a local checkout's working-tree status, uncommitted changes, ignored files, or the user's Docker environment. Accordingly:

- **Branch and commit:** verified from the remote repository's `main` revision used for this audit.
- **Local worktree status:** unavailable / not established.
- **Gitignored runtime JSON and local templates:** not inspected.
- **RSpec execution:** none performed in this audit.
- **Ollama/provider execution:** none performed.
- **Production runtime reachability:** only classified where tracked source and call paths provide evidence.

The report distinguishes:
- **VERIFIED** — directly supported by current tracked source or an inspected commit.
- **REPORTED** — recorded by an existing task, triage report, or historical note, but not independently reproduced here.
- **UNRESOLVED** — requires local runtime, missing exception output, additional call-path evidence, or owner/design input.

This is a research report, not an implementation authorization or a declaration that every experimental path should be retained.

## 2. Owner intent and design boundary

The active wiki describes an optional data-preparation capability, not a gameplay dependency:

- Early technology and foundational equipment are hand-authored.
- Later data may be generated where it is useful, including future technology without a direct real-world equivalent.
- Generated content must build on established equipment, materials, designs, processes, and capabilities rather than inventing unrelated systems.
- The possible scope is broader than blueprints and operational data; no fixed set of domains has been approved.
- The game and ordinary tests must remain usable on systems without an LLM or local model runtime.
- LLM use is one possible provider mechanism, not the definition of the entire capability. Deterministic transformations may be more appropriate for some work.

Sources:
- `docs/wiki/technical/optional_game_data_generation.md`
- `docs/wiki/engineering/unit_and_manufacturing_blueprints.md`, section 1.2.4.

The older `docs/architecture/planning/PLANNING_DOCUMENT.md` contains historical proposals such as automatic missing-component generation, a finite base-material list, and fixed crafting-depth assumptions. Those are not current owner-approved requirements and should not be used as an implementation contract.

## 3. Core generator: current implementation

**Source:** `galaxy_game/app/services/generators/game_data_generator.rb`  
**Spec:** `galaxy_game/spec/services/generators/game_data_generator_spec.rb`

### 3.1 Current responsibilities

**VERIFIED:** The class combines several responsibilities:

1. Ollama client construction (default host `http://localhost:11434`, default model `llama3`).
2. Template file loading and JSON parsing.
3. Prompt construction from template and supplied parameters.
4. Provider request and response handling.
5. JSON extraction and parsing.
6. Retry handling.
7. Batch generation.
8. Output file persistence and returned data.

This is an experimental template-driven JSON generator rather than a provider-neutral generation pipeline.

### 3.2 Response/persistence type mismatch

**VERIFIED source-level inconsistency:** The current `extract_json` path parses extracted JSON and can return a Ruby Hash/object. The current persistence path `save_content` calls `JSON.parse(content)`, and `generate_item` also parses the result returned by generation. Those consumers therefore treat the extracted value as a JSON string even though extraction can already have converted it to a Ruby object.

The historical change is material: commit `d10801c32c4c8e9b676bdae0bfaaadcac8feb245` changed the extraction behavior to return parsed data. The current caller/persistence boundary does not appear reconciled with that return-type change.

**Test limitation:** The existing spec stubs `generate_content` with a JSON string. It tests file creation and returned data through that stubbed path, but does not exercise the real provider-response extraction-to-persistence sequence. Thus it does not establish that the actual response path works.

**UNRESOLVED runtime result:** This audit did not execute the method or capture an exception. Record this as a concrete source-level defect candidate for a separately authorized, deterministic reproduction and contract correction—not as a reproduced test failure.

### 3.3 Other contract and resilience questions

The implementation's responsibilities are tightly coupled. The following deserve later contract research rather than assumptions in this audit:

- Whether raw provider text, parsed objects, validated records, and persisted JSON should be distinct explicit stages.
- Whether template shape alone is sufficient validation, or whether domain schema and cross-record references are required.
- How provider unavailability, malformed output, retries, and persistence failures are represented to callers.
- Whether batch generation has atomicity or partial-success semantics.
- Whether output paths and overwrite behavior are safe and explicit.

No replacement architecture is selected here.

## 4. Related paths and caller classification

### 4.1 BlueprintDependencyGenerator

**Source:** `galaxy_game/app/services/blueprint_dependency_generator.rb`  
**Task entry points:** `galaxy_game/lib/tasks/blueprint_dependencies.rake`

**VERIFIED:** The service analyzes blueprint dependencies and has a path to generate missing dependencies. It has its own direct Ollama usage for descriptions and instantiates/uses GameDataGenerator for generation. It contains path conventions and template selection logic.

**Classification:** Experimental developer/Rake workflow.

**UNRESOLVED:** The Rake entry point proves a manually invokable path, not that ordinary game boot or simulation invokes dependency generation. Its full downstream effects and current usefulness need targeted inspection. Do not assume automatic generation is intended during normal gameplay.

### 4.2 ComponentTransformer

**Source:** `galaxy_game/tools/transform_component.rb`

**VERIFIED:** This tool combines deterministic conversion/migration behavior with template-based blueprint and operational-data enrichment. It applies known metadata and generated defaults, then may call GameDataGenerator through an AI enhancement method. Failures in AI enhancement are rescued and the deterministic/default result can be returned.

**Classification:** Migration/transform tool with optional experimental AI enrichment.

This is not a clean example of unconstrained generation: a substantial portion of its output is assembled deterministically from metadata, templates, hardcoded category rules, and defaults.

**UNRESOLVED:** Whether this tool remains part of an active supported migration workflow, and whether its generated output is still compatible with current data schemas, require local/data-level validation.

### 4.3 Material generation services — two distinct responsibilities

**Sources:**
- `galaxy_game/app/services/material_generator_service.rb`
- `galaxy_game/app/services/generators/material_generator_service.rb`

These similarly named services must not be conflated.

**VERIFIED:** The top-level `MaterialGeneratorService` used by material lookup/pricing consumers loads existing material data and merges it with a template. It is not itself evidence that missing material records are generated through GameDataGenerator.

**VERIFIED:** The separate `Generators::MaterialGeneratorService` contains generation/migration behavior and uses GameDataGenerator for material enrichment/creation. The geological migration script `galaxy_game/json-build-scripts/json-geological-migration.rb` also constructs a GameDataGenerator and uses it while migrating or creating material records.

**Classification:**
- Top-level `MaterialGeneratorService`: ordinary material data loading/merge path.
- `Generators::MaterialGeneratorService` and geological migration script: experimental/offline generation and migration paths.

**UNRESOLVED:** The current active use, data quality, and compatibility of the separate generator service need local JSON and caller validation. Do not infer the active service from the class names alone.

### 4.4 AI Manager LLM planning

**Sources:**
- `galaxy_game/app/services/ai_manager/llm_planner_service.rb`
- `galaxy_game/app/services/ai_manager/manager.rb`
- `galaxy_game/app/services/ai_manager/decision_tree.rb`

**VERIFIED:** LlmPlannerService has a plan-generation path that receives a GameDataGenerator. Its `parse_and_apply_plan` method is currently placeholder logging rather than completed construction-queue integration.

**VERIFIED:** AIManager::Manager constructs GameDataGenerator during initialization. This couples construction of that Manager object to Ollama client initialization even if a later code path does not request generated content.

**UNRESOLVED runtime reachability:** The active AI Manager wiki notes that a production constructor/tick entry point for this newer Manager was not established in its prior review. Current tracked evidence includes a commented-out Manager construction example in the HLT bootstrap task, not a demonstrated live production bootstrap. DecisionTree has planner call paths, while some callers pass `nil` as the generator. The exact reachability and nil behavior need a focused call graph.

**Classification:** Experimental/incomplete planning path; Manager initialization contains a provider-coupling concern, but a production startup failure is not established.

### 4.5 Other tools and scripts

**VERIFIED search findings:**

- `galaxy_game/tools/check_craft_fit.rb` attempts to generate missing units/modules using `generate_unit` and `generate_module`. The current GameDataGenerator source exposes `generate_item` and `batch_generate`, not those methods. This is an apparent API mismatch in the tool.
- `galaxy_game/tools/check_craft_manifest.rb` contains a placeholder generation function rather than an established generator integration.
- `galaxy_game/tools/test-script.rb` directly exercises the generator.
- `galaxy_game/tools/test-script-dry-run.rb` supplies dry-run behavior for manual testing.
- `galaxy_game/lib/tasks/blueprint_dependencies.rake` exposes the dependency workflow as a manual Rake task.

**Classification:** Developer/test tools, placeholder code, or experimental scripts. Their existence does not establish ordinary gameplay reachability.

## 5. Provider and runtime coupling

### Verified

- GameDataGenerator directly initializes an Ollama client.
- BlueprintDependencyGenerator has separate direct Ollama construction/use in addition to GameDataGenerator.
- The geological migration script constructs the generator during migration-tool initialization.
- AIManager::Manager constructs GameDataGenerator unconditionally in its initializer.
- ComponentTransformer's AI enrichment is optional within the transform path and rescues errors, allowing its deterministic result to remain available.
- Some DecisionTree construction sites pass `nil` for the generator.

### Unresolved

- Whether AIManager::Manager is instantiated by a current production entry point.
- Whether any ordinary simulation path reaches LlmPlannerService.
- Whether all provider construction can be deferred until an explicitly requested generation operation.
- Whether other direct Ollama usages exist outside the inspected/search-visible call paths.
- Whether provider absence is handled consistently by every experimental caller.

### Implication

The source demonstrates architectural coupling risks, but not that every normal game run currently requires Ollama. A later provider-architecture study should trace concrete boot/simulation paths and test provider-unavailable behavior. It should not assume the remedy before that reachability work.

## 6. History and prior task dispositions

Selected historical evidence:

| Date / commit | Evidence | Interpretation |
|---|---|---|
| 2026-05-14, commit `ec3875599840aae5399ffd3e697ba470030dceb7` | Added a missing sample template fixture and adjusted spec paths/cleanup | Test-fixture repair, not proof of provider path correctness |
| 2026-05-15, commit `b17e... ` | Historical task/repo record reports the spec passing | Reported historical test result; exact current behavior not established |
| 2026-06-03 | Completed task recorded file-existence check passing without code changes | Keep completed; do not reopen from broad architecture concerns |
| 2026-06-14 | Older Ollama/spec review archived as obsolete/superseded | Historical disposition remains |
| 2026-07-18, commit `d10801c32c4c8e9b676bdae0bfaaadcac8feb245` | Changed JSON extraction to return parsed data | Relevant to current return-type/persistence mismatch |
| 2026-12-06 | RSpec failure inventory includes one GameDataGenerator example, without exact exception/backtrace | Exception-level triage remains necessary |

Historical task handling:

- The completed June and July generator bug records remain completed.
- The April Ollama dependency review remains archived/obsolete.
- The April JSON item generation record remains archived.
- The December 6 RSpec inventory explicitly says the single GameDataGenerator failure cannot be assigned a root cause without the exact exception and suggests checking test order/environment as a possibility, not a finding.

Do not reopen or move those historical records solely because the generator remains experimental or because this audit found a separate source-level type inconsistency.

## 7. Tests and failure evidence

**VERIFIED from tracked source:**
- The generator spec stubs generation with JSON text and checks that a valid JSON item is written/read.
- The spec does not exercise the complete response extraction-to-persistence path.
- The project session guidance lists this spec among confirmed flaky tests and says not to fix or touch it; the guidance directs agents to check the current project status before relying on that list.

**REPORTED in** `projects/galaxyGame/summaries/2026-12-06-RSPEC-FAILURE-INVENTORY-TRIAGE.md`:
- The December 6 full-suite inventory included one GameDataGenerator spec failure.
- The supplied inventory did not include individual exception messages, backtraces, or full log.
- The triage explicitly withheld root-cause attribution and said to inspect exact exception output before reopening completed work.

**UNRESOLVED:**
- The exact current exception and failed example description.
- Whether the December failure is the known flaky behavior, an order/environment issue, or another cause.
- Whether the current July extraction/persistence mismatch is exercised by any available targeted spec or production caller.

No test was run during this audit. Given the explicit project instruction that the generator spec is a confirmed flaky test that must not be touched, this audit does not recommend running or modifying it as a next step without owner clarification. A future verification plan should respect that rule and find a permitted deterministic test seam outside the protected spec if needed.

## 8. Consolidated classifications

| Component/path | Classification | Confidence |
|---|---|---|
| GameDataGenerator | Experimental core; current type-contract inconsistency in source | High for source observation; not runtime-reproduced |
| BlueprintDependencyGenerator | Experimental developer/Rake workflow | High for implementation/entry point; runtime reachability beyond manual task unverified |
| ComponentTransformer | Deterministic migration/transform with optional experimental AI enrichment | High |
| Top-level MaterialGeneratorService | Existing material loading/template merge; not the LLM generator | High |
| Generators::MaterialGeneratorService | Experimental generation/migration service | High |
| Geological material migration script | Offline/migration generator caller | High |
| AIManager::LlmPlannerService | Experimental/incomplete plan generation/application | High |
| AIManager::Manager | Provider-coupled initializer; production reachability unresolved | High for initializer; low for production reachability |
| DecisionTree → LLM planner | Conditional/indirect path; nil and reachability behavior needs tracing | Medium |
| check_craft_fit.rb | Developer tool with apparent generator API mismatch | High for method-name mismatch in tracked source |
| check_craft_manifest.rb | Placeholder | High |
| test scripts | Manual test support | High |
| Normal game boot/simulation requiring LLM | Not established | Unresolved |

## 9. Recommended follow-up research boundaries

These are proposed research areas, not created implementation tasks.

1. **Runtime reachability and provider coupling.** Trace concrete application boot, simulation, Manager, and DecisionTree entry points. Establish whether ordinary execution can instantiate or call a provider-dependent path. This should precede any provider-isolation implementation proposal.
2. **Generation lifecycle and data contract.** Map exact Ruby types through raw response, extraction, validation, return value, and persistence. Use a deterministic, non-live-provider reproduction strategy and respect the protected/flaky spec rule. This should precede contract changes.
3. **Caller and tool disposition.** Establish which migration scripts/tools are still useful and supported, identify obsolete or duplicated paths, and document API mismatches. Do not automatically preserve or delete experimental callers.
4. **Domain/use-case research.** Evaluate candidate domains separately, beginning with concrete evidence from existing material, blueprint, operational, and planning data. Do not assume all domains need LLM generation or one shared prompt.
5. **Test evidence recovery.** If the exact December exception log still exists locally, inspect only the relevant failed example and its backtrace. Do not run the full suite or modify the protected generator spec as part of this research.

### Dependencies

- Item 1 informs the optional-provider architecture study.
- Item 2 informs pipeline/contract/validation research.
- Items 3 and 4 inform the domain/use-case study and eventual caller integration/retirement decisions.
- No implementation should be derived from this report alone. The owner should review these findings and decide which later research drafts to proceed with.

## 10. Changes and non-changes

This audit changed no GalaxyGame application source, specs, templates, game data, or wiki pages. It did not change any historical task status, move tasks, run tests, invoke an LLM, or generate data.

The only artifact produced is this research report in the task-management repository.

## 11. Completion handoff

- **Report:** `projects/galaxyGame/summaries/2026-12-31-GAMEDATA-GENERATOR-CURRENT-STATE-AUDIT.md`
- **Application revision inspected:** `main` at `8f3ee8028249e55b5e61d9daf45f85275d043495`
- **Main source paths:** GameDataGenerator, its spec, BlueprintDependencyGenerator, ComponentTransformer, both material generator services, geological migration script, AI Manager planner/manager/decision tree, and developer/Rake tools listed above.
- **Key verified finding:** parsed-object extraction is inconsistent with current JSON-string parsing in persistence/caller code; existing spec does not cover that complete path.
- **Key unresolved boundary:** actual production reachability of provider-dependent AI Manager paths and exact December RSpec exception remain unestablished.
- **Historical handling:** completed/archived tasks remain unchanged.
- **Next step:** review this report, then select and authorize the next research draft(s). Drafts 02–04 remain research-only and are not automatically dispatched by this audit.
