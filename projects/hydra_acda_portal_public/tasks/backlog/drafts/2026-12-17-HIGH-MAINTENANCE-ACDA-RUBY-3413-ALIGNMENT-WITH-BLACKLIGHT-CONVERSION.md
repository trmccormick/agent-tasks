---
status: draft
resume: false
priority: HIGH
type: maintenance
system_domain: ACDA_RUBY_RUNTIME
mvp_alignment: APPLICATION_STABILITY_AND_MODERNIZATION_COORDINATION
local_worker_safe: false
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: ACDA Portal
Task: <agent-tasks>/projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-ACDA-RUBY-3413-ALIGNMENT-WITH-BLACKLIGHT-CONVERSION.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-ACDA-RUBY-3413-ALIGNMENT-WITH-BLACKLIGHT-CONVERSION.md
       git ls-files --error-unmatch projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-ACDA-RUBY-3413-ALIGNMENT-WITH-BLACKLIGHT-CONVERSION.md
     If the source is not tracked, stage the source first:
       git add projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-ACDA-RUBY-3413-ALIGNMENT-WITH-BLACKLIGHT-CONVERSION.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-ACDA-RUBY-3413-ALIGNMENT-WITH-BLACKLIGHT-CONVERSION.md \
              projects/hydra_acda_portal_public/tasks/active/2026-12-17-HIGH-MAINTENANCE-ACDA-RUBY-3413-ALIGNMENT-WITH-BLACKLIGHT-CONVERSION.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/hydra_acda_portal_public/tasks/active/2026-12-17-HIGH-MAINTENANCE-ACDA-RUBY-3413-ALIGNMENT-WITH-BLACKLIGHT-CONVERSION.md
       test ! -e projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-ACDA-RUBY-3413-ALIGNMENT-WITH-BLACKLIGHT-CONVERSION.md && test -f projects/hydra_acda_portal_public/tasks/active/2026-12-17-HIGH-MAINTENANCE-ACDA-RUBY-3413-ALIGNMENT-WITH-BLACKLIGHT-CONVERSION.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from draft to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record.

LIFECYCLE: draft → backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/hydra_acda_portal_public/tasks -name "2026-12-17-HIGH-MAINTENANCE-ACDA-RUBY-3413-ALIGNMENT-WITH-BLACKLIGHT-CONVERSION.md"
    Exactly ONE result should exist.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/hydra_acda_portal_public/README.md (if present)
  3. <agent-tasks>/projects/hydra_acda_portal_public/SESSION_GUIDANCE.md (if present)
  4. Read the shared WVU Hydra Maintenance README and relevant reports when this is a shared-maintenance task.
  5. Read the task file and inspect the application repository directly before acting.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention. For routine maintenance, provide a concise evidence-based handoff at closeout.

Closeout: follow SESSION_CLOSEOUT.md only.
```

**IMPORTANT: Do not modify or abbreviate the text above.**
Copy it exactly as-is when dispatching this task to an agent.
This is the startup contract — every element is required.

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the task sections below.

## 🟡 DRAFT STATUS NOTE

This task is a draft awaiting independent review and human final review. It is not approved for implementation or dispatch.

**Current state:** `tasks/backlog/drafts/`
**Next step:** Independent review → human final review → designated final checker → promotion on PASS.
**Do not implement** until the task is promoted to the approved backlog and explicitly dispatched.

## Objective

Align ACDA's Ruby runtime from 3.3.14 to 3.4.13, coordinating the change with the in-progress Blacklight conversion without conflating the separate PostgreSQL/ActiveRecord modernization branch or repeating the already-reported 3.3.14 VM rollout.

## Scope and required work

1. Re-establish the actual ACDA repository baseline before editing: inspect `develop`, `main`, and `feature/postgres-migration` current SHAs and working-tree state. Identify which branch contains the active Blacklight conversion and which branch is the correct maintenance integration base under the current project rules.
2. Verify the owner-reported Ruby 3.3.14 rollout on development and production VMs where evidence is available. Record deployed commit/image identifiers if obtainable; do not repeat the 3.3.14 rollout.
3. Evaluate Ruby 3.4.13 compatibility for the actual ACDA Rails 7/Gemfile dependency set, native extensions, Dockerfiles, startup scripts, and CI/build configuration. Distinguish runtime upgrade requirements from the Blacklight conversion's own dependency changes.
4. Coordinate sequencing with the Blacklight conversion: identify conflicts and shared files, determine whether Ruby alignment should precede, accompany, or follow conversion integration, and document the reason. Do not merge, rebase, reconcile, or switch branches without explicit approval.
5. Implement only after the branch/base and sequencing decision are clear and authorized. Preserve ACDA's PostgreSQL architecture and current application behavior. Keep Bulkrax upgrade/replacement decisions, Dependabot remediation, ignored `hydra/Gemfile.lock` policy, and PostgreSQL/ActiveRecord migration work as separate concerns unless a concrete Ruby 3.4.13 dependency requires a documented interaction.
6. Validate a clean Docker build and targeted application/Blacklight smoke tests. Record local versus VM/deployment validation separately. No production deployment or cutover is authorized by this task.

## Guardrails

- ACDA is a distinct application/workstream, not one of the two remaining regular Hydra Heads.
- The owner-reported Ruby 3.3.14 update on dev and production VMs is historical context, not proof of exact deployed image/commit state.
- The standalone Blacklight conversion and `feature/postgres-migration` modernization work must be inspected as separate branch/workstream state. Do not assume their current status from older reports.
- Do not repeat the completed broad Hydra inventory.
- No production changes, branch switching, merge/rebase, destructive data operations, commits, or pushes without explicit authorization.

## Acceptance criteria

- Current branch topology, SHAs, working-tree state, and relevant deployment baseline are recorded.
- A concrete compatibility assessment establishes whether Ruby 3.4.13 is compatible with the current ACDA dependency and Blacklight-conversion state.
- The recommended sequencing is evidence-based and avoids conflicting edits or duplicated work.
- Any implementation is narrowly scoped, container-validated, and leaves the modernization branch and production state untouched unless separately authorized.
- Handoff identifies changed files, tests/results, outstanding decisions, and deployment-only validation still required.

## Dependencies and related work

- Existing Rails 7 gem security/dependency audit: `tasks/backlog/current/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md` (currently backlog; check status before dispatch and avoid overlapping dependency edits).
- Existing Dependabot remediation: `tasks/backlog/current/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md` (not yet dispatched per project status; coordinate file overlap).
- Blacklight conversion: inspect current repository branch/task records; do not infer its present state from prior snapshots.
- PostgreSQL/ActiveRecord migration tasks remain a separate workstream.

## Human draft review checklist

- [ ] Branch and deployment baseline requirements are precise.
- [ ] Ruby 3.4.13 work is clearly separated from Blacklight conversion and other ACDA maintenance.
- [ ] Task does not duplicate the existing Rails 7 gem audit or Dependabot remediation.
- [ ] Acceptance criteria are measurable.
- [ ] Independent reviewer disposition is GO.
