# Review Documentation

The cross-project process and reviewer-dispatch recommendations are maintained in [`../../workflows/task-review/README.md`](../../workflows/task-review/README.md). This folder contains the supporting reviewer guides, prompts, templates, and reports; it is not a separate source for the overall workflow.

This folder contains the supporting procedures and dispatch materials for review work. Web-agent sessions use three distinct startup packets defined in `../../WEB_AGENT_SESSION_START.md`: Packet A for supplied-package technical reviewers, Packet B for Git-aware project-validation reviewers, and Packet C for coordinators. `../../REVIEW_AGENT_GUIDE.md` and `DRAFT_REVIEW_PROMPT_TEMPLATE.md` govern Packet A. Together, these are the canonical initial-review procedure; there is no separate initial-review skill document to install or dispatch. `GIT_AWARE_REVIEW_GUIDE.md` and `REVIEWER_ACCESS_GUIDE.md` govern Packet B. Coordinators use the applicable canonical prompt and project workflow materials, not either reviewer packet wholesale.

## Documents

| Document | Use |
|---|---|
| [Reviewer Access Guide](REVIEWER_ACCESS_GUIDE.md) | Choose the actual repository/local access profile for Git-aware follow-up only; Packet A does not use an access profile. |
| [Shared Draft Review Prompt Template](DRAFT_REVIEW_PROMPT_TEMPLATE.md) | Shared standards and generic supplied-package review procedure. |
| [Perplexity Draft Review Prompt](PERPLEXITY_DRAFT_REVIEW_PROMPT_TEMPLATE.md) | GalaxyGame Perplexity dispatch; prompt + task only, with template/guide from Project references. |
| [Gemini Draft Review Prompt](GEMINI_DRAFT_REVIEW_PROMPT_TEMPLATE.md) | GalaxyGame Gemini dispatch; prompt + task only, with template/guide from Skill references. |
| [Final Readiness and Promotion Prompt Template](FINAL_PROMOTION_PROMPT_TEMPLATE.md) | After independent reviews and human final review, authorize the designated checker to complete verified readiness items and promote the task on PASS. |
| [Review Agent Workflow](REVIEW_AGENT_WORKFLOW.md) | General review-session procedure and concise review artifact expectations. |
| [Review Report Template](REVIEW_REPORT_TEMPLATE.md) | Reusable report structure for general/implementation reviews. |

## Authority and scope

- `../../workflows/task-review/REVIEW_WORKFLOW.md` describes the recommended cross-project review sequence and handoffs. `../../REVIEW_AGENT_GUIDE.md` governs initial web draft review. `GIT_AWARE_REVIEW_GUIDE.md` governs live codebase/wiki validation after an initial GO. `DRAFT_REVIEW_PROMPT_TEMPLATE.md` governs review-package contents and transport. `FINAL_PROMOTION_PROMPT_TEMPLATE.md` governs the distinct final-check and promotion handoff.
- `TASK_TEMPLATE.md` remains at the repository root because task creators use it directly and frequently.
- Use `DRAFT_REVIEW_PROMPT_TEMPLATE.md` for all draft-review package and transport requirements.
- Use `REVIEWER_ACCESS_GUIDE.md` only for Packet B Git-aware follow-up; Packet A reviewers do not need an access profile or access test.
- Use `FINAL_PROMOTION_PROMPT_TEMPLATE.md` after required reviews and human final review; do not replace it with an improvised prompt or require a second approval after a successful final pass.
- Existing human approval, task lifecycle, dispatch, and commit/push gates are unchanged.
