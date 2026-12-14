# Rails 8.1 compatibility corrections

**Purpose:** correct the defects found in the independent review of the Rails 8.1 upgrade (`projects/galaxyGame/summaries/2026-12-13-REVIEW-RAILS-8.1-COMPATIBILITY.md`). Rails 8.1 only; no 8.2 work is claimed.

**Branch:** `upgrade/rails-8.2` (existing). No new branches.

## Dispatch order
1. `2026-12-13-CRITICAL-BUG-FIX-RESTORE-CLAIMS-MODEL-SYNTAX.md`
2. `2026-12-13-HIGH-BUG-FIX-NATIVE-JSON-COLUMN-SERIALIZATION.md` (claims files depend on 1)
3. `2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md` (independent)
4. `2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md` (independent; ends at investigation and recommendation only — any resulting implementation requires a separate authorized task)

One at a time.

## Tracked separately, not in these tasks
Eager-load failures in unchanged files (including `legacy_port_adapter.rb`), missing tables, AIManager failures, other modernization.
Affects verification: `zeitwerk:check` cannot pass, and `MultiWormholeEvent` does not autoload, until those are addressed.

## Before the upgrade can move from NO-GO
Tasks 1 to 3 verified, the task 4 decision made and implemented, targeted specs run, and the eager-load failures fixed or explicitly accepted. Rake and HLT validation come later.
