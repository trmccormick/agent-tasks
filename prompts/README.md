# Prompts — Agent Dispatch & Review Templates

**Purpose**: Standard, reusable prompt templates for consistent agent communication.

Agents and planning coordinators fill in `[BRACKETS]` while preserving structure and style. This keeps prompts consistent, reduces reinvention, and helps agents understand expectations quickly.

**Mandatory:** Before composing or sending an agent prompt, follow the template-first procedure below. Do not reconstruct a prompt from memory when a reusable template exists.

---

## Required Procedure: Template-First Prompt Preparation

Use this procedure for every agent handoff, dispatch, review request, final-check request, or other reusable agent prompt. Project differences are inputs to an existing template, not reasons to rewrite the workflow.

### Pre-send checklist

- [ ] **Classify the assignment:** identify the objective, agent role, required access (local/repository-capable or web/supplied-materials), authorized actions, and stop conditions.
- [ ] **Verify task identity:** when a prompt concerns a saved task, state its complete exact filename (date, priority/type, descriptive basename, and extension), not a shortened title or path alone. Confirm the filename matches the actual attachment/repository file and cross-check the prompt title, background, objective, review questions, project/repository, and requested action against that task's actual purpose. A filename match does not excuse mismatched review criteria. Verify any prior reports concern the same filename and revision.
- [ ] **Find the canonical template:** use this index and the linked workflow documentation. Search the existing prompt/template locations before deciding that a template is missing.
- [ ] **Read the actual template:** open the complete current file from the active `agent-tasks` checkout or verified `main` revision. Read the governing instructions and references it names. Do not rely on remembered filenames, prior generated prompts, search snippets, or assumptions about template contents.
- [ ] **Adapt, do not reinvent:** preserve the template's workflow, role boundaries, approval gates, and output requirements. Fill its placeholders with the project/task-specific values; add only necessary project-specific constraints and evidence.
- [ ] **Resolve paths for the actual session:** verify the `agent-tasks` root and each project-repository root independently. Use machine-correct absolute paths for local agents; use repository-relative paths, URLs, and supplied materials appropriate to web-based agents. Never copy another machine's absolute paths or assume a different VS Code workspace.
- [ ] **Verify access and authority:** confirm the receiving agent can access the named files and tools, and that the prompt does not grant actions beyond the human's authorization or the governing rules.
- [ ] **Check for contradictions and duplication:** ensure the completed prompt does not contradict the template, task, project guidance, or guardrails; do not add redundant review rounds, approval gates, or lifecycle steps already settled by the canonical workflow.
- [ ] **Verify downloadable-prompt lifecycle instructions:** when delivering a Markdown prompt for Downloads, include the complete downloaded-file handling requirements from `DIRECT_SESSION_TEMPLATE.md` section 6 in the generated prompt: read the exact named file, retain it while work is incomplete or blocked, delete only that file after successful completion and preparation of the final report, and report whether deletion was verified. The short dispatch message must name the exact filename and tell the agent to read and execute it from Downloads. Do not assume that mentioning Rule 13b or expecting the agent to remember cleanup is sufficient; verify the generated artifact itself contains the requirement.
- [ ] **Preserve the prompt on incomplete work:** make sure the generated prompt explicitly says not to delete it if execution fails, is partial, or is awaiting a human decision. Do not instruct cleanup of unrelated Downloads contents.
- [ ] **Deliver transparently:** identify the exact template used and the project-specific fields supplied. Claim a template was used only if you actually retrieved and read it.

### If no suitable template exists

Do not silently invent a replacement or claim an existing template was used. Report the search performed and the missing reusable pattern. If the need is likely to recur, propose updating an existing template or adding one through the normal documentation process; obtain the required human authorization before creating a new template. A project-specific variation normally belongs in the filled-in fields of the generic template, not in a new template file.

---

## Available Templates

### Planning & Orchestration

**Canonical authority:** `../rules/ORCHESTRATION.md` defines bounded delegation, same-model subagents, parallel work, synthesis, and human approval boundaries. This startup prompt is an operational wrapper and must remain consistent with that policy.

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

### Direct Interactive Work

**Canonical template:** `../DIRECT_SESSION_TEMPLATE.md` — for small, focused work where the human collaborates with a local coding agent and reviews progress incrementally.

Use either:
- **Inline delivery:** provide the completed prompt in the agent conversation.
- **Downloadable delivery:** create a complete Markdown prompt file for the local agent to read from Downloads, then send a short dispatch naming that exact file.

Both delivery methods use the same template and startup requirements. The receiving agent must read the applicable global guardrails and project-specific startup documents independently. A downloadable prompt is not a formal task and does not bypass the project's normal safety constraints. See `../rules/GUARDRAILS.md` Rule 13b.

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

