---
title: "Discover current personal website and prepare modernization roadmap"
status: draft
priority: high
created: 2026-12-16
project: personal-site
---

# Discover Current Personal Website and Prepare Modernization Roadmap

## Objective

Establish an evidence-based baseline of the owner's personal website, its GoDaddy hosting and domain configuration, current implementation and deployment workflow, and modernization needs. Produce a prioritized, phased roadmap suitable for work during the owner's vacation.

Website: https://www.tracyamccormick.com

## Scope

1. Inspect the public website and inventory its pages, navigation, visible content, assets, and current user experience.
2. Identify the website's implementation technology and source location, using owner-provided access and evidence. Do not assume a CMS, framework, repository, or local path.
3. Identify the exact GoDaddy hosting product and document its relevant capabilities, limitations, renewal/recurring costs, backup options, and deployment mechanisms where accessible.
4. Inspect domain registration, DNS/nameserver configuration, HTTP behavior, HTTPS availability, certificate status, canonical host behavior, and redirect requirements. Distinguish observations from configuration recommendations.
5. Assess accessibility, responsive behavior, performance, security, maintainability, and content quality at a discovery level; prioritize findings by impact and effort.
6. Evaluate whether the site can reliably host a small set of public Markdown documents at stable, directly retrievable URLs for Copilot review workflows. Consider content type, caching, access, update process, versioning, and the risk of exposing unintended content.
7. Compare reasonable modernization options, including retaining GoDaddy versus alternative hosting only if evidence indicates a need. Include migration effort, recurring cost, operational complexity, and lock-in.
8. Create or update the project wiki with verified baseline information and a phased modernization roadmap.

## Out of scope

- Making DNS, registrar, hosting, certificate, redirect, or production configuration changes.
- Purchasing services, changing plans, or incurring charges.
- Deploying a redesign or changing public website content.
- Migrating hosting or changing the domain.
- Publishing private review material, credentials, or unpublished content.
- Committing to a particular technology or redesign before discovery is complete.

## Dependencies and required owner input

- Access to the current website's source files or repository, if available.
- GoDaddy account/hosting details or owner-guided access sufficient to identify the hosting product and settings.
- Any available domain/DNS and deployment documentation.
- Owner clarification of vacation work window and preferred scope once the baseline and options are known.

Do not request or store passwords, recovery codes, or other secrets in task files. Use secure account authorization methods and have the owner perform sensitive account actions.

## Deliverables

- Verified site inventory and current-state technical baseline.
- Hosting/domain/DNS/HTTPS findings, with unknowns clearly identified.
- Prioritized accessibility, responsive, performance, security, content, and maintainability observations.
- Public Markdown hosting feasibility assessment and recommended safe publishing approach.
- Phased modernization roadmap with estimated effort, dependencies, risks, costs, and decision points.
- Follow-on implementation task drafts only where the discovery findings justify them.

## Acceptance criteria

- All material technical claims are supported by direct inspection, owner-provided evidence, or authoritative provider documentation; unknowns are explicitly recorded.
- Current site, source, hosting product, domain/DNS, HTTPS behavior, and deployment process are documented to the extent access permits.
- HTTPS recommendations distinguish certificate provisioning, host configuration, redirects, canonical URLs, and mixed-content considerations.
- Public Markdown hosting is evaluated as a concrete use case, including direct retrieval by an external agent and controls against accidental publication of private material.
- Modernization options include trade-offs and recurring costs; no provider migration is recommended without evidence.
- The wiki contains the verified baseline and phased roadmap, and this task links to those documents.
- No production, account, DNS, hosting, billing, or public-content changes are made.

## Targeted verification

- Test public HTTP and HTTPS behavior from an external client and record status codes, redirects, certificate details, and canonical destination.
- Check representative pages at desktop and mobile viewport sizes.
- Use appropriate accessibility and performance checks, recording tool/version and scope.
- Test direct retrieval of a non-sensitive sample Markdown file only after the owner approves publishing a test document.
- Verify links and evidence references in the project wiki and roadmap.

## Handoff

Return the findings and roadmap to the owner for review. Keep this task in drafts until reviewed and explicitly approved. Do not dispatch implementation as part of discovery.
