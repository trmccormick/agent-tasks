# Closeout: Ryzen subagent testing and server log review (Claude web session, 2026-12-31 to 2027-01-01)

Session not linked to the owner's computers. Tracy ran all commands.
VERIFIED = read by this session on GitHub or in files and output Tracy pasted. REPORTED = stated by a person or agent.

A separate ChatGPT handoff covers the same Ryzen question: `projects/agent-tasks/handoffs/chatgpt-free-web/2027-01-01-RYZEN-RESEARCH-AGENT-VALIDATION.md`. Its controlled-run plan is still the next step.

## Setup (VERIFIED from shared files and logs)
- Ryzen `10.6.186.50`: RX 9060 XT 16 GB and RX 570 4 GB, Vulkan backend (ROCm discovery crashed), `OLLAMA_CONTEXT_LENGTH=262144`, 128 GB RAM (REPORTED).
- M4 `10.6.186.161`: runs Ollama on the network. Primary planning and implementation on `qwen3.6:35b` (REPORTED).
- `Research-Ryzen.agent.md`: `gemma4:26b (Ryzen) (customendpoint)`, tools `read`, `search`.
- `Research.agent.md`: `qwen3.6:35b` with no provider; its text still says Ryzen.
- `chatLanguageModels.json` lists only `gemma4:26b` for the Ryzen. Nothing was changed.

## Findings (VERIFIED from the pasted `server.log` unless marked)
- Examined large loads: 20 of 31 layers offloaded, about 1.8 GB of weights on the 9060 XT, the rest `CPU_Mapped`, none on the RX 570. This conflicts with an observed `ollama ps` reading of 100% GPU (REPORTED).
- All chat requests came from `10.6.186.179` (machine not confirmed). The M4 and `.175` made no chat requests.
- Five `/v1/chat/completions` 404s, 16:57 to 17:12, each under 0.25 s. Likely an unrecognised model name (inference).
- One 500 at 14:36 after 35 s.
- First call after a model unload typically took 2 to 4 minutes; one took 11m40s.
- Two calls logged at exactly `5m0s` (15:06, 18:48). With the Copilot `Headers Timeout Error` in the ChatGPT handoff, a 5-minute client limit is a candidate cause (inference, not proven). The 11m40s success shows it does not apply to every call.
- No chat requests from 20:22 on Dec 31 to the last line at 00:11 on Jan 1.
- A 200 does not show that Copilot received or displayed the report.

## Next
1. One controlled read-only run through `Research-Ryzen`, configuration unchanged. Record start and end times and match them to `findstr "GIN" "%LOCALAPPDATA%\Ollama\server.log"`.
2. Before using the `MaterialRequestService` assignment, re-check that the discrepancy still exists. The merged fix branch had a full-suite result of 5108 examples, 0 failures (see `2027-01-01-FIX-BRANCH-MERGE-CLOSEOUT.md`). This session did not check those specs.
3. After that: Gemma versus Qwen on the Ryzen, several runs each. Adding Qwen needs a second Ryzen model entry.
4. Later, one change at a time: smaller context size, longer keep-alive, `gemma4:12b` (fits the 16 GB card), or `gpt-oss:20b` (may spill).

## Open, not re-checked (from `2026-12-31-JSON-SYNC-AND-SUBAGENT-CLOSEOUT.md`)
- Push the 2014 JSON to the share (preview with `FORCE=1`); pull on the M4 without pushing its data.
- Six-link doc fix on `docs/qwen-edit-trial`; docs audit not started.

## Temporary files
- `~/Downloads/2026-12-31-research-subagent-test-prompt.md` on the 2018 laptop: held and superseded, safe to delete if present.
- `~/scratch/research-subagent-test.md`: exists only if that prompt was run; safe to delete.

## Entry for `projects/galaxyGame/status.md` (not yet added)

---

## 📝 Session Log — 2027-01-01 (Ryzen subagent log review)

- **Changed:** none (read-only).
- **Committed:** none.
- **Not committed:** none.
- **Stop condition:** closed at Tracy's request. Next: one controlled `Research-Ryzen` run (owner); see the closeout in `handoffs/claude-free-web/`.
