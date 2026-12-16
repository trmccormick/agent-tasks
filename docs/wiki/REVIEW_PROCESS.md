# Review Process and Lessons

**Scope:** Shared review practices for draft task specifications across all projects using agent-tasks.

**Status:** Living knowledge document. Operational authority remains with `rules/GUARDRAILS.md`, `REVIEW_AGENT_GUIDE.md`, and the applicable procedures and templates in `docs/reviews/`.

## 1. Why the review process matters

Independent review is a major part of the agent-tasks workflow. It helps catch unclear scope, unsafe assumptions, incomplete evidence, inconsistent acceptance criteria, missing dependencies, and workflow defects before a task is approved for execution.

The process must remain useful rather than ceremonial. Reviewers should assess the current task revision against the relevant project context and governing templates, provide actionable findings, and distinguish actual blockers from optional improvements.

## 2. Review lifecycle

For a draft task:

1. The task remains in the canonical `tasks/backlog/drafts/` location throughout independent review and revision.
2. The human selects reviewers and the sequence appropriate to the task, risk, and available capabilities. Do not assume a fixed model roster or that a reviewer has access simply because of its product or model name.
3. Each reviewer must identify the exact task revision reviewed and the evidence actually available.
4. A `REVISE` disposition sends the task back for correction. Update the task in place, record the findings and disposition, and restart the review sequence as required by the governing workflow.
5. A `GO` satisfies the technical-review gate only as defined by the current workflow. It is not itself authorization to promote, dispatch, implement, commit, push, or deploy.
6. The human-controlled final readiness and promotion process remains separate from independent technical review.

The current reviewer lineup and any task-specific exception belong in the task's review history or handoff, not in this general knowledge page.

## 3. Evidence and access lessons

### Local agents and the shared checkout location

For the user's local review/planning agents, the normal repository access path is the local checkout, not a GitHub URL or an attachment package. All Git repositories pulled/cloned for this workflow are kept under `~/Documents/git/` on every laptop.

- Resolve the current machine's home directory, then look for the exact repository under `~/Documents/git/<repository-name>/`. For example: `~/Documents/git/agent-tasks/` and `~/Documents/git/<application-repository>/`.
- The absolute path differs by laptop/user account. Use the actual resolved path for the current machine; do not hard-code a path from another laptop (for example, do not assume `/Users/tam0013` on every machine).
- Local-agent prompts should name the exact repository-relative files and the expected local checkout path. Ask the agent to inspect the current local files directly, not to request attachments or rely on older pasted copies.
- Before making repository-state claims, the local agent must inspect the checkout's current branch, HEAD commit, and working-tree status. Distinguish committed content from uncommitted changes. Do not assume the local checkout is synchronized with origin or another laptop.
- Treat local repository access as the default for agents running in the user's local development environment. If the expected checkout is genuinely absent or unreadable, report the exact path and access failure; only then use a supplied-file fallback if the human chooses it.
- External/web reviewers are a different access case. If they cannot access a private repository, provide the required attachments and label the result attachment-only. Do not route a repository-dependent verification to an external reviewer who cannot inspect the source.

This is a routing distinction, not a guarantee that every model or remote session has filesystem access. Confirm that the assigned agent is actually running in the local environment before using the local-checkout prompt block.


### Identify what the reviewer actually inspected

Review reports should distinguish:
- **Direct verification:** material the reviewer independently inspected in the current session.
- **Supplied evidence:** files, excerpts, reports, logs, or screenshots provided to the reviewer.
- **Prior or dated claims:** information inherited from earlier status records or handoffs that was not rechecked.

A supplied file is not proof that the reviewer independently inspected the live repository. A repository link is not proof that the reviewer could access it.

### Package completeness and revision identity

When a reviewer relies on a supplied package, make sure the required task, template, and review guidance are available and identify the commit/revision they came from. Do not silently mix files from different revisions or review from memory when required source material is missing.

### Distinguish access and completion states

An unavailable reviewer or inaccessible response is not a completed review. Record the actual state clearly, for example:
- **UNAVAILABLE:** reviewer/capability is not available.
- **DISPATCH FAILED:** the review request could not be delivered or started.
- **RESPONSE INACCESSIBLE:** a response may exist but cannot be inspected.
- **COMPLETED — UNVERIFIED:** a response was received, but required evidence or claims have not been verified.
- **COMPLETED — VERIFIED:** the review and its required evidence have been inspected sufficiently to record a disposition.

