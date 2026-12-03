# Library Directory — Draft Task Sequence

**Last updated:** 2026-12-02

This folder contains proposed work only. Every file remains a draft until the project owner reviews and approves it. A review-agent recommendation is not authorization to implement, deploy, commit, or push.

## Project and environment boundaries

| Environment | Branch / role | Host |
|---|---|---|
| Local | Developer checkout and local verification | Local machine / Docker |
| Development | Active application branch: `develop` | `directorydev.lib.wvu.edu` |
| Production | Production application | `directory.lib.wvu.edu` |

This is the **Rails 7 Library Directory** application. Version details in older project notes are historical planning values until confirmed against the application checkout and runtime.

**Separate application:** `databases` is not Library Directory. `databasesdev` is not a Library Directory environment and must never be used as its deployment target.

## Draft inventory

The owner's original local drafts listing contained eight task/planning files plus this README. This review has also created a separate documentation-authoring draft, so the intended inventory is now nine task/planning files plus this README:

| File | Intended role | Current planning disposition |
|---|---|---|
| `2026-12-02-rails7-dependency-baseline.md` | Read-only application/runtime/dependency baseline | Keep; first execution task |
| `2026-12-02-safe-gem-security-bumps.md` | Assess candidate updates that may fit existing constraints | Narrow to assessment/recommendation; implementation tasks follow approval |
| `2026-12-02-gem-constraint-updates.md` | Assess constraint changes and compatibility | Keep inspection-only; create individual follow-up tasks only after review |
| `2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md` | Ruby 3.4 upgrade proposal | Split into compatibility assessment and later implementation |
| `2026-12-02-vulnerability-documentation.md` | Verify remediation evidence | Narrowed to read-only investigation; no document authoring |
| `2026-12-02-vulnerability-remediation-documentation.md` | Write the verified remediation record | New follow-up draft; blocked by reviewed investigation findings |
| `2026-12-02-directorydev-validation-and-rollout.md` | Validate one specifically approved change set in development | Keep; use only after local verification and deployment approval |
| `2026-12-02-production-deployment-plan.md` | Production deployment/rollback planning | Keep planning-only; no production access or execution implied |
| `2026-12-02-MODERNIZATION-roadmap.md` | Long-range modernization strategy | Retire as an execution task; preserve as a project wiki planning reference |

**Repository synchronization note:** The two files `2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md` and `2026-12-02-MODERNIZATION-roadmap.md` were present in the owner's local drafts listing but were not present on the accessible `agent-tasks/main` branch during this update. Their contents have not been recreated or modified here. Reconcile the local copies with the repository before treating this inventory as synchronized.

## Recommended sequence and review gates

The sequence below is a dependency guide, not blanket authorization. Keep each execution task narrow. Put durable inventories, compatibility findings, environment facts, procedures, and decisions in the project wiki; tasks should reference those records rather than repeat them.

### 1. Establish the verified baseline

**Task:** `2026-12-02-rails7-dependency-baseline.md`

Read-only inspection of the actual application checkout and available local/development evidence. Record the exact branch, commit, Ruby/Rails versions, Gemfile and lockfile state, direct/transitive dependency inventory, and Docker/CI service versions. Distinguish observed facts from prior notes and unavailable evidence.

**Wiki output:** update the canonical runtime/dependency baseline only after the findings are reviewed. Put discrepancies and unresolved evidence in `NEEDS_REVIEW.md`.

**Gate:** owner reviews the baseline report before candidate changes are approved.

### 2. Assess independent compatibility and security questions

After the baseline is available, these bounded assessments may proceed independently:

- **Safe gem candidates:** revise `2026-12-02-safe-gem-security-bumps.md` to verify advisories, installed versions, constraints, compatibility, and the proposed lockfile impact. Assessment only; no `bundle update`.
- **Constraint changes:** `2026-12-02-gem-constraint-updates.md` remains inspection-only. Evaluate each gem independently; major migrations and UI changes need their own decisions.
- **Ruby 3.4 compatibility:** create a separate assessment task from `2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md`. Do not combine assessment with Gemfile edits, Docker rebuilds, or implementation.
- **Vulnerability evidence:** extract a separate investigation task from `2026-12-02-vulnerability-documentation.md`. Verify MySQL local/development evidence and relevant Docker/CI advisories; do not write the remediation document in this task.

