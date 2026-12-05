---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-04
---

# HLT Prototype hardware and operational-data review

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** Suggested first-pass research agent: Qwen. Tracy must review and approve before dispatch. Research and recommendations only; no implementation is authorized.

## Objective

**Design authority:** [HLT Prototype Demonstration](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/hlt_prototype_demonstration.md) · [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) · [Material Data and Reference Pricing](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md)


Review and reconcile the existing materials, blueprints, variants, operational data, and runtime capabilities required by the HLT Prototype demonstration hardware. Define what data already supports the prototype, what needs tuning, and what is genuinely missing.

## Scope

1. Read current project guidance and the relevant HLT, craft, equipment, inventory, and mission wiki pages.
2. Inspect the current HLT Prototype-related Rake task and mission intent. Treat it as the desired demonstration outcome, not as an authoritative hardware specification.
3. Identify the existing prototype vehicle/chassis, demonstration payload, sample robotic hardware, support equipment, and relevant deployment/landing equipment. Verify names and capabilities from actual source files and code.
4. Review the applicable blueprints, variants, materials, operational data, and recommended NPC/player starting fits. Reuse and tune existing assets wherever practical; identify genuinely missing assets separately.
5. Trace the prototype's required equipment and capabilities through the existing material/build conventions and verified findings available from the focused equipment-data reviews. Do not block this prototype-specific review on a broad audit if the needed conventions are already established by the current templates, source records, or earlier verified findings.
6. Identify the data and runtime requirements needed for the HLT Prototype mission profile, including vehicle and payload configuration, deployment/landing, robot operation, and any confirmed support requirements.
7. Separate verified implementation, existing data definitions, owner-confirmed design intent, proposed tuning, and unresolved questions.
8. Produce a bounded list of follow-up data and code changes. Do not implement them.

## Boundaries

- This is the experimental HLT Prototype demonstration, not the operational HLT Mk1 or the full Luna precursor fleet.
- HLT Mk1 is for the later Luna buildup; Venus harvesting belongs to HLT Mk2 and Titan harvesting to HLT Mk3. Do not pull those later programs into this prototype.
- Do not invent a new spacecraft/equipment architecture or perform a complete real-world engineering design. The game-concept hardware has already been designed; inspect and tune existing blueprints and variants.
- A recommended fit is a configuration recipe only. Components must still be acquired or manufactured, transported, and installed through existing game systems.
- Do not duplicate the integrated mission-profile Rake-test design owned by the HLT Prototype Launch workstream. Identify the prototype data/capability inputs that the mission test needs.
- Do not edit code, JSON, blueprints, wiki pages, or other task files.

## Deliverable

Create a concise report in `projects/galaxyGame/summaries/` containing:
- the verified prototype hardware and equipment inventory;
- existing versus missing materials, blueprints, variants, operational data, and capabilities;
- recommended tuning or data corrections, with evidence and rationale;
- runtime gaps that require code work;
- dependencies and a bounded, prioritized list of follow-up tasks;
- open questions requiring owner decisions.

## Acceptance criteria

- [ ] Prototype scope is distinguished from operational HLT Mk1 and later Mk2/Mk3 programs.
- [ ] Existing assets are inspected before proposing new ones.
- [ ] Data definitions are not mistaken for implemented runtime capabilities.
- [ ] Required components and fits are not treated as free equipment.
- [ ] Findings trace to actual source paths and code.
- [ ] No code, JSON, blueprint, wiki, or other task-file changes are made.

## Dependencies

**Blocked by:** None for initial source inventory. Final recommendations must use verified template/material/build conventions; record any unresolved common convention as an explicit question rather than assuming a broad audit must finish first.  
**Coordinates with:** HLT Prototype Launch workstream, which owns the integrated mission-profile test and mission-level validation.

## Progress / Resume

- **Done so far:** Scope drafted from the current HLT Prototype demonstration intent.
- **Next step:** Human review; after approval, review prototype-specific data and runtime capabilities.
- **Status:** Draft; not approved for dispatch.
