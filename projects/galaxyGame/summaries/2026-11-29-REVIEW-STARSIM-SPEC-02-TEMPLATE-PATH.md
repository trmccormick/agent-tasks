DRAFT TASK REVIEW
Task Identification

- Task: 2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md
- Task path: projects/galaxyGame/tasks/drafts/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md (agent-tasks, trmccormick/agent-tasks)
- Project repository: trmccormick/galaxyGame, branch main
- Branch / revision reviewed: galaxyGame main. The application repo state was not inspected: [FILL IN: needs repo check].
- Review date: 2026-11-29
- Reviewer: Independent review agent (Perplexity). I did not author the draft; the draft's author line reads "Claude". The coordinator should record this as instance independence supplied by the prompt, since I cannot prove it.
- Package commit: 4d35b97 (as stated in the request; the files carry no commit marker I could check)
- Review type: Task-specification review only

## 1. Disposition

REVISE

Phase A passes on my reading. Phase B has three defects that can be fixed in place. They are small, but they could mislead the implementing agent or trigger a false stop. The core design is sound: it is one describe block with two examples, spec-only, with an expected failure and a non-vacuity example. After the listed fixes, the draft should be ready for Tracy. A re-check of only the listed items should be enough. This is not GO, and it does not approve backlog movement or dispatch.

## 2. Evidence Boundary

- Direct verification (this session): I read the three attached files in full: the draft, TASK_TEMPLATE.md and REVIEW_AGENT_GUIDE.md. I compared them by reading, not by running commands. I did not run the guide's placeholder grep (see Phase A). I cannot confirm that the three files came from the same commit. The prompt states 4d35b97 and the files carry no commit marker.
- Supplied evidence (not independently verified): The local agent's read-only verification covers four points: the private method call and constructor arguments, the string "atmosphere" key surviving deep_dup while a :atmosphere symbol is added later, no-argument rand calls becoming always-true, and none of them raising. Part 1's completion report says its spec passes 3 examples on 3 runs.
- Not verifiable here, all marked [FILL IN: needs repo check]:
  - the existence and contents of galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb
  - the key_collisions helper and its path format ($.atmosphere)
  - whether the shared setup defines generator, stubs load_terraformable_templates, and what it returns
  - the from_template key on planet hashes
  - the line references (about 558 and 642) in procedural_generator.rb
  - that generate_terrestrial_planets is private and takes (3, 'TEST-SYS')
  - how the generator calls rand (implicit receiver versus Kernel.rand or Random.rand)
  - Part 1's lifecycle state and exact filename
  - status.md, and whether the monolith task 2026-11-20-HIGH-BUG-FIX-STARSIM-OUTPUT-CONTRACT-SPECS.md is still in active/
  - the docs listed under Architecture Docs
- Repo-capable session should run:
  - git -C agent-tasks show 4d35b97 --stat
  - grep -nE '\[(project_name|project|SUBFOLDER|FILENAME|FILL IN)\]' <draft>
  - ls/cat of the Part 1 spec file in galaxyGame
  - grep -n 'rand' galaxy_game/app/services/star_sim/procedural_generator.rb
  - find agent-tasks/projects/galaxyGame/tasks -name '*STARSIM*'

## 3. Phase A — Template Conformance

Result: PASS (by reading; grep output not produced)

- YAML frontmatter: PASS. It has status: draft, resume: false, priority: HIGH, type: bug-fix, system_domain: OTHER, mvp_alignment: OTHER and local_worker_safe: true. All four required fields are present with valid template values.
- DRAFT STATUS NOTE: PASS. It is present and matches the template ("This task is in draft status and awaiting review approval…").
- DRAFT REVIEW CHECKLIST: PASS. All six boxes are present. The only change from the template is the destination tasks/backlog/current/ in place of [SUBFOLDER], which the draft's Human Decisions record as DECIDED (Tracy, 2026-11-27). The heading's stray replacement character is inherited from the template (informational only).
- Agent Dispatch Interface: PASS.
  - The block is the full template text, not abbreviated. It includes Step 0 steps 1–5 with git status, git ls-files --error-unmatch, git add, git mv and the test ! -e … && test -f … check. It also includes the resume: true paragraph, the LIFECYCLE rules (backlog → active → completed) and the find verification.
  - The READ FIRST block lists GUARDRAILS.md, the project README.md, SESSION_GUIDANCE.md and then the task file (the current four-item form).
  - The summaries path is <agent-tasks>/projects/galaxyGame/summaries/, with the synthesis contract and "Closeout: follow SESSION_CLOSEOUT.md only."
  - The only substitutions are [project_name] → Galaxy Game, [project] → galaxyGame, [SUBFOLDER] → current and [FILENAME] → the real filename. Only <agent-tasks> remains.
