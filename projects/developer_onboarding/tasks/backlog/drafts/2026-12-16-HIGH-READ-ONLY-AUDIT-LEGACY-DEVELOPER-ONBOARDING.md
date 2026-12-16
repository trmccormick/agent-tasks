---
status: draft
resume: false
priority: HIGH
type: research
system_domain: DEVELOPER_ONBOARDING
---

# Read-Only Audit: Legacy WVU Libraries Developer Onboarding

## Objective

Assess the existing public WVU Libraries developer onboarding repository and determine which material remains useful, which is obsolete, and what must be verified against current WVU Libraries practice before creating updated onboarding and junior-developer training material.

**Source repository:** https://github.com/wvulibraries/developer_onboarding

**Project context:** `projects/developer_onboarding/README.md` and `projects/developer_onboarding/status.md`.

## Authority and boundaries

This is a read-only research task.

- Do not modify, commit to, or push to `wvulibraries/developer_onboarding`.
- Do not create branches or change settings in the source repository.
- Do not treat its README, old branches, or linked resources as current WVU policy.
- Do not assume that a newer tool, framework, or practice is the one WVU Libraries has adopted.
- Do not expose private repository contents, credentials, internal endpoints, or restricted documentation in public-facing output.
- Private references may be inspected only by an authorized reviewer with access. If access is unavailable, record the verification need; do not infer their contents.
- Do not create implementation tasks or rewrite onboarding material as part of this audit.
- Preserve all useful institutional history and identify where it should be retained.

## Audit scope

### 1. Repository state and history

The WVU README explicitly states that this resource was forked from the University of Notre Dame's Hesburgh Library onboarding repository and links to `https://github.com/ndlib/developer_onboarding`. Treat that repository as a potential upstream source and inspect it before deciding what WVU-specific changes or historical material should be retained.

- Verify whether the linked upstream repository still exists, is public, has moved, or has been renamed. A failed URL must not be treated as proof that the source material is lost.
- If it is accessible, inspect its default branch, branches, history, tags, structure, README, and relevant content alongside the WVU copy.
- Compare the two repositories to identify inherited content, WVU-specific additions, divergence, and any upstream changes that WVU never incorporated.
- If the linked repository is inaccessible, search for the current Notre Dame Hesburgh Library developer onboarding source using repository history, GitHub organization/repository search, and other authoritative public references. Record the search scope and unresolved status.
- Do not copy from either repository during this audit.

- Confirm repository visibility, default branch, current branch list, recent commit history, tags/releases if any, and overall file structure.
- Compare the default branch with other branches, especially `adding-process-document` and `adding-ruby-resources`.
- Identify material present only on non-default branches that may be valuable.
- Determine whether branches are stale, abandoned, or contain unmerged work; report evidence rather than assuming.
- Identify the original Notre Dame/Hesburgh Libraries fork relationship and distinguish inherited content from WVU-specific additions.

### 2. Existing onboarding content

Review the README and all other relevant files for:
- Development workstation setup, supported operating systems, editors, terminals, and command-line tools.
- Ruby, Rails, PHP, JavaScript, Linux, Git, databases, deployment, testing, and security learning resources.
- Software recommendations, chat/collaboration tools, file-transfer tools, and database clients.
- Hydra/Samvera/Hyrax, Fedora, Solr, Blacklight, and related digital repository documentation.
- Team collaboration, Agile/project-management practices, code review, GitHub workflow, and developer expectations.
- Book lists, internal documentation, coding standards, and institutional guidance.

For each significant item, classify it as:
- Confirmed current and useful.
- Potentially useful but requires current WVU confirmation.
- Outdated or superseded.
- Broken, unavailable, or no longer authoritative.
- Historical context worth preserving.
- Private or access-restricted; requires an authorized reviewer.

### 3. External links and resources

- Check whether links resolve, redirect, or fail.
- Identify obsolete domains, moved documentation, archived projects, and successor projects.
- Prefer authoritative upstream documentation when proposing a replacement.
- Do not silently replace a link with a different resource without recording why it is appropriate.

### 4. Samvera peer-institution and community documentation review

In addition to tracing the Notre Dame source, identify public onboarding and developer-documentation approaches used by other universities and libraries that implement Samvera products (including Hyrax and Hyku). The goal is to find reusable repository structure, documentation practices, and training approaches—not to copy another institution's environment or assume its practices apply at WVU.

Begin with a representative, evidence-based sample rather than attempting an exhaustive survey. Candidate leads identified during planning include:

- University of Victoria Libraries' Vault repository, a Hyku/Hyrax-based application with a developer-oriented README and documentation directory: https://github.com/UVicLibrary/Vault
- University of North Carolina at Chapel Hill's Carolina Digital Repository, a Hyrax implementation with public implementation history and community presentations.
- Northwestern University's Arch repository, a Hyrax-based institutional repository; verify whether its current source repository and developer documentation remain available and maintained.
- Emory University's Samvera/Hyrax implementation and migration experience; identify public repositories or technical presentations that provide useful implementation and operations lessons.
- Other Samvera adopters identified through official Samvera community resources, repository links, conference presentations, or authoritative institutional documentation.

Review the Samvera community's own developer onboarding and documentation model as a separate reference point. In particular, investigate the community knowledge base, current Hyrax/Hyku documentation, repository READMEs and wikis, developer training resources, and contribution guidance. Record the distinction between community-wide documentation and institution-specific application documentation.

