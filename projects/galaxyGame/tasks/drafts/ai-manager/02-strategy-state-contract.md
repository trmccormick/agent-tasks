---
status: draft
resume: false
priority: HIGH
type: bugfix / integration
system_domain: ai-manager / strategic-decision
mvp_alignment: Luna operational benchmark
last_updated: 2026-12-09
---

# Align the AI Manager decision-state contract

## Objective

Make the state supplied by `StateAnalyzer` match the inputs consumed by `StrategySelector` and `MissionScorer`, so strategic options are derived from real settlement/world state rather than test-only hashes or missing values.

The current source review found that `StateAnalyzer#analyze_state` returns inventory, unfilled buy orders, surface storage, power availability, and cost analysis. The selector also expects resource needs, scouting opportunities, expansion readiness, infrastructure needs, and capability values. Current selector specs stub those extra fields.

## Required work

1. Trace each field consumed by `StrategySelector`, `MissionScorer`, and the selected action handlers.
2. For each field, identify its authoritative model/service/data source and whether the calculation already exists elsewhere.
3. Define the smallest consistent state contract. Do not invent resource thresholds, readiness values, capability scores, or hardcoded resource lists to make the types line up.
4. Decide which metrics belong in `StateAnalyzer` and which should be delegated to existing domain services.
5. Make missing/unavailable data explicit and safe. A missing capability value must not cause an invalid numeric comparison or silently make an infeasible action viable.
6. Verify mission scoring and dependency sequencing against actual state. The current dependency update helper is a placeholder, and the fallback can select an option despite unmet constraints; determine the intended safe behavior before changing it.
7. Keep expansion and infrastructure execution separate from scoring. Their current selector handlers log and return success without invoking authoritative work; do not count that as completed execution.
8. Add tests using the real analyzer output and representative settlement fixtures, alongside focused tests for unavailable data and unmet prerequisites.

## Acceptance criteria

- [ ] Every selector/scorer input has a documented source and type.
- [ ] The real StateAnalyzer output satisfies the agreed selector contract.
- [ ] Missing or unavailable data is handled explicitly and safely.
- [ ] Decision tests do not rely exclusively on stubbing the analyzer with fabricated fields.
- [ ] Dependency and infeasibility behavior is truthful; no action is selected as executable when required inputs are missing.
- [ ] No duplicate acquisition, scouting, expansion, or construction logic is introduced.
- [ ] Wiki implementation status is updated from test/code evidence.

## Boundaries

- Do not add arbitrary scoring weights or operational thresholds without owner-approved rationale.
- Do not implement a general AI/LLM planner in this task.
- Do not implement expansion or construction effects here; create separate drafts if the current authoritative service path is missing.
- Do not change mission task schemas as a shortcut for the state-contract problem.

**Status:** Draft — not approved for dispatch.
