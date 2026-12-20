# Reviewer Access Guide

**Purpose:** Help the coordinator select review instructions based on what the reviewer session can actually access. This is an operational companion to the root `REVIEW_AGENT_GUIDE.md` for initial supplied-material reviews and `GIT_AWARE_REVIEW_GUIDE.md` for the separate repository/wiki follow-up.

## Core rule

Choose the access profile from the capabilities available in the specific session—not the model, provider, subscription label, or what another session could do. If access is uncertain, test the named repository/path first and downgrade to the narrower profile if it fails.

Access to repository files and ability to execute commands are separate capabilities. A reviewer may be able to read GitHub without a terminal, or run commands in a local checkout without being able to inspect GitHub. Record both independently when relevant.

## Local checkout convention

For local agents running on the user's laptops, use the local checkout as the primary source. All repositories pulled/cloned for this workflow are kept under `~/Documents/git/` on every laptop.

- Resolve the current home directory and use `~/Documents/git/<repository-name>/`; examples include `~/Documents/git/agent-tasks/` and `~/Documents/git/<application-repository>/`.
- Give the local agent exact paths to the task, template, project guide, and any relevant project files beneath those checkouts.
- Do not hard-code one laptop's absolute home path. Expand `~` on the current machine and report the resolved absolute path.
- Inspect branch, HEAD commit, and working-tree status before review. State whether findings came from committed files or uncommitted local changes; do not imply synchronization with origin unless checked.
- Assume a local review agent can inspect the local repositories when it is running in the user's local development environment. If it cannot, report the exact failed path and explain the limitation before switching to supplied files.
- Do not send local agents an attachment-only prompt merely because the repository is private. Private-repository restrictions apply to external reviewers without authenticated access, not to local agents with the checkout.

External/web reviewers who cannot access a private repository use the supplied-files profile and must receive the required attachments. Public repositories may be available to external Git-aware reviewers, but verify access in the actual session. Do not infer that a WVU repository is private or that a Samvera/WVU repository is public from its project label; check the individual repository. Keep repository-aware and supplied-files prompt paths distinct.

## Access profiles

| Actual session access | How the reviewer works | Evidence boundary |
|---|---|---|
| **Repository read** | Read the named repository paths at the specified branch/commit. Use live repository content directly; do not ask the coordinator to upload files already accessible. | State the exact repository and revision inspected. Do not claim access to local-only files, uncommitted changes, containers, or command output. |
| **Repository read/write** | Work exactly as repository-read, but treat the review as strictly read-only. Do not create, edit, move, commit, push, or open a PR. Use the write-lock block in the prompt. | Same as repository-read. Write permission is not review authorization. |
| **Local checkout** | Inspect the named local checkout. Record its absolute or otherwise unambiguous location, branch, commit, and working-tree state. Distinguish committed files from uncommitted changes. | Do not imply that the checkout matches origin or another machine unless checked. |
| **Supplied files/package only** | Review the files attached or pasted by the coordinator. A ZIP may be used as an optional transport container; use the supplied-package-only block. | Conclusions are a review of supplied evidence. Do not claim live path, branch, commit, dependency, or application-code verification unless the relevant evidence is actually included and identified. |

For Git-aware eligibility, local Haiku and Qwen agents may inspect public or private repositories when the repository is present in the local checkout and accessible to that session. Claude, Grok, and ChatGPT may inspect a repository when it is public and accessible to the session, or when they have authorized access to a private repository. These are capability/access conditions, not guarantees based solely on model name. The task creator normally stays out of follow-up reviews, regardless of access profile. The creator may revise the draft in response to findings, but does not count as an independent reviewer. If no suitable alternative is available, ask the human before using the creator in a review role and disclose the overlap. Reviewers remain read-only for the review assignment.

## Draft-review package and transport

Do not define or duplicate package contents here. Follow `DRAFT_REVIEW_PROMPT_TEMPLATE.md` for the required materials for each access profile, prior-round reports and revision summary, and optional ZIP transport. This guide selects the access profile only; the canonical prompt template defines what evidence must be supplied and how.

## How to record the evidence boundary

Every review should make clear:

- Which access profile actually applied.
- Which repository, branch, commit, local checkout, or package manifest was inspected.
- Which claims were directly verified, supplied by the coordinator, or taken from dated status/handoff material.
- Which relevant files, paths, commands, or runtime facts could not be checked.

If the session has less access than expected, stop relying on the stronger profile and continue only within the narrower evidence boundary. Do not fill gaps by guessing.

## Related documents

- `../../REVIEW_AGENT_GUIDE.md` — initial web draft-review responsibilities, evidence boundaries, and report format.
- `GIT_AWARE_REVIEW_GUIDE.md` — separate live codebase, project-wiki, and project-need validation.
- `REVIEW_AGENT_WORKFLOW.md` — general review-session procedure.
- `DRAFT_REVIEW_PROMPT_TEMPLATE.md` — standard draft-review prompt and access blocks.
- `REVIEW_REPORT_TEMPLATE.md` — concise implementation-review report template.