- Placeholder check: By reading, the only line with [project_name], [project], [SUBFOLDER] or [FILENAME] tokens is the "One allowed substitution" sentence, which is the expected single line. I found no [FILL IN]. This is a manual scan, not pasted grep output. The guide requires raw grep output, so run the grep and paste it before approval.
- Task Readiness Checklist: PASS. All eight boxes are present, matching the template.
- Other sections: PASS.
  - The Synthesis Report block and template match.
  - The REVIEW GATE matches, including the separate commit and push authorization.
  - Commit Instructions use the correct galaxyGame path and the PRE-COMMIT CHECK.
  - Progress / Resume, Completion Report and Handoff Summary are present.
  - Dependencies, Documentation and Stop Conditions are present.
  - The optional Local Worker Triage Report is absent, which is allowed.
- Header tidiness: There are two entries labelled "Revision 2" (2026-11-27 and 2026-11-23). "Revision 1" is listed after the first "Revision 2", and the 2026-11-23 entries do not match the 2026-11-27 text. This is not a template failure. See finding 6.

## 4. Phase B — Content Assessment

| Area | Result | Evidence |
|---|---|---|
| Acceptance criteria | NEEDS CLARIFICATION | The criteria are mostly measurable, but "same result" across three runs is undefined (finding 1). Several criteria have no verification command (finding 4). |
| Task scope | PASS | The task edits one spec file by adding one describe block. It makes no application, seed or data changes. SIMBAD/NASA enrichment is explicitly out of scope in the shared-services section and the Stop Conditions. Overlap with the still-active monolith is flagged (finding 7). |
| Dependencies | NEEDS CLARIFICATION | Blocked by Part 1 and blocks Part 3. Both names are written as ...STARSIM-SPEC-01-… with an ellipsis, and I could not check them against status.md (finding 7). |
| Architecture alignment | NEEDS CLARIFICATION | It rests on supplied evidence only. The templates let may not be wired into the stub (finding 3). The rand stub's argument semantics differ from Kernel#rand (finding 2). |
| No contradictions | FAIL | The "Results differ across the three runs" stop condition conflicts with GOTCHA 4 and the random, argument-taking rand calls (finding 1). The prompt says there are no open questions, but the draft has a DECISION PENDING (finding 5). |
| Files referenced | NEEDS CLARIFICATION | All paths are unverified. Paths are given relative to galaxy_game/ in the file table and relative to the container in the rspec command, which is consistent. |
| Testing methodology | NEEDS CLARIFICATION | The non-vacuity example and the repeat runs are good design. The control is weakened by the stub issues and the undefined repeatability criterion. |
| Gotcha completeness | PASS | GOTCHA 1–4 cover spec-only work, no local data files, honest reporting and the rand side effects. |
| Evidence preservation | NEEDS CLARIFICATION | Output is saved to ~/scratch/starsim-spec-02-run.txt with an exit status. The second and third runs write to the same file or an unspecified one, and the machine name is not captured (finding 4). |
| Review gates and authority | PASS | The REVIEW GATE and Commit Instructions require reviewer GO plus separate human commit and push authorization. The draft adds that no failing examples are committed until Tracy decides. |
| Stop conditions and closeout | NEEDS CLARIFICATION | The stop conditions are mostly actionable. Closeout is blocked by the pending landing decision, and the task does not say what the agent does at closeout while that is unresolved (finding 5). |

## 5. Findings

### 1. Repeatability criterion conflicts with the stop condition

- Severity: Major
- Task section: Acceptance Criteria; Stop Conditions; GOTCHA 4; Step 3
- Evidence: The draft says calls with arguments "stay random" and that the failure message may list moon paths. It also says moon-related paths can appear, and every planet gets moons. Moon count and indexes likely depend on argument-taking rand calls ([FILL IN: needs repo check]). The acceptance criterion says "run three times with the same result". The stop condition says to escalate if "Results differ across the three runs."
- Why it matters: Pass/fail is stable, but the exact list of paths in the failure message may vary between runs. A literal reading triggers a false stop, or a false claim that the runs match.
- Correction: Define "same result" as the same pass/fail status per example and $.atmosphere present in every failing run. State that differences in the extra moon paths or their count are not a stop condition. Require the report to record the full path list from each run verbatim.

