# Review Workflow Incident — Gemini Supplied-Package Review for ACDA Dependabot Draft

**Date:** 2026-12-15  
**Project/task:** ACDA Dependabot high-vulnerability remediation draft  
**Purpose:** Preserve the incident chronology and evidence behind the reusable review-workflow corrections now summarized in `docs/wiki/REVIEW_PROCESS.md`.

## Incident

The ACDA Dependabot task's third-stage Gemini review exposed a prompt-construction failure. The first prompt required Gemini, an external supplied-package-only reviewer, to verify a private Git commit and current repository references it could not access, and asked it to reconcile Copilot and Perplexity findings without supplying those reports. Gemini correctly returned STOP for those unmet prompt prerequisites; that STOP described the review package/access mismatch, not a defect in the task specification.

A follow-up prompt then overcorrected by telling Gemini to use bundled Skill copies as fallbacks and by omitting the current root template, current ACDA project guide, and the two prior review reports. Gemini returned GO against its bundled references, but that did not satisfy the shared three-current-file package rule or enable a complete reconciliation of the earlier reviews. Treat that GO as a useful substantive assessment of the supplied draft, not as proof that every required review-package input was present.

## Corrective lessons

1. Select the access profile from the actual Gemini session. For the external supplied-package-only session, do not require live Git, private GitHub, branch, commit, alert, or runtime verification. A supplied commit SHA is identification context unless the reviewer can actually verify it.
2. Supply the complete draft, current root `TASK_TEMPLATE.md`, and current project guide from the same agent-tasks commit. The Skill's bundled `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md` are procedural aids, not substitutes for those current review artifacts.
3. For a third-stage Copilot → Perplexity → Gemini review, include both preceding reports and a concise revision summary. If the reviewer accepts only three file uploads, paste both reports and the revision summary into chat; alternatively include them in a ZIP with the three required current artifacts and a manifest. If a report is unavailable, Gemini may review the draft independently but must explicitly limit its reconciliation claims.
4. A missing required current artifact is a package/preflight blocker; inability to access live Git is not. Keep package completeness, task disposition, and implementation-time repository verification separate.
5. Keep the draft's `backlog/drafts/` path during independent reviews. The final checker updates the dispatch `Task:` path and all other location references during authorized promotion.
6. Treat exact heading differences according to the template's actual requirements. Missing required content or a mandatory exact heading is a conformance defect; a different heading that contains the required substance is an optional consistency note, not automatically a blocker.

## Related Copilot technical-only review observation

The same ACDA review cycle also tested Copilot's Draft Review Assistant after its technical-only scope adjustment. The Copilot review stayed within technical content, explicitly stated that it had not verified repository state or live Dependabot alerts, avoided inventing package/CVE/version details, and separated five mandatory technical corrections from three optional improvements. It also noted that it had not received the governing review guide/template and therefore could not certify template conformance. That limitation was appropriate for the deliberately technical-only pass, provided a subsequent reviewer lane covered the broader specification/template checks. Copilot's technical GO was not the complete review gate.

## Resulting workflow changes

The follow-up repository edits consolidate package and transport rules in `docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md`, correct the review lifecycle wording, and keep the living wiki focused on reusable lessons. The Gemini Skill itself is session-managed and is not versioned in this repository; when its instructions need changing, update the Skill in its host environment as well, then keep this repository's dispatch procedure aligned.
