# AccessPoint Migration and Lava-Tube Construction

**Purpose:** This is the consolidated workstream for completing the intended AccessPoint model migration and then completing the Luna lava-tube construction pipeline. The task specifications in this folder are the final consolidated planning artifacts; they are not waiting for another independent draft-review cycle.

## Architecture intent

- Natural openings in a lava tube are geological features represented by `CelestialBodies::Features::AccessPoint`.
- Engineered hardware and construction outputs—seals, airlocks, hangars, connector tunnels, supports, and similar assets—are structures associated with the relevant feature and construction context.
- `Structures::AccessPoint` is the legacy model to retire after all code consumers and development-only references have been reconciled.
- The migration is a development-stage code/architecture migration. There is no persisted production data to convert or backfill. Inspect and reconcile actual fixtures, factories, seeds, and gitignored development JSON/operational data only where they exist.
- Do not preserve or revive the legacy `conversion_status` enum as the new lifecycle. Use the feature's approved lifecycle for geological condition and the appropriate construction/structure state for engineered work.
- The natural lava-tube geology is the primary enclosure boundary. Seal actual openings, interfaces, defects, and demonstrated penetrations; do not design an artificial shell around the entire tube by default.
- Tube sealing is established intent, but it is not a prerequisite for initial crew arrival. Starter habitats remain independently life-supported while robotic construction proceeds under safe work-zone/access controls.

## Final consolidated task set

1. [AccessPoint and lava-tube lifecycle migration](2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md) — complete the intended migration from the legacy model to the feature/structure boundary; audit and migrate every code consumer; remove the legacy model/table and obsolete code when no consumers remain. No persisted-data conversion.
2. [Worldhouse construction pipeline](2026-06-20-HIGH-FEATURE-MEGA-STRUCTURE-CONSTRUCTION-PIPELINE.md) — build the reusable, capability-driven construction workflow after the AccessPoint migration.
3. [TaskExecutionEngineV2 structure-construction effect](2026-06-26-MEDIUM-FEATURE-IMPLEMENT-CONSTRUCT_STRUCTURE_EFFECT.md) — implement the bounded structure-construction effect using the authoritative structure creation path; coordinated with the pipeline task.
4. [Luna lava-tube construction and sealing plan](../worldhouse-expansion/05-luna-lava-tube-construction-and-sealing.md) — detailed Marius Hills physical construction, sealing, pressure validation, and staged enclosure plan.

## Execution order

1. Complete the AccessPoint migration first.
2. Complete the bounded structure-construction effect contract/implementation as needed by the verified pipeline.
3. Implement the reusable Worldhouse construction pipeline, reusing existing tasks and effects wherever possible.
4. Keep pressure validation and later atmospheric development distinct; the exact pressure and gas targets remain evidence-driven design decisions.

These task files are the final consolidated versions of the planning work. Do not send them through another independent review cycle. Dispatch and implementation still require Tracy's explicit selection/authorization. Until dispatch, do not alter application code, schema, migrations, tests, operational data, or Qwen sessions.

## Prerequisites

- Read `rules/GUARDRAILS.md`, `projects/galaxyGame/README.md`, and `projects/galaxyGame/SESSION_GUIDANCE.md`.
- Read the GalaxyGame application wiki index at `docs/wiki/README.md` and the active Worldhouse Engineering page.
- Use the actual `upgrade/rails-8.2` application checkout as the baseline; verify branch and HEAD before implementation. The branch name is historical and does not mean Rails 8.2 is installed.
- Inspect gitignored development operational data read-only when needed. Never stage or modify unrelated files under `data/`.
