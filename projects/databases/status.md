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
