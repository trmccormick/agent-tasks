# Model Selection Guide

**Effective**: 2026-12-18 (Capability-based routing; historical evaluations retained)  
**Status**: Advisory capability/evidence log — not a fixed routing policy

## Summary

This guide records observed model capabilities and dated review evidence to inform human selection. It does not prescribe a fixed model for any role or workflow stage. Choose per assignment using task requirements, actual session tools and repository access, reasoning/coding capability, evidence needs, urgency, availability, cost, reliability, and expected coordination effort. A model's access is determined by its environment, not its identity; confirm it in the specific session. Treat ratings and recommendations as observations to revalidate, not standing guarantees.

---

## Capability-Based Selection (No Default Model)

There is no Qwen-first, Haiku-first, local-first, premium-first, free-first, or provider-first execution ladder. Select an agent or combination only after checking task requirements and actual session capabilities.

Evaluate:
- Required work: planning, research, implementation, review, synthesis, or verification.
- Actual access to the relevant repository, files, terminal, tests, services, and external sources.
- Relevant reasoning, coding, domain, and context capabilities.
- Independence requirements and whether the agent has already created or changed the work.
- Availability, urgency, reliability, cost, and the expected coordination/evidence-handoff burden.

The human selects top-level assignments. A human-authorized planning/orchestration agent may select and dispatch bounded subagents within that assignment under `rules/ORCHESTRATION.md`. Do not infer capability from a model name or historical table; confirm it in the current session.

### Dated Performance Evidence

Keep observed strengths, limitations, cost, latency, and task outcomes as dated evidence below. Treat each observation as provisional and task-specific, not as a standing routing instruction. Remove or relabel stale conclusions when runtime, model version, or access changes.

## Available Web Models for Review Work

**Use this table to recommend review agents and track capability changes.**

| Agent | GitHub Access | Code Review | Task Review | Availability | Best For | Notes |
|-------|---|---|---|---|---|---|
| **Claude** | ✅ Yes (direct) | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | Free web | Primary code review agent; can read repos directly | Strong reasoning, detailed analysis |
| **Grok** | ✅ Yes (direct) | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ | Free web | Primary code review agent; quick turnaround | Can drift slightly; less structured than Claude |
| **ChatGPT** | ✅ Yes (direct) | ⭐⭐⭐⭐ | ⭐⭐⭐⭐ | Free web | Code/task review with GitHub context | Good visual understanding; moderate context |
| **Gemini** | ❌ No | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | Free web | Long-context task decomposition, complex reviews | Excellent context length; needs copy-paste |
| **Perplexity** | ❌ No | ⭐⭐⭐ | ⭐⭐⭐⭐ | Free web (limited uploads) | Task synthesis, cross-agent coordination | Long context; file uploads after quota exhausted |
| **Office 365 Copilot** | ❌ No | ⭐⭐⭐ | ⭐⭐⭐⭐ | Included with O365 | General reasoning, fallback option | No budget constraint; copy-paste only |

**Legend**:
- ⭐⭐⭐⭐⭐ = Excellent for this use case
- ⭐⭐⭐⭐ = Very good
- ⭐⭐⭐ = Good, acceptable
- ✅ Yes (direct) = Can read GitHub repos via URL link
- ❌ No = Requires copy-paste of file contents

**Advisory examples only — revalidate availability and access in the current session:**
- **Draft task review** (scope, clarity, dependencies): Claude or Grok (GitHub access for architecture verification)
- **Long/complex tasks** (multiple components): Gemini (no GitHub needed, long context handles complexity)
- **Quick reviews** (straightforward scope): Office 365 Copilot (included, no overhead)
- **Fallback** (primary agent unavailable): Use agent from same row that is available

**Reading the table**: the star ratings and the GitHub Access column above have no evidence labels. Where they disagree with the dated rows below, the dated rows win. This is a reference of what each agent has done, not a ranking or a fixed order; preference and session time still decide. A later task should label or replace the ratings.

### Observed review results (dated evidence)

Add one row per review session. Evidence labels: VERIFIED (checked against the repo by the person or agent named), REPORTED (stated by the person named), INFERRED (a conclusion from the above). One session is not a pattern; retest before treating a row as settled.

| Date | Agent | Work reviewed | What happened | Evidence |
|---|---|---|---|---|
| 2026-10-23 | Grok | Draft task: GUARDRAILS Rule 12 wording, at `861585c` | Returned the requested format and GO with no changes. Every line number it quoted (210, 225, 231, 247, 281) matched `rules/GUARDRAILS.md`. | VERIFIED (Claude, by grep and a dry run of the edits on a copy) |
| 2026-10-23 | Grok | Draft task: `PLANNING_AGENT_SESSION_START.md` wording, at `c5874c6` | Returned the requested format and GO with no changes. Every line number it quoted (15, 16, 19, 43, 61, 103) matched the file. | VERIFIED (Claude, by grep and a dry run of the edits on a copy) |
| 2026-10-24 | ChatGPT | Draft task: `TASK_TEMPLATE.md` wording, at `7625086` | Returned REVISE, but none of its cited line numbers matched the files: it put the Step 1 text at line 14 (actual 17), Step 3 at 376 (actual 421), the dispatch block at 118-144 (actual 132-162) and the stale-copy lines at 133-135 (actual 150-152). Its required changes would have put wrong numbers into the task, so the review was not used. It did not stop when asked to if it could not read the files. | VERIFIED (Claude, comparing each citation with `git show 7625086:TASK_TEMPLATE.md`). INFERRED: it did not read the raw file. |
| 2026-10-24 | Grok | Availability | Not available for review at about 15:45; Tracy expected it back about 16:34. | REPORTED (Tracy) |
| 2026-10-24 | Grok | Overall | Tracy's preference after the sessions above: Grok seems the better choice so far. | REPORTED (Tracy) |

