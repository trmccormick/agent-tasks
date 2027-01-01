# 2027-01-01 — ChatGPT Free Web Handoff: Ryzen Research Agent Validation

## Session closeout

**Status:** Paused at the user's request. No further tests or configuration changes tonight.

## Current setup

- Active Copilot client for the latest validation work: 2018 MacBook.
- Ollama hosts: M4 at `10.6.186.161` and Ryzen 7 at `10.6.186.50`.
- Ryzen has 128 GB system RAM, a 16 GB newer AMD GPU, and an older 4 GB AMD GPU.
- `Research-Ryzen.agent.md` is configured for `gemma4:26b` through the Ryzen custom endpoint at `http://10.6.186.50:11434`.
- The 2018 MacBook successfully queried Ryzen's `/api/tags` endpoint and received the installed model inventory.
- No agent profile or model configuration changes were made during this investigation.

## Evidence gathered

- Ryzen server logs show a large-model load with approximately 15 GB of CPU-mapped buffers and approximately 1.8 GB of Vulkan buffers on the newer GPU; the older RX 570 received zero layers in the examined load.
- This makes CPU/RAM-backed inference and slow response times plausible contributors to delayed or missing Copilot subagent output. It does **not** establish the cause of any specific missing report.
- The logs include five fast HTTP 404 responses consistent with model-name mismatches, one HTTP 500, and subsequent HTTP 200 chat responses.
- HTTP 200 establishes that Ollama returned a successful HTTP response; it does not establish that Copilot received or displayed the subagent report.
- The earlier `ollama ps` observation reported 100% GPU for Gemma 26B. Its relationship to the CPU-mapped buffer evidence has not been reconciled; do not treat either observation alone as a complete account of placement.
- The server log excerpt had no chat requests after 20:22 on December 31 through its final entry around 00:11 on January 1. This only establishes that no later chat requests appear in that log excerpt.
- A prior Copilot dispatch surfaced `Headers Timeout Error` from the Ollama provider while waiting for response headers. This is consistent with a delayed response but is not proof of the underlying cause.
- A direct `/api/chat` inference probe was suggested but has not been confirmed as run.
- The MaterialRequestService discrepancy remains the candidate real, read-only research assignment for a controlled test.

## Next session — first priority

Run one controlled, real read-only research assignment through `Research-Ryzen`, keeping the current configuration unchanged.

During the run, capture three independent observations:

1. **Request arrival:** Does the corresponding chat request reach the Ryzen server? Record the timestamp and matching log entry.
2. **Inference completion:** Does Gemma complete the request, and what are the elapsed time and model-placement observations from `ollama ps` / server logs?
3. **Copilot delivery:** Does Copilot receive and display the Research agent's complete report?

Use the MaterialRequestService discrepancy assignment already discussed:

- Trace `MaterialRequestService` and `MaterialRequestSystem` and the two related specs.
- Determine why the specs observe two material requests where four are expected.
- Classify the cause as service logic, test/factory setup, or a local/gitignored data dependency.
- Read-only only: do not run tests, edit code/data, or trace downstream consumers.
- Stop once the cause is identified and supported by evidence.

Record the exact start/end times so the Copilot outcome can be correlated with Ryzen logs. Do not infer model identity from the agent's self-report alone.

## Deferred decisions

- Do not change model/profile configuration before the controlled run.
- Do not lower context settings or alter GPU configuration based on the current incomplete evidence.
- After the first controlled run, decide whether a comparison with `gemma4:12b` or another model is warranted.
- Keep the existing M4/Ryzen role separation under evaluation; do not assume routing is fully proven yet.

## Stop point

No additional work is authorized by this closeout. Resume from the controlled Research-Ryzen validation above in a later session.
