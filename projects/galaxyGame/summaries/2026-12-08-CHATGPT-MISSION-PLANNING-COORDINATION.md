# Mission planning coordination — ChatGPT workstream

**Date:** 2026-12-08  
**Status:** Active planning note; no mission JSON, blueprint, operational-data, application code, or Rake changes authorized  
**Purpose:** Coordinate mission/task-library planning with Claude's active blueprint and operational-data work so agents do not repeat or conflict with one another.

## Workstream boundaries

- **Claude's active lane:** blueprint and operational-data updates, including the current Mk1 satellite/equipment work and related reference/code reconciliation. Treat Claude's summaries and handoffs as the record of that work. Do not repeat component-level audits or edit those files.
- **ChatGPT's lane:** mission planning, reusable task-profile design, cross-world adaptation, and identifying mission dependencies/gaps from existing mission examples and current wiki intent.
- **Shared coordination:** record findings and questions in this summaries directory or `NEEDS_REVIEW.md`. Do not make overlapping data changes. Mission task references that depend on Claude's in-progress identifiers remain provisional until his updates are complete.
- The uploaded JSON archive is a **read-only snapshot** and may be stale. It is not the authoritative current working copy.
- Active wiki pages are the intent source; current code establishes implemented behavior; mission examples are reusable reference material, not automatically approved specifications.

## Existing work to consume rather than duplicate

1. **Phase 03 HLT Prototype demonstrator** already has a mission-definition draft:
   `tasks/drafts/03-hlt-prototype-launch/2026-12-05-HIGH-ARCHITECTURE-HLT-PROTOTYPE-DEMONSTRATOR-MISSION-DEFINITION.md`
   and a substantial backend-readiness package. That work owns the bounded prototype mission map, satellite deployment, HLT Prototype landing, sample robot deployment, optional landing-pad groundwork, V2 task-engine traceability, and integrated Rake validation. Do not create a parallel HLT demonstrator definition or repeat Phase 02 hardware audits.
2. Claude's December 6–7 summaries cover the Mk1 satellite chassis/variants, solar array and battery, communications/thruster/tank renames, radiator, advanced computer, mining unit corrections, and satellite creation/deployment findings. Consume these as constraints and unresolved questions; do not treat every draft value or proposed correction as approved.
3. Phase 04 already has planning drafts for lunar ore mining, regolith production expansion, smelter/material recovery, lunar fuel production, lunar construction, transport/cislunar infrastructure, mission capability mapping, and Worldhouse expansion. Extend or cross-reference these rather than creating duplicate planning packages.
4. The 2026-08-08 post-Luna mission inventory records existing profiles/manifests/phases for Mars, Venus, Psyche, Ceres, cyclers, and other worlds. It is an inventory baseline, not a current approval of every historical sequence.

## Mission-planning direction

The goal is to build a **library of reusable, world-adaptable mission operations and task profiles**, using real locations and prior mission examples to discover which capabilities are common and which need world-specific configuration.

- Reuse and compare existing examples before proposing new task operations: Luna base establishment, NPC base deployment, Mars settlement, Ceres settlement, Psyche mining hubs, Ariel settlement, Miranda mining, Ganymede cryovolcanic research, and Europa subsurface exploration.
- Preserve each example's useful distinctions. Do not assume a Luna-style regolith chain, atmosphere, gravity, ice access, or settlement structure exists on another body.
- Treat mission profiles as scenario-specific selection/configuration of reusable operations. Keep world assumptions in profile/site/resource configuration or explicit adapters, not hidden in generic task definitions.
- Keep mission task files thin. Put durable design intent in the wiki and link to it from tasks.
- Avoid imposing one universal sequential buildout. Mission capabilities can be developed in parallel where dependencies allow; phase organization should express real dependencies, not artificial global order.

## Current planning candidates

### A. Phobos and Deimos capability assessment

Use the existing Mars/Phobos/Deimos and asteroid/mining examples to determine which reusable task operations apply to each moon. Explicitly avoid assuming lunar regolith or a lunar-style lava-tube/Worldhouse model. The first planning pass should classify:
- site characterization and resource/composition survey;
- regolith/loose-material handling versus excavation or rock-processing needs;
- volatile/ice access and storage, if supported by actual composition evidence;
- anchoring, mobility, low-gravity material handling, and equipment deployment implications;
- orbital logistics, transfer, and support from Mars infrastructure;
- what can be shared between Phobos and Deimos and what needs separate site configuration.

This is an assessment and task-library planning exercise, not a commitment to build a permanent settlement on either moon.

### B. Cross-world mining and resource-outpost task profiles

Compare the existing Psyche, Ceres, Miranda, Ganymede, Europa, Ariel, and lunar examples to identify common operations (survey, prospect, establish foothold, extract, process, store, maintain, expand, and logistics) and resource-specific branches. Preserve distinctions between metallic/rocky feedstock, water ice, cryovolcanic material, and atmospheric/volatile mixtures. Do not invent yields, compositions, or hardware requirements where the examples and current world data do not support them.

### C. Luna-to-cislunar progression

