# Mission and Capability Map

This planning workstream reconciles the existing Luna precursor and first-human-mission sequence against the current wiki, application code, mission JSON, and existing Rake validation. It is the backbone for deriving later implementation phases; it is not itself a dispatch queue or a fixed implementation branch.

## Required review

- Review the documented precursor missions and first-human-mission plan step by step.
- Extract still-useful requirements, decisions, code discoveries, and verification evidence from old tasks and handoffs.
- Identify obsolete assumptions, duplicate tasks, already-completed implementation, and unresolved design questions.
- For each mission/capability, map equipment delivered, local construction/manufacturing, resource inputs, mission setup, prerequisites, parallel work, and expected outcome.
- Map each software gap to the relevant code domain and JSON data area.
- Inventory existing Rake tasks and tests; reuse/extend suitable coverage rather than inventing duplicate entry points.
- Keep the first crew's arrival and start of PSR ice mining as the milestone boundary. Robotic lava-tube work continues alongside later operations.

## Phase / branch rule

When an implementation feature is sufficiently understood, define one phase for that feature and one feature branch for that phase. Related bounded tasks remain on that branch. This map may identify several concurrent feature phases; it must not force all mission work into one branch or one sequential chain.

## Planning sources

Start with:
- GalaxyGame wiki: docs/wiki/technical/lunar_isru_and_remote_gas_operations.md
- docs/wiki/technical/precursor_mission_deployment.md
- docs/wiki/infrastructure/pre_player_era_logistics_pipeline.md
- docs/wiki/logistics/skimmer_and_mixed_volatiles.md
- docs/wiki/NEEDS_REVIEW.md
- Existing mission profiles/manifests and missions_v2/tasks
- Existing Rake scripts listed in the task linked from this folder

Legacy task material is evidence to evaluate, not current authority. Do not copy its old Titan/Venus-first ordering into the current plan.