### 2. The stub does not match Kernel#rand semantics for calls with arguments

- Severity: Major
- Task section: Step 2 sketch (before block); GOTCHA 4
- Evidence: The stub forwards arguments to Random.rand(*args). The draft says calls with arguments "keep using real random numbers" and "stay random". The supplied verification covers only no-argument rand and says nothing about with-argument calls. Random.rand and Kernel#rand differ on some arguments, for example rand(0), a Float argument, and an empty range. I am relying on my knowledge of Ruby here, not on anything in the package.
- Why it matters: The stub can change behavior or raise on with-argument calls. That would produce a failure unrelated to the atmosphere collision, and the agent is told not to guess.
- Correction: Either have the sketch call Kernel.rand(*args), which preserves the original semantics. Or add a check, with the exact grep, that every with-argument rand reachable from the template branch is a positive Integer or a non-empty Range ([FILL IN: needs repo check]). Update the comment and GOTCHA 4 accordingly.

### 3. The inline templates let is not shown to reach the generator

- Severity: Major
- Task section: Step 1; Step 2 sketch; GOTCHA 2
- Evidence: GOTCHA 2 says load_terraformable_templates is stubbed in the shared setup and templates are inline. The sketch defines let(:templates) but never references it. Nothing shows the shared setup returns templates, or that the generator and generator let exist in that form ([FILL IN: needs repo check]).
- Why it matters: If the shared stub returns something else, the new let is unused. The template planet might then come from a different list, and the task would claim "inline template" without it being true.
- Correction: Add an explicit Step 1 check: confirm that Part 1's shared setup stubs load_terraformable_templates to return templates (or an equivalent let). If it does not, state exactly how the sketch should wire it, still without touching application code or Part 1 examples. Add a stop line if wiring needs changes to Part 1 examples.

### 4. Several acceptance criteria lack a verification command or evidence

- Severity: Minor
- Task section: Acceptance Criteria; Step 3
- Evidence:
  - "Part 1 examples are unchanged" has no check.
  - "No application, seed, or data file was modified" has no command.
  - "The report states which machine ran the specs" has no instruction to capture it (for example hostname or uname -a).
  - Step 3 says "Run it twice more" but gives no file name for those runs, so a second run could overwrite the first.
  - There is no criterion that the three Part 1 examples still pass.
- Why it matters: The reviewer cannot confirm these from the report alone.
- Correction:
  - Add a host-side git diff --stat and git diff of the spec file in galaxyGame (before and after, showing additions only), plus git status --short in both repos.
  - Add a hostname capture.
  - Use per-run files such as starsim-spec-02-run-1.txt, -2.txt and -3.txt.
  - Add a criterion that the three Part 1 examples pass in each run.

### 5. A pending human decision is not reflected in closeout or in the review prompt

- Severity: Minor
- Task section: Human Decisions; Commit Instructions; Completion Report
- Evidence: The draft has "DECISION PENDING (Tracy): how to land specs that fail by design", with "no commit of failing examples" until decided. The review prompt says open questions: none. The Commit Instructions and closeout do not say what to do while the decision is pending.
- Why it matters: The agent could finish with an uncommitted failing spec and no instruction. The two statements about open questions disagree.
- Correction: Add one closeout line. Tell the agent to stop after the final synthesis report and request review. State that commit and task completion wait for Tracy's landing decision. Also tell the coordinator the draft carries this open item.

### 6. Header and revision-note inconsistencies

- Severity: Minor
- Task section: Header block
- Evidence: There are two "Revision 2" lines with different dates and content, Revision 1 comes after Revision 2, and the 2026-11-23 notes reference the earlier review at 50b7d8a.
- Why it matters: It is confusing to read, but it does not change task behavior.
- Correction: Renumber the revisions in date order (1: 2026-11-23, 2: 2026-11-23 post-review, 3: 2026-11-27) and put them in one block.

### 7. Dependency and overlap references are loose