For each useful institutional example, record:
- Institution, repository/application, Samvera product(s), and public source URLs.
- Whether the source appears current, maintained, archived, or historical; support this with dates and repository activity where available.
- How the documentation is organized (for example, top-level README, docs directory, wiki, separate knowledge base, or linked runbooks).
- What it explains about prerequisites, local development, containers/services, testing, architecture, deployment, operations, contribution workflow, and onboarding.
- Concrete practices or structural patterns that could be adapted at WVU, with reasons.
- Practices that should not be copied because they depend on that institution's infrastructure, staffing, hosting, security model, or application version.
- Gaps, stale instructions, or maintenance problems that WVU should avoid reproducing.

Do not treat conference slides, historical reports, or old application READMEs as current operational instructions. Distinguish examples of documentation structure from authoritative current technical guidance. Do not copy external content during this audit; cite sources and describe candidate patterns for later owner review.

### 5. Current WVU practice verification

Where accessible, compare historical claims with current evidence from:
- Current WVU Libraries application repositories and their READMEs, development instructions, Docker/Compose configurations, CI workflows, and dependency files.
- Current deployment and development environment documentation.
- Current GitHub organization practices, contribution and PR workflows, testing expectations, and release procedures.
- Current security, access, secrets, authentication, and developer account procedures.
- Current authoritative WVU Libraries internal documentation, where access is authorized.

Distinguish direct repository evidence, authoritative documentation, owner/team confirmation, and unverified assumptions. Do not generalize a practice from one application to all WVU repositories without evidence.

### 6. Junior developer onboarding needs

Identify the knowledge and access areas a new junior developer will need, without designing the complete training program yet:
- Workstation and account provisioning.
- Repository access and local development setup.
- Git and pull-request workflow.
- Application architecture and technology stack orientation.
- Testing, debugging, code quality, and security expectations.
- Development, staging, and production environment boundaries.
- Deployment/release responsibilities and approval limits.
- Mentoring, code review, communication, and escalation expectations.

Record which topics are common across WVU Libraries and which are application-specific. Identify questions that require the developer's future mentor, team, DevOps, or repository owners to answer.

## Evidence requirements

For every material finding, record:
- Source URL or exact repository path and branch.
- Relevant commit SHA or last-updated date where available.
- What the source actually establishes.
- Classification and confidence.
- Whether current WVU confirmation is still needed.

Keep the report factual. Clearly separate confirmed facts, reasonable interpretations, and open questions. Do not claim a link or practice was tested if it was not.

## Deliverables

Create one dated audit report under:

`projects/developer_onboarding/summaries/2026-12-16-DEVELOPER-ONBOARDING-AUDIT.md`

The report should include:
1. Repository state, branches, history, and content inventory.
2. Branch comparison and inherited Notre Dame material, including upstream-source discovery and comparison where accessible.
3. Content classification and retention recommendations.
4. Broken/obsolete links and suggested authoritative replacements.
5. Private references requiring authorized review.
6. Current WVU practices verified, with evidence and scope limitations.
7. Open questions requiring owner/team/DevOps confirmation.
8. Junior developer onboarding knowledge/access gap inventory.
9. Peer-institution and Samvera community documentation comparison, including adaptable patterns and cautions.\n10. Recommended next steps, ordered by dependency and importance.

Do not create the summaries directory or report until the audit is dispatched and performed.

## Acceptance criteria

- [ ] Audit covers the default branch and all relevant branches, not just the README.
- [ ] Repository structure and recent history are recorded with source evidence.
- [ ] Useful historical/institutional material is distinguished from obsolete instructions.
- [ ] External links are classified with evidence; uncertain links are not called broken.
- [ ] Private references are identified without disclosing inaccessible or restricted contents.
- [ ] Current WVU practices are supported by current sources or explicitly marked unverified.
- [ ] Cross-application practices are not generalized without evidence.\n- [ ] A representative sample of Samvera adopter documentation and the Samvera community's developer documentation model has been reviewed, with source dates and limitations recorded.\n- [ ] Recommendations distinguish reusable documentation patterns from institution-specific technical practices.
- [ ] Junior developer knowledge/access needs are identified without prematurely designing the full curriculum.
- [ ] No source repository files, branches, settings, or content have been changed.
- [ ] No implementation tasks have been created and this task has not been promoted.

## Dependencies and related work

**Blocked by:** Owner review and dispatch of this draft.  
**Blocks:** Any substantive rewrite of onboarding documentation or detailed junior developer training plan.  
**Related:** Future WVU workflow and repository-maintenance guidance should be consulted where relevant, but this audit remains focused on the onboarding source and the evidence needed to refresh it.

## Git and source-repository handling

This task does not implement application code and does not require a feature branch in the source repository. All inspection of `wvulibraries/developer_onboarding` must be read-only. Do not commit or push to that repository.

Changes to this `agent-tasks` project are task-tracking documentation only and must follow the shared repository's normal authorization and commit/push rules.

## Progress / Resume

- **Done so far:** Project created; initial public README and branch list inspected. Planning research identified Samvera community documentation and peer-institution examples to include in the audit, including UVic Libraries' Vault, UNC's Carolina Digital Repository, Northwestern's Arch, and Emory's Hyrax work.
- **Next step:** Owner/reviewer review of this draft, then authorized read-only audit.
- **Last verified fact:** WVU repository metadata identifies it as a non-fork GitHub repository with default branch `master`; its README explicitly says its content was forked from Notre Dame's Hesburgh Library and links to `ndlib/developer_onboarding`. The linked upstream URL currently returned GitHub API 404 during planning, so its present location/status is unresolved. WVU's repository exposes `master`, `adding-process-document`, and `adding-ruby-resources`; default README contains historical tool and Hydra references.
- **Owning session:** Planning / project setup.
