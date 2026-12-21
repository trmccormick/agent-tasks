# Project Genesis — Session Guidance

## Project boundary

This is a standalone SimEarth-inspired planetary macro-simulation. Do not conflate its architecture, priorities, or task assumptions with GalaxyGame, even where concepts or implementation patterns are related.

## Preserve before changing

- Inspect the current source and relevant documentation before proposing or changing implementation.
- Treat existing code as prior work to understand and preserve, not as disposable scaffolding.
- Separate intended design, implemented code, automated test coverage, and behavior verified by execution.
- Do not infer completion from filenames, comments, task history, or the presence of specs.

## Execution environment

The project uses Docker Compose for its Rails application and PostgreSQL database. The source repository's Compose files define the environment; inspect the current local checkout and its project instructions before running commands.

- Do not run Rails, Bundler, or RSpec directly on the host unless the project owner explicitly authorizes an exception.
- Run any authorized application commands and RSpec inside the project's designated Docker service/container.
- Do not start, stop, restart, rebuild, recreate, or tear down containers or persistent volumes without explicit human authorization.
- Before any test command, provide the exact command, scope, execution environment, whether it is a full-suite run, and the authorization basis.
- Prefer focused tests for the behavior under review. Do not launch the full suite without explicit authorization.
- Git operations are performed in the host checkout, not inside application containers.

## Repository and path handling

The project is maintained in a separate private source repository. Do not assume its local path. Confirm the actual checkout path and current Git state in the machine/session where work will occur before using paths or making changes.

Do not copy private source URLs, local absolute paths, credentials, or detailed source-specific implementation findings into this public tracking workspace.

## Scientific and domain constraints

- Every material must have an origin and accountable destination.
- Transfers, phase changes, chemical reactions, and biological transformations must conserve matter and be explainable.
- Do not introduce arbitrary gas/resource generators or scripted shortcuts that violate the physical accounting model.
- Preserve clear boundaries between stellar/orbital mechanics, planetary climate/environment, and simulation orchestration.
- Treat numerical assumptions and physical approximations as items requiring explicit validation, not as established facts merely because code comments describe them.

## Task workflow

Follow the canonical task template and lifecycle in the agent-tasks workspace. Keep tasks bounded and independently reviewable. A task in drafts or approved backlog is not permission to implement; implementation begins only after explicit dispatch.
