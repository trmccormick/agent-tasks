# ActiveFedora Fork — Project Status

**Last updated:** 2026-12-17 — see `handoffs/chatgpt-free-web/2026-12-17-PLANNING-CLOSEOUT.md`; low-priority minimal triage remains deferred.  
**Project:** `active_fedora`  
**Project repository:** `trmccormick/agent-tasks`  
**Project state:** Low-priority, deferred security/maintenance triage  
**Current phase:** Deferred — no near-term scheduling

> Keep this file concise. Record detailed evidence and any eventual decision in the task report or a dated handoff.

## Purpose

Determine whether WVU can safely leave its existing ActiveFedora setup alone for the short remaining period before the legacy Hydra Head applications are retired and ACDA completes its move away from ActiveFedora.

**Default desired outcome: leave the known-working setup unchanged through retirement unless a material security or operational risk is identified.**

This is deliberately a minimal-effort triage, not an ActiveFedora modernization or fork-maintenance project.

## Known baseline and repository snapshot

- WVU fork: https://github.com/wvulibraries/active_fedora
- Upstream: https://github.com/samvera/active_fedora
- Known-working WVU baseline deliberately retained: `9b5352009407a6254b9e3db408d2c9554efeaf55`.
- The user retained this baseline because a newer upstream ActiveFedora version did not work with the WVU setup. The precise failure is not currently recalled.
- On 2026-12-16, WVU fork `main` was observed at `3ce77e394d586de523c91af2c59a2aeb1fa2a6b3`; upstream `main` at `8ef178a82290f3885790a76745e484522dd4cc25`.

The observed branch heads are dated snapshots, not proof of what applications currently resolve or deploy. Recheck only the relevant current refs and consumer lockfile/version evidence when the task is undertaken. Preserve the known-working baseline during assessment.

## Agreed approach

1. Make a quick, evidence-based check for significant known vulnerabilities or security-relevant fixes missing from the WVU version actually in use.
2. Check only enough of the remaining consumers' dependency state and exposure to decide whether a finding materially affects WVU.
3. Consider upstream `main` only as a possible simple alternative: determine whether it appears to be a straightforward drop-in and test that only if the check can be bounded. The original compatibility failure need not be exhaustively reconstructed.
4. If there is no material risk, recommend leaving the existing setup untouched until retirement.
5. If upstream is a genuinely simple, compatible replacement and offers a concrete security benefit, record that as an option. Do not make switching to upstream the goal.
6. If a material risk exists and upstream is not a simple fix, identify the smallest proportionate mitigation and stop for a separate decision/task.

The acceptable outcomes are: **leave it alone**, **simple upstream switch if demonstrably low-effort and beneficial**, or **a specifically justified targeted mitigation**.

## Explicit limits

Do not undertake broad refactoring, routine dependency refreshes, exhaustive historical compatibility reconstruction, full fork synchronization, proactive cherry-picking/backporting, or a general application security audit. Do not change application dependencies, the fork, branches, or deployments as part of the assessment. Any implementation requires a separate explicit approval.

**Priority: Low / deferred.** The consuming applications are being retired or migrated away from ActiveFedora. Do not displace active retirement, migration, or higher-priority maintenance.

## Scope trigger

Reassess the remaining consumer set when the task is picked up. The relevant cohort is only applications whose current main/default branch still uses ActiveFedora. Remove applications from scope once their main/default branch has completed the transition away from ActiveFedora; do not infer completion from an unmerged modernization branch.

## Initial task

`tasks/backlog/drafts/2026-12-16-INVENTORY-AND-ASSESS-WVU-ACTIVEFEDORA-FORK.md`

Keep the task in drafts through independent review and the human readiness gate. Do not promote it without explicit user approval.

## Recent decisions

- **2026-12-16:** Establish a dedicated `active_fedora` project in `agent-tasks`.
- **2026-12-16:** The known-working WVU baseline is `9b5352009407a6254b9e3db408d2c9554efeaf55`; it was deliberately retained because a newer upstream version did not work with the WVU setup.
- **2026-12-16:** Defer the work as low priority because the Hydra Head applications are being retired and ACDA is removing ActiveFedora.
- **2026-12-16:** Set the default objective: leave the known-working setup unchanged through retirement unless a material security or operational risk is identified. Upstream is only a possible simple alternative, not the target.
- **2026-12-16:** Explicitly limit the work to minimal triage; no broad refactoring, dependency refresh, exhaustive compatibility reconstruction, proactive backporting, or implementation.
