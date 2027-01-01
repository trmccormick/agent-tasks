# Shared Workflows

This directory contains reusable cross-project workflows and process guidance. These documents describe recommended ways to organize work; they are not automatically rules governing agent behavior.

## Workflows

- [Task Review Workflow](task-review/README.md) — recommended review stages, reviewer selection and dispatch sequencing, evidence responsibilities, finding reconciliation, and final-readiness handoffs.
- [Web Agent Uses and Coordination Workflow — Working Draft](2027-01-01-WEB-AGENT-USES-WORKFLOW-DRAFT.md) — exploratory guidance for coordinating Free Web, Copilot, and local-agent sessions, including the current same-host delegation model and experimental cross-host Ollama/provider validation; not yet adopted.

## Project-specific workflows

Project-specific recurring workflows live under `projects/<project>/workflows/` and are indexed by that project's workflow README. They should remain scoped to that project and defer to shared rules and authorization boundaries.

## Relationship to rules

Mandatory constraints on agent behavior, authority, safety, and lifecycle remain in `rules/`. A workflow may describe how to apply those constraints in a recurring process, but should not turn a preferred sequence, agent lineup, or operational convention into a universal rule.
