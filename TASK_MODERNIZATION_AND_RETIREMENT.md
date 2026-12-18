# Legacy Task Modernization, Decomposition, and Retirement

**Applies to:** All projects using this agent-task workspace  
**Owner:** Human + planning/strategist role  
**Purpose:** Preserve valuable intent while replacing stale, oversized, or poorly specified tasks with a current, reviewable plan.

## Governing principle

A legacy task is evidence of an intended outcome, not a specification that must be preserved. Do not merely polish its existing structure or carry its old scope forward. Recover the core intent, reassess it against current project priorities, authoritative documentation, and verified implementation, then create the smallest useful plan that can be executed reliably.

The desired shape is **one coherent goal, documented in the project wiki and tracked by appropriately sized tasks**. A task may remain single when it is already clear, bounded, and independently verifiable. Decompose when work combines materially different deliverables or genuine dependencies. Do not turn every research question, decision, or future possibility into an implementation task. Keep approved but undispatched work in backlog; `active/` means work has actually been dispatched and started.

## Modernization workflow

1. **Triage the original.** Read the task, its history and relevant handoffs/reviews. Determine whether its goal is still wanted and relevant. Check current project status, active work, authoritative wiki/design docs, and source code where repository access is available.
2. **Recover and validate intent.** State the enduring goal separately from obsolete assumptions, implementation proposals, file paths, and outdated sequencing. Record conflicts and unresolved questions; do not silently reconcile them.
3. **Update authoritative documentation first.** Follow [`rules/WIKI.md`](rules/WIKI.md) and the project's established wiki/documentation conventions. Where intended design is valid but undocumented or stale, update the canonical source before drafting implementation tasks. Keep durable design, rationale, architecture, technical facts, reusable operating procedures, and migration/retirement context there. Task files remain thin execution records: link to relevant wiki pages and evidence, and include only the task-specific objective, scope, dependencies, verified entry points, acceptance criteria, targeted checks, and handoff. Do not duplicate whole design documents or speculative implementation detail in tasks.
4. **Choose the right planning route.** Use a capable web-based model for external research, broad synthesis, requirements clarification, option analysis, and architecture/design planning when asking Qwen to discover or resolve these issues would be inefficient or ambiguous. Use repository-aware local research to verify actual paths, interfaces, conventions, and implementation constraints. A web model without repository access must not be treated as source-code verification.
5. **Decompose around deliverables and dependencies.** Create multiple tasks when that makes execution clearer. Each task should have one primary outcome, a bounded scope, known inputs/interfaces where possible, ordered steps, explicit exclusions, measurable acceptance criteria, targeted verification, and a handoff to dependent work. Keep a parent/goal reference or common goal identifier so the tasks remain one coordinated effort. Do not split mechanically or create artificial task overhead.
6. **Create thin replacement tasks in `tasks/backlog/drafts/` only when there is actionable work to track.** Every replacement starts with `status: draft` and follows the current task template. Link the authoritative wiki pages, verified evidence, and original task. Keep proposed or not-yet-ready work in drafts or decision notes; do not manufacture implementation tasks for unresolved design questions. A draft must not be moved directly to approved backlog or dispatched.
7. **Supersede the original.** Move the old task to `tasks/superseded/` (preserving its filename/history where practical) and update its status/metadata to `superseded`. Add a concise supersession note: why it was retired, what core intent was retained, links to all successor drafts, and any intent explicitly dropped or deferred. Do not mark it completed; superseded is a distinct lifecycle state.
8. **Review and promote replacements normally.** Submit actionable drafts through the standard independent review process. After reviewing the consolidated draft and findings, the human authorizes the final readiness check by sending the revised task to the designated final checker with the final-promotion prompt. That handoff authorizes promotion on PASS; no second approval is required. The checker verifies the readiness checklist and paths, fixes safe in-scope defects, and moves a passing task to `tasks/backlog/current/` by default (or an established documented workstream folder). A failed or unverifiable item leaves the task in drafts. Superseding the old task does not approve its replacements.
9. **Update tracking and preserve traceability.** Update the project's status/index and relevant handoff or modernization summary so the relationship between the original goal, canonical wiki updates, verified findings, superseded task, successor drafts, review state, and next action is discoverable. Keep work in backlog until a human explicitly dispatches it; move a task to `active/` only at dispatch/start of execution, not merely because it is approved or being considered.

