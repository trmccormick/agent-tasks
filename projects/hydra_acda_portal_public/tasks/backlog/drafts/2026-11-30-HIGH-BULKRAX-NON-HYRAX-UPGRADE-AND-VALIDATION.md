---
status: draft
priority: HIGH
type: dependency-upgrade-and-validation
system_domain: BULKRAX_INTEGRATION
mvp_alignment: ACDA_IMPORT_EXPORT_RELIABILITY
local_worker_safe: false
---

# Draft Task: Update ACDA's Bulkrax Integration for the Non-Hyrax Path

**Project:** ACDA Portal — `hydra_acda_portal_public`  
**Created:** 2026-11-30  
**Status:** Draft — research and implementation task; do not dispatch until branch/current dependency state is reconfirmed.

## Objective

Move ACDA from its legacy Bulkrax pin to a supported upstream Bulkrax release containing the non-Hyrax fixes from LaRita Robinson's PR #1293, while preserving ACDA-specific import/export behavior.

## Background and exact upstream references

The work originated in the ACDA/Bulkrax issue discussed during Notch8 office hours over Slack on November 18, 2026. LaRita's Slack message to Tracy on November 19, 2026 was a direct follow-up and is the source for the subsequent work timeline. At 1:03 PM she said she had added non-Hyrax specs, non-Hyrax documentation, and commits that had existed only on the older branch to make moving to Bulkrax 10 more feasible. She explicitly said PR #1293 was **not merged yet** and that the work was coming. At 1:09 PM she sent the PR and guide links. PR #1293 was subsequently merged later on November 19 (merge commit `6041819e0ef2c34f04c7a831f1b291343503a012`).

- PR: https://github.com/samvera/bulkrax/pull/1293
- Guide: https://github.com/samvera/bulkrax/wiki/Using-Bulkrax-without-Hyrax
- PR #1293 is now represented in Bulkrax `main` (merged upstream after LaRita's 1:03 PM announcement that it was still unmerged).
- The message anticipated Bulkrax 10.1, but do not assume that release exists or is the correct target. Verify RubyGems and upstream tags at implementation time. RubyGems shows 10.0.1 was published November 9, 2026, while PR #1293 reached upstream main on November 19, 2026. Therefore 10.0.1 predates the PR merge and must not be presumed to contain those fixes; compare its source/tag with the PR commits. As of this task's creation, 10.0.1 is the latest published release.
- ACDA's reviewed migration branch pinned commit `1960bacc48fbb48c5d6f697a9849ddb1a823f867` from `hydra-rails-7-support`. Confirm the current target branch's actual Gemfile and lockfile before changing anything.

## Scope

1. Read the PR and the non-Hyrax guide.
2. Compare the exact ACDA Bulkrax pin against the first appropriate released version containing PR #1293.
3. Review ACDA's custom Bulkrax object factory and configuration against the guide.
4. Test CSV import and export without Hyrax.
5. Test ACDA-specific parent/child relationships, re-import/idempotency, configured multi-value split/join, missing-parent behavior, and collection-model configuration (where applicable).
6. Test ACDA-specific metadata mapping, permission mapping, identifier behavior, and attached-file handling.
7. Record any behavior not covered by upstream's non-Hyrax specs. Upstream coverage is limited to CSV work imports/exports and a stand-in object factory; it does not prove Fedora/Solr repository workflows or all parsers/file sets.
8. Upgrade only after compatibility evidence is recorded; update Gemfile and lockfile together.

## Guardrails

- ACDA is a standalone Rails application and is not Knapsack.
- Do not import Knapsack paths, deployment steps, dependency overrides, or application configuration into ACDA.
- Do not reintroduce Hyrax as a dependency merely to satisfy Bulkrax.
- Do not remove the non-Hyrax object factory in favor of a Hyrax factory.
- Do not assume an anticipated 10.1 release exists. Select a real released/tagged version after verifying its contents.
- Keep Bulkrax upgrade work separate from the ActiveFedora-to-ActiveRecord migration, while testing their interaction.

## Acceptance Criteria

- [ ] Current ACDA Bulkrax source, version, and pin are recorded from the implementation branch.
- [ ] PR #1293 changes are mapped to ACDA's integration points.
- [ ] Target release/tag is verified to contain the needed changes.
- [ ] Non-Hyrax import/export specs pass on ACDA's supported Rails/Ruby stack.
- [ ] ACDA-specific factory/configuration specs cover identifiers, relationships, multi-value fields, permissions, and re-import behavior.
- [ ] File/attachment behavior is tested against the actual repository adapter in use.
- [ ] Gemfile and lockfile are updated consistently, or a documented blocker explains why the old pin must remain.
- [ ] No Hyrax dependency is introduced.
- [ ] Results and any upstream gaps are documented in a synthesis report.

## Dependencies

Coordinate with the ActiveRecord model/factory test task. Do not dispatch concurrently with broad changes to the same factory or Gemfile.
