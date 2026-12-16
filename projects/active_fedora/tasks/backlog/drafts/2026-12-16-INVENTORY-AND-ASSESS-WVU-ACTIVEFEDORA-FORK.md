---
status: draft
priority: LOW
type: dependency-maintenance-and-compatibility-investigation
system_domain: ACTIVEFEDORA_FORK_MAINTENANCE
---

# Draft Task: Inventory and Assess the WVU ActiveFedora Fork

**Project:** `active_fedora`  
**Created:** 2026-12-16  
**Status:** Draft — low-priority investigation, deferred until capacity is available; not approved for dispatch or implementation.

## Objective

Establish the current state, history, divergence, and compatibility requirements of the WVU Libraries ActiveFedora fork. Determine whether the consuming WVU applications can use current upstream ActiveFedora, whether selected upstream changes should be synchronized into the fork, or whether continued fork maintenance is required.

This is an investigation and recommendation task. It does not authorize an upgrade, rebase, cherry-pick, backport, release, or application implementation.

## Repositories and starting references

- WVU fork: `https://github.com/wvulibraries/active_fedora`
- Upstream: `https://github.com/samvera/active_fedora`
- Both repositories currently identify `main` as their default branch.
- WVU fork `main` head observed on 2026-12-16: `3ce77e394d586de523c91af2c59a2aeb1fa2a6b3`.
- Upstream `main` head observed on 2026-12-16: `8ef178a82290f3885790a76745e484522dd4cc25`.
- Historical WVU fork reference previously recorded: `9b5352009407a6254b9e3db408d2c9554efeaf55`; establish its relationship to current history before relying on it.

These refs are initial evidence only. Re-verify the repositories, branch heads, and ancestry when the task is dispatched.

## Background and rationale

WVU deliberately retained the known-working ActiveFedora baseline at commit `9b5352009407a6254b9e3db408d2c9554efeaf55` because testing a newer upstream ActiveFedora version did not work with the WVU setup. The specific incompatibility is not currently recalled. This task must reconstruct the reason by examining the pinned baseline against upstream `main` and testing against the relevant WVU environment; it must not guess at the cause or treat the pinned commit as an incidental historical reference.

**Priority and timing:** This investigation is low priority and should be undertaken when time is available, not ahead of active retirement or migration work. WVU is retiring its Hydra Head applications, and ACDA is removing ActiveFedora as part of its modernization. Preserve the investigation in the backlog because the findings may still help with remaining legacy maintenance, explain the fork's history, or identify useful upstream fixes. Reassess its value and the remaining consumer set when it is picked up.

The relevant legacy application cohort consists of applications whose current main/default branch remains on Rails 7 and uses Fedora and ActiveFedora. When an application's main/default branch moves to Rails 8, removes Fedora and ActiveFedora, and becomes a standalone Blacklight application, reassess whether it remains in this maintenance cohort. Do not use an intended modernization branch as proof that the default branch has already transitioned.

The WVU applications share substantial dependency overlap but are not identical. ACDA has its own dependency and integration history, including Bulkrax's non-Hyrax integration. Establish its actual current default-branch dependency state independently; do not assume that its modernization branch and main branch have the same architecture or dependencies.

## Scope

### 1. Establish repository state and provenance

- Verify repository identity, remotes, default branches, current branch heads, tags, and relevant commit ancestry for the WVU fork and upstream.
- Identify the fork point and current divergence from upstream.
- Inventory fork-only commits and changes, including their purpose and whether they are still present or relevant.
- Identify prior merges, rebases, cherry-picks, and upstream contributions where evidence is available.
- Establish the relationship of the historical SHA above to the current fork history.
- Record exact refs and reproducible comparison commands or GitHub views.

### 2. Reconstruct the original compatibility failure

- Identify which updated upstream ActiveFedora version or commit was initially tested.
- Identify the consuming application(s), Ruby/Rails/Fedora/Solr and related dependency versions involved.
- Recover the exact failing tests, errors, incompatibilities, or runtime behavior.
- Determine whether the failure was caused by ActiveFedora itself, a dependency constraint, application integration, environment configuration, or an unrelated issue.
- Determine whether subsequent upstream changes may have addressed the failure.
- If the original failure cannot be reproduced or fully recovered, document the evidence gap and the specific evidence needed to resolve it.

Do not invent the cause of the original failure.

### 3. Compare the fork with upstream

Classify fork-specific changes, where evidence permits, as:

- still required for WVU compatibility;
- already present or superseded upstream;
- candidates for upstream contribution;
- candidates for selective cherry-picking/backporting from upstream into the WVU fork;
- obsolete or no longer used;
- unclear and requiring further investigation.

Identify relevant upstream fixes, security updates, bug fixes, and compatibility improvements that may benefit WVU even if full upstream adoption is not viable.

### 4. Evaluate upstream compatibility

Using a controlled, non-destructive test plan, determine whether an appropriate current upstream branch or release can work with representative consuming applications.

- Test against actual supported dependency and runtime baselines.
- Do not change production branches or application dependency declarations as part of this investigation.
- Use isolated worktrees, disposable clones, or another approved test environment.
- Record exact tested refs, dependency versions, commands, test results, and failures.
- Distinguish tests passed, failed, not run, and not executable.
- Do not infer compatibility for every application from one application's results.