Do not count failed or inaccessible attempts as completed reviews. Unverified claims cannot satisfy required checks; the primary coordinator must verify them independently or record the affected check as blocked/unverified.

### Reconcile conflicting evidence

Delegated reviewer or subagent findings are corroborating evidence, not automatic authority over contradictory primary observations. When consequential evidence disagrees:
1. Recheck the relevant source directly where access permits.
2. Compare the revision, branch/HEAD, paths, and actual file state involved.
3. Preserve both observations and document how the discrepancy was resolved.
4. Do not pass the affected safety or readiness gate while the discrepancy remains unresolved. Record it as blocked when necessary.

## 4. Recurring review failure patterns to watch

These are patterns to actively check for and update as more reviews provide evidence:

- **Reviewing stale revisions:** reviewer uses an earlier task copy or cannot identify the revision reviewed.
- **Incomplete review inputs:** required template, guide, project context, or evidence is missing.
- **Access mistaken for verification:** a URL or supplied excerpt is treated as proof of live repository access.
- **Unclear outcome reporting:** unavailable, failed, inaccessible, unverified, and completed reviews are conflated.
- **Conflicting agent observations:** delegated findings disagree with the primary agent's inspection and are not reconciled.
- **Scope creep through review:** optional improvements become mandatory without a clear risk or human decision.
- **Workflow instructions drift:** task, template, review guide, and guardrails describe different paths, statuses, or approval authority.
- **Evidence-free PASS claims:** a reviewer marks a check as passing without stating what was inspected.
- **Premature advancement:** a reviewer GO is mistaken for human approval to promote or dispatch a task.
- **Re-litigating a human-validated project choice:** a task or reviewer treats an already-created, pre-tested branch/configuration as a new candidate requiring approval because the supplied review package omits project history. Record the human-confirmed decision and its provenance in the task; have the repository-aware checker verify that the live peer repositories and target lockfile still use the same remote/ref/revision. Do not repeat completed creator validation or add a second approval gate. If live repository evidence conflicts with the reported choice, preserve both observations and stop for reconciliation.
- **Non-convergent review rotation:** repeated full reviews keep generating new low-severity or optional findings after the governing workflow's re-check limit. Stop at the limit and ask the human to choose the direct lane or another explicit route; do not silently continue the rotation. Subsequent direct review should focus on the unresolved mandatory findings and repository-specific verification.

These are review prompts, not assumptions that every task has each defect.

## 5. Turning lessons into process improvements

After each substantive review round:

1. Identify findings that are specific to the reviewed task versus patterns that may recur across projects.
2. Add or update only the reusable lesson here, with enough context to explain the problem and prevention.
3. If the lesson changes required agent behavior, update the authoritative operational guide, checklist, or prompt template in its existing location.
4. Check related documentation for contradictions and add cross-links rather than creating duplicate procedures.
5. Record task-specific disposition, findings, and revision details in the task's own review history.
6. Revisit older lessons when subsequent experience confirms, refines, or supersedes them.

Do not turn every reviewer preference into a global rule. Separate established requirements, evidence-backed recommendations, and proposed changes awaiting human agreement.

## 6. First-round reviewer skills and session configurations

The first independent technical-review round uses reviewer-specific preparation in addition to the shared review prompt. These are part of the review system and should be maintained and evaluated alongside the written workflow.

### Perplexity — Project reference configuration

- Perplexity's first-round role is the first independent, non-repository-aware technical/specification review in the applicable project sequence.
- Its reviewer setup uses the configured Perplexity Project and its reference files. Treat this as a Project-level configuration, not as proof that a standalone `SKILL.md` is installed.
- The Project references should support assessment of template fit, task completeness and clarity, scope, acceptance criteria, dependencies, technical assumptions, feasibility, documentation contradictions, and ambiguity.
- Before each review, confirm the existing Perplexity session can access the current task package and its configured reference materials. Reusing an existing session does not prove that its references or attachments are current.
- Record upload, context-length, or other session limitations as an inability to complete the review, not as a technical disposition.

