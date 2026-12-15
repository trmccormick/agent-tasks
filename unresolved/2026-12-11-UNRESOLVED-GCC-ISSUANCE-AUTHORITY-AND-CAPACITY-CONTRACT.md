# Unresolved: GCC Issuance Authority and Hardware-Capacity Contract

**Origin:** `2026-09-14-HIGH-FEATURE-GCC-MINING-SATELLITE-UNIFIED-HARDWARE-CAPACITY-AND-SIMULATION-LOOP-INTEGRATION.md` and its September 14 review package.  
**Disposition:** The runtime/scheduling portion is covered by the HLT Prototype Backend Readiness package. The remaining economic and calculation-policy choices are preserved here as unresolved; the old P0 task was never approved for dispatch.

## What remains established

- The small Mk1 satellite is intended to support GCC mining and communications; the oversized generic satellite is deferred to Mk2.
- GCC mining output is fit-driven: installed compatible computing capacity supplies mining capability, and supported module/rig effects may modify it. This design rule is now recorded in `docs/wiki/engineering/small_satellite_platforms.md`.
- The HLT Prototype Backend Readiness package owns the practical runtime work: one authoritative mining trigger, no duplicate jobs/credits, correct energy use, and exactly-once credit to the intended account. Do not create a parallel implementation task from the old P0.

## Unresolved decisions from the held September proposal

### 1. GCC classification and issuer authority

The active Markets wiki currently calls GCC **Galactic Crypto Currency** and uses the `cryptocurrency.gcc_mining` configuration namespace. The September 14 review package proposed instead describing GCC as a fiat-like virtual-ledger currency and LDC as the sole initial authorized issuer. The package explicitly stated that Gemini review and Tracy's approval were still required before dispatch; no owner-approved resolution is established by the current record.

Open questions:
- Should the active terminology change from "Galactic Crypto Currency" to a fiat-like ledger-currency description, or should the current name/classification remain?
- Is LDC the sole initial issuer, and what exact authorization evidence must the runtime enforce?
- Are future compute facilities eligible only through explicit LDC authorization, or is that merely a proposal?
- How are pre-seeded reserves distinguished from newly issued GCC, transfers, virtual-ledger obligations, and other account movements?
- Which account is the canonical recipient for an issuance event: the satellite's `account`, its owner's GCC account, the LDC GCC account, or conditional routing? Verify whether the first two resolve to the same persisted account in the actual owner/delegation model. Issuer authority and recipient routing are separate decisions.

Do not implement an LDC-only authorization guard or rewrite active currency terminology until the owner confirms the policy.

### 2. Hardware capacity calculation

Current source contains two independent calculations:

- `Craft::BaseCraft#recalculate_stats` (current source around lines 372–390) reads the satellite's `base_mining_rate_gcc_per_hour`, fitted-computer bonuses, and GPU-rig bonuses, then stores `current_mining_rate_gcc_per_hour`.
- `CryptocurrencyMining#mine_gcc` uses `mining_units` and `MiningUnitAdapter`, then applies thermal/processing/direct effects. It does not read the stored `current_mining_rate_gcc_per_hour`.
- `MiningUnitAdapter#extract_mining_rate` currently falls back to `45.0` when expected rate metadata is absent.

The held task proposed a single canonical capacity calculation, removing/deprecating the satellite's flat `1000 GCC/hour` base-rate field, and returning zero plus diagnostics when fitted hardware lacks rate metadata. A provisional architecture note compared a shared calculation with making the current mining path canonical; it did not establish a final owner decision. The old review package also said repository-wide consumer inventory and runtime differential validation were still incomplete.

Open questions:
- Is `current_mining_rate_gcc_per_hour` intended as a displayed/statistical value, or should it be removed as unused?
- Which calculation is authoritative for actual issuance and displayed capacity?
- Should missing fitted-unit rate metadata produce zero/diagnostics, or is a documented fallback valid for some generic computer units?
- Is the capacity model additive across qualifying processors, and which installed components qualify?

Do not remove the base-rate field, change the fallback, or merge the two calculations until the owner selects the intended contract and the relevant consumers/tests are inventoried.

### 3. Time and power basis

The source uses a `0.18` conversion in direct mining boosts, with a comment describing it as an assumed per-operation conversion. The historical review package reported that it converted an hourly rate to a per-operation deposit amount, but it also cautioned that it was not proven to be the shared simulation tick duration. The active Game Time wiki leaves subsystem processing cadence, exact numeric rates, and the relationship between game-time progression and processing cadence open. Owner clarification (2026-12-11): a 24-hour *game-time day* is the intended accounting window for reconciling mining, battery charge/discharge, and robot activity. It is not a real-world hour. This does not settle the simulation tick duration or any wall-clock conversion.

Open questions:
- What time unit does each hardware capacity value represent?
- How should the simulation advance game time, and what tick duration (if any) should it use? Keep this distinct from the 24-hour game-day accounting window.
- How is potential hourly capacity converted into actual issuance over an elapsed game-time interval?
- What power/battery conditions limit actual issuance, and is battery behavior continuous, event-based, or tied to the shared game-time interval?

Do not treat `0.18` as a global tick, set a fixed number of operations per game day, or tune power/issuance rates from the legacy task's assumptions.

## Current work boundary

The old task's game-loop, scheduler, account-credit, and power-path concerns are already captured in:

`projects/galaxyGame/tasks/drafts/03-hlt-prototype-launch/backend-readiness/README.md`

That workstream must verify current source and the actual Mk1 local data. This unresolved record does not authorize additional code changes or create a second satellite-mining task.
