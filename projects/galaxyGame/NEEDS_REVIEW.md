# Needs Review

**Purpose:** A short active queue of owner decisions and specific reviews that are waiting now. This is not a project diary, issue history, or a list of every known future improvement. **Active items at this checkpoint: 4.**

## What belongs here

- A decision the owner must make before a specific design or task can proceed.
- A concrete independent review or evidence check that is actually waiting.
- A newly discovered, source-backed discrepancy that has no canonical task/draft yet and needs a disposition.

## What does not belong here

- Completed work, closed review findings, or superseded tasks — move those intact to `archive/NEEDS_REVIEW_RESOLVED_YYYY-MM.md`.
- Work explicitly paused, deferred, or not awaiting review — move it intact to `archive/NEEDS_REVIEW_DEFERRED_YYYY-MM.md`.
- Implementation/research work already covered by a canonical task draft — update the draft and workstream README; do not duplicate its full scope here.
- Session logs, full code walkthroughs, test output, long historical context, or speculative fixes — keep those in dated summaries/handoffs or the task itself.
- A general backlog of possible improvements.

## Entry format

Each active item should be short:
- **Question / blocker:** the exact decision or review still needed.
- **Canonical context:** links to the wiki, existing draft/task, or source-backed report.
- **Next disposition:** the smallest next review or owner decision.

Do not append dated narrative addenda to an existing entry. Update the concise question when its state changes. When the item is resolved, deferred, or fully represented by a canonical draft, remove it from the active queue. Use a dated archive when the resolution/deferment history or unique context is worth preserving; do not archive stale wording solely for traceability.

## Maintenance

- Review existing drafts, completed/deprecated tasks, canonical wiki pages, and current source before retaining or adding an item.
- Reuse an existing draft when it already covers the work. Create a new draft only when a distinct bounded assignment is justified.
- Preserve historical evidence when moving entries to the dated archives.
- Before committing, inspect the diff and verify that every removed item has a canonical destination and every retained question remains actionable.
- Draft creation and review preparation do not authorize promotion, dispatch, or implementation.

## Editing rules

- Keep active entries concise and actionable. Use the structured fields above; include exact source branch/commit when reporting implementation evidence.
- Do not append dated narrative addenda to active entries. Update the concise question, evidence, owner-intent, draft-link, or next-disposition field only when its state changes.
- Preserve each source entry's complete text when moving it to an archive. Do not silently delete details or move fragments under another heading.
- When a legacy entry with a Status line is resolved, update only that Status line with the evidence-backed disposition, then move the complete entry unchanged to the resolved archive. For structured entries, update the next disposition before archiving.
- Deferred items are not resolved. Preserve their full text and reason in the deferred archive.
- Context entries may be removed from the active queue when their current actionable question is represented by a separate consolidated active item or canonical draft. Carry forward useful findings, decisions, links, and necessary provenance into the current record; preserve a verbatim copy only when it contains unique evidence or historical context worth retaining.
- A refreshed active item is a new current summary, not an in-place edit of stale wording. Remove the old active entry and append the refreshed item at the very end of the active queue. Link canonical drafts and carry forward useful information; do not create a verbatim archive copy solely to retain the old wording.
- Before committing, inspect the diff and verify every removed item has exactly one appropriate disposition: a refreshed active entry, a canonical task/wiki/workstream destination, or a dated archive when the item is resolved or deferred.
- When investigation produces a refreshed item that still needs later review, remove the stale original from the active queue and append the concise refreshed entry at the very end of the active entries in this file. Never leave the old and new versions active together or place the replacement beside the original. Carry forward useful findings, decisions, links, evidence, and necessary provenance into the refreshed entry or its canonical task/wiki/workstream destination. Do not make a separate archive copy solely to preserve the old wording.

---

## Escalation triggers — add an entry here when:

- Any file operation touches data/json-data/ or another gitignored path
  (wrong location, git add -f, revert of a move+tracking commit — this
  class of bug has hit 3 times, always needs a second check)
