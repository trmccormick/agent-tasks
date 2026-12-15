# Planning closeout — 2026-12-15

## Session scope
Planning and coordination across WVU Knapsack, ACDA, retiring Hydra Head maintenance, and GalaxyGame. This is a planning handoff, not an implementation report.

## Decisions confirmed
- Save formal handoffs in this repository, one per project touched, at projects/<project>/handoffs/<agent>/<date>-<type>-CLOSEOUT.md. This session uses chatgpt-free-web. Sort handoffs by agent directory.
- Do not treat a ZIP or chat summary as a substitute for repository handoffs. A ZIP may be a convenience copy only.
- Stale files are a recurring risk. Verify current branches, commits, submodule gitlinks, deployed state, and document dates before treating recorded facts as current; label historical claims and unresolved discrepancies.
- WVU Knapsack needs substantial, maintained developer documentation and onboarding material.
- Hydra Head sites being retired do not need new wikis. Keep only operational maintenance and migration notes.
- ACDA is an exception: retain and update its existing documentation because it has distinct architecture and migration decisions.
- The Hydra maintenance automation effort is a separate project to scope with the owner; read-only cross-site inventory is authorized, but do not create/promote tasks or modify application repositories without further approval.

## Repository evidence checked
- The agent-tasks closeout guidance specifies per-project handoffs under handoffs/<agent>/ and requires the planning agent to update status headers to point to the handoff.
- Public repositories confirmed accessible: notch8/hyku_knapsack, wvulibraries/wvu_knapsack, and wvulibraries/hydra_acda_portal_public.
- Recent commit inspected in notch8/hyku_knapsack: 23decbc7f1014678e9286233974bb8d2c1225a09 (2026-09-01), Fedora-free Knapsack work. This is evidence of a Notch8-held change, not proof of WVU deployment or current version alignment.
- Recent WVU parent commit inspected: ad1613df15886b3ac985c21ac0f7fd502175dd5c (2026-11-17), documenting Gemfile.lock preservation during 7.2 upgrade testing. This is historical repo evidence; verify current checkout and VM state.
- Recent ACDA main-repository commit inspected: 407f71d8d2f2aa753f32ef6dcafc3a6818a781f8 (2026-12-14), Puma worker/preload and robots.txt changes. This confirms recent activity on the public repository, not production deployment.

## Open work / tomorrow
1. Review the still-running Qwen assignment before changing any GalaxyGame task state; do not duplicate, move, or close its task.
2. Reconcile WVU Knapsack parent repo, hyrax-webapp submodule gitlink, Notch8 repo/branch, development VM, and production/deployed versions. Record exact SHAs and dates.
3. Continue the Knapsack wiki as a first-class workstream: architecture, repo/submodule boundaries, local development, environments, WVU customizations, data/search, deployment, upgrades, and operations. Reconcile old status before carrying it forward.
4. Reconcile ACDA current main/develop state, existing maintenance work, feature/postgres-migration status, and Bulkrax options. Keep deployed reality distinct from proposed migration.
5. Scope the Hydra maintenance automation project using the two recently updated Hydra Head sites as precedents and include ACDA's current Hydra baseline. No new Hydra Head wikis.

## Boundaries
- No application repository changes, deployments, task promotions, commits, or pushes were performed by this planning session.
- Qwen's running work remains untouched; its state is still running/reported, not independently rechecked after this closeout.
- Prior project status files are known to be stale (Knapsack status dated 2026-11-05; ACDA status dated 2026-12-03). Treat their contents as historical leads until revalidated.

## Resume instructions
Read this handoff first, then the relevant project handoff(s), project SESSION_GUIDANCE.md, status.md, NEEDS_REVIEW.md, and active task before taking action. Verify current GitHub and VM state before asserting version or deployment status.