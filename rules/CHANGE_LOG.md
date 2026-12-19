# Significant Project Change History

**Applies to:** All project repositories using the agent-tasks workflow  
**Canonical policy:** `agent-tasks/rules/CHANGE_LOG.md`  
**Purpose:** Preserve a concise, evidence-based history of significant project changes—their motivation, decisions, outcomes, and verification—without turning every task into a changelog exercise.

## 1. Relationship to the project wiki

Project documentation has two complementary purposes:

- `<project-repo>/docs/wiki/` describes the application as it exists and is intended to operate now: purpose, architecture, dependencies, configuration, constraints, and reusable operational knowledge.
- `<project-repo>/docs/changes/` records selected significant changes over time: what changed, when and why, important decisions, what was verified, and what remains outstanding.

A change record is historical context, not the canonical source for current operating instructions. When a change alters current architecture, dependencies, configuration, behavior, or operations, update the relevant wiki page as well. Do not make readers reconstruct today's system by reading a sequence of historical entries.

See [WIKI.md](WIKI.md) for the required `docs/wiki/` location, index, and general documentation rules.

## 1a. Relationship to release notes and other changelogs

`docs/changes/` is an engineering history for maintainers; it is not automatically a user-facing release changelog. It complements rather than replaces an established `CHANGELOG.md`, release notes, version history, migration notes, or schema/data-format-specific changelogs. Preserve each existing artifact's purpose and update the appropriate one when the task and project convention call for it. Do not create competing records or duplicate the same content across systems without a clear reason.

## 2. When a change record is warranted

Create a dated change record when the work produces a significant, durable change or captures rationale that future maintainers are likely to need. Examples include:

- Framework, language, runtime, or substantial dependency upgrades.
- Architecture, data model, integration, or major behavior changes.
- Deployment, infrastructure, hosting, or operational model changes.
- Security, privacy, or significant reliability changes.
- Major bug fixes where the root cause, trade-offs, or prevention guidance matter beyond the task.
- Significant migration, replacement, or retirement work.

Usually do not create a record for routine maintenance, small isolated fixes, formatting, documentation-only corrections, or work whose useful outcome is fully represented by the current wiki and ordinary task completion record.

Use judgment. A task's size alone does not determine significance. Do not create a change record simply to satisfy a checklist or preserve every investigation artifact.

## 3. Location and organization

When a project has its first qualifying change, create:

```text
docs/
├── wiki/
│   └── README.md
└── changes/
    ├── README.md
    └── YYYY-MM-DD-short-description.md
```

- Use `docs/changes/` for significant historical change records.
- Create `docs/changes/README.md` as the index when the directory is first needed.
- Use the date the significant change was completed for the filename (`YYYY-MM-DD-short-description.md`), not the later date someone happens to document it. If the completion date cannot be established, do not guess; use an explicitly qualified/unknown date convention only if the project already defines one, or ask the project owner.
- Keep the root project `README.md` linked to `docs/wiki/README.md`. The wiki index should link to the changes index once `docs/changes/` exists.
- Do not create an empty changes directory or index merely because the policy exists.
- Do not put investigation scratch files, raw logs, temporary comparisons, or task reports in `docs/changes/`. Store those in their established task/report locations unless they are deliberately transformed into a durable historical record.

## 4. Recommended entry content

Keep each record proportionate to the change. Include the sections that add value; do not fill sections with boilerplate.

1. **Date and scope** — date, affected application/subsystems, and relevant task, release, or commit references.
2. **Starting state** — relevant versions, behavior, configuration, or problem before the change.
3. **Motivation** — why the work was needed and the problem or risk it addressed.
4. **Decisions and rationale** — material choices, alternatives, constraints, and trade-offs.
5. **Changes made** — what actually changed, distinguishing completed work from proposed, deferred, or abandoned work.
6. **Verification** — checks performed, environment and version context where useful, and results supported by evidence.
7. **Follow-up** — unresolved questions, known limitations, monitoring, or later work.

Use links to relevant tasks, pull requests, commits, source files, and current wiki pages when available. Avoid duplicating large technical explanations that belong in the wiki.

## 5. Evidence and historical accuracy

- Separate **completed**, **proposed**, **deferred**, and **not performed** work.
- Distinguish verified results from assumptions, expectations, and untested claims.
- Do not invent dates, versions, decisions, test results, approvals, or deployment status.
- Record the evidence basis where a statement may otherwise be difficult to verify.
- Identify the environment tested; local success does not establish staging or production verification.
- Preserve the historical context accurately, but do not present obsolete versions or procedures as current.
- If a record is corrected later, make the correction clear rather than silently rewriting history in a misleading way.

## 6. Completion workflow

For each authorized task:

1. Consider whether the outcome meets the significance criteria in Section 2.
2. If warranted, create or update the relevant dated record under `docs/changes/`.
3. Update the current wiki pages for any durable facts or procedures that changed.
4. Update `docs/changes/README.md` and `docs/wiki/README.md` when adding, renaming, or retiring records.
5. Verify links, paths, dates, and claims against available repository and test evidence.
6. Mention the change-record decision in the task completion report: give the path when created or updated, or briefly state **not applicable** when no record is warranted. Identify the wiki pages updated, or state that none required changes. If relevant historical facts could not be verified, call that out rather than presenting them as established.

Do not treat an unchecked documentation checkbox as an automatic blocker when no change record is warranted. State briefly in the completion report that a record was not applicable when the decision might otherwise be unclear.

## 7. Ownership and scope

Agents should create and maintain change records as part of authorized task work when these criteria are met. This policy does not authorize implementation, deployment, release, commits, or changes outside the task's approved scope. Follow the task, project guidance, and [GUARDRAILS.md](GUARDRAILS.md) for authority and execution boundaries.

If a project already has an established changelog or release-note convention, inspect it and follow that convention rather than creating a competing history system. If the existing convention materially conflicts with this policy or the appropriate location is unclear, document the conflict and ask the project owner before restructuring it.
