# Read-Only Hydra Runtime and Setup Comparison

**Status:** COMPLETED — investigation reported complete; see retrospective closeout and evidence limitations below  
**Created:** 2026-12-14  
**Project:** `hydra_folklife`  
**Type:** Read-only investigation  
**Authorization:** Investigation only; no implementation is authorized.

## Objective

Determine which already-completed Hydra-PEC, Hydra-WVCP, and Hydra Strother setup changes Hydra Folklife still needs, using the working repositories as evidence. The scope is the **local development/testing environment**: Docker Compose, Dockerfiles, Ruby, gems, patches, and supporting setup/configuration files. Produce a concrete recommendation and validation plan; do not re-open settled production infrastructure decisions.

## Application identity

- **Hydra Folklife (target):** https://wvfolklife.lib.wvu.edu/
- **Hydra-WVCP (peer collection):** https://wvhistoryonview.org/
- **Hydra-PEC (primary technical reference):** use the local repository and verify its identity.
- **Hydra Strother (additional peer):** use the local repository and verify its identity.

The application URLs identify the deployed collections; do not assume they are the local Git repository names or paths. Discover and record the exact local working-copy paths and remotes.

## Work

1. Complete the normal planning-session startup using the established planning-start files in the local `agent-tasks` repository before acting on this task.
2. Inspect the local working copies of Folklife, PEC, WVCP, and Strother where available. Record each repository's exact path, remote URL, branch, HEAD SHA, and working-tree state before inspection.
3. Compare the complete **local development/testing setup** across the available repositories. Inspect, as applicable:
   - Docker Compose files, services, image tags, networking, volumes, environment variables, and service configuration.
   - Dockerfiles and development Dockerfiles, base images, build/runtime configuration, and entrypoints.
   - Ruby version declarations and runtime setup.
   - Gemfiles, lockfiles, Bundler configuration, dependency changes, and compatibility patches.
   - Local Fedora and Solr container versions/configuration and application connection settings.
   - Other setup scripts, initialization/configuration files, and patching adjustments required to make the updated local stack work.
4. Use the completed implementations and relevant Git history in PEC, WVCP, and Strother to understand what changed. Compare those changes with Folklife and classify each as already present, needed, conditionally applicable, or collection-specific/do not carry over. Do not simply copy one peer repository wholesale.
5. Treat production infrastructure as an established constraint:
   - Fedora 7 replaced Fedora 6 as a drop-in replacement in the updated environment.
   - Updated Fedora and Solr versions are already deployed on the VMs and working with the production sites.
   - Production compatibility is already established and is **not** a question for this investigation. Do not spend time revalidating Fedora 7 compatibility, reconsidering Fedora 6, or reopening the production service-version decision.
   - The Fedora and Solr work in scope here concerns the **local Docker-based setup used for development and testing**: determine whether Folklife's local Compose/configuration needs to be brought into line with the already-working versions and settings.
6. Produce an evidence-based recommendation for Folklife: what needs changing, why, and which exact files are involved. Include risks, prerequisites, and a practical local validation sequence for a subsequent authorized implementation.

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
- A comparison of the complete local setup surfaces, with exact file/line or other direct evidence.
- Recommended, conditional, already-present, and do-not-carry-over changes for Folklife.
- Explicit confirmation that production Fedora/Solr compatibility and the Fedora 7 decision were treated as settled constraints, not re-investigated.
- Exact proposed Folklife target-file list, risks, prerequisites, and a concrete local validation sequence for a subsequent authorized implementation.
- Actual subagent execution log and limitations.
- A conclusion on whether the findings are sufficient to draft a separate implementation task.

**Acceptance:** The investigation is evidence-based, all repository state remains unchanged, subagent use is reported honestly, and no implementation is performed.


## Retrospective lifecycle correction — 2026-12-15

This task was created directly in `tasks/backlog/current/` by commit
`ea72d11586186a7f35ba0b7cdef27944ae41c07a` on 2026-12-14. That placement was
incorrect: the task had not completed the required draft/review/promotion
workflow, and there is no evidence that it was ever moved through
`tasks/active/` or previously completed. This completion move is a
coordinator correction made after the investigation was reported complete;
it does not imply that the missing lifecycle transitions occurred.

A separate, more elaborate investigation draft was created on 2026-12-14 at
`tasks/drafts/2026-12-14-READ-ONLY-HYDRA-SETUP-COMPARISON.md` in commit
`f63269a823342d6a5f4c1bb91215d6b34a824cd9`. That was a noncanonical
`tasks/drafts/` location and a distinct file/name, not a lifecycle move of
this task. The path is not present on the current default branch when checked
on 2026-12-15. Do not treat it as a second current task or as evidence of
review/promotion.

The Qwen planning/delegation experiment summary records that Qwen completed
the read-only comparison, reported using the local OllamaExecutor for bounded
repository inspection, synthesized and cross-checked the findings, and
presented the comparison report to the user on 2026-12-14. The resulting
follow-on Ruby/runtime alignment task was subsequently drafted. However, the
full comparison report and raw subagent transcript were not preserved in the
durable summary. Therefore this closeout records the reported outcome and
workflow evidence, but does not claim independent verification of every
repository-specific comparison or every acceptance checkbox.

No application repository changes, dependency changes, Docker builds/startup,
commits, pushes, or deployments were authorized or performed by this
read-only investigation. The follow-on implementation work remains a
separate draft and requires its own review/approval/dispatch.

See:
- `projects/hydra_folklife/summaries/2026-12-14-QWEN-PLANNING-AGENT-AND-OLLAMA-DELEGATION-EXPERIMENT.md`
- `projects/hydra_folklife/summaries/2026-12-15-READ-ONLY-HYDRA-RUNTIME-COMPARISON-CLOSEOUT.md`
- `projects/hydra_folklife/tasks/backlog/drafts/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md`
