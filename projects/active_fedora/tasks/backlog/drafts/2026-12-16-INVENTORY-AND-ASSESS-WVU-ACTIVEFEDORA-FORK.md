---
status: draft
priority: LOW
type: security-and-dependency-risk-assessment
system_domain: ACTIVEFEDORA_FORK_MAINTENANCE
---

# Draft Task: Assess the Security Risk of Continued WVU ActiveFedora Fork Use

**Project:** `active_fedora`  
**Created:** 2026-12-16  
**Status:** Draft — low-priority investigation, deferred until capacity is available; not approved for dispatch or implementation.

## Objective

Determine whether WVU can reasonably continue using its existing ActiveFedora fork for the limited remaining lifetime of the applications that still depend on it, or whether there is a security or material maintenance reason to stop, mitigate, or accelerate retirement.

The central question is:

**Is there any known or discoverable security-minded reason we should not keep using the forked version we already have for now?**

This is a bounded risk assessment, not an upstream-adoption project. Comparing the fork with upstream `main` and relevant releases is necessary where it helps identify vulnerabilities, security fixes, or material maintenance risks. Do not assume that moving to upstream is inherently safer or that the fork is unsafe merely because it is behind.

## Repositories and starting references

- WVU fork: `https://github.com/wvulibraries/active_fedora`
- Upstream: `https://github.com/samvera/active_fedora`
- Both repositories identified `main` as their default branch in the 2026-12-16 snapshot.
- WVU fork `main` head observed on 2026-12-16: `3ce77e394d586de523c91af2c59a2aeb1fa2a6b3`.
- Upstream `main` head observed on 2026-12-16: `8ef178a82290f3885790a76745e484522dd4cc25`.
- Known-working WVU baseline deliberately retained: `9b5352009407a6254b9e3db408d2c9554efeaf55`.

These are initial references only. Re-verify repository heads, ancestry, and—most importantly—the exact commit/version resolved and deployed by each remaining consuming application when the task is dispatched. Do not assume the current fork `main` head is the version used by applications.

## Background and rationale

WVU deliberately kept the known-working ActiveFedora baseline at commit `9b5352009407a6254b9e3db408d2c9554efeaf55` because testing a newer upstream ActiveFedora version did not work with the WVU setup. The specific technical reason is not currently recalled.

This history establishes why the fork/version was retained; it does not establish that the fork is unsafe, unsupported, or permanently incompatible with upstream. Preserve the known-working baseline during investigation. Do not casually upgrade or replace it.

WVU is retiring its Hydra Head applications, and ACDA is removing ActiveFedora as part of its modernization. Consequently, this is low priority and should be undertaken when time is available, not ahead of active retirement, migration, or higher-priority maintenance. The purpose is to understand whether continued interim use is acceptable and whether any issue requires action before those applications leave the legacy stack.

The relevant legacy cohort consists of applications whose current main/default branch remains on Rails 7 and uses Fedora and ActiveFedora. When an application's main/default branch moves to Rails 8, removes Fedora and ActiveFedora, and becomes a standalone Blacklight application, reassess whether it remains in scope. Do not mistake an intended modernization branch for a completed transition.

The applications share substantial dependency overlap but are not identical. ACDA has its own dependency and integration history, including Bulkrax. Verify each consumer's actual current dependency and deployment state independently.

## Scope

### 1. Establish the actual interim-use baseline

For each application that still depends on ActiveFedora:

- Verify repository, relevant branch/ref, and whether the current main/default branch still uses ActiveFedora and Fedora.
- Identify the exact ActiveFedora source and version/commit resolved in its lockfile.
- Where evidence is available, verify the version actually built and deployed; do not equate a Gemfile declaration with deployed code.
- Record Ruby, Rails, Fedora, Solr, and relevant direct/transitive dependency versions.
- Record the expected remaining lifetime or retirement/migration status, distinguishing confirmed plans from estimates.
- Identify meaningful differences in configuration, exposure, and ActiveFedora integration.

Do not expand this into a general application audit or modernization effort.

### 2. Assess known security vulnerabilities

- Check credible vulnerability sources for ActiveFedora and the exact versions/commits in use, including CVEs, GitHub Security Advisories, project security notices, and relevant dependency advisories.
- Check direct and transitive dependencies for known vulnerabilities that affect the actual resolved versions.
- Identify security-relevant upstream releases or commits after the WVU baseline.
- Determine whether the fork already contains equivalent fixes, whether a fix is absent, and whether the affected code path is present and reachable in the consuming applications.
- Record severity, affected version ranges, advisory/fix references, and whether the issue is confirmed applicable, not applicable, mitigated, or unresolved.
- Do not treat absence of published advisories as proof that code is secure.

### 3. Review fork divergence for security-relevant changes

- Establish the fork point and compare the known-working baseline and current fork state with upstream `main` and relevant supported releases.
- Identify upstream security fixes, dependency updates, security hardening, and bug fixes with plausible security impact that are missing from the WVU fork.
- Identify fork-specific changes that affect security-sensitive behavior.
- Focus on changes relevant to the actual versions and usage patterns in WVU applications; do not produce an exhaustive history of every upstream change unless needed to support a finding.
- If the original upstream compatibility failure blocks a specific security fix, investigate that failure narrowly enough to assess whether the fix can be adopted safely.

### 4. Assess practical exposure and mitigations

For each material finding:

