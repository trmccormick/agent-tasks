# Personal Website Modernization

**Website:** https://www.tracyamccormick.com (currently reported by the owner as live and hosted by GoDaddy)  
**Project type:** Personal project  
**Status:** Planning  
**Working window:** User expects to work on this project during vacation.

## Purpose

Modernize the owner's personal website while preserving its useful identity and content. Establish a reliable, secure, maintainable hosting and deployment setup, and evaluate whether the site can also serve stable public Markdown documents for external agents such as Microsoft Copilot.

## Initial objectives

- Inventory the existing website, source files, technologies, hosting plan, domain/DNS configuration, and current deployment process.
- Understand the current HTTP/HTTPS behavior and configure valid HTTPS with appropriate HTTP-to-HTTPS and canonical-host redirects.
- Review the site's structure, content, design, accessibility, responsive behavior, performance, and maintainability; prioritize changes rather than assuming a full redesign is necessary.
- Review GoDaddy hosting capabilities, limitations, renewal costs, backups, and deployment options before selecting an approach.
- Evaluate a stable public location for versioned Markdown resources (for example, review guides and templates) that Copilot can retrieve directly.
- Produce a phased modernization plan with risks, costs, dependencies, and verification steps before substantial implementation.

## Guardrails

- Do not assume the site's current implementation, hosting product, DNS configuration, or source repository; inspect and document them first.
- Do not change DNS, hosting, certificates, redirects, production content, or billing without explicit owner approval.
- Preserve the existing site and its content unless a change is approved.
- Keep the review-document hosting idea as a use case to evaluate, not a reason to expose unrelated private material.
- Keep this personal project separate from WVU work and other projects.

## Project structure

- `wiki/` — durable inventory, architecture, hosting decisions, and modernization plan.
- `tasks/backlog/drafts/` — proposed work awaiting review and approval.
- `tasks/backlog/current/` — approved work not yet dispatched.
- `tasks/active/` and `tasks/completed/` — execution tracking.
- `handoffs/` and `summaries/` — session continuity and research outputs.

## First step

Review the current public site and the owner's available source/hosting access. Establish a factual baseline and propose a modernization roadmap. No production changes are authorized by the initial assessment task.
