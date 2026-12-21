# Review Report Template — Copy and Customize

Use this template for review artifacts per `docs/reviews/REVIEW_AGENT_WORKFLOW.md` §4. Save as `projects/[PROJECT]/summaries/YYYY-MM-DD-REVIEW-[TOPIC].md`. Keep to 1–2 pages.

---

```markdown
### Review: [TOPIC]

**Assignment**: [One sentence: what was reviewed, what decision requested.]

**Materials Reviewed**:
- [Complete task filename]
- [Current TASK_TEMPLATE.md]
- [Prior reports, if reconciliation was requested]

**Findings**:
1. [Finding 1 with evidence reference]
2. [Finding 2 with evidence reference]
3. [Finding 3 with evidence reference, if applicable]

**Open Concerns** (optional; omit if none):
- [Unresolved question or edge case]

**Disposition**: GO | REVISE | STOP (choose one)

**Rationale**: [One paragraph explaining why.]

**Recommendations** (optional; omit if none):
- [Future work or decision for human/planning agent]
```

---

**Example (filled):**

```markdown
### Review: Task File Drafting Standards

**Assignment**: Review the supplied draft task for template compliance and technical reasonableness.

**Evidence Basis**:
- Complete task draft — supplied and reviewed
- Current TASK_TEMPLATE.md — supplied and reviewed

**Findings**:
1. Acceptance Criteria section omits measurable outcome thresholds — Major.
2. The proposed verification does not demonstrate one required acceptance criterion — Major.

**Disposition**: PROCEED WITH CAUTION

**Rationale**: Structure is correct; needs minor fixes before final approval.

**Recommendations**: Author should add evidence labels to all findings.
```

---

**Notes:**
- Sections 1–6 are mandatory; 4 (Open Concerns) and 7 (Recommendations) are optional if none apply.
- Distinguish what the supplied task states, what follows from general technical knowledge, and what remains an assumption or later project-validation question.
- For full guidance, see `REVIEW_AGENT_WORKFLOW.md` § "Standard Review Artifact Format".
