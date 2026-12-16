---
status: draft
priority: LOW
type: security-and-dependency-risk-triage
system_domain: ACTIVEFEDORA_FORK_MAINTENANCE
---

# Draft Task: Minimal Triage of Continued WVU ActiveFedora Use

**Project:** `active_fedora`  
**Created:** 2026-12-16  
**Status:** Draft — low priority and deferred; not approved for dispatch or implementation.

## Objective

Answer one practical question:

**Is there a material security or operational reason WVU should not leave its existing, known-working ActiveFedora setup alone until the remaining consumers are retired or migrated away from ActiveFedora?**

The default desired outcome is to keep the existing setup unchanged. This task is intentionally small because WVU is retiring the legacy setup; it is not worthwhile to undertake substantial ActiveFedora maintenance absent a concrete risk.

Upstream `samvera/active_fedora` `main` is worth considering only as a possible straightforward alternative or as evidence of a material security fix missing from the WVU fork. Switching to upstream is not the objective.

## Known history and starting references

- WVU fork: `https://github.com/wvulibraries/active_fedora`
- Upstream: `https://github.com/samvera/active_fedora`
- Known-working WVU baseline deliberately retained: `9b5352009407a6254b9e3db408d2c9554efeaf55`.
- The user retained this commit because a newer upstream ActiveFedora version did not work with the WVU setup. The exact failure is not currently recalled; do not assume the pin was incidental.
- Snapshot observed 2026-12-16: WVU fork `main` at `3ce77e394d586de523c91af2c59a2aeb1fa2a6b3`; upstream `main` at `8ef178a82290f3885790a76745e484522dd4cc25`.

Recheck current refs when the task is eventually undertaken. The snapshot does not establish which commit each application resolves or deploys. Preserve the known-working baseline during assessment.

## Minimal investigation

1. **Confirm what is still in use.** Identify only the applications whose current main/default branch still depends on ActiveFedora. Check their lockfiles or equivalent evidence to establish the actual resolved version/commit where practical. Do not conduct a broad application inventory or audit.

2. **Check for material known risk.** Check credible, current vulnerability/advisory sources for the actual ActiveFedora version and its directly relevant dependencies. Look for security-relevant upstream fixes that are absent from the WVU version. Follow a finding far enough to determine whether it plausibly affects the remaining WVU use; do not perform exhaustive dependency or code review.

3. **Make a bounded upstream comparison.** Determine whether current upstream `main` appears to be a straightforward replacement for the known-working WVU baseline and whether it contains a concrete security benefit. Only attempt a limited compatibility check if it can be done safely without application changes or substantial investigation. If compatibility is not quickly established, stop; do not reconstruct every historical failure.

4. **Recommend the least work justified by the evidence.** Choose one outcome:
   - **Leave it alone until retirement** if no material applicable risk is found.
   - **Consider a simple upstream switch** only if it is demonstrably a low-effort compatible replacement and provides a concrete benefit.
   - **Escalate a specific targeted mitigation** if a material risk exists and no simple replacement addresses it. Describe the risk and smallest reasonable response; implementation is outside this task.

Record what was checked, what could not be verified, and any trigger that should prompt reassessment. Absence of a published advisory is not proof of security, but uncertainty alone is not a reason to launch a broad maintenance effort.

## Out of scope

- Broad refactoring or modernization.
- Routine dependency updates or refreshes.
- Exhaustive historical compatibility reconstruction.
- Full fork/upstream synchronization or rebase.
- Proactive cherry-picking or backporting.
- General application security audits or penetration testing.
- Changing application Gemfiles, lockfiles, or runtime configuration.
- Editing the WVU fork, creating releases, or changing deployments.
- Implementing any mitigation. A concrete finding requiring action must be brought back for a separate approved task.

## Required result

A short decision note containing:

- which remaining ActiveFedora consumers and resolved versions were checked;
- the vulnerability/advisory sources and relevant upstream security changes checked;
- any material finding and whether it plausibly affects WVU's actual use;
- whether upstream `main` appears to be a straightforward, beneficial alternative, or why that was not established;
- the recommendation: leave unchanged, consider simple upstream replacement, or escalate a specific targeted mitigation;
- evidence limitations and any reassessment trigger.

Do not expand the report into a general inventory or modernization plan.

## Execution constraints

- **Priority:** Low / deferred. Do not schedule ahead of active Hydra retirement, migration, ACDA modernization, or higher-priority maintenance.
- This task remains in `tasks/backlog/drafts/` through independent review and the human readiness gate. Do not promote it without explicit user approval.
- Prefer read-only inspection. Do not change application or fork state.
- If any task-specific branch is genuinely needed for a bounded reproduction, use the relevant repository's current `main` as the starting/base branch and create `investigation/wvu-activefedora-security-triage` from that exact verified head before test setup or edits. Do not work directly on a default branch. If no branch is needed, do not create one.
- Do not reset, stash, clean, rewrite history, force-push, commit, or deploy. Preserve existing repository state and uncommitted work.
- Any proposed code, dependency, or deployment change requires a separate task and explicit approval.

## Completion criterion

The task is complete when the short decision note gives an evidence-based answer to whether the existing setup can reasonably remain unchanged until retirement, and identifies only a concrete, proportionate next action if the evidence shows that doing nothing is not reasonable.
