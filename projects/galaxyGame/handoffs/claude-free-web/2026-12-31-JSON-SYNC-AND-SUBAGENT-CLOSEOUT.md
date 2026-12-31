# Closeout: JSON sync, data fix and subagent checks (2026-12-30 to 31)

Claude web session. VERIFIED = read on GitHub or shown in output; REPORTED = said by the owner or an agent.

## Done
- VERIFIED: new sync scripts (`scripts/json_sync.sh` and three wrappers) on `develop` (`e53bc334`) and `main` (`8f3ee802`). Share: `/Volumes/easystore/galaxy_game_sync/json-data`.
- VERIFIED: 2018 laptop pulled 3,526 files. Older backup moved to `galaxy_game_sync/archive-old-intel-backup`; 140 files found only on the 2018 laptop are in `galaxy_game_sync/only-on-2018.tar.gz`.
- VERIFIED: `main` merged into `develop` (`a1e08b5f`). `marketplace_spec.rb` came across and has not been run.
- REPORTED: `xenon` added to `fuel_tank_s_mk2` operational data on the 2014 laptop. It reaches the share with the 2014 push.

## Open
- Engine task `2026-12-29-HIGH-FEATURE-ENGINE-V2-RUN-NEXT-TASK-OUTCOMES` belongs to another Claude session. Task file still in `tasks/backlog/current` when last checked.
- 2014 JSON push: preview first, with `FORCE=1`. Run from an up-to-date `develop`.
- Fix branch `fix/missions-v2-phase-ref-and-v2-suffix` (`46d5c221`): no full-suite result seen since the `develop` merge; it has the old sync scripts.
- M4 data: set aside and pull; do not push its existing copy.
- Satellite RCS (numbers still being tuned): Mk1 xenon cold gas on the existing tank; Mk2 hydrazine with a second tank. Demonstrator uses Mk1.
- Docs audit, not started: edits to retired docs since 2026-11-02. No reverts without the owner.
- 2018 laptop: branch `docs/qwen-edit-trial` holds the uncommitted six-link fix. Diff reviewed; ready to commit. 14 old stashes not reviewed.

## Subagents
- Edit trial: edit correct, but Ryzen and M4 logs showed no chat request from the 2018 laptop, so it was not shown to be Qwen.
- 2018 `OllamaExecutor.agent.md` asks for retired `qwen3.5:27b` (likely cause of fallback). `Ollama.agent.md` has no `model:` line. Both use `/Users/tam0013` paths and `docs/new_agent/README.md`.
- M4: no `OllamaExecutor.agent.md`. `-copilot-m4` qwen3.6 models have reported tool problems; removal not confirmed (check `ollama ps` first).
- REPORTED, unconfirmed: an M4 Qwen agent delegated to a `Research` subagent on Ryzen `gemma4:26b`. Confirm in the Ryzen log (requests from `10.6.186.161`).

## Cleanup (safe to delete)
- 2018: `~/scratch/thrusters.zip`, `~/scratch/qwen-edit-trial.md`, `~/scratch/haiku-subagent-answers.md`
- 2014: `~/scratch/engine-v2-review.diff`, if still there
