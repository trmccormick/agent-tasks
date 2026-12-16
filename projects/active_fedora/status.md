# ActiveFedora Fork — Project Status

**Last updated:** 2026-12-16  
**Project:** `active_fedora`  
**Project repository:** `trmccormick/agent-tasks`  
**Project state:** Low-priority, deferred security/maintenance assessment  
**Current phase:** Deferred — retain for opportunistic research; no near-term scheduling

> This is the current-state snapshot. Put detailed session narrative and evidence in dated summaries or handoffs; keep this file concise and update it when task state or the next action changes.

## Purpose and scope

Determine whether the existing WVU ActiveFedora fork and the version currently in use can reasonably remain in service for the limited period before the remaining Hydra Head applications are retired and ACDA completes its move away from ActiveFedora.

The primary question is security and operational risk: **is there any known or discoverable reason WVU should not continue using its existing fork for now?** This is not primarily an effort to adopt upstream or modernize the consuming applications.

## Verified repository snapshot (2026-12-16)

- WVU fork: https://github.com/wvulibraries/active_fedora
- Upstream: https://github.com/samvera/active_fedora
- GitHub identifies the WVU repository as a fork of `samvera/active_fedora`.
- WVU fork default branch: `main`.
- WVU fork `main` head observed: `3ce77e394d586de523c91af2c59a2aeb1fa2a6b3` (merge of upstream PR #1510; commit dated 2025-12-04).
- Upstream `main` head observed: `8ef178a82290f3885790a76745e484522dd4cc25` (commit dated 2026-10-26).

This is a dated repository snapshot, not proof of what each application currently resolves or deploys. Recheck all refs and application lockfiles when the task is eventually undertaken.

## Confirmed background

WVU deliberately retained the known-working ActiveFedora baseline at commit `9b5352009407a6254b9e3db408d2c9554efeaf55` because a newer upstream version did not work with the WVU setup. The specific incompatibility is not currently recalled.

Treat this as established operational history. Do not casually change the known-working version while investigating. The exact deployed/resolved commit in each consumer must still be verified from its Gemfile, lockfile, build, and deployment evidence.

## Agreed direction and priority

The immediate objective is a bounded, security-minded risk assessment of continued use of the existing WVU fork until its consumers are retired or migrated away from ActiveFedora.

The investigation should determine whether there are known vulnerabilities, security-relevant upstream fixes missing from the fork, unsafe or unsupported dependency/runtime conditions, or other material issues that make continued use inadvisable. Compare upstream `main` and relevant releases to identify security-relevant differences and determine whether the fork is missing necessary fixes.

Do not make upstream adoption, full compatibility reconstruction, or fork synchronization the primary goal. Reconstruct the old compatibility failure only as needed to assess a concrete security fix or a safe mitigation. If no material reason to stop using the fork is found, document the evidence, limitations, and conditions for continued use.

**Priority: Low / deferred.** WVU is retiring its Hydra Head applications, and ACDA is removing ActiveFedora as part of its modernization. Do not let this work displace active retirement, migration, or higher-priority maintenance. Retain it for research when capacity permits, and reassess the remaining consumer set and expected lifetime when picked up.

## Application relationship

The relevant legacy cohort consists of applications whose current main/default branch remains on Rails 7 and uses Fedora and ActiveFedora. When an application's main/default branch has moved to Rails 8, removed Fedora and ActiveFedora, and become a standalone Blacklight application, reassess whether it remains in scope.

The applications share substantial dependency overlap but are not identical. ACDA has distinct dependency and integration history, including Bulkrax. Verify each application's actual default-branch dependency state independently; do not treat an intended modernization branch as proof that the default branch has already transitioned.

## Expected assessment areas

- Exact ActiveFedora commit/version resolved and deployed by each remaining consumer.
- Published CVEs, GitHub Security Advisories, dependency alerts, and other credible vulnerability reports affecting ActiveFedora and relevant versions.
- Security-relevant changes in upstream since the known-working baseline and whether equivalent fixes exist in the WVU fork.
- Direct and transitive dependency risks, supported Ruby/Rails versions, and relevant runtime constraints.
- Security-sensitive code paths and configuration actually exercised by the WVU applications, where a bounded review is practical.
- Whether a known issue is exploitable in the actual WVU deployment context, mitigated by configuration, or not applicable; distinguish evidence from speculation.
- Practical options if a material issue exists: configuration mitigation, a narrowly scoped patch/backport, a temporary dependency adjustment, or an accelerated retirement decision.
- Remaining consumer inventory and realistic exposure window.

## Current unknowns

- Which exact ActiveFedora commit each application currently resolves and deploys.
- Whether any known vulnerability or security-relevant upstream fix affects the fork's actual code and dependency versions.
- Whether the fork is missing material security fixes added upstream after the known-working baseline.
- The remaining applications' actual exposure, configuration, and retirement timelines.
- The exact reason the newer upstream version originally failed; investigate only to the extent needed to validate a relevant fix or safe mitigation.

## Initial task

Draft task: `tasks/backlog/drafts/2026-12-16-INVENTORY-AND-ASSESS-WVU-ACTIVEFEDORA-FORK.md`

The draft is low priority and deferred. It should be updated to focus on the security and continued-use assessment described above, rather than treating upstream adoption or full fork synchronization as the central outcome.

## Recent decisions

- **2026-12-16:** Establish a dedicated `active_fedora` project in `agent-tasks`.
- **2026-12-16:** Keep fork-level assessment here; consuming-application integration and validation remain with the application / WVU Hydra Head maintenance work.
- **2026-12-16:** The known-working WVU baseline is commit `9b5352009407a6254b9e3db408d2c9554efeaf55`; it was deliberately retained because newer upstream did not work with the WVU setup.
- **2026-12-16:** Defer the work as low priority because the Hydra Head applications are being retired and ACDA is removing ActiveFedora.
- **2026-12-16:** Clarify the task's primary question: whether there is a security-minded reason WVU cannot continue using its existing fork in the interim. Upstream comparison is supporting evidence for this risk assessment, not an assumed migration objective.
