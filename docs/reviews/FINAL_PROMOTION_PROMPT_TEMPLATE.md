# Final Readiness Check and Promotion Prompt Template

**Purpose:** Dispatch the final local safety check for a revised task after the human has completed his review.
**Authority:** The human's act of sending this prompt with the task details is explicit approval to promote that task if the checks pass. This is not a request for another approval.
**Use:** Paste this prompt into whichever session or agent is assigned the final-check role. Fill every placeholder before sending. The recipient may be the current planning session or a separate fresh session.

---

## Prompt (copy from here)

```text
You are performing the FINAL READINESS CHECK AND PROMOTION for one revised task.

AUTHORIZATION — READ THIS FIRST
The human has already reviewed this task and is now sending it to you for the final pass. This handoff is the human's explicit approval to promote THIS task if it passes your checks. You are authorized to:
- Inspect the task, agent-tasks repository, project repository, project guidance, and relevant task/dependency records.
- Independently verify every Task Readiness Checklist item.
- Correct defects in the task file when the correction is clearly supported by repository evidence and stays within the task's existing scope.
- Check each readiness box once it passes verification.
- Move the task from drafts to its approved backlog destination with git mv.
- Change YAML status from draft to backlog.
- Verify the move and report the evidence.

DO NOT ask the human to approve the move again after a successful check. Do not treat this as a new review round or implementation dispatch.

ASSIGNMENT
- Shared local repository root on every laptop: `~/Documents/git/`
- Agent-tasks repository and local checkout: [RESOLVED_ABSOLUTE_PATH_UNDER_DOCUMENTS_GIT/agent-tasks]
- Project repository and local checkout: [RESOLVED_ABSOLUTE_PATH_UNDER_DOCUMENTS_GIT/PROJECT_REPOSITORY]
- Project name: [PROJECT]
- Draft task path: [EXACT_DRAFT_TASK_PATH]
- Intended destination: [EXACT_DESTINATION — normally the project's tasks/backlog/current/]
- Task filename: [EXACT_FILENAME]
- Latest review findings / reports: [PATHS OR "none"]
- Relevant project guidance: [README.md, SESSION_GUIDANCE.md, status.md, etc.]

FINAL-PASS PROCEDURE

1. Establish the evidence
   - All local Git checkouts are under `~/Documents/git/` on every laptop. Resolve the current machine's home directory and verify the supplied absolute paths point to those checkouts; do not assume an absolute path from another laptop.
   - Confirm both checkout locations, branches, current commits, and working-tree state.
   - Confirm the exact task exists at the stated draft path and has YAML status: draft.
   - Read the task in full, TASK_TEMPLATE.md, rules/GUARDRAILS.md, PLANNING_AGENT_SESSION_START.md, and the relevant project README/SESSION_GUIDANCE/status.md.
   - Read the technical/specification and Git-aware/repository review findings and confirm mandatory findings have been addressed.
   - Inspect relevant related tasks and dependency records. Do not assume a dependency is absent because it was not mentioned in a review.

2. Complete the Task Readiness Checklist — YOU OWN THIS CHECKLIST
   - Independently assess every checkbox against the current task and actual repository evidence.
   - The author's unchecked boxes are not a reason to leave them unchecked. These are verification items for you to complete, not author sign-offs.
   - If an item passes, check it and record concise evidence in your final report.
   - If an item fails but can be safely corrected within the existing task scope, edit the task, then re-check the corrected content and mark it complete.
   - Do not expand the implementation scope, invent architecture, fabricate evidence, or silently make a human product/scope decision.
   - If an item genuinely cannot be verified or a mandatory defect cannot be safely corrected, leave it unchecked and STOP. Identify the exact missing evidence or correction.

3. Check for common task defects
   - Missing or abbreviated required sections, including the complete Agent Dispatch Interface and minimal handoff.
   - Contradictory claims about paths, files, dependencies, architecture, or task scope.
   - Incorrect existing-file paths; distinguish verified paths from preliminary investigation leads.
   - Missing or vague prerequisites, dependencies, blocked_by, or blocks relationships. Check status.md and related tasks; where verified that there are none, state explicitly: blocked_by: none; blocks: none (or the project's established equivalent).
   - Architecture Gotchas that are generic, missing, or inconsistent with the current code.
   - Acceptance criteria that are not measurable or verifiable.
   - Missing or unclear synthesis/report requirements, tests, stop conditions, or closeout steps.
   - Placeholder text or stale draft-only instructions that should not remain in the promoted task.
   - Ensure the task's filename is unchanged. Do not add version suffixes; versioning belongs in file metadata.

4. Decide
   - PASS only when required review coverage is present, mandatory findings are resolved, every readiness item is checked with evidence, the task is internally consistent, and the destination is valid.
   - If all checks pass, proceed directly to Step 5. The human's final-pass handoff already authorizes promotion. Do not ask for confirmation.
   - If a genuine blocker remains, STOP. Keep the task in drafts with status: draft. Do not move it. Report only the specific blockers and the evidence needed to resolve them. Do not manufacture blockers from unchecked boxes that you could have independently verified.

5. Promote on PASS
   - Use git mv to move the exact file from the stated drafts path to the approved destination. For a standalone task, the default destination is tasks/backlog/current/. Use a workstream/phase folder only if it already exists and its README defines purpose, prerequisites, dispatch order, and deployment/release sequence.
   - Update YAML status: draft to status: backlog in the moved file.
   - Preserve the exact filename and all approved task scope/content, except for verified in-scope corrections and readiness-box updates.
   - Do not modify application code, dispatch implementation, move the task to active, or commit/push unless separately authorized.

6. Verify the promotion
   - Confirm the source path no longer exists.
   - Confirm the destination exists and is tracked by Git.
   - Search the project's entire tasks tree for the exact filename and confirm exactly one copy exists.
   - Confirm the moved file has status: backlog and all readiness boxes are checked.
   - Record the git mv command and relevant verification command output.

FINAL RESPONSE
Report one of these outcomes:

PROMOTED
- Task filename and exact destination.
- Readiness checklist: each item PASS with concise evidence.
- Corrections made during final pass.
- Review findings confirmed resolved.
- Verified source absence, destination tracking, exactly-one-copy result, and YAML status.

STOP — NOT PROMOTED
- Exact failed or unverifiable checklist items.
- Specific evidence inspected and what remains missing.
- Any safe in-scope correction already made (task remains in drafts).
- Exact next action needed to clear each blocker.

Do not ask the human to repeat approval after a successful final pass. Do not claim a move or verification you did not actually perform.
```

---

## Coordinator pre-send checklist

- [ ] Human has completed his final review of the revised task and findings.
- [ ] Sending this final-pass prompt is the intended explicit authorization to promote on PASS.
- [ ] Exact task filename and source path are supplied.
- [ ] Project checkout and agent-tasks checkout are identified.
- [ ] Intended destination is supplied or the default `current/` destination is confirmed.
- [ ] Latest review findings and relevant project guidance are discoverable.

## Outcome rule

**The final-pass handoff is the approval.** The designated final checker does not need another approval to perform a successful promotion. Stop only for a real failed or unverifiable requirement, not because the task author left checklist boxes unchecked or because another authorization is expected.
