# Review Process and Lessons

**Scope:** Shared review practices for draft task specifications across all projects using agent-tasks.

**Status:** Living process guide. Canonical review requirements and authority are defined by `rules/TASK_REVIEW.md` and `rules/GUARDRAILS.md`. This page explains practical sequencing, examples, and lessons; reviewer prompts and report formats remain in `REVIEW_AGENT_GUIDE.md` and `docs/reviews/`.

## 1. Why the review process matters

Independent review is a major part of the agent-tasks workflow. It helps catch unclear scope, unsafe assumptions, incomplete evidence, inconsistent acceptance criteria, missing dependencies, and workflow defects before a task is approved for execution.

The process must remain useful rather than ceremonial. Reviewers should assess the current task revision against the relevant project context and governing templates, provide actionable findings, and distinguish actual blockers from optional improvements.

## 2. Review lifecycle

For a task being prepared:

1. Drafting may begin at any point; it is not gated on the previous task finishing. A task remains in the canonical `tasks/backlog/drafts/` location while it is being developed, reviewed, and awaiting human approval.
2. When a new task is derived from older tasks, first distill durable, reusable knowledge into the appropriate project wiki pages. Keep the new task focused on the work still to be done; do not perpetuate obsolete task histories or duplicate enduring documentation in every new task.
3. Select independent reviewers and sequence according to the project's `SESSION_GUIDANCE.md`, task risk, required expertise, actual access, availability, and evidence needs. Do not impose a global provider lineup or fixed order. Specification reviewers assess the task against the canonical template and project guidance: omissions, ambiguity, acceptance criteria, validation, risks, dependencies, technical assumptions, and contradictions. A supplied-material reviewer must not claim to verify repository contents, Git state, implementation, or runtime behavior unless the actual session provides that access and the reviewer uses it.
4. When repository facts materially affect correctness, ensure an independent repository-aware review by a reviewer with actual checkout or equivalent direct access. Choose based on access and independence, not model name. If no reviewer can inspect the repository, record the limitation and do not present attachment-only review as live codebase verification. A repository-aware reviewer identifies the repository, branch, HEAD, and working-tree state inspected.
5. Each reviewer must identify the exact task revision reviewed and the evidence actually available. A `REVISE` disposition sends the task back for correction. Update the task in place and record findings and dispositions. Targeted re-checks follow the governing review guide; do not restart every earlier review stage unless that guide requires it.
6. Reviewer `GO` dispositions complete their assigned review responsibilities; they do not authorize promotion, dispatch, implementation, commit, push, or deployment. Once the required review stages pass, the human performs the substantive final review and decides whether to approve the task for execution.
7. The human-controlled final readiness and promotion process remains separate from the reviews. The human's final-pass handoff authorizes the designated checker to complete the procedural readiness check and promote on PASS; reviewer GO alone does not.

Draft preparation and review of the next task can proceed while an already-dispatched task is being implemented. Drafts may therefore be in progress concurrently; approved tasks should not be accumulated in `current/`.

## 2.1 Draft task final-readiness and promotion workflow

This is the practical explanation of the lifecycle defined by `rules/TASK_REVIEW.md` and `rules/GUARDRAILS.md`. Project-specific task roots and reviewer configurations may differ; preserve the layout and reviewer preferences documented by that project's guidance. The final-check handoff template is [`docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`](../reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md).

### A. Draft, knowledge curation, and initial reviews

1. Create or update a task in the project's `tasks/backlog/drafts/` directory with `status: draft` (unless the project has a documented equivalent layout). Drafting may begin whenever useful, including while another task is active.
2. If the draft is based on older tasks, move enduring lessons, architecture facts, reusable validation guidance, and other lasting knowledge into the appropriate project wiki pages. Keep task-specific scope, acceptance criteria, and implementation instructions in the new task; avoid copying stale task chronology forward.
3. Keep the task at that draft location throughout the review sequence, requested revisions, targeted re-checks, and the human's final review. Do not promote it early or rewrite dispatch paths prematurely.
4. Select the initial independent reviewer lineup and order from the project's `SESSION_GUIDANCE.md` and current capabilities. Iterate among applicable reviewers until mandatory findings are resolved and the task is ready for human consideration. Each reviewer assesses completeness, clarity, scope, assumptions, acceptance criteria, validation, dependencies, risks, and consistency. Reviewers without live repository access must label repository-specific assertions as supplied/unverified.
5. Incorporate mandatory findings into the same draft and obtain targeted re-checks as needed. Record the exact revision, evidence available, findings, and disposition in the project's established review records. A `REVISE` returns the draft for correction; a reviewer `GO` completes only that review responsibility. The agent that created or materially drafted the task generally stays out of the review cycle because it normally incorporates the findings and updates the task. Prefer independent reviewers; if creator participation is unavoidable, obtain human direction and disclose that it is not independent.

