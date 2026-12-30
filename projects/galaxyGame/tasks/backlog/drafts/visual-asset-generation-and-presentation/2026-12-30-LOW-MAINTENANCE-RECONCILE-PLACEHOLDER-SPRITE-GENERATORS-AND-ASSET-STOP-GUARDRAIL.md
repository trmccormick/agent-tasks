---
status: draft
resume: false
creator: "ChatGPT"
priority: LOW
type: maintenance
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**Path convention:** `<agent-tasks>` is the literal shorthand for `~/Documents/git/agent-tasks` on all three MacBooks. Do not substitute a username-specific absolute path or replace the tilde with `/Users/...`. Verify the checkout exists before dispatch; if absent, stop and report the exact expected path. Fill `Galaxy Game`, `galaxyGame`, `drafts/visual-asset-generation-and-presentation` and `2026-12-30-LOW-MAINTENANCE-RECONCILE-PLACEHOLDER-SPRITE-GENERATORS-AND-ASSET-STOP-GUARDRAIL` when drafting the task. Use `current` as the default `drafts/visual-asset-generation-and-presentation`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, make only those bracketed task/project substitutions. Change nothing else.

```
You are **Research Agent**.

Project: Galaxy Game
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-LOW-MAINTENANCE-RECONCILE-PLACEHOLDER-SPRITE-GENERATORS-AND-ASSET-STOP-GUARDRAIL.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-LOW-MAINTENANCE-RECONCILE-PLACEHOLDER-SPRITE-GENERATORS-AND-ASSET-STOP-GUARDRAIL.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-LOW-MAINTENANCE-RECONCILE-PLACEHOLDER-SPRITE-GENERATORS-AND-ASSET-STOP-GUARDRAIL.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-LOW-MAINTENANCE-RECONCILE-PLACEHOLDER-SPRITE-GENERATORS-AND-ASSET-STOP-GUARDRAIL.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-LOW-MAINTENANCE-RECONCILE-PLACEHOLDER-SPRITE-GENERATORS-AND-ASSET-STOP-GUARDRAIL.md \
              projects/galaxyGame/tasks/active/2026-12-30-LOW-MAINTENANCE-RECONCILE-PLACEHOLDER-SPRITE-GENERATORS-AND-ASSET-STOP-GUARDRAIL.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-30-LOW-MAINTENANCE-RECONCILE-PLACEHOLDER-SPRITE-GENERATORS-AND-ASSET-STOP-GUARDRAIL.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-LOW-MAINTENANCE-RECONCILE-PLACEHOLDER-SPRITE-GENERATORS-AND-ASSET-STOP-GUARDRAIL.md && test -f projects/galaxyGame/tasks/active/2026-12-30-LOW-MAINTENANCE-RECONCILE-PLACEHOLDER-SPRITE-GENERATORS-AND-ASSET-STOP-GUARDRAIL.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-30-LOW-MAINTENANCE-RECONCILE-PLACEHOLDER-SPRITE-GENERATORS-AND-ASSET-STOP-GUARDRAIL.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts/visual-asset-generation-and-presentation is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read <project-repo>/docs/wiki/README.md first; it is the required project wiki and documentation index. Follow relevant links into docs/wiki/ and other docs/ material before acting. The project repository's root README.md must link to this index.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/galaxyGame/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Record the evidence required by the task and update it at the specified checkpoints. For routine low-risk work where no report is required, provide a concise evidence-based handoff at closeout. Never create a report solely to satisfy a generic template when the task and guardrails do not require one.
  In chat, provide only the report path and concise status; do not paste the report or raw command output.

Closeout: follow SESSION_CLOSEOUT.md only.
```

**IMPORTANT: Do not modify or abbreviate the text above.**
Copy it exactly as-is when dispatching this task to an agent.
This is the startup contract — every element is required.

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the sections below.
The dispatch interface above is ONLY the bootstrap instructions.


---

## 🟡 DRAFT STATUS NOTE (for tasks in tasks/backlog/drafts/)

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting independent review and the human's final review. It has NOT yet been approved for promotion or dispatch.

**Current State**: In `tasks/backlog/drafts/` (committed only when the human directs)  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to `tasks/backlog/current/` by default, or to the applicable documented workstream/phase folder  
**Do NOT dispatch implementation** until the designated checker has completed the authorized final pass and the task is in its approved backlog location with `status: backlog`. Approval does not itself dispatch or move the task to `active/`; it remains in backlog until the human dispatches it.

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

## 📝 HUMAN DRAFT REVIEW CHECKLIST (before authorizing the final readiness check)

**Applies only while `status: draft`. This records the human's substantive review; it does not direct the human to move the file. The final checker performs the authorized promotion after the human sends the final-pass handoff.**

After review agent has returned assessment:

- [ ] Acceptance Criteria are clear and measurable (no ambiguity)
- [ ] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [ ] Dependencies listed and verified against status.md (all prerequisites exist)
- [ ] No contradictions in the task specification
- [ ] Architecture aligns with current codebase patterns (review agent verified)
- [ ] Review agent disposition is GO (not REVISE or STOP)

**Once satisfied:** Send the revised task to the designated final checker with `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`. That handoff authorizes promotion on PASS. Do not perform a separate manual move or require a second approval after PASS.

---

## 🔴 CRITICAL: Task Readiness Checklist (final repository verification before promotion; reconfirm before implementation dispatch)

