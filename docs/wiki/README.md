# Project Documentation Index and Wiki

This file is the required index and entry point for the project's documentation. The wiki lives in this directory (`docs/wiki/`) in every project repository. Keep other substantial documentation in the surrounding `docs/` directory so project documentation remains together. The repository-root `README.md` must link here.

## Purpose

Record verified knowledge and reusable lessons discovered while coordinating work across projects. The wiki complements, rather than replaces, operational guides, task templates, guardrails, project-specific documentation, and handoffs.

## Documentation outside the wiki

Add links below to substantial project documentation stored under `docs/` but outside `docs/wiki/` (for example architecture decision records, runbooks, design specifications, API references, migration plans, and operational procedures). Keep the root project `README.md` pointed at this index rather than duplicating a long documentation catalog there.

- [Other project documentation](../) — browse the surrounding `docs/` directory for material not maintained as wiki pages.

## Wiki topics

- [Significant project change-history policy](../../rules/CHANGE_LOG.md) — when to create historical records, their structure and evidence standards, and how they complement the current wiki.

- [Canonical task review policy](../../rules/TASK_REVIEW.md) — review stages, independence, evidence standards, finding reconciliation, and readiness/promotion boundaries.
- [Canonical agent orchestration policy](../../rules/ORCHESTRATION.md) — bounded planner delegation, same-model subagents, parallel work, synthesis, and human authority.
- [Review process and lessons](REVIEW_PROCESS.md) — independent review lifecycle, final-readiness ownership, human authorization, draft-to-backlog promotion procedure, evidence/access practices, and recurring lessons.
- [Git branching and integration workflows](GIT_BRANCHING_AND_INTEGRATION.md) — choosing task base branches, normal feature work, critical hotfixes, security-alert coverage, and safe propagation across divergent branches.
- [Multi-workstream development](MULTI_WORKSTREAM_DEVELOPMENT.md) — isolating parallel work on separate branches and machines, selectively sharing fixes, keeping code/data baselines aligned, and converging through integration.

## How to maintain this documentation index and wiki

- Add lessons when they are likely to recur across projects or reviewers.
- Explain the observed problem, why it matters, and the prevention or response that worked.
- Distinguish established rules from observations or proposed improvements.
- When a lesson changes required behavior, update the governing operational guide or template as well; link the two rather than duplicating instructions.
- Keep task-specific findings, reviewer dispositions, and revision histories with the individual task.
- Revisit entries when later experience changes or supersedes them. Prefer consolidating lessons over accumulating repetitive notes.
- Do not treat a single incident as a universal rule without evidence or an explicit human decision.

This index must exist even when the wiki is initially sparse. Update it whenever wiki pages or other `docs/` resources are added, renamed, moved, or retired. The repository-root `README.md` must retain a link to this index. Consult the wiki during relevant planning, review, implementation, and session closeout.
