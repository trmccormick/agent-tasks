# Significant Project Change History

**Applies to:** All project repositories using the agent-tasks workflow  
**Canonical policy:** `agent-tasks/rules/CHANGE_LOG.md`  
**Purpose:** Maintain a concise, evidence-based engineering history of meaningful application updates—their motivation, decisions, outcomes, and verification. This is routine project-maintenance documentation, not a release-management process.

## 1. Relationship to the project wiki

Project documentation has two complementary purposes:

- `<project-repo>/docs/wiki/` describes the application as it exists and is intended to operate now: purpose, architecture, dependencies, configuration, constraints, and reusable operational knowledge.
- `<project-repo>/docs/changes/` records selected significant changes over time: what changed, when and why, important decisions, what was verified, and what remains outstanding.

A change record is historical context, not the canonical source for current operating instructions. When a change alters current architecture, dependencies, configuration, behavior, or operations, update the relevant wiki page as well. Do not make readers reconstruct today's system by reading a sequence of historical entries.

See [WIKI.md](WIKI.md) for the required `docs/wiki/` location, index, and general documentation rules.

## 1a. Relationship to releases and other changelogs

`docs/changes/` is an engineering history for maintainers, not a release log. It is useful even when a project does not publish formal releases—particularly WVU/Samvera applications that receive ongoing maintenance while awaiting migration or retirement. A change record does **not** imply a release, deployment, version tag, production promotion, or user-facing announcement. Record deployment/production status only when it was explicitly in scope and directly verified.

It complements rather than replaces an established `CHANGELOG.md`, release notes, version history, migration notes, or schema/data-format-specific changelogs. Preserve each artifact's purpose and do not create competing records or duplicate content without a clear reason. Do not invent release numbers, release dates, or release headings for engineering-history entries.

## 2. When a change record is warranted

**Default expectation:** For application implementation work, create a dated change record when the task changes application code, dependencies, runtime/framework versions, configuration, data/import behavior, integrations, security posture, or operational procedures in a way that a future maintainer would benefit from understanding. This includes maintenance and modernization work on WVU/Samvera legacy applications, even when no formal application release is planned. The record is an engineering summary of the work completed; it does not mean that the application was released, deployed, tagged, or promoted.

Create a record for these meaningful updates and decisions. Examples include:

- Framework, language, runtime, or substantial dependency upgrades.
- Architecture, data model, integration, or major behavior changes.
- Deployment, infrastructure, hosting, or operational model changes.
- Security, privacy, or significant reliability changes.
- Major bug fixes where the root cause, trade-offs, or prevention guidance matter beyond the task.
- Significant migration, replacement, or retirement work.

Usually do not create a record for task planning/review without implementation, formatting-only edits, routine typo or wording corrections, small mechanical changes with no durable rationale, or work whose useful outcome is fully represented by the current wiki and ordinary task completion record. For documentation-only work, use judgment: create a record when it establishes or materially reorganizes durable project knowledge; do not create one for routine wiki maintenance.

Use the value to future maintainers—not task size or release status—as the test. A coherent task or related batch of changes normally gets one dated record; do not create one file per commit or preserve every investigation artifact. If no record is warranted, state **not applicable** and why in the completion report.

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

For each authorized implementation task:

1. Determine whether the task produced a meaningful application update under Section 2. For code, dependency, runtime, configuration, integration, security, data/import, or operational changes, a concise `docs/changes/` record is the default expectation.
2. If warranted, create or update the relevant dated record under `docs/changes/`. Summarize the coherent task outcome, not every commit. Clearly separate implemented work from deferred/proposed items.
3. Update the current wiki pages for any durable facts or procedures that changed.
4. Update `docs/changes/README.md` and `docs/wiki/README.md` when adding, renaming, or retiring records.
5. Verify links, paths, dates, and claims against available repository and test evidence.
6. Mention the change-record path in the task completion report, or state **not applicable** with a brief reason. Identify wiki pages updated, or state none. Flag material historical facts that could not be verified.

A record is part of the normal documentation closeout for qualifying implementation work, but it does not authorize extra implementation, release, deployment, commit, or push activity. If no record is warranted, document that decision rather than creating a low-value entry.

## 7. Ownership and scope

Agents should create and maintain change records as part of authorized task work when these criteria are met. This policy does not authorize implementation, deployment, release, commits, or changes outside the task's approved scope. Follow the task, project guidance, and [GUARDRAILS.md](GUARDRAILS.md) for authority and execution boundaries.

If a project already has an established changelog or release-note convention, inspect it and follow that convention rather than creating a competing history system. If the existing convention materially conflicts with this policy or the appropriate location is unclear, document the conflict and ask the project owner before restructuring it.
