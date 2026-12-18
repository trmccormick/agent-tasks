# WVU ActiveFedora Fork — Planning Closeout (2026-12-17)

## Purpose and agreed scope
The ActiveFedora project owns fork-level upstream comparison and maintenance decisions for `wvulibraries/active_fedora`. Consuming applications own their own integration and regression checks.

The agreed objective is deliberately minimal: leave the known-working WVU setup unchanged through the Hydra retirement/migration period unless a material security or operational risk is identified. If upstream is a genuinely simple, compatible replacement with a concrete security benefit, record it as an option. Otherwise prefer no change or the smallest justified mitigation.

## Evidence already recorded
- WVU fork repository: `https://github.com/wvulibraries/active_fedora`; upstream: `https://github.com/samvera/active_fedora`.
- Project-creation snapshot (2026-12-16): WVU fork `main` at `3ce77e394d586de523c91af2c59a2aeb1fa2a6b3`; upstream `main` at `8ef178a82290f3885790a76745e484522dd4cc25`. These are dated observations and must be rechecked before work.
- Known-working historical WVU reference: `9b5352009407a6254b9e3db408d2c9554efeaf55`. A newer upstream version previously failed with the WVU setup; the exact failure is not yet reconstructed.
- The project task `tasks/backlog/drafts/2026-12-16-INVENTORY-AND-ASSESS-WVU-ACTIVEFEDORA-FORK.md` remains a draft pending independent review and human readiness approval.

## Boundaries
- No fork changes, dependency updates, branch operations, cherry-picks, backports, rebases, or application changes were made by this planning session.
- Do not broaden into exhaustive compatibility archaeology or a general security audit.
- Do not treat the historical SHA or dated branch heads as current without rechecking.
- If a material risk is found, describe the smallest proportionate mitigation and stop for a separate decision/task.
- Keep Rails 8, Fedora removal, and standalone Blacklight modernization separate from fork maintenance.

## Next actions
1. Review the existing draft task for scope and evidence discipline.
2. If approved and dispatched, perform the bounded vulnerability/security triage against the actual versions used by remaining consumers.
3. Consider upstream only if a low-effort, demonstrably compatible alternative is supported by evidence.
4. Keep the task in drafts until the human readiness gate is satisfied.

## Status
Planning only; no ActiveFedora fork or consuming-application code changes and no implementation authorization.
