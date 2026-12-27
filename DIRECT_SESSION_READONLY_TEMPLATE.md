# Direct Read-Only Session Template

**Purpose:** A short prompt structure for local-agent research, diagnosis, and review that changes nothing. Use this instead of `DIRECT_SESSION_TEMPLATE.md` whenever the assignment is read-only.

## Dispatch prompt

```markdown
# [Project] — [One question to answer]

## Startup

For a fresh direct read-only session, read:
1. `~/Documents/git/agent-tasks/rules/GUARDRAILS.md`
2. `~/Documents/git/agent-tasks/projects/<project>/README.md`
3. `~/Documents/git/agent-tasks/rules/WIKI.md` only when the question concerns design intent.

The standard task-repository root on all three MacBooks is `~/Documents/git/agent-tasks`. Verify this checkout and each required file exists before reading. Do not use a hardcoded `/Users/<username>` path or guess another location. If a required file is missing or unreadable, stop and report the exact path; do not issue a successful startup acknowledgment.

For direct sessions, this startup list replaces the longer general session-start reading list. Read a handoff only when the human or this prompt names one; do not look for the latest handoff. Follow any project-specific environment and test rules for every command.

## Question

[State the single question to answer.]

## Boundaries

- Read-only: make no file edits or other file changes.
- Do not commit, run migrations, or run seeds.
- Commands must follow the project's documented environment and test rules.
- Do not expand the question or begin implementation.

## Findings and stop

Report findings with file paths and line-level evidence. State what was not verified and any limits on the evidence. Then stop.
```

## Downloaded prompt files

Downloaded prompt files follow the exact-file reading, retention, and cleanup rules in `DIRECT_SESSION_TEMPLATE.md`, section 6. Do not delete the prompt until the authorized work is successfully completed and the final report is prepared.
