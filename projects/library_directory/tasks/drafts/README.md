# Library Directory — Draft Task Sequence

**Last updated:** 2026-12-03

This folder contains proposed work only. Every file remains a draft until the project owner reviews and approves it. A review-agent recommendation is not authorization to implement, deploy, commit, or push application changes.

## Project and environment boundaries

| Environment | Branch / role | Host |
|---|---|---|
| Local | Developer checkout and local verification | Local machine / Docker |
| Development | Active application branch: `develop` | `directorydev.lib.wvu.edu` |
| Production | Production application | `directory.lib.wvu.edu` |

This is the **Rails 7 Library Directory** application. The application repository is `wvulibraries/library_directory`. The separate `databases` application and `databasesdev` host are not part of this project.

The Ruby 3.3.14 Bookworm runtime checkpoint is committed and pushed to `develop` as `68dedd3`. The owner now confirms DevOps applied the Ruby and MySQL updates to both development and production VMs (MySQL target recorded as 8.4.13.1). Exact deployed image/build IDs and live version command output are not attached; do not dispatch a task to repeat this rollout.

See the project `README.md`, `status.md`, and `NEEDS_REVIEW.md` for current context and evidence. The project wiki is the durable source for technical intent and operational detail; task files should stay short and link to it.

## Draft inventory and synchronization

The accessible `agent-tasks/main` tree currently contains **seven draft task files** plus this README:

| File | Role | Disposition |
|---|---|---|
| `2026-12-02-rails7-dependency-baseline.md` | Read-only baseline and discrepancy inventory | Keep; revise for commit `68dedd3` and current lockfile state |
| `2026-12-02-safe-gem-security-bumps.md` | Assess advisory-backed updates within existing constraints | Keep; assessment only, after baseline review |
| `2026-12-02-gem-constraint-updates.md` | Assess candidates requiring Gemfile constraint changes | Keep as a separate assessment; no implementation |
| `2026-12-02-vulnerability-documentation.md` | Read-only security evidence investigation | Keep; include Dependabot alert scope and evidence |
| `2026-12-02-vulnerability-remediation-documentation.md` | Write verified remediation record | Keep; blocked by reviewed investigation evidence |
| `2026-12-02-directorydev-validation-and-rollout.md` | Validate a specifically approved development rollout | Hold until DevOps discussion and explicit owner approval |
| `2026-12-02-production-deployment-plan.md` | Production deployment/rollback planning | Hold; planning only and downstream of development validation |

Two files referenced in the earlier inventory — `2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md` and `2026-12-02-MODERNIZATION-roadmap.md` — are **not present on the accessible main branch**. Do not recreate them from their filenames or assume their contents; reconcile the owner's local copies if they are still relevant.

A separate wiki-creation task remains under `tasks/backlog/current/`. The owner has confirmed that the project wiki was built on application `main` and pulled to `develop`. The task's old claim that no wiki exists is stale. Do not rerun the wiki-creation work; reconcile and archive that task after its delivered files/acceptance criteria are confirmed.

## Completed checkpoint — 2026-12-03

- `Dockerfile` and `Dockerfile.dev` now use `ruby:3.3.14-bookworm`.
- `Gemfile` now declares Ruby `3.3.14`.
- `Gemfile.lock` was included in the commit and contains multiple gem version/dependency changes, not just a Ruby version update.
- The lockfile platform list changed from `aarch64-linux` plus `x86_64-linux` to `x86_64-linux` only.
- The Dockerfiles still set `RAILS_VERSION=7.0.8`, while the lockfile resolves Rails `7.0.10`. Determine whether that environment variable affects the image/build.
- Local Docker startup and basic page smoke tests succeeded. This is not a full test-suite result or deployment confirmation.
- GitHub reported 110 vulnerabilities on the repository's **default branch** at push time (4 critical, 24 high, 57 moderate, 25 low). This count does not prove all findings apply to `develop` or commit `68dedd3`.

## Recommended next sequence

### 1. Human-led local follow-up — no Qwen task needed

Before another dependency update, review the committed lockfile diff and resolve the two runtime/build questions:

- Confirm whether the lockfile must retain `aarch64-linux` for the actual local/CI/deployment environments.
- Check whether `RAILS_VERSION=7.0.8` is consumed by the Docker build or startup process, given Rails `7.0.10` in the lockfile.
- Keep the current commit intact while assessing; any correction should be a separate, narrowly scoped change.
- Handle duplicate `rspec_junit_formatter` and `simplecov` Gemfile declarations as a small, separate setup cleanup. Do not bundle this with broad gem updates.

