---
status: draft
resume: false
priority: HIGH
type: investigation
system_domain: LEGACY_HYDRA_RUNTIME
mvp_alignment: MIGRATION_SUPPORT_AND_APPLICATION_STABILITY
local_worker_safe: false
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**  
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: WVU Hydra Maintenance — Cross-Collection Runtime Audit
Task: <agent-tasks>/projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-CROSS-COLLECTION-FEDORA-SOLR-COMPOSE-AUDIT.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-CROSS-COLLECTION-FEDORA-SOLR-COMPOSE-AUDIT.md
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-CROSS-COLLECTION-FEDORA-SOLR-COMPOSE-AUDIT.md
     If the source is not tracked, stage the source first:
       git add projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-CROSS-COLLECTION-FEDORA-SOLR-COMPOSE-AUDIT.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-CROSS-COLLECTION-FEDORA-SOLR-COMPOSE-AUDIT.md \
              projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-CROSS-COLLECTION-FEDORA-SOLR-COMPOSE-AUDIT.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-CROSS-COLLECTION-FEDORA-SOLR-COMPOSE-AUDIT.md
       test ! -e projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-CROSS-COLLECTION-FEDORA-SOLR-COMPOSE-AUDIT.md && test -f projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-CROSS-COLLECTION-FEDORA-SOLR-COMPOSE-AUDIT.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/wvu_hydra_maintenance/tasks -name "2026-12-17-HIGH-MAINTENANCE-CROSS-COLLECTION-FEDORA-SOLR-COMPOSE-AUDIT.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/wvu_hydra_maintenance/README.md
  3. <agent-tasks>/projects/wvu_hydra_maintenance/SESSION_GUIDANCE.md (if the project has one)
  4. Read the shared WVU Hydra Maintenance README and relevant reports when this is a shared-maintenance task.
  5. Read the task file and inspect the application repositories directly before acting.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.

