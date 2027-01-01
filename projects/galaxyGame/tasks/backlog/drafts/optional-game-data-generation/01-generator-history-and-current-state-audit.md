---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: MEDIUM
type: research
system_domain: GAME_DATA_GENERATION
mvp_alignment: Future data-preparation capability; not a gameplay prerequisite
local_worker_safe: true
last_updated: 2027-01-01
---

# Audit GameDataGenerator history and current state

**Status:** Draft — the read-only research report is complete and available; this task remains in drafts awaiting independent review. Not approved for promotion or dispatch.

## Objective

Independently review the completed current-state audit of GameDataGenerator and related generation paths, using the completed potential-domain report as related evidence. Assess whether the report accurately reconstructs intent, history, callers, tests, provider coupling, response parsing, persistence, and current limitations. Establish whether the evidence is sufficient to guide the next research decisions without treating the experimental implementation as an approved architecture.

## Required review of the completed report

1. Read the report at `projects/galaxyGame/summaries/2026-12-31-GAMEDATA-GENERATOR-CURRENT-STATE-AUDIT.md` in full, together with the completed [potential game-data generation domains report](../../../../summaries/2026-12-31-POTENTIAL-GAME-DATA-GENERATION-DOMAINS.md), the active optional-generation wiki page, and relevant blueprint/technology-progression guidance. Treat the second report as context and assess whether its proposed domains follow from the audited current capabilities.
2. Assess whether the report separates owner intent, historical proposals, current source facts, reported history, and unresolved runtime questions.
3. Check that the caller inventory and classifications are sufficiently supported. In particular, distinguish the top-level `MaterialGeneratorService` from `Generators::MaterialGeneratorService`, and distinguish Manager construction from verified production runtime reachability.
4. Assess the response lifecycle finding: `extract_json` may return a parsed Ruby object while persistence expects JSON text. Confirm that the report labels this as a source-level defect candidate rather than a runtime-reproduced failure.
5. Assess the provider optionality concern. Do not conclude that normal gameplay requires Ollama without a verified production call path.
6. Check historical task dispositions. Completed/archived bug records must remain historical; do not reopen or move them merely because the generator remains experimental.
7. Identify only concrete evidence gaps or narrowly scoped follow-up research. Do not repeat the full audit, select a replacement architecture, or turn every observed issue into a task.
8. Recommend whether Drafts 02–04 should proceed as written, be revised, be consolidated, or wait for owner direction. The reviewer may recommend; the owner decides.

## Completed research evidence

- Report: [GameDataGenerator current-state audit](../../../../summaries/2026-12-31-GAMEDATA-GENERATOR-CURRENT-STATE-AUDIT.md)
- Related report: [Potential game-data generation domains](../../../../summaries/2026-12-31-POTENTIAL-GAME-DATA-GENERATION-DOMAINS.md)
- Primary source revision: GalaxyGame `main` at `8f3ee8028249e55b5e61d9daf45f85275d043495`.
- Follow-up current-source cross-check: GalaxyGame `develop` at `a1e08b5ffc19f270f052de455bfda414f32fd306`.
- **2027-01-01 current-source cross-check:** GalaxyGame `develop` at `84fe0c82628d963430d810aa1b077e792cdc25dd`. The current generator still has the parsed-object/JSON-text boundary inconsistency; `AIManager::Manager` constructs the generator and passes it into `LlmPlannerService` for initial construction, but current tracked-source search found no production Manager constructor or tick caller. The top-level and `Generators::MaterialGeneratorService` classes remain distinct. The existing generator spec stubs a JSON string and does not exercise the real extraction-to-persistence path. No runtime/provider/test execution was performed.
- The audit used GitHub source/history inspection only. It did not inspect local ignored runtime JSON/templates, run RSpec, invoke Ollama, or modify source, tests, data, wiki, or task lifecycle state.
- The source-level response-type mismatch is not runtime-reproduced. The Manager production call path is not established.

## Scope and exclusions

- Read-only review of the completed report and its cited source evidence.
- Do not rerun the full audit unless the review identifies a specific, material evidence gap.
- Do not change source, tests, templates, game data, wiki pages, or task statuses.
- Do not run a live LLM, RSpec, Rake, or any database operation.
- Do not generate game data or new blueprints.
- Do not create speculative bug-fix tasks or select a replacement architecture.
- Do not treat older planning documents as current requirements.

## Required review outcome

Provide a normal independent draft-review disposition (GO / REVISE / STOP) for this task and the completed report. The review must identify:
- any factual correction with exact source path/revision;
- any material evidence gap or unsupported conclusion;
- whether the caller/runtime classifications are appropriately cautious;
- whether the response-type mismatch and provider-coupling findings are correctly labeled;
- recommended changes to Drafts 02–04 and the dependency sequence.

Do not create a second audit report merely to restate the completed report. If a concise review note is required by the review process, keep it separate from the completed audit.

## Acceptance criteria

- [ ] The completed December 31 audit report is reviewed in full.
- [ ] The report's source evidence, classifications, historical task dispositions, and limitations are assessed.
- [ ] The two MaterialGeneratorService classes remain distinct.
- [ ] Manager construction is not conflated with verified production runtime reachability.
- [ ] The response-type mismatch remains labeled as a source-level candidate unless independently reproduced.
- [ ] Recommendations for Drafts 02–04 are evidence-based and do not presume an owner decision.
- [ ] No live provider, data generation, test execution, or implementation change occurs.

## Dependencies and coordination

This is the first review task in the optional game-data-generation workstream. Its review should determine which of the domain/use-case, pipeline/contract, and provider-architecture drafts remain useful and how they should be sequenced. Do not start implementation from the report or review disposition alone.

## Completion handoff

Provide the report path, source revision, paths/callers audited, key verified and unresolved findings, and recommended next research boundaries. Stop for review and owner direction.
