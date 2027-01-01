# Subagent Policy

**Status:** PROVISIONAL (2026-12-14)  
**Scope:** Supplemental practices for bounded read-only investigation assignments.  
**Authority:** General planner/subagent delegation is governed by `rules/ORCHESTRATION.md`. This document is not a blanket prohibition on implementation delegation, same-model delegation, or safe parallel work authorized under that policy.

Optional reading when assigning or receiving a narrowly scoped read-only investigation. For general delegation authority, read `rules/ORCHESTRATION.md`.

---

## 1. Purpose

Minimum safe rules for a planning session that asks another agent (a subagent) to investigate something and return a short answer. Deliberately narrow; based on observed sessions.

---

## 2. Read-only investigation pattern

When the planner chooses a read-only investigation work package, use the following constraints:

- Locate files or folders
- Confirm whether a path or pattern exists
- Summarize named files
- Count or list items under a named directory
- Report what a specific read-only command returned

For this read-only assignment, the subagent must not edit files, change task status, mutate Git/workspace/application state, implement features, or act as an independent reviewer. These restrictions apply to the specific read-only brief; they do not override the broader delegation policy in `rules/ORCHESTRATION.md`.

**Read-only applies to both planner and subagent** during investigation work. Neither runs a command that can change the workspace, git state, containers, or application state, even to try it.

**Report-writing exception:** The only write permitted during an investigation is a report or record the human explicitly asked for. That write is performed by the **planning session**, not by the subagent. Subagents return their reply in the dispatch response; they do not write reports into the repository or workspace. Prefer saving the planner’s report outside the repository (or under a path the human named). A report written inside the repository changes the working tree; do that only when the human has explicitly authorized that path.

If a command that could change state appears in a plan or transcript:

- Mark it **PROPOSED (not executed)** when it was only described or listed and was not run.
- Mark it **UNCHECKED** when it was run (or may have been run) and its effect on the workspace was not confirmed.

**Read-only enforcement:**

- Where the execution environment supports it, use tool permissions or execution restrictions that prevent writes.
- Where that is not available, read-only is **instruction-based**, not technically enforced. State that limitation in the brief and in any report that relies on the subagent.
- Prefer a dispatch target whose documented capability is read-oriented investigation when one is available. Do not treat a tool name alone as proof of safety.

---

## 3. Brief requirements

Every subagent dispatch must include:

1. **One primary question** (not a multi-step project)
2. **Named files or folders** the subagent can reach
3. **The read-only rule in the brief itself** (the subagent may never see this policy file), including whether enforcement is tool-restricted or instruction-only
4. **Reply size:** Prefer a short reply (default guidance: about 30 lines). A larger reply needs a stated reason. This default is a provisional precaution against oversized or inaccessible handoffs; compliance does not guarantee successful delivery. Never ask for full command dumps or recursive listings.
5. **Evidence reminder:** claims need a path or command; “not found” / “empty” must say how that was checked

Do not send open-ended “explore the repo” briefs.  
Do not supply the expected answer in the brief.

---

## 4. Evidence standard

- Every factual claim must cite a **path** or the **command** used. The citation must identify the actual evidence that supports the claim, not merely a related file.
- Label claim strength explicitly:
  - **Reported** — default for every subagent claim, even when a path or command is named. A path citation is not verification.
  - **Verified** — only when the **planning session** ran the command or read the file itself and shows the result.
  - **Inferred** — conclusion drawn from related files or absence of a pattern, without a direct check.
  - **Could not search** — command failed, blocked, or access missing (include the limitation). Do not report this as “does not exist.”
- “Not found” and “empty” must state **how** that was checked (command + path).
- Do not upgrade Reported or Inferred to Verified without a main-session check.

---

## 5. Retries and inaccessible responses

At most **one** retry of the same brief if the first reply is incomplete or malformed. Then stop and report to the human. Precaution only; not a tested recovery procedure. A stalled dispatch and a malformed reply are different failure modes; this limit does not define stall recovery.

**Inaccessible responses:** If the planner cannot access the actual response (for example, it was written only to a transient file the session cannot read), the planner must **not** summarize, verify, or attribute its contents as though it read them. A retry with a smaller, explicitly accessible reply may be appropriate. The original inaccessible response remains unverified.

---

## 6. Verification (planning session)

The planning session that dispatched the subagent:

- Treats all subagent findings as **Reported** until it checks them
- Independently checks **consequential** claims before they go into a task (in particular versions, paths, and line numbers that affect correctness or safety). Incidental references need not all be re-checked; say what was and was not verified.
- Reports any disagreement with the subagent. When there is a conflict, the final report should **preserve both** the subagent’s original claim and the independently established result. Do not silently replace the incorrect finding or issue a blanket “all verified.”
- States which findings came from the subagent and which it verified itself
- Does not treat a subagent result as independent review or as authority to change workflow state
- When the human wants a durable record, saves relevant output under the project’s `summaries/` (or the path named); does not rely on chat alone

**Proof of delegation:** Keep the brief, an identifiable dispatch event (invocation or equivalent), and the associated raw reply when available. Classify delegation status as one of:

- **Visibly demonstrated** — dispatch event and matching response are both present
- **Claimed but unconfirmed** — planner asserts dispatch occurred, but no visible invocation/result association exists
- **Known failed** — dispatch was attempted and failure is recorded

Missing visible invocation does **not** by itself prove nonoccurrence; it means attribution is unconfirmed. If delegation fails, say so. Do not invent host/model identity; if unknown, say unknown.

A subagent’s result never counts as independent review under the governing review workflow (see project GUARDRAILS / review rules).

---

## 7. Relationship to the rest of the system

- Formal task lifecycle, authority, promotion, and human dispatch follow `rules/GUARDRAILS.md` and the selected task file. The recommended review process is described in `workflows/task-review/REVIEW_WORKFLOW.md`.
- General delegation authority and bounded implementation/research/review work packages are defined by `rules/ORCHESTRATION.md`.

---

**End of provisional policy.**
