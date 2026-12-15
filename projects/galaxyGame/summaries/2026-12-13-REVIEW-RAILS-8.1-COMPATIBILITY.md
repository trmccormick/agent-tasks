# GalaxyGame Rails 8.1 Compatibility: Independent Review (runtime-verified)

## Verdict: NO-GO

The upgrade commits broke two model files, the `dust` change misreads existing data, and `AccessPoint` cannot load. This replaces the static review, which wrongly called the syntax conversion complete and accurate: it missed the two syntax errors.

**Reviewed:** `upgrade/rails-8.2` at `6f7491cf`, Rails 8.1.4.1, development database `galaxy_game_development`. Working tree: two untracked spec files, outside the reviewed changes. This is a Rails 8.1 result, not 8.2.

## Status of the three findings

| Finding | Status | Attribution |
|---|---|---|
| 1. `AccessPoint` enum without a column | **Confirmed** | Upgrade regression |
| 2. `Atmosphere#dust` read change | **Confirmed** | Introduced by Haiku |
| 3. 13 `coder: JSON` on `json` columns | **Partly confirmed**: 6 shown to fail, 7 blocked by other errors | Pre-existing by source reading |

### 1. AccessPoint: confirmed
Both attribute-type resolution and `.new` fail:

    Structures::AccessPoint.new: RuntimeError: Undeclared attribute type for enum 'conversion_status'

Columns present: `id, name, size, position, access_type, lavatube_id, created_at, updated_at`.

### 2. Atmosphere#dust: confirmed
48 of 81 rows are JSON strings holding YAML. The new code returns them as `String`:

    id=4 raw="---\nconcentration: 0.1\nproperties: Sulfuric acid clouds and volcanic ash\n"
      read as String: "---\nconcentration: 0.1\n..."

Inferred from Ruby `String` behavior, not executed: `dust['concentration']` returns the text `"concentration"`, so `.to_f` silently gives `0.0`, and adding to it raises `TypeError`. That the old `store` call read these as hashes rests on the code; 7.0 was not run.

### 3. JSON coder declarations: partly confirmed
All 13 columns are confirmed as native `json`.

| Model | Declarations | Runtime result |
|---|---|---|
| `PlayerContract` | 4 | `ColumnNotSerializableError` (reported on `requirements`) |
| `InsurancePolicy` | 2 | `ColumnNotSerializableError` (reported on `risk_factors`) |
| `Claims::ClaimDenial`, `ClaimPayout` | 2 | Not reached: syntax error |
| `StoryEvents::MultiWormholeEvent` | 5 | Not reached: file defines top-level `MultiWormholeEvent` |

The 7 unreached declarations should fail the same way once their files load. That is inference. "Also failed on 7.0" comes from reading the 7.0.10 source.

## New findings

### Critical: Haiku's commit `6f7491cf` broke two files
`claims/claim_denial.rb` and `claims/claim_payout.rb` each lost the `end` that closes `module Claims`. Both raise `SyntaxError` at line 10. The diff confirms the commit removed it.

### High, pre-existing: the application cannot eager load
`zeitwerk:check` fails, which disproves the reported eager-load success. Production has eager loading on, so I expect it cannot boot from this branch.

| File | Problem |
|---|---|
| `services/game_service.rb` | Defines `Game`, not `GameService` |
| `services/lookup/legacy_port_adapter.rb` | Syntax error, line 198 |
| `models/orbital_depot.rb` (retired) | Syntax error |
| `models/ai_colony_manager.rb`, `models/locations.rb` | Expected constant not defined |
| `models/story_events/multi_wormhole_event.rb` | Namespace mismatch |
| `models/player_colony.rb` | Superclass is a module |
| `models/units/computer.rb` | Calls `describe` outside a spec |

The upgrade did not change these defects. Services and `lib` were not swept file by file, so there may be more.

## Limits of this run
- 13 models reported `private method 'try' called for ... PG::Result`. **My check script caused that message** by defining a top-level `try`, which hid the real error. Missing tables are the likely cause (none found in `schema.rb` for the names I checked).
- The `AiManager::Cycler` error is also from my script, which did not apply the app's `AIManager` inflection.
- No specs were run. Haiku's spec counts and the 23 AIManager failures remain unverified.
- Earlier Medium and Low items (`AtmosphereConcern` behavior, `Deprecation.warn`, `units` alias, factory callback) remain static findings.

## Correction assignment for Haiku
Small, separate tasks, in order:

1. **Claims files:** restore the missing `end` in both.
2. **JSON columns:** remove the 13 `serialize` lines. Accept when each model can be instantiated and a hash survives save and reload (in test).
3. **`dust`:** restore the original `store :dust, accessors: [...]` line. Accept when both a string-encoded row and a non-string row read as a hash. Do not migrate data in this task.
4. **`AccessPoint`:** owner decides between a real column and a non-persisted `attribute` of the mapping's value type. The second keeps 7.0 behavior.

**Tracked separately (pre-existing):** the eager-load failures, missing tables, AIManager failures. The `MultiWormholeEvent` namespace fix is needed before task 2 can be verified for that model.

**Before changing to GO:** `zeitwerk:check` result recorded, targeted specs run, and tasks 1 to 4 verified. If the eager-load failures stay open, the most this can become is GO WITH CONDITIONS, with them explicitly accepted.

**Later, not part of this review:** Rake and HLT validation.
