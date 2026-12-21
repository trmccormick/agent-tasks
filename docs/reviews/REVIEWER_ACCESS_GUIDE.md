# Reviewer Access Guide

**Purpose:** Separate the supplied-package technical-review lane from the Git-aware project-validation lane. Initial reviewers need only the complete task and current task template; repository access profiles apply only to the later project-validation work.

## Core rule

The initial supplied-package reviewer does not need a repository-access profile. Do not test or discuss repository access for that role. Choose a repository-access profile only when assigning the separate Git-aware follow-up.

This guide is exclusively for Packet B Git-aware follow-up. It is not part of Packet A's supplied-package reviewer materials. For Git-aware follow-up only, distinguish repository-read access from local command/test execution when relevant.

## Local checkout convention (Git-aware follow-up only)

For local agents running on the user's laptops, use the local checkout as the primary source. All repositories pulled/cloned for this workflow are kept under `~/Documents/git/` on every laptop.

**GitHub Copilot (VS Code) is an eligible local-checkout Git-aware reviewer using any model available in that configured VS Code session.** It works against the application repository pulled into the VS Code workspace; the selected model may be a premium agent or one of the user's configured local/network Ollama models. Confirm the actual workspace, repository root, Git visibility, and tools in that session rather than inferring them from the model. This is distinct from **Copilot (web)**, which is a Packet A supplied-package reviewer.

- Resolve the current home directory and use `~/Documents/git/<repository-name>/`; examples include `~/Documents/git/agent-tasks/` and `~/Documents/git/<application-repository>/`.
- Give the local agent exact paths to the task, template, project guide, and any relevant project files beneath those checkouts.
- Do not hard-code one laptop's absolute home path. Expand `~` on the current machine and report the resolved absolute path.
- Inspect branch, HEAD commit, and working-tree status before review. State whether findings came from committed files or uncommitted local changes; do not imply synchronization with origin unless checked.
- Assume a local review agent can inspect the local repositories when it is running in the user's local development environment. If it cannot, report the exact failed path and explain the limitation before switching to supplied files.
- Do not send local agents an attachment-only prompt merely because the repository is private. Private-repository restrictions apply to external reviewers without authenticated access, not to local agents with the checkout.

For a **public** application repository, Grok (web) and Claude (web) are the preferred external Git-aware reviewers when their current sessions can access both the repository and relevant project wiki/guidance. If they are unavailable, use GitHub Copilot (VS Code) with the pulled local checkout when available. Do not confuse Copilot (web), which belongs to Packet A, with the VS Code plugin.

External/web sessions may qualify for Git-aware review only when actual access to the named repository and relevant project wiki/guidance is confirmed in that session. If access is unavailable, do not use this guide to downgrade the assignment into Packet A; reassign or provide a correctly scoped supplied-package review as a separate stage. Public/private status and provider identity do not establish access. Keep Packet A and Packet B dispatches distinct.

## Access profiles for Git-aware follow-up

| Actual session access | How the reviewer works | Evidence boundary |
|---|---|---|
| **Repository read** | Read the named repository paths at the specified branch/commit. Use live repository content directly; do not ask the coordinator to upload files already accessible. | State the exact repository and revision inspected. Do not claim access to local-only files, uncommitted changes, containers, or command output. |
| **Repository read/write** | Work exactly as repository-read, but treat the review as strictly read-only. Do not create, edit, move, commit, push, or open a PR. Use the write-lock block in the prompt. | Same as repository-read. Write permission is not review authorization. |
| **Local checkout (including GitHub Copilot in VS Code)** | Inspect the pulled application repository in the actual local workspace. For GitHub Copilot (VS Code), any model available through the plugin may be used; confirm the workspace/repository root and Git tools in that session. Record the resolved checkout location, branch, HEAD commit, and working-tree status. Review both committed files and uncommitted changes when present, identifying which findings depend on local modifications. | The local checkout is the evidence source. Do not imply that it matches origin or another machine unless checked; do not omit or misrepresent uncommitted changes. |

For Git-aware eligibility, evaluate the exact session and environment: confirm it can read the named application repository and relevant project wiki/guidance. Do not infer capability from a model, provider, product label, or another session using the same model. A local checkout, connected repository integration, or authenticated web session may qualify only when access is actually confirmed. The task creator normally stays out of follow-up reviews, regardless of access profile. The creator may revise the draft in response to findings, but does not count as an independent reviewer. If no suitable alternative is available, ask the human before using the creator in a review role and disclose the overlap. Reviewers remain read-only for the review assignment.

## Draft-review package and transport

Do not define or duplicate package contents here. Follow `DRAFT_REVIEW_PROMPT_TEMPLATE.md` for the required materials for each access profile, prior-round reports and revision summary, and optional ZIP transport. This guide selects the access profile only; the canonical prompt template defines what evidence must be supplied and how.

## How to record the Git-aware evidence boundary

Every Git-aware review should make clear:

- Which access profile actually applied.
- Which repository, branch, commit, local checkout, or package manifest was inspected.
- Which claims were directly verified, supplied by the coordinator, or taken from dated status/handoff material.
- Which relevant files, paths, commands, or runtime facts could not be checked.

If required repository or wiki access is missing, stop the Git-aware assignment and report the limitation. Do not silently downgrade Packet B into Packet A; a supplied-package review is a separate review stage with its own prompt and package.

## Related documents

- `../../REVIEW_AGENT_GUIDE.md` — initial web draft-review responsibilities, evidence boundaries, and report format.
- `GIT_AWARE_REVIEW_GUIDE.md` — separate live codebase, project-wiki, and project-need validation.
- `REVIEW_AGENT_WORKFLOW.md` — general review-session procedure.
- `DRAFT_REVIEW_PROMPT_TEMPLATE.md` — standard draft-review prompt and access blocks.
- `REVIEW_REPORT_TEMPLATE.md` — concise implementation-review report template.
