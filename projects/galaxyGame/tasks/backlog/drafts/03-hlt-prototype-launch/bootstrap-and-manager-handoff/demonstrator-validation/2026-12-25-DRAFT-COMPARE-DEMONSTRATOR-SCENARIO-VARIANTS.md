# Compare Demonstrator Scenario Variants

**Status:** Draft — planning/review only  
**Priority:** After the baseline preparation and handoff path is stable  
**Objective:** Validate that the demonstrator setup can be prepared and inspected under more than one approved scenario/profile without conflating scenario differences with code-path differences.

## Scope

Identify two or more existing, owner-approved JSON profiles/manifests or supported starting-condition variants. Do not invent new mission profiles. Define a repeatable comparison procedure that:
- runs read-only preflight for each variant;
- prepares each in an isolated or explicitly reset scenario;
- captures the same readiness and persisted-state checkpoints;
- records asset/cargo availability, craft/payload fit status, settlement handoff state, and known limitations;
- distinguishes expected configuration differences from regressions.

If no second approved variant exists, stop after identifying what additional owner-approved data is needed; do not manufacture a variant merely to satisfy this task.

## Exclusions

- No simultaneous runs against shared mutable records unless isolation is proven.
- No comparison of unapproved hardware assumptions or hypothetical assets.
- No full Manager operations or economic cycle unless separately authorized and covered.
- No claim that two variants are equivalent when their manifests intentionally differ.

## Verification

- Prove scenario/run identity and isolation for each variant.
- Repeat each preparation/preflight and confirm stable results.
- Compare persisted state snapshots or structured reports using the same field set.
- Document expected differences and unexplained differences separately.

## Acceptance criteria

- At least two approved variants are compared, or the absence of a second valid variant is documented as a blocker.
- Same checkpoints and report schema are used for each run.
- No cross-run contamination or duplicate side effects.
- Comparison is reproducible and does not change the baseline mission definition.

## Stop conditions

Stop if no second approved profile exists, scenario reset/isolation is unsafe, or the current reports cannot be compared reliably.
