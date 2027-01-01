# Review Lessons and Reviewer Configurations

**Scope:** Accumulated cross-project review lessons, observed reviewer configurations, access notes, and process-improvement history.

**Status:** Supporting reference, not a separate workflow or agent-governance rule. The current recommended review sequence and handoffs are maintained in `REVIEW_WORKFLOW.md`. Use these notes as evidence and historical context; revalidate provider, skill, runtime, and access observations before relying on them. Mandatory agent authority and safety constraints remain in `rules/GUARDRAILS.md`. Initial reviewer instructions are in `REVIEW_AGENT_GUIDE.md`; Git-aware validation and reusable prompts remain in `docs/reviews/`.

## 1. Evidence and access lessons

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

Follow the reviewer-specific prompt template for the applicable lane. For GalaxyGame, send only the populated Perplexity or Gemini prompt and the complete task draft; their configured Project/Skill references provide the current `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md`. Include prior findings/revision summaries in prompt text only when re-review reconciliation is needed. Do not duplicate package rules here or mix files from different revisions.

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

## 2. Recurring review failure patterns to watch

These are patterns to actively check for and update as more reviews provide evidence:

- **Reviewing stale revisions:** reviewer uses an earlier task copy or cannot identify the revision reviewed.
- **Incomplete review inputs:** required template, guide, project context, or evidence is missing.
- **Access mistaken for verification:** a URL or supplied excerpt is treated as proof of live repository access.
- **Reviewer role confusion:** a template/specification reviewer without codebase access is asked to certify live source, Git, dependency, or runtime facts; keep that work with the Git-aware reviewer.
- **Approved-task accumulation:** multiple tasks sit in `backlog/current/` waiting for implementation, creating a stale approved queue; prepare drafts in parallel, but promote just in time and dispatch promptly.
- **Unclear outcome reporting:** unavailable, failed, inaccessible, unverified, and completed reviews are conflated.
- **Conflicting agent observations:** delegated findings disagree with the primary agent's inspection and are not reconciled.
- **Scope creep through review:** optional improvements become mandatory without a clear risk or human decision.
- **Workflow instructions drift:** task, template, review guide, and guardrails describe different paths, statuses, or approval authority.
- **Evidence-free PASS claims:** a reviewer marks a check as passing without stating what was inspected.
- **Premature advancement:** a reviewer GO is mistaken for human approval to promote or dispatch a task.
- **Re-litigating a human-validated project choice:** a task or reviewer treats an already-created, pre-tested branch/configuration as a new candidate requiring approval because the supplied review package omits project history. Record the human-confirmed decision and its provenance in the task; have the repository-aware checker verify that the live peer repositories and target lockfile still use the same remote/ref/revision. Do not repeat completed creator validation or add a second approval gate. If live repository evidence conflicts with the reported choice, preserve both observations and stop for reconciliation.
- **Non-convergent review rotation:** repeated full reviews keep generating new low-severity or optional findings after the governing workflow's re-check limit. Stop at the limit and ask the human to choose the direct lane or another explicit route; do not silently continue the rotation. Subsequent direct review should focus on the unresolved mandatory findings and repository-specific verification.

These are review prompts, not assumptions that every task has each defect.

## 3. Turning lessons into process improvements

After each substantive review round:

1. Identify findings that are specific to the reviewed task versus patterns that may recur across projects.
2. Add or update only the reusable lesson here, with enough context to explain the problem and prevention.
3. If the lesson changes required agent behavior, update the authoritative operational guide, checklist, or prompt template in its existing location.
4. Check related documentation for contradictions and add cross-links rather than creating duplicate procedures.
5. Record task-specific disposition, findings, and revision details in the task's own review history.
6. Revisit older lessons when subsequent experience confirms, refines, or supersedes them.

Do not turn every reviewer preference into a global rule. Separate established requirements, evidence-backed recommendations, and proposed changes awaiting human agreement.

## 4. Reviewer configurations and session requirements

The current preferred initial sequences are described in `REVIEW_WORKFLOW.md`. Project `SESSION_GUIDANCE.md` files may document project-specific preferences or specialist roles. Revalidate any provider-specific setup, access, and availability before dispatch. Reviewer-specific preparation supplements the shared workflow and should be maintained and evaluated alongside it.

### Perplexity — Project reference configuration

