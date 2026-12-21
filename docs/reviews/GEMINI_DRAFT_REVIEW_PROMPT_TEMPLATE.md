# Gemini Draft-Task Review Prompt Template

**Reviewer:** Gemini
**Skill:** `draft-task-review`
**Purpose:** Reusable dispatch template for Gemini's independent technical/specification review of one draft task.
**Authority:** Use the shared package, evidence, disposition, and lifecycle rules in `docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md`. This file supplies Gemini-specific skill activation, reference preflight, review boundaries, and dispatch wording. It does not replace the complete task or the template reference loaded for the review.

---

## Task identity and scope lock (mandatory)

Every populated Gemini prompt must prominently identify the target using its **complete exact filename**, including date, priority/type, descriptive basename, and `.md` extension. The prompt's title, background, objective, technical review focus, evaluation questions, project/repository, and attached task must all concern that same work item. Confirm the attached artifact's filename character-for-character and inspect enough of its opening/context to confirm its actual purpose matches the assignment. A matching filename alone is not sufficient if the prompt describes a different task.

If the prompt mixes workstreams, names one task but supplies review criteria for another, or the attachment identity/purpose cannot be confirmed, STOP before reviewing and ask the coordinator to correct the assignment. Do not choose which conflicting instruction to follow and do not issue a disposition. A report for a different task is not prior-review coverage for this task.

## Gemini-specific requirements

1. **Activate the installed skill in the assigned Gemini session.** The first instruction in every populated prompt must explicitly tell Gemini to activate `draft-task-review` and perform the assigned review. Immediately after that instruction, prominently state the exact draft-task filename, including its full date/priority/type/descriptive name and `.md` extension. Require Gemini to confirm that the attached/pasted task has that exact filename before reviewing; if it differs or cannot be confirmed, Gemini must STOP and ask which artifact is intended.
2. **Load the skill entry point and every mandatory reference.** Gemini must report what it actually loaded in that session. Do not infer successful activation from prior sessions or from the presence of a skill name in this prompt.
3. **Apply the two shared review standards.** Assess both (a) compliance with the current task template and required workflow structure, and (b) whether the task is technically sound, reasonable, complete, feasible, and appropriately scoped using your own knowledge and expertise. Do not treat these as separate reviewer roles or omit either standard. The complete task and current root `TASK_TEMPLATE.md` are both required review inputs. The current template must be available as an actual attachment or as a directly accessible, confirmed-current Project reference; a skill-bundled copy alone is not a substitute. Use the skill's bundled workflow references for skill preflight and procedural assistance.
4. **Handle reference availability transparently.** If a confirmed-current Project copy of root `TASK_TEMPLATE.md` is accessible, use it and report how it was confirmed current. Otherwise the coordinator must attach the current root `TASK_TEMPLATE.md`. If neither is available, STOP because template compliance cannot be assessed. If the Project-saved `REVIEW_AGENT_GUIDE.md` is unavailable, disclose that limitation and use the review procedure in this prompt plus the skill's bundled guidance as procedural aids; that guide is not an additional required artifact for supplied-package-only review. Stop if the skill or a mandatory bundled skill reference cannot be loaded, or if the complete task draft is missing/incomplete.
5. **The complete task draft MUST actually be supplied to Gemini.** A filename, repository path, commit SHA, or statement that an attachment is authoritative does not provide the task contents. Before sending the populated prompt, attach the exact revised task file or include its complete text in the prompt. If neither is present, Gemini must STOP. Do not expect Gemini to retrieve a private repository file from a path alone. Prior review reports and a revision summary are supplemental review history, not substitutes for the task itself.
6. **Avoid duplicate attachments only when the current source is confirmed available.** Do not reattach `TASK_TEMPLATE.md` when a confirmed-current Project copy is directly accessible; otherwise attach the current root template. The skill-bundled template alone does not satisfy this requirement. Attach the complete task draft and assignment-specific review history needed for this review.
7. **Follow the established reviewer sequence and first-GO stop rule.** For non-WVU/Samvera projects, Gemini follows Perplexity. For WVU/Samvera projects, Gemini follows Copilot and Perplexity. All reviewers apply both shared standards; the sequence is a review order, not a division of responsibilities. Dispatch Gemini only if the preceding reviewer has not issued GO after the applicable revision/re-check. The first independent GO ends the initial draft-review cycle; do not dispatch later reviewers or require unanimous GO unless the human explicitly requests additional coverage. The coordinator must include preceding report(s) and a revision summary when reconciliation is requested. Do not infer that Copilot belongs in a non-WVU/Samvera review.
8. **Respect the supplied access boundary.** Unless the assignment explicitly grants and verifies repository access, treat the task and review history as supplied evidence. Do not inspect the application repository, source files, Git state, local filesystem, database, or runtime environment. Do not claim repository or behavior verification.
9. **Read-only review.** Do not edit tasks, create files, dispatch implementation, promote tasks, commit, push, or make decisions reserved for the human.
10. **Reconcile prior findings independently.** When prior reports are supplied, assess each mandatory finding against the actual revised task. Do not accept the revision summary as proof and do not assume a prior review was correct. If a report is missing, state the limitation precisely.
11. **Distinguish technical facts from repository-dependent assumptions.** General framework/language knowledge may be used. Clearly identify which claims are established technical facts and which require application-repository or runtime evidence unavailable in this review.

