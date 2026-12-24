# Storer Hydra Head - Project Coordination

**Repository:** github.com:wvulibraries/hydra-storer.git  
**Implementation Branch:** `develop`  
**Status:** Ruby 3.4.13 implementation complete; user confirms updated site is running and replacing the older version. Wiki first draft complete. Independent review and documentation closeout deferred until after the user's two-week vacation.

## Completed

- [x] Ruby 3.4.13 implementation on `develop`, created from `rails_7_fcrepo_6_solr_9`
- [x] Added `mutex_m` and `base64` compatibility gems
- [x] Updated `Dockerfile` and `Dockerfile.dev`
- [x] Changes committed and pushed (`83d1493`)
- [x] User-confirmed updated site is running in place of the older version
- [x] First draft of the application wiki completed

## Deferred Until After Vacation

- [ ] Independent review of the `develop` implementation and final dependency lockfile
- [ ] Reconcile and retain Docker build, service-health, and catalog verification evidence
- [ ] Review and finalize `docs/wiki/`; verify root README links to the wiki index
- [ ] Add the Storer Ruby/runtime changelog entry
- [ ] Update final handoff with review findings and evidence
- [ ] Branch promotion/renaming and consolidation (explicitly deferred; do not alter `main` or rename the Rails 5 branch now)

## Related WVU Hydra Remediation

Storer was the remaining standard photographic Fedora collection in the Ruby security-remediation sequence. The implementation uses the established peer-application pattern; do not broaden the work into redesign or unrelated infrastructure changes.

## References

- Implementation task: `tasks/completed/2026-12-23-HIGH-MAINTENANCE-STORER-RUBY-3.4.13-UPGRADE.md`
- Handoff: `summaries/HANDOFF-2026-12-23.md`
- Ruby reference implementation: `hydra-usswv`
