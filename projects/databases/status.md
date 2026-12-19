# WVU Libraries Databases — Project Status
**Last reviewed:** 2026-12-03

## Current state

| Line | Known state | Guardrail |
|---|---|---|
| `main` | Rails 5 production | Leave unchanged |
| `develop` | Rails 7 development; head `a958b9b`; Ruby 3.4.13 changes pushed | Current review target |
| `rails8-upgrade` | Seven commits ahead / one behind `develop`; contains Rails 7.2 → 8.0 work | Review separately; no merge decision |
| `rails7-circleci-test` | Old remote ref remains at `a5f2941` | Retain until Dev VM transition is confirmed |

The local `develop` branch was pushed successfully. DevOps will switch/rebuild the Dev VM against `develop`; rebuild verification is pending.

## Verified local work (2026-12-03)

- Dockerfile and Gemfile on `develop` declare Ruby 3.4.13; Gemfile.lock was refreshed.
- User reports the local development setup booted normally.
- `scripts/setup.sh` created development and test databases and seeded 56 subjects; it reported zero database-subject associations.
- Local Git output showed untracked `notes.txt`; it was left untouched.

## Review reset

All four former active tasks and all three backlog tasks were moved intact to `tasks/review/`. Nothing was marked complete or dispatched. Review the records against current code, branch history, CI, and Dev VM behavior before deciding whether to retire, revise, or create replacement tasks.

A new review-only draft is available:
`tasks/drafts/2026-12-03-HIGH-wiki-and-branch-state-review.md`

## Immediate sequence

1. Review the Databases GitHub Wiki and repository documentation against current code and verified runtime evidence.
2. Review `develop`, `main`, `rails8-upgrade`, and the remaining Rails 7 branches; establish what modernization work is complete, unmerged, superseded, or unfinished.
3. Review and disposition the seven records in `tasks/review/`.
4. Update `README.md`, this status, and `NEEDS_REVIEW.md` from findings.
5. Draft fresh, narrowly scoped implementation tasks based on confirmed gaps. Do not dispatch until approved.

## Boundaries

- No changes to Rails 5 production `main`.
- No branch deletion or merge as part of review.
- No assumption that Rails 8 handoff claims are verified without checking workflow/test evidence.
- No assumption that the planned Bootstrap offcanvas replacement happened: current `develop` code still references Hiraku.
- Keep Dev VM rebuild and branch transition coordinated by DevOps.


## Cross-application deployment clarification — 2026-12-03

The owner has confirmed DevOps updated Library Directory and ACDA on both their development and production VMs. That confirmation does not include this separate Databases application or `databasesdev`. The historical MySQL `8.4.10` upgrade record refers to the Databases Rails 7 development branch/configuration; do not treat it as proof of the current Dev VM or production server version. Verify this application's own deployed branch, Ruby runtime, MySQL version, and Dev VM rebuild/transition with DevOps before changing its release plan.

## Databases version and frontend handoff update — 2026-12-18

The owner provided the following status update; these are reported project facts and have not been independently re-verified in this status edit:

- **Rails 5:** The standalone Databases application is currently running in production on Rails 5. It is deprecated and must be replaced; retirement remains an explicit outcome.
- **Rails 7:** A Rails 7 version is available on the VM for testing. Frontend/database changes remain outstanding with the frontend developers. Track their completion as a dependency; this is not currently hands-on implementation work for the application-maintenance effort.
- **Rails 8:** A Rails 8 version is also on the VM for testing and is close, but has not yet been fully checked out/validated. The prop shaft update has already been completed on the Rails 8 branch.
- **Planned handoff:** Once the Rails 7 frontend changes are complete, bring those changes into the Rails 8 branch, then work with the frontend team to polish and validate the Rails 8 interface.
- **Release direction:** Evaluate Rails 8 for production readiness after the frontend handoff and joint polish. Rails 5 remains in production until a replacement is ready; do not infer that Rails 8 is approved for release yet.

### Tracking implications

1. Keep Databases monitored while the frontend team completes its Rails 7 work; track the handoff as an external dependency.
2. Preserve the existing Rails 8 prop shaft work. Do not restart or replace that work when incorporating the Rails 7 frontend changes.
3. After the handoff, coordinate interface polish and validation with the frontend team, then assess Rails 8 release readiness.
4. Keep Rails 5 production retirement visible as a required follow-through item.

This update records the owner's status report; it does not claim that the Rails 7 frontend work, Rails 8 validation, integration, or production release has been completed.