Closeout: follow SESSION_CLOSEOUT.md only.
```

**IMPORTANT: Do not modify or abbreviate the text above.**  
Copy it exactly as-is when dispatching this task to an agent.  
This is the startup contract — every element is required.

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the task sections below.

## 🟡 DRAFT STATUS NOTE

This task is a draft awaiting independent review and human final review. It is not approved for implementation or dispatch.

**Current state:** `tasks/backlog/drafts/`
**Next step:** Independent review → human final review → designated final checker → promotion on PASS.
**Do not implement** until the task is promoted to the approved backlog and explicitly dispatched.

## Objective

Perform a read-only, evidence-based cross-collection audit of Fedora repository persistence, Fedora healthchecks, and Solr core data persistence across WVU's active legacy Hydra collections and related applications. Determine which Compose/runtime patterns are genuinely shared, which differences are application-specific, and which findings warrant separate application-level remediation tasks.

The Storer comparison is the trigger for this broader audit, not proof that other applications share the same defects. The completed Folklife configuration and the other aligned Hydra Heads provide comparison evidence, not a universal template.

## Application inventory and audit boundaries

The known WVU application inventory is:

| Application | Repository | Audit treatment |
|---|---|---|
| Folklife | `hydra_folklife` | Primary recent working reference; verify its actual implementation and runtime. |
| PEC | `hydra-pec` | Aligned/reference application; independently verify actual configuration. |
| WVCP | `hydra-wvcp` | Aligned/reference application; independently verify actual configuration. |
| Storer | `hydra-storer` | Trigger application; investigate all three reported findings. |
| Strother | `hydra_strother` | Aligned/reference application; independently verify actual configuration. |
| USS West Virginia | `hydra-usswv` | Remaining Ruby/Fedora alignment work; audit Compose/runtime concerns without duplicating or taking over its existing task. |
| ORCID / OpenReg | `hydra_orcid` | Remaining Ruby/Fedora alignment work; preserve its hybrid metadata/media architecture and avoid duplicating its existing task. |
| ACDA | `hydra_acda_portal_public` | Separate architecture/transition. Verify whether Fedora remains in the current target architecture; audit Solr only if it remains part of the deployed/current design. Do not assume Fedora applies or reintroduce it. |

The five applications Folklife, PEC, WVCP, Storer, and Strother form the regular Hydra Head comparison set. USSWV and ORCID remain separate application-alignment work. ACDA is distinct and must be evaluated according to its standalone Blacklight transition and PostgreSQL architecture.

## Trigger findings from Storer (unverified until audited)

Qwen's 2026-12-17 comparison reported:

1. **Fedora development mounts:** Storer mounts `./data/logs/fcrepo:/usr/local/tomcat/logs` and `fcrepo:/usr/local/tomcat/fcrepo-home`; Folklife development mounts only `fcrepo:/usr/local/tomcat/fcrepo-home`.
2. **Fedora production mount:** Storer reportedly mounts `fcrepo:/data:cached`; Folklife production reportedly mounts `./data/fcrepo:/usr/local/tomcat/fcrepo-home`. This may be a serious path mismatch for the Fedora 7 Tomcat 10 image, but must be verified against the exact image, effective Fedora home/data directory, and runtime.
3. **Fedora healthchecks:** Storer development uses an authenticated curl to `/fcrepo/rest/`; Storer production uses `curl -f` to `/fcrepo/rest/`; Folklife uses `curl -f` to `/fcrepo`. Endpoint, authentication, readiness semantics, and credentials must be evaluated independently.
4. **Solr data mounts:** Storer uses `./data/solr:/var/solr` in both Compose files; Folklife reportedly uses core-specific paths under `/var/solr/data/hydra_dev/data`. This alone does not demonstrate a defect.

These statements are comparison leads only. Re-read the current files and verify each fact.

## Required investigation

1. **Establish inventory and scope.** Verify the eight repositories listed above, their exact local checkout paths, current branches, working-tree state, remotes, relevant commits, and the actual development/production Compose filenames. Do not assume a local path. Record unavailable/private repositories as unverified rather than silently excluding them.
2. **Inspect shared references first.** Examine the actual Folklife implementation and the corresponding PEC, WVCP, and Strother files. Identify which configurations are genuinely shared and which are distinct. Compare against Storer, USSWV, and ORCID. For ACDA, establish the current transition state and whether Fedora has actually been removed from its current architecture.
3. **Fedora repository persistence (where Fedora is present).** For each applicable application and each environment, establish the exact Fedora image/tag, Tomcat layout, effective Fedora home/repository data directory, configured repository path, host source, container mount target, named-volume/bind-mount identity, and whether the persistent mount covers the actual data. Inspect Dockerfiles, image metadata/configuration, Fedora properties, Compose overrides, environment, and already-running containers using read-only methods where available. Do not infer the path from Folklife or from a conventional image layout.
4. **Fedora healthchecks (where Fedora is present).** Compare development and production independently. Verify context path, endpoint semantics, authentication requirements, curl/tool availability, secret handling, retry/start-period/timeout settings, and whether the check represents meaningful service readiness rather than merely an open HTTP port. Preserve legitimate app-specific differences.
5. **Solr persistence (where Solr is present).** Establish Solr image/version, Solr home, startup scripts, core names, `core.properties`, effective `dataDir`, environment overrides, host/container mount mapping, and whether all active core index data is covered by persistent storage. Distinguish mounting all of `/var/solr` from mounting a core-specific directory; neither is inherently correct without the effective configuration. Include ACDA only if Solr remains in its actual architecture.
6. **Check runtime evidence.** Where the relevant services are already running, inspect container image IDs, mounts, environment (without exposing secrets), health status, and relevant logs read-only. Do not start, stop, restart, recreate, rebuild, or tear down containers or volumes. If runtime evidence is unavailable, label the conclusion as repository-only and identify the verification still needed.
7. **Classify findings.** For each application and concern, record one of: verified correct; verified defect; intentional/application-specific difference; not applicable; or unable to verify. Include evidence, impact, environment (dev/prod), confidence, and recommended next action.
8. **Create bounded follow-up tasks only for verified defects.** Do not create speculative fixes. Each follow-up must target one application and one coherent concern, state exact files/paths only when verified, include preservation safeguards, and remain in that application's draft queue. Do not duplicate the existing USSWV/ORCID Ruby/Fedora tasks or broaden them into this audit.
9. **Update shared inventory/gotchas documentation.** Capture reusable lessons about effective Fedora paths, healthcheck semantics, Solr core data paths, and evidence requirements in the WVU Hydra Maintenance shared reports/inventory. Do not put these cross-project lessons into global guardrails unless they are genuinely universal operational rules.
10. **Produce a clear handoff.** Summarize verified defects, safe-to-retain differences, unverified runtime questions, newly created application-specific drafts, and the recommended dispatch order. Do not implement application changes.

## Safety and scope guardrails

- This is a read-only investigation and task-planning assignment. No application code or Compose configuration may be changed.
- No container lifecycle operations, image pulls/builds, volume changes, Fedora repository modifications, Solr index changes, data copies/moves, or destructive operations.
- No production changes, deployments, shared-VM changes, commits, pushes, or branch/ref changes in application repositories.
- Do not expose credentials, tokens, passwords, or secret environment values in reports. Record only whether authentication is required and the safe mechanism used.
- Do not assume the eight applications share identical Dockerfiles, Compose structures, Fedora images, Solr cores, storage conventions, or deployment topology.
- Keep legacy application work limited to operational continuity and migration support for WVU Knapsack (Hyku); no broad modernization.
- Respect existing application-specific tasks. In particular, ORCID's metadata/media handling and USSWV's current Ruby/Fedora alignment scope must remain intact.
- Do not treat ACDA as a Fedora application unless the current architecture proves Fedora is still present. Its standalone Blacklight/PostgreSQL direction is distinct.
- Use the project's established local paths and agent-specific review workflow; do not assume external reviewers can access private repositories.

## Required report

Create a dated report at:

`projects/wvu_hydra_maintenance/reports/2026-12-17-CROSS-COLLECTION-FEDORA-SOLR-COMPOSE-AUDIT.md`

The report must include:

- Inventory and exact repository/branch/commit evidence.
- A per-application matrix for Fedora persistence, Fedora healthchecks, and Solr persistence, with dev/prod distinctions.
- Effective image tags, mount sources/targets, Fedora repository paths, Solr home/core/dataDir paths, and healthcheck endpoint/auth/readiness findings where applicable.
- Explicit status and evidence classification for every application/concern.
- Differences that are intentional and should not be normalized.
- Runtime checks performed and unavailable checks.
- Verified defects and narrowly scoped follow-up draft tasks created.
- Risks, unresolved questions, and a recommended sequence for remediation.
- A short reusable lessons section for future Hydra application maintenance.

## Acceptance criteria

- [ ] All eight known applications are accounted for; any inaccessible repository is explicitly marked unverified with reason.
- [ ] The five regular Hydra Head reference applications are compared without assuming configuration identity.
- [ ] USSWV and ORCID are included without duplicating or taking over their existing Ruby/Fedora alignment tasks.
- [ ] ACDA's actual architecture is verified; Fedora is marked not applicable only when evidence supports that conclusion, and Solr is assessed only if applicable.
- [ ] Fedora persistence is evaluated against each application's effective repository data directory, not merely the mount destination's appearance.
- [ ] Fedora healthchecks are evaluated independently for endpoint, authentication, readiness semantics, and safe credential handling.
- [ ] Solr persistence is evaluated against actual active core data directories and not judged solely by broad versus core-specific mount style.
- [ ] Development and production findings are distinguished for every applicable service.
- [ ] Each finding is classified with evidence and confidence; assumptions and repository-only conclusions are clearly labeled.
- [ ] No application configuration, data, containers, volumes, production services, branches, or deployments are changed.
- [ ] Follow-up drafts are created only for verified defects, remain application-specific, and do not duplicate existing tasks.
- [ ] The shared report and reusable lessons are saved in the documented project locations.
- [ ] The final handoff recommends a safe, evidence-based remediation order.

## Dependencies and coordination

**Blocked by:** none.

**Blocks:** Application-specific remediation arising from the three Storer comparison findings should wait for this audit's verified evidence. Existing USSWV and ORCID tasks may continue only within their already-approved application-specific scopes; coordinate findings rather than silently changing their scope.

**Related draft tasks:**
- `2026-12-17-HIGH-MAINTENANCE-STORER-FCREPO-PERSISTENCE-MOUNT-ALIGNMENT.md`
- `2026-12-17-MEDIUM-MAINTENANCE-STORER-FCREPO-HEALTHCHECK-ALIGNMENT.md`
- `2026-12-17-MEDIUM-MAINTENANCE-STORER-SOLR-DATA-VOLUME-VERIFICATION.md`
- Existing USSWV and ORCID Ruby/Fedora alignment tasks.

## Task Readiness Checklist

The final checker must verify this task against the current shared project inventory and all related task records.

- [ ] Agent Dispatch Interface is complete and points to the correct draft and active paths.
- [ ] The eight-application inventory and each application's treatment are accurate.
- [ ] Existing active/draft application tasks have been checked for overlap and dependencies.
- [ ] ACDA's distinct architecture and Fedora applicability are accurately bounded.
- [ ] All requested checks are read-only and safe for shared/production environments.
- [ ] Report destination and naming convention match the project structure.
- [ ] Follow-up task creation is limited to verified defects and does not duplicate existing tasks.
- [ ] Acceptance criteria are measurable and cover all three concern areas.
- [ ] Required independent technical/specification and Git-aware/repository review coverage is complete.
- [ ] No unsupported assumptions or unresolved placeholders remain.

## Progress / Resume

- **Done so far:** Qwen compared Storer and Folklife development/production Compose configurations and identified potential Fedora mount, healthcheck, and Solr persistence differences.
- **Next step:** Independent review of this shared audit draft, then human review and authorized final readiness check.
- **Last verified inventory:** Eight known applications: Folklife, PEC, WVCP, Storer, Strother, USSWV, ORCID, and ACDA. Confirm current repositories and states during execution.
- **Application changes:** none authorized.
- **Owning session:** WVU Hydra maintenance planning.

## Completion report

To be completed by the investigation agent.

- **Report path:**
- **Repositories and revisions inspected:**
- **Per-application findings:**
- **Verified defects and follow-up drafts:**
- **Unverified runtime checks:**
- **Recommended remediation order:**
- **Safety confirmation (no application/runtime changes):**
