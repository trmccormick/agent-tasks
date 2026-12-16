---
status: draft
resume: false
priority: HIGH
type: documentation
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: WVU Developer Onboarding
Task: <agent-tasks>/projects/developer_onboarding/tasks/backlog/drafts/2026-12-16-HIGH-DOCUMENTATION-PLAN-JUNIOR-DEVELOPER-ONBOARDING-AND-TRAINING.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/developer_onboarding/tasks/backlog/drafts/2026-12-16-HIGH-DOCUMENTATION-PLAN-JUNIOR-DEVELOPER-ONBOARDING-AND-TRAINING.md
       git ls-files --error-unmatch projects/developer_onboarding/tasks/backlog/drafts/2026-12-16-HIGH-DOCUMENTATION-PLAN-JUNIOR-DEVELOPER-ONBOARDING-AND-TRAINING.md
     If the source is not tracked, stage the source first:
       git add projects/developer_onboarding/tasks/backlog/drafts/2026-12-16-HIGH-DOCUMENTATION-PLAN-JUNIOR-DEVELOPER-ONBOARDING-AND-TRAINING.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/developer_onboarding/tasks/backlog/drafts/2026-12-16-HIGH-DOCUMENTATION-PLAN-JUNIOR-DEVELOPER-ONBOARDING-AND-TRAINING.md \
              projects/developer_onboarding/tasks/active/2026-12-16-HIGH-DOCUMENTATION-PLAN-JUNIOR-DEVELOPER-ONBOARDING-AND-TRAINING.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/developer_onboarding/tasks/active/2026-12-16-HIGH-DOCUMENTATION-PLAN-JUNIOR-DEVELOPER-ONBOARDING-AND-TRAINING.md
       test ! -e projects/developer_onboarding/tasks/backlog/drafts/2026-12-16-HIGH-DOCUMENTATION-PLAN-JUNIOR-DEVELOPER-ONBOARDING-AND-TRAINING.md && test -f projects/developer_onboarding/tasks/active/2026-12-16-HIGH-DOCUMENTATION-PLAN-JUNIOR-DEVELOPER-ONBOARDING-AND-TRAINING.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from draft to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/developer_onboarding/tasks -name "2026-12-16-HIGH-DOCUMENTATION-PLAN-JUNIOR-DEVELOPER-ONBOARDING-AND-TRAINING.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/developer_onboarding/README.md
  3. <agent-tasks>/projects/developer_onboarding/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read the project wiki/design pages linked by this task before acting. They hold durable design intent and technical context.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/developer_onboarding/summaries/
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


## Objective

Prepare a practical onboarding and staged training plan for a new junior developer joining WVU Libraries, grounded in verified current team practices and the completed legacy onboarding audit.

## Context and sequencing

This task should begin only after the legacy repository audit has been completed and reviewed, and after enough current WVU practice has been verified to avoid turning assumptions into training requirements.

- [Read-only audit of legacy developer onboarding](2026-12-16-HIGH-READ-ONLY-AUDIT-LEGACY-DEVELOPER-ONBOARDING.md)
- [Clean-start repository transition plan](2026-12-16-HIGH-DOCUMENTATION-PLAN-CLEAN-START-REPOSITORY-TRANSITION.md)

The plan should support a small WVU Libraries development team. It should make expectations explicit without imposing heavyweight process or assuming that every application uses identical tooling or release practices.

## Scope

Develop a staged onboarding plan covering:

1. **Before day one:** accounts, access requests, workstation requirements, security expectations, and required approvals.
2. **Initial orientation:** team responsibilities, application portfolio, service ownership, infrastructure overview, and where authoritative documentation lives.
3. **Development environment:** supported local setup, containers/VMs, secrets handling, databases, debugging, and troubleshooting, verified per application.
4. **Git and collaboration:** repository access, branch/PR conventions, review expectations, issue tracking, communication, and how project-specific differences are documented.
5. **Application learning path:** a sensible order for learning the WVU Libraries application portfolio, including Hydra/Samvera/Hyrax/Hyku where relevant.
6. **Quality and operations:** testing, CI, dependency/security maintenance, deployment boundaries, production access, incident escalation, and change approvals.
7. **Mentoring and practice:** small starter assignments, pairing, review checkpoints, feedback cadence, and gradually increasing responsibility.
8. **Readiness milestones:** observable skills and evidence for moving from guided work to independently handling bounded tasks.
9. **Maintainer materials:** checklists and concise reference links that a mentor can reuse for future hires.

Distinguish organization-wide onboarding from application-specific supplements. Identify which information needs confirmation from the team, repository owners, systems/DevOps staff, or the junior developer's assigned mentor.

## Boundaries

- Planning and documentation design only; do not provision accounts or grant access.
- Do not publish credentials, private host details, internal endpoints, or restricted documentation.
- Do not present unverified assumptions as WVU policy.
- Do not prescribe a tool or workflow solely because it is common in the wider industry or Samvera ecosystem.
- Do not rewrite the public onboarding repository as part of this task.
- Do not create a full course or detailed lesson content until the owner approves the outline and priorities.
- Keep training realistic for a small team and the actual time available for mentoring.

## Deliverables

Create `projects/developer_onboarding/summaries/2026-12-16-JUNIOR-DEVELOPER-TRAINING-PLAN.md` containing:

- Audience, assumptions, and confirmed constraints.
- Before-start access/setup checklist.
- A staged 30/60/90-day learning roadmap (adjust durations if evidence supports a better cadence).
- Topic sequence, practical exercises, and suggested starter tasks.
- Mentor/team responsibilities and review checkpoints.
- Skills/readiness rubric with observable evidence.
- Application-specific learning paths and links to authoritative resources.
- Open questions and decisions requiring owner/team input.

## Acceptance criteria

- [ ] Plan follows findings from the completed audit and current-practice verification.
- [ ] Organization-wide expectations are separated from application-specific instructions.
- [ ] Security, access, testing, Git collaboration, deployment boundaries, and escalation are addressed.
- [ ] Milestones are practical and observable rather than based only on elapsed time.
- [ ] Mentoring workload is realistic for a small team.
- [ ] Unverified items are clearly marked for confirmation.
- [ ] No accounts, permissions, repository content, or production systems were changed.
- [ ] No public documentation rewrite or training rollout was started.

## Dependencies

**Blocked by:** Completion and owner review of the legacy onboarding audit; review of the repository transition proposal where relevant.  
**Blocks:** Writing/restructuring the new public onboarding material and launching a junior developer training program.  
**Related:** WVU repository workflow and application-specific maintenance projects.

## Progress / Resume

- **Done so far:** Draft created as future planning work.
- **Next step:** Wait for the audit findings and owner priorities.
- **Last verified fact:** The project exists to assess the historical onboarding source; current team practices and the new hire's role still require confirmation.
- **Owning session:** Project setup.
