# ActiveFedora Fork — Project Status

**Last updated:** 2026-12-16  
**Project:** `active_fedora`  
**Project repository:** `trmccormick/agent-tasks`  
**Project state:** Newly established; low-priority investigation retained for future capacity  
**Current phase:** Deferred — retain the investigation for opportunistic research; no near-term scheduling

> This is the current-state snapshot. Put detailed session narrative and evidence in dated summaries or handoffs; keep this file concise and update it when task state or the next action changes.

## Purpose and scope

Maintain and evaluate the WVU Libraries ActiveFedora fork for applications that still use the Rails 7 / Fedora / ActiveFedora architecture. Determine whether WVU can use upstream ActiveFedora, selectively synchronize useful upstream changes, or must continue maintaining WVU-specific compatibility changes.

This is a fork-maintenance project, not a general application modernization project. Consuming applications retain responsibility for their own integration and regression validation.

## Verified repository snapshot (2026-12-16)

- WVU fork: https://github.com/wvulibraries/active_fedora
- Upstream: https://github.com/samvera/active_fedora
- GitHub identifies the WVU repository as a fork of `samvera/active_fedora`.
- WVU fork default branch: `main`.
- WVU fork `main` head observed: `3ce77e394d586de523c91af2c59a2aeb1fa2a6b3` (merge of upstream PR #1510; commit dated 2025-12-04).
- Upstream `main` head observed: `8ef178a82290f3885790a76745e484522dd4cc25` (commit dated 2026-10-26).

This snapshot indicates that an upstream comparison is warranted, but it is not a substitute for a full fork-point/divergence analysis. Re-fetch both branch heads before using these SHAs in execution planning.

Historical reference previously recorded for the WVU fork: `9b5352009407a6254b9e3db408d2c9554efeaf55`. Its relationship to the current fork history remains to be established.

## Current understanding

The fork exists for a practical compatibility reason: you deliberately kept the WVU setup on the known-working commit `9b5352009407a6254b9e3db408d2c9554efeaf55` because testing a newer upstream ActiveFedora version did not work with the setup. The specific incompatibility is not currently recalled and still needs to be reconstructed by comparing that known-working baseline with upstream `main` and testing against the relevant WVU environment. Treat the pinned commit as a confirmed known-working baseline, not merely an unverified historical lead.

## Agreed maintenance direction

Treat the fork as a maintained compatibility fork, not as either:
- an automatically obsolete copy that must be replaced by upstream; or
- a permanently frozen fork that cannot benefit from upstream development.

Possible outcomes:

1. **Adopt upstream:** Current upstream `main` or a suitable release works with the relevant WVU applications after controlled validation.
2. **Selective synchronization:** Full adoption is not viable, but specific upstream fixes or improvements can be cherry-picked or backported.
3. **Continue fork maintenance:** Required WVU-specific changes remain incompatible with upstream, so the fork continues with documented divergence and targeted maintenance.
4. **Mixed strategy:** Different consuming applications require different compatibility work or validation, while the fork maintains a common supported baseline.

No outcome has been selected.

## Initial task

Draft task: `tasks/backlog/drafts/2026-12-16-INVENTORY-AND-ASSESS-WVU-ACTIVEFEDORA-FORK.md`

The task is investigation-first and low priority. WVU is retiring its Hydra Head applications, and ACDA is also moving away from ActiveFedora, so there is no reason to prioritize this ahead of active retirement/migration work. Keep the investigation in the draft backlog and undertake it when time is available, especially if it can inform remaining legacy maintenance or preserve useful upstream fixes. It does not authorize code changes, a rebase, cherry-picks, backports, release, or application dependency changes.

## Application relationship

The planned WVU Hydra Head maintenance work should record each application's actual ActiveFedora usage, dependency/runtime baseline, and compatibility constraints. Applications may share many gems without being identical.

The relevant legacy maintenance cohort is defined by the application's current main/default branch remaining on Rails 7 and using Fedora and ActiveFedora. Once an application's main/default branch has moved to Rails 8, removed Fedora and ActiveFedora, and become a standalone Blacklight application, reassess whether it remains in this cohort.

ACDA requires particular care: its application-specific history and Bulkrax integration make it different from the other Hydra Heads. Verify its current default-branch dependency state and distinguish that from any modernization branch intended to remove ActiveFedora. Do not assume either branch state without inspection.

## Current unknowns / blockers

- Exact original upstream compatibility failure and a reproducible test case.
- Complete fork-only commit/change inventory and actual fork point.
- Which fork changes remain essential, are obsolete, or have been superseded upstream.
- Current list of consuming applications and their verified dependency/runtime states.
- Whether current upstream `main` or a relevant release works with each consumer.
- Which upstream fixes are useful and safely backportable if full upstream adoption fails.

## Priority and next action

**Priority: Low / deferred.** WVU is retiring its Hydra Head applications, and ACDA is removing ActiveFedora as part of its modernization. The fork assessment remains worth doing, but it should not displace active retirement, migration, or higher-priority maintenance work. Keep the draft available for research when capacity permits. When scheduled, review the draft through the established workflow, then—only after explicit approval—perform the bounded, read-only history and compatibility assessment.

## Recent decisions

- **2026-12-16:** Establish a dedicated `active_fedora` project in `agent-tasks`.
- **2026-12-16:** Keep fork-level upstream comparison and synchronization decisions here; consuming-application integration and validation remain with the application / WVU Hydra Head maintenance work.
- **2026-12-16:** The known-working WVU baseline is commit `9b5352009407a6254b9e3db408d2c9554efeaf55`; the specific reason newer upstream did not work is not recalled and must be established by review/testing against upstream `main`.
- **2026-12-16:** Mark the fork assessment low priority and defer it until capacity is available because WVU is retiring its Hydra Head applications and ACDA is removing ActiveFedora.
- **2026-12-16:** If full upstream adoption is not viable, evaluate useful upstream changes for selective cherry-picking or backporting, without applying them in this investigation.
- **2026-12-16:** Do not assume all consuming applications are identical or that an intended architecture migration has already removed ActiveFedora from an application's default branch.