### B. Git-aware codebase review

6. When repository access permits and repository facts matter, select an independent Git-aware reviewer with actual access. Exclude the task creator from review when practical because the creator usually incorporates findings and updates the task.
7. Confirm access for the exact repository and session before assigning Git-aware work. Public-repository access may make an external Git-aware review possible. Private-repository access is not implied by model identity or by access to a different repository. ChatGPT cannot inspect WVU Libraries' private wvulibraries repositories. Claude and Grok can still review supplied task materials for private repositories in the standard review cycle, but must not describe that as Git-aware verification. Where external Git-aware access is unavailable, an equipped local Haiku session may serve as the backup; otherwise document the uncovered codebase-verification limitation and do not mislabel a supplied-package review.
8. The Git-aware reviewer, when assigned, determines whether the proposed work accurately reflects the live codebase: relevant models, services, configuration, dependencies, architecture, existing behavior, implementation constraints, and repository-specific risks. It identifies the exact repository, branch, HEAD, and working-tree state actually inspected and distinguishes committed code from local changes. It focuses on codebase correctness and implementation expectations rather than repeating the template-completeness review. If it finds mandatory defects, return the same draft for correction and targeted re-check as required.

### C. Human final review and authorization

9. The human reviews the consolidated task and all required review outcomes, including the Git-aware codebase review when one was possible. If repository privacy or session access prevented that review, the human reviews the documented limitation and decides whether the available evidence is sufficient or whether a local reviewer/additional evidence is needed. The human makes the substantive decision whether to approve the task for execution. If more work is needed, the task remains a draft and returns for revision or review.
10. When satisfied, the human sends the exact revised draft to the designated final checker using the canonical final-promotion prompt. **Sending that final-pass handoff is explicit authorization to complete the final readiness check and promote this task if it passes.** It is not a request for another readiness report followed by another approval. No second approval is required after a successful check.

### D. Designated final readiness check

11. The final checker must have direct access to the `agent-tasks` checkout and the relevant project repository, or an equivalent environment capable of verifying the required repository evidence. The role is capability-based; Qwen is commonly used but is not a mandatory model or provider.
12. Read the task, applicable project guidance, completed initial review records, any Git-aware review record (or the documented reason it could not be completed), and canonical promotion instructions. Confirm the task is still at the stated draft path, its status is `draft`, and the proposed destination is valid.
13. Complete the task's final-readiness checklist. The checker owns this record: inspect each item against evidence and check every box that is verified, even if the task author left it unchecked. **Unchecked boxes are pending final-check work, not blockers by themselves.** The human's final-pass handoff authorizes this check and promotion on PASS; Qwen is not being asked to make the substantive scope/technical approval decision or to request another approval.
14. Verify required review coverage and dispositions, that mandatory findings are resolved, and that concrete paths, references, dependencies, lifecycle metadata, indexes, and required project README references are correct. Correct safe, in-scope task/path/readiness defects and re-verify them. Do not repeat the reviewers' substantive work or expand the approved scope.
15. Stop only for a genuine substantive blocker: missing required review coverage or disposition, a failed criterion, essential evidence that cannot be verified, a contradictory repository state, or an invalid/undocumented destination. Leave the task in drafts, keep failed boxes unchecked, and report the precise evidence gap. Do not stop merely because the checklist began unchecked, and do not ask for the same final approval again.

### E. Promotion on PASS

