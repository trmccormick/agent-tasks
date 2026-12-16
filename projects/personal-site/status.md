# Personal Website Modernization — Status

**Last updated:** 2026-12-16  
**Project status:** Planning  
**Website:** https://www.tracyamccormick.com  
**Hosting provider (owner-reported):** GoDaddy

## Current understanding

- The owner confirms the website is live.
- The site is hosted by GoDaddy.
- The site currently does not have HTTPS, according to the owner.
- The owner wants to modernize the site and expects to work on it during vacation.
- A potential use case is hosting public Markdown review resources at stable URLs so Copilot can retrieve them without repeatedly attaching the same documents.

## Not yet verified

- Exact GoDaddy hosting product and account configuration.
- Domain registrar, DNS provider/records, and authoritative nameservers.
- Whether HTTP requests redirect to HTTPS or whether any HTTPS endpoint/certificate is configured.
- Website source repository, local source files, framework/CMS, runtime versions, and deployment workflow.
- Backup/restore process and available hosting features.
- Current accessibility, responsive behavior, performance, security posture, and content inventory.

## Decisions

- Create a dedicated `personal-site` project in agent-tasks.
- Begin with discovery and a modernization roadmap; do not make production changes during assessment.
- Treat public Markdown hosting for Copilot as a requirement to evaluate, not an assumed implementation.

## Next action

Review the existing site and hosting/source environment, document the baseline in the project wiki, and prepare a prioritized modernization roadmap. See the initial draft task in `tasks/backlog/drafts/`.
