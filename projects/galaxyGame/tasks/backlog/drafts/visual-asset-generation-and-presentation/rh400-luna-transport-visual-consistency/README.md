# RH-400 / Luna Transport Visual Asset Work — ChatGPT Working Notes

## Purpose and ownership

This README is a durable working note for **ChatGPT** to use when the owner and ChatGPT return to this visual-asset work. It is not an agent-dispatch instruction, implementation task, or request for another agent to take ownership.

This is **low-priority, occasional work**. As of 2026-12-29 it is explicitly deferred behind the current owner-selected Rake execution and JSON/data-contract work. It is paused by default, is not a prerequisite for either, and must not displace work needed to reach a running, observable simulation.

Gemini may optionally be used to compare prompts or image-generation results. Gemini does not have Git access, so ChatGPT and the owner must provide the complete materials needed for each experiment directly. Do not assume Gemini can inspect repository files, wiki pages, prior chats, or Git history.

## How ChatGPT should resume this work

When the owner brings this work back:

1. Re-read the current GalaxyGame Visual Bible and Catalog/Blueprint visual-assets wiki page before generating or recommending changes.
2. Review this folder's draft test task and the preserved Gemini experiments/prompts referenced by the Visual Bible.
3. Establish which exact blueprint JSON and approved catalog image are authoritative for the craft being tested. Do not assume files or images from an earlier session are still current or available.
4. Use the existing owner workflow and prompt as the starting point. Do not invent a competing prompt framework or make the development-time PromptCompiler a prerequisite.
5. Work in small, controlled steps. Preserve the inputs, prompt, output filename, and observed result for each experiment.
6. Distinguish confirmed findings from one-off results and hypotheses. Suggest changes to the Visual Bible only when the evidence supports them.
7. Ask before overwriting approved references, promoting experimental images to production assets, changing blueprint/operational data, or broadening the scope.

## Established visual rules to preserve

- The four core deliverables are a five-view catalog sheet, engineering blueprint, inventory icon, and game sprite.
- The five-view catalog is one coordinated sheet: two large views across the top and three supporting views along the bottom.
- The engineering blueprint is a technical line drawing, not a shaded 3D render. The RH-400 reference's side, top, front, and rear orthographic layout, fine monochrome linework, drafting grid, and reserved dimension/specification areas are the quality target.
- The inventory icon and game sprite are separate standalone images, not panels in a contact sheet. Avoid frames, borders, badges, and UI containers.
- White is the default background unless an asset-specific decision says otherwise.
- Do not bake changeable dimensions, numerical values, units, dimension arrows, leaders, callouts, labels, specifications, filenames, or UI panels into generated image pixels. Compose blueprint annotations and Catalog values separately from authoritative blueprint/operational JSON, with each displayed value bound to its exact source field and units. The RH-400 reference's embedded numbers are layout examples, not data sources.
- Physical craft identifiers, designations, and approved safety markings are legitimate object markings when supported by the blueprint or approved references.
- Use only approved corporate/manufacturer logo assets and the correct version for the craft's design era. Never invent, approximate, redraw, substitute, or automatically modernize a logo.
- Exploded views and feature close-ups are optional. Animation frames and damage states remain future work until their game use is defined.

## Component fidelity: known failure to remember

A generated RH-400 track close-up previously drifted from the track assembly shown in the approved five-view catalog. It changed the link/block pattern, wheel arrangement and scale, end-wheel/hub treatment, and side protection. It looked plausible as tracked hardware but was not a faithful representation of the RH-400.

For future component images, the approved parent catalog is the visible-identity and placement anchor; the blueprint defines supported engineering facts; approved component references resolve details the catalog cannot show. A close-up must magnify or show another angle of the same component, not redesign it. Do not invent hidden construction. If the sources do not establish a detail, leave it unresolved or ask for another reference. Reject contradictions with the parent catalog or blueprint.

## Optional Gemini comparison

If the owner chooses to involve Gemini, prepare a self-contained packet for that specific experiment. Include, as applicable:

- The exact prompt and relevant Visual Bible excerpts.
- The exact blueprint JSON (not just a repository link).
- The approved parent catalog image.
- Any approved component or logo references needed for the target.
- A clear statement of the one variable being tested and what must remain fixed.

