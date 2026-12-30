---
status: draft
priority: LOW
type: research
system_domain: visual-assets
mvp_alignment: future
---

# Controlled RH-400 and Luna Transport Visual-Consistency Tests

## Status and scheduling

**Draft only — paused, not dispatched.**

**Priority update — 2026-12-29:** This work remains deferred behind the current Rake execution and JSON/data-contract work. It is not a prerequisite or blocker for either. Resume only when the owner selects this low-priority asset-validation work.

This is low-priority future work for the owner and ChatGPT to work through together. It is not a Claude or Grok assignment and must not be routed to either agent. It is independent of the current deployment sequence and must not block StarSim, JSON, HLT Prototype, mission, or runtime work.

Gemini may be used optionally as an image-generation/prompt-comparison participant. Gemini has no Git access, so it must be given the complete relevant materials directly for each review or generation exercise. Do not ask Gemini to inspect the repository, wiki links, or Git history as though it can access them. The owner and ChatGPT remain responsible for gathering and supplying the exact materials, interpreting Gemini's output, and updating project documentation.

## Context

The owner and ChatGPT have been developing the GalaxyGame Visual Bible, reusable generation prompt, and asset presentation rules over multiple sessions. Earlier work included prompt experiments and comparisons using Gemini. The RH-400 comprehensive package was retained in the wiki as a reference example. The work paused while higher-priority simulation, mission, blueprint, and operational-data work proceeded.

On 2026-12-11, the owner revisited image generation using two established craft examples:

- **RH-400 Regolith Harvester** — used to test the five-view catalog sheet, engineering blueprint, inventory icon, game sprite, and optional component/feature imagery.
- **Luna Transport** — used to compare the catalog presentation and component/feature treatment against a second craft with a different form and role.

The exercises confirmed useful presentation rules and exposed a repeatability problem: independently generated feature close-ups can look plausible while depicting different hardware from the approved parent catalog. A later Gemini experiment using original RH-400 source files produced promising isolated-vehicle, operational-variant, exploded-assembly, and track-assembly examples; these remain preliminary pending validation.

The GalaxyGame wiki is the authority for the production rules. Read these pages before testing:

- [Visual Bible & Blueprint-Driven Image Production](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/visual_asset_generation_and_image_bible.md)
- [Catalog, Blueprint & Visual Asset Architecture](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/06_catalog_blueprint_and_visual_assets.md)

Also review the preserved RH-400 references and Gemini prompt experiments linked from the Visual Bible. Do not replace the existing prompt-development work with a new competing prompt system.

## What the experiments established

### 1. Core asset package and presentation

The default core package is four deliverables:

1. Five-view catalog sheet — one coordinated sheet with two large three-quarter views across the top and three supporting views along the bottom.
2. Engineering blueprint — a technical line drawing, not a shaded 3D render.
3. Inventory icon — a standalone image, intended for the 64×64 inventory use.
4. Game sprite — a standalone image for its intended Surface, Settlement, or Space context.

The catalog sheet is the only core deliverable that intentionally contains multiple views in one image. The other deliverables are separate images that can be saved independently.

White is the default background. Do not add frames, borders, UI containers, decorative title panels, or switch to a black/scenic/transparent background without an explicit asset-specific decision. Do not bake filenames, download names, presentation titles, view labels, captions, or specifications into the image. The saved/downloaded filename must be unambiguous and map to the canonical asset filename.

Exploded views and feature close-ups are optional extras, not required in every generation batch. Animation frames and damage/condition states remain future work until their game-view use and requirements are defined.

### 2. Object markings are not the same as presentation text

The tests exposed the need to distinguish UI/presentation text from identity that physically belongs to the designed object.

- Preserve blueprint/data-supported craft identifiers and designations in their intended physical locations. For example, the RH-400 catalog design includes its RH-400 / REGOLITH HARVESTER side identification.
- Preserve approved physical safety markings and other design-defined markings.
- Corporate and manufacturer logos are allowed when they are sourced from approved project logo assets or approved object-specific references. Do not invent, approximate, redraw, or substitute logos during generation.
- Corporate identity is versioned. Use the approved logo version appropriate to the craft's design/manufacturing era. Older craft may legitimately retain an approved legacy logo; a newer corporate identity must not automatically replace older markings.
- A complete branded promotional/encyclopedia composition is a separate presentation asset. It may use approved logos and data-driven content, but it is not the default standalone game-asset treatment.

