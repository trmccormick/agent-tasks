# Regolith Construction System — Draft Workstream

This folder recovers the original tank-shell printing intent, historical implementation tasks, and the broader construction direction now under discussion.

## Purpose

The first shell-printing implementation was intentionally narrow: print a protective regolith shell around deployed inflatable tanks. The capability was expected to expand later. This workstream determines what was planned, what exists, and what the smallest useful next step should be before proposing general-purpose construction.

## Current status

- **Owner intent migration:** already present in the GalaxyGame wiki.
- **Historical task recovery:** consolidated into the wiki and one recovery synthesis; six fragmented June/August task and summary files in agent-tasks, plus two April implementation tasks and three cancelled May planning tasks in GalaxyGame, retired from the working trees after their useful content was migrated.
- **Implementation audit:** one draft review task; not dispatched.
- **Code/data changes:** none authorized or made.
- **Implementation tasks:** none created. Do not derive them until the review identifies the actual gaps.

## Canonical references

- Wiki: [Regolith Construction and Printed Enclosures](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/regolith_construction_and_printed_enclosures.md)
- Preliminary history/code findings: [2026-12-11 recovery synthesis](../../../summaries/2026-12-11-PRELIMINARY-REGOLITH-CONSTRUCTION-SYSTEM-RECOVERY.md)
- Read-only review: [Intent recovery and readiness review](2026-12-11-HIGH-ARCHITECTURE-REGOLITH-CONSTRUCTION-SYSTEM-RECOVERY-AND-READINESS-REVIEW.md)

## Workflow

1. Use the synthesis to avoid repeating the initial historical search.
2. Complete the end-to-end read-only review of tank-shell construction and its job lifecycle.
3. Reconcile the canonical mechanics spec with current code, tests, and runtime entry points.
4. Decide what is truly reusable and what remains tank-specific.
5. Only after owner review, derive the smallest implementation tasks that support the deployment sequence.

Do not keep superseded task copies merely for history; Git history retains prior revisions. Keep this folder thin: wiki for durable intent, one synthesis for recovered evidence, and one review task for the remaining investigation. Do not split findings into additional tasks unless the review establishes a genuinely separate next action. This folder is not a dispatch queue.
