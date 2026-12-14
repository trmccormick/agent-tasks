# Read-Only Hydra Runtime and Setup Comparison

**Status:** BACKLOG  
**Created:** 2026-12-14  
**Project:** `hydra_folklife`  
**Type:** Read-only investigation  
**Authorization:** Investigation only; no implementation is authorized.

## Objective

Determine which recent Hydra-PEC Ruby, runtime, dependency, and container-setup changes are relevant to Hydra Folklife. Use Hydra-WVCP and Hydra Strother as additional comparisons where their local repositories are available.

## Application identity

- **Hydra Folklife (target):** https://wvfolklife.lib.wvu.edu/
- **Hydra-WVCP (peer collection):** https://wvhistoryonview.org/
- **Hydra-PEC (primary technical reference):** use the local repository and verify its identity.
- **Hydra Strother (additional peer):** use the local repository and verify its identity.

The application URLs identify the deployed collections; do not assume they are the local Git repository names or paths. Discover and record the exact local working-copy paths and remotes.

## Work

1. Complete the normal planning-session startup using the established planning-start files in the local `agent-tasks` repository before acting on this task.
2. Inspect the local working copies of Folklife, PEC, WVCP, and Strother where available. Record each repository's exact path, remote URL, branch, HEAD SHA, and working-tree state before inspection.
3. Compare relevant Ruby version declarations, Docker base images and runtime configuration, Gemfiles, lockfile presence/tracking/ignore rules, Bundler configuration, and relevant Compose or CI configuration.
4. Identify which recent PEC setup changes are already present in Folklife, which may be applicable, and which should not be copied. Use WVCP and Strother to identify shared patterns and collection-specific differences.
5. Produce a concise evidence-based comparison and a proposed minimal list of Folklife files a separate implementation task would change. Include risks and verification steps.

## Subagent use

Actively delegate bounded, independent, read-only investigation and verification to available local Ollama subagents. The planner remains responsible for orchestration, synthesis, resolving conflicts, and final verification.

Record the actual subagent identity, invocation, assignment, completion/failure, and useful findings. Do not claim delegation or parallel execution unless it actually occurred. If subagents are unavailable, explain why and identify what was completed without them.

## Hard read-only boundary

- Do not edit any application repository or the `agent-tasks` repository.
- Do not install or update dependencies, generate lockfiles, run Docker builds/startup, or run commands that may mutate project state.
- Do not fetch, pull, checkout, switch branches, reset, stash, commit, push, or change repository metadata.
- Do not promote, move, or modify this task.
- If a repository is missing locally or a check cannot be performed safely, report the limitation rather than substituting assumptions.

## Deliverable

Return a concise report containing:

- Repository identity and initial state for each available working copy.
- A comparison of the relevant setup surfaces, with exact file/line or other direct evidence.
- Recommended, conditional, and do-not-carry-over changes for Folklife.
- Exact proposed Folklife target-file list, risks, and verification steps.
- Actual subagent execution log and limitations.
- A conclusion on whether the findings are sufficient to draft a separate implementation task.

**Acceptance:** The investigation is evidence-based, all repository state remains unchanged, subagent use is reported honestly, and no implementation is performed.
