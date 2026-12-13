# Premium-Agent, Local Ollama, and Task-Chunking Experiments

**Date**: 2026-12-12  
**Scope**: Experiments and decisions from the premium-agent orchestration and GalaxyGame Rails diagnostic session  
**Status**: Experiment findings recorded; distributed Ollama routing remains unresolved; Rails implementation not authorized

---

## Purpose

Evaluate whether a higher-tier hosted agent (currently exercised through GitHub Copilot in VS Code) can coordinate work across the user's existing local Ollama systems, decompose larger assignments into smaller bounded tasks, and reduce reliance on premium execution while retaining premium-level planning, integration, and verification.

This was an experiment against an existing setup, not a request to design or deploy new infrastructure.

## Existing Local Ollama Setup

The user clarified that this two-machine arrangement was established months ago. A screenshot of the Ollama model lists showed the following tags on both machines:

| Machine | Host-specific 35B tag | Host-specific 27B tag | Generic tags |
|---|---|---|---|
| M4 | `qwen3.6-35b-copilot-m4:latest` | `qwen3.6-27b-copilot-m4:latest` | `qwen3.6:35b`, `qwen3.6:27b` |
| Ryzen 7 | `qwen3.6-35b-copilot-ryzen:latest` | `qwen3.6-27b-copilot-ryzen:latest` | `qwen3.6:35b`, `qwen3.6:27b` |

The user's intended arrangement:
- The M4 is the faster execution system.
- The Ryzen 7 is also available and should provide additional execution capacity, not be treated merely as a backup.
- Both systems have Qwen 3.6 35B and 27B model tags.
- Independent work should be distributable across both systems when the orchestration mechanism supports it.

The screenshot establishes that the listed tags are present in the two Ollama model inventories. It does not, by itself, establish which host a particular Copilot subagent invocation reaches.

## Copilot Subagent Dispatch Experiment

The premium agent tested VS Code/Copilot `runSubagent` dispatch using agents named `Ollama` and `OllamaExecutor`.

The agent's reported self-identification was:

| Dispatched agent name | Reported identity | Reported execution host | Reported tools |
|---|---|---|---|
| `Ollama` | GitHub Copilot in VS Code | Local Intel MacBook Pro (LIB-DCL-TRACYMK) | Full |
| `OllamaExecutor` | Claude Haiku 4.5 (Anthropic) | Unknown/remote | Full |

Neither agent identified as either Qwen Ollama instance or reported one of the host-specific Qwen tags.

**Observed limitation:** The `runSubagent` dispatch mechanism tested did not demonstrate routing to the M4 or Ryzen Ollama instances. The agent correctly recorded this as a limitation of the dispatch interface tested, not proof that the existing Ollama systems are unavailable.

**Still unknown:**
- Whether another existing Copilot/VS Code integration or configuration can route work to the M4 and Ryzen tags.
- Whether the host-specific tags are already associated with distinct tool configurations or endpoints.
- Whether both Ollama hosts can be invoked concurrently through a supported orchestration path.
- How to obtain reliable host/model/session metadata for a dispatched local-model run.

Do not infer routing from agent names. Distinguish agent self-reports from independently verified host/model identity. Do not claim distributed or parallel execution unless it is demonstrated.

## Premium-Agent Startup and Assignment Instructions

The user has been refining the generic premium-agent startup prompt and reported that the latest adjustment passed review. No further generic startup-file change was made as part of this experiment.

Until the orchestration behavior is demonstrated consistently, the user wants substantial assignment prompts to reinforce actual subagent use. The recurring assignment-level guidance should tell the premium agent to:

1. Delegate suitable independent work to available subagents rather than silently doing everything itself.
2. Break larger assignments into small, bounded, self-contained work packages.
3. Use the existing M4 and Ryzen Ollama systems where they are actually accessible.
4. Distribute independent work across both machines when practical; do not treat the Ryzen as unavailable merely because the M4 is faster.
5. Identify the actual model, host, tools, and session/execution identifier when exposed.
6. Avoid inferring routing from agent names or claiming parallel/multi-machine execution without evidence.
7. Report what was delegated, what each agent returned, and what could not be completed.
8. Have the premium agent reconcile, review, integrate, and verify the overall result.

If suitable subagent dispatch is unavailable, the premium agent must disclose that limitation rather than simulate or claim delegation.

## Intended Task-Chunking Workflow

The intended division of responsibility is:

- **Higher-tier agent:** Owns the complete problem; understands requirements and project constraints; plans the work; decomposes it; dispatches and coordinates; reviews results; handles difficult reasoning and integration; verifies the final outcome.
- **Local models:** Execute bounded pieces of work with only the relevant context, files, constraints, and expected deliverables. Examples include source tracing, inventories, independent compatibility reviews, focused implementation, and independent checks where their tools permit.
- **Higher-tier agent remains accountable:** It must inspect local-agent results and changes, resolve disagreements, and verify against the original assignment.