### Gemini — `draft-task-review` Skill

- Gemini's role is an independent technical/specification review after mandatory findings from the preceding reviewer have been incorporated.
- The reusable Skill is named `draft-task-review` and has a `SKILL.md` entry point with bundled references, including `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md`.
- Those bundled references are procedural aids. They may be stale and must never silently replace the current root template or current project guide required in the review package.
- The Skill's preflight must verify that the exact Gemini session can load the Skill and mandatory references. It must report what was loaded and pause if required material is unavailable or cannot be reconciled with the current shared source.
- Initial testing demonstrated the value of this safeguard: the Skill paused rather than treating its dated bundled copies as verified current project artifacts.

### Copilot — Draft Review Assistant (technical-only review)

- **Observed role after the December 15, 2026 skill adjustment:** Copilot's Draft Review Assistant is used for a focused technical review of the supplied draft. It assesses technical reasoning, investigation design, dependency and runtime implications, remediation safety, validation, acceptance criteria, and technical stop conditions.
- **Explicit exclusions:** this Copilot review lane does not inspect or claim to verify Git state, branches, commits, repository contents, live Dependabot alerts, current package versions, or runtime state. Those checks belong to a repository-aware agent or implementation-time evidence gathering. A supplied task may contain repository-specific assertions, but Copilot must label them as supplied/unverified rather than convert them into verified facts.
- **Observed prompt/response contract:** the review request asks Copilot to read the complete exact attachment from scratch; return one GO, REVISE, or STOP disposition; cite the task section/wording for each finding; explain the technical risk; give a specific correction; and separate mandatory corrections from optional improvements. It is read-only and must not rewrite the task, edit files, promote, dispatch, or implement.
- **What this adjustment improved:** the resulting ACDA review stayed within technical content, explicitly declared that no repository or live-alert verification occurred, did not invent package/CVE/version details, and separated five mandatory technical corrections from three optional improvements. This makes its output actionable without implying capabilities it did not exercise.
- **Known limitation:** the review still noted that it had not been given the governing review guide/template and therefore could not certify template conformance. That is acceptable for this deliberately technical-only pass, provided the subsequent reviewer lane covers its assigned broader specification/template checks. Do not treat Copilot's technical GO as the complete review gate.
- **Configuration provenance:** the Copilot skill is maintained in the external Copilot/Microsoft environment, not as a versioned skill file in this repository. This section records the owner's report that the skill was adjusted and the behavior observed in this review; it does not claim to preserve or independently inspect the external skill source. Keep the actual Copilot skill's own version/change history in its host environment if available.

### Implications for other reviewers

Do not copy Copilot's exclusions wholesale into every agent skill. The useful change is **explicit role boundaries and evidence claims**, not making all reviewers technically narrow or forbidding all repository access.

- **Perplexity Project reviewer:** its documented first-round role is an independent non-repository-aware technical/specification review. Keep that broader role: task completeness, template fit, scope, dependencies, assumptions, feasibility, acceptance criteria, and ambiguity. It should clearly label attachment/supplied evidence and must not claim live repository verification. The next Perplexity review is a good test of whether its project references and prompt already enforce this distinction; do not change its Project configuration pre-emptively.
- **Gemini `draft-task-review` Skill:** retain its independent technical/specification and template-oriented role, including its preflight for current mandatory references. Do not narrow it to Copilot's technical-only scope. Evaluate whether its instructions explicitly distinguish supplied facts from direct verification and separate mandatory defects from optional suggestions; adjust only if an actual review demonstrates a gap.
- **Repository-aware final checker/local agents:** preserve their separate responsibility for live repository, Git, path, and implementation-evidence checks. Copilot's technical-only lane is complementary, not a replacement for those checks.
- **Shared prompt practice:** state the reviewer's exact role, what evidence it can inspect, what it must not claim, required disposition/report structure, and read-only boundary in each dispatch. Require explicit labels for direct verification, supplied evidence, and unverified implementation-time questions. Keep one reviewer from being asked to certify facts outside its access or assigned remit.

### December 15, 2026 — Gemini supplied-package review prompt failure

