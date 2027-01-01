# GalaxyGame Review-Queue Cleanup and Draft Consolidation

**Type:** Recurring project workflow  
**Applies to:** Ongoing GalaxyGame planning and documentation-consolidation sessions  
**Location:** `agent-tasks/projects/galaxyGame/workflows/`  
**Purpose:** Preserve continuity across sessions while progressively turning the historical review queue and legacy review tasks into a small, coherent set of durable wiki knowledge, bounded draft proposals, explicit owner decisions, and accurately maintained tracking records.

This is an operating workflow, not a project design rule, a formal task-review policy, or dispatch authorization. It is supported by `rules/WIKI.md` for documentation placement, `workflows/task-review/REVIEW_WORKFLOW.md` for the recommended cross-project review process, and `rules/GUARDRAILS.md` for mandatory authority and safety constraints; those remain authoritative where applicable.

## 1. Intended outcome

The work is a continuing cleanup and consolidation process, not a one-session sweep and not a new implementation backlog.

Over successive sessions:

- Process the oldest outstanding entries in `projects/galaxyGame/NEEDS_REVIEW.md` first.
- Process legacy tasks already in Review so each receives a clear, evidence-based disposition and does not unnecessarily return to the same review queue.
- Move durable, reusable design intent, decisions, and verified explanations into the appropriate GalaxyGame wiki pages.
- Keep actionable proposed work in focused task drafts, grouped by workstream.
- Keep each draft-group `README.md` current, including recommended dispatch order/priority and dependencies.
- Retire obsolete, duplicated, or materially drifted tasks as superseded, preserving useful history and explaining the disposition.
- Keep the active review queue short and limited to decisions or reviews genuinely waiting now.

The desired end state is not an empty queue at any cost. Genuine owner decisions, independent reviews, local-data blockers, and evidence gaps remain visible until resolved.

## 2. Startup and continuity

At the start of each session assigned to this workflow:

1. Read this workflow and the applicable project startup guidance.
2. Verify that `agent-tasks` is on `main`, and record its HEAD and working-tree state. This repository is main-only: never create or use a working, planning, review, or feature branch for `agent-tasks`. If the checkout is not on `main`, stop and report it before making changes. Verify the GalaxyGame checkout and evidence access separately when source/wiki validation is needed. Do not assume local access from prior sessions.
3. Read the current `NEEDS_REVIEW.md`, relevant review-task inventory, project status snapshot, project-tracking draft/README, and only the canonical workstream READMEs and drafts needed for the next oldest item.
4. Consult the active GalaxyGame wiki for current owner-confirmed intent. Consult frozen material under GalaxyGame `/docs` as historical/reference evidence when useful. Keep these evidence classes distinct:
   - owner-confirmed current intent and decisions;
   - durable wiki documentation;
   - frozen historical documentation;
   - draft proposals and unapproved options;
   - current source/runtime evidence;
   - reported or historical findings not freshly verified.
5. Resume from the oldest unresolved queue entry or oldest unprocessed Review task. Use existing handoffs and records for continuity, but verify current repository state before relying on them.
6. Do not restart broad research already captured in a canonical draft or report. First locate and assess existing material.

A fresh chat/session is not an end-of-day closeout. Create one dated handoff and one next-session prompt at actual workday closeout, not merely because context or sessions changed.

## 3. Processing order and connected investigation

Use oldest-first ordering to choose where to begin, unless a concrete dependency or owner instruction justifies a documented exception:

1. Start with the oldest outstanding `NEEDS_REVIEW.md` entry.
2. Trace that area of work across the project, including related queue entries, existing Review tasks (starting with the oldest unprocessed Review task where relevant), completed tasks, canonical drafts, workstream READMEs, wiki pages, frozen `/docs` material, source/implementation evidence, and prior reports or review findings.
3. Reconstruct the current state and disposition the connected work as a coherent area—not as isolated queue rows.
4. As the investigation proceeds, update the appropriate durable wiki knowledge, refine or create the right grouped draft proposals, reconcile affected Review tasks and queue entries, and maintain workstream READMEs. These are concurrent parts of the investigation and disposition, not later phases to postpone until every queue entry has been processed.
5. Continue to the next oldest unresolved queue entry, using the connections and findings already established. Process existing Review tasks oldest first as a standing ordering constraint, while allowing related tasks to be investigated together when that is necessary to understand and settle the work.
6. Update indexes and status records as needed to make the progressively reconciled result discoverable and current.

