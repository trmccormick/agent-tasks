# Reviewer Access and Package Guide

**Purpose:** Help the coordinator select review instructions based on what the reviewer session can actually access. This is an operational companion to the root `REVIEW_AGENT_GUIDE.md` and the dispatch prompt in this folder.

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

External/web reviewers who cannot access the private repository use the supplied-files profile and must receive the required attachments. Keep those two prompt paths distinct.

## Access profiles

| Actual session access | How the reviewer works | Evidence boundary |
|---|---|---|
| **Repository read** | Read the named repository paths at the specified branch/commit. Use live repository content directly; do not ask the coordinator to upload files already accessible. | State the exact repository and revision inspected. Do not claim access to local-only files, uncommitted changes, containers, or command output. |
| **Repository read/write** | Work exactly as repository-read, but treat the review as strictly read-only. Do not create, edit, move, commit, push, or open a PR. Use the write-lock block in the prompt. | Same as repository-read. Write permission is not review authorization. |
| **Local checkout** | Inspect the named local checkout. Record its absolute or otherwise unambiguous location, branch, commit, and working-tree state. Distinguish committed files from uncommitted changes. | Do not imply that the checkout matches origin or another machine unless checked. |
| **Supplied files/package only** | Review the files attached or pasted by the coordinator. A ZIP may be used as an optional transport container; use the supplied-package-only block. | Conclusions are a review of supplied evidence. Do not claim live path, branch, commit, dependency, or application-code verification unless the relevant evidence is actually included and identified. |

The task creator normally stays out of follow-up reviews, regardless of access profile. The creator may revise the draft in response to findings, but does not count as an independent reviewer. If no suitable alternative is available, ask the human before using the creator in a review role and disclose the overlap. Reviewers remain read-only for the review assignment.

## Required evidence for draft-task reviews

The draft-task review package contains exactly three files:

1. The complete draft task under review.
2. The applicable root `TASK_TEMPLATE.md`.
3. The applicable project guide. For GalaxyGame, use `projects/galaxyGame/SESSION_GUIDANCE.md`.

All three must come from the same `agent-tasks` commit. Repository-capable reviewers may read them directly. Reviewers without repository access receive those three files. The review prompt is pasted into chat and contains the review procedure, evidence rules, and required report format; it is not an uploaded file and does not count toward the three-file package.

Do not substitute `REVIEW_AGENT_GUIDE.md` for the project guide when the project has one. Do not add `REVIEW_AGENT_WORKFLOW.md`, the report template, project README, workstream README, status files, handoffs, or code excerpts to every package by default. Summarize relevant workstream context in the prompt. Add a fourth supporting item only when it is materially necessary and cannot be summarized accurately in the prompt; identify its source and revision and explain why it is needed.

This three-file rule is specific to draft-task reviews. For implementation-completion reviews, follow the assigned implementation-review procedure and provide the evidence that procedure requires; do not assume the draft package is sufficient.

## Optional ZIP packaging

A ZIP is an optional delivery method for a reviewer that cannot read the repository in the current session, or when a single package is more practical than several individual uploads. It does not change the review process, grant repository access, or raise the evidence level.

A lean ZIP should contain:

- Exactly the three required draft-review artifacts from the same `agent-tasks` commit (draft task, `TASK_TEMPLATE.md`, and project guide).
- A short `PACKAGE-README.md` or manifest recording:
  - Task name and repository path.
  - Source repository and exact commit SHA for the three required artifacts.
  - A list of every included file.
  - For each optional supporting file: its source repository/path, commit or dated revision when available, and why it is included.
  - Any known omissions or evidence limitations.
- Only the optional supporting documents or excerpts necessary for the assigned review.

Do not routinely include the full project wiki, a repository snapshot, broad handoff history, or large code samples. If a particular path, method, or code dependency must be assessed, include only the smallest relevant evidence when direct repository access is unavailable. If that evidence is not supplied, the reviewer must identify it as unverified and name the exact check needed from a repository-capable session.

The dispatch prompt is pasted separately into the reviewer chat. When using a ZIP, select the supplied-package-only access block even if the reviewer can browse the web generally. General web browsing is not a substitute for the source repository or the package commit.

## How to record the evidence boundary

Every review should make clear:

- Which access profile actually applied.
- Which repository, branch, commit, local checkout, or package manifest was inspected.
- Which claims were directly verified, supplied by the coordinator, or taken from dated status/handoff material.
- Which relevant files, paths, commands, or runtime facts could not be checked.

If the session has less access than expected, stop relying on the stronger profile and continue only within the narrower evidence boundary. Do not fill gaps by guessing.

## Related documents

- `../../REVIEW_AGENT_GUIDE.md` — governing review responsibilities, draft-task review procedure, evidence standards, and authority.
- `REVIEW_AGENT_WORKFLOW.md` — general review-session procedure.
- `DRAFT_REVIEW_PROMPT_TEMPLATE.md` — standard draft-review prompt and access blocks.
- `REVIEW_REPORT_TEMPLATE.md` — concise implementation-review report template.
