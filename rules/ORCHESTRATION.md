# Agent Orchestration Policy

**Status:** Canonical cross-project policy  
**Scope:** Planning agents coordinating bounded work through subagents or other delegated agents.

This policy establishes when an assigned planning/orchestration agent may delegate work. It does not grant authority to select the project objective, change task scope, approve decisions, or dispatch implementation beyond the human's authorization.

## 1. Human authorization and bounded delegation

The human retains authority over project/task selection, top-level assignment, material decisions, scope changes, and consequential actions.

When the human assigns a planning agent to **plan and orchestrate** a task or explicitly authorizes delegation, the planner may select and dispatch suitable subagents for bounded work packages within that assignment. The planner does not need a separate human dispatch for every subagent invocation when all of the following are true:

- Delegation is within the human-authorized objective and task scope.
- The work package is bounded, necessary, and has a clear deliverable and stop condition.
- The subagent has the actual access and capability required.
- The work does not make a material policy, architecture, scope, priority, or acceptance decision reserved for the human.
- No governing rule or task instruction requires the human to dispatch that specific action or agent.
- Delegation does not bypass a required independent review or approval gate.

A general assignment to implement a task is not automatically authority to delegate unrelated work, expand scope, create new project tasks, or take consequential actions outside the task. If the assignment's orchestration authority is unclear, ask the human before dispatching subagents.

## 2. Planner responsibilities

The planner/orchestrator remains accountable for the overall result. It should:

1. Read the task and applicable guardrails, project guidance, wiki, and relevant handoffs.
2. Inspect current repository/branch/working-tree state and confirm actual tools and subagent availability.
3. Decompose authorized work into small, independently understandable work packages.
4. Identify dependencies, shared write targets, risks, and safe concurrency.
5. Select subagents based on capability, access, context, reliability, availability, cost, and evidence requirements—not a fixed model ladder.
6. Give each subagent a self-contained handoff derived from the authoritative task.
7. Track actual dispatches, responses, failures, and inaccessible outputs.
8. Integrate results, resolve conflicts, verify consequential claims, and update the existing task/status/handoff records.
9. Ensure independent review is performed by a genuinely independent reviewer; delegation to a subagent is not automatically independent review.

The planner should delegate substantive implementation, repository investigation, test execution, and mechanical edits when an eligible subagent can do the work more effectively or in parallel. It should not default to doing all work itself when safe, useful delegation is available. Delegation is a means to improve throughput and quality, not a requirement to create unnecessary subagents.

## 3. Same-model and heterogeneous delegation

Subagents may use the same underlying model/runtime as the planner or a different one. Same-model delegation is permitted when the environment supports it and the work benefits from parallel context, focused execution, or isolated verification.

Do not assume a model, agent name, runtime, or capability exists because it was used previously. Discover the actual available subagents and confirm their tools, repository access, and limitations in the current session. Record the real identity/runtime when known; otherwise say it is unknown.

## 4. Work package and dispatch contract

Each delegated assignment must state:

- Parent task/assignment and the bounded objective.
- Exact repository, working directory, branch, and relevant paths.
- Read-only or write permissions and the files/directories the agent may change.
- Dependencies and whether the work may run concurrently.
- Acceptance criteria and expected evidence/deliverable.
- Prohibited actions, approval boundaries, and stop/escalation conditions.
- Expected response format and where results should be returned or recorded.

Keep the authoritative task as the source of truth. A subagent handoff is a minimal dispatch aid, not a replacement task, parallel backlog, or new authority record.

## 5. Parallel work and ownership

Parallelize only when work packages have clear ownership and no conflicting write targets. Before concurrent execution, identify:
- Files or resources each agent may modify.
- Shared dependencies and ordering constraints.
- Integration owner and method.
- How partial failure or conflicting changes will be handled.

Do not assign multiple agents to edit the same file or shared mutable resource concurrently unless the human explicitly approves the coordination plan. Prefer parallel read-only investigation or disjoint implementation areas. If safe separation cannot be established, sequence the work.

A blocked work package does not automatically block unrelated work. Continue independent authorized work when safe, while preserving the dependency and reporting it accurately.

## 6. Evidence, synthesis, and verification

- Never claim dispatch, execution, review, or completion unless the event and result are actually available.
- Preserve the dispatch brief and identifiable result when practical.
- Distinguish **verified**, **reported**, **inferred**, **planned**, **failed**, and **inaccessible** states.
- Treat subagent claims as reported until the planner independently verifies consequential facts.
- Do not represent a subagent as an independent reviewer of its own work or of work it helped create.
- Preserve disagreements and contradictory evidence; do not silently smooth them into a single conclusion.
- If a subagent response is inaccessible, do not summarize or attribute its contents as if inspected.

The planner owns integration and synthesis. Subagents own only their assigned bounded deliverables.

## 7. Human approval boundaries

Subagent delegation does not authorize:
- Changing task scope, architecture, priorities, acceptance criteria, or project policy.
- Creating, promoting, activating, or completing tasks except where the human explicitly authorized that lifecycle action under the governing workflow.
- Committing, pushing, merging, releasing, deploying, or changing shared environments without the required human authorization.
- Destructive or irreversible operations beyond explicit task and guardrail permission.
- Skipping required specification review, repository-aware review, final readiness, or human approval.

When a delegated result reveals a material decision or a new scope of work, stop that part and present the decision to the human. The planner may prepare a recommendation or draft task but must not treat that preparation as approval.

## 8. Routing and reassessment

Select agents by actual task fit: required reasoning/coding/research/review capability, tools, repository access, context capacity, reliability, evidence needs, urgency, availability, and coordination cost. Do not impose Qwen-first, Haiku-first, local-first, premium-first, free-first, or provider-specific routing ladders.

If an agent stalls, loops, lacks access, or produces weak results, diagnose the cause and adapt: provide missing evidence, reduce output size, split the work, start a clean session, use another eligible agent, or redesign the work package. Preserve verified progress and hand off unresolved items clearly.

## 9. Relationship to other guidance

- `rules/GUARDRAILS.md` governs universal authority and safety.
- `rules/BRANCH_LIFECYCLE.md` governs the standardized application branch topology, transition preflight, task integration, and separate release promotion.
- `workflows/task-review/REVIEW_WORKFLOW.md` describes the recommended task-review workflow; this is process guidance, not an agent-orchestration rule.
- `rules/SUBAGENT_POLICY.md` may provide narrower read-only investigation practices where compatible; it must not be interpreted as a blanket prohibition on the bounded delegation authorized under this policy.
- Project `SESSION_GUIDANCE.md` may define project-specific orchestration conventions but cannot expand authority beyond the human's assignment or override universal safeguards.
- Reusable prompts and handoff templates must reference these policies rather than duplicate or contradict them.
