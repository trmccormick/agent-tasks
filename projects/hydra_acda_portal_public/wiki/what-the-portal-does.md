# What the ACDA Portal Does

## Public discovery experience

ACDA provides a single public place to search and browse descriptive records for congressional archival materials contributed by multiple institutions. It brings together records that would otherwise be distributed across institutional catalogs, finding aids, and digital collections.

The portal supports:
- Search across descriptive metadata.
- Faceted browsing by collection, contributing institution, creator, date, Congress, record type, subject/policy area, language, and other metadata.
- Item-level descriptive pages.
- Links or viewers for digital materials, depending on the record and the source.
- Featured collections and thematic entry points.
- Educational resources for teachers and students.
- Metadata harvesting through OAI-PMH.

The public interface is built around Blacklight and Solr. Blacklight provides the search/discovery presentation; Solr indexes fields used for retrieval, sorting, and facets. The application has custom ACDA/WVU presentation and processing code around those components.

## What a user encounters

A typical user may:
1. Start with a topic, person, institution, collection, date, or congressional session.
2. Search or browse the aggregated records.
3. Refine results using facets.
4. Open an item record to understand its title, date, creator, collection, contributing institution, subjects, and other descriptive context.
5. Follow an access link or use an available viewer to consult the underlying image, PDF, audio, video, or other content.
6. Use the record and source context for research, teaching, or further exploration.

The exact display and access path can differ by source and record. Do not assume every record has the same file type, preview, viewer, or hosting location.

## Types of material

The portal includes a range of congressional and political archival materials, such as:
- Correspondence and constituent communications.
- Legislative and policy files.
- Committee records and hearing documentation.
- Speeches, memoranda, reports, newsletters, and press releases.
- Photographs, maps, and other visual materials.
- Audio/video and political campaign materials, including political commercials.

The collections span multiple decades and cover topics including civil rights, women's suffrage, foreign policy, public policy, elections, representation, and the legislative process.

## Metadata is central

ACDA is not just moving files into one place. The descriptive metadata makes dispersed collections searchable together. Examples of useful fields include:
- Title and date.
- Creator and people represented.
- Contributing institution and collection.
- Congress/session.
- Topic and policy area.
- Geographic coverage or location represented.
- Record type, language, rights, and physical location.
- Identifiers and links to the source or digital object.

The quality and consistency of these fields affect search results, facet counts, filtering, and the ability to connect records across institutions. Partner systems may use different metadata conventions, so ingestion and normalization are important parts of the portal.

## Multiple hosting patterns

ACDA must support a mixed model:
- Some descriptive data is supplied by partner institutions or harvested from partner-hosted pages.
- Some ACDA public-facing pages and data are hosted by ACDA itself.
- The underlying digital object may be hosted by WVU Libraries, another partner institution, another system, or locally by ACDA.
- ACDA may hold locally retrieved or generated presentation assets, such as thumbnails or image derivatives, without being the authoritative preservation repository for the original.

The source metadata, ACDA record, public-facing page, and underlying object can have different owners and locations. The record-level source and hosting relationships matter.

See [Data sources and content responsibilities](data-sources-and-content.md).

## OAI-PMH

The portal exposes an OAI-PMH endpoint at:

- Production: https://congressarchives.org/catalog/oai

The current public README identifies Dublin Core (oai_dc) as a supported metadata format. OAI-PMH allows other systems to harvest descriptive metadata. It does not mean that the portal is transferring or preserving all underlying digital objects.

## Not a preservation-system assumption

The portal provides access to archival materials, but ACDA should not automatically be treated as the preservation repository for every object it describes. The partner or source institution may retain the authoritative archival object and preservation responsibilities. ACDA may nevertheless store its own metadata, records, pages, and derived files where needed for discovery and presentation.

Storage, backup, and retention requirements must be established for each category of locally managed data rather than inferred from the fact that an attachment or image is stored by ACDA.
