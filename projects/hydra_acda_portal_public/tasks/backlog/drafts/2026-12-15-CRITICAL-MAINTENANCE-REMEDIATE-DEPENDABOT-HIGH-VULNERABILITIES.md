---
status: draft
priority: CRITICAL
type: maintenance
local_worker_safe: false
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**  
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: ACDA Portal
Task: <agent-tasks>/projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md
       git ls-files --error-unmatch projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md
     If the source is not tracked, stage the source first:
       git add projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md \
              projects/hydra_acda_portal_public/tasks/active/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/hydra_acda_portal_public/tasks/active/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md
       test ! -e projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md && test -f projects/hydra_acda_portal_public/tasks/active/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/hydra_acda_portal_public/tasks -name "2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/hydra_acda_portal_public/README.md
  3. <agent-tasks>/projects/hydra_acda_portal_public/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read the project wiki/design pages linked by this task before acting. They hold durable design intent and technical context.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/hydra_acda_portal_public/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Record the evidence required by the task and update it at the specified checkpoints. For routine low-risk work where no report is required, provide a concise evidence-based handoff at closeout. Never create a report solely to satisfy a generic template when the task and guardrails do not require one.
  In chat, provide only the report path and concise status; do not paste the report or raw command output.

Closeout: follow SESSION_CLOSEOUT.md only.
```

**IMPORTANT: Do not modify or abbreviate the text above.**  
Copy it exactly as-is when dispatching this task to an agent.  
This is the startup contract — every element is required.

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the sections below.  
The dispatch interface above is ONLY the bootstrap instructions.

## 🟡 DRAFT STATUS NOTE

This task is in draft status and awaiting independent review and the human's final review. It has NOT been approved for promotion or dispatch.

**Current State**: In `tasks/backlog/drafts/`  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to `tasks/backlog/current/`  
**Do NOT dispatch implementation** until the designated checker has completed the authorized final pass and the task is in its approved backlog location with `status: backlog`. Approval does not itself dispatch or move the task to `active/`; it remains in backlog until the human dispatches it.

## Task

**Title:** Investigate and remediate ACDA's two high-severity Dependabot alerts  
**Project:** WVU Libraries ACDA Portal — `wvulibraries/hydra_acda_portal_public`  
**Created:** 2026-12-15  
**Priority:** CRITICAL  
**Type:** maintenance  
**Status:** Draft — planning only; no remediation authorized by this document.

## Context

After a push to ACDA's `main` branch, GitHub reported that the repository's default branch has **two high-severity Dependabot vulnerabilities**. The push output identified the alert count and linked to the repository's Dependabot security page:

- Repository: https://github.com/wvulibraries/hydra_acda_portal_public
- Alert page: https://github.com/wvulibraries/hydra_acda_portal_public/security/dependabot
- Push reported: `407f71d..5fcaa8e  main -> main`
- Reported finding: 2 high-severity vulnerabilities on the default branch.
- Affected packages, advisory/CVE identifiers, dependency paths, vulnerable version ranges, and fixed versions have **not yet been inspected or confirmed**.

The push notification does not establish that commit `5fcaa8e` introduced either vulnerability. Treat the alerts as findings present on the default branch at the time GitHub reported them; establish their history and current status from the alert records.

## Objective

Identify both high-severity Dependabot alerts, determine their actual impact on ACDA's current default-branch dependency graph and runtime, and implement the smallest safe, compatible remediation for each confirmed finding. Verify that the alerts are resolved or document why a safe fix is unavailable and what mitigation is approved.

## Scope

1. Inspect the current repository default branch, branch head, working tree, dependency manifests, and lockfile/build process. Do not assume the earlier branch or dependency baseline remains current.
2. Open both Dependabot alerts and record, for each:
   - alert number and advisory/CVE/GHSA identifier;
   - affected package and direct/transitive dependency path;
   - affected manifest and lockfile (if tracked);
   - vulnerable version range and installed/resolved version;
   - patched version or available remediation path;
   - GitHub's severity and exploitability/context details;
   - whether the alert remains open and applies to the current default-branch tip.
3. Determine whether each dependency is used in production, development, build tooling, or only transitively; assess actual application/runtime exposure without dismissing a finding solely because it is transitive.
4. Identify the narrowest compatible fix. Prefer a targeted version update over broad dependency churn. Check Rails 7 / Ruby 3.3.14 compatibility and the actual dependency-resolution/lockfile policy before changing files.
5. Apply and test the approved minimal remediation, including relevant dependency, application, and CI checks.
6. Re-run or refresh the relevant security checks and verify the GitHub alerts' resulting state.
7. Record any alert that cannot be fixed safely, including the technical blocker, exposure, available mitigation, and decision required.

## Guardrails

- This is a security-priority maintenance task, but it remains **draft and non-dispatchable** until reviewed and approved through the ACDA task lifecycle.
- Do not assume the latest push caused the alerts.
- Do not invent CVEs, package names, versions, or remediation availability. Obtain them from the actual Dependabot alert records and package/advisory sources.
- Do not perform a broad Rails, Ruby, or platform upgrade under this task. Rails 8 and the PostgreSQL/ActiveRecord modernization remain separate work.
- Do not change the application's dependency-resolution or ignored-lockfile policy without explicit investigation and approval. Do not force-add an ignored lockfile as a shortcut.
- Do not dismiss, close, or suppress alerts merely to clear the dashboard.
- Do not make unrelated dependency updates or bundle speculative upgrades into the security fix.
- No production deployment, restart, data operation, or infrastructure change is authorized by this task. Production rollout requires a separate explicit approval after validation.
- Preserve rollback information and identify the exact remediation commit(s) and tested artifact(s).

## Acceptance Criteria

- [ ] Both reported high-severity alerts have been individually inspected and their current status verified.
- [ ] Each alert's package, advisory identifier, dependency path, affected versions, and fixed version/remediation path are recorded from authoritative evidence.
- [ ] The relationship (if any) between the alerts and commit `5fcaa8e` is established without assuming causation.
- [ ] Runtime/build exposure and ACDA compatibility implications are assessed.
- [ ] The smallest safe remediation is implemented, or an evidence-based blocker and mitigation are documented.
- [ ] Relevant automated tests, build checks, and targeted security scans pass; failures and pre-existing failures are distinguished.
- [ ] GitHub Dependabot confirms the applicable alerts are fixed/closed, or any remaining alert has a documented reason and approved next action.
- [ ] No unrelated upgrade, lockfile-policy change, production deployment, or data operation occurred without separate approval.
- [ ] A concise evidence-based handoff records changed files, commit(s), test results, alert outcomes, and any remaining risk.

## Dependencies and sequencing

- Coordinate with the existing ACDA Rails 7 dependency/security audit draft; avoid duplicating its broad baseline inventory. This task is specifically driven by the two high-severity Dependabot alerts and should be prioritized ahead of routine dependency maintenance once approved.
- Reconcile against the actual current default branch and current Dependabot alert state at dispatch; do not rely solely on the push notification captured on 2026-12-15.
- Keep the PostgreSQL/ActiveRecord migration branch separate unless an affected dependency is independently shown to require coordination.

## Review and implementation gates

- Independent task review is required before human final review.
- The designated final checker must verify task-template compliance, current paths, scope, measurable acceptance criteria, and the actual alert evidence available at that time.
- Implementation may begin only after the task is promoted to `tasks/backlog/current/` with `status: backlog` and the human explicitly dispatches it.
- Commit/push and production deployment permissions must be established separately at dispatch; this draft does not grant them.

## Readiness checklist

- [ ] Agent Dispatch Interface is complete and contains no unresolved placeholders other than the permitted machine-specific `<agent-tasks>` substitution.
- [ ] Current ACDA project guidance and dependency audit task have been checked for overlap.
- [ ] Both alert records have been inspected or the task clearly identifies this as the first implementation-time evidence-gathering step.
- [ ] Acceptance criteria are measurable and bounded.
- [ ] Independent review disposition is GO.
- [ ] Human final review completed and designated final checker authorized to promote on PASS.

## Initial evidence boundary

This task is based only on the Git push notification supplied on 2026-12-15. The two Dependabot alert records have not yet been inspected in this planning step. No claim is made about affected packages, CVEs, installed versions, exploitability, fix availability, or production exposure.
