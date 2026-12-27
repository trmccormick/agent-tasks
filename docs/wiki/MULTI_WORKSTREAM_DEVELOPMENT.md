# Multi-Workstream Development Across Branches and Machines

**Scope:** Reusable workflow guidance for coordinating multiple independent development workstreams, potentially on different machines and with different agents, through the shared `agent-tasks` workspace.

**Status:** Established as a demonstrated working pattern; apply it only where the target project's branch policy supports the stated integration model. The project's own branch guidance and human authorization remain authoritative.

## 1. The core pattern

A project can make progress on more than one substantial thread at a time by creating separate workstream branches from a known integration baseline. Each workstream can be developed and validated independently, while an agent continues feature or repair work under the human's direction.

For projects that use `develop` as their shared integration branch, the pattern is:

```text
                         develop
                        /       \
             workstream A       workstream B
             (isolated)         (isolated)
                  |                  |
          focused development focused development
                  |                  |
          selective fixes can be propagated
                  \                  /
                   integration and validation
                             |
                          develop
```

The branch names and roles above are illustrative. Do not assume every repository has a `develop` branch; use the project's documented integration baseline.

The important separation is:
- **Workstreams** isolate different objectives and their changes.
- **Machines/environments** provide places to work and test; a machine is not itself a workstream or source of truth.
- **Agents** perform bounded work under the human's direction and the applicable task/project authority.
- **The integration branch** is where completed work is deliberately combined and validated.

## 2. Establish each workstream from a known baseline

Before starting a workstream:

1. Read the project's branch policy and relevant session guidance.
2. Verify the repository, working tree, branch tips, and intended integration target.
3. Identify the exact base branch and commit SHA.
4. Create a distinct workstream branch from that verified baseline.
5. Record the objective, owner/agent, scope, target files or components, dependencies, and validation expectations.
6. Identify shared files, data, services, and other resources that could create conflicts.

Do not create two branches from different or assumed baselines and then treat them as equivalent. Record the actual starting commit for each.

A workstream should have a coherent objective and a reviewable boundary. It need not correspond one-to-one with a single agent: an agent may work within a workstream, and multiple agents may contribute when ownership and write boundaries are explicit.

## 3. Work independently, share fixes deliberately

Independent workstreams do not need to wait for one another when their scopes and dependencies permit safe parallel progress.

When a fix from one workstream is useful in another:
- Inspect the change and its dependencies.
- Determine whether the receiving branch needs only that fix or also needs other commits/data changes.
- Choose an appropriate propagation method under project policy (for example, cherry-pick for a discrete change or merge when broader history integration is intended).
- Verify the resulting change on the receiving branch.
- Record the source commit and receiving branch so the fix is not unknowingly duplicated or lost during later integration.

Do not synchronize entire branches just because one contains a useful fix. A selective transfer can preserve isolation while allowing the workstreams to benefit from one another.

A workstream that is blocked can remain isolated while unrelated authorized work continues. Report dependencies and partial results accurately.

## 4. Keep code and required data baselines together

Some work depends on a particular version of structured data, configuration, generated assets, fixtures, or manifests as well as application code. In those cases, a code branch without its matching data baseline may produce failures that have already been resolved elsewhere—or misleadingly suggest a new regression.

For each affected workstream, record:
- which data/configuration revision or source is required;
- whether it is version-controlled, locally maintained, generated, or intentionally machine-specific;
- which code revision it is known to work with;
- which machines/environments have that baseline; and
- how the baseline will be reproduced or synchronized.

Before continuing work on another machine, establish whether it has the same required code and data baseline. Do not assume that pulling a branch also updates untracked, ignored, external, or machine-local data. Do not overwrite such data during a branch switch or merge without understanding its ownership and preservation requirements.

When one machine has the known-good combination, it can serve as the reference validation environment for that workstream. Record its exact code commit and data revision so the result is reproducible elsewhere.

## 5. Converge through the integration branch

When the workstreams are ready to combine:

1. Integrate each approved workstream through the project's normal review and human-authorization process.
2. Bring the latest approved integration baseline into any workstream that still needs final validation, using the project's chosen merge/rebase strategy.
3. Resolve conflicts on the workstream or designated integration branch without discarding unique work.
4. Confirm that required code and data baselines remain paired.
5. Run the relevant targeted and combined validation on the resulting state.
6. Verify the end-to-end behavior that motivated the workstreams, not only the individual unit-level fixes.
7. Integrate the validated result into the shared development branch only through the authorized process.

For a project using `develop`, this commonly means workstream branches are created from `develop`, independently advanced, and then brought back into `develop` after review. The exact merge order and whether workstreams first absorb the latest `develop` state depend on their dependencies and the project's branch policy.

A green test suite and a working end-to-end prototype are distinct forms of evidence. Record both when both are required.

## 6. Coordination and safety rules

- Do not have multiple agents or machines make concurrent writes to the same branch working tree or shared mutable resource unless the coordination plan explicitly makes that safe.
- Give each workstream clear ownership and disjoint write boundaries wherever practical.
- Treat shared databases, local data directories, generated files, and external services as potential coordination points even when Git branches are separate.
- Do not assume a branch merge carries all required local data with it.
- Do not force-push, reset, overwrite, or discard another workstream's commits or data to simplify convergence.
- Do not merge, release, deploy, or switch shared environments without the required human authorization.
- Preserve source commit references and verification evidence for fixes transferred between workstreams.
- If branch histories or data provenance are unclear, stop and establish the facts before synchronizing.

## 7. What this pattern enables

Used carefully, multi-workstream development allows the human to direct several strands of progress at once. Agents can continue feature development, investigation, and repair work in bounded areas while the human sets priorities, reviews decisions, and controls integration.

The benefits are practical:
- parallel progress without forcing every machine onto one linear sequence;
- isolation of unfinished work;
- reuse of fixes across workstreams as they become available;
- fewer false failures caused by stale code or mismatched data;
- deliberate convergence and combined validation; and
- a traceable path from independent work to an integrated, tested result.

The goal is not maximum branch count or agent count. It is independent progress where safe, selective collaboration where useful, and controlled integration at a known baseline.

## Related guidance

- [Git branching and integration workflows](GIT_BRANCHING_AND_INTEGRATION.md)
- [Canonical agent orchestration policy](../../rules/ORCHESTRATION.md)
- [Operational guardrails](../../rules/GUARDRAILS.md)
