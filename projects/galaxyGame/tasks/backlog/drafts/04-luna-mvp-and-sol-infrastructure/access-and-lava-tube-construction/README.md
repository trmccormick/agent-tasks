# AccessPoint and Lava-Tube Construction Architecture

**Purpose:** Keep related AccessPoint domain/lifecycle and lava-tube entrance construction architecture work together, separate from the Rails 8.1 enum compatibility repair.

## Scope

This workstream covers domain concepts, model ownership, lifecycle/state transitions, construction jobs/services, pressure boundaries, airlocks, operational data, and AI Manager integration. Architecture investigation is read-only until Tracy approves findings and separately authorizes follow-up work.

The focused Rails 8.1 AccessPoint enum compatibility task is a separate concern. It must not be folded into this workstream.

## Current contents

- [AccessPoint and lava-tube lifecycle architecture investigation](2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md) — read-only repository investigation to establish authoritative models, state lifecycle, construction/service ownership, pressure/airlock relationships, AI Manager reachability, operational-data consumers, owner decisions, and follow-up task boundaries.

## Prerequisites

- Read `rules/GUARDRAILS.md`, `projects/galaxyGame/README.md`, and `projects/galaxyGame/SESSION_GUIDANCE.md`.
- Read the GalaxyGame project wiki index at the application repository's `docs/wiki/README.md` and relevant linked pages.
- Use the current GalaxyGame development branch `upgrade/rails-8.2` as the authoritative application baseline. Its branch name is historical: the previously verified Rails/Active Record version is 8.1.4.1. Rails 7 work has stopped. Verify the actual checkout branch and HEAD before investigation; stop and report a mismatch rather than switching branches.
- Inspect gitignored operational data read-only from the application repository root where available. Never stage or modify anything under `data/`.

## Review and decision sequence

1. Perplexity — first independent, non-Git-aware technical/specification review.
2. Revise this same draft to address all mandatory Perplexity findings and record a finding-by-finding revision summary.
3. Gemini — second independent review of the revised draft, including the Perplexity findings/revision summary as supplemental history.
4. Tracy reviews the consolidated findings and decides whether to send the task for its final readiness/promotion pass.
5. A repository-aware reviewer selected by Tracy verifies the actual application checkout and completes the investigation after the task is authorized and dispatched.

The task remains in `tasks/backlog/drafts/` with `status: draft` throughout independent review and human final review. No reviewer moves or promotes it. Promotion requires the human's final-pass handoff to the designated checker. Implementation requires a separate human dispatch after promotion.

## Decision checkpoints and boundaries

- Do not dispatch implementation or treat this folder as an implementation phase until Tracy reviews the findings and decides the architecture.
- No GalaxyGame code, schema, migration, test, runtime, deployment, or wiki changes are authorized by the draft.
- Before committing to lava-tube settlement construction, engineered entrances, sealing, pressure boundaries, or airlocks, establish and approve the relevant AccessPoint lifecycle and follow-up task boundaries.
- Keep the wiki as durable design authority after Tracy approves decisions; tasks remain concise and actionable.
