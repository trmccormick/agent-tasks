# Read-Only Hydra Setup Comparison: Folklife Against PEC and Peer Collections

**Date:** 2026-12-14  
**Status:** DRAFT — planning/investigation only; not approved for implementation  
**Project:** `hydra_folklife`  
**Task type:** Read-only repository comparison and migration planning  
**Primary target:** Hydra Folklife  
**Primary reference:** Hydra-PEC  
**Additional local comparators:** Hydra-WVCP and Hydra Strother

## Objective

Identify the recent Hydra runtime, Ruby, dependency, and container-setup changes made in Hydra-PEC (and relevant shared setup patterns in Hydra-WVCP and Hydra Strother) that should be carried over to Hydra Folklife.

This task is an investigation only. Produce a verified comparison and a proposed, minimal migration plan for a later implementation task. Do not make changes to any application repository.

## Context

Hydra Folklife uses the same general Hydra setup family as Hydra-PEC. PEC and other collections were updated recently. The immediate concern includes Ruby-version and dependency vulnerabilities, but the investigation must establish the actual current state in each repository rather than assuming that every change applies to every collection.

Known recent ACDA/PEC-related context to verify against the live repositories:

- Ruby was updated from 3.3.5 to 3.3.14.
- Docker base images were changed to `ruby:3.3.14-bookworm`.
- The application Gemfile/runtime configuration was aligned to Ruby 3.3.14.
- Lockfile tracking may differ by repository. In recent ACDA work, `hydra/Gemfile.lock` was intentionally ignored; do not assume that lockfile changes are tracked, committed, or appropriate to copy.
- A previous ACDA scope decision limited the intended change set to Dockerfile, Dockerfile.dev, `hydra/Gemfile`, and `hydra/Gemfile.lock`, while leaving startup/setup scripts and hooks untouched. Treat that as historical context, not automatic authorization or a universal file list for Folklife.

The task must distinguish verified repository facts from prior context and recommendations. Do not assume PEC's recent changes are all applicable to Folklife.

## Repository discovery

Use the local working copies where available. The known local Git root is:

```
/Users/tam0013/Documents/git/
```

Locate the exact working-copy directory names for:

1. Hydra Folklife (target)
2. Hydra-PEC (primary reference)
3. `hydra-wvcp` (additional comparator; note the exact on-disk capitalization/name)
4. `hydra_strother` (additional comparator; note the exact on-disk capitalization/name)

Do not assume hyphen/underscore naming or assume that a repository is present. Record the exact path, remote URL, current branch, HEAD commit, and working-tree state for each repository that is found. Do not fetch, pull, checkout, reset, stash, or otherwise alter repository state. If a needed repository is absent locally, report that limitation; do not silently substitute a remote-only comparison.

## Investigation scope

Compare the relevant runtime and setup surfaces, including where present:

- Ruby version declarations and runtime evidence
- Dockerfile and Dockerfile.dev base images, build arguments, and Ruby installation/configuration
- Gemfile Ruby constraints and dependency declarations
- Gemfile.lock presence, ignore rules, tracked/untracked status, Ruby version metadata, Bundler version, and dependency versions
- Bundler configuration and installation paths
- Docker Compose service/build configuration relevant to the application runtime
- Entrypoints, startup scripts, and setup scripts only to identify dependencies or incompatibilities with runtime changes
- CI/build configuration that pins Ruby or runs dependency/security checks
- Dependency vulnerability or audit evidence already available in repository files, CI output, or local tooling

Prioritize the smallest common setup changes supported by evidence. Do not turn this into a general modernization, cleanup, or application-code review.

## Required comparison

Create a concise comparison matrix with one row per relevant setup concern and columns for:

- Hydra Folklife (target)
- Hydra-PEC (primary reference)
- Hydra-WVCP (local comparator, if present)
- Hydra Strother (local comparator, if present)
- Evidence: exact file path and line(s), command/output, or commit reference
- Assessment: carry over, adapt, already aligned, not applicable, investigate further, or blocked

For each proposed Folklife change, explain:

1. What PEC changed.
2. Whether WVCP and Strother already use the same pattern or reveal collection-specific differences.
3. Folklife's current state.
4. Why the change is relevant to Folklife.
5. Any compatibility risk or prerequisite.
6. The exact Folklife files a future implementation task would need to touch.
7. How the future change should be verified.

