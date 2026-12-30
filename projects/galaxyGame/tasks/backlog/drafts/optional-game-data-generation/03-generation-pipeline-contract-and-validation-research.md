---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: MEDIUM
type: research
system_domain: GAME_DATA_GENERATION
mvp_alignment: Future optional data-preparation capability
local_worker_safe: true
last_updated: 2026-12-30
---

# Research the game-data generation pipeline and contract

**Status:** Draft — architecture research only; not approved for implementation.

## Objective

Determine what a reliable generation pipeline would need to accept, produce, validate, and persist, based on actual GalaxyGame data and consumer expectations. Investigate the current experimental path without assuming it should be preserved unchanged.

The result should clarify boundaries between provider output, parsed structured data, validated game records, and persisted data. Do not design a generic contract that ignores domain-specific requirements.

## Required investigation

1. Inspect the current generator, templates, relevant data schemas/conventions, consumers, and tests. Use findings from the current-state audit and domain research where available.
2. Trace and document the real types and representations at each stage: caller input, generation context, template/prompt, raw provider response, extracted JSON, parsed object, validated record, and persisted file or data-store representation.
3. Verify response handling, malformed/partial output behavior, retries, batch behavior, error reporting, and file/path handling. Identify concrete failure modes and test gaps without changing code.
4. Determine what validation is required at different layers:
   - JSON syntax and expected top-level shape.
   - Domain-specific required fields, types, units, and allowed values.
   - References to existing materials, equipment, technologies, processes, and other records.
   - Compatibility, dependency integrity, uniqueness, and duplicate/conflicting records.
   - Consumer compatibility and safe persistence/rollback behavior.
5. Identify which checks can be deterministic and must be deterministic, and which aspects (if any) require semantic review or model assistance.
6. Investigate reproducibility and provenance needs, including template/version, source context, provider/model metadata when available, generation inputs, and the ability to regenerate or compare output. Do not assume a particular metadata format.
7. Compare a single generic generation contract with domain-specific adapters or staged validation. Recommend the smallest practical boundary supported by the evidence.
8. Define what a downstream consumer should receive: only validated, persisted records in the ordinary data format, never a live provider dependency.

## Scope and exclusions

- Read-only research and design recommendation.
- Do not implement validators, schemas, adapters, persistence changes, or tests.
- Do not generate or modify game data.
- Do not call a live LLM or require provider availability.
- Do not assume a fixed serialization format beyond what current consumers demonstrably require.
- Do not mandate a review/approval workflow without evidence or owner direction.

## Required report

Save findings under `projects/galaxyGame/summaries/` with a dated filename identifying generation pipeline and contract research.

Include:
- Stage-by-stage current behavior and data types.
- Concrete examples of response, parsing, validation, and persistence behavior from source/tests.
- Domain-specific versus shared contract requirements.
- Deterministic validation opportunities and unresolved semantic checks.
- Error, retry, batch, provenance, and reproducibility considerations.
- Recommended architecture boundaries and explicit alternatives.
- VERIFIED, REPORTED, and UNRESOLVED classifications.

## Acceptance criteria

- [ ] The actual current data flow is traced using source and tests.
- [ ] Provider text, parsed objects, validated records, and persisted data are not conflated.
- [ ] Required validation is grounded in current schemas, data, and consumers.
- [ ] Deterministic checks and provider-dependent judgments are separated.
- [ ] Recommendations include alternatives and do not presume implementation.
- [ ] No code, test, template, or game-data changes are made.

## Dependencies and coordination

Build on the current-state audit. Use the domain/use-case research to test whether proposed shared pipeline concepts fit real candidate domains. Coordinate with provider-architecture research on the provider boundary; do not duplicate its runtime-optional investigation.

## Completion handoff

Provide the report path, verified pipeline findings, proposed contract boundaries, major risks, and unresolved decisions. Stop for independent review and owner direction.
