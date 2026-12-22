# Project Genesis — Session Guidance

## Project boundary

Genesis is a small standalone SimEarth recreation experiment, not a second GalaxyGame. The question is whether an agent can streamline and adapt selected capabilities already developed in GalaxyGame—especially system generation/data loading, planetary simulation, and presentation—into a modern standalone experience.

Keep the scope focused. Do not expand Genesis into a high-fidelity scientific platform or import GalaxyGame's full logistics, settlement, economy, AI Manager, or industrial operations.

## Preserve before changing

- Inspect the current source and relevant documentation before proposing or changing implementation.
- Treat existing code as prior work to understand and preserve, not as disposable scaffolding.
- Prefer adapting existing capabilities over rebuilding them.
- Separate intended design, implemented code, automated test coverage, and behavior verified by execution.
- Do not infer completion from filenames, comments, task history, or the presence of specs.

## Gameplay and scientific boundaries

- Use credible starting conditions for known worlds where suitable system data already exists.
- A simplified process must still have an understandable source, destination, and meaningful limit.
- Do not introduce unlimited or unexplained material generators.
- Transfers may be abstracted: Genesis need not simulate every facility, vehicle, shipment, or molecule.
- Simplify the simulation to support accessible planetary-management gameplay; do not reproduce GalaxyGame's detailed logistics and operational simulation.
- A shared gem is a possible later outcome, not a prerequisite. First demonstrate that a module is useful in both applications.

## Execution environment

The project uses Docker Compose for its Rails application and PostgreSQL database. The source repository's Compose files define the environment; inspect the current local checkout and its project instructions before running commands.

- Do not run Rails, Bundler, or RSpec directly on the host unless the project owner explicitly authorizes an exception.
- Run any authorized application commands and RSpec inside the project's designated Docker service/container.
- Do not start, stop, restart, rebuild, recreate, or tear down containers or persistent volumes without explicit human authorization.
- Before any test command, provide the exact command, scope, execution environment, whether it is a full-suite run, and the authorization basis.
- Prefer focused tests for the behavior under review. Do not launch the full suite without explicit authorization.
- Git operations are performed in the host checkout.

## Repository and path handling

The project is maintained in a separate private source repository. Do not assume its local path. Confirm the actual checkout path and current Git state in the machine/session where work will occur.

Do not copy private source URLs, local absolute paths, credentials, or detailed source-specific implementation findings into this public tracking workspace.

## Task workflow

Follow the canonical task template and lifecycle in the agent-tasks workspace. Keep tasks bounded and independently reviewable. A task in drafts or approved backlog is not permission to implement; implementation begins only after explicit dispatch.