The AstroLift logo examples reviewed on 2026-12-11 illustrated both a current approved identity and an alternate older identity. They are examples of versioned corporate assets, not permission to invent additional logo variants.

### 3. Component/feature consistency failure

A RH-400 track feature close-up generated during the exercises did not match the track assembly in the approved RH-400 five-view catalog sheet. The close-up introduced a different-looking track-link/block pattern, wheel arrangement and scale, end-wheel/hub treatment, and side protection. It resembled a plausible tracked-vehicle assembly, but it was not demonstrably the RH-400's actual track design.

The same risk applies when generating other features for either craft: if a component is generated independently from a text description, it may drift from the approved catalog and become a similar-but-different part.

**Adjustment recorded in the Visual Bible:** treat feature images as magnifications or alternate-angle views of components on the approved parent object, not independent redesigns. Use the blueprint for supported engineering facts, the approved catalog as the visible-identity and placement anchor, and approved component references for details not resolved by the catalog. Do not guess hidden construction. Reject a close-up that contradicts the parent catalog or blueprint.

## Objective

Run a small, controlled follow-up test using RH-400 and Luna Transport to determine whether the existing Visual Bible and reusable owner prompt can consistently reproduce each craft's identity across the core asset package and optional component details.

This is a prompt/reference validation exercise, not an implementation of the development-time PromptCompiler and not a request to create a full asset library.

## Proposed next round of testing

### Test A — establish parent-craft anchors

1. Select the approved RH-400 and Luna Transport blueprint JSON files and their approved catalog reference images. Verify the exact source paths and versions at test time; do not assume files mentioned in prior conversations are committed or available in Git.
2. Read the current Visual Bible and all relevant linked standards/experiment notes.
3. For each craft, generate the five-view catalog sheet first using the documented short owner prompt and its blueprint.
4. Review each catalog sheet against its blueprint and existing approved reference. Confirm silhouette, proportions, orientation, working end, rear arrangement, materials, color palette, physical identifiers, and approved corporate markings.
5. Treat only an owner-approved catalog image as the visual anchor for subsequent images. If the catalog itself drifts, correct and approve it before proceeding.

### Test B — reproduce the four core deliverables and separate data annotations

For each approved craft anchor:

1. Generate the engineering blueprint as a separate image, preserving the RH-400 technical linework and orthographic presentation quality. The generated image must contain no changeable dimensions, numerical values, units, dimension arrows/extension lines, leaders, callout text, labels, or specification/title-block values.
2. Treat the generated blueprint image as the visual linework layer only. Using the exact source blueprint JSON, prepare a separate non-production annotation proof showing how dimensions and other engineering values are composed from JSON. Record each displayed value's exact JSON file and field/path, source units, and presentation units. Do not transcribe values from the RH-400 reference image or hand-author substitute numbers.
3. If the available presentation method supports a separate data-bound layer, demonstrate that changing a value in a temporary test copy/fixture updates the displayed annotation without regenerating the underlying image. Do not modify canonical blueprint or operational JSON and do not implement application code as part of this task. If no suitable overlay method is available, document the exact gap and keep the image/annotation separation explicit in the proof.
4. For any values already defined for display alongside the catalog image in the current Catalog/Blueprint design, record the exact authoritative JSON file, field/path, and units. Keep those values outside the five-view image. Do not invent a new catalog field set; if the intended UI fields or their source paths are not established, record the gap.
5. Generate the inventory icon as a separate image with no frame or UI container.
6. Generate the game sprite as a separate image with no frame or UI container, using the intended game-view context documented for that asset.
7. Compare each result to the blueprint and approved catalog. Check that the craft remains the same design, not merely the same general vehicle category.
8. Record the actual downloaded filename and the canonical destination filename for each output. Do not rely on generated text embedded in the image to identify the file.

Do not generate the four assets as a single contact sheet. Do not add optional extras to this baseline run. The catalog sheet remains the only core deliverable that intentionally contains five coordinated views; catalog values belong in the separate JSON-driven UI presentation, not in the image pixels.

### Test C — targeted component fidelity check