If a full compatibility test cannot be performed safely within this task, define the exact bounded follow-up needed.

### 5. Evaluate selective synchronization

If full upstream adoption is not viable:

- Identify specific upstream commits or changes that may be valuable to WVU.
- Assess dependencies, conflicts, ordering, and compatibility with the fork's current base.
- Determine whether each candidate is suitable for cherry-picking, backporting, adapting, or contributing upstream.
- Identify the tests needed to validate each candidate.
- Do not cherry-pick or backport changes in this task.

### 6. Identify consuming applications

Create an evidence-backed inventory of known WVU applications using the fork. For each application, record as available:

- repository and relevant branch/ref;
- whether its current main/default branch actually uses ActiveFedora and Fedora;
- ActiveFedora source and resolved version;
- Ruby and Rails versions;
- Fedora and Solr versions;
- relevant application integration points and local patches;
- current test/validation capabilities;
- known compatibility constraints and deployment differences;
- any in-progress architecture migration that changes the future dependency direction.

The inventory must distinguish verified facts from historical notes and assumptions. Do not assume all WVU Hydra Heads use identical dependencies or deployment configurations.

The planned WVU Hydra Head maintenance project should link to this project and own application-level maintenance coordination. This task should not become a complete audit or upgrade of every consuming application.

## Out of scope

- Implementing or releasing an ActiveFedora update.
- Rebasing or rewriting the WVU fork.
- Cherry-picking or backporting upstream commits.
- Changing consuming application Gemfiles or lockfiles.
- Rails 8 migration.
- Fedora removal or migration away from ActiveFedora.
- Converting applications to a different Blacklight-based architecture.
- Unrelated ACDA Bulkrax maintenance, except where a verified dependency interaction is directly relevant to ActiveFedora compatibility.
- Treating all applications as identical or making portfolio-wide changes.

## Required deliverables

1. **Repository and divergence report**
   - Current fork/upstream refs and fork relationship.
   - Fork-only commit/change inventory.
   - Reproducible comparison references.

2. **Original compatibility failure report**
   - Exact historical failure and reproduction evidence, or a clearly described evidence gap.

3. **Consuming application inventory**
   - Known applications, verified dependency/runtime baselines, and application-specific compatibility constraints.

4. **Upstream compatibility results**
   - Tested upstream refs and applications.
   - Exact commands and outcomes.
   - Passed / failed / not run / not executable distinctions.

5. **Selective synchronization candidates**
   - Specific upstream changes worth considering if full adoption is not viable.
   - Rationale, dependencies/conflicts, and required validation.
   - No changes applied.

6. **Maintenance strategy recommendation**
   - Recommend one of:
     - adopt upstream;
     - selectively synchronize upstream changes while retaining the fork;
     - continue maintaining the fork with documented divergence;
     - use a mixed strategy where application requirements differ.
   - Explain trade-offs, evidence, risks, and follow-up work.

## Acceptance criteria

- [ ] Current fork and upstream repository state is verified; historical commit references are not mistaken for current HEAD.
- [ ] The original compatibility failure from the known-working pinned baseline is reconstructed or its evidence gap is precisely documented.
- [ ] Fork-only changes are inventoried and classified to the extent supported by evidence.
- [ ] Current upstream `main` and relevant releases are evaluated, not dismissed based only on the earlier failed test.
- [ ] Selective cherry-picking/backporting from upstream is explicitly evaluated if full upstream adoption is not viable.
- [ ] Consuming applications and their differing compatibility constraints are documented.
- [ ] Test evidence identifies exact refs, environments, commands, and outcomes.
- [ ] No fork or application implementation changes are made as part of this investigation.
- [ ] The final recommendation is evidence-based and does not prematurely prescribe an implementation.

## Dispatch and execution constraints

- **Scheduling priority:** Low / deferred. Do not treat this draft as an immediate work item. Schedule it when capacity permits and after higher-priority Hydra Head retirement, ACDA modernization, and operational maintenance needs.

- This is a draft task and must remain in `tasks/backlog/drafts/` through independent review and the human final-readiness gate.
- Do not promote this task to `tasks/backlog/current/` without explicit user approval through the established workflow.
- **Target repository:** `wvulibraries/active_fedora`.
- **Starting/base branch (required):** `main`.
- **Task-specific working branch:** `investigation/wvu-activefedora-fork-assessment`.
- **Integration/PR target:** `main`; no PR or merge is authorized by this investigation task.
- Before any repository test setup or code/file edits, verify the current `main` head, create the task-specific branch from that exact `main` head in an isolated clone/worktree, and verify the branch's starting commit. If the branch already exists, do not reuse or overwrite it without checking its state and obtaining direction.
- Do not work directly on the fork's default branch.
- Do not rewrite history, force-push, reset, stash, clean, or delete branches.
- Do not commit or push unless a later approved task explicitly authorizes it.
- Use isolated, disposable test environments for compatibility experiments.
- Preserve all existing repository state and uncommitted work.

## Final report

The final report must summarize:

- what was inspected and exact refs;
- what historical evidence was recovered;
- what tests were run and their outcomes;
- what remains unknown;
- which upstream changes are candidates for adoption or backport;
- application-specific compatibility differences;
- the recommended maintenance strategy and bounded next steps.
