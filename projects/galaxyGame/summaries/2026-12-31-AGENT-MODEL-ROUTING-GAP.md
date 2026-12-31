# Agent Model Routing — Status and Configuration (2026-12-31)

## Current Status

<supersedes the earlier unresolved-gap conclusion below</supersedes>

**Subagent delegation is now working**, as confirmed by the user on 2026-12-31. The earlier observations in this document remain useful as a record of the routing failure that was previously observed, but they no longer describe the current status.

The exact change or event that resolved the issue has not been established in this record. Do not attribute the resolution to a specific Copilot change or configuration edit without further evidence.

## Current Agent Profiles

The following details were checked against the three current uploaded agent profile files.

| Agent | Model declaration | Intended role / provider |
|---|---|---|
| Planning | `qwen3.6:35b` | Planning and orchestration on M4 |
| Implementation | `qwen3.6:35b` | Primary implementation on M4 |
| Research | `gemma4:26b (Ryzen) (customendpoint)` | Read-only research on Ryzen |

### Planning.agent.md

- Description: Task-file orchestrator; plans, maintains task records, and delegates approved work.
- Model: `qwen3.6:35b`
- Tools: `vscode`, `execute`, `read`, `edit`, `search`, `agent`

### Implementation.agent.md

- Description: Primary M4 executor for approved tasks; may delegate bounded subtasks.
- Model: `qwen3.6:35b`
- Tools: `vscode`, `execute`, `read`, `edit`, `search`, `agent`

### Research.agent.md

- Description: Read-only technical investigation and concise evidence gathering on Ryzen.
- Model: `gemma4:26b (Ryzen) (customendpoint)`
- Tools: `read`, `search`
- The profile states that the intended provider is Ryzen (`10.6.186.50`), configured outside the file.

## Provider Configuration

The supplied custom provider configuration is:

```json
[
  {
    "name": "Ollama Ryzen",
    "vendor": "customendpoint",
    "apiKey": "ollama",
    "apiType": "chat-completions",
    "models": [
      {
        "id": "gemma4:26b",
        "name": "gemma4:26b (Ryzen)",
        "url": "http://10.6.186.50:11434",
        "toolCalling": true,
        "vision": false,
        "maxInputTokens": 64000,
        "maxOutputTokens": 8192
      }
    ]
  },
  {
    "name": "Ollama M4",
    "vendor": "ollama-models",
    "url": "http://10.6.186.161:11434"
  }
]
```

This establishes the configured endpoints and declared model capabilities. It does not, by itself, prove which endpoint handled a particular delegated invocation; that requires runtime evidence.

## Historical Routing Gap — Earlier Observations

The following sections record the previously observed failure and should not be read as the current status.

### Earlier Problem

At the time of the original investigation, subagent invocation via `runSubagent` appeared not to honor the target `.agent.md` model routing. Delegated agents were observed falling back to the parent session's active model.

| Method | Earlier observation |
|---|---|
| Direct agent selection (fresh session) | Configured Ollama host/model was selected |
| `runSubagent("Research")` from parent session | Fell back to the parent's model in the tests recorded at that time |

### Earlier Evidence

1. **Planning.agent.md** — Earlier config used `qwen3.6:35b`; the parent session on M4 appeared to run correctly.
2. **Research.agent.md** — An earlier configuration used a Ryzen model declaration and direct-session testing reportedly selected the Ryzen model, while a `runSubagent` test reportedly returned the parent's local `qwen3.6:35b`.
3. **Implementation-Ryzen.agent.md** — An earlier test reportedly showed the same fallback behavior.
4. **OllamaExecutorRyzen** — An earlier direct-session test reportedly selected `gemma4:26b` from Ryzen, while a `runSubagent` test reportedly fell back to local `qwen3.6:35b`.

These are historical reports, not current reproduction results. The earlier Research model declaration and other agent names/configurations differ from the current uploaded profiles documented above.

### Earlier Root-Cause Hypothesis

The earlier report hypothesized that the subagent tool framework did not pass the target agent's model/provider configuration through delegation and instead used the parent session's model. This was a hypothesis based on the observed behavior, not a confirmed diagnosis of an internal Copilot defect.

### Earlier Impact and Workaround

The earlier failure prevented the intended dynamic offload to Ryzen during those tests. Manually starting dedicated sessions and selecting the agent directly was recorded as a temporary workaround.

### Successful Research Delegation Test (2026-12-31)

A later Copilot transcript provides a successful end-to-end delegation example:

- The user launched the downloaded prompt `2026-12-31-research-subagent-test-prompt.md`.
- The parent agent read the task prompt and the required guidance files: `rules/GUARDRAILS.md`, `rules/ORCHESTRATION.md`, the GalaxyGame `README.md`, and `SESSION_GUIDANCE.md`.
- The parent explicitly delegated the read-only research question **“Find json_sync.sh callers”** to the Research subagent.
- The transcript reports: **“Research subagent completed successfully.”**
- The parent then proceeded to prepare the report and gather GalaxyGame branch/HEAD information.

This is concrete evidence that the Planning-to-Research delegation workflow completed successfully in this test. The transcript does **not** show the Research subagent's returned findings, nor does it independently expose runtime model/provider or endpoint telemetry. Therefore, it confirms successful delegation and completion, but should not be overstated as direct proof that the invocation executed on Ryzen at `10.6.186.50:11434`.

### Current Documentation Rule

Treat the current state as **working**. Keep the prior failure evidence for history, but do not continue describing subagent routing as broken or recommend a routing investigation solely on the basis of these superseded observations. If a future regression is observed, record the exact agent, parent session, target model/provider, invocation method, and runtime evidence before drawing conclusions.