Keep comparisons narrow and change one factor at a time. Gemini's response is experimental evidence, not project authority. ChatGPT and the owner evaluate the result against the blueprint, approved images, and current wiki rules.

## Current priority and JSON data ownership — 2026-12-29

The immediate development priorities are the current Rake execution work and JSON/data-contract work. This visual work remains deferred until the owner selects it; do not start image-generation runs or agent assignments in parallel.

When resumed, the immediate consumer focus is Surface asset representation, with Catalog/Blueprint views also requiring the coordinated RH-400 visual standard. The generated image is only the visual layer. Values shown in Catalog/Blueprint presentations must be read from authoritative JSON and composed separately, so changes to dimensions or specifications do not require regenerating the artwork. For the engineering blueprint, the image-generation target is the clean technical drawing; dimensions, dimension graphics, labels, units, and specification blocks belong to the data-driven presentation layer.

## Scope and priority guardrails

- This work is not dispatched to Claude or Grok.
- Do not create or assign agent tasks automatically.
- Do not edit application code, runtime asset delivery, UI code, manifests, blueprint JSON, or operational data as part of these visual experiments.
- Do not treat this work as a blocker or dependency for the deployment sequence.
- Do not expand into a complete asset library or optional feature-image collection without an explicit owner decision.
- Keep the related test task in `drafts`; do not promote it simply because work resumes for a short experiment.

## Related material

- [Controlled RH-400 and Luna Transport Visual-Consistency Tests](../2026-12-11-LOW-RESEARCH-RH400-LUNA-TRANSPORT-VISUAL-CONSISTENCY-TESTS.md)
- [GalaxyGame Visual Bible & Blueprint-Driven Image Production](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/visual_asset_generation_and_image_bible.md)
- [Catalog, Blueprint & Visual Asset Architecture](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/06_catalog_blueprint_and_visual_assets.md)

**Default state: low priority, paused, occasional owner-and-ChatGPT work; Gemini optional; no dispatch.**


### Gemini extraction experiments using original RH-400 source files

Initial experiments reviewed on 2026-12-11 look promising. Gemini produced examples derived from the original RH-400 source material:

- An isolated vehicle render on a transparent background.
- Operational variants with dust/regolith interaction.
- An exploded assembly view separating major vehicle assemblies.
- A standalone track/drive assembly image.

Treat these as promising experimental outputs, not approved assets or proof of repeatability. The important next step is to identify and preserve the exact original files supplied to Gemini and write a separate prompt for each intended output.

For each requested image:

- Supply the relevant original source image(s), the exact RH-400 blueprint JSON, and relevant Visual Bible excerpts directly. Gemini has no Git access.
- Use the approved five-view catalog as the current visual-identity anchor and the comprehensive concept sheet (docs/wiki/images/rh400_comprehensive_visual_asset_reference.png) for broader package context. Include any original component/source image that resolves detail better than those overview references.
- State exactly what image Gemini should create, which source establishes the component's identity, the required view/framing/background, what must not change, and the canonical output filename.
- Request one standalone image at a time. Keep isolated components, exploded assemblies, and operational dust/regolith variants as distinct asset types.
- Do not allow redesign or guessed hidden construction. Check geometry, proportions, counts, spacing, tread/link pattern, wheel/hub arrangement, mounting/interfaces, materials, and finish where visible or blueprint-supported.
- Compare the output to its source and blueprint. Record what matches, what drifted, what was omitted, and what cannot be verified.
- Record Gemini's actual download filename separately from the canonical destination filename. Under an object folder such as catalog/rh400/, use descriptive names such as track_assembly_detail.png, exploded_assembly.png, and operational_dust_variant.png; do not repeat the object ID in each filename.

Start with the track assembly because it has already exposed fidelity problems in an earlier close-up. Then consider the bucket/blade, lift arms/hydraulics, and major body/drive assemblies where the source material supports them. Do not turn this into a broad asset-generation batch without owner approval.

The question is whether carefully scoped prompts plus the right original source files let Gemini derive useful, faithful assets from the established RH-400 design. These examples are preliminary evidence only; owner review and blueprint validation are still required.
