# AccessPoint and Lava-Tube Construction Architecture

**Purpose:** keep related AccessPoint domain/lifecycle and lava-tube entrance construction architecture work together, separate from the Rails 8.1 enum compatibility repair.

## Current contents

- [AccessPoint and lava-tube lifecycle architecture investigation](2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md) — read-only repository investigation to establish the authoritative models, state lifecycle, construction/service ownership, AI Manager reachability, operational-data consumers, open owner decisions, and follow-up task boundaries.

## Sequence and status

1. The focused Rails 8.1 AccessPoint enum compatibility investigation remains the next selected task in `../../rails-8.1-compatibility/`.
2. This broader architecture investigation is held as a draft for later Git-aware review with Claude when available.
3. Do not dispatch implementation or treat this folder as an implementation phase until Tracy reviews the findings and decides the architecture.
4. Before committing to lava-tube settlement construction, engineered entrances, sealing, pressure boundaries, or airlocks, establish and approve the relevant AccessPoint lifecycle and follow-up task boundaries.

## Boundaries

- The Rails task handles the Rails 8.1 enum-loading compatibility issue only.
- This workstream handles domain concepts, model ownership, lifecycle/state transitions, construction jobs/services, operational data, and AI Manager integration.
- No GalaxyGame changes, tests, runtime experiments, migrations, or documentation edits are authorized by the draft.
- Keep the wiki as durable design authority after Tracy approves decisions; tasks remain concise and actionable.
