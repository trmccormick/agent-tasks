# WVU Hydra Wiki and Dependency Baseline — Task Build Handoff

**Date:** 2026-12-18  
**Repository:** `trmccormick/agent-tasks`  
**Branch:** `main`  
**State:** Nine new task drafts created; none promoted or dispatched.

## Created drafts

### Coordination

- `tasks/backlog/drafts/2026-12-18-HIGH-DOCUMENTATION-WVU-HYDRA-WIKI-AND-DEPENDENCY-BASELINE-COORDINATION.md`

### Application work

- `tasks/backlog/drafts/2026-12-18-HIGH-DOCUMENTATION-FOLKLIFE-WIKI-AND-DEPENDENCY-BASELINE.md`
- `tasks/backlog/drafts/2026-12-18-MEDIUM-DOCUMENTATION-PEC-WIKI-AND-DEPENDENCY-BASELINE.md`
- `tasks/backlog/drafts/2026-12-18-MEDIUM-DOCUMENTATION-WVCP-WIKI-AND-DEPENDENCY-BASELINE.md`
- `tasks/backlog/drafts/2026-12-18-HIGH-DOCUMENTATION-STORER-WIKI-AND-DEPENDENCY-BASELINE.md`
- `tasks/backlog/drafts/2026-12-18-MEDIUM-DOCUMENTATION-STROTHER-WIKI-AND-DEPENDENCY-BASELINE.md`
- `tasks/backlog/drafts/2026-12-18-HIGH-DOCUMENTATION-ACDA-WIKI-AND-DEPENDENCY-BASELINE.md`
- `tasks/backlog/drafts/2026-12-18-HIGH-DOCUMENTATION-USSWV-WIKI-AND-DEPENDENCY-BASELINE.md`
- `tasks/backlog/drafts/2026-12-18-HIGH-DOCUMENTATION-ORCID-WIKI-AND-DEPENDENCY-BASELINE.md`

The coordination task links all eight child drafts and defines the sequencing: reconcile the active cohort and existing work first, dispatch app-specific wiki/dependency baselines second, then synthesize and refresh the shared inventory/README.

## Build validation

**Agent Dispatch Interface: PASS** for all nine drafts.

Validation method:
- Read the current canonical interface from root `TASK_TEMPLATE.md`.
- Compared each task's complete interface against the canonical block after only the documented substitutions for project name, project path, backlog folder (`current`), and filename stem.
- Verified the resulting Task path and Step 0 lifecycle paths use the promoted `backlog/current/` location and the correct single `.md` suffix.
- Verified all nine tasks remain `status: draft`.
- Verified the seven non-ACDA app-specific tasks contain no Bulkrax references; Bulkrax appears only in the ACDA task and the cross-application coordination context.

## Scope decisions captured

- Candidate active cohort remains the eight applications listed in the December 17 shared project README; Phase 0 requires refreshing that list before dispatch.
- `hydra_acda_portal` is separately listed in the older repository inventory and is not silently added to the eight-app task set. The coordination task requires its current status and relationship to `hydra_acda_portal_public` to be reconciled.
- ACDA's public repository README and `docs/wiki/README.md` were accessible and confirm an existing, substantial wiki. The ACDA task audits and reconciles existing documentation rather than creating a duplicate.
- The other application repositories were not independently inspected through the connected GitHub access in this build session. Their tasks require local repository preflight and create the wiki only if it is absent.
- Existing Storer drafts, the USSWV Ruby/Fedora alignment draft, and the active ORCID task are explicitly preserved and must not be duplicated or taken over.
- No application repository was modified. No runtime, dependency, Compose, data, or production changes were made.

## Review and next steps

1. Human review of the coordination task and eight child drafts.
2. Independent review using the WVU/Samvera review sequence (Copilot, Perplexity, Gemini), iterating any revisions until GO.
3. Git-aware review for private application repositories where required.
4. Human final review, followed by the designated final readiness checker and promotion workflow.
5. Do not dispatch child tasks until the coordination task's Phase 0 has reconciled the application cohort and task ownership.

All nine task drafts are committed on `agent-tasks/main`; this handoff is a build record, not an approval to promote or dispatch.