This work can be handled manually as ordinary maintenance unless an unexpected compatibility problem requires a dedicated task.

### 2. Verify the Rails 7 baseline

Use `2026-12-02-rails7-dependency-baseline.md` only after the local checkpoint follow-up is understood. It is read-only: verify the actual `develop` checkout, commit, Ruby/Rails versions, Gemfile/lockfile, Docker/Compose and CI configuration. Record the lockfile changes already present in `68dedd3`; do not repeat them or run bundle updates.

The lockfile's Rails version is `7.0.10`; the Dockerfile environment-variable discrepancy is an open question, not permission to change Rails. Keep Rails 7 as the current application baseline.

### 3. Assess dependency candidates independently

After the baseline is reviewed:

- `2026-12-02-safe-gem-security-bumps.md`: assess candidates that fit existing Gemfile constraints and have verified advisory evidence.
- `2026-12-02-gem-constraint-updates.md`: assess candidates that require constraint changes, one gem at a time. Major migrations and UI changes remain separate decisions.
- Neither task may run `bundle update`, edit the Gemfile/lockfile, or implement a change.
- The existing candidate tables in `NEEDS_REVIEW.md` are historical inputs, not an approved update list. Account for the gem versions already changed in commit `68dedd3`.

Create individual implementation drafts only for changes the owner approves after reviewing the evidence.

### 4. Investigate security evidence

Use `2026-12-02-vulnerability-documentation.md` as a read-only investigation. Verify MySQL local/development status, Docker/CI image versions, applicable advisories, and the actual GitHub Dependabot alert records if available. The 110-alert push notice referred to the default branch; map findings to the affected branch and resolved versions before making claims about `develop`.

The separate `2026-12-02-vulnerability-remediation-documentation.md` task remains blocked until the investigation report is reviewed and implementation evidence exists.

### 5. Development rollout — blocked pending DevOps discussion

The owner has now confirmed the Ruby/MySQL rollout to both VMs. Do not dispatch `2026-12-02-directorydev-validation-and-rollout.md` to repeat that completed work; retain it as historical planning context unless a new, distinct change set needs a development rollout. For any future change, identify one exact approved change set, use the agreed deployment procedure, and obtain separate explicit authorization.

### 6. Production planning — downstream and separate

Keep `2026-12-02-production-deployment-plan.md` planning-only. It follows reviewed development evidence and the DevOps strategy discussion. The Ruby/MySQL rollout to production is owner-confirmed as completed by DevOps on 2026-12-03. This does not authorize any further production inspection, deployment, or change through these drafts.

## Task and wiki responsibilities

**Tasks contain:** one bounded objective, exact scope/exclusions, prerequisites, stop conditions, measurable acceptance criteria, evidence location, and links to relevant wiki pages.

**The project wiki contains:** durable runtime/dependency inventories, technical rationale, compatibility findings, advisory references, environment topology, deployment procedures, and decisions.

Use `NEEDS_REVIEW.md` for conflicts and unknowns. Preserve historical claims but label them; do not silently treat old candidate versions as current. Keep `status.md` concise and current.

## Lifecycle and safeguards

- All files in `tasks/drafts/` remain unapproved. Do not move them to backlog or active without the review and human approval gates.
- Do not dispatch a task merely because it has an Agent Dispatch Interface.
- Confirm repository, branch, commit, and working-tree state before application work.
- Never infer deployment from branch-to-host mapping.
- Do not call a dependency update a security fix without applicable advisory and affected-version evidence.
- Review the complete lockfile diff, including platform changes and transitive dependencies.
- No development rollout before DevOps discussion and separate owner authorization.
- No production action without separate explicit authorization.
- Do not modify the separate `databases` application or use `databasesdev` as a Library Directory target.


## 2026-12-03 rollout reconciliation

The Ruby `3.3.14` and MySQL `8.4.13.1` updates have been reported by the owner as applied to both the development and production VMs. The earlier rollout and production-plan drafts must not be dispatched to repeat those updates. Remaining work is review of the resulting lockfile/dependency changes, Rails version declaration, and applicable security alerts. Keep future deployment work scoped to a new approved change set.