Oldest-first determines the starting point and prevents older historical items from being continually bypassed. It does **not** require investigating each entry in isolation or finishing every queue row before touching its related documentation and drafts. Do not jump to newer or more interesting work merely because it is easier. Follow dependencies and cross-links far enough to understand the whole relevant area, and record a traceable disposition for every original entry and affected Review task.

## 4. Queue entries are investigation starting points

A `NEEDS_REVIEW.md` entry points to an area of work or something that needs investigation. It is an entry point into review—not an implementation task, a statement of current project state, or proof that the original concern remains unresolved. The entry alone does not establish whether work is still proposed, already implemented, completed through another task, superseded, or waiting on a decision. Older entries may have been addressed elsewhere and simply need evidence-led verification.

For each starting entry, identify its exact source and trace its references and relationships. Investigate enough of the connected area to reconstruct what happened and what is true now. Depending on the subject, this can include:

- current code, data, assets, configuration, and implementation evidence (audit only within this workflow's standing boundaries);
- completed tasks and their outcomes;
- existing tasks in Review, including prior review findings and revision history;
- backlog tasks and existing drafts, including grouped workstream READMEs;
- active wiki pages and relevant frozen documentation under GalaxyGame `/docs`;
- historical reports, test results, review artifacts, and other cited evidence.

Do not assume any one source is complete or authoritative for every question. Distinguish owner-confirmed intent, current documented design, frozen historical material, proposals, implementation evidence, and reported-but-not-reverified findings. Identify disagreements, stale claims, missing evidence, and owner decisions explicitly.

Related queue entries and tasks may need to be investigated together. One queue entry may lead to several deliverables; several entries may converge on one coherent workstream; an entry may already be resolved; or it may require refinement of an existing draft rather than a new one. Do not mechanically create one draft per entry. Consolidate the findings into the smallest coherent set of destinations and proposals that preserves all necessary scope and traceability.

For every original queue entry and affected Review task, record a clear, evidence-based disposition and link it to its canonical destination(s). Once reviewed and processed, it should not need to be revisited unless new evidence, changed implementation, or owner direction materially changes the situation.

## 4A. Refreshing an entry that needs further review

When investigation shows that an area still needs preparation or refinement, do not leave the original stale queue entry in place unchanged. Replace it with a current, concise review entry that reflects the research completed so far and precisely identifies the remaining work. The original wording does not need to be copied into a separate archive merely because the active entry is being refreshed. Preserve useful findings, decisions, links, evidence, and any necessary provenance in the refreshed entry or the canonical wiki, draft, task, or workstream record where they belong.

The refreshed entry should:

- summarize the current understanding established by the investigation, distinguishing verified facts from reported findings, proposals, and unresolved questions;
- link to the canonical task or draft, relevant wiki pages, workstream README, and supporting evidence;
- state exactly what still needs review, clarification, validation, or refinement, and why it cannot yet be completed;
- identify the next useful action or the specific owner decision/evidence needed;
- avoid repeating research already completed or implying that the original concern is still accurate when evidence has changed.

This is a replacement of the queue record, not a claim that the underlying work is resolved. The refreshed item remains active for later refinement. **Remove the original entry from the active queue and append the refreshed entry at the very end of `NEEDS_REVIEW.md`** (after all existing active entries). Do not edit the stale entry in place, leave both versions active, or place the replacement beside the original. Carry forward only the information needed to understand the current state and trace the investigation: useful findings, relevant decisions, canonical links, and supporting evidence. Do not create a separate archive copy solely to preserve the old wording. Use a dated entry and links sufficient to identify the investigation and its canonical destinations. It will be considered in the queue's subsequent oldest-first review order using the project's established date convention. Keep the active queue focused on current state and remaining work.

## 5. Evidence-led disposition of connected work

After reconstructing the current state, choose and record the appropriate disposition for each queue entry and affected task. Separate verified facts, reported claims, owner intent, assumptions, proposals, and unresolved questions.

Choose and record the appropriate disposition:

- **Wiki + thin draft:** Move durable design/technical context into the canonical wiki. Keep a small draft only for the remaining actionable work, decisions, acceptance criteria, and links to the wiki.
- **Existing draft:** Reuse and refine the canonical draft if it already covers the work. Update the relevant group README; do not create a duplicate.
- **Split draft:** Divide a proposal when it contains independent deliverables, distinct dependencies, or work too large for one Qwen assignment. Keep each resulting task bounded and independently understandable.
- **Owner decision:** Retain a concise active question only when a specific owner decision is still needed. Link the relevant wiki and draft context.
- **Independent review / validation:** Retain an item only while a named review stage or evidence check is genuinely outstanding. A reviewer GO is not owner approval; repository-aware validation is distinct from supplied-package review where required.
- **Deferred:** Remove work that is explicitly not currently awaiting review from the active queue. Preserve it in the appropriate workstream README or deferred archive with its reason and revisit condition, if any.
- **Resolved:** Move the complete entry to the dated resolved archive only when resolution is evidenced or owner-confirmed.
- **Superseded:** Move a task to the established superseded location when it is obsolete, duplicated, replaced by a better-scoped successor, or has drifted materially from current project intent. Record why and link successors or replacement documentation. Do not use superseded as a synonym for merely deferred.
- **Unverified / blocked:** Preserve the narrow evidence gap and identify the exact source, local data, access, or verification needed. Do not infer resolution from missing tracked files, old test reports, or the existence of a draft.

Do not mark an item complete merely because a draft exists, a reviewer said GO, or code appears to have changed. Respect the task's actual lifecycle and required review/approval gates.

## 6. Wiki and task separation

Use the GalaxyGame wiki for durable knowledge: confirmed design intent, architecture, rationale, stable technical explanations, reusable operational guidance, and clearly labeled unresolved design questions.

Use task drafts for proposed work: objective, bounded scope, dependencies, acceptance criteria, evidence/checks, risks, and handoff requirements. Keep them thin by linking to canonical wiki pages rather than repeating long design explanations.

Do not put the agent-tasks queue, task paths, review status, or dispatch plans into the GalaxyGame wiki. The project wiki must remain self-contained. Work-tracking records may link to project wiki pages.

Do not convert an unapproved proposal or historical document into current owner intent. When current wiki intent, frozen documentation, draft proposals, and implementation disagree, record the discrepancy and preserve its evidence; do not silently reconcile them.

## 7. Simple, implementable Qwen draft proposals

Qwen is the intended likely implementation agent for these drafts, but assignment is not automatic and agent choice remains subject to actual access, capability, and human direction. The target is a simple, bounded task that Qwen can pick up and implement without having to guess what the owner wants or invent missing requirements.

This standard governs the **entire review and preparation lifecycle**, not only the final act of writing a new draft. Apply it when inspecting existing tasks in Review, revising backlog tasks, consolidating duplicate or overlapping proposals, splitting oversized work, and deciding whether a draft is ready to be retained as an implementation proposal. Reviewers should actively refine task descriptions and acceptance criteria against the available evidence and confirmed owner intent. Do not merely label a task vague, incomplete, or not ready and leave the problem unexplained: identify the exact ambiguity or missing requirement, resolve it when the evidence supports resolution, or record the precise owner decision/evidence blocker that prevents further refinement.

The work in this workflow is **preparation and cleanup only**. Its purpose is to leave the tracking system with accurate dispositions, durable design context, and a small, coherent set of implementation-ready proposals. It does not include carrying out the proposed implementation, running the proposed tests, or handing the tasks to Qwen. A task may be described as implementation-ready when its scope and verification are sufficiently explicit; that status is not approval, promotion, or dispatch authorization. Any later implementation and dispatch remain subject to the separate review and human-authorization process.

For every existing or newly consolidated implementation task, assess and refine the task itself against the requirements below. Preserve useful existing content, correct stale or contradictory instructions, remove irrelevant history from the execution body while retaining traceability, and link supporting context to canonical references. If a task cannot yet meet the standard, keep it in the appropriate planning/review state with a specific blocker rather than presenting it as ready.

Each implementation draft must be self-contained enough to execute. It should tell the implementer:

- **What to change and why:** one clear objective, the problem being addressed, and the intended observable behavior or result.
- **Where to work:** the known relevant files, classes, modules, endpoints, data structures, or subsystems. If exact locations need discovery, state the narrow search area and what evidence should identify the correct location.
- **What is in and out of scope:** explicit boundaries, including adjacent behavior that must not be changed.
- **What the expected behavior is:** concrete rules, inputs, outputs, state changes, edge cases, and error/validation behavior relevant to the task. Link to canonical wiki context rather than restating large design explanations.
- **What counts as done:** specific, observable acceptance criteria that can be checked, not vague instructions such as “make it work,” “improve handling,” or “ensure compatibility.”
- **How to verify it:** named targeted tests or checks, expected results, and any relevant setup/data requirements.
- **What must not be assumed:** dependencies, compatibility constraints, safety/data invariants, prerequisite decisions, and explicit stop conditions for any unresolved owner or architecture question.

Avoid leaving design choices disguised as implementation details. If a necessary behavior or decision is not established by owner intent, current design, or reliable evidence, resolve it before making the draft implementation-ready or isolate it as an explicit owner decision/blocker. Do not ask Qwen to infer product intent from scattered historical notes.

### Testable outcomes and RSpec

For backend code, RSpec should generally be the primary acceptance mechanism. State the relevant spec area or expected spec coverage where known, and describe the behavior the examples must prove. Acceptance criteria should be expressible as passing tests—for example, expected return values, persisted state, API responses, validation errors, side effects, or rejected invalid inputs. Include regression coverage for the behavior being corrected and important boundary cases. Prefer targeted RSpec execution for the affected area; identify broader checks only when justified by the change.

Do not prescribe RSpec mechanically where it is not the appropriate test layer. For frontend/UI work, data/content-only changes, or other non-backend work, name the appropriate observable verification instead. Never claim tests have passed in a draft; specify what the implementer must run and report.

### Task size and splitting

Prefer one coherent outcome that can be implemented and verified as one assignment. Split work when it spans independent systems, requires multiple unresolved owner decisions, combines research and implementation that should be separately reviewed, or cannot be validated as one coherent change. Do not split merely to create artificial task counts. Conversely, do not bundle unrelated changes into a large draft for convenience.

Research-only drafts should define one answerable investigation, its evidence boundary, and the decision or deliverable the research is meant to support. They must not imply implementation authorization.

## 8. Workstream README maintenance and dispatch recommendations

Every draft grouping that contains related work should have a `README.md` that makes the work discoverable and explains how the proposals relate.

Maintain, as applicable:

- the purpose and boundaries of the workstream;
- canonical wiki/design references;
- each current draft and its status;
- dependencies and required owner decisions;
- recommended dispatch priority/order, with a brief reason;
- which tasks can proceed independently or in parallel;
- what is blocked, deferred, superseded, or already completed;
- a reminder that drafts are not approved or dispatched.

Recommended dispatch priority is a planning recommendation, not authorization. Base it on project need, dependency order, risk reduction, enabling value, and readiness—not simply file age or the task's HIGH/MEDIUM label. Do not recommend dispatch while mandatory owner decisions or prerequisite reviews remain unresolved.

Keep README entries concise and link to the full draft. Avoid duplicating the task body or turning the README into another history log.

## 9. Session execution and closeout

Work incrementally and converge the project records as you go. For each connected area investigated, update its canonical wiki destination, the appropriate existing or new grouped draft(s), affected Review tasks, queue dispositions, and workstream README in the same planning pass where practical. Do not defer wiki and draft work to a later cleanup phase after the queue has been exhausted. Ensure every original entry remains traceable to its disposition and canonical destination(s), so the same audit is not repeated without new evidence or direction.

Before ending a session:

- verify each changed task/queue item has one clear disposition and a canonical destination;
- verify each affected workstream README points to the right drafts and gives current sequencing guidance;
- verify wiki changes are durable knowledge, not task tracking;
- verify no source asset, application code, or runtime data was changed unless separately authorized;
- summarize processed items, remaining oldest item, evidence limits, and owner decisions still needed;
- preserve continuity in the normal dated handoff and next-session prompt at actual end-of-day closeout.

## 10. Standing boundaries

This workflow is planning, audit, documentation, and tracking consolidation. It does not itself authorize:

- editing GalaxyGame source code, JSON, blueprints, operational data, assets, or runtime data;
- running tests, Rake tasks, migrations, databases, or live providers;
- dispatching Qwen or another agent;
- promoting drafts, moving tasks into active/current, integrating branches, or merging;
- making new architectural or gameplay decisions on the owner's behalf.

A separate, explicit human authorization is required wherever the governing project/task workflow requires it. Agreement to inspect, audit, document, draft, refine, consolidate, or commit planning records is not dispatch authorization.
