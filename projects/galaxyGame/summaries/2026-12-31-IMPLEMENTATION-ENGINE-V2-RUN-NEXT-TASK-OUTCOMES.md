# Evidence report: EngineV2 run_next_task outcomes

**Completed by:** Qwen (first implementation), then corrections by a Claude web session  
**Completion date:** 2026-12-31  
**Task branch and base commit:** `feature/engine-v2-run-next-task`, base `b383b4ad` (`develop` has since moved to `a1e08b5f`, including wiki changes; a trial merge of the AI Manager page had no conflicts)

## Verification

- Command: `docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/ai_manager/task_execution_engine_v2_spec.rb'`
- Result, run by Tracy on 2026-12-31: **43 examples, 0 failures** (24 existing, 19 new).
- Full suite on this branch, run by Tracy separately from the task's focused-only instruction, before the last three specs were added: 5092 examples, 4 failures, 56 pending. Failures: `game_loop_integration_spec.rb:138`, `blueprint_spec.rb:14`, `manufacturing/material_request_system_spec.rb:8`, `material_request_service_spec.rb:8`. All 4 also fail with the engine change stashed.
- Design sections re-checked at `b383b4ad` (and present on `develop` at `a1e08b5f`): "Mission task failure and retry" and "Manager and task engine agreement".
- `settle` and `execute_tasks`: the application diff only adds one line inside `execute_task` and adds `run_next_task` with two private helpers after it (source inspection).

## Outcome examples

- `{ status: :done, task_key: "cap1", reason: nil }`
- `{ status: :failed, task_key: "cap1", reason: "action second returned false" }`
- `{ status: :failed, task_key: "cap1", reason: "task has no effects" }`
- `{ status: :failed, task_key: nil, reason: "task plan has not been prepared" }`
- `{ status: :nothing_left, task_key: nil, reason: nil }`

## Changed paths

- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`
- `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb`
- `docs/wiki/services/ai_manager.md` (section added after "Manager and task engine agreement"; no existing text removed)
- `docs/changes/README.md`
- `docs/changes/2026-12-31-engine-v2-run-next-task-outcomes.md`

## Issues found in the first implementation and corrected

- Symbol-keyed effects returned `:done` with nothing run.
- `execute_task` was bypassed by a copy of its loop.
- Errors while reading an entry were not rescued.
- Two existing wiki paragraphs were removed.
- The new specs included repeats, a test with no assertion, and a false "leaked stubs" workaround.

## Follow-up

- Loader or normalization task: a leading phase-metadata entry blocks the cursor.
- Retry reruns every effect in a failed entry, including ones already applied. Needs an owner decision before a Manager retries against saved data.
- The Rake demonstrator still calls `execute_next_task`.

## Handoff summary

- Task file: moved to `tasks/completed/2026-12/`.
- Reviewer disposition: second review **GO** (2026-12-31); the reviewer could not inspect the branch or rerun tests.
- Human authorization: Tracy ran the commit (`7b975529`), the merge (`b8673be4`) and both pushes. Full suite on merged `develop`: 5099 examples, 4 failures, 55 pending.
