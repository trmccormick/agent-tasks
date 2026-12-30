---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: MEDIUM
type: research
system_domain: GAME_DATA_GENERATION
mvp_alignment: Game remains runnable and testable without an LLM
local_worker_safe: true
last_updated: 2026-12-30
---

# Research optional provider and runtime architecture

**Status:** Draft — architecture research only; not approved for implementation.

## Objective

Determine how optional game-data generation could use an LLM or other provider when available without making any provider, model runtime, network service, or specialized hardware a prerequisite for normal GalaxyGame operation or testing.

The game must remain runnable and testable on systems that cannot run an LLM. Prepared and validated generated records should be consumable as ordinary game data without contacting a provider.

## Required investigation

1. Trace all provider/client construction and invocation paths, including indirect initialization during game, AI Manager, service, task, and test setup.
2. Establish which paths are reachable during ordinary game boot, simulation, data loading, and test execution. Distinguish optional tooling/preparation workflows from core runtime behavior.
3. Inspect current provider assumptions, including direct Ollama construction, default host/model configuration, availability checks, error behavior, and any duplicated provider integrations.
4. Compare viable boundaries for provider access, such as explicit opt-in tooling, injectable provider interfaces, adapters, command-line preparation jobs, or other patterns supported by the current architecture. Treat these as alternatives to evaluate, not prescribed solutions.
5. Determine expected behavior when no provider is configured, the provider is unavailable, a request fails, or the model produces unusable output. Ordinary game paths should not fail merely because generation is unavailable.
6. Investigate how ordinary tests can cover provider-independent behavior using deterministic fixtures, fakes, or stubs, and how any live-provider integration checks can remain explicitly opt-in.
7. Consider whether non-LLM deterministic generation or transformation is more appropriate for some candidate domains. Do not define the whole capability as synonymous with LLM access.
8. Identify configuration, dependency, startup, deployment, and resource implications. Do not assume every test or development machine has Ollama, a local model, network access, or sufficient compute.

## Scope and exclusions

- Read-only architecture research.
- Do not install, start, or call Ollama or another provider.
- Do not change dependency manifests, configuration, initialization paths, code, tests, or deployment scripts.
- Do not select a provider/model or mandate a specific interface.
- Do not move generation into live gameplay.
- Do not make generated data a prerequisite for loading or running existing game content.

## Required report

Save findings under `projects/galaxyGame/summaries/` with a dated filename identifying optional provider/runtime architecture research.

Include:
- Provider construction and call-site map.
- Verified runtime reachability for boot, simulation, data preparation, and tests.
- Current coupling and failure behavior.
- Comparison of provider-boundary options and deterministic alternatives.
- Proposed optionality guarantees and how to verify them.
- Test strategy separating ordinary deterministic tests from opt-in provider integration tests.
- Deployment/resource implications and unresolved decisions.
- VERIFIED, REPORTED, and UNRESOLVED classifications.

## Acceptance criteria

- [ ] Provider construction and invocation paths are traced from actual callers.
- [ ] Ordinary runtime/test paths are distinguished from opt-in preparation paths.
- [ ] The no-provider/unavailable-provider behavior is evaluated concretely.
- [ ] Alternatives are compared without prematurely selecting one.
- [ ] No provider is contacted and no implementation or configuration is changed.
- [ ] Recommendations preserve the owner-confirmed optionality boundary.

## Dependencies and coordination

Build on the current-state audit. Coordinate with the pipeline/contract research for the interface between provider output and validated records. Provider optionality is a hard design boundary, but this research does not authorize implementation.

## Completion handoff

Provide the report path, provider/call-site map, runtime reachability findings, recommended options, and unresolved decisions. Stop for review and owner direction.
