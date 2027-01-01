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

This is concrete evidence that the Planning-to-Research delegation workflow completed successfully in this test. The user also monitored the Ryzen 7 host with `ollama ps` during the delegated invocation and observed the model launch there. This runtime observation confirms that this Research invocation reached the Ryzen Ollama host at `10.6.186.50:11434`, rather than merely relying on the configured provider declaration.

The completed research report was subsequently provided by the user. It contains the Research subagent's actual reply:

- **Execution callers found:** `scripts/sync_materials_to_pi.sh:3` invokes `json_sync.sh push` with `SUBDIR=resources/materials`; `scripts/sync_to_easystore.sh:3` invokes `push` without a subset override; and `scripts/restore_from_easystore.sh:3` invokes `pull` without a subset override.
- **Direct mentions, not execution:** comments in those wrapper scripts and the usage comment in `scripts/json_sync.sh`.
- **Parent-side checks:** the parent confirmed that `scripts/json_sync.sh` exists and recorded branch `docs/qwen-edit-trial` at HEAD `a1e08b5ffc19f270f052de455bfda414f32fd306`.
- **Verification boundary:** the parent did not independently rerun grep or read the caller files to cross-check the subagent's findings, and did not separately search directories such as `tools/` or `docs/`. The three caller results are therefore the Research subagent's reported findings, not independently corroborated results.

This completes the evidence chain missing from the initial transcript: the delegated Research agent returned a substantive result, the parent received it and produced the report, and the user observed the model launch on the Ryzen 7 host with `ollama ps` during the invocation. Taken together, the transcript, returned findings, and live host observation confirm successful Planning-to-Research delegation to the intended Ryzen Ollama runtime.

### Follow-up: delegation topology and orchestration reliability (2027-01-01)

The owner clarified that the successful same-host pattern is an agent spawning another instance against the **same already-loaded model on the same hardware**. This provides a separate child context and helps prevent the parent session from accumulating too much context, but it is not the intended distributed workflow.

The owner also clarified the hardware topology and intended resource use:

- The 2018 MacBook has 64 GB RAM and is preferred for development/Docker where practical.
- The 2014 MacBook has 16 GB RAM and can also handle development/Docker workloads where practical.
- Both MacBooks are agent/planner clients and point to Ollama hosts on the Ryzen and M4.
- The M4 is a MacBook with 48 GB unified memory. It can do development work and is used for development in the office, as well as hosting Ollama.
- The Ryzen is an additional Ollama host.
- These are preferences, not fixed assignments. The goal is to use available compute and memory dynamically, while preserving M4 memory for Ollama when other machines can reasonably carry Docker/development work.

**Current owner-reported testing distinction:** same-hardware/same-loaded-model subagent spawning works better. Cross-host work can still be started manually, but planner-managed remote spawning has had reliability problems, including difficulty spawning the remote agent and avoiding timeouts during testing. This is an orchestration/reliability gap, not evidence that cross-host connectivity or Ollama routing never works.

The December 31 transcript and Ryzen `ollama ps` observation remain valid evidence of one successful planner-to-Ryzen delegation. They do not establish repeatable orchestration, predictable completion, or timeout resilience. No exact failing run transcript, timing, timeout configuration, or corresponding M4-host test has yet been attached to this record.

### Current Documentation Rule

Treat delegation as **partially successful and still under experimentation**:
- Same-host, same-already-loaded-model child instances provide useful context isolation.
- At least one planner-managed cross-host invocation to Ryzen succeeded.
- Repeatable planner-managed cross-host spawning and timeout handling remain unproven and have been reported unreliable in testing.
- Manual cross-host delegation remains a viable workaround.
- Do not describe all subagent routing as broken, but do not mark the intended distributed workflow complete either.

For each further test, record parent/child agent, client machine, target Ollama host/model, whether the model was already loaded, spawn/startup/completion times, timeout settings, actual runtime evidence, and returned result. Do not impose fixed machine roles or a Qwen-only model rule.
