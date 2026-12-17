# Gemini Draft-Task Review Prompt Template

**Reviewer:** Gemini
**Skill:** `draft-task-review`
**Purpose:** Reusable dispatch template for Gemini's independent technical/specification review of one draft task.
**Authority:** Use the shared package, evidence, disposition, and lifecycle rules in `docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md`. This file supplies Gemini-specific skill activation, reference preflight, review boundaries, and dispatch wording. It does not replace the current task, root `TASK_TEMPLATE.md`, or applicable project guide.

---

## Gemini-specific requirements

1. **Activate the installed skill in the assigned Gemini session.** The first instruction in every populated prompt must explicitly tell Gemini to activate `draft-task-review` and perform the assigned review.
2. **Load the skill entry point and every mandatory reference.** Gemini must report what it actually loaded in that session. Do not infer successful activation from prior sessions or from the presence of a skill name in this prompt.
3. **Verify current project-saved references independently of bundled skill copies.** For GalaxyGame, the required current references are:
   - Root `TASK_TEMPLATE.md`
   - `projects/galaxyGame/SESSION_GUIDANCE.md`
   
   Use the copies currently saved in the Gemini Project as the authoritative project-saved copies when that is the assigned review setup. Compare them with any copies bundled in `draft-task-review`. Do not assume the bundled copies are current.
4. **Certify source revision.** The task attachment and both required project-saved references must be traceable to the stated agent-tasks source revision. If Gemini cannot establish the currency/source identity of a required reference, it must stop and identify exactly what is missing. It must not silently substitute an older bundled reference or proceed with an uncertified template review.
5. **The complete task draft MUST actually be supplied to Gemini.** A filename, repository path, commit SHA, or statement that an attachment is authoritative does not provide the task contents. Before sending the populated prompt, attach the exact revised task file or include its complete text in the prompt. If neither is present, Gemini must STOP. Do not expect Gemini to retrieve a private repository file from a path alone. Prior review reports and a revision summary are supplemental review history, not substitutes for the task itself.
6. **Do not request duplicate reference attachments** when the assignment says the current Project-saved copies are the intended authoritative references. The task attachment is the authoritative task revision for that review. Prior review reports and a revision summary are supplemental review history, not substitutes for the current references.
6. **No automatic review-sequence instruction.** Include a sequence requirement only when the human explicitly supplies one for this assignment. Do not assume Gemini needs or follows the Copilot/Perplexity sequence.
7. **Respect the supplied access boundary.** Unless the assignment explicitly grants and verifies repository access, treat the task and review history as supplied evidence. Do not inspect the application repository, source files, Git state, local filesystem, database, or runtime environment. Do not claim repository or behavior verification.
8. **Read-only review.** Do not edit tasks, create files, dispatch implementation, promote tasks, commit, push, or make decisions reserved for the human.
9. **Reconcile prior findings independently.** When prior reports are supplied, assess each mandatory finding against the actual revised task. Do not accept the revision summary as proof and do not assume a prior review was correct. If a report is missing, state the limitation precisely.
10. **Distinguish technical facts from repository-dependent assumptions.** General framework/language knowledge may be used. Clearly identify which claims are established technical facts and which require application-repository or runtime evidence unavailable in this review.

---

## Copy-and-populate prompt

Replace every bracketed placeholder. Remove optional sections that do not apply, but do not remove the skill preflight, required-reference preflight, evidence boundary, or read-only authority.