- A task is marked "complete" but the completion claim was not independently
  re-verified in the SAME session (e.g. you fixed something and inferred it
  works, but didn't re-run the actual test/rake/grep after the fix)
- A task's fix touches a system another already-completed task built
  assumptions on top of (cross-task dependency risk)
- Two research/design documents disagree about the same system
- You catch yourself repeating an identical action/output 3+ times without
  progress — stop, write an entry here, don't keep retrying

---

## Entry template

### [DATE] — [short question or blocker]

- **Question / blocker:** the exact decision or review still needed.
- **Current source evidence:** repository, branch/commit, and verified behavior; state access limits.
- **Canonical owner intent:** active wiki link or the precise owner decision still open.
- **Canonical draft:** one canonical task/workstream link, or `none` with a reason.
- **Next disposition:** the smallest next independent review, evidence check, or owner decision.

---

## Current entries

### 2027-01-01 — Luna P1/P2 equipment and power-audit blocker

- **Question:** After the existing mounted-data power audit is reconciled, which P1/P2 equipment, printer-role, or solar-allocation decisions still require Tracy's approval?
- **Canonical context:** [Luna Mission and Capability Map README](tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/mission-capability-map/README.md); [Lunar ISRU and Remote Gas Operations](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/technical/lunar_isru_and_remote_gas_operations.md).
- **Next disposition:** Complete the existing audit against actual owner-local mounted files and return only unresolved owner choices. Do not duplicate the audit or modify mission JSON.

### 2027-01-01 — Sol JSON source-selection policy

- **Question:** Is the different `sol-complete` direct-seed path and `sol.json` identifier-lookup path intentional, or should one source-selection rule apply? Owner decision remains open.
- **Canonical context:** [StarSim world generation and population](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/astronomy/starsim_world_generation_and_population.md); current source-selection evidence is retained in the January 1 planning handoff.
- **Next disposition:** Obtain the source-selection decision, then reconcile actual local files before proposing any lookup, seed, fixture, or JSON change.

### 2027-01-01 — Missions V2 authoring and execution contract

- **Question:** Is the authoring-contract skeleton approved? Does batch `execute_tasks` remain supported alongside `run_next_task`, or is batch execution to be superseded/retired? Both owner choices remain open.
- **Canonical context:** `tasks/backlog/drafts/missions-v2-profile-loading/README.md`; `tasks/backlog/drafts/missions-v2-profile-loading/ENGINEV2-WORK-PLAN.md`; `summaries/2026-12-25-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md`.
- **Next disposition:** Record the authoring and API decisions. Reconcile selected local mission files before data-dependent loader work. Keep aggregate-results and plan-checker work held until API ownership is decided.

### 2027-01-01 — HLT Prototype mission sequence and local-data readiness

- **Question:** Reconcile the established Cape-to-Luna mission sequence with the current HLT Prototype manifest, craft blueprint, payload fit, and installed-battery data. Owner-established sequence: launch from Cape Canaveral; travel to and enter lunar orbit; release the satellite in lunar orbit; descend and land the HLT at the designated lunar location; initialize the named settlement and hand over cargo; then AI Manager owns post-landing equipment deployment and operations. The finite bootstrap ends at landing, named settlement, and cargo handoff; it does not pre-deploy the surface payload or build the settlement.
- **Canonical context:** [HLT Prototype Demonstration](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/hlt_prototype_demonstration.md); `tasks/backlog/drafts/03-hlt-prototype-launch/README.md`; `tasks/backlog/drafts/03-hlt-prototype-launch/backend-readiness/README.md`; `tasks/backlog/drafts/03-hlt-prototype-launch/bootstrap-and-manager-handoff/README.md`; existing manifest/fit and installed-battery drafts under `tasks/backlog/drafts/02-json-data-review/`.
- **Next disposition:** Keep the owner-established sequence in the canonical mission drafts; do not ask for an A/B/C flight-profile selection. Inspect the actual owner-local manifest, craft blueprint, operational-data files, and installed-battery files to establish whether the current configuration supports the sequence. Until inspected, manifest identity, physical fit, and installed-battery assumptions remain unconfirmed. No JSON, code, Rake, or test changes are authorized.
