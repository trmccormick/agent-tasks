# Prompts — Agent Dispatch & Review Templates

**Purpose**: Standard, reusable prompt templates for consistent agent communication.

Agents and planning coordinators fill in `[BRACKETS]` while preserving structure and style. This keeps prompts consistent, reduces reinvention, and helps agents understand expectations quickly.

---

## Available Templates

### Planning & Orchestration

**`PREMIUM_AGENT_SUBAGENT_ORCHESTRATION_START.md`** — Generic fresh-session startup prompt for a capable premium agent (such as Haiku or another hosted coding agent) that can launch and coordinate subagents.

Use when:
- Starting a new planning/orchestration session
- The lead agent can delegate work to local or hosted subagents
- You want actual delegation, session tracking, evidence-based integration, and controlled premium usage
- The assignment needs a clear authorization boundary and task brief

Before dispatch:
- Confirm the local repository paths for the machine/session
- Fill in the target repository and task brief
- Specify whether the work is read-only, planning, implementation, or review
- State explicit acceptance criteria and stop conditions

### Implementation & Dispatch

**`QWEN_IMPLEMENTATION_DISPATCH.md`** — For dispatching implementation or revision tasks to Qwen.

Use when:
- Qwen needs to make code changes, run tests, or revise files
- Task is well-scoped with clear mandatory and optional items
- GitHub-based work (not local paths)

Fill in:
- Repository URL and branch
- Specific task file(s) to reference
- Numbered mandatory changes (what/why/fix)
- Optional improvements
- Constraints and deliverables

### Review & Compliance

**`templates/TASK_COMPLIANCE_REVIEW.md`** — Standard supplied-package draft-task review prompt for non-Git-aware sessions. Supported reviewers include Microsoft 365 Copilot, Perplexity, and Gemini; actual eligibility and review order come from the applicable project guide.

Use when:
- The reviewer cannot read the source repository in the current session
- The coordinator will attach the complete draft task, root `TASK_TEMPLATE.md`, and applicable project guide
- The review must distinguish supplied evidence from repository/runtime facts that remain unverified
- A later review round must verify that prior mandatory findings were incorporated into the actual revised draft

Before dispatch:
- Read the applicable project guide and follow its reviewer sequence and project-specific restrictions
- Verify any skill assigned to the exact reviewer session and its mandatory bundled references before dispatch; a status check is not the review
- Attach the three required current files from one identified agent-tasks revision (skill-bundled copies do not replace them)
- Put repository and branch details in the prompt as coordinator-supplied context, not as instructions to fetch files
- Paste the completed prompt into the reviewer chat; do not use commit hashes as a substitute for attachments
- Verify each required attachment is actually present and readable; never describe a file as attached just because the prompt names it

**Project-specific restriction:** GalaxyGame currently reserves Copilot for WVU/Samvera work. Its project guide controls that boundary; the generic template's reviewer list does not override it.

**`COPILOT_TASK_COMPLIANCE_REVIEW.md`** — Legacy/other workflow-specific Copilot prompt. Use only where the applicable project workflow still directs it; do not confuse it with the supplied-package template above.

---

## Workflow

**Standard WVU/Samvera Task Flow**:

1. **Planning agent** drafts task file(s) → commits to `tasks/drafts/`
2. **M365 Copilot** (never the drafting agent) → compliance review using `COPILOT_TASK_COMPLIANCE_REVIEW` template
3. **Qwen** (if changes needed) → revises files using `QWEN_IMPLEMENTATION_DISPATCH` template
4. **M365 Copilot** (re-review) or **ChatGPT** (coordination) → final validation if needed
5. **Human** → approves move to `tasks/active/` and dispatch

---

## Adding New Templates

When a new prompt pattern emerges:

1. Create a file: `[AGENT]_[TASK_TYPE].md`
2. Document: purpose, when to use, what to fill in, structure
3. Commit to this folder
4. Update this README with the new template entry
5. Cross-link from relevant workflow guides (e.g., `HUMAN_WORKFLOW_GUIDE.md`)

---

## Principles

- **Minimal required fields**: Only `[BRACKETS]` that change task-to-task
- **Standard sections**: Preserve order and naming across all templates
- **Evidence-based**: Include references to repo paths, commit hashes, specific sections
- **Path-aware**: Use exact local paths for local agents; use repository URLs and GitHub-relative paths for web-only agents
- **Clear disposition options**: Go/Revise/Stop (or equivalent); no ambiguous middle ground