The goal is not to create more task-management overhead. The existing `agent-tasks` planning workflow and approved task files remain authoritative. The premium agent should derive small work packages from the approved assignment, not create a parallel task system or unnecessary task files.

The intended economic model is to concentrate premium usage on planning, difficult reasoning, coordination, integration, and final verification, while using local models for suitable bounded work. This is a goal to evaluate, not a measured cost or throughput result yet.

## GalaxyGame Rails 8.1 Diagnostic Used as a Test Case

A read-only diagnostic was assigned for the Rails 8.1 upgrade branch, `upgrade/rails-8.2`. The agent was explicitly told to use available subagents, run the relevant test in the Docker web environment, preserve the workspace, and not implement changes.

### Reported diagnostic findings

The agent reported two model compatibility failures under Rails 8.1.4.1 / Ruby 3.4.0:

1. **Atmosphere `dust`:** The schema reports `atmospheres.dust` as `t.json`; the model uses `store_accessor :dust, :concentration, :particle_size`. The agent observed a Psych `TypeError: no implicit conversion of Hash into String` during the reported test execution and initially proposed adding `store :dust, coder: JSON`.
2. **Biosphere `biome_distribution`:** The schema reports this column as `text`; the model uses the older positional form `serialize :biome_distribution, Hash`. Rails 8.1 raised `ArgumentError: wrong number of arguments (given 2, expected 1)`. The agent proposed the keyword form with `type: Hash, coder: JSON`.

The follow-up report explained the Atmosphere error as YAML/Psych deserialization of a Hash and cited the existing `store :base_values, coder: JSON` pattern as precedent. This explanation and proposed Atmosphere correction have **not** been independently established. Native PostgreSQL JSON/JSONB columns and Rails' native attribute handling need to be distinguished from text columns using Active Record serialization.

The Biosphere column is text, so serialization is appropriate, but changing the coder to JSON may change the persisted format if existing values were written using the default YAML coder. The existing stored format and backward-compatibility implications must be checked before choosing a coder.

### Current technical disposition

- No application changes were authorized or reported as implemented.
- Do not implement `store :dust, coder: JSON` solely on the evidence currently recorded.
- Determine the actual Rails attribute type and trace why Psych receives a Hash for the native JSON column.
- Determine the existing persisted format in `biome_distribution` and select a Rails 8.1-compatible approach that preserves existing data.
- The proposed fixes remain under investigation; test success after applying them has not been demonstrated.

### Test and workspace side effect

The agent reported that the correct retention spec's two examples failed with the two errors described above. Earlier in the diagnostic, it also ran a different spec and used `tee` to create `data/hlt-rspec-verification.txt`. The agent later reported that this gitignored artifact was created, contained output from the wrong spec, and was left untouched as instructed.

The diagnostic is not an implementation approval. Any subsequent implementation should be separately scoped and authorized, with the existing working tree preserved.

## Experiment Outcomes

### Established from this session

- The two local machines have host-specific Qwen 3.6 35B/27B tags in their Ollama inventories, according to the user's screenshot.
- The tested `runSubagent` names did not identify as those Qwen instances.
- The tested dispatch path therefore has not demonstrated access to the distributed Ollama pool.
- The premium agent can produce a structured diagnostic and report its claimed subagent identities, but the current test did not establish multi-host Qwen routing.
- The user wants task chunking and parallel local execution to become a normal part of substantial premium-agent assignments.
- The latest generic startup-prompt adjustment was reported by the user as passed; assignment-level reminders will reinforce delegation while the actual routing is investigated.

### Not yet established

- A working method for invoking the M4 Qwen model through Copilot subagent orchestration.
- A working method for invoking the Ryzen Qwen model through Copilot subagent orchestration.
- Concurrent execution across both Ollama machines.
- Reliable telemetry proving model, host, tool access, and session for every local dispatch.
- Measured premium-usage savings or productivity improvements from chunking.

## Recommended Next Steps

1. Finish the read-only Rails follow-up: resolve native JSON handling for Atmosphere and persisted-format compatibility for Biosphere. Do not implement until the findings are sound.
2. Separately investigate the existing Copilot/VS Code configuration and identify a supported way to target the host-specific M4 and Ryzen Ollama tags.
3. Demonstrate each host independently, then demonstrate concurrent execution of two harmless, independent assignments if the integration supports it.
4. Record actual model tag, host, tools, and execution/session identifiers where available.
5. Use a substantial but bounded future task to evaluate task decomposition, local execution quality, premium review effort, and usage consumption.
6. Only after evidence is collected, decide whether the generic premium-agent startup prompt needs another change.

---

**Overall conclusion:** The desired architecture is a higher-tier agent acting as technical lead and orchestrator, breaking work into small self-contained assignments for local models on both existing machines, then reviewing and integrating their results. The task-decomposition workflow is a clear direction; the missing piece is demonstrating a reliable dispatch path from the premium agent to the user's actual M4 and Ryzen Ollama instances.
