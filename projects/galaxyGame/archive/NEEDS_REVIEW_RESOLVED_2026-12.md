# NEEDS_REVIEW — resolved entries archived 2026-12-20

Moved out of `projects/galaxyGame/NEEDS_REVIEW.md`. Text is unchanged. The entry below was a candidate-selection note; its Status line still reads OPEN as written. It is resolved: the Atmosphere dust task was selected, fixed and closed on 2026-12-20 (`tasks/completed/2026-12/2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md`); remaining dust follow-ups are in the NEEDS_REVIEW entry "Atmosphere dust follow-ups".

---

### 2026-12-16 — Next GalaxyGame draft-review candidate requires verification before selection

**What happened**: During session closeout, Claude suggested Atmosphere dust as the next GalaxyGame draft-review candidate and noted a possible technical direction question: whether the relevant `dust` column is native PostgreSQL `json`, and whether `store_accessor` rather than `store` is appropriate. The current `NEEDS_REVIEW.md` search did not locate a dedicated Atmosphere-dust entry. The task itself and current draft queue were not inspected in this session.

**What needs verification next session**:
1. Confirm the exact Atmosphere-dust draft path, current YAML status, and that it is still in `tasks/backlog/drafts/`.
2. Read the task, relevant model/schema/migration, and the December 13 review finding before deciding whether it is the next review candidate.
3. Have a repo-aware agent (Qwen) establish the actual column type and Rails behavior before spending external review passes. Do not assume `store` is invalid or prescribe `store_accessor` without checking the schema and consumers.
4. Keep this in the GalaxyGame lane; do not conflate it with WVU/Samvera priorities.
5. Treat ACDA's record-page citation-overlap draft as a separate possible WVU/Samvera candidate; its current review status and priority also need confirmation before selection.

**Status**: OPEN — candidate only, not selected or dispatched. No code, task, or lifecycle changes authorized.
