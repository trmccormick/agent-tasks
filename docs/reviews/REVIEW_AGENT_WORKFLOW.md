# Review Agent Workflow

**Applies To**: General implementation/change review sessions that are not the supplied-package draft-task review defined by `REVIEW_AGENT_GUIDE.md`.  
**Purpose**: Concise procedure for other review work — assignment → evidence → targeted review → disposition.

**Important:** Initial task-draft reviewers must follow `REVIEW_AGENT_GUIDE.md` and `DRAFT_REVIEW_PROMPT_TEMPLATE.md` instead. Do not apply this document's repository-access, command, commit, or implementation-review procedures to the first supplied-package technical review.

---

## Roles, independence, and agent selection

- **Creator**: the agent/session that drafted or materially authored the task. It may revise the task in response to findings; it normally stays out of follow-up reviews and does not count as an independent reviewer.
- **Reviewers**: agents selected for specific evidence responsibilities. Prefer reviewers other than the creator and distinct perspectives/models where practical; adapt the lineup to task risk, availability, capabilities, and actual evidence access. If creator participation is unavoidable, obtain human direction and disclose that the review is not independent.
- **Coordinator**: prepares the review, selects available reviewers, tracks evidence and dispositions, and identifies uncovered verification requirements.
- **Human authority**: Tracy decides reviewer availability where user-controlled access is involved and retains lifecycle and dispatch approvals.

For initial supplied-package reviewers, select for relevant technical knowledge, independence, availability, and the ability to read the supplied task and current template. Do not evaluate or request repository, local-workspace, branch, commit, or command access for this role. Assess those capabilities only when selecting a separate Git-aware reviewer. The pool may include different local Ollama model instances, web agents with GitHub access, and models offered through GitHub Copilot in VS Code. Copilot includes multiple models (including Haiku); do not hardcode a roster or assume premium availability. Tracy alone decides whether a premium Copilot model is available. A model's capabilities must be confirmed per session.

The creator's own assessment cannot count as independent review, even if it opens a separate review prompt. If the human explicitly directs creator participation because no suitable alternative is available, record the overlap and do not count it toward independent review coverage. Record creator, reviser, reviewer, and final-checker roles separately, along with reviewer instance, model/provider if known, the supplied materials reviewed, and individual disposition.

## Procedure

### 1. Confirm the assignment

Confirm what is being reviewed and the decision requested. Do not broaden scope.

### 2. Read relevant evidence

For an initial technical review, supply the complete task and current TASK_TEMPLATE.md; include prior reports only when findings must be reconciled. Do not add repository paths, local paths, branch names, commit identifiers, or Git-state checks. Start with the latest relevant task/review material; consult older material only where needed to understand a decision. Live project validation is a separate Git-aware assignment.

### 3. Review for consequential issues

Check for:
- Scope adherence and architectural conflicts
- Verification adequacy (whether the proposed tests and evidence would demonstrate the task's acceptance criteria)
- Risks that could affect downstream work

Request only specific missing evidence that could change the disposition. Do not demand universal synthesis or additional reviewers without concrete need.

### 4. Save one concise review artifact

Save to the task/project destination, or `summaries/` by default. Include:
- Assignment and evidence basis
- Findings
- Disposition: **proceed**, **proceed with a specific caution**, or **stop for a named decision**
- Any targeted correction or decision needed

For sessions without filesystem access, provide the artifact text for an authorized local session to save; do not claim it was saved.

### Standard Review Artifact Format

- **Where to save**: `projects/[PROJECT]/summaries/YYYY-MM-DD-REVIEW-[TOPIC].md`
- **Required sections**:
  1. **Assignment** (one sentence: what reviewed, what decision requested)
  2. **Evidence Basis** (which supplied task and reference materials were reviewed; distinguish supplied statements from technical knowledge and assumptions)
  3. **Findings** (2–5 key issues, each with evidence reference)
  4. **Open Concerns** (optional: unresolved questions or edge cases)
  5. **Disposition** (`GO` | `REVISE` | `STOP` — must choose one)
  6. **Rationale** (one paragraph explaining why)
  7. **Recommendations** (optional: future work or decisions for human/planning agent)
- **Length**: 1–2 pages max (concise, not comprehensive audit)
- **Format**: Markdown

**Example:**

```
### Review: Task File Drafting Standards
**Assignment**: Review draft TASK_TEMPLATE.md; approve for commit.
**Evidence Basis**: Read TASK_TEMPLATE.md; ran `grep -r "PLACEHOLDER"` (VERIFIED).
**Findings**:
  1. Section "5. Acceptance Criteria" still contains `[ ]` checkboxes — not finalized (REPORTED, from file).
  2. No evidence references in Finding section — inconsistent with REVIEW_AGENT_GUIDE (VERIFIED by grep).
**Disposition**: PROCEED WITH CAUTION
**Rationale**: Structure is correct; needs minor fixes before final approval.
**Recommendations**: Author should add evidence labels to all findings.
```

### 5. Report briefly in chat

State the disposition and artifact location. Do not paste the full review.

---

## Do Not

- Reopen accepted decisions without material new evidence
- Automatically rewrite tasks, dispatch work, or add reviewers
- Override specifically authorized checkpoints on existing assignments
- Assume all reviewers have the same access — capabilities depend on actual session access
- Allow the task creator to count as an independent reviewer
- Commit or push code on behalf of the implementation agent
- Mark a task as complete in status.md or the task file

---

## Reviewer Authority Over Commits

Reviewers exercise authority over commits through their disposition process, but they do not run git operations themselves.

### Dispositions and Their Effect on Commits

| Disposition | Commit Allowed? | Next Step |
|---|---|---|
| **GO** | Not yet — human must still authorize | Human reviews GO + authorizes commit/push |
| **REVISE** | No | Implementation agent fixes issues, resubmits for review |
| **STOP** | No | Work halts; awaits human guidance |

### The Two-Step Commit Chain

Reviewers control the first step only. Neither reviewer nor implementation agent can bypass the second:

1. **Reviewer GO** — "The work meets acceptance criteria and is ready for commit." This is NOT authorization to commit.
2. **Human Authorization** — Tracy explicitly approves the commit/push. Only this step unlocks git operations.

### What Reviewers Do NOT Do With Commits

- ❌ Run `git commit` or `git push` on implementation work
- ❌ Mark tasks as complete in status.md
- ❌ Approve their own review (self-review requires another reviewer)
- ❌ Override a STOP disposition without human involvement

---

## Shared Rules Reference

- **Responsibilities and evidence standards**: `<agent-tasks>/REVIEW_AGENT_GUIDE.md`
- **Closeout procedure**: `<agent-tasks>/SESSION_CLOSEOUT.md`

Do not repeat shared rules here. Select the actual-session access profile using `REVIEWER_ACCESS_GUIDE.md`; follow `DRAFT_REVIEW_PROMPT_TEMPLATE.md` for the authoritative package and transport requirements.
