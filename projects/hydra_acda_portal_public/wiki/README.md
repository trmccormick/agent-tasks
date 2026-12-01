# ACDA Portal Wiki

**Purpose:** Canonical project intent and durable domain/architecture documentation for the American Congress Digital Archives Portal (ACDA).

**Last reviewed:** 2026-11-30  
**Application repository:** https://github.com/wvulibraries/hydra_acda_portal_public  
**Public portal:** https://congressarchives.org

This wiki is the source of intent for ACDA. It records what the project is for, how it works, its history, and the decisions that should guide future development. Task files are deliberately lightweight work orders: they should link here rather than duplicate this material.

## Start here

1. [Project overview and purpose](project-overview.md)
2. [Project history](project-history.md)
3. [Educational mission and audience](educational-mission-and-audience.md)
4. [What the portal does](what-the-portal-does.md)
5. [Data sources and content responsibilities](data-sources-and-content.md)

## Documentation rules

- **Intent belongs here.** The wiki records enduring project purpose, domain concepts, architecture, and decisions.
- **Tasks stay concise.** Tasks state an objective, relevant scope, acceptance criteria, and links to applicable wiki pages.
- **Separate evidence from interpretation.** Mark statements as confirmed by the public site/repository, reported by project staff, inferred, or requiring verification.
- **Code describes current implementation; the wiki describes approved intent.** When they disagree, record the discrepancy and investigate. Do not silently rewrite history or assume code is the desired end state.
- **Keep historical implementation notes historical.** Existing READMEs contain stale descriptions of ActiveFedora, Fedora, Sidekiq, and the former model. Do not use them as current architecture without checking the relevant branch.
- **Do not conflate ACDA with Knapsack.** ACDA is a standalone application with its own history, data model, deployment, and modernization work.
- **Do not describe ACDA as a comprehensive preservation repository.** It is primarily a multi-source discovery portal. At the same time, do not assume all pages and assets are hosted elsewhere: ACDA also hosts some data/pages and locally managed derivatives.

## Evidence and source links

- [ACDA public portal](https://congressarchives.org/)
- [Educational resources](https://congressarchives.org/educationalresources)
- [Partners](https://congressarchives.org/partners)
- [Project policies](https://congressarchives.org/policies)
- [2022 project white paper](https://researchrepository.wvu.edu/faculty_publications/3090/)
- [WVU Libraries announcement of the 2022 portal debut](https://news.lib.wvu.edu/2022/04/19/wvu-libraries-and-partners-debut-neh-funded-online-portal-for-congressional-archives/)
- [2021 NEH planning grant record](https://awardsearch.neh.gov/?f=1&gn=PW-277585-21)
- [2025 Congressional Archives for Education funding announcement](https://exlibris.lib.wvu.edu/news/2025/01/13/funding-secured-for-congressional-archives-enhancements-civics-and-history-education)
- [Bulkrax PR #1293](https://github.com/samvera/bulkrax/pull/1293)
- [Bulkrax non-Hyrax guide](https://github.com/samvera/bulkrax/wiki/Using-Bulkrax-without-Hyrax)

## Open documentation work

The initial pages establish the domain context and confirmed educational focus. Further pages should be added when supported by repository inspection or stakeholder confirmation: partner onboarding and CSV contracts, detailed import/job lifecycle, metadata field definitions, search and facet behavior, media/viewer behavior, operational architecture, and modernization decisions.

6. [Discovery architecture and source integration](discovery-architecture-and-source-integration.md)
