# Final Readiness Check and Promotion Prompt Template

**Purpose:** A short finalization handoff after the required independent reviews and human final review are complete.
**Authority:** Sending this prompt is the human's explicit authorization to complete the final checks and promote this specific task if they pass. No second approval is required.
**Boundary:** This is an administrative readiness-and-promotion step, not another technical review. Do not repeat work already completed by reviewers.

---

## Prompt (copy and fill in task-specific details)

```text
Finalize and promote this already-reviewed task.

Read the task and follow the applicable promotion instructions in:
- PLANNING_AGENT_SESSION_START.md
- rules/GUARDRAILS.md
- the project's SESSION_GUIDANCE.md, if present

Task: [EXACT DRAFT TASK PATH]
Destination: [EXACT APPROVED BACKLOG DESTINATION]
Project checkout: [PROJECT REPOSITORY PATH]

The required reviews and human final review have already been completed. This handoff authorizes promotion if the brief checks below pass.

Do only the following:

1. Confirm the task is still at the stated draft path, has status: draft, and the intended destination is valid under the project's documented task layout.
2. Confirm the required GO dispositions and human final-pass authorization are recorded in the task/review history. Use the latest applicable dispositions; later GO/re-check results supersede earlier REVISE results when they explicitly resolve them. Do not restart the review sequence.
3. Complete the task's own final-readiness checklist and required checkboxes using the existing review results and evidence already recorded. Do not repeat technical/specification review or re-review the implementation/codebase. If a specific checklist item remains genuinely unresolved, identify only that item and stop.
4. Verify the source file exists and is tracked, the destination directory exists, and no conflicting destination file exists.
5. Update only promotion-related content: YAML status from draft to backlog, task self-paths and commands that must refer to the promoted location, and draft-only notes that no longer apply. Preserve the approved scope and technical content.
6. Move the file with git mv, preserving its filename.
7. Verify the source path is gone, the destination is tracked, exactly one copy exists in the project's task tree, the status is backlog, and all required readiness boxes are complete.

Do not repeat reviewer checklists, reopen settled technical questions, inspect implementation code again, dispatch additional reviewers/subagents, implement the task, modify application code, or commit/push. Do not move the task to active.

If a required GO, human authorization, or specific readiness item is genuinely missing, leave the task in drafts and report that precise blocker. Otherwise complete the promotion without asking for another approval.

Return a concise report with the final path, completed readiness/checklist items, any promotion-only edits, and the path/tracking/uniqueness verification.
```

---

## Coordinator pre-send checklist

- [ ] Required independent reviews and revisions are complete.
- [ ] Human has completed the final review and intends this handoff to authorize promotion on PASS.
- [ ] Exact draft path, destination, and project checkout are supplied.

## Operating principle

**Reviewers review; the final checker finalizes and promotes.** The final checker closes the administrative loop: completes the task's readiness record from already-established evidence, verifies promotion paths, updates location-dependent references, moves the file, and verifies the result. It does not conduct another technical review. Escalate only a real unresolved gate or path/readiness defect.