- Severity: Minor
- Task section: Dependencies; Related tasks
- Evidence: The Blocked by and Blocks entries use ...STARSIM-SPEC-01-HELPER-AND-PROCEDURAL and ...STARSIM-SPEC-03-HYBRID-IDENTIFIERS (ellipsis rather than full filenames). The monolith is described as "still active/" and superseded. Part 1 is stated complete, but I cannot confirm its location or lifecycle state ([FILL IN: needs repo check]).
- Why it matters: The Task Readiness Checklist asks for clear dependencies. An active monolith editing the same spec file is an overlap risk.
- Correction: Use full filenames and note where Part 1 now lives (for example completed/2026-11/). Move the monolith's status into a human decision.

## 6. Strengths

- Scope is tight. It is one file and one describe block, with no application changes, explicitly out of scope for enrichment, and the Part 1 examples must not be edited.
- The expected-failure framing is explicit. The agent is told not to fix, retry, skip or mark pending, and it is told to report the exact message.
- A non-vacuity example guards against the failure being caused by not reaching the template branch. The draft says what to do if that example fails.
- GOTCHA 4 documents the rand stub's side effects on moons and orbits.
- The sketch is labelled untested ("adjust to the real API and say what you changed"). Using send for the private method is noted.
- The rspec commands follow the Docker wrapper convention, with a no-TTY fallback and an exit status check.
- The review gate, separate commit and push authorization, and dispatch block all match the template.
- The draft keeps the established decisions: four small parts, the exact expected failure naming $.atmosphere, and the rand stub.

## 7. Acceptance Criteria Assessment

- Describe block exists with two examples and Part 1 examples unchanged: Partly measurable. Add a git diff check (finding 4).
- "Produces at least one template planet" passes: Measurable. Make it "in each of the three runs".
- "No key collisions" run three times, with the same result and the exact failure message: Needs the definition from finding 1. The expected $.atmosphere naming depends on the unseen helper's path format [FILL IN: needs repo check].
- Inline template, not local data files: Verifiable by inspection of the added block, but depends on the templates wiring (finding 3).
- No application, seed or data file modified: Add a git status --short check on the application repo.
- Report states which machine ran the specs: Add a hostname capture.
- Gap: There is no criterion that the Part 1 examples still pass in each run, or that the reproduction commands and per-run outputs are saved.

## 8. Scope and Workflow Assessment

The scope and sequence are sound: Step 0 move, synthesis, a Step 1 baseline of Part 1, the Step 2 edit, three runs, then review. The approval gate sits at Stage 2 of the synthesis report. For this exact-sketch task, that gate is not a conflict, but the agent must not edit before human approval of its approach. The draft says so.

The review gate and commit authority are correct. The one workflow gap is the closeout while Tracy's decision on landing failing specs is pending (finding 5). The dependency on Part 1 and the blocks on Part 3 are plausible but unverified. The monolith overlap needs a human decision, not an agent fix.

## 9. Recommended Changes

Mandatory corrections before approval

1. Fix the repeatability definition and the stop condition (finding 1).
2. Make the rand stub semantics-preserving, or add the verification for argument-taking rand calls (finding 2).
3. Add the Step 1 check that the templates let reaches the generator, with a stop line if it does not (finding 3).
4. Add the verification commands and per-run file names to the Acceptance Criteria and Step 3 (finding 4).
5. Add a closeout line for the pending landing decision (finding 5).
6. Paste the raw output of the guide's placeholder grep into the next re-review, since I did not run it.

Optional improvements that can be deferred

- Tidy the revision notes (finding 6).
- Use full filenames in Dependencies (finding 7).
- Add a Key Method column to the Primary Files table.
- Clarify which "existing spec" GOTCHA 2 refers to (presumably procedural_generator_spec.rb).

Human decisions required

- How to land specs that fail by design: known-bug tag, or hold until the generator fix (already marked pending for Tracy).
- Whether and when to close or supersede the active monolith task.
- A repo-capable session should confirm the paths, helper, method signature, line references and Part 1 state listed in Evidence Boundary before the task is dispatched.

## 10. Final Recommendation

Revise and re-review. The planning agent should fix the listed items in place in drafts/, and the reviewer re-checks only those items. The draft is not ready for Tracy's backlog decision until the mandatory corrections are made and the repo-dependent items are confirmed by a session with repo access. This review does not move or dispatch the task.
