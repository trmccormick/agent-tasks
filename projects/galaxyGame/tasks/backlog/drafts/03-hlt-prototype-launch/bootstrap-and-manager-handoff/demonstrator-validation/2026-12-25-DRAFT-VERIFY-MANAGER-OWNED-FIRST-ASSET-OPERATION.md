# Verify the AI Manager's First Asset Operation

**Status:** Draft — planning/review only  
**Priority:** After the finite handoff; coordinate with the existing Manager/handoff architecture review  
**Objective:** Prove one narrow post-handoff operation is selected and directed by the AI Manager and executed through the real application path.

## Scope

First map the current call path from the landed settlement handoff through Manager tick/decision, task or deployment selection, work assignment, robot/equipment dispatch, and persisted effect. Reuse existing architecture findings; do not repeat the broad Manager audit.

Then select one already-supported, low-risk operation that can be tested independently (for example, one asset deployment or one bounded robot task). The AI Manager must own the decision and assignment. Use actual task/job/runtime handlers and verify resulting persisted state, inventory/material changes, and asset ownership/location.

## Exclusions

- No scripted Rake assignment or direct robot operation as a substitute for Manager authority.
- No full construction program, lava-tube build-out, broad production/economic cycle, or global AI strategy.
- No assumption that TaskExecutionEngineV2 is the Manager execution engine until the call path proves it.
- No simultaneous implementation of unrelated Manager runtime infrastructure.

## Verification

- Accelerated RSpec integration tests exercise the real service/domain/runtime boundaries without a long simulation.
- Assert Manager decision/assignment records, dispatched task/job, actual handler execution, and persisted effect.
- Include one no-eligible-work or unavailable-asset case.
- Demonstrate that a failed operation is not reported as completed.
- Confirm repeat execution does not duplicate the same assignment/effect unless explicitly intended.

## Acceptance criteria

- The Manager, not Rake or the test, chooses and assigns the operation through supported interfaces.
- At least one real operation completes and leaves inspectable persisted evidence.
- Missing call-path links are reported as blockers, not bypassed with test-only shortcuts.
- The test remains accelerated and independently verifies application behavior.

## Stop conditions

Stop if no supported Manager dispatch path or real task handler exists. Report the exact missing seam and propose a separate, narrowly scoped prerequisite task instead of building a substitute orchestration system.
