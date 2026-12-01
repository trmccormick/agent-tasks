# ACDA Discovery Architecture and Source Integration

**Decision status:** Preferred direction confirmed 2026-12-01  
**Application:** Standalone ACDA Rails application  
**Discovery framework:** Blacklight (preferred)

## ACDA's role

ACDA is a discovery application for congressional archival and educational materials held across multiple sites. It aggregates descriptive metadata and makes materials discoverable through a shared search experience. WVU Libraries repositories are important sources; the WVU Knapsack Hyku instance is one example. Other partner institutions and systems are also in scope.

ACDA is not the destination repository for all of these materials. Source repositories retain responsibility for their own records and digital objects. ACDA should provide discovery metadata, context, and appropriate links back to the source record or object.

ACDA is not merely an outbound-link directory either. It may maintain its own normalized metadata, public-facing pages, and locally managed presentation assets. The source metadata, ACDA record/page, locally stored derivative, and authoritative digital object can reside in different systems.

## Preferred architecture direction

Retain ACDA as a **standalone Blacklight application**.

This is the preferred direction because it aligns with ACDA's discovery purpose and reuses the Blacklight work already reviewed. ACDA can maintain its own discovery index and user experience while ingesting or harvesting descriptive data from external repositories.

Spotlight is not the default architecture choice. It extends Blacklight with curated exhibit and collection-storytelling capabilities. Reconsider it only if a concrete, confirmed requirement for exhibit authoring or curated thematic presentations emerges. Ordinary federated/multi-source search, facets, result pages, and links to source content do not by themselves justify adding Spotlight.

This is a preferred direction, not authorization for a platform replacement or implementation. Existing Blacklight code and the current modernization work should be reviewed and reused where appropriate.

## Relationship to WVU Knapsack

WVU Knapsack is one potential source repository for ACDA discovery. It is not ACDA's migration destination.

The Knapsack modernization and data migration work is separate. ACDA should be able to discover records held in Knapsack without taking over Knapsack's repository storage, preservation responsibilities, or tenant workflows.

## Source integration model

For each source system, document the full boundary:

1. **Source institution/system:** The organization and platform that holds or describes the materials.
2. **Source metadata:** The catalog/record fields and identifiers provided by that system.
3. **Transfer mechanism:** CSV supplied by a partner, API, OAI-PMH, scheduled feed, or another verified mechanism. Do not assume one protocol applies to every source.
4. **ACDA ingestion/normalization:** How ACDA receives, maps, validates, transforms, and stores metadata.
5. **ACDA discovery index:** How normalized records are indexed in Solr for Blacklight search and facets.
6. **ACDA public presentation:** Whether the user sees an ACDA-hosted record/page, a source-system page, or both.
7. **Digital object location:** Where the authoritative file/object is hosted and maintained.
8. **Local derivatives:** Any thumbnails, extracted PDF pages, previews, or other locally stored assets, including their purpose and regeneration source.
9. **Refresh and error handling:** How updates, deletions, moved URLs, failed retrievals, and source outages are handled.

The current staff-described partner workflow includes source-provided CSVs, Sarah Almond's upload to ACDA, Bulkrax import, ACDA-specific downstream jobs/processors, partner-dependent media retrieval/derivation, and Solr/Blacklight indexing. This is not necessarily the integration pattern for every source. See [Data Sources and Content Responsibilities](data-sources-and-content.md).

## Modernization implications

- Keep ACDA's own metadata and discovery index distinct from source repositories' authoritative records.
- PostgreSQL/ActiveRecord modernization supports ACDA-managed metadata; it does not make ACDA the preservation repository for every source.
- Bulkrax remains a required continuation item for the current non-Hyrax import workflow. The Blacklight direction does not remove that requirement.
- Preserve partner-specific processing where the source supplies different CSV schemas, thumbnails, PDFs, URLs, or object access methods.
- Do not infer that every ACDA record is externally hosted or that every source object is stored locally.
- Do not conflate ACDA's modernization with the migration of legacy WVU Hydra Head applications into WVU Knapsack.

## Future documentation work

The exact source inventory and technical integrations still need to be verified. A later task should map each participating source system and document its feed/API, identifiers, field mappings, refresh behavior, public URL, object hosting, and error handling.

The currently running WVU applications that share the Hydra Head setup create a limited operational overlap with ACDA's Ruby 3.4.13 security update. Coordinate to identify which running sites are affected by the same vulnerability and whether the tested runtime-update approach applies to them. These applications are being retired and their transition arrangements are already in place; this does not call for individual site wikis or a new cross-site documentation project.

## Open questions

- Which WVU and partner repositories currently provide data to ACDA, and which are planned sources?
- What is the verified transfer mechanism for each source?
- Which records are locally authored/maintained in ACDA versus harvested from partners?
- What is the authoritative source URL and digital-object location for each source?
- What refresh, deletion, link-checking, and error-recovery guarantees are required?
- Which ACDA user journeys, if any, require Spotlight-style curated exhibits?