- Explain the vulnerable behavior and prerequisites for exploitation in plain terms.
- Determine whether the relevant functionality is enabled or reachable in the WVU application and deployment context.
- Consider existing configuration, network boundaries, authentication/authorization, input controls, and operational mitigations where evidence is available.
- Distinguish confirmed exposure from theoretical applicability and unknowns.
- Identify proportionate options: configuration mitigation, narrowly scoped patch/backport, temporary dependency change, compensating control, or accelerated retirement.
- State whether the issue warrants action before normal retirement/migration.

Do not claim a finding is exploitable or safely mitigated without evidence.

### 5. Give a continued-use recommendation

Provide an evidence-based recommendation for the interim period, such as:

- **Continue using the existing fork for now:** no material applicable security blocker identified within the assessment's limits; state conditions and monitoring/reassessment triggers.
- **Continue with specific mitigations:** identify the required controls and owners.
- **Apply a narrowly scoped security fix:** identify the exact upstream change or patch and the validation needed, but do not implement it in this task.
- **Do not continue using the affected version:** identify the concrete risk and recommend an appropriate short-term response, including whether retirement should be accelerated.

Upstream adoption may be mentioned as an option only if evidence shows it is a practical way to resolve a material risk. Do not recommend a broad upgrade merely to reduce version age.

## Out of scope

- General migration to upstream ActiveFedora.
- Full reconstruction of every historical compatibility issue, unless needed to evaluate a concrete security fix.
- Exhaustive fork history unrelated to security or continued support.
- Implementing, committing, releasing, or deploying patches or dependency updates.
- Rebasing or rewriting the WVU fork.
- Changing consuming application Gemfiles or lockfiles.
- Rails 8 migration, Fedora removal, or conversion to a standalone Blacklight architecture.
- Unrelated ACDA Bulkrax maintenance, except where a verified dependency interaction materially affects the ActiveFedora risk assessment.
- Broad application penetration testing or a complete security audit of each consuming application.

## Required deliverables

1. **Interim-use baseline**
   - Remaining consumers and their verified ActiveFedora versions/commits, relevant runtime/dependency baselines, and deployment evidence.
   - Clear distinction between confirmed facts, historical notes, and assumptions.

2. **Security findings**
   - Applicable vulnerability/advisory references, affected versions, severity, and applicability.
   - Relevant upstream security fixes missing from the fork, if any.
   - Relevant dependency/runtime risks.

3. **Exposure and mitigation assessment**
   - Whether affected behavior is actually used/reachable.
   - Existing mitigations, unresolved uncertainties, and realistic exposure window.

4. **Continued-use recommendation**
   - Whether continued use of the existing fork is reasonable for the remaining service period.
   - Any conditions, mitigations, targeted fixes, monitoring, or retirement triggers required.
   - Explicitly state the limits of the review and what was not verified.

## Acceptance criteria

- [ ] Remaining consumers are identified and their actual resolved ActiveFedora versions/commits are verified as far as evidence permits.
- [ ] The deployed version is distinguished from the Gemfile declaration and lockfile where deployment evidence is available.
- [ ] Credible vulnerability sources and relevant direct/transitive dependency advisories are checked against the actual versions.
- [ ] Upstream changes are reviewed specifically for security-relevant fixes or hardening absent from the fork.
- [ ] Material findings are assessed against actual application usage and deployment exposure; theoretical risk is not presented as confirmed exploitability.
- [ ] The known-working baseline is preserved during investigation.
- [ ] Any concrete reason not to continue using the fork is clearly identified with evidence and a proportionate response.
- [ ] If no material blocker is found, the report states why interim use appears reasonable, the review limitations, and any conditions or reassessment triggers.
- [ ] No code, dependency, branch, or deployment changes are made by this task.

## Dispatch and execution constraints

- **Scheduling priority:** Low / deferred. Do not treat this draft as an immediate work item. Schedule it when capacity permits and after higher-priority Hydra Head retirement, ACDA modernization, and operational maintenance needs.
- This is a draft task and must remain in `tasks/backlog/drafts/` through independent review and the human final-readiness gate.
- Do not promote this task to `tasks/backlog/current/` without explicit user approval through the established workflow.
- **Primary repository:** `wvulibraries/active_fedora`; consuming application repositories may be inspected read-only as needed to establish actual versions and exposure.
- **Starting/base branch for any task-specific work in the ActiveFedora repository:** `main`.
- **Task-specific working branch if a branch is needed:** `investigation/wvu-activefedora-security-assessment`.
- **Integration/PR target:** `main`; no PR, merge, or implementation is authorized by this investigation task.
- Before repository test setup or any code/file edits, verify current `main`, create the task-specific branch from that exact `main` head in an isolated clone/worktree, and verify the starting commit. If the branch already exists, do not reuse or overwrite it without checking its state and obtaining direction.
- Prefer read-only inspection and advisory/dependency analysis. Use isolated, disposable environments for any reproduction or validation.
- Do not work directly on a default branch.
- Do not rewrite history, force-push, reset, stash, clean, or delete branches.
- Do not commit, push, change dependencies, deploy, or modify production unless a later approved task explicitly authorizes it.
- Preserve all existing repository state and uncommitted work.

## Final report

The final report must summarize:

- which applications and exact ActiveFedora versions/commits were assessed;
- advisory and dependency sources checked, with dates and results;
- upstream security-relevant changes considered and whether the fork contains them;
- material findings, applicability, exposure, and confidence;
- mitigations already in place and remaining uncertainties;
- whether continued interim use of the fork is reasonable;
- any narrowly scoped action, monitoring, or retirement trigger recommended;
- the review's limitations and what was not tested.