- Perplexity participates in the configured initial sequence. It assesses both template compliance and independent technical reasonableness using its own knowledge, loading the current template and review guide from the configured Project references. Its Project configuration affects reference/session preparation, not the review standards or a narrower role.
- Its reviewer setup uses the configured Perplexity Project and its reference files. Treat this as a Project-level configuration, not as proof that a standalone `SKILL.md` is installed.
- The Project references should support assessment of template fit, task completeness and clarity, scope, acceptance criteria, dependencies, technical assumptions, feasibility, documentation contradictions, and ambiguity.
- Before each review, confirm the existing Perplexity session can access the current task package and its configured reference materials. Reusing an existing session does not prove that its references or attachments are current.
- Record upload, context-length, or other session limitations as an inability to complete the review, not as a technical disposition.

### Gemini — `draft-task-review` Skill

- Gemini participates in the same configured sequence and applies the same two standards as the other initial reviewers. After substantive revisions, repeat the applicable sequence only while no reviewer has issued GO; one independent GO is sufficient to proceed to Git-aware validation. Do not require every reviewer to issue GO.
- The reusable Skill is named `draft-task-review` and has a `SKILL.md` entry point with references including the current `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md`. Gemini receives only the populated prompt and complete task draft; do not attach the reference files.
- Those bundled references are procedural aids. They may be stale and must never silently replace the current root template or current project guide required in the review package.
- The Skill's preflight must verify that the exact Gemini session can load the Skill and mandatory references. It must report what was loaded and pause if required material is unavailable or cannot be reconciled with the current shared source.

### Copilot — Draft Review Assistant

- **Observed setup after the December 15, 2026 skill adjustment:** Copilot's Draft Review Assistant participates in the WVU/Samvera initial sequence when available. It applies the same two standards as Perplexity and Gemini: template compliance and independent reasonableness using its own knowledge. Its skill/session configuration may require small setup accommodations, but does not narrow its review remit or make it a Git-aware reviewer.
- **Evidence boundary:** when Copilot is used in supplied-package-only mode, it must label repository-specific assertions as supplied/unverified and must not claim live verification of Git state, branches, commits, repository contents, current package versions, or runtime state. A session with actual authorized repository access must report the access and evidence it directly inspected; live repository validation remains the distinct Git-aware stage.
- **Observed prompt/response contract:** the review request asks Copilot to read the complete exact attachment from scratch; return one GO, REVISE, or STOP disposition; cite the task section/wording for each finding; explain the technical risk; give a specific correction; and separate mandatory corrections from optional improvements. It is read-only and must not rewrite the task, edit files, promote, dispatch, or implement.
- **Configuration provenance:** the Copilot skill is maintained in the external Copilot/Microsoft environment, not as a versioned skill file in this repository. This section records the owner's report that the skill was adjusted and the behavior observed in this review; it does not claim to preserve or independently inspect the external skill source. Keep the actual Copilot skill's own version/change history in its host environment if available.

### Optional additional reviewers

The preferred initial sequence does not prohibit other reviewers. Claude, Grok, GitHub Copilot models (including Haiku), and Qwen are available optional candidates. Add one when its distinct expertise, actual repository access, technical perspective, or independent challenge is useful for the task. Do not add them ceremonially, require every one on every task, or let an optional reviewer silently displace Perplexity/Gemini (or the WVU/Samvera sequence). A human may explicitly choose a different arrangement for a particular task.

### Implications for other reviewers

Do not copy Copilot's exclusions wholesale into every agent skill. The useful change is a common review process with small skill-specific setup accommodations and accurate evidence claims—not different reviewer methodologies or a division of the two standards.

- **Perplexity and Gemini for GalaxyGame:** both apply the same two standards—template compliance and independent reasonableness. Do not assign one standard to one reviewer or create provider-specific review methodologies. Their differences are limited to skill/Project setup, reference loading, and actual session access.
- **Git-aware reviewer:** after at least one initial reviewer issues GO, inspect the live codebase and project wiki/guidance. Verify whether the task's implementation claims are accurate, whether the documented architecture and operational context are current, and whether the proposed work is actually needed and aligned with project direction. Report code/wiki discrepancies and recommended task corrections.
- **Shared prompt practice:** state the reviewer's exact role, what evidence it can inspect, what it must not claim, required disposition/report structure, and read-only boundary in each dispatch. Require explicit labels for direct verification, supplied evidence, and unverified implementation-time questions. Keep one reviewer from being asked to certify facts outside its access or assigned remit.

### Reusable lessons from the December 15, 2026 Gemini/ACDA review

The ACDA review exposed a package/access mismatch and a later overcorrection. Preserve the lessons without treating the incident narrative as standing procedure:

