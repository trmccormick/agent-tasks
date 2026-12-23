# Hydra Storer — Session Guidance

## Read first

1. `<agent-tasks>/rules/GUARDRAILS.md`
2. `<agent-tasks>/projects/hydra-storer/README.md`
3. The applicable Storer task and its referenced evidence.
4. Relevant shared setup material in `<agent-tasks>/projects/wvu_hydra_maintenance/`

## Project boundaries

- Keep Storer's independent task lifecycle, implementation progress, handoffs, and completion records in this project directory.
- Keep reusable cross-application setup guidance in `projects/wvu_hydra_maintenance/`; link to it rather than copying it.
- Use the actual repository and runtime as evidence.
- Use hydra-usswv, hydra-orcid, and hydra-folklife as the primary technical references for Ruby 3.4.13 migration.

## Task and handoff workflow

- A task's presence in an approved backlog does not itself dispatch implementation. Follow the task's Agent Dispatch Interface and explicit human dispatch.
- Use the documented task lifecycle: STEP 0 (git mv backlog/current → active, update YAML status).
- Create a `develop` branch from `rails_7_fcrepo_6_solr_9`, apply changes there, and push to `develop`.
- Apply changes only to the files specified in the task (Gemfile, Gemfile.lock, Dockerfile, Dockerfile.dev).
- Test Docker build and service startup before committing.
- Provide evidence-based handoff at closeout (commit hashes, test output, verification logs).

## WVU Hydra branch workflow

Storer uses the standard WVU Hydra branch structure:

- `rails_7_fcrepo_6_solr_9` is the stable, working Rails 7 baseline (similar to other sites' main).
- `develop` is a NEW branch you will create from `rails_7_fcrepo_6_solr_9` for this Ruby upgrade.
- Push completed, tested changes to `develop`.
- Do not push to `rails_7_fcrepo_6_solr_9` directly; that is the baseline.

## Closeout

Follow `SESSION_CLOSEOUT.md` in the agent-tasks root. At minimum:

- Record git commit hashes (hydra-storer repository and agent-tasks task move).
- Document Docker build success and service startup verification.
- Provide test output (200 OK response from catalog endpoint).
- Note any deviations or gotchas encountered.
- Save closeout handoff as `hydra-storer/summaries/HANDOFF-<DATE>.md` or similar in this project.
