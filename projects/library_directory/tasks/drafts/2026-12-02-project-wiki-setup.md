# Task: Create Project Wiki for library_directory

**Created:** 2026-12-02  
**Status:** draft  
**Resume:** Local implementation agent with repo access  
**System Domain:** library_directory project documentation  
**MVP Alignment:** Project infrastructure — establish canonical documentation like other WVU Libraries projects have

---

## Objective

Create a `docs/` folder with a structured wiki for the library_directory project. This follows the pattern established for other WVU Libraries projects (knapsack, acda_portal) where a docs/wiki directory provides onboarding, architecture, and operational guidance.

### Target Structure

```
docs/
├── README.md                    # Wiki index / table of contents
├── getting-started.md           # Developer onboarding guide
├── architecture.md              # System architecture overview
├── deployment.md                # Deployment procedures
├── development-environment.md   # Docker/dev setup details
├── database-schema.md           # Key models and relationships
├── search-indexing.md           # Elasticsearch integration
├── authentication.md            # CAS/Rack-CAS setup
├── testing.md                   # Test suite overview
└── operations.md                # Monitoring, backups, troubleshooting
```

---

## Implementation Steps

### Step 1 — Create docs/ Directory Structure

```bash
cd /Users/tam0013/Documents/git/library_directory
mkdir -p docs
```

### Step 2 — Create `docs/README.md` (Wiki Index)

Contents:
- Project overview (link to root README.md)
- Table of contents linking to all wiki pages
- "Where to start" section for new developers
- Link to NEEDS_REVIEW.md for pending work items

### Step 3 — Create `docs/getting-started.md`

Source from existing knowledge:
- Prerequisites (Docker, Ruby 3.3.5, MySQL)
- Clone and setup steps
- `docker compose -f docker-compose.dev.yml up` workflow
- Database seeding procedure
- Common issues and troubleshooting

### Step 4 — Create `docs/architecture.md`

Gather from codebase:
- Tech stack summary (Rails 7.0, Ruby 3.3.5, MySQL 8.4, Elasticsearch 7.17)
- Docker Compose service diagram
- Key models and their relationships
- Search indexing flow
- Authentication flow (CAS)

### Step 5 — Create `docs/development-environment.md`

Source from:
- `docker-compose.dev.yml` (current state on feature/dev-environment-updates)
- `.env.*` files (redact any secrets, document what each contains)
- `Dockerfile.dev` contents
- Startup flow details

### Step 6 — Create Remaining Wiki Pages

- `database-schema.md` — run `rails db:schema:dump` review, document key tables
- `search-indexing.md` — elasticsearch-model/rails usage patterns
- `authentication.md` — rack-cas configuration and flow
- `testing.md` — RSpec/Capybara/Selenium test suite structure
- `operations.md` — monitoring, backups, common ops tasks

---

## Research Needed Before Implementation

1. **Read existing project docs** for reference patterns:
   - Check other WVU Libraries projects' wiki structures (knapsack, acda_portal)
   - Look at `/Users/tam0013/Documents/git/galaxyGame/docs/` for examples

2. **Survey the codebase** for accurate documentation:
   - `app/models/` — list all models and key relationships
   - `config/routes.rb` — main routes
   - `db/schema.rb` — database structure
   - `Dockerfile.dev` — build process

3. **Check current state**:
   - App is running on `feature/dev-environment-updates` branch
   - MySQL updated to 8.4.13.1
   - Elasticsearch 7.17.10
   - Selenium standalone-chromium 132.0

---

## Verification Checklist

- [ ] `docs/` directory created with all files
- [ ] `docs/README.md` has clear table of contents
- [ ] `docs/getting-started.md` is accurate for current codebase state
- [ ] `docs/architecture.md` reflects actual tech stack and services
- [ ] `docs/development-environment.md` matches current docker-compose.dev.yml
- [ ] All internal links between wiki pages work
- [ ] No secrets or sensitive data in documentation
- [ ] Wiki follows consistent formatting style

---

## Risk Assessment

**Risk Level:** 🟢 LOW

- Documentation-only changes, no code modifications
- Low risk of breaking anything
- Value is high — establishes institutional knowledge for the project

---

## DRAFT STATUS NOTE

This is a **draft task**. It has NOT been reviewed or approved. Follow the standard workflow:
1. Commit this draft to `tasks/drafts/`
2. Send to web-based review agent for assessment
3. Wait for human approval before implementation

---

## Draft Review Checklist

- [x] YAML fields complete (resume, system_domain, mvp_alignment)
- [x] DRAFT STATUS NOTE included
- [x] Full task specification with all sections
- [x] Target structure is reasonable and follows established patterns
- [x] Research steps included to ensure accuracy

---

## Task Readiness Checklist

- [ ] Review agent assessment received
- [ ] Human approval granted
- [ ] Task moved to backlog/ or active/
- [ ] Implementation started from approved task file