**The checklist is completed by the designated final checker with repository access after the human's review and final-pass handoff, before the task moves out of drafts. The checker owns this verification record: do not leave a box unchecked merely because the author did not check it. Verify each item against direct evidence; correct safe in-scope defects and re-verify. Human authorization or reviewer GO does not itself prove an item passes. The human's handoff of the revised task for the final pass authorizes promotion if all checks pass; no second approval is required.**

- [ ] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [ ] All Step 0-N instructions are clear and actionable (not vague)
- [ ] A synthesis/evidence report template is provided only if this task's risk or workflow requires one; otherwise mark N/A
- [ ] No unresolved placeholders remain in any included task-specific steps
- [ ] All concrete paths claimed as existing files/directories are verified; investigation leads are labeled as unverified
- [ ] Relevant architecture constraints are linked to the project wiki and any task-specific gotchas are concise
- [ ] Acceptance criteria are measurable and proportionate to the task
- [ ] Dependencies and Blocked/Blocks relationships are stated only where they are real; otherwise mark none

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, report the exact gap, and leave the task in `backlog/drafts/` with `status: draft`. If all items pass, promote under the authorization already conveyed by the human's final-pass handoff; do not request another approval.

**Task is NOT READY for promotion or implementation dispatch until all checkboxes are completed.**

---

## Objective

Inspect the current GalaxyGame repository and applicable agent/project guidance to determine the present status and safe disposition options for the three procedural placeholder sprite-generator scripts, and verify whether an explicit missing-binary/visual-asset stop-and-ask rule already exists.

The earlier terrain/biome sprite restoration and asset-mount correction are recorded as completed in the Sprite Tiles task and the August 2 handoff. Do not reopen that incident or conflate it with the separate December 6 terrain/biome renderer path-contract draft. The three procedural generator scripts are distinct from the legacy 16-image runtime sprite set and from the B3 identity-keyed Surface manifest integration; do not treat any of those as interchangeable.

## Scope

1. Locate and inspect current references to:
   - `generate_terrain_sprites.py`
   - `generate_biome_sprites.py`
   - `generate_unit_sprites.py`
2. Determine whether each script currently exists, whether it is tracked or gitignored, whether any current code, task, documentation, build, or development workflow references or invokes it, and whether it is clearly obsolete or still has a documented use.
3. Inspect the current global `rules/GUARDRAILS.md` and relevant GalaxyGame project guidance for an explicit rule requiring agents to stop and ask the owner when required visual/binary assets are missing, rather than generating placeholders or claiming the issue is resolved.
4. If the explicit guardrail is absent, prepare concise proposed wording and identify its proper policy home for owner review. Do not edit policy files.
5. Report evidence and recommend whether each script should be retained, archived, or deleted. The recommendation must distinguish evidence from owner decision.

## Constraints

- Read-only inspection. Do not run any of the three scripts.
- Do not delete, move, rename, edit, regenerate, or otherwise alter the scripts or any assets.
- Do not modify GalaxyGame application code, JSON, image files, Docker configuration, or project wiki.
- Do not modify `rules/GUARDRAILS.md`, `SESSION_GUIDANCE.md`, or any other policy file.
- Do not treat the original restoration/mount issue as still open; do not duplicate the separate terrain/biome path-contract task.
- Respect the intentional `data/` gitignore boundary. Never force-add or track files from `data/`.
- If a script's existence or use cannot be verified with available access, report that exact limitation rather than infer its state.

## Prior policy evidence — 2026-12-30

A preliminary direct read of the current task-repository policy found:

- `rules/GUARDRAILS.md` Rule 28 explicitly protects intentional gitignore boundaries for data/assets and prohibits force-adding or bypassing them. It does not itself state the specific missing-binary/visual-asset behavior at issue here: stop and ask the owner rather than create procedural placeholders or report a missing asset as resolved.
- The current `projects/galaxyGame/README.md` search did not surface an explicit missing-visual-asset stop-and-ask rule.

Treat this as a scoped preliminary finding, not proof that no relevant wording exists elsewhere. Recheck the current policy and any applicable project-specific guidance at execution time; avoid repeating the already-confirmed Rule 28 distinction.

## Required evidence and report

Provide a concise evidence report covering:

- Exact current path and tracked/gitignored status for each script, or state that it could not be verified.
- Current references/invocations found (or the search scope used when none are found).
- Whether an explicit stop-and-ask rule exists, with exact file/section evidence.
- Proposed guardrail wording only if the existing rule is insufficient.
- Per-script recommendation and rationale, clearly marked as a recommendation rather than an owner decision.
- Any unresolved evidence gaps.

## Acceptance criteria

- [ ] All three scripts have an evidence-backed current-state finding, or a specific access limitation is recorded.
- [ ] Current references and invocations have been searched without running the scripts.
- [ ] The applicable guardrail and project guidance have been checked directly.
- [ ] Existing policy is distinguished from proposed wording.
- [ ] No source, asset, script, JSON, configuration, or policy file has been changed.
- [ ] The report leaves keep/archive/delete and any policy amendment for the owner's decision.

## Dependencies

None. This is a deferred, read-only cleanup task within the visual-asset workstream.

## Related evidence

- Completed task: `tasks/completed/2026-08/2026-07-13-HIGH-FEATURE-SPRITE-TILES-SURFACE-VIEW-INTEGRATION.md`
- Historical handoff: `summaries/2026-08-02-CROSS-SESSION-SUMMARY-LAST-NIGHT.md`
- Current workstream map: `tasks/backlog/drafts/visual-asset-generation-and-presentation/README.md`

## Handoff

Do not make follow-on edits or carry out any recommended disposition. Return the evidence report and wait for the owner's decision.
