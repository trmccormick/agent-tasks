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

This is low-priority future work for the owner and ChatGPT to work through together. It is not a Claude or Grok assignment and must not be routed to either agent. It is independent of the current deployment sequence and must not block StarSim, JSON, HLT Prototype, mission, or runtime work.

Gemini may be used optionally as an image-generation/prompt-comparison participant. Gemini has no Git access, so it must be given the complete relevant materials directly for each review or generation exercise. Do not ask Gemini to inspect the repository, wiki links, or Git history as though it can access them. The owner and ChatGPT remain responsible for gathering and supplying the exact materials, interpreting Gemini's output, and updating project documentation.

## Context

The owner and ChatGPT have been developing the GalaxyGame Visual Bible, reusable generation prompt, and asset presentation rules over multiple sessions. Earlier work included prompt experiments and comparisons using Gemini. The RH-400 comprehensive package was retained in the wiki as a reference example. The work paused while higher-priority simulation, mission, blueprint, and operational-data work proceeded.

On 2026-12-11, the owner revisited image generation using two established craft examples:

- **RH-400 Regolith Harvester** — used to test the five-view catalog sheet, engineering blueprint, inventory icon, game sprite, and optional component/feature imagery.
- **Luna Transport** — used to compare the catalog presentation and component/feature treatment against a second craft with a different form and role.

The exercises confirmed useful presentation rules but also exposed a repeatability problem: images generated as parts or feature close-ups can look plausible while depicting different hardware from the approved parent catalog image.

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

### Test B — reproduce the four core deliverables

For each approved craft anchor:

1. Generate the engineering blueprint as a separate image, preserving technical line-drawing presentation.
2. Generate the inventory icon as a separate image with no frame or UI container.
3. Generate the game sprite as a separate image with no frame or UI container, using the intended game-view context documented for that asset.
4. Compare each result to the blueprint and approved catalog. Check that the craft remains the same design, not merely the same general vehicle category.
5. Record the actual downloaded filename and the canonical destination filename for each output. Do not rely on generated text embedded in the image to identify the file.

Do not generate the four assets as a single contact sheet. Do not add optional extras to this baseline run.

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

### Test E — catalog-to-component extraction comparison (ChatGPT → Gemini)

This is a separate optional experiment from Test C. Test C asks for a targeted component close-up anchored directly to the approved catalog and blueprint. Test E deliberately reverses the sequence to evaluate whether a model can derive a coherent component breakdown from a completed parent-craft catalog image.

1. ChatGPT first generates the RH-400 five-view catalog sheet from the exact approved RH-400 blueprint JSON and the current Visual Bible. Review it against the blueprint and approved RH-400 reference; use only an owner-approved catalog image as the input to the next stage.
2. Give Gemini the exact approved catalog image, the relevant blueprint JSON, and the necessary Visual Bible excerpts. Because Gemini has no Git access, include the complete source materials and instructions directly rather than relying on links.
3. Ask Gemini to identify and generate a small, explicitly scoped set of individual component images represented in the catalog. Start with the RH-400 track assembly because it is the known fidelity failure. Do not ask Gemini to invent or expose hidden construction that the catalog and blueprint do not establish.
4. Compare each generated component to the same component as represented in the parent catalog and to any relevant blueprint details. Evaluate identity and geometry (including count, spacing, proportions, tread/link pattern, wheel/hub arrangement, mounts, and interfaces where visible or specified), not merely whether the result looks mechanically plausible.
5. Record what Gemini correctly extracted, what it reinterpreted or omitted, what could not be verified from the available views, and whether any apparent mismatch comes from the source catalog, blueprint ambiguity, or Gemini's interpretation.
6. Keep this experiment distinct from Test C's direct component-generation approach so the two methods can be compared fairly. Do not treat Gemini's generated component images as approved assets without owner review.

The purpose is to test whether a catalog-first handoff supports more faithful component extraction, and to measure where visual evidence is insufficient. It is experimental; no assumption is made that Gemini can perform true engineering disassembly from a rendered image alone.
 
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
- [ ] White backgrounds and no-frame/no-UI-container rules are followed for the standalone icon and sprite.
- [ ] Filenames are recorded separately from image content and mapped to canonical asset names.
- [ ] Physical object identifiers and approved corporate logos are preserved where design data calls for them; no logos are invented or modernized.
- [ ] The RH-400 track close-up is compared against the actual parent track assembly and either passes or documents the unresolved failure precisely.
- [ ] A second component-detail test on Luna Transport is attempted only after the RH-400 test provides a usable method.
- [ ] Prompt comparisons are controlled, preserved, and clearly labeled as validated or experimental.
- [ ] The optional ChatGPT-catalog-to-Gemini-component experiment is kept separate from direct component generation and evaluated against the parent catalog and blueprint.
- [ ] Findings and any proposed Visual Bible adjustments are presented to the owner; no production asset, code, or JSON is changed without separate approval.

## Dependencies

**Blocking:** None for planning. At execution, the exact blueprint JSON and approved catalog reference for each craft must be available. If either is unavailable or its approval status is unclear, stop and report the missing/ambiguous input rather than substituting a guess.

**Blocks:** None. This task is optional future work and does not block the development/deployment sequence.

**Related:** GalaxyGame Visual Bible; Catalog/Blueprint architecture; RH-400 reference package; preserved Gemini prompt experiments; visual-asset-generation-and-presentation workstream README. Gemini has no Git access; any Gemini test packet must include the exact source materials rather than repository references alone.

## Completion handoff

Summarize the controlled runs, inputs, prompt variations, actual filenames, pass/fail observations, component-fidelity evidence, and unresolved issues. Recommend only the smallest justified changes to the existing Visual Bible/prompt. Keep experimental findings distinct from approved production rules. Do not promote this task or create follow-on tasks automatically.