16. Use `tasks/backlog/current/` as the default approved destination. A different workstream/phase folder is allowed only when it already exists and its README/project guidance defines purpose, prerequisites, dependencies, and dispatch sequence. Never invent a destination during promotion.
17. Promotion completes the approval-to-backlog transition only. The task remains in approved backlog until the human separately dispatches it; do not move it to `active/` or begin implementation based on the final-pass handoff.
18. Before moving, curate the task for implementation: incorporate implementation-relevant review conclusions into the technical instructions and acceptance criteria; remove draft-only notes and reviewer-by-reviewer narrative; preserve the complete audit trail in the existing review records. Do not discard the only copy of review evidence.
19. Move the existing file with `git mv` from drafts to the approved destination, preserving its filename. Change YAML `status: draft` to `status: backlog` (or the project's documented approved status). Update the task's self-paths, dispatch paths/commands, links, indexes, and any other location-dependent references affected by the move. Preserve approved technical scope.
20. Verify the source path no longer exists, the destination is tracked and contains the task, the approved status is correct, all required readiness boxes are complete, and exactly one copy of that filename exists under the project's task tree. Report the final path and verification evidence.

### F. Dispatch and parallel preparation

Promotion and dispatch are separate lifecycle actions. After successful promotion, leave the task in approved backlog until the human explicitly dispatches it. On dispatch, move it to `tasks/active/`, change the status to `active`, update affected references, and verify the move before implementation begins.

Once implementation is running, begin preparing the next task in `drafts/`. Its drafting and initial review stages can proceed in parallel with the active implementation. This is how work is kept moving without maintaining a stale queue of approved tasks. If an exceptional delay prevents immediate dispatch after promotion, revalidate the task's assumptions, dependencies, review dispositions, referenced evidence, and target repository state before dispatch; if material facts or scope have changed, return it to the appropriate review/approval gate rather than dispatching stale instructions.

Do not implement, create branches, commit, push, or deploy as part of final promotion unless separately authorized.

**Operating principle:** independent reviewers challenge the specification and, when needed, inspect the live codebase; the task creator generally incorporates findings rather than reviewing their own work; the human decides whether to authorize the final readiness check; the designated checker verifies and promotes on PASS; the approved task remains in backlog until separately dispatched by the human. Reviewer selection is project-specific, but evidence boundaries and independence remain mandatory.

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

Follow `docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md` for the required current artifacts, supplemental prior-round reports, revision summaries, and supplied-package transport. Do not duplicate package rules here or silently mix files from different revisions.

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

## 5. Turning lessons into process improvements

After each substantive review round:

1. Identify findings that are specific to the reviewed task versus patterns that may recur across projects.
2. Add or update only the reusable lesson here, with enough context to explain the problem and prevention.
3. If the lesson changes required agent behavior, update the authoritative operational guide, checklist, or prompt template in its existing location.
4. Check related documentation for contradictions and add cross-links rather than creating duplicate procedures.
5. Record task-specific disposition, findings, and revision details in the task's own review history.
6. Revisit older lessons when subsequent experience confirms, refines, or supersedes them.

Do not turn every reviewer preference into a global rule. Separate established requirements, evidence-backed recommendations, and proposed changes awaiting human agreement.

## 6. Initial-cycle reviewer configurations and session requirements

Reviewer lineup and order are project-specific and must be recorded in the relevant project's `SESSION_GUIDANCE.md`; this section documents reviewer configurations and lessons, not a global sequence. For WVU/Samvera work, the user's current preferred initial sequence is Copilot first, then Perplexity, then Gemini, iterating among applicable reviewers until required findings are resolved. Availability or task-specific evidence needs may require an explicitly reported adjustment. Reviewer-specific preparation supplements the shared review policy and should be maintained and evaluated alongside the written workflow.

### Perplexity — Project reference configuration

- Perplexity is one of the independent reviewers in the initial technical/specification cycle. It is commonly used early to challenge task structure, technical assumptions, completeness, acceptance criteria, and feasibility; it is not required to be the sole or invariably first reviewer.
- Its reviewer setup uses the configured Perplexity Project and its reference files. Treat this as a Project-level configuration, not as proof that a standalone `SKILL.md` is installed.
- The Project references should support assessment of template fit, task completeness and clarity, scope, acceptance criteria, dependencies, technical assumptions, feasibility, documentation contradictions, and ambiguity.
- Before each review, confirm the existing Perplexity session can access the current task package and its configured reference materials. Reusing an existing session does not prove that its references or attachments are current.
- Record upload, context-length, or other session limitations as an inability to complete the review, not as a technical disposition.

### Gemini — `draft-task-review` Skill

- Gemini is an independent reviewer in the initial technical/specification cycle. It may review after Perplexity findings have been incorporated and participate in further iterations; the cycle continues as needed until GO and mandatory findings are resolved.
- The reusable Skill is named `draft-task-review` and has a `SKILL.md` entry point with bundled references, including `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md`.
- Those bundled references are procedural aids. They may be stale and must never silently replace the current root template or current project guide required in the review package.
- The Skill's preflight must verify that the exact Gemini session can load the Skill and mandatory references. It must report what was loaded and pause if required material is unavailable or cannot be reconciled with the current shared source.

### Copilot — Draft Review Assistant (technical-only review)

- **Observed role after the December 15, 2026 skill adjustment:** Copilot's Draft Review Assistant is used for a focused technical review of the supplied draft. It is included in the initial review cycle for WVU and Samvera work when available. It assesses technical reasoning, investigation design, dependency and runtime implications, remediation safety, validation, acceptance criteria, and technical stop conditions.
- **Explicit exclusions:** this Copilot review lane does not inspect or claim to verify Git state, branches, commits, repository contents, live Dependabot alerts, current package versions, or runtime state. Those checks belong to a repository-aware agent or implementation-time evidence gathering. A supplied task may contain repository-specific assertions, but Copilot must label them as supplied/unverified rather than convert them into verified facts.
- **Observed prompt/response contract:** the review request asks Copilot to read the complete exact attachment from scratch; return one GO, REVISE, or STOP disposition; cite the task section/wording for each finding; explain the technical risk; give a specific correction; and separate mandatory corrections from optional improvements. It is read-only and must not rewrite the task, edit files, promote, dispatch, or implement.
- **Configuration provenance:** the Copilot skill is maintained in the external Copilot/Microsoft environment, not as a versioned skill file in this repository. This section records the owner's report that the skill was adjusted and the behavior observed in this review; it does not claim to preserve or independently inspect the external skill source. Keep the actual Copilot skill's own version/change history in its host environment if available.

### Implications for other reviewers

Do not copy Copilot's exclusions wholesale into every agent skill. The useful change is **explicit role boundaries and evidence claims**, not making all reviewers technically narrow or forbidding all repository access.

- **Perplexity Project reviewer:** its role is an independent non-repository-aware technical/specification review in the initial cycle. Keep its broader remit: task completeness, template fit, scope, dependencies, assumptions, feasibility, acceptance criteria, and ambiguity. It should clearly label attachment/supplied evidence and must not claim live repository verification.
- **Gemini `draft-task-review` Skill:** retain its independent technical/specification and template-oriented role, including its preflight for current mandatory references. It participates in the same iterative initial cycle; do not impose a fixed position after another reviewer. Do not narrow it to Copilot's technical-only scope.
- **Repository-aware final checker/local agents:** preserve their separate responsibility for live repository, Git, path, and implementation-evidence checks. Copilot's technical-only lane is complementary, not a replacement for those checks.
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

### Shared skill/configuration safeguards

1. Skill or Project configuration access is a preflight check, separate from the actual task review.
2. Check the exact session being used. Do not infer installed skills, Project references, or permissions from the provider/model name or another session.
3. Identify each reviewer-specific setup by its actual name and type: installed Skill, Project reference configuration, or ordinary prompt/template. Do not call all of them Skills.
4. Record the skill/configuration version or reference state when available, and note whether mandatory references were loaded.
5. Use the canonical draft-review prompt template for current artifacts and supplied-package preparation. Skill-bundled copies remain procedural aids, never substitutes for current source files.
6. Continue testing these first-round setups against real review assignments. Record observed failures, successful safeguards, and needed changes here; update the corresponding skill/configuration and operational prompt only when the evidence supports a change.

**Repository-location note:** The Perplexity Project configuration and Gemini Skill bundle were not present as files in the `agent-tasks` main-branch tree when this section was added. This wiki records their names and operational roles without inventing repository links or implying those external/session-managed resources are versioned here. The canonical supplied-package and general draft-review prompt is [`docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md`](../reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md). The former `prompts/templates/TASK_COMPLIANCE_REVIEW.md` is retained only as a superseded compatibility pointer.

## 7. Relationship to operational documentation

- `rules/GUARDRAILS.md` — cross-project execution and authority constraints.
- `REVIEW_AGENT_GUIDE.md` — reviewer responsibilities, evidence standards, and review authority.
- `docs/reviews/REVIEW_AGENT_WORKFLOW.md` — operational review sequence and procedure.
- `docs/reviews/REVIEWER_ACCESS_GUIDE.md` — actual-session access profiles.
- `docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md` — reusable draft-review dispatch prompt.
- `docs/reviews/` — operational review templates and supporting material.

If this page and an operational authority disagree, follow the governing operational document and reconcile the documentation. This wiki explains accumulated knowledge; it does not silently override established policy.
