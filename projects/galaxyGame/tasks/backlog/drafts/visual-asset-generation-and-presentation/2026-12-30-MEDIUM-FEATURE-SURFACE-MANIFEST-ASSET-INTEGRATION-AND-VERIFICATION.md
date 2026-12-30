---
title: "Surface manifest asset integration and verification"
priority: MEDIUM
status: draft
type: feature
system_domain: SURFACE_RENDERING
mvp_alignment: AI_MANAGER_LUNA_SETTLEMENT
created: 2026-12-30
---

# Surface Manifest Asset Integration and Verification

## Purpose

Complete the existing B3 surface-asset representation work by connecting the approved identity-keyed surface manifest to the Surface renderer, then verify the integration. This consolidates the original C5 implementation task and its dependent D3 verification task without losing their distinct acceptance criteria.

This is a deferred planning task. It is not authorized for dispatch or implementation until the owner selects the asset workstream.

## Current evidence and starting point

- The active GalaxyGame wiki defines a manifest-based surface representation contract keyed by unit identity.
- The reviewed SurfaceView implementation still loads a fixed 16-image legacy `/assets/unit_sprites/sprite_NN.png` set, leaves `KNOWN_ASSETS` empty, uses `sprite_index` from the unit grid, and defaults `showUnits` to false because the legacy sprites are placeholder-quality.
- No B3 `surface_manifest` consumption or RH-400 identity-to-sprite integration was found in the review.
- C5 has no completion evidence. D3 depends on C5 and therefore cannot be performed as a standalone verification task.
- Catalog renders/icons and surface sprites have separate representation contracts and consumers. Do not use catalog images as surface sprites.
- The original C5 and D3 task files remain under `tasks/review/deferred-cleanup/` as historical source records. Their old dispatch interfaces and absolute paths are obsolete and must not be reused.

Re-check the current wiki contract and source before implementation; the findings above are the starting evidence, not a substitute for current source verification.

## Scope

### Phase 1 — Integrate the approved surface manifest

1. Read the current active wiki page defining surface asset identity/manifest behavior and trace the current Surface renderer's asset loading and unit-grid data.
2. Confirm the exact manifest schema, identity key, path semantics, fallback behavior, and RH-400 surface representation from current authoritative sources.
3. Connect the renderer to the approved manifest contract, preserving unit identity as the lookup key.
4. Keep catalog render/icon paths and behavior unchanged.
5. Do not generalize beyond the approved contract or create a new global asset architecture as an incidental part of this task.

### Phase 2 — Verify the integration

After Phase 1 is implemented and its changes are available:

1. Verify the RH-400 surface representation resolves through the approved identity/manifest path.
2. Verify transparency, orientation, dimensions/format expectations, and actual renderer consumption.
3. Verify missing or unknown manifest entries follow the documented fallback behavior.
4. Verify catalog renders/icons remain separate and unaffected.
5. Determine whether the implementation supports other manifest entries through the same contract or is still RH-400-specific; report the evidence.
6. Run focused tests and report exact commands and results. Do not claim runtime rendering was verified from static inspection alone.

## Acceptance criteria

- Surface renderer consumes the approved identity-keyed manifest.
- RH-400 surface representation is discoverable through its authoritative identity.
- Renderer consumes the intended surface sprite correctly, including transparency and orientation.
- Unknown/missing entries follow the documented fallback behavior.
- Catalog image paths and representations remain separate and unaffected.
- Focused verification results and any remaining gaps are recorded.

## Guardrails

- Do not enable, re-crop, or replace the legacy placeholder sprite set as a workaround.
- Do not substitute catalog renders or blueprint images for surface sprites.
- Do not modify generated assets during verification.
- Do not infer asset identity from filenames or naming similarity when the manifest/authoritative data does not establish it.
- Stop and report if the current wiki contract is incomplete or conflicts with source; do not invent a new contract.
- Keep the work deferred behind current Rake execution and JSON/data-contract priorities.
- No implementation, dispatch, or asset generation is authorized by this draft's creation.

## Dependencies and sequence

- **Prerequisite:** approved B3 surface representation/manifest contract and authoritative RH-400 surface asset identity/path.
- **Phase order:** Phase 1 integration must complete before Phase 2 verification.
- **Related historical records:** C5 — Implement Surface Asset Integration; D3 — Verify Surface Asset Integration, both retained in `tasks/review/deferred-cleanup/`.
- **Related workstream:** Visual Asset Generation and Presentation README.

## Completion evidence

When authorized and completed, record:
- exact source files changed;
- manifest identity and resolved asset path;
- fallback behavior;
- focused test commands and exact pass/fail counts;
- rendering evidence for transparency/orientation/consumption;
- catalog-isolation result;
- any follow-up task required.

