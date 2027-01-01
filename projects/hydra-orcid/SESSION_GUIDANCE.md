# Hydra ORCID — Session Guidance

## Read first

1. `<agent-tasks>/rules/GUARDRAILS.md`
2. `<agent-tasks>/projects/hydra-orcid/README.md`
3. `<agent-tasks>/projects/hydra-orcid/status.md`
4. Relevant shared setup material in `<agent-tasks>/projects/wvu_hydra_maintenance/`
5. The applicable ORCID task and its referenced evidence.
6. In the application checkout, read its root README and `docs/wiki/README.md`, then the wiki pages relevant to the task.

## Project boundaries

- Keep ORCID's independent task lifecycle, reviews, implementation progress, handoffs, and completion records in this project directory.
- Keep reusable cross-application setup guidance in `projects/wvu_hydra_maintenance/`; link to it rather than copying it.
- The ORCID application repository's `docs/wiki/` is the application-specific technical knowledge base. Preserve and update it for verified ORCID architecture, dependencies, configuration, operations, and known issues. Do not confuse it with this project-tracking workspace.
- Use the actual repository and runtime as evidence. Mark supplied reports and dated claims as such; do not present them as current direct verification.
- Treat Folklife as the primary recent technical reference for the ORCID runtime-alignment work, but verify its actual implementation and use only the parts applicable to ORCID. Do not copy Folklife-only import/content-processing architecture.
- ORCID is metadata-only. Preserve its existing JSON metadata behavior; do not add media, binary-file, main-file, thumbnail, or content-processing workflows.
- Do not import another application's database architecture without direct evidence that ORCID requires it.
- Keep legacy maintenance focused on service continuity and migration support to WVU Knapsack (Hyku), not broad modernization.

## Task and review workflow

- Use the canonical `TASK_TEMPLATE.md` and recommended review workflow in `workflows/task-review/README.md` and supporting materials in `docs/reviews/`.
- New task work uses the documented task lifecycle and task-specific branch rules. Do not change branches, commit, push, deploy, or perform destructive operations without explicit authorization.
- WVU/Samvera initial task reviews use the configured Copilot → Perplexity → Gemini sequence, iterating until mandatory findings are resolved. Follow the current reviewer-access guide and distinguish specification review from live repository verification.
- The task creator is normally excluded from independent review.
- A task's presence in an approved backlog does not itself dispatch implementation. Follow the task's Agent Dispatch Interface and explicit human dispatch.
- Planning agents orchestrate bounded local subagent work; do not silently replace the delegated executor with direct planner implementation.

## Repository naming

The project directory is `hydra-orcid`; the GitHub application repository remains `hydra_orcid` for now. The repository rename is deferred until current application updates have been tested and Tracy explicitly approves it. Do not change local checkout names, remotes, CI/deployment references, or repository identity before that approval.

## Shared reference

See `<agent-tasks>/projects/wvu_hydra_maintenance/README.md` for shared runtime, Ruby/Rails, gems, Fedora, Solr, Docker/Compose, deployment conventions, and cross-application findings.


## WVU Hydra branch workflow

Follow the shared WVU Hydra application branch workflow documented in `<agent-tasks>/projects/wvu_hydra_maintenance/README.md`:

- `main` is the stable, release-ready Rails 7 line.
- `develop` is the integration/development line.
- `rails5-deprecated` preserves the Rails 5 baseline/history.
- Create task-specific feature branches from the verified current `develop` tip.
- Merge completed, reviewed feature work into `develop`; test the integrated state there.
- Merge `develop` into `main` only when the integrated changes have passed required testing and are release-ready.
- Never develop directly on the three long-lived branches.

ORCID's branch normalization has already been completed and verified locally/remotely: the former `main` (Rails 5) is `rails5-deprecated`, the former `rails7_upgrade` is `main`, and the existing `feature/orcid-ruby-and-fedora7-alignment` branch is `develop`. Preserve these branches and histories; do not repeat the normalization. For any future branch operation, inspect refs, ancestry, working-tree state, upstreams, default-branch settings, protection, and CI/deployment references first.
