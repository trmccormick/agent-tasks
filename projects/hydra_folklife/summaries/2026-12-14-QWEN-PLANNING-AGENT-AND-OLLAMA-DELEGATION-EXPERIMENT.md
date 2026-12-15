# Qwen Planning-Agent and Local Ollama Delegation Experiment

**Date:** 2026-12-14  
**Project:** hydra_folklife  
**Purpose:** Record the read-only planning-agent experiment and its initial review findings for independent Claude review.  
**Status:** Experiment completed; proposal review/corrections remain separate from implementation authorization.

## Assignment and source task

Qwen was given the approved read-only investigation task:

projects/hydra_folklife/tasks/backlog/current/2026-12-14-READ-ONLY-HYDRA-RUNTIME-SETUP-COMPARISON.md

The investigation compared the local development/testing setup for Hydra Folklife (target), Hydra-PEC (primary technical reference), Hydra-WVCP, and Hydra Strother.

The task explicitly prohibited application-repository changes, dependency installation or updates, lockfile generation, Docker builds/startup, repository metadata changes, and edits or lifecycle changes in agent-tasks.

## Observed execution

- **Planning agent:** Qwen.
- **Delegation mechanism reported:** local OllamaExecutor.
- **Delegated scope:** inspection/comparison across the four local repositories.
- **Planner activity:** Qwen synthesized the delegated investigation and performed its own cross-checks of the findings.
- **User-reported result:** the user supplied Qwen's completed read-only comparison report in the conversation on 2026-12-14. The user characterized this as a successful test of Qwen acting as a planning agent: investigate, delegate to local Ollama, synthesize, and submit the result for review.
- **Repository safety outcome:** Qwen reported no repository changes; the user-provided result likewise described the work as read-only. No implementation was performed as part of this experiment.

**Evidence limitation:** The complete pasted comparison report and raw OllamaExecutor invocation/output transcript are not reproduced in this durable record. This record preserves the execution facts and review findings available from the conversation context; it does not invent repository paths, branch names, HEAD SHAs, line numbers, subagent identities beyond the reported OllamaExecutor, or exact command output. Claude should inspect the original Qwen report/transcript if it is available in the local session artifacts before treating detailed repository-specific claims as independently verified.

## Initial proposal review

A subsequent Claude review examined Qwen's proposed Folklife modernization direction. Claude considered the proposal substantially improved but identified corrections required before it could be treated as a sound implementation plan:

1. **Gemfile.lock:** Include the tracked hydra/Gemfile.lock in the proposed scope where repository evidence shows it is tracked and requires a change. Do not assume lockfile tracking behavior; verify it directly in Folklife.
2. **JEMALLOC:** Resolve the internal contradiction in the proposal's JEMALLOC requirement and verification approach. The final plan must state one consistent expected runtime behavior and verify it in the actual long-running Rails/Ruby process, not infer success from package presence or linker configuration alone.
3. **Separate rationales:** Distinguish the rationale for the Ruby/runtime upgrade from the rationale for the Fedora 7 local-container alignment. They are separate compatibility/security decisions and should not be conflated.
4. **Fedora 7 validation:** Include a direct local validation of the Fedora 7 service/configuration used by Folklife. Do not rely only on peer configuration or a generic application boot check.
5. **No premature commit:** Keep proposed changes uncommitted. The user intends to inspect and test the changes before any commit. The experiment and proposal review do not authorize implementation, commits, or pushes.

These are Claude's reported review findings, not claims that the corrections have since been implemented or independently verified.

## Assessment of the Qwen experiment

**What the experiment supports:**
- Qwen can take a bounded, read-only multi-repository planning assignment.
- Qwen used the local OllamaExecutor delegation path for repository inspection, then synthesized and cross-checked the findings.
- The output was useful enough to inform a focused Folklife follow-on proposal and receive substantive review.

**What it does not establish:**
- That all subagent outputs were independently preserved in a durable, auditable artifact.
- That every repository identity, path, branch, HEAD SHA, working-tree state, and comparison claim has been independently re-verified by Claude.
- That Qwen can safely perform implementation, commit, push, branch management, or autonomous end-to-end task execution.
- That parallel execution occurred; do not infer concurrency merely from delegation.
- That the proposed Folklife changes are approved or ready to apply.

**Preliminary conclusion:** This was a useful, promising supervised planning-agent test. It provides evidence for Qwen-led investigation with local Ollama assistance, but does not by itself validate autonomous implementation or the broader dispatch/review/merge workflow. Preserve the human review and implementation gates.

## Related records

- Source investigation task: projects/hydra_folklife/tasks/backlog/current/2026-12-14-READ-ONLY-HYDRA-RUNTIME-SETUP-COMPARISON.md
- Follow-on maintenance draft: projects/hydra_folklife/tasks/backlog/drafts/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md
- Earlier Qwen/Copilot orchestration experiments (tests 2–6): projects/agent-tasks/summaries/2026-12-13-INTENT-APPROVED-TASK-DISPATCH-BRANCH-REVIEW-MERGE.md

## Requested Claude review

1. Review the Qwen planning/delegation approach and decide whether the observed evidence is sufficient to call this a successful supervised planning-agent experiment.
2. Inspect the original Qwen report and any available OllamaExecutor logs; identify what should be preserved to make delegation auditable.
3. Independently check the five proposal corrections above against the current maintenance draft and identify any remaining contradictions or omissions.
4. Keep the assessment limited to the experiment, evidence quality, and proposal readiness. Do not implement changes, edit application repositories, commit, push, or promote tasks.


## Retrospective task-lifecycle reconciliation (2026-12-15)

The source read-only comparison task was created directly in
`tasks/backlog/current/` and did not pass through the documented draft/review
and active lifecycle. The investigation was reported complete and informed
the follow-on Ruby/runtime alignment draft, but the full comparison report
and raw OllamaExecutor transcript were not preserved in this summary. The
coordinator has now moved the task record to `tasks/completed/` as an
explicitly documented lifecycle correction; this must not be read as evidence
of an earlier `active/` transition or review/promotion.

See
`projects/hydra_folklife/summaries/2026-12-15-READ-ONLY-HYDRA-RUNTIME-COMPARISON-CLOSEOUT.md`
for the retrospective evidence record, limitations, and exact commit history.
