# Final Readiness Check and Promotion Prompt Template

**Purpose:** A short finalization handoff after the required independent reviews and human final review are complete.
**Authority:** Sending this prompt is the human's explicit authorization to complete the final checks and promote this specific task if they pass. No second approval is required.
**Boundary:** This is an administrative readiness-and-promotion step, not another technical review. Do not repeat work already completed by reviewers.

---

## Prompt (copy and fill in task-specific details)

```text
Finalize and promote this already-reviewed task.

EXACT TASK FILENAME: [EXACT_TASK_FILENAME.md]
The task filename, task contents, project/repository, review history, and human final-pass request must all identify this same work item. Verify that every required review report actually names this exact task filename and the revision it reviewed. A report whose prompt or evaluation criteria concerned another task/workstream is mis-scoped: retain it as an audit artifact, do not count it as review coverage, and do not use it to satisfy a required review gate. If the target identity, task purpose, required review coverage, or human authorization is inconsistent or uncertain, STOP and ask Tracy; do not promote.
Verify that the file at the stated Task path has this exact basename, including the .md extension. If the filename and path do not match, stop and report the mismatch; do not promote a different task.

Read the task and follow the canonical review/readiness and promotion instructions in:
- rules/GUARDRAILS.md
- workflows/task-review/REVIEW_WORKFLOW.md
- the project's SESSION_GUIDANCE.md, if present

Task: [EXACT DRAFT TASK PATH — basename must equal EXACT TASK FILENAME above]
Destination: [EXACT APPROVED BACKLOG DESTINATION — normally the project's tasks/backlog/current/; use another destination only when its workstream/phase README or project guidance documents it]
Project checkout: [PROJECT REPOSITORY PATH, resolved for this machine/session]

The required independent reviews and human final review have already been completed under the applicable review process described in `workflows/task-review/REVIEW_WORKFLOW.md`. **Sending this prompt is the human's explicit authorization** to complete the final readiness check and promote this task if the checks pass. Do not request another approval after a successful final pass.

Do only the following:

1. Confirm the task is still at the stated draft path, has status: draft, and the intended destination is valid under the project's documented task layout.
2. Confirm the required GO dispositions are supported by the completed review records. Use the latest applicable dispositions; later GO/re-check results supersede earlier REVISE results when they explicitly resolve them. Do not require a separate repository record of this prompt: the human's act of sending this final-pass handoff is the authorization.
3. Complete the task's own final-readiness checklist and required checkboxes using the existing review results and evidence already recorded. Checking verified boxes is your responsibility as final checker. **Unchecked boxes are pending work for this step, not blockers by themselves.** Do not repeat technical/specification review or re-review the implementation/codebase. Stop only if a specific item is genuinely unresolved, unsupported by the existing evidence, or reveals a substantive defect.
4. Verify the source file exists and is tracked, the destination directory exists, and no conflicting destination file exists.
5. Perform the promotion content-cleanup pass before moving the file:
   - Keep the implementation-ready task focused on the problem, technical context, scope, constraints, required steps, dependencies, acceptance criteria, and evidence the implementation agent needs.
   - Consolidate any reviewer finding that materially changes implementation into the relevant technical instruction, constraint, or acceptance criterion. Do not retain reviewer-by-reviewer narratives, round-by-round histories, disposition tables, resolved disagreements, or review-process instructions that do not affect implementation.
   - Remove draft/review-only sections and notes, including reviewer checklists, review-round summaries, and draft progress notes, when they no longer serve the implementation task.
   - Preserve the full audit trail in the project's existing review records (for example, NEEDS_REVIEW.md or its designated archive). If the only copy of material review evidence is embedded in the draft, preserve it in the appropriate existing review record before removing it; do not silently discard the only copy or create a competing review-history document.
   - Keep only a concise review-gate/promotion record in the task if the project template requires it; otherwise omit it.
   - Then update YAML status from draft to backlog, task self-paths and commands for the promoted location, and any remaining draft-only notes. Do not alter approved technical scope.
6. Move the file with git mv, preserving its filename.
7. Verify the source path is gone, the destination is tracked, exactly one copy exists in the project's task tree, the status is backlog, and all required readiness boxes are complete.

Do not repeat reviewer checklists, reopen settled technical questions, inspect implementation code again, dispatch additional reviewers/subagents, implement the task, modify application code, or commit/push. Do not move the task to active. Promotion places the task in approved backlog only; implementation dispatch is a separate human authorization.

If a required GO disposition is genuinely missing, or a specific readiness item is genuinely unresolved or reveals a substantive defect, leave the task in drafts and report that precise blocker. The human authorization is this prompt itself; do not ask for it again. Otherwise complete the promotion without asking for another approval.

Return a concise report with the final path, completed readiness/checklist items, any promotion-only edits, and the path/tracking/uniqueness verification.
```

---

## Coordinator pre-send checklist

- [ ] Required independent reviews and revisions are complete.
- [ ] Human has completed the final review and intends this handoff to authorize promotion on PASS.
- [ ] Exact task filename (including .md), draft path, destination, and project checkout are supplied and mutually consistent; destination defaults to the documented `tasks/backlog/current/` unless a project-specific workstream/phase destination is established.

## Operating principle

**Reviewers review; the final checker finalizes and promotes.** The final checker closes the administrative loop: completes the task's readiness record from already-established evidence, verifies promotion paths, updates location-dependent references, moves the file, and verifies the result. It does not conduct another technical review. Escalate only a real unresolved gate or path/readiness defect.