Continue using the established Luna sequence and existing Phase 04 drafts. The inhabited Luna base precedes PSR ice mining; local H2 supports Luna-built hydrolox transport and mass-driver logistics to L1. L1 Depot precedes the identical LEO depot, followed by L1 shipyards. Keep the HLT Mk2 Venus and Mk3 Titan harvesting programs outside the Phase 03 prototype; their mixed volatile cargo and downstream gas-separation/tank-farm implications belong in later infrastructure/resource profiles.

## Coordination rules for other agents

- Before creating a task, search this summaries directory, current drafts, and `NEEDS_REVIEW.md` for prior design/review work.
- If a finding concerns Claude's active data changes, add a concise note with file/ID references and the question for Claude; do not independently edit the data.
- If mission planning discovers a genuine missing blueprint/operational-data capability, record it as a dependency for Claude to confirm after his current updates. Do not duplicate his audit or assume the snapshot is current.
- Separate owner-confirmed intent, existing file evidence, code-verified behavior, and planning inference.
- No bulk cleanup, mass renaming, schema normalization, or broad mission migration.
- New task drafts should be created only when they represent a distinct actionable planning/implementation unit and do not duplicate existing drafts. Keep them thin and link to the wiki.
- When Claude's data updates are complete, reconcile mission references against his handoff/current working files before promoting or dispatching affected tasks.

## Immediate next planning output

Start with a cross-world capability matrix for Phobos/Deimos and selected existing mission examples. Map each candidate operation to:
1. reusable task-library operation, if one already exists;
2. mission/profile-specific configuration;
3. evidence in an existing mission example or wiki;
4. unresolved world/resource assumptions;
5. blueprint/operational-data dependency to verify with Claude later.

Do not create or tune final mission JSON references until the active data work and relevant task-engine contracts are reconciled.

## Additional discussion — Demonstrator power package and modular solar assembly

**Status:** Working design discussion only. Proposed manifest allocation; not a finalized mission design. No local mission JSON, blueprint, operational-data, or code files have been changed.

### Modular solar assembly — original intent

The solar assembly was originally conceived as reusable, modular supplemental-power hardware for **any compatible spacecraft**, not exclusively HLT craft. The craft needs a suitable rig port and a structural mounting arrangement capable of supporting the panel assembly. The exact naming (the current term “solar rig” may be inaccurate), mounting structure, port compatibility, and whether craft-specific adapters are needed remain under discussion with Claude.

Intended operating patterns:

- **Earth launch:** Do not launch with the solar assembly attached to the external rig port; launch stresses could damage it. Carry it protected in the payload bay.
- **Space-only mission:** After Earth launch, install it on a compatible craft's external rig port and use it for supplemental solar power, including on longer-distance missions such as Mars transfers.
- **Landing mission:** Carry it protected in the payload bay during launch and landing. After landing, robots can remove it from the bay and attach it to the craft's external rig port if the mission needs it.
- **In-space servicing/configuration:** It can be installed or removed in space as mission needs change.

The solar assembly is craft-mounted hardware operated through the craft's rig interface. It does **not** connect to the surface umbilical hub. Its mounting structure and interface must be designed to support the panels during operation. Retain the generic/modular compatibility intent unless the design review identifies a reason to narrow it.

### Proposed Demonstrator power arrangement

The current proposal is to allocate the following to the HLT Prototype Demonstrator:

- **One RTG** for baseline power, including during lunar night.
- **One umbilical hub** as the surface power distribution/connection point, supporting multiple connections between the HLT and deployed equipment, including the robot charging port and RTG power system.
- **One solar assembly** as supplemental daytime generation, installed on the HLT's external rig port after landing by the robots.

The intended functional separation is important: the RTG supplies baseline power; the solar assembly adds power when sunlight is available; the umbilical hub distributes/connects power to surface equipment. The HLT can operate the solar assembly directly through its rig interface. The solar assembly is not a hub-connected surface power unit.

Actual RTG capacity, equipment loads, overnight operating requirements, and the need for any additional storage or power-management equipment have not been established. Do not assume the proposed package is sufficient until those requirements are checked.

### Relationship to Precursor 1

Precursor 1's original power intent was:

- RTGs and an umbilical hub establish baseline/continuous power for the initial surface system.
- The solar farm/solar expansion equipment provides additional daytime generation so more equipment can operate.

The Demonstrator proposal may mean moving one RTG, one hub, and one solar assembly from the Precursor 1 proposal, or it may mean providing additional/independent equipment and redundancy. **That allocation has not been decided.** Do not subtract equipment from Precursor 1 or treat the Demonstrator package as a confirmed transfer. Review both missions' power needs and deployment sequence before reconciling quantities.

### Coordination instructions

- Treat all of the above as discussion-level intent and candidate allocation, not approved manifest changes.
- Do not edit mission manifests or blueprints as a result of this note alone.
- Preserve the generic solar-assembly concept and the launch/installation constraints when discussing the design with Claude.
- Resolve terminology, structural mounting, rig-port compatibility, electrical/control interface, and power capacity with Claude.
- Reconcile Demonstrator and Precursor 1 power packages only after their equipment loads and deployment requirements are understood.