1. Use the RH-400 track assembly as the first known failure case.
2. Before generating a close-up, identify the exact track assembly in the approved catalog and all available blueprint/component references. Record what is known and what remains hidden or unresolved.
3. Generate one standalone track feature image, explicitly anchored to the approved RH-400 catalog and blueprint. It must represent the same track-link geometry, link pattern, wheel count/placement, hub/end-wheel treatment, side protection, materials, and finish visible or specified in the sources.
4. Compare the result side-by-side with the parent catalog. If the available views do not resolve a detail, do not invent it to make the image more elaborate.
5. Only if the RH-400 test passes, repeat one comparable component-detail test on Luna Transport. Choose a component that is clearly visible in its approved catalog and supported by its blueprint.
6. Record whether the component stayed faithful, which reference resolved each detail, and any remaining drift. Do not generate a broad feature library in this round.

### Test D — compare prompt/reference approaches

Use the existing Gemini experiments and frozen prompts as historical evidence. If the owner chooses to involve Gemini, provide it with the complete prompt, relevant Visual Bible excerpts, exact blueprint JSON, approved catalog image(s), and any approved logo/component references needed for that specific test. Gemini cannot access Git; do not rely on repository URLs or assume it has the project's documentation. Compare only a small number of controlled variations, changing one factor at a time (for example: blueprint-only versus blueprint plus approved catalog anchor, or the current reusable prompt versus a narrowly clarified component-fidelity instruction).

Keep the craft, target view, and reference inputs fixed within each comparison. Preserve the prompt and outputs for each run so the result can be interpreted. Distinguish observed repeatability from a single successful image; do not claim that a prompt guarantees deterministic or pixel-identical results.

### Test E — Gemini extraction from original RH-400 source files

Initial owner-led experiments on 2026-12-11 produced promising results when Gemini was asked to extract or derive individual visual assets from the original RH-400 source material. The examples reviewed included:

- An isolated RH-400 vehicle render on a transparent background.
- Operational variants showing dust/regolith interaction around the vehicle and working bucket.
- An exploded assembly view separating major vehicle assemblies.
- A standalone tracked-drive/track assembly image.

These are preliminary examples, not yet validated production assets. Preserve the experiment as evidence that source-file-based extraction is worth testing further; do not claim that every detail is accurate or that the process is repeatable based on these examples alone.

1. Identify the exact original RH-400 source files used in the successful Gemini experiments, including the approved five-view catalog, comprehensive concept sheet (docs/wiki/images/rh400_comprehensive_visual_asset_reference.png), blueprint JSON, and any additional original component/source images. Record their exact paths and versions. Do not regenerate the established catalog or concept sheet for this test.
2. Prepare a self-contained Gemini packet using the original source files directly, the exact blueprint JSON, and only the relevant Visual Bible excerpts. Gemini has no Git access; provide the actual materials, not repository links alone.
3. Define each requested output separately. For each image, state the target asset, what source file(s) establish its identity, the intended view/framing/background, what must remain unchanged, and its canonical output filename. Start with the already explored track assembly, then consider the bucket/blade, lift arms/hydraulics, and major body/drive assemblies only where the source files support them.
4. Ask Gemini to produce one standalone image per requested asset, not a combined contact sheet. Keep optional operational variants (dust/regolith) and exploded assembly views as distinct output types; do not confuse them with isolated component images.
5. Preserve identity: no redesign, substitutions, guessed hidden construction, or invented mechanical detail. Use the blueprint for engineering facts and the approved catalog/concept references for the established visual identity. If references conflict or do not resolve a detail, record the uncertainty rather than silently inventing an answer.
6. Compare each result against the exact source region/view and blueprint. Record faithful details, changes, omissions, uncertain areas, and whether the image is useful for its intended role. For the track assembly, explicitly check link/tread pattern, wheel count and placement, wheel/hub/end-wheel geometry, proportions, side protection, and mounting relationship.
7. Record both the actual downloaded filename and the canonical filename expected in the asset folder. Use the object-folder convention: for example, under catalog/rh400/, use descriptive role names such as track_assembly_detail.png, exploded_assembly.png, or operational_dust_variant.png; do not repeat rh400 in each filename. Do not rely on Gemini's generated filename being correct or descriptive.
8. Keep this source-file extraction experiment distinct from generating a component independently from text or from the catalog alone. The goal is to learn which original references and prompt instructions yield the most faithful result.

Do not approve outputs automatically. They remain experimental until owner review and blueprint/reference validation.
## Evidence to record

For each run, record:

