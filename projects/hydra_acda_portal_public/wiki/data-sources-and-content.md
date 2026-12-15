# Data Sources and Content Responsibilities

## The key distinction

ACDA aggregates metadata and provides discovery across multiple sources. It is not a single-source catalog and should not be modeled as though every record points to an externally hosted object. WVU Libraries is a major source, but not the only one. ACDA also hosts some of the data and public-facing pages involved.

For each record, keep separate:
1. The institution/system that supplied the metadata.
2. The CSV or other source feed received by ACDA.
3. The normalized ACDA record and its database representation.
4. The public-facing ACDA page and Solr search document.
5. Any locally stored files or derived presentation assets.
6. The location and authoritative owner of the underlying digital object.

Those locations can differ.

## Staff-facing CSV ingestion and processing workflow

The current operational description provided by project staff is:

1. **Partner/source institution prepares a CSV.** Sarah Almond generally receives CSV files from the institutions or systems hosting the relevant data. Those source systems are expected to provide the CSV.
2. **Sarah uploads the CSV to ACDA.** The upload is the staff-facing entry point for loading partner metadata.
3. **Bulkrax imports the records.** Bulkrax is part of the ingestion mechanism. It parses the CSV and creates or updates ACDA records in the database through ACDA's custom integration.
4. **ACDA-specific processing continues after import.** Custom jobs/processors handle work that is specific to ACDA and to the source system represented by each record. Bulkrax does not perform the entire downstream workflow.
5. **Partner content and media are handled according to what the source provides.** Depending on the partner system and record, processing may retrieve an existing thumbnail, retrieve a PDF, extract the first page, generate a full-size image and thumbnail, or store assets retrieved/generated for ACDA's presentation needs.
6. **Search indexing and public discovery are updated.** ACDA's Solr index supports Blacklight search, facets, and result presentation.

This is a source-dependent workflow. Not every partner provides the same fields, URL patterns, thumbnail availability, file types, or access endpoints. Processing must account for those differences rather than assume one universal media path.

## Bulkrax's role

Bulkrax is the batch import framework used by ACDA. It is important, but it is only one stage of the broader ACDA pipeline.

The application has custom Bulkrax integration to map incoming CSV data to ACDA's record model. The PostgreSQL migration branch reviewed in November 2026 adds an ActiveRecord-oriented factory and CSV-entry customization for the new model.

LaRita Robinson's Bulkrax PR #1293 and the upstream [Using Bulkrax without Hyrax](https://github.com/samvera/bulkrax/wiki/Using-Bulkrax-without-Hyrax) documentation are relevant because ACDA uses Bulkrax outside a conventional Hyrax application. That upstream support does not replace ACDA's own partner-specific jobs and processing.

## Media and derivative distinctions

Documentation and implementation should distinguish these cases rather than calling everything a thumbnail or a file:

- **Partner-supplied thumbnail:** an image/preview already provided by the source system. Reuse it when it is available and appropriate.
- **Partner preview or image URL:** a URL supplied in source metadata that ACDA can retrieve for display.
- **Source PDF:** a PDF made available by a partner/source. Depending on the workflow, ACDA may retrieve it and extract its first page for image presentation.
- **Generated full-size image:** an image created or retrieved for ACDA's item presentation.
- **Generated thumbnail:** a smaller derivative created for search-result or item-page display.
- **Locally hosted content/page:** data or content for which ACDA itself is the host.
- **External digital object:** the authoritative item remains on a partner or source-system platform and ACDA provides descriptive context and an access path.

A locally stored derivative does not automatically become a preservation master. The purpose, source, rights, retention, and regeneration path for each asset type should be documented.

## What the PostgreSQL/ActiveStorage work changes

The feature/postgres-migration branch reviewed on November 30, 2026 replaces the legacy ActiveFedora record model with an ActiveRecord model, adds PostgreSQL-backed metadata and access-control records, and uses ActiveStorage attachments for media types such as image, thumbnail, PDF, audio, and video.

That is an application storage/model modernization. It does not by itself establish that ACDA is becoming a comprehensive preservation repository, nor does it settle which source owns each original digital object. Production cutover, storage configuration, backup/restore, and record-level data migration still require verification.

## Questions for the source/hosting map

The following should be answered over time and recorded by partner/system, not guessed globally:

- Which partner systems provide CSVs, and what is the contract/schema for each?
- Which metadata columns and URL fields are supplied by each partner?
- Which systems provide an existing thumbnail, preview image, PDF, or direct object URL?
- Which source systems require special retrieval or transformation?
- Which records/pages/content are hosted by ACDA itself?
- Which underlying objects are hosted by WVU Libraries or another partner?
- Which local files are originals, working copies, generated derivatives, or caches?
- What are the rights and privacy constraints for retrieval, display, caching, and retention?
- What should happen when a partner URL changes, a file is unavailable, or a source system changes its export format?

## Guardrails

- Do not describe Bulkrax as the entire import/processing system.
- Do not assume WVU Libraries is the only source.
- Do not assume every item is hosted externally or every item is hosted locally.
- Do not treat ACDA's local derivatives as preservation masters without evidence.
- Do not change partner-specific processing behavior without checking the partner's actual feed and expected output.
- Do not equate a successful CSV import with a successful end-to-end ingest. The full path includes custom processing, asset retrieval/derivation, storage, indexing, and public presentation.