**Wiki output:** record verified dependency constraints, compatibility results, advisory references, and environment evidence in their canonical wiki locations. Do not duplicate full version tables in execution tasks.

**Gate:** owner reviews each assessment and chooses which specific changes merit follow-up tasks. No candidate version is approved merely because it appears in a draft or an outdated dependency report.

### 3. Create and review small implementation tasks

Create follow-up drafts only for changes approved after assessment. Keep independent upgrades separate unless evidence shows they form one coherent, low-risk change set. Each implementation task must name exact gems/files, compatibility rationale, expected lockfile scope, rollback considerations, and focused tests.

Ruby 3.4 implementation is a separate task created only after the compatibility assessment is reviewed. It must not be bundled with unrelated gem updates.

**Gate:** each implementation draft receives its own review and explicit owner approval before moving from `tasks/drafts/` to the approved backlog.

### 4. Verify implementation locally

Implement one approved task/change set at a time. Review the complete Gemfile.lock diff, run the specified tests, and record exact commit and evidence. Stop if the actual checkout differs from the approved task.

**Gate:** owner reviews local test evidence and authorizes the specific development rollout.

### 5. Validate the development deployment

**Task:** `2026-12-02-directorydev-validation-and-rollout.md`

Use this only for the exact approved and locally verified change set. Confirm the deployed commit and runtime on `directorydev.lib.wvu.edu`; record service versions, relevant smoke/feature checks, logs, and recovery information. Do not combine unrelated upgrades.

**Gate:** owner reviews development evidence. Development success does not authorize production.

### 6. Write remediation documentation from verified evidence

**Task:** `2026-12-02-vulnerability-remediation-documentation.md`

Use this separate documentation task only after the vulnerability investigation findings are reviewed. Author `docs/vulnerability-remediation.md` only from approved evidence. Clearly distinguish local completion, confirmed development deployment, unverified deployment status, and production status.

**Wiki output:** preserve advisory references, verified remediation evidence, and remaining work in the security documentation and project tracking records.

### 7. Prepare production planning

**Task:** `2026-12-02-production-deployment-plan.md`

Prepare a production-specific deployment, validation, monitoring, backup, and rollback plan for `directory.lib.wvu.edu`, based on the exact change set and observed production constraints available through authorized sources. If production runtime evidence is unavailable, identify it as a blocker rather than assuming parity with development.

**Gate:** production deployment requires a separate, explicit owner authorization naming the exact change set and deployment window. This README and the planning task grant no production access or permission to deploy.

## Independent modernization planning

The modernization roadmap is strategic planning, not a prerequisite for the Rails 7 security/dependency work. Preserve it in the project wiki as a future-planning reference after reviewing its content and reconciling it with current architecture and priorities. Do not turn its multi-year or multi-system ideas into active execution tasks by implication.

## Task and wiki responsibilities

**Execution tasks should contain only:**
- one bounded objective;
- exact scope and exclusions;
- prerequisites and stop conditions;
- concrete actions and measurable acceptance criteria;
- required evidence/report location;
- links to the relevant wiki material.

**The project wiki should contain:**
- authoritative runtime and dependency inventories;
- compatibility findings and technical rationale;
- verified advisory/CVE references;
- environment topology and deployment procedures;
- durable decisions, unresolved questions, and modernization plans;
- verified completion and deployment history.

Use `NEEDS_REVIEW.md` for conflicts and unknowns. Prefer recent verified evidence over older claims, but do not silently erase historical records. Keep `status.md` concise and current.

## Standard lifecycle and safeguards

- Review each draft before approval; a review-agent GO is advice, not owner authorization.
- Keep files in `tasks/drafts/` until the owner approves promotion.
- Confirm repository, branch, commit, working-tree state, and target environment before any application work.
- Never infer remote deployment from a branch-to-host association.
- Do not call a dependency update a security fix without a relevant advisory and affected-version evidence.
- Do not assume the newest release is compatible with Rails 7.
- Review the complete lockfile diff, including transitive changes.
- Do not perform production actions without separate explicit authorization.
- Do not modify the separate `databases` application or use `databasesdev` as a Library Directory target.
