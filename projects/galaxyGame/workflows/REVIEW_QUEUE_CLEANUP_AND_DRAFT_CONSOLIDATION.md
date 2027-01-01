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

## 3. Processing order

Use this order unless a concrete dependency or owner instruction justifies a documented exception:

1. `NEEDS_REVIEW.md` entries, oldest first.
2. Existing tasks in the Review state/folder, oldest first, including their prior findings and revision history.
3. Existing draft work that must be refined or indexed to complete the disposition of those entries.
4. Wiki updates required to preserve durable knowledge discovered during that processing.
5. README/index and status maintenance needed to make the result discoverable and current.

Do not jump to newer or more interesting assets while older entries remain unprocessed. A task's age is a sorting aid, not permission to ignore changed dependencies or current evidence.

## 4. Evidence-led disposition of each item

For each queue entry or Review task, identify its exact source and task identity. Read the full relevant record and inspect its references before deciding what to do. Separate verified facts, reported claims, owner intent, assumptions, proposals, and unresolved questions.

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

## 5. Wiki and task separation

Use the GalaxyGame wiki for durable knowledge: confirmed design intent, architecture, rationale, stable technical explanations, reusable operational guidance, and clearly labeled unresolved design questions.

Use task drafts for proposed work: objective, bounded scope, dependencies, acceptance criteria, evidence/checks, risks, and handoff requirements. Keep them thin by linking to canonical wiki pages rather than repeating long design explanations.

Do not put the agent-tasks queue, task paths, review status, or dispatch plans into the GalaxyGame wiki. The project wiki must remain self-contained. Work-tracking records may link to project wiki pages.

Do not convert an unapproved proposal or historical document into current owner intent. When current wiki intent, frozen documentation, draft proposals, and implementation disagree, record the discrepancy and preserve its evidence; do not silently reconcile them.

## 6. Qwen-sized draft proposals

Qwen is a likely implementation agent for the resulting proposals, but assignment is not automatic and agent choice remains subject to actual access, capability, and human direction.

Each implementation-oriented draft should be small enough for Qwen to understand and execute as one bounded assignment. Prefer one coherent outcome with:

- a specific objective and observable result;
- explicit in-scope and out-of-scope work;
- a short list of relevant files/subsystems;
- dependencies and prerequisite decisions;
- concrete acceptance criteria and targeted verification;
- data, compatibility, security, and safety constraints where relevant;
- explicit stop conditions for unresolved architecture or owner decisions;
- links to wiki design context and supporting evidence.

Split work when a task spans independent systems, requires multiple unresolved owner decisions, combines research and implementation that should be separately reviewed, or cannot be validated as one coherent change. Do not split merely to create artificial task counts.

Research-only drafts should likewise define one answerable investigation and its evidence boundary. They must not imply implementation authorization.

## 7. Workstream README maintenance and dispatch recommendations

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

## 8. Session execution and closeout

Work incrementally. For each item processed, update its canonical destination and tracking disposition in the same planning pass where practical, so it does not remain ambiguously open or require the same audit again.

Before ending a session:

- verify each changed task/queue item has one clear disposition and a canonical destination;
- verify each affected workstream README points to the right drafts and gives current sequencing guidance;
- verify wiki changes are durable knowledge, not task tracking;
- verify no source asset, application code, or runtime data was changed unless separately authorized;
- summarize processed items, remaining oldest item, evidence limits, and owner decisions still needed;
- preserve continuity in the normal dated handoff and next-session prompt at actual end-of-day closeout.

## 9. Standing boundaries

This workflow is planning, audit, documentation, and tracking consolidation. It does not itself authorize:

- editing GalaxyGame source code, JSON, blueprints, operational data, assets, or runtime data;
- running tests, Rake tasks, migrations, databases, or live providers;
- dispatching Qwen or another agent;
- promoting drafts, moving tasks into active/current, integrating branches, or merging;
- making new architectural or gameplay decisions on the owner's behalf.

A separate, explicit human authorization is required wherever the governing project/task workflow requires it. Agreement to inspect, audit, document, draft, refine, consolidate, or commit planning records is not dispatch authorization.