- Craft ID and exact blueprint/reference versions used.
- Asset type and canonical intended filename.
- Exact prompt text and which approved image references were supplied.
- Actual downloaded filename, noting any generated or misleading filename.
- Whether the background, framing, composition, and standalone-file requirements were followed.
- Whether physical identifiers and corporate marks matched approved references and the correct identity era.
- Whether the craft silhouette, proportions, materials, colors, and components remained consistent.
- For component images, a specific parent-to-detail comparison of geometry, counts/patterns, mounts, interfaces, materials, and finishes.
- Failures, corrections, and whether the corrected result passed owner review.
- Which conclusions are validated by repeated evidence and which remain experimental.

Keep generated test images and comparison notes in the designated asset experiment/reference location established by the owner at test time. Do not create new canonical production assets, overwrite approved references, or move experiments into the game asset catalog without explicit approval.

## Scope boundaries

- Do not modify application code, runtime asset-delivery paths, JSON blueprints, operational data, manifests, or UI code.
- Do not alter approved RH-400 or Luna Transport source images.
- Do not invent missing craft/component details or corporate logos.
- Do not turn optional exploded views, animation frames, damage states, or complete promotional compositions into required outputs.
- Do not expand to other craft until both validation objects provide useful evidence.
- Do not treat one successful generation as proof of reproducibility.
- Do not run or implement the development-time PromptCompiler as a prerequisite for the manual blueprint-to-image workflow.
- Do not assign this task to Claude or Grok. It is an owner-and-ChatGPT workstream; Gemini participation is optional and requires supplying all source materials directly.
- Do not treat this draft's presence as a priority change. Owner selection is required.

## Acceptance criteria

- [ ] RH-400 and Luna Transport source blueprints and approved catalog anchors are identified and versioned.
- [ ] The four core deliverables are tested as separate images for each craft, with the five-view catalog sheet as the only multi-view core image.
- [ ] The engineering blueprint image contains clean technical linework without baked-in changeable values, units, dimension arrows, leaders, labels, or specification text.
- [ ] A separate annotation proof binds displayed dimensions/specifications to exact authoritative JSON fields and units; a temporary test-value change updates the presentation without regenerating the source image, or the unavailable overlay capability is documented as a gap.
- [ ] Any catalog values already defined for display are mapped to their authoritative JSON fields and units, or the missing UI/source contract is recorded; no values are baked into the five-view catalog image.
- [ ] The first generated result is recorded as a first-pass quality assessment. Any correction/regeneration is documented; a single successful run is not presented as proof of deterministic generation.
- [ ] White backgrounds and no-frame/no-UI-container rules are followed for the standalone icon and sprite.
- [ ] Filenames are recorded separately from image content and mapped to canonical asset names.
- [ ] Physical object identifiers and approved corporate logos are preserved where design data calls for them; no logos are invented or modernized.
- [ ] The RH-400 track close-up is compared against the actual parent track assembly and either passes or documents the unresolved failure precisely.
- [ ] A second component-detail test on Luna Transport is attempted only after the RH-400 test provides a usable method.
- [ ] Prompt comparisons are controlled, preserved, and clearly labeled as validated or experimental.
- [ ] The Gemini source-file extraction experiment records the original inputs, individual prompts, actual/canonical filenames, and fidelity observations for each output.
- [ ] Findings and any proposed Visual Bible adjustments are presented to the owner; no production asset, code, or JSON is changed without separate approval.

## Dependencies

**Blocking:** None for planning. At execution, the exact blueprint JSON and approved catalog reference for each craft must be available. If either is unavailable or its approval status is unclear, stop and report the missing/ambiguous input rather than substituting a guess.

**Blocks:** None. This task is optional future work and does not block the development/deployment sequence.

**Related:** GalaxyGame Visual Bible; Catalog/Blueprint architecture; RH-400 reference package; preserved Gemini prompt experiments; visual-asset-generation-and-presentation workstream README. Gemini has no Git access; any Gemini test packet must include the exact source materials rather than repository references alone.

## Completion handoff

Summarize the controlled runs, inputs, prompt variations, actual filenames, pass/fail observations, component-fidelity evidence, and unresolved issues. Recommend only the smallest justified changes to the existing Visual Bible/prompt. Keep experimental findings distinct from approved production rules. Do not promote this task or create follow-on tasks automatically.
