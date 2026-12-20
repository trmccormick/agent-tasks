# Git-Aware Project Review Guide

> **Policy authority:** `rules/TASK_REVIEW.md` defines the canonical cross-project review requirements, independence, evidence, finding reconciliation, and readiness/promotion boundaries. This guide defines the distinct follow-up validation performed against the actual application repository and project wiki.

**Last Updated**: 2026-12-20  
**Applies To**: Independent agents assigned to perform Git-aware validation of a draft task after the initial draft-review cycle reaches GO  
**Purpose**: Verify task claims against the live application codebase and project documentation, and determine whether the proposed work is actually needed and aligned with the project's current direction.

## 1. When This Review Begins

This is a distinct follow-up handoff. Begin after at least one independent initial draft reviewer issues GO. Do not treat that GO as codebase/wiki verification, and do not repeat the initial reviewer's full task-template review unless a specific finding requires it.

The Git-aware reviewer must be independent of the task creator. The agent must have actual authorized access to the application repository and the relevant project wiki/documentation. A repository URL, supplied files, pasted excerpts, or a diff alone do not establish live repository access.

## 2. Establish and Record the Evidence Context

Before assessing claims, identify:
- Application repository and exact repository URL or local checkout path.
- Branch and HEAD commit inspected.
- Working-tree state (clean or dirty); identify relevant uncommitted changes if they affect the review.
- Project wiki/documentation location and revision or last-updated state where available.
- Actual access method and any limitations.
- Draft task filename, path, and revision being reviewed.
- Initial reviewer disposition and the reports/revision history supplied for this handoff.

If a local checkout is used, inspect the actual checkout and record its branch, HEAD commit, and working-tree status. Do not assume a local path or model capability; confirm the environment and access in this session.

## 3. Codebase Validation

Inspect the source, configuration, migrations, tests, and other relevant files needed to verify the task's material claims. Assess:
- Whether referenced files, directories, classes, methods, settings, and dependencies exist as described.
- Whether the task's description of current behavior matches the implementation.
- Whether proposed changes fit existing architecture, conventions, dependency boundaries, and runtime/configuration patterns.
- Whether claimed defects, risks, prerequisites, and constraints are supported by the code and available test evidence.
- Whether the proposed investigation and verification strategy can establish the intended outcome.
- Whether there are relevant existing implementations, tests, or in-progress changes that affect scope or duplication.

Do not infer runtime behavior solely from source when execution evidence is needed. Identify what would require commands, tests, logs, containers, or production access that you do not have.

## 4. Project Wiki and Documentation Validation

Inspect the canonical project wiki and relevant operational documentation. Determine:
- Whether documented purpose, architecture, dependencies, configuration, workflows, and constraints accurately describe the current codebase.
- Whether the wiki is stale, incomplete, contradictory, or describing intended architecture rather than current implementation.
- Whether code and documentation disagree, and whether the disagreement represents drift, an intentional transition, or an unresolved decision.
- Whether the task reflects current project goals, migration/retirement plans, operational constraints, and previously established decisions.
- Whether durable knowledge discovered during review belongs in the project wiki rather than being repeated in task instructions.

Do not silently rewrite the wiki or decide that code is automatically the desired end state. Report discrepancies and recommend the appropriate human or project decision.

## 5. Assess Whether the Work Is Needed

Using the codebase, wiki, task history, and project direction, determine whether:
- The stated problem exists in the current project.
- The proposed work is necessary, correctly prioritized, and appropriately scoped.
- The task duplicates completed, active, or planned work.
- The proposed approach conflicts with approved architecture, operational reality, migration plans, or project constraints.
- A smaller, safer, or more appropriate task would address the actual need.

Separate verified facts from interpretation, assumptions, and unresolved questions. Do not expand the task or make scope decisions on the owner's behalf.

## 6. Review Restrictions and Authority

This assignment is validation and reporting only. Do not implement changes, edit the task, edit the project wiki, create branches, commit, push, deploy, promote the task, or dispatch implementation work unless the human explicitly authorizes a separate action.

For each discrepancy, explain why it matters and recommend a precise task correction or a question for human decision. Preserve the distinction between mandatory corrections, optional improvements, and human decisions involving scope, architecture, priorities, or project direction.

A GO means the Git-aware evidence review found no blocking discrepancy in its assigned scope. It does not itself authorize implementation or promotion.

## 7. Required Report

Return a substantive, evidence-based report with these sections:

1. **Task identification:** exact filename/path and reviewed revision.
2. **Reviewer and independence:** agent/model, creator relationship, and any overlap.
3. **Repository evidence:** repository, branch, HEAD commit, working-tree state, access method.
4. **Wiki/documentation evidence:** canonical locations and revisions/last-updated information inspected.
5. **Disposition:** GO / REVISE / STOP, with concise rationale.
6. **Codebase findings:** each claim checked, files/symbols inspected, evidence, and result.
7. **Wiki findings:** accurate/current material, stale or contradictory material, and code/wiki discrepancies.
8. **Project-need assessment:** whether the proposed work is needed and aligned with project goals and constraints.
9. **Task corrections:** mandatory corrections, optional improvements, and human decisions.
10. **Evidence limitations:** anything that could not be verified and why.
11. **Final recommendation:** whether the task can proceed to human final review or needs revision and another appropriate check.

For each finding include severity, task section or claim, exact evidence (paths and line references where practical), why it matters, and a specific recommendation. Do not report a PASS without identifying the evidence inspected.

## 8. Handoff After Git-Aware Review

The task creator or designated editor addresses findings in the draft. Material changes affecting scope, architecture, dependencies, safety, or acceptance criteria may require another independent review of the changed material.

After findings are addressed, the human reviews the revised task and consolidated review record. Only the human may authorize the designated final checker to perform the final readiness check and promotion under the canonical final-promotion procedure.

## Related Procedures

- `rules/TASK_REVIEW.md` — canonical review policy and stage ordering.
- `docs/reviews/REVIEW_AGENT_GUIDE.md` — initial web draft-review procedure.
- `docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md` — review package and dispatch instructions.
- `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md` — final readiness/promotion handoff.
