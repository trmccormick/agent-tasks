# Dispatch Quality Standard

**Effective**: 2026-12-17  
**Applies To**: All substantive work dispatches to subagents  
**Purpose**: Establish clear, bounded work packages that prevent duplicate investigation, reduce coordination overhead, and enable efficient execution and reporting.

---

## Required Dispatch Package Fields

Every substantive dispatch (investigation, implementation, testing, review, or technical work) must include:

### 1. **Objective and Scope**
- One or two sentences: what is the agent investigating, implementing, or verifying?
- Explicit scope boundaries: what IS included, what IS NOT included?
- Example: "Inspect the codebase for unused imports and report findings. Do NOT refactor or implement changes; inspection only."

### 2. **Repository and Revision**
- **Local path** (if applicable): absolute path or `~/Documents/git/repo-name`
- **GitHub repository**: full URL or `owner/repo` format
- **Branch**: default `main` unless specified otherwise
- **Starting commit/revision**: if starting from a specific point in history
- Example: `~/Documents/git/agent-tasks`, `main`, `HEAD`

### 3. **Files, Subsystems, or Domains to Inspect**
- Specific file paths or globs (e.g., `src/**/*.ts`, `docs/*.md`)
- Subsystems or functional areas (e.g., "authentication module", "build pipeline")
- Do not say "the whole repository" unless that is genuinely required
- Example: "Inspect `rules/ORCHESTRATION.md`, `workflows/task-review/REVIEW_WORKFLOW.md`, `REVIEW_AGENT_GUIDE.md`, `docs/reviews/GIT_AWARE_REVIEW_GUIDE.md`, and task lifecycle documents"

### 4. **Expected Evidence and Deliverable**
- What should the agent find or produce? (e.g., a list of files, a report, proposed changes, test results)
- Format of the deliverable (markdown report, code changes, test output, comparison table)
- Example: "Concise report with files inspected, findings by category, recommended changes with paths and line numbers"

### 5. **Completion Criteria**
- How will you know the work is done and correct?
- Measurable, testable conditions (e.g., "all files inspected", "all findings documented", "changes tested and passing")
- Example: "Report includes every workflow governance document; findings are actionable with specific paths or line ranges"

### 6. **Known Prerequisites and Constraints**
- Dependencies: does this work depend on another agent's output?
- Environment constraints (e.g., "no Ollama running", "need GitHub access", "local checkout required")
- Time or resource limits
- Example: "Complete within 15 minutes; Ollama unavailable"

---

## Avoid Duplicate Investigation

Before dispatching investigation work:

1. **Check session history**: has another agent already investigated this question in this session?
2. **Review prior findings**: if a subagent already produced evidence for the same repository and question, use that result instead of re-investigating
3. **State upfront**: if you are intentionally re-investigating (e.g., for independent verification), say so and explain why
4. **Narrow scope**: if only part of a prior investigation is needed, ask for that subset, not the entire prior work

Example:
- ❌ "Investigate whether the orchestration policy is complete" (already done in this session)
- ✅ "Using the prior inspection, propose the specific wording changes needed in the canonical orchestration policy" (builds on existing work)

---

## Capability, Access, and Cost Selection

Select subagents according to the actual work package, required capability, repository and tool access, context capacity, reliability, independence needs, risk, availability, and coordination cost. Consider usage cost among eligible choices, but do not use a fixed model/provider ladder or assume that a named model has particular tools.

When a suitable local execution agent (including Qwen/Ollama where actually available) can perform a bounded assignment with the required access and verification capability, using it may preserve premium capacity. This is a selection consideration, not a mandatory Qwen-first rule. Use another eligible agent when the task's requirements, access, reliability, or independent-evidence needs make that the better choice.

### Task sizing and workstream grouping

Organize substantial features or areas of work as coherent workstreams with a clear README describing the overall goal, scope, architecture/context, dependencies, task order, integration/verification gates, and release checkpoints. Keep related tasks together in that workstream so the feature is planned and reviewed as a whole.

Do not turn the workstream into one oversized assignment. Each implementation task must have one bounded objective and be small enough for one assigned agent to execute and verify independently, without depending on a second agent to pair with it during execution. State exact scope/files, exclusions, prerequisites, acceptance criteria, and concrete verification commands. If the task is too broad or needs another agent's work to be completed, split it at the real boundary or document the prerequisite and sequence explicitly.

Workstream grouping is organizational, not a dispatch batch: related tasks do not need to be assigned or dispatched together. Dispatch one task at a time, review its evidence/result, then proceed to the next task in the documented sequence. Parallel dispatch is reserved for tasks that are genuinely independent and deliberately selected for parallel execution.

Do not invent or carry forward budget percentages, reset dates, model versions, or capability claims. Record cost impact only when it is known from the current session.

---

## Agent Execution Transparency

When dispatching work, record these details when available:

- **Agent name or identifier**: who/what is being assigned
- **Model identifier** (if known): e.g., the exact local or hosted model identifier reported by the agent
- **Provider/runtime**: "local Ollama", "GitHub Copilot", "web session"
- **Execution type**: foreground (wait for completion) or background (async)
- **Assignment objective**: the bounded work package (see "Required Dispatch Package Fields" above)
- **Expected deliverable**: what should be returned
- **Completion status** (after work completes): success, partial, failure, escalation
- **Premium budget impact**: whether the execution consumes premium allowance (unknown if not provided by the agent)

Example report:
```
Assigned: local implementation agent (runtime/model verified in session), background async
Objective: Inspect workflow documentation and identify gaps
Deliverable: Report with files inspected, findings, and recommendations
Status: Completed; 1 file truncated, full output saved to temp file
Premium impact: None (local execution)
```

---

## Handoff and Continuation

When handing work from one agent to another:

- **Reference prior findings**: "Per the subagent's inspection at [commit/time], the following files were identified..."
- **Quote relevant evidence**: include key findings or excerpts, not full reports
- **State the next step**: what should the new agent do with this evidence?
- **Avoid re-investigation**: do not ask the new agent to re-inspect if the prior evidence is sufficient

---

## References

- `rules/ORCHESTRATION.md` — Current delegation authority, capability-based selection, and planner responsibilities
- `notes/AGENT_NOTES.md` — Dated agent capability observations; verify them against the current session
- `REVIEW_AGENT_GUIDE.md` — Initial web draft-review responsibilities
- `docs/reviews/GIT_AWARE_REVIEW_GUIDE.md` — Live codebase/wiki validation responsibilities
