# Galaxy Game handoff (review and planning agent) — 2026-12-12

Paste this at the start of a fresh session. Attach the templates and any current JSON you want reviewed (they are not on GitHub).

## Who and how
- Tracy McCormick, a developer, not an engineer. Plain language, simple real-world examples, don't over-complicate. One question at a time.
- I (Claude) am the review and planning agent. I never write to the repos; Tracy commits and pushes. I verify by pulling clones at /home/claude/trmccormick/agent-tasks and /home/claude/trmccormick/galaxygame (Tracy's local agent-tasks: /Users/tracymccormick/Documents/git/agent-tasks).
- Qwen implements (prompts use full absolute paths, only after discussion). Grok and ChatGPT also work on the project; ChatGPT audits tasks and leaves questions in NEEDS_REVIEW.md.
- Label facts VERIFIED / REPORTED / CALCULATED / ASSUMPTION / PROPOSED. Real-world values first. All electrical power becomes heat.
- Scope: JSON data and templates only. Code findings go to NEEDS_REVIEW.md or a draft task. NEEDS_REVIEW entries need a `###` heading and a `**Status**` line. The game is not live; nothing can break.
- Every JSON value carries its source (a `real_basis` block).
- No network for package installs. Run Python on untrusted JSON with `-I`.

## Decisions settled
- HLT Prototype keeps the Mk1-class body (50 t payload, 1,000 m3 cargo, 6 engines). 3 landing legs (Mk1 should have 4); one `retractable_landing_leg` unit = one leg. All HLTs get an umbilical port.
- Prototype needs its own primary solar (4 deployable wings, ~35 kW each, PROPOSED). Cargo frame + 4 compact panels (~3 kW each) are additional. RTG is surface cargo on the hub, ~0.1 kW night keep-alive only.
- Charging port is generic: one port per module; hub hosts 2 module ports; 4 machines rotate on 2 ports.
- Batteries are generic separate units with life/damage metadata (cycles used, condition). Robots use the standard design (battery as a unit); code gap is in a draft task.
- Comms devices are modules; only a very large transmitter is a unit.
- SMR-500 moves on legs; mission: enter lava tube, map interior, report back, help pick base-camp site. RH-100 later levels the site.
- Game loop is day-stepped; measure output as trips per 24 h and area surveyed.
- Unit/module/rig terms are under review; `cargo_bay` is a unit. `items/components` are inert and feed blueprint recipes.

## State of my drafts (all JSON-validated; Tracy says saved on her side)
Prototype bp + data, manifest v2.6, hub bp, craft_solar_wing_mk1 bp+data, battery_pack_m/l_mk1 bp+data, RH-100 data v1.4 + bp v1.3, CAR-300 data v1.3, SMR-500 data v1.2, communication_module_mk1 bp, generic satellite bp + GCC comms satellite data, charging_port_mk1 bp+data, retractable_landing_leg bp+data, landing_radar, cargo_bay.
Pushed: battery-unit task draft, ID-renames code task, my NEEDS_REVIEW entry (line 988).

## Just finished
Answered ChatGPT's NEEDS_REVIEW question (line 1027) read-only. Two files were sent to Tracy: the NEEDS_REVIEW update text and draft task `2026-12-12-MEDIUM-DEMONSTRATOR-DEPLOY-PATH-AND-ROBOT-DISPATCH.md`. Not yet confirmed appended/pushed. Key findings: demonstrator Rake builds engine before settlement, calls V1-only `execute_next_task`, swallows the error and prints success; five deploy paths (incl. `HeavyLander.deploy_units`); V2 deploy ignores unit operational data; metadata key mismatch (`hardware_type` vs `unit_type`) and transfer drops metadata; STI disabled so robot behavior never runs in the loop.

## Open owner decisions
(a) canonical deploy path (I recommend fixed V2 `deploy_unit_from_effect`); (b) real STI column vs `becomes(Units::Robot)`; (c) is EscalationService direct robot creation an approved exception.

## Next data work
1. RH-100: move `mobility_type` to top level (code requires it); drop non-template `design_notes`.
2. Comms relay design (`comms_relay_mk1`, module-class radio).
3. SMR-500: survey rate from real mapping speeds (DARPA SubT), blueprint review.
4. Mk1 hull (1 umbilical port, 4 legs, external ports >= 4, move leg id out of compatible_modules); check Mk2/Mk3 umbilical.
5. Prototype tank resizing (tanks ~50/55 m3 vs ~1,200 t propellant); confirm 163 t empty mass contents; 130 kW basis.
6. CAR-300 id mismatch (`car_300_lunar_deployment_robot_mk1`) and template-version claim; `surface_prep_unit_mk1` files unseen; RH-200..400 unreviewed.
7. `battery_cells` mass anomaly (0.5 kg for 9.25 Wh); `satellite_battery_mk1` wear fields; hub `port_type` empty and two hub data files.
8. Cleanup (Tracy side, move to old-json-data, grep json-data for old ids first): robot_charging_port*, charging_ports_module, deprecated RTG files, old communication_module duplicate, plural leg files, solar_expansion_rig. Keep solar_panel_mk1.
9. Still unanswered by Tracy: wing count/size (4 x ~35 kW), battery size (150 kWh), review of radar/cargo bay.