---

## Copy-and-populate prompt

Replace every bracketed placeholder. Remove optional sections that do not apply, but do not remove the skill preflight, required-reference preflight, evidence boundary, or read-only authority.

```text
Activate your `draft-task-review` skill and perform the [REVIEW ROUND / ASSIGNMENT] independent technical/specification review of this task.

TASK UNDER REVIEW — EXACT FILENAME: [EXACT_TASK_FILENAME.md]
Before reviewing, verify that the attached/pasted draft's actual filename matches this exact filename character-for-character, including the .md extension. If it does not match or cannot be confirmed, STOP and ask the coordinator; do not review the mismatched artifact.

ASSIGNMENT

- Exact task filename: [EXACT_TASK_FILENAME.md]
- Task: [TASK FILENAME]
- Project: [PROJECT NAME]
- Application branch referenced by the task (context only; do not inspect unless explicitly authorized): [APPLICATION BRANCH / N/A]
- Agent-tasks source revision containing this draft and the required current references: [FULL COMMIT SHA]
- Authoritative task input: [ATTACHED TASK FILE — verify it is actually attached, or paste the complete task text below. A path or filename alone is not sufficient.]
- Review type: Independent draft review — template compliance AND independent technical reasonableness; NOT Git-aware codebase verification unless this assignment explicitly grants and verifies that access — NOT a code review.

1. SKILL AND REFERENCE PREFLIGHT

- Activate the installed `draft-task-review` skill for this Gemini session.
- Load its skill entry point and all mandatory references. Report the exact skill entry point and references successfully loaded.
- Load the skill's bundled `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md` as procedural references; report exactly what was loaded.
- Confirm the current root `TASK_TEMPLATE.md` is available as a complete attachment or a directly accessible, confirmed-current Project reference. A bundled skill copy alone is not sufficient. If neither the current template nor the complete task is available, STOP and request the missing artifact.
- If current Project-saved `REVIEW_AGENT_GUIDE.md` is directly available, consult it; otherwise disclose that limitation and use the review procedure in this prompt plus the skill's bundled guide as procedural aids.
- Do not claim that inaccessible or stale references were checked. Do not require Git/blob-SHA verification unless repository access is explicitly available.
- Avoid duplicate template attachments only when a confirmed-current Project copy is directly accessible. Otherwise the coordinator must attach the current root template. Attach the complete task and assignment-specific review history needed for this review.

2. REVIEW HISTORY — [PREVIOUS REVIEWER / ROUND]

[PASTE THE COMPLETE RELEVANT PRIOR REVIEW REPORT(S), OR STATE NONE.]

[PASTE A FINDING-BY-FINDING REVISION SUMMARY, OR STATE NONE.]

Treat prior reports as review history, not as proof of repository behavior. Independently inspect the revised task's actual requirements. For each prior mandatory finding, state whether the correction is present, adequate, introduces a new issue, and leaves anything unresolved. If a prior report is unavailable, state the exact reconciliation limitation.

3. REVIEW THE REVISED TASK

Review the attached task as the authoritative task revision. Do not simply accept the author's or coordinator's revision summary.

[INSERT TASK-SPECIFIC FINDING-BY-FINDING REVIEW INSTRUCTIONS.]

4. BOTH SHARED REVIEW STANDARDS

A. Template compliance: compare the complete task against the current root `TASK_TEMPLATE.md` and required workflow structure. Identify missing or materially altered required sections and distinguish these from optional formatting preferences.

B. Independent reasonableness: using your own knowledge and expertise, assess technical accuracy, assumptions, completeness, feasibility, bounded scope, dependencies, acceptance criteria, verification strategy, data/safety considerations, internal consistency, and whether the proposed work makes sense. Clearly identify repository-dependent claims that cannot be verified in this session.

[INSERT TASK-SPECIFIC TECHNICAL REVIEW FOCUS.]

Clearly separate:
- Established technical facts based on general language/framework knowledge.
- Facts stated in the supplied task or review history.
- Assumptions that require private repository, source, Git, database, or runtime evidence.
- Human decisions that remain open.

Do not claim to have verified application behavior or repository facts when they were not available to you.

5. BOUNDARIES AND AUTHORITY

- Review the supplied task, the workflow references loaded through the skill or directly available in the Gemini Project, and explicitly supplied review history.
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
- Bundled TASK_TEMPLATE.md and REVIEW_AGENT_GUIDE.md loaded:
- Current Project-saved copies of TASK_TEMPLATE.md / REVIEW_AGENT_GUIDE.md accessible and checked (or explicitly unavailable):
- Differences observed between bundled and Project-saved workflow references, if any:
- Missing or unverifiable items:

If the skill or a mandatory bundled skill reference cannot be loaded, STOP. If Project-saved copies of the workflow references are unavailable, disclose that limitation and proceed using the bundled skill references; do not issue a false claim that they were checked.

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

## 5. Template Compliance
Assess required template sections, draft status/lifecycle, dispatch/review boundaries, approval authority, and consistency with project-specific facts and decisions stated in the task.

## 6. Independent Reasonableness Assessment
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

- [ ] The prompt title, background, objective, technical review focus, evaluation questions, project/repository, and requested disposition all match the named task's actual purpose; no other task/workstream's review criteria are included.
- [ ] Every prior report supplied for reconciliation names this same complete task filename and reviewed revision; mis-scoped reports are excluded and clearly labeled.

- [ ] The populated prompt explicitly starts by telling Gemini to activate `draft-task-review`.
- [ ] The exact task filename is prominently stated near the beginning of the populated prompt, including the .md extension.
- [ ] The exact filename stated in the prompt matches the actual attached/pasted task artifact character-for-character; mismatch or uncertainty means do not dispatch.
- [ ] The exact task revision and agent-tasks source commit are identified.
- [ ] The complete revised task file is actually attached or its full text is embedded in the prompt; a path/filename alone is not accepted.
- [ ] The installed skill and its mandatory bundled references are available to Gemini.
- [ ] The prompt tells Gemini to use Project-saved copies of the template/review guide if directly accessible, but to disclose unavailability and proceed with bundled references rather than requiring Git/blob-SHA verification.
- [ ] Prior reports and a finding-by-finding revision summary are included when reconciliation is requested.
- [ ] No duplicate reference attachments are requested when Project-saved references are authoritative.
- [ ] The task-specific review instructions are complete.
- [ ] The supplied access boundary and read-only authority are explicit.
- [ ] The applicable reviewer lane is identified: Perplexity → Gemini for non-WVU/Samvera, or Copilot → Perplexity → Gemini for WVU/Samvera.
- [ ] The task remains in drafts; no promotion or implementation is authorized.