Explicitly identify differences that should not be copied. Do not treat a peer collection's configuration as automatically portable.

## Subagent experiment requirements

The planning agent is expected to use available subagents for bounded, independent, read-only investigation. This task is also an experiment in whether Qwen can delegate useful work and reliably integrate the results.

Suggested work packages (adjust only if repository availability or tool limitations require it):

1. **Target/reference inventory:** inspect Hydra Folklife and Hydra-PEC runtime, Ruby, Gemfile, lockfile, Docker, and Compose configuration.
2. **Peer comparison:** inspect local Hydra-WVCP and Hydra Strother for the same setup surfaces and identify shared versus collection-specific patterns.
3. **Independent verification:** independently verify the most consequential Ruby/Bundler/Docker findings and check whether the proposed carry-over list is supported by direct repository evidence.

The planner may split or combine these packages based on actual subagent capabilities, but must:

- Dispatch bounded tasks with explicit repository and file scope.
- State clearly that every subagent is read-only.
- Avoid overlapping writes; no writes are authorized at all.
- Capture each actual subagent invocation, agent identity, assigned scope, completion/failure state, and a concise account of its findings.
- Preserve enough of each subagent's actual output to audit the synthesis. Do not claim a subagent was used if it was not actually invoked.
- Distinguish subagent findings from the planner's own inspections and independent verification.
- If subagent output is truncated, inaccessible, or written only to a transient file the planner cannot read, report that limitation and independently verify affected claims.
- If subagents are unavailable, say so explicitly, explain why, and identify which work the planner performed instead.
- Do not claim parallel execution unless the tool actually ran the work concurrently and the results demonstrate that.

The planner remains responsible for repository discovery, synthesis, resolving conflicting findings, evidence quality, and the final recommendation.

## Hard read-only boundary

This is a strictly read-only task across all application repositories and the agent-tasks repository.

Prohibited actions include:

- Editing, creating, deleting, renaming, formatting, or generating files in any application repository.
- Updating Ruby, gems, Gemfiles, lockfiles, Dockerfiles, Compose files, scripts, CI configuration, or documentation.
- Running commands that install, update, or modify dependencies or generated project state.
- Running Docker builds or startup commands that may create or mutate project state.
- Fetching, pulling, checking out, switching branches, resetting, stashing, committing, pushing, or opening pull requests.
- Changing Git configuration, ignore rules, or repository metadata.
- Promoting this draft, changing task lifecycle state, or modifying project status files.

Read-only inspection commands are permitted. If a command's side effects are uncertain, do not run it; report the question for the user.

## Deliverables

Return a report suitable for a follow-on implementation task containing:

1. Repository discovery table: exact paths, remotes, branches, HEAD SHAs, and working-tree state.
2. Comparison matrix with direct evidence.
3. A short summary of relevant PEC changes and what each peer collection demonstrates.
4. A prioritized list of proposed Folklife changes, each classified as:
   - **Recommended** — supported and applicable
   - **Conditional** — requires a decision or further verification
   - **Do not carry over** — collection-specific or unsupported
5. Exact proposed Folklife file-change list for the later implementation task.
6. Compatibility concerns, unresolved questions, and verification steps.
7. Subagent execution log and evidence of actual delegation, including limitations.
8. A clear conclusion on whether the investigation is complete enough to draft a separate implementation task.

Do not implement the proposed changes as part of this task.

## Acceptance criteria

- [ ] All four repositories were checked locally, or each missing/unavailable repository is explicitly identified.
- [ ] Repository state was recorded before inspection; no repository state was changed.
- [ ] Ruby version declarations and relevant runtime evidence were compared directly.
- [ ] Docker image/runtime configuration was compared directly.
- [ ] Gemfile and lockfile state, including ignore/tracking behavior, was verified per repository.
- [ ] Dependency/security findings are tied to actual evidence; no vulnerability counts or remediation claims are guessed.
- [ ] Hydra-WVCP and Hydra Strother were used as comparisons where locally available, without assuming their configuration is portable.
- [ ] Every proposed Folklife change is supported by evidence and includes exact target paths.
- [ ] Actual subagent use and results are transparently documented; unavailable or failed delegation is reported honestly.
- [ ] No files, dependencies, repository metadata, or working-tree state were changed.
- [ ] The final report provides enough detail to create a separate, narrowly scoped implementation task.
