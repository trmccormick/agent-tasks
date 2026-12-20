# Review Documentation

This folder contains the supporting procedures and dispatch materials for review work. The root `REVIEW_AGENT_GUIDE.md` governs reviewer independence, evidence standards, dispositions, and human approval. `DRAFT_REVIEW_PROMPT_TEMPLATE.md` is the single authority for initial draft-review package contents (complete task plus current `TASK_TEMPLATE.md`), supporting review history, transport options, and both the shared initial-review prompt and the distinct Git-aware codebase/wiki follow-up prompt.

## Documents

| Document | Use |
|---|---|
| [Reviewer Access Guide](REVIEWER_ACCESS_GUIDE.md) | Choose instructions from the actual session's repository/local/supplied-file access. |
| [Draft Review Prompt Template](DRAFT_REVIEW_PROMPT_TEMPLATE.md) | Prepare the standard one-task draft review prompt and select the matching access block. |
| [Final Readiness and Promotion Prompt Template](FINAL_PROMOTION_PROMPT_TEMPLATE.md) | After independent reviews and human final review, authorize the designated checker to complete verified readiness items and promote the task on PASS. |
| [Review Agent Workflow](REVIEW_AGENT_WORKFLOW.md) | General review-session procedure and concise review artifact expectations. |
| [Review Report Template](REVIEW_REPORT_TEMPLATE.md) | Reusable report structure for general/implementation reviews. |

## Authority and scope

- The root `REVIEW_AGENT_GUIDE.md` governs reviewer responsibilities, evidence standards, dispositions, and human approval. `DRAFT_REVIEW_PROMPT_TEMPLATE.md` governs draft-review package contents and transport. `FINAL_PROMOTION_PROMPT_TEMPLATE.md` governs the distinct final-check and promotion handoff.
- `TASK_TEMPLATE.md` remains at the repository root because task creators use it directly and frequently.
- Use `DRAFT_REVIEW_PROMPT_TEMPLATE.md` for all draft-review package and transport requirements.
- Use `REVIEWER_ACCESS_GUIDE.md` only to select the actual session's access profile.
- Use `FINAL_PROMOTION_PROMPT_TEMPLATE.md` after required reviews and human final review; do not replace it with an improvised prompt or require a second approval after a successful final pass.
- Existing human approval, task lifecycle, dispatch, and commit/push gates are unchanged.
