# ActiveFedora Fork — Planning Closeout — 2026-12-16

## Purpose and scope
Recorded the owner's decision to keep ActiveFedora fork assessment low priority while the legacy Hydra applications are being retired and ACDA moves away from ActiveFedora.

## Decision
The question is conditional, not a predetermined move to upstream:
1. Check for material known vulnerabilities or security-relevant fixes missing from the WVU version actually consumed.
2. Consider upstream `main` only if it is a straightforward, compatible replacement with a concrete security benefit.
3. Otherwise retain the known-working WVU setup through retirement unless a material risk requires a targeted mitigation.

Known-working historical WVU baseline recorded in `status.md`: `9b5352009407a6254b9e3db408d2c9554efeaf55`. The fork's observed 2026-12-16 main head and upstream main head are snapshots, not proof of current consumer resolution.

## Boundaries
No broad modernization, exhaustive compatibility reconstruction, routine dependency refresh, proactive backporting, fork edits, or application dependency changes. Recheck only relevant current refs and consumer lockfiles when the task is eventually undertaken.

## Next action
Keep deferred. Reassess only if a material security/operational concern arises or the remaining ActiveFedora consumer set changes. Coordinate with the cross-Hydra inventory; do not duplicate that work.

## Changes and commits
Project scaffold and task scope were committed in agent-tasks on 2026-12-16 (see project history; initial scaffold commit `cfc33c544dce`). No ActiveFedora application or fork repository was changed in this planning session.
