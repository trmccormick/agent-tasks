# ACDA Portal — Project Overview

## What ACDA is

The **American Congress Digital Archives Portal (ACDA)** is a collaborative, non-partisan public discovery portal that brings congressional archival materials and their descriptive information together in one searchable place. Its purpose is to make the history and work of the legislative branch—the “People's Branch”—more discoverable and usable by researchers, educators, students, and the public.

ACDA addresses a structural problem in congressional history: unlike presidential records, congressional papers are distributed among many repositories across the United States. A person researching Congress, public policy, representation, or a historical issue may otherwise need to know which institution holds the relevant papers, understand each institution's catalog, and search multiple systems independently.

ACDA provides a shared discovery point across those dispersed collections. It aggregates descriptive metadata from multiple sources, normalizes and indexes that information, and helps people find archival materials. Depending on the record and source, the public-facing information may be presented by ACDA, while the underlying digital object may be available from ACDA, WVU Libraries, or another partner/source system.

## What it is not

ACDA should not be described simply as:
- A directory of outbound links: ACDA also hosts some data/pages and locally managed presentation assets.
- A single-institution WVU catalog: WVU Libraries is an important source and lead institution, but not the only contributing source.
- A comprehensive preservation repository: ACDA's central role is aggregation and discovery. The source institution's repository or archival system may remain the authoritative home of the original digital object.
- A political advocacy site: the project is explicitly non-partisan and supports access to historical evidence about Congress, public policy, and American civic life.

## Core outcomes

- Make congressional archival collections discoverable across institutional boundaries.
- Improve access for people who cannot travel to each holding repository.
- Provide context and connections among records, collections, institutions, people, policy areas, and congressional activity.
- Support historical scholarship, teaching, civic education, and new research methods.
- Help educators and students work with primary sources and practice the skills of historians and archivists.

## People and organizations

The project is led by West Virginia University Libraries and works with partner repositories and congressional-history organizations. The public Partners page identifies participating institutions including:
- West Virginia University Libraries / West Virginia & Regional History Center
- Robert J. Dole Institute of Politics, University of Kansas
- Robert C. Byrd Center for Congressional History and Education
- Carl Albert Congressional Research and Studies Center, University of Oklahoma
- The Dirksen Congressional Center
- University of Hawaiʻi at Mānoa Library
- Richard B. Russell Library for Political Research and Studies, University of Georgia

Partner participation and the exact current contributor list should be checked against the live Partners page rather than copied indefinitely into code or configuration.

## Educational audience

The public site contains dedicated educational resources for **grades 6–8 and grades 9–12**, including scavenger hunts and lesson plans. This confirms that middle-school and high-school students are explicit intended users, not merely a possible secondary use.

The wider project audience also includes K–12 educators, scholars, archivists, students, and members of the public. The portal is a research and discovery resource; teacher guides and lesson plans provide structured ways to use its primary sources in classroom instruction.

See [Educational mission and audience](educational-mission-and-audience.md).

## Current product and technical boundaries

The public-facing portal currently presents a search-and-discovery experience built around Blacklight/Solr. The application is a standalone Rails project. Its current modernization effort is intended to remove ActiveFedora as an application dependency and move ACDA-managed record metadata to PostgreSQL/ActiveRecord, while retaining discovery behavior.

The PostgreSQL migration is not the project's mission; it is an implementation modernization intended to support the portal's continuing purpose. Bulkrax is one part of ingestion, not the entirety of ACDA's data-processing workflow.

See [What the portal does](what-the-portal-does.md) and [Data sources and content responsibilities](data-sources-and-content.md).