## Task sizing and agent fit

### Qwen/local implementation work

Qwen performs best when the task is concrete and bounded. Give it a clear plan rather than asking it to solve an open-ended architecture problem while implementing. Prefer small sequential tasks with explicit prerequisites and handoffs. Identify relevant source paths and interfaces when verified; specify what to inspect when they are not yet known. Avoid combining broad research, design decisions, implementation, documentation, and end-to-end validation in one Qwen assignment.

Do not assume every subtask should be assigned to Qwen. If a task still requires substantial independent research, product/design judgment, or architectural synthesis, route that work to an appropriate web-based model or domain expert first, then have repository-aware work validate the plan before implementation.

### Web-based model work

Use web-based models where their strengths are material: research, comparison, design synthesis, requirement clarification, decomposition, risk analysis, and preparing an implementation plan. Supply verified repository findings and canonical wiki references when available. Clearly label any source-code assumptions they cannot independently verify.

### Review and approval

Reviewers assess the draft task(s) for intent preservation, scope, clarity, dependencies, architecture fit, agent fit, and verifiability. A GO on one draft does not approve sibling drafts. Human approval remains required for lifecycle movement and dispatch under the normal guardrails.

## Superseded task retention and cleanup

The `superseded/` directory is a transition and audit record, not a permanent archive of every historical task.

- **GalaxyGame working retention standard:** review ordinary completed task files and ordinary session/research summaries after 180 days (six months). Conduct a lightweight housekeeping review quarterly. This is a review threshold, not an automatic deletion date.
- Preserve architectural decisions, durable design intent, verified technical findings still relevant to the project, and material rationale in canonical wiki pages or concise decision records. These durable records do not expire on the six-month schedule.
- **Legacy knowledge-harvesting exception:** records created before the wiki became the authoritative knowledge source must not be bulk-deleted or retired solely because they are old. Inventory and review them for missing requirements, decisions, technical discoveries, constraints, unresolved issues, and lessons. Harvest useful information into the wiki before deciding whether the source record can be retired.
- A completed task or summary may be removed from the working tree only after its useful information and required completion evidence are preserved elsewhere, or after review establishes that it has no continuing value.
- Keep a superseded task while it is needed to explain successor work, preserve a material decision/rationale, support an active review, or resolve an outstanding dependency.
- At each scheduled maintenance review, identify superseded tasks whose successor tasks have been reviewed and whose rationale is already preserved in canonical documentation or a concise modernization record.
- Once no active workflow or historical need depends on the old task, remove it from the working task repository. Preserve only the useful information: core intent, reason for supersession, successor links, and decisions that are not already documented elsewhere.
- Do not retain duplicate technical specifications merely for completeness. Canonical wiki pages and concise decision/history records are the long-term sources; obsolete task bodies are disposable.
- Do not delete a task that is still referenced by an active task, unresolved review, open dependency, or project decision without first repairing those references.
- Cleanup is a deliberate maintenance action by the human/planning owner, not an executor's incidental cleanup. Inventory first, propose bounded batches, obtain human approval, and record what was retired in the maintenance log.

Age alone is never sufficient grounds for deletion. The 180-day threshold triggers review, not automatic removal.

## Required links and traceability

A modernization record should make it possible to answer:

- What was the original goal?
- What was retained, changed, deferred, or dropped?
- Which wiki pages now hold the authoritative design?
- Which draft tasks replace the original, and in what dependency order?
- What review/approval state does each replacement have?
- When can the superseded task be safely removed?

## Stop conditions

Stop and ask for direction rather than creating replacement tasks when the original goal is no longer wanted, conflicts with a locked decision, depends on unresolved product direction, duplicates active work, or cannot be separated from a larger decision that has not been made. Record the disposition as obsolete, deferred, or awaiting decision rather than manufacturing work to preserve the old task.