The ACDA Dependabot task's third-stage Gemini review exposed a prompt-construction failure. The first prompt required Gemini, an external supplied-package-only reviewer, to verify a private Git commit and current repository references it could not access, and asked it to reconcile Copilot and Perplexity findings without supplying those reports. Gemini correctly returned STOP for those unmet prompt prerequisites; that STOP described the review package/access mismatch, not a defect in the task specification.

A follow-up prompt then overcorrected by telling Gemini to use bundled Skill copies as fallbacks and by omitting the current root template, current ACDA project guide, and the two prior review reports. Gemini returned GO against its bundled references, but that did not satisfy the shared three-current-file package rule or enable a complete reconciliation of the earlier reviews. Treat that GO as a useful substantive assessment of the supplied draft, not as proof that every required review-package input was present.

**Reusable corrections:**

1. Select the access profile from the actual Gemini session. For the external supplied-package-only session, do not require live Git, private GitHub, branch, commit, alert, or runtime verification. A supplied commit SHA is identification context unless the reviewer can actually verify it.
2. Attach the complete draft, current root `TASK_TEMPLATE.md`, and current project guide from the same agent-tasks commit. The Skill's bundled `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md` are procedural aids, not substitutes for those current review artifacts.
3. For a third-stage Copilot → Perplexity → Gemini review, include both preceding reports and a concise revision summary. If a report is missing, Gemini may review the draft independently but must explicitly limit its reconciliation claims; do not ask it to evaluate evidence it was not given.
4. A missing required current artifact is a package/preflight blocker; inability to access live Git is not. Keep package completeness, task disposition, and implementation-time repository verification as separate questions.
5. Keep the draft's `backlog/drafts/` path during independent reviews. The final checker updates the dispatch `Task:` path and all other location references during authorized promotion. Do not ask the reviewer to rewrite a draft path prematurely.
6. Treat exact heading differences according to the template's actual requirements. Missing required content or a mandatory exact heading is a conformance defect; a different heading that contains the required substance is an optional consistency note, not automatically a blocker.

The shared prompt template and access guide were updated to encode these safeguards. The Gemini Skill itself is session-managed and is not versioned in this repository; when its instructions need changing, update the Skill in its host environment as well, then keep this repository's dispatch procedure aligned.

### Shared skill/configuration safeguards

1. Skill or Project configuration access is a preflight check, separate from the actual task review.
2. Check the exact session being used. Do not infer installed skills, Project references, or permissions from the provider/model name or another session.
3. Identify each reviewer-specific setup by its actual name and type: installed Skill, Project reference configuration, or ordinary prompt/template. Do not call all of them Skills.
4. Record the skill/configuration version or reference state when available, and note whether mandatory references were loaded.
5. Always supply or directly access the current task, root `TASK_TEMPLATE.md`, and current project guide as required by the shared review procedure. Bundled copies are not substitutes.
6. Continue testing these first-round setups against real review assignments. Record observed failures, successful safeguards, and needed changes here; update the corresponding skill/configuration and operational prompt only when the evidence supports a change.

**Repository-location note:** The Perplexity Project configuration and Gemini Skill bundle were not present as files in the `agent-tasks` main-branch tree when this section was added. This wiki records their names and operational roles without inventing repository links or implying those external/session-managed resources are versioned here. The shared supplied-package prompt remains [`prompts/templates/TASK_COMPLIANCE_REVIEW.md`](../../prompts/templates/TASK_COMPLIANCE_REVIEW.md), and its skill preflight requirements are also reflected in [`docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md`](../reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md).

## 7. Relationship to operational documentation

- `rules/GUARDRAILS.md` — cross-project execution and authority constraints.
- `REVIEW_AGENT_GUIDE.md` — reviewer responsibilities, evidence standards, and review authority.
- `docs/reviews/REVIEW_AGENT_WORKFLOW.md` — operational review sequence and procedure.
- `docs/reviews/REVIEWER_ACCESS_GUIDE.md` — access profiles and supplied-package preparation.
- `docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md` — reusable draft-review dispatch prompt.
- `docs/reviews/` — operational review templates and supporting material.

If this page and an operational authority disagree, follow the governing operational document and reconcile the documentation. This wiki explains accumulated knowledge; it does not silently override established policy.