1. Select access instructions from the actual reviewer session. Do not require a supplied-package-only reviewer to verify private Git, branches, commits, alerts, or runtime state.
2. Follow the canonical prompt's current-artifact requirements; bundled Skill copies are not substitutes.
3. When reconciliation is requested, supply the preceding reports and revision summary using the canonical prompt's supported transport options.
4. A missing required current artifact is a package/preflight blocker; lack of live Git access alone is not.
5. Keep package completeness, task disposition, and implementation-time repository verification separate.
6. Preserve the draft path through review; the final checker updates paths during authorized promotion.
7. Apply the template's actual requirements rather than treating harmless heading differences as automatic defects.

The incident chronology and original prompt failures are preserved in [the December 15 Gemini/ACDA review workflow incident summary](../../projects/agent-tasks/summaries/2026-12-15-REVIEW-WORKFLOW-GEMINI-ACDA-PACKAGE-INCIDENT.md). The canonical package procedure is maintained in `docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md`.

### Reusable lessons from the December 20, 2026 task-identity mismatch

A review prompt was prepared with the Documentation Boundary title, background, and evaluation questions but identified the new AccessPoint/Lava Tube task by filename. The reviewer followed the mixed assignment and returned a report that was not a valid review of the named task. The filename alone did not protect against a prompt whose substantive instructions described another workstream.

Required safeguards now apply across prompt preparation, initial review, later-round reconciliation, and final promotion:

1. State the complete exact task filename prominently, including date, priority/type, descriptive basename, and extension. A shortened title or path alone is insufficient.
2. Cross-check the prompt title, background, objective, evaluation questions, project/repository, requested review stage, task attachment, and prior reports against the same task's actual purpose and scope.
3. Confirm that the attachment filename matches character-for-character and that its contents match the assignment. Filename agreement alone is not enough.
4. Verify every prior report being counted as review coverage names the same complete task filename and revision. Mis-scoped reports remain audit artifacts; they do not count as a completed review and must not drive task changes without independent validation.
5. If any identity or scope check fails, stop before dispatch/review/promotion and correct the package. Do not choose between conflicting prompt sections or infer intent from whichever task name appears last.
6. Use the canonical prompt template and pre-send checklist. The coordinator identifies the governing document path in the handoff rather than recreating the process from memory.

The December 20 incident also reinforced that the final-promotion prompt is an administrative cleanup/readiness gate, not a substitute for missing independent reviews. It may be used only after the required review coverage and human final review are actually complete for that exact task.

### Shared skill/configuration safeguards

1. Skill or Project configuration access is a preflight check, separate from the actual task review.
2. Check the exact session being used. Do not infer installed skills, Project references, or permissions from the provider/model name or another session.
3. Identify each reviewer-specific setup by its actual name and type: installed Skill, Project reference configuration, or ordinary prompt/template. Do not call all of them Skills.
4. Record the skill/configuration version or reference state when available, and note whether mandatory references were loaded.
5. Use the canonical draft-review prompt template for current artifacts and supplied-package preparation. Skill-bundled copies remain procedural aids, never substitutes for current source files.
6. Continue testing these first-round setups against real review assignments. Record observed failures, successful safeguards, and needed changes here; update the corresponding skill/configuration and operational prompt only when the evidence supports a change.

**Repository-location note:** The Perplexity Project configuration and Gemini Skill bundle were not present as files in the `agent-tasks` main-branch tree when this section was added. This supporting record preserves their names and reported operational roles without inventing repository links or implying those external/session-managed resources are versioned here. The canonical supplied-package and general draft-review prompt is [`docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md`](../../docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md). The former `prompts/templates/TASK_COMPLIANCE_REVIEW.md` is retained only as a superseded compatibility pointer.

## 7. Relationship to the current workflow and supporting documentation

- `rules/GUARDRAILS.md` — cross-project execution and authority constraints.
- `REVIEW_AGENT_GUIDE.md` — initial web reviewer responsibilities, evidence boundaries, and report format.
- `docs/reviews/GIT_AWARE_REVIEW_GUIDE.md` — live codebase, wiki, and project-need validation.
- `docs/reviews/REVIEW_AGENT_WORKFLOW.md` — operational review sequence and procedure.
- `docs/reviews/REVIEWER_ACCESS_GUIDE.md` — actual-session access profiles.
- `docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md` — reusable draft-review dispatch prompt.
- `docs/reviews/` — operational review templates and supporting material.

If this page and an operational authority disagree, follow the governing operational document and reconcile the documentation. This wiki explains accumulated knowledge; it does not silently override established policy.
