# Agent Model Routing — Known Gap (2026-12-31)

## Problem

Subagent invocation via `runSubagent` does **not** honor `.agent.md` model routing. All subagents fall back to the parent session's active model, regardless of the `.agent.md` configuration.

| Method | Model Routing Honored? | Result |
|---|---|---|
| Direct agent selection (fresh session) | ✅ Yes | Agent connects to configured Ollama host/model |
| `runSubagent("Research")` from parent session | ❌ No | Falls back to parent's model |

### Verified Evidence

1. **Planning.agent.md** — Config: `model: qwen3.6:35b`, Tools: `['vscode', 'execute', 'read', 'edit', 'search', 'agent']`
   - Running correctly (parent session on M4) ✅

2. **Research.agent.md** — Config: `model: http://10.6.186.50:11434/gemma4:12b`, Tools: `['read', 'search']`
   - Direct session: correctly reports `gemma4:12b` on Ryzen ✅
   - Via `runSubagent`: reports `qwen3.6:35b` (local) ❌

3. **Implementation-Ryzen.agent.md** — Config: `model: qwen3.8:latest`, Tools: `['read', 'search', 'edit', 'execute', 'agent']`
   - Same fallback behavior as Research — no routing through subagent tool ❌

4. **OllamaExecutorRyzen** (earlier test) — Config: `model: gemma4:26b`
   - Direct session: correctly reported `gemma4:26b` from Ryzen ✅
   - Via `runSubagent`: fell back to local qwen3.6:35b ❌

### Root Cause

The `.agent.md` model field is metadata parsed during direct agent selection in a fresh session, but the subagent tool framework does not pass this configuration through when delegating work. The parent session's active model is used for all delegated agents regardless of their target model.

## Impact

- **Cannot dynamically route work** to specific models during a session
- **Cannot offload compute** to Ryzen hardware via subagent delegation
- **Multi-model architecture defeats itself** — everything runs on M4 regardless
- **Planning agent cannot delegate to Implementation-Ryzen** for isolated execution
- **Cannot balance load** between Ryzen (capacity) and M4 (latency) during a session

## Impact on agent-tasks Workflow

The `agent-tasks` workflow depends on subagent delegation:
```
Planning → delegates Research (read-only) → gemma4 on Ryzen
Planning → delegates Implementation → qwen on M4
Planning → delegates Reviewer → independent assessment
Implementation → delegates isolated work to Implementation-Ryzen
```

With this gap, **none of the cross-agent delegation path works for model routing**. All agents run on the parent's host model. The workflow cannot function as designed until Copilot supports model passthrough in subagent tools.

## Workaround (Temporary)

Manually start dedicated sessions and select the agent directly:
1. Open new VS Code window → Select desired agent `.agent.md`
2. Pass task prompt/handoff manually
3. Monitor Ollama memory/load on each host

This is manual, tedious, and breaks the planning flow but works for individual agents.

## Required Fix

Copilot subagent tool (`runSubagent`) must:
1. Read the target agent's `.agent.md` `model:` field
2. Connect to the specified Ollama instance (including remote hosts)
3. Run the delegated work on that model — not fall back to the parent session's model

This is a Copilot framework bug or missing feature, not a config issue.
