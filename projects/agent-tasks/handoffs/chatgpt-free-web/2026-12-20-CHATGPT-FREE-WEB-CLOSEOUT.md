# agent-tasks — ChatGPT Free Web Closeout (2026-12-20)

## Scope

Shared agent workflow documentation, review governance, and preparation of independent read-only Grok audits. This handoff records work in the `agent-tasks` project; GalaxyGame and ACDA project-specific state is recorded in their own handoffs.

## Work completed

- Reviewed the remaining workflow issues identified after the December 20 Claude session and separated my responsibilities from Claude's session failures.
- Identified that the workflow documentation still needs a connected, end-to-end audit. The previous review was partial and did not fully cover role definitions, reviewer access guidance, the Gemini prompt/template, review workflow/report templates, and all cross-references.
- Prepared a standalone Grok read-only workflow audit prompt: `GROK-READ-ONLY-WORKFLOW-AUDIT.md`.
- Prepared separate read-only Grok prompts for the ACDA task reviews and GalaxyGame AccessPoint recheck. These are available in the ChatGPT downloadable package; they have not been added to this repository.
- Confirmed the repository's default branch is `main`. No branch was created and no workflow documentation was changed in this session.

## Audit scope for Grok

The workflow audit is to trace the current versions and relationships among session-start guidance, handoff guidance, role definitions, initial-review skills and supporting files, Git-aware review guidance, templates, global guardrails, and relevant project session guidance.

The audit must distinguish package-only reviewers from repository-aware reviewers. Copilot, Perplexity, and Gemini cannot be assumed to discover private repository materials; their review packet must contain the required task and supporting context. Repository-aware agents should follow repository guidance.

Grok is instructed to:
- Verify the current branch, commit, paths, and revisions before making claims.
- Identify exact contradictions, stale references, missing context, and practical workflow failure modes.
- Recommend minimum evidence-backed corrections, not a wholesale redesign.
- Make no edits, commits, pushes, branch changes, or workflow dispatches.

## Standing workflow constraints

- Initial external review sequence for WVU/Samvera work: Copilot, then Perplexity, then Gemini.
- Git-aware review is a separate pass. Do not ask an agent to independently review work it authored unless explicitly required.
- Global `GUARDRAILS.md` contains only cross-project operational rules and universal safety constraints. Project-specific paths, architecture, Docker details, and exceptions belong in project session guidance.
- Review GO is not promotion or implementation authorization. Human readiness and approval gates remain mandatory.
- `agent-tasks` remains main-only. Do not create branches here.
- For substantial agent instructions, read the canonical workflow first, create a Markdown prompt artifact, and provide a short dispatch instruction. Identify task files by their complete dated filename.

## Next actions

1. Send Grok `GROK-READ-ONLY-WORKFLOW-AUDIT.md` first.
2. Compare Grok's findings with my own review and the current repository documents.
3. Make only agreed, evidence-backed corrections after the audit; do not let Grok or another reviewer apply fixes.
4. Reconcile any contradictions among the session-start guide, handoff guide, roles, review skills, supporting files, templates, and project guidance.
5. Keep the ACDA and GalaxyGame review work in their respective project handoffs.

## Limits / repository state

- No workflow file was edited in this session.
- No branch was created.
- No task was promoted or dispatched by this workflow review.
- Grok reviews are prepared but not yet run; no Grok verdict is claimed.
- This handoff was committed directly to `agent-tasks/main`. It records remote repository state only and does not claim the user's local working tree was inspected.
