# RH-400 / Luna Transport Visual Asset Work — ChatGPT Working Notes

## Purpose and ownership

This README is a durable working note for **ChatGPT** to use when the owner and ChatGPT return to this visual-asset work. It is not an agent-dispatch instruction, implementation task, or request for another agent to take ownership.

This is **low-priority, occasional work**. The owner and ChatGPT may return to it from time to time when there is room in the broader GalaxyGame development sequence. It is paused by default and must not displace work needed to reach a running, observable simulation.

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
- The engineering blueprint is a technical line drawing, not a shaded 3D render.
- The inventory icon and game sprite are separate standalone images, not panels in a contact sheet. Avoid frames, borders, badges, and UI containers.
- White is the default background unless an asset-specific decision says otherwise.
- Do not bake presentation titles, view labels, captions, specifications, filenames, or UI panels into standalone game assets.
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


### Additional experiment — component extraction from the existing RH-400 catalog (Gemini)

The approved RH-400 five-view catalog and comprehensive concept sheet already exist; do not regenerate either for this test. The experiment is to prepare a separate, carefully scoped Gemini prompt for each individual component image, using both existing references.

- Provide Gemini with the existing approved five-view catalog image and the comprehensive concept sheet (`docs/wiki/images/rh400_comprehensive_visual_asset_reference.png`), plus the exact RH-400 blueprint JSON and relevant Visual Bible excerpts directly. Gemini has no Git access.
- Treat the five-view catalog as the primary anchor for the current approved craft appearance and component placement. Use the concept sheet for broader visual context and the asset family it illustrates.
- Start with the RH-400 track assembly as the known fidelity test. Define each requested component image, view/framing, and canonical filename separately.
- Each prompt must require fidelity to the source component's visible geometry, proportions, counts, spacing, tread/link pattern, wheel/hub arrangement, attachment points, materials, and finish where visible or blueprint-supported. Do not redesign it or invent hidden construction.
- Generate each component as a separate image, not a contact sheet. Compare it against the same component in the parent catalog, concept sheet, and blueprint; record faithful details, drift, omissions, and unresolved information.
- Keep this separate from direct component generation by ChatGPT. The question is whether prompt-guided Gemini extraction from the existing approved catalog can produce faithful individual component images.

This is an experiment in source-image interpretation and prompt quality, not a claim that a rendered catalog reveals a complete engineering disassembly. Gemini's outputs remain experimental until owner-approved.