**How to use a review**: before approving a task, spot-check three of the reviewer's quoted lines against the file at the commit it was given. A review whose quotes do not match the file is not a review.

---

## Agent Roles & Model Selection

### Planning Agent
- **Primary Role**: Task creation, refinement, status tracking, continuation coordination
- **Model**: Copilot (default agent)
- **Authority**: Can create/modify tasks, prepare review context, track status
- **Cannot**: Validate acceptance criteria, issue GO/REVISE/STOP, approve implementation

### Implementation Agent (Qwen)
- **Primary Role**: Code changes, testing, synthesis, closeout
- **Model Identifier**: Qwen (actual version varies by environment; e.g., Qwen 2.5-32B)
- **Provider/Runtime**: Local Ollama (when available) or via GitHub Copilot integration
- **Authority**: Implements changes, verifies code, creates synthesis, runs closeout
- **Cannot**: Commit/push without human authorization, issue review decisions
- **Execution Transparency**: When assigning work, record the actual model version, provider (local vs. cloud), execution type (foreground/background), and expected deliverable. After completion, note whether execution consumed premium budget.

### Reviewer Agent (Web Agent for Draft Tasks)
- **Primary Role**: Assess draft task files for scope clarity, dependencies, architecture alignment
- **Model**: Web agents — Claude or Grok (primary); Gemini for complex/long tasks; Office 365 Copilot for quick reviews
- **Read access**: Reads draft tasks from git (public repo)
- **Authority**: Issues GO/REVISE/STOP disposition on draft task readiness
- **Output**: Assessment saved to `projects/[project]/summaries/` as MD file
- **Cannot**: Move tasks, authorize implementation, approve final release

**Selection**: Planning agent recommends which web model (see "Available Web Models" table) based on task needs; human approves dispatch.

### Reviewer Agent (Domain Expert — Optional, for Implementation)
- **Primary Role**: Evaluate implementation against acceptance criteria (for complex/specialized code)
- **Model**: Specified by domain (e.g., python-fact-grounded-coding, pylance-refactoring, WVU Copilot)
- **Authority**: Issues GO/REVISE/STOP decisions on implementation work
- **Cannot**: Implement code, move tasks, authorize final release

**Note**: Most tasks use draft review (web agent). Implementation review (domain expert) is optional for specialized domains.

### Human (User)
- **Primary Role**: Authorization and final release actions
- **Authority**: GO after reviewer approval, authorize commit/push, authorize task completion
- **Cannot**: Bypassed for review gates, must respect authority chain

---

## Authority Flow

```
Implementation Agent → Verify
                    → Synthesize
                    → STOP (await human authorization)
                    ↓
Human (with Reviewer input) → GO or REVISE
                            ↓
Implementation Agent → Commit
                    → Push
                    → Task lifecycle completion
                    → Final closeout
                    → STOP
```

---

## File Governance

- **Synthesis reports**: Evaluate per PLANNING_AGENT_CLOSEOUT.md § Synthesis Report Handling
- **Task files**: Commits require human authorization after implementation
- **Guide documents**: Can be committed without additional review (workflow documentation)
- **Status updates**: Requires planning closeout coordination

---

## Session Lifecycle

1. **Planning Session**: Create/refine tasks, prepare context → Hand off to implementation
2. **Implementation Session**: Code, test, synthesize → Stop before commit/push
3. **Human Authorization**: Review findings, approve GO/REVISE
4. **Final Implementation**: Commit, push, close task → End session
5. **Planning Closeout**: Update status, create handoff → End planning session

---

## When to Switch Models

- **Same task, different skill**: Use skill invocation (e.g., python-fact-grounded-coding within Qwen)
- **Validation needed**: Stop and request reviewer (don't continue with implementation agent)
- **New task dispatch**: Plan in planning session, dispatch to new implementation session
- **Cross-project**: Use runSubagent with appropriate model for that project's context

---

**References**:
- PLANNING_AGENT_CLOSEOUT.md - Synthesis report handling rules
- REVIEW_AGENT_WORKFLOW.md - Review gate details
- IMPLEMENTATION_AGENT_SESSION_CLOSEOUT.md - Implementation closeout steps

---

## Maintaining This Document

**This is a living document.** Update the "Available Web Models for Review Work" table as:
- New web models become available
- Existing models gain/lose GitHub access
- Capabilities change (e.g., context length, reasoning quality, new features)
- Recommendations shift based on experience

**When to update**:
- After each major release or capability change in a model
- When trying a new model for the first time (document capability in table)
- When availability or access changes (e.g., model sunset, new pricing tiers)

**Versioning**: Update the "Effective" date at the top of this file when making changes. Brief changelog in git commit message (e.g., "add Grok GitHub access capability", "Claude context length increased").

This ensures planning agents always have current, accurate information for recommending review agents.
