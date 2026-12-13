# Grok follow-on drafts

Use this folder for **new, bounded GalaxyGame task drafts that emerge from Grok's HLT review**. Do not create placeholder tasks merely to reserve topics.

## Rules

- The immediate bootstrap/Manager handoff review is read-only and lives in the sibling ../bootstrap-and-manager-handoff/ package.
- Put a follow-on task here only after its need is supported by concrete source evidence and existing tasks/summaries have been checked for overlap.
- Each draft must state its exact scope, prerequisites, owner decisions, acceptance evidence, files not to touch, and explicit non-goals.
- Prefer thin task files that link to the durable HLT intent and source-backed findings. Do not copy the entire README or old NEEDS_REVIEW history into every task.
- Keep JSON/blueprint changes separate from application-code work. The user's isolated JSON working copy is not a permission to edit repository data.
- Do not promote, dispatch, implement, commit, or push without separate authorization.

## Suggested dependency order

1. Complete and independently challenge the architecture review.
2. Resolve the HLT manifest/blueprint/operational-data lock and any owner decisions that block a truthful bootstrap.
3. Draft only the missing finite-bootstrap/application-service integration tasks identified by the review.
4. Draft the minimum Manager/runtime/robot-operation work required for the post-landing operating loop.
5. Keep later Luna expansion, HLT Mk2/Mk3, and RH rover work outside the first Prototype acceptance gate unless a concrete dependency is proven.

The parent [Grok work queue](../README.md) is the current planning index.
