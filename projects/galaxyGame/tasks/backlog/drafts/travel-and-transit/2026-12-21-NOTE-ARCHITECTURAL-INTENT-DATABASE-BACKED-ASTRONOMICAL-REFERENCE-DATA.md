# Architectural Intent: Database-Backed Astronomical Reference Data

**Date:** 2026-12-21  
**Status:** Saved for later review; discussion note only, not an implementation task.

## Purpose

GalaxyGame should be able to represent the astronomical environment in which its simulation operates using accurate, identifiable, and maintainable reference data.

Rather than depending on external services whenever the map or spatial views are requested, we should investigate acquiring relevant astronomical data from suitable external APIs and importing it into GalaxyGame's own database.

## Proposed Direction

The intended approach is to:

1. Identify authoritative external data sources that provide the astronomical information GalaxyGame needs.
2. Retrieve and validate that information through APIs or other suitable data-access mechanisms.
3. Import and normalize the information into persistent GalaxyGame database tables.
4. Preserve source identifiers, provenance, and relevant update information.
5. Provide a controlled synchronization mechanism for refreshing reference data when appropriate.
6. Expose the locally maintained information through GalaxyGame's own read APIs for use by the UI and other application services.

## Separation of Responsibilities

We should distinguish three kinds of information:

- **Astronomical reference data:** Relatively stable information about celestial objects, astronomical classifications, constellation membership, and reference coordinates.
- **Simulation state:** Dynamic information maintained by GalaxyGame, including craft positions, missions, assets, and simulated movement.
- **External live information:** Information that may need periodic retrieval from external providers, validation, and caching or synchronization.

Imported reference data must not inadvertently overwrite or dictate the state of the simulation.

## Architectural Considerations

The investigation should examine whether the database can serve as GalaxyGame's authoritative local copy of imported reference information, with external providers acting as sources rather than runtime dependencies.

It should also consider:

- Whether one provider can supply the required information or multiple sources are necessary.
- Stable identifiers and relationships between astronomical objects.
- Coordinate systems, units, and reference frames.
- Import, update, and deduplication strategies.
- Data licensing, attribution, coverage, and provider limitations.
- How GalaxyGame-defined spatial groupings differ from astronomical classifications.
- How reference data can support both planetary-system views and broader space maps.

## Desired Outcome

Establish a sustainable foundation in which GalaxyGame owns and maintains its astronomical reference dataset, can associate simulation objects with real astronomical entities, and exposes the information through consistent application APIs.

This is an architectural direction to investigate, not a commitment to a particular provider, schema, import mechanism, or implementation. Those decisions should follow examination of existing GalaxyGame capabilities and available data sources.
