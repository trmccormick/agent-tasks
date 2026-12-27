# Demonstrator scenario scripts — plan (2026-12-26)

Owner direction: integration tests are scripts in `galaxy_game/integration-tests/`, not RSpec and
not rake. They run accelerated on the test database. The rake stays for dev-database asset setup.

Run one step at a time. Copy the file to ~/Downloads and tell the agent:
`Read ~/Downloads/<file> and follow it exactly.`  Review and commit before the next step.

| Step | File | Done when | Status |
|---|---|---|---|
| 1 | step1-scenario-helper.md | smoke passes and its record is rolled back | done, galaxyGame 60ee9366 |
| 2 | step2-handoff-scenario.md | every check passes, or a real gap is reported | not started |
| 3 | step3-gcc-mining-scenario.md | mined GCC reaches an account | not started |
| 4 | (not written) retire the six old GCC mining scripts | step 3 passes | not started |

Survey (static read only, nothing run): three old mining scripts require the missing
`app/services/craft_factory_service`; all six are stale candidates. Others: revisit later.

Later: move the rake's deploy and fit code to one place both call; game-loop version;
AI Manager chosen operation; launch-charge checks.

Supersedes the RSpec prompt `qwen-demonstrator-handoff-spec.md` (do not use).
