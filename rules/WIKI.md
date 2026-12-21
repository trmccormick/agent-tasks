# Project Wiki and Durable Knowledge Rules

**Applies to:** All projects using the agent-tasks workspace  
**Owner:** Human project owner; agents maintain documentation within authorized work  
**Purpose:** Keep durable project knowledge discoverable, accurate, and separate from short-lived execution records.

## 1. Authority and purpose

Every project repository must have a durable documentation home at `docs/`, with its wiki always located at `docs/wiki/`. The wiki is the primary home for durable project knowledge and must exist even when it initially contains only its index and a small baseline. This fixed location leaves the rest of `docs/` available for other project documentation—such as architecture decision records, operational runbooks, design specifications, API notes, migration plans, and generated/reference material—so related documentation lives together. The wiki records the context future contributors and agents need without reconstructing decisions from old chats, tasks, or session reports.

Depending on the project, durable knowledge may include:
- Project purpose, users, boundaries, and current lifecycle or migration/retirement context.
- Intended architecture, major components, data flows, interfaces, and design rationale.
- Technical decisions, constraints, dependency rationale, and configuration conventions.
- Operational and development procedures expected to be reused.
- Verified technical facts, known issues, recurring failure modes, and troubleshooting guidance.
- Important unresolved questions, explicitly labeled as unresolved rather than presented as decisions.
- Links to authoritative source files, relevant tasks, reports, and external references.

The wiki describes durable knowledge and intent; it is not a task queue, session diary, or duplicate of source code. Code and runtime evidence establish what is currently implemented or observed. The wiki records intended design and verified explanations. When they disagree, document the discrepancy and seek direction; do not silently change either to make them agree.

**Repository boundary — GalaxyGame and galaxy-game-ui:** `agent-tasks` is the internal work-tracking and agent-orchestration workspace. It owns task files, review queues, planning records, status tracking, and agent handoffs; it is not part of either application's documentation architecture. The `docs/wiki/` trees in the `galaxyGame` and `galaxy-game-ui` repositories must not link to, name, or otherwise reference the `agent-tasks` repository or its paths. Keep each project wiki self-contained and focused on durable project knowledge. Tasks and handoffs may link to relevant project wiki pages; the direction must not be reversed. Do not add task-management links or references to a project wiki as a shortcut for locating work records.

## 2. Wiki-first workflow

Before planning, reviewing, or implementing project work:

1. Read the project's startup guidance and open `<project-repo>/docs/wiki/README.md`; this is the required wiki index and canonical entry point. If the directory or index is missing, create `docs/wiki/` and its `README.md` as a routine documentation bootstrap within the project repository—do not ask whether a wiki should exist.
2. Consult the wiki pages relevant to the task's subsystem, dependencies, configuration, and operational context. If the wiki has not yet accumulated relevant pages, record verified baseline knowledge there as appropriate. Follow task links and the project's documented index.
3. Compare relevant claims with the current repository and available runtime evidence. Treat stale or unverified wiki statements as leads to check, not proof of current implementation.
4. Link relevant canonical pages from the task or handoff. Do not copy their background material into the execution record.
5. During and after authorized work, identify whether verified findings, decisions, or changed procedures are durable and reusable. Update the relevant wiki page when warranted.
6. Consider whether the work warrants a historical change record under [CHANGE_LOG.md](CHANGE_LOG.md); if so, create/update it and its indexes.
7. Verify the documentation change, update indexes or cross-links where needed, and mention changed pages and any applicable change record in the completion/handoff report.

Routine factual documentation updates within task scope do not require separate human approval. A new architectural direction, policy, material design decision, or change to intended behavior remains subject to applicable human approval gates.

## 3. What belongs where

| Information | Canonical home |
|---|---|
| Durable architecture, design intent, rationale, technical knowledge, reusable operations | `<project-repo>/docs/wiki/` |
| Project documentation index and links to wiki and other documentation | `<project-repo>/docs/wiki/README.md`, linked from root `README.md` |
| Other substantial project documentation (ADRs, runbooks, specifications, migration plans, references) | `<project-repo>/docs/` outside `docs/wiki/`, indexed from the wiki README |
| Cross-project governance and reusable agent workflow | `agent-tasks/rules/` |
| Project-specific startup, environment, and session conventions | Project `SESSION_GUIDANCE.md` and project README |
| Objective, bounded scope, dependencies, acceptance criteria, targeted checks, handoff | Thin task file |
| Temporary investigation, audit results, test output, session synthesis | Established task-management reports/summaries location |
| Current implementation and actual configuration | Project source/configuration, verified against runtime where relevant |
| Significant historical changes and their rationale, decisions, and verification | `<project-repo>/docs/changes/` when warranted; indexed from its README and the wiki index |
| Historical decisions no longer current | Concise decision/history record or wiki history section, with current status clear |

Use the fixed `<project-repo>/docs/wiki/` location in every project repository. Do not place the wiki at the repository root, under `docs/` with another name, or in a separate parallel knowledge base. Create `docs/wiki/README.md` if absent. Keep other documentation under `docs/` alongside (but outside) the wiki, and link/index it from `docs/wiki/README.md`. The repository-root `README.md` must link to `docs/wiki/README.md` as the documentation entry point and may also link directly to key documentation pages. Do not scatter project documentation across ad hoc root-level files.