```text
Activate your `draft-task-review` skill and perform the [REVIEW ROUND / ASSIGNMENT] independent technical/specification review of this task.

ASSIGNMENT

- Task: [TASK FILENAME]
- Project: [PROJECT NAME]
- Application branch referenced by the task (context only; do not inspect unless explicitly authorized): [APPLICATION BRANCH / N/A]
- Agent-tasks source revision containing this draft and the required current references: [FULL COMMIT SHA]
- Authoritative task input: [ATTACHED TASK FILE — verify it is actually attached, or paste the complete task text below. A path or filename alone is not sufficient.]
- Review type: Independent technical/specification review — NOT a code review.

1. SKILL AND REFERENCE PREFLIGHT

- Activate the installed `draft-task-review` skill for this Gemini session.
- Load its skill entry point and all mandatory references. Report the exact skill entry point and references successfully loaded.
- Before reviewing, inspect the current Project-saved copies of:
  - `TASK_TEMPLATE.md`
  - [PROJECT GUIDE PATH; for GalaxyGame: `projects/galaxyGame/SESSION_GUIDANCE.md`]
- Treat those current Project-saved copies as authoritative for this assignment.
- Compare them with any corresponding copies bundled in the skill. Identify differences; do not assume bundled copies are current.
- Confirm that the task and required current references correspond to agent-tasks source revision [FULL COMMIT SHA].
- If you cannot access the skill, load a mandatory skill reference, or establish the currency/source identity of either required Project-saved reference, STOP. Report exactly what is missing or unverifiable. Do not silently substitute an older bundled copy and do not proceed with an uncertified template review.
- No additional reference-file attachments are intended unless explicitly listed here: [NONE / LIST].

2. REVIEW HISTORY — [PREVIOUS REVIEWER / ROUND]

[PASTE THE COMPLETE RELEVANT PRIOR REVIEW REPORT(S), OR STATE NONE.]

[PASTE A FINDING-BY-FINDING REVISION SUMMARY, OR STATE NONE.]

Treat prior reports as review history, not as proof of repository behavior. Independently inspect the revised task's actual requirements. For each prior mandatory finding, state whether the correction is present, adequate, introduces a new issue, and leaves anything unresolved. If a prior report is unavailable, state the exact reconciliation limitation.

3. REVIEW THE REVISED TASK

Review the attached task as the authoritative task revision. Do not simply accept the author's or coordinator's revision summary.

[INSERT TASK-SPECIFIC FINDING-BY-FINDING REVIEW INSTRUCTIONS.]

4. INDEPENDENT TECHNICAL / SPECIFICATION REVIEW

Assess the task's technical accuracy, completeness, feasibility, bounded scope, dependencies, assumptions, acceptance criteria, verification strategy, data/safety considerations, internal consistency, and readiness.

[INSERT TASK-SPECIFIC TECHNICAL REVIEW FOCUS.]

Clearly separate:
- Established technical facts based on general language/framework knowledge.
- Facts stated in the supplied task or review history.
- Assumptions that require private repository, source, Git, database, or runtime evidence.
- Human decisions that remain open.

Do not claim to have verified application behavior or repository facts when they were not available to you.

5. BOUNDARIES AND AUTHORITY

- Review only the supplied task, the required current workflow references, and explicitly supplied review history.
- Do not inspect the application repository, source files, branch, commits, local filesystem, database, or Docker/runtime environment unless this assignment explicitly grants that access and identifies the permitted scope.
- Do not edit the task or create files.
- Do not implement anything or dispatch implementation work.
- Do not promote or move the task.
- Do not commit or push.
- Do not make design or scope decisions reserved for the human.
- Keep the task in its draft location with draft status throughout review.
- [ADD ANY TASK-SPECIFIC SAFETY / SCOPE BOUNDARIES.]

6. REQUIRED REPORT

Return the complete review in this chat using the following structure:

# DRAFT TASK REVIEW

## Task Identification
- Task:
- Project:
- Task revision/source commit (as supplied or independently established):
- Review date:
- Reviewer: Gemini
- Review type: Independent technical/specification review

## 1. Skill and Reference Preflight
- Skill activated:
- Skill entry point and mandatory references loaded:
- Current Project-saved TASK_TEMPLATE.md checked:
- Current Project-saved project guide checked:
- Bundled-reference comparison:
- Source revision/currency established:
- Missing or unverifiable items:

If a mandatory preflight item fails, STOP here and explain exactly what is missing. Do not issue a substantive GO.

## 2. Disposition
GO | REVISE | STOP

Give a concise rationale. GO means the specification is ready for the human's consideration; it does not authorize promotion, dispatch, implementation, commit, or push.

## 3. Evidence Boundary
State exactly what was directly inspected, what was supplied, what came from general technical knowledge, and what could not be verified.

## 4. Prior-Finding Reconciliation
For every supplied prior finding:
- Correction present?
- Adequate resolution?
- New ambiguity, contradiction, or technical problem?
- Mandatory issue still unresolved?
- Evidence in the revised task (quote section/requirement).

## 5. Template and Workflow Conformance
Assess required template sections, draft status/lifecycle, dispatch/review boundaries, approval authority, and consistency with the current project guide.

## 6. Independent Technical Assessment
Assess each task-specific technical focus area. Distinguish facts from assumptions and identify the exact repository/runtime evidence needed for any unresolved question.

## 7. Findings
Number each finding and include:
- Severity: Critical / Major / Minor / Informational
- Task section
- Evidence
- Why it matters
- Specific recommended correction

## 8. Strengths
Identify what the revised task handles correctly.

## 9. Acceptance Criteria and Verification Assessment
Assess whether criteria are measurable, complete, safe, and aligned with the task's scope and deliverables.

## 10. Scope, Dependencies, and Authority
Identify scope creep, missing dependencies, contradictory instructions, or unclear decision rights.

## 11. Recommended Changes
Separate:
- Mandatory corrections before approval
- Optional improvements
- Human decisions required

## 12. Final Recommendation
State whether the task should be approved for human consideration, revised, or held for human guidance. Do not move the task or dispatch work.

Do not claim to have saved a report or changed any repository file.
```

---

## Coordinator pre-send checklist

- [ ] The populated prompt explicitly starts by telling Gemini to activate `draft-task-review`.
- [ ] The exact task revision and agent-tasks source commit are identified.
- [ ] The complete revised task file is actually attached or its full text is embedded in the prompt; a path/filename alone is not accepted.
- [ ] The current Project-saved `TASK_TEMPLATE.md` and applicable project guide are available to Gemini.
- [ ] The prompt requires comparison against bundled skill copies and a stop if currency cannot be established.
- [ ] Prior reports and a finding-by-finding revision summary are included when reconciliation is requested.
- [ ] No duplicate reference attachments are requested when Project-saved references are authoritative.
- [ ] The task-specific review instructions are complete.
- [ ] The supplied access boundary and read-only authority are explicit.
- [ ] No reviewer sequence is imposed unless the human explicitly requested it for this assignment.
- [ ] The task remains in drafts; no promotion or implementation is authorized.
