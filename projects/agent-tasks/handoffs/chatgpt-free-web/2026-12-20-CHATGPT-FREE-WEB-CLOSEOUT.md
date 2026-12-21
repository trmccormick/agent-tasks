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


---

## Addendum — Workflow governance cleanup and verification (2026-12-20)

### Scope and changes

This work covered shared agent workflow governance in `trmccormick/agent-tasks` only. Fifteen documentation commits were made directly on `main`, from baseline `619f3d08e38947c305e32c8cf5ba3ebc4007ea0d` through verified head `572434ddc11d72a0d7b258411aa0ba10091a041d`. No branch was created.

- Generalized the cross-project guardrails and removed the remaining Fedora/Solr-specific example. Rule 0 now requires discovery of tools actually available in the current session rather than fixed tool/provider assumptions.
- Clarified canonical initial-review materials in `docs/reviews/README.md`.
- Quarantined obsolete model-specific routing and planner-role guidance: `rules/AGENT_ROUTING.md` is historical-only; the former root `PLANNER_ROLE_BOUNDARIES.md` is preserved at `archive/historical/PLANNER_ROLE_BOUNDARIES-root-2026-12-21.md`; `docs/PLANNER_ROLE_BOUNDARIES.md` remains explicitly historical and non-authoritative.
- Updated `DISPATCH_QUALITY_STANDARD.md` for capability-, access-, reliability-, risk-, availability-, and coordination-based subagent selection. Ollama/Qwen is a possible fit when actually available, not a fixed first choice.
- Added the authority and document-ownership hierarchy to `PLANNING_AGENT_SESSION_START.md`.
- Reconciled stale Rule 0 references in `projects/agent-tasks/NEEDS_REVIEW.md`; unrelated open review questions were left open.

### Independent verification

Grok's read-only review returned **PASS WITH MINOR ISSUES**. Its only concrete defect claim was that a root `PLANNER_ROLE_BOUNDARIES.md` still existed. I checked the live GitHub tree directly:

- Root `PLANNER_ROLE_BOUNDARIES.md`: not found (404).
- `archive/historical/PLANNER_ROLE_BOUNDARIES-root-2026-12-21.md`: present, with an explicit archived/non-policy banner.
- `docs/PLANNER_ROLE_BOUNDARIES.md`: present, with an explicit historical/non-policy banner.
- Branch inventory: exactly `main`.

Therefore the residual-root-file finding is a false alarm against current `main`; no follow-up edit is needed. The `docs/` copy is intentionally retained as a separately marked historical reference, not an active policy document.

### Workflow state and next session

- No tasks were promoted or dispatched; no implementation authorization was inferred from review results.
- Human approval gates, independent review stages, and the drafts-first lifecycle remain intact.
- No application repositories or project-specific session guidance were modified.
- No new `NEEDS_REVIEW.md` entry is warranted. The 2026-12-19 direct-session downloadable-prompt workflow entry remains OPEN and is separate from this completed governance cleanup.
- The cleanup is accepted as complete. No further action is required unless a future review identifies a concrete defect.

Governance-cleanup snapshot head before closeout-record commits: `572434ddc11d72a0d7b258411aa0ba10091a041d`. The status and handoff records were committed afterward. Local working-tree state was not inspected.