Do not create ad hoc root-level README, plan, status, inventory, reference, or troubleshooting files in an application repository. First determine whether the information belongs in an existing wiki page, project guide, task-management report, or another established source. Follow repository conventions and explicit task scope.

## 4. Significant change history

When authorized implementation work makes a meaningful application update—code, dependencies, runtime, configuration, integration, security, data/import behavior, or operations—a dated summary under the project's `docs/changes/` is the standard closeout expectation. This applies to maintenance of WVU/Samvera applications even when no formal release or deployment is being performed. The record is engineering history, not release notes. Small mechanical fixes, planning/review-only work, and routine wording corrections may be marked not applicable. Follow [CHANGE_LOG.md](CHANGE_LOG.md) for the record structure, evidence standards, and indexing. Update the current wiki separately when durable current-state knowledge or procedures change. Do not preserve temporary investigation artifacts as permanent history or create empty change-log directories.

## 5. Keep tasks and handoffs thin

Task files are execution contracts, not project knowledge bases. They should contain only what is needed to perform and verify the particular increment:
- One actionable objective and bounded scope.
- Dependencies and prerequisites.
- Verified entry points and relevant exclusions.
- Measurable acceptance criteria and targeted verification.
- Links to relevant wiki pages and evidence.
- Required handoff or completion information.

Put reusable background, architecture, rationale, technical inventories, and detailed procedures in the wiki. Do not paste whole wiki sections into tasks, handoffs, or session guidance. If a task discovers durable knowledge, update the wiki and leave a concise task note linking to it. If knowledge is not yet verified or is task-specific, keep it in the task report and label its evidence status.

## 6. Documentation quality and maintenance

- Every project repository keeps `docs/wiki/README.md` as the wiki index and documentation directory index. It links to the wiki's subject pages and to other substantial documentation under `docs/`.
- The root `README.md` links to `docs/wiki/README.md` so contributors can discover the wiki and the rest of the documentation from the main project README.
- Prefer updating the existing relevant page over creating a near-duplicate page.
- Keep indexes and cross-links current when pages are created, renamed, moved, or retired.
- Use clear titles and stable, descriptive filenames consistent with project conventions.
- Distinguish intended behavior, observed behavior, verified facts, assumptions, proposals, and unresolved questions.
- Include dates or version/commit context when a fact can become stale; remove or qualify obsolete statements rather than allowing conflicting guidance to accumulate.
- Cite exact source paths, configuration keys, commands, or evidence where they help a future maintainer verify a statement.
- Keep executable checklists and prompts in their designated operational guides; the wiki may explain their purpose and link to them, but must not create a competing copy.
- Do not turn the wiki into a chronological transcript. Summarize durable outcomes and preserve history only when it explains a current constraint or decision.

## 7. Legacy applications and migration/retirement

For applications being maintained only until migration, replacement, or retirement, keep documentation proportionate to that lifecycle. The wiki should preserve practical knowledge needed to operate, troubleshoot, validate, and safely migrate the existing system—not become an invitation to design a long-term modernization roadmap or document every historical detail.

Prioritize:
- What the application does and which systems/data it depends on.
- The minimum verified local and deployed operating/configuration model needed for maintenance.
- Import, export, migration, backup/restore, and validation procedures that are actually used or required.
- Known constraints, recurring operational failures, and dependencies whose necessity has been verified.
- Migration destination, ownership/boundaries, data or behavior that must be preserved, and known gaps that affect transition.

Do not assume a dependency is required because a sibling application uses it. Record evidence for actual use and distinguish confirmed requirements from items still under investigation. Avoid broad dependency removal or modernization solely to make a legacy application cleaner; such changes require a scoped task and applicable review/approval.

As migration progresses, update the wiki with verified outcomes and remaining operational constraints. Once the application is retired, preserve only knowledge still useful to the migration record, successor system, or future maintenance; do not leave stale operational instructions presented as current.

## 8. Ownership and escalation

Agents are responsible for consulting relevant documentation and keeping it accurate when authorized work produces verified durable knowledge. The human project owner retains authority over material design decisions, policy, scope, and changes to the fixed documentation convention. Creating the standard `docs/wiki/` directory and index, and adding routine links from the root README, is required workflow bootstrap—not a discretionary documentation-structure change.

Stop and ask when:
- The repository contains conflicting documentation conventions or an existing authoritative system that appears to conflict with the required `docs/wiki/` location.
- Two sources make conflicting claims about intended behavior or a material decision.
- A proposed update would change architecture, policy, scope, or intended behavior without authorization.
- Evidence is insufficient to distinguish a current fact from an assumption.
- Requested documentation would duplicate or conflict with an established authoritative source.

See [GUARDRAILS.md](GUARDRAILS.md) for universal authority, task, and execution rules. This document defines the reusable wiki-maintenance workflow; it does not override those rules or project-specific documentation conventions.