**Task-review workflow:** `../workflows/task-review/README.md` describes the recommended review stages, reviewer selection, evidence responsibilities, and final-readiness handoffs.

**Final readiness and promotion:** `../docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md` — the single reusable handoff for the designated final checker after independent reviews and the human's final review. Fill in the exact draft task path, approved destination (normally the project's `tasks/backlog/current/`), and project checkout. Sending the completed prompt is authorization to complete the final check and promote on PASS; no second approval is required. The checker completes verified readiness boxes from existing evidence; unchecked boxes alone are not blockers.

**Canonical shared draft-review prompt:** `../docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md`. For GalaxyGame, use `../docs/reviews/PERPLEXITY_DRAFT_REVIEW_PROMPT_TEMPLATE.md` for Perplexity and `../docs/reviews/GEMINI_DRAFT_REVIEW_PROMPT_TEMPLATE.md` for Gemini. Each reviewer receives only its populated prompt and the complete task draft; its configured references supply the template and guide. `templates/TASK_COMPLIANCE_REVIEW.md` is a superseded compatibility pointer; do not dispatch from it.

Use when:
- The reviewer cannot read the source repository in the current session
- The coordinator will attach only the complete draft task and populated prompt; the reviewer's configured Project/Skill references must supply the current `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md`
- The review must distinguish supplied evidence from repository/runtime facts that remain unverified
- A later review round must verify that prior mandatory findings were incorporated into the actual revised draft

Before dispatch:
- Read the applicable project guide and follow its reviewer sequence and project-specific restrictions
- Verify any skill assigned to the exact reviewer session and its mandatory bundled references before dispatch; a status check is not the review
- Follow the canonical prompt template for required materials and transport; skill-bundled copies do not replace current source files.
- Put repository and branch details in the prompt as coordinator-supplied context, not as instructions to fetch files
- Paste the completed prompt into the reviewer chat; do not use commit hashes as a substitute for attachments
- Verify the complete task attachment is actually present and readable. Separately verify the reviewer's configured Project/Skill references provide the current template and guide; do not request those as attachments.

**Project-specific restriction:** GalaxyGame currently reserves Copilot for WVU/Samvera work. Its project guide controls that boundary; the generic template's reviewer list does not override it.

**`COPILOT_TASK_COMPLIANCE_REVIEW.md`** — Legacy/other workflow-specific Copilot prompt. Use only where the applicable project workflow still directs it; do not confuse it with the supplied-package template above.

---

## Workflow

**Task lifecycle (all projects):** draft in the project's documented drafts location → independent specification/repository-aware review as described in `workflows/task-review/REVIEW_WORKFLOW.md` → task revision and finding reconciliation → human final review → explicit final-pass handoff → final checker readiness verification and promotion to approved backlog on PASS → separate human dispatch to implementation. Project-specific reviewer lineup/order and task paths come from the project's `SESSION_GUIDANCE.md`. Promotion never dispatches implementation.

---

## Adding New Templates

When a new prompt pattern emerges:

1. First search the existing templates and workflow guides; determine whether the pattern is genuinely missing rather than merely needing project-specific values.
2. Prefer extending an existing generic template when that can serve the need without breaking its current use.
3. Propose a new file named `[AGENT]_[TASK_TYPE].md` only when a distinct reusable workflow is necessary, and obtain the required human authorization before creating it.
4. Document purpose, when to use it, required inputs, and the canonical workflow.
5. Update this README and cross-link relevant workflow guides (e.g., `HUMAN_WORKFLOW_GUIDE.md`).

---

## Principles

- **Template-first**: Retrieve and read the existing canonical template before drafting; never substitute a plausible prompt from memory.
- **Minimal required fields**: Only `[BRACKETS]` that change task-to-task
- **Standard sections**: Preserve order and naming across all templates
- **Evidence-based**: Include references to repo paths, commit hashes, specific sections
- **Path-aware**: Use exact local paths for local agents; use repository URLs and GitHub-relative paths for web-only agents
- **Clear disposition options**: Go/Revise/Stop (or equivalent); no ambiguous middle ground

## Agent-Specific Session Prompts

Date-specific prompts prepared for a particular agent/session belong in an agent-named subdirectory, matching the organization used by project handoffs. Use `prompts/{agent-folder}/{date}-{project-and-objective}.md`; for example, ChatGPT Free web session prompts go in `prompts/chatgpt-free-web/`. Keep reusable, agent-neutral templates and examples at the top level or in the existing `templates/` and `saved_examples/` directories. Do not treat a saved session prompt as dispatch authorization unless it explicitly grants a bounded action under the applicable project workflow.
