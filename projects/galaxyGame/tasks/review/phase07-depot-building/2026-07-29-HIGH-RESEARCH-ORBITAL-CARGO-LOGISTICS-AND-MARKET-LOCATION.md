---
status: backlog
priority: HIGH
type: research
system_domain: ECONOMICS
mvp_alignment: OTHER
local_worker_safe: true
created: 2026-07-29
last_updated: 2027-01-01
---

## ⚡ Minimal Handoff (Copy this to send to agent)
```text
You are **Implementation Agent** — this is a TRACE/RESEARCH-ONLY task.
No code changes, no migrations, no new models. Output is a written
decision + recommendation for a follow-up implementation task.

Project: galaxy_game
Task: /Users/tam0013/Documents/git/agent-tasks/projects/galaxy_game/tasks/backlog/research/2026-07-29-HIGH-RESEARCH-ORBITAL-CARGO-LOGISTICS-AND-MARKET-LOCATION.md

STEP 0 — MOVE TASK FILE BEFORE ANYTHING ELSE (no exceptions):
  git mv projects/galaxy_game/tasks/backlog/research/2026-07-29-HIGH-RESEARCH-ORBITAL-CARGO-LOGISTICS-AND-MARKET-LOCATION.md \
         projects/galaxy_game/tasks/active/2026-07-29-HIGH-RESEARCH-ORBITAL-CARGO-LOGISTICS-AND-MARKET-LOCATION.md
  Then open the moved file and change: status: backlog → status: active
  Paste the output of both commands in chat before proceeding.

LIFECYCLE: backlog → active → completed
  - Verify with: find agent-tasks/projects/galaxy_game/tasks -name "2026-07-29-HIGH-RESEARCH-ORBITAL-CARGO-LOGISTICS-AND-MARKET-LOCATION.md"
    Only ONE result should exist.

READ FIRST (after Step 0): Task file contains all context and research questions.

CRITICAL: Save findings as MD file to summaries folder BEFORE closing out.
  Summaries path: /Users/tam0013/Documents/git/agent-tasks/projects/galaxy_game/summaries/
  Filename pattern: 2026-07-29-RESEARCH-ORBITAL-CARGO-LOGISTICS.md
```

**That's it.** Everything else should be IN this task file, not duplicated in handoff.

---

# TASK: Research — Orbital Cargo Logistics & Market Location (buy vs. physical transfer)
**Status**: BACKLOG
**Priority**: HIGH
**Type**: research
**Created**: 2026-07-29
**Last Updated**: 2026-07-29

---

## Context

**Origin**: This replaces `2026-04-16-HIGH-FEATURE-MARKETPLACE-ON-STRUCTURE.md` (now in `backlog/superseded/`), which proposed adding polymorphic ownership to `Market::Marketplace` so individual structures could each have their own marketplace. That approach is no longer believed correct — significant scope creep and reframing happened during 2026-07-29 review, summarized below.

**What's already confirmed, not up for debate**:
- `Settlement::BaseSettlement` already has `has_one :marketplace`. `Settlement::OrbitalSettlement < BaseSettlement`, so orbital settlements already inherit ONE marketplace at the settlement level. This part of the original task's gap is closed — no polymorphic Marketplace ownership is needed.
- `Inventory` uses `belongs_to :inventoryable, polymorphic: true` — individual structures can and do have their own separate `Inventory` records, distinct from the settlement's own inventory. This is the real source of the remaining gap: goods can be tracked as physically located in a specific structure's inventory, but a settlement-level marketplace has no inherent concept of "which structure actually holds this."

**The real gap, reframed through discussion**:
- Buying something should be a pure ownership change — no location constraint, should work from anywhere, against the settlement's single marketplace.
- *Loading* a purchased/owned item onto a craft is where location matters: for orbital settlements, a craft should only be able to load items that physically sit in the specific structure it's currently docked at. Owned items sitting in a *different* structure within the same orbital settlement are not loadable until either the craft relocates, or some cargo-logistics mechanism moves the goods to where the craft is.
- Surface settlements are explicitly different: it's assumed there's implicit internal transport (road/tram/etc.) between any storage building and the landing pad, so no such location check applies there. This distinction — orbital structures are physically disconnected, surface settlement buildings are not — is the reason the restriction exists for orbital and not surface.
- A candidate mechanism to bridge the orbital gap without forcing every buyer's own craft to physically relocate: **shuttles that move cargo between structures within an orbital settlement** (analogous to surface settlement's implicit internal transport, but modeled explicitly with transit time since orbital structures don't get that assumption for free). This was floated but NOT decided — see research questions below.

**Why this needs research before an implementation task is written**: multiple open design questions (see below) meaningfully change the scope and shape of any eventual implementation. Given ChatGPT/Gemini session time is a limited resource, this should be one focused research session, not resolved live during implementation.

---

## Historical research questions — superseded framing

The five questions below preserve the original July 29 research framing. Their unresolved choice between structure-specific market sections and a shared market, and their proposed shuttle alternatives, were superseded by the owner-confirmed direction recorded in the active wiki on 2026-12-29. Do not use those alternatives as current requirements. See the reconciliation addendum at the end for the remaining bounded review scope.


1. **Does the craft-docked-at-structure restriction need to exist as a hard rule at all, once/if shuttles exist?** I.e., does a shuttle system fully replace the dock-location check (cargo can always be summoned to wherever the craft is, given enough time), or does it sit alongside the dock check as a faster alternative to physically relocating the craft yourself?

2. **What is a shuttle, mechanically?** NPC-run automated logistics (no player-piloted craft involved), a player-ownable/pilotable craft type, or a fully abstract timer/animation with no underlying craft object at all? Each has very different implementation cost.

3. **What's a reasonable transit-time model for cargo movement between structures in the same orbital settlement?** Fixed time per structure-pair, distance/orbital-mechanics-based, or a flat simplified MVP constant? Should scale with the game's existing sense of "how far apart are things in the same orbital settlement," if that concept already exists anywhere in the codebase.

4. **Does this interact with any existing craft/docking mechanics already built?** Check the actual codebase (not just design docs) for an existing "craft docked at X" concept — search for docking-related associations/state on Craft models, and any existing cargo-transfer methods, before assuming this needs to be built from scratch. If something already exists, this task should reuse/extend it, not duplicate it.

5. **Does the buy/transfer split (buy = ownership change only, transfer = physical loading, gated by location for orbital) match how purchases work anywhere else in the codebase today?** Check `Market::Marketplace`, `Inventory#add_item`/`#remove_item`, and any existing order/transaction logic for how ownership vs. physical possession is currently modeled, if at all. This may already partially exist and just need extension, or may need to be introduced as a new concept.

---

## Explicitly Out of Scope for This Task
- No code changes, no migrations, no new models or associations
- No implementation of shuttles, docking checks, or transfer logic
- Output is a written recommendation + a clearly scoped follow-up implementation task description (do not create that follow-up task file — describe what it should contain, Tracy will review before it's filed)

---

## Acceptance Criteria
- [ ] All 5 research questions above answered with actual codebase evidence (grep/read results), not just design reasoning
- [ ] Clear recommendation: does the dock-location restriction need shuttles to be viable, or can it ship first without them (shuttles as a later addition)?
- [ ] Recommended shape for a follow-up implementation task, scoped small enough to avoid the scope creep that killed the original marketplace-on-structure task
- [ ] Findings saved to summaries/ as specified above

---

## Stop Conditions — escalate to user immediately if:
- Existing craft/docking code turns out to already implement something close to this, in which case the whole framing of this research task may need to change
- The buy/transfer ownership split turns out to conflict with how purchases already work elsewhere in the codebase (would be a bigger architectural question than this task's scope)

---

## Dependencies
**Blocked by**: none
**Blocks**: any future orbital cargo/marketplace implementation task
**Related tasks**: `backlog/superseded/2026-04-16-HIGH-FEATURE-MARKETPLACE-ON-STRUCTURE.md` (superseded by this task — read for full context/decision trail, not for its proposed solution)

---

## Completion Report
*Filled in by the implementing agent after completion*

---

## Reconciliation addendum — 2027-01-01

**Current status:** RETAINED FOR BOUNDED READ-ONLY RECONCILIATION. The original market-location alternatives are superseded. This remains planning/research only; it is not approved for implementation or dispatch.

### Current owner-confirmed model

Use the active wiki page `docs/wiki/logistics/player_inventory_and_settlement_storage.md` as the current design-intent reference:

- Each settlement has one shared market, including orbital settlements with physically disconnected structures.
- Market ownership/accounting is settlement-wide; goods are not represented as separate per-structure market inventories.
- Physical movement remains a separate logistics concern. Surface logistics robots handle local movement; LTR-100 is the candidate spacecraft-to-orbital-structure last-mile capability; the planned Luna cargo-transport craft is the expected inter-structure orbital transport capability.
- Item-location metadata may help identify where goods are staged, but no canonical metadata key or operational location contract is established.
- Docking does not silently change player ownership. Docked-craft capacity contributes to settlement capacity as a forgiving planning abstraction; it does not mean craft contents are physically merged into player inventory or settlement storage.
- Idle-craft fuel ledger transfers and time-based pad propellant loss are additional owner-stated gameplay intentions, not established fluid-simulation behavior.

The frozen documentation under `/docs` remains useful historical context. In particular, `docs/architecture/intent/DUAL_ECONOMY_INTENT.md` and `docs/architecture/services/ai_manager/AI_MANAGER_CONSTRUCTION_ECONOMICS.md` record the older Luna export and NPC-economy framing. They do not override the later market, ownership, and logistics decisions in the active wiki.

### Read-only source observations to carry forward

The following were rechecked against the current GalaxyGame default-branch source:

- `Settlement::BaseSettlement` owns the settlement marketplace; `Settlement::OrbitalSettlement` inherits that settlement model. `Market::Marketplace#place_order` creates and matches orders; the inspected paths do not establish a general reservation/capacity check for all order types.
- `Inventory` is polymorphically attached to its inventoryable. `Craft::BaseCraft` has a polymorphic `docked_at` association and a separate inventory.
- `Inventory#inventoryable_capacity` sums storage units attached through `base_units`. It does not include docked-craft capacity or call `OrbitalSettlement#total_storage_capacity`. The latter separately sums capacity across orbital structures. The owner-intended capacity aggregation is therefore not established by the inspected inventory-capacity path.
- `Logistics::InventoryManager.transfer_item` creates/updates the destination item with `owner = to_inventory.inventoryable`. If used to move player-owned goods into settlement storage, this would change the recorded owner. Confirm the intended owner-preservation contract and relevant callers before proposing a fix.
- The previously cited craft-loading path belongs to the retiring `AIManager::TaskExecutionEngine` (V1), not the intended `AIManager::TaskExecutionEngineV2`. It must not be used as evidence of current V2 cargo behavior. V2 requires a separate trace; see the correction below.
- The inspected code does not establish the owner-intended docked-craft capacity pooling, general market-order capacity reservation, idle-craft fuel ledger transfer, or time-based pad propellant loss.

These are bounded source observations, not a complete runtime audit. Do not infer behavior beyond the inspected paths or claim that every path has been exhaustively traced.

### Revised remaining review questions

1. **Ownership-preserving storage transfers:** Which current callers move player-owned goods between craft and settlement inventories? Does the intended player-ownership rule require preserving the source item's owner across those transfers, and what existing metadata/container model should remain authoritative?
2. **Capacity aggregation:** Where should settlement capacity checks combine settlement/structure storage and docked-craft storage? Reconcile `Inventory#inventoryable_capacity`, `HasUnitStorage`, and `OrbitalSettlement#total_storage_capacity` with the owner-confirmed forgiving-capacity rule. Do not assume that counting capacity means merging contents.
3. **Market-order capacity:** Which order paths reserve or check settlement capacity, and which do not? Establish the intended distinction between market accounting, available capacity, physical staging, and later transport without creating per-structure markets.
4. **Physical location and logistics interfaces:** Determine what location information is genuinely needed for staging/collection and how it should relate to the existing inventory/container associations. Reconcile surface local logistics, the candidate LTR-100 last-mile role, and the planned Luna cargo transport's inter-structure role. Do not invent a separate orbital shuttle system or a canonical metadata key.
5. **Evidence and boundaries:** Separate verified source behavior, tests, data-only proposals, and owner intent. Reuse the separate LTR-100 JSON review rather than duplicating its engineering/template review; the exact proposed surface LTR-100 files are still required for that review.

### Deliverables and stop conditions

- A concise evidence-backed map of current ownership, transfer, capacity, order, and physical-logistics paths.
- A gap list tied to exact current source files and tests.
- A small follow-up implementation-task proposal only after the owner reviews the evidence and confirms the intended behavior.
- Keep idle-craft fuel ledger transfer and pad loss as separate review concerns unless evidence shows they belong in this same bounded change.
- No code, migrations, models, data, manifests, UI, or task dispatch. Do not reintroduce per-structure marketplaces or make shuttle architecture a prerequisite.

**Readiness:** The old marketplace-location research framing is no longer current. The remaining audit is narrower and evidence-led; it is still not dispatchable until its scope and proposed follow-up are reviewed.


## Independent current-source cross-check — 2027-01-01

**Source:** GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`. Static source/schema review only; no runtime, DB, market simulation, or specs were executed.

The existing addendum's high-level findings remain valid. This focused recheck adds several concrete implementation gaps against the 2026-12-28 owner-intent wiki:

1. **Docked craft are not included by the settlement storage helpers inspected.** `BaseSettlement` has a `docked_crafts` association, but its `storage_capacity` / `total_storage_capacity` delegate to `storage_capacity_by_type` from `HasUnitStorage`, which sums attached units. It does not add docked craft capacity. `OrbitalSettlement#total_storage_capacity` sums structures, but `Inventory#inventoryable_capacity` does not call `total_storage_capacity`; it uses a direct `capacity` method or sums `base_units`. The effective orbital-inventory capacity path therefore needs a separate trace.
2. **Surface settlement capacity is currently bypassed by Inventory.** `BaseSettlement#surface_storage?` returns true and `surface_storage_capacity` returns `Float::INFINITY`. `Inventory#available_capacity` returns infinity for a surface-storage inventory, and `capacity_exceeded?` returns false. That does not enforce the owner-intent settlement capacity calculation for surface settlements.
3. **InventoryManager bypasses the normal add/capacity path.** `Logistics::InventoryManager.transfer_item` directly decrements a source Item and increments/creates a destination Item. It does not call `Inventory#add_item` or check destination capacity. Its source lookup uses `find_by!(name: item_name)` without an owner constraint; destination creation sets owner to the destination inventoryable, while an existing destination item is incremented without reconciling owner/metadata. This needs explicit ownership/transfer semantics before reuse as a general logistics contract.
4. **Inventory aggregation is name-based.** `Inventory#current_storage_of` and `total_stored` sum amounts without owner or location filtering. This is not sufficient by itself to implement player-owned ledger amounts plus settlement-wide shared storage.
5. **Market order reservation remains absent in the inspected path.** `Market::Marketplace#place_order` creates and matches orders; `find_matching_orders` only matches sell orders to a synthetic NPC buy order with fixed `npc_capacity = 1000`. `Market::Order` has quantity/price/fulfillment fields but no storage-reservation field. Order placement does not reserve settlement capacity or model settlement-to-settlement matching in this path.
6. **One market per settlement is present, but physical availability remains separate.** `BaseSettlement` has one `Market::Marketplace`; market orders are associated with `base_settlement`. The code does not thereby provide the owner-intended settlement-wide storage/physical-logistics semantics.

These are code-path findings, not a proposed design. The active [Player Inventory and Settlement Storage](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/logistics/player_inventory_and_settlement_storage.md) page remains the owner-intent authority: player ownership is separate from settlement capacity; docked craft capacity contributes to capacity checks without merging inventory; one shared settlement market does not remove physical logistics. Do not rewrite that intent to match current code.

**Review disposition:** keep this task in its existing Review folder. It is not dispatch authorization. The next useful review step is to map each owner-intent rule to its exact current reader/writer and decide whether the minimum follow-up is a bounded inventory-capacity task, a market-reservation task, or an explicitly deferred design gap. Do not create a broad duplicate task or implement a new unified inventory system from this review.

## Current-source recheck — 2027-01-01 (develop 0f6a0852)

A targeted recheck of the same six relevant files against the current GalaxyGame `develop` tip (`0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb`) confirms that the January 1 findings above remain applicable:

- `BaseSettlement` still has `docked_crafts`, while storage-capacity helpers still derive from attached storage units rather than adding docked craft capacity.
- `OrbitalSettlement#total_storage_capacity` still sums structures, but `Inventory#inventoryable_capacity` does not call that method.
- Surface-storage inventory still returns infinite available capacity and bypasses the ordinary capacity-exceeded check.
- `InventoryManager.transfer_item` still mutates item quantities directly without the normal `Inventory#add_item` capacity path or owner-filtered source lookup.
- `Inventory#current_storage_of` / `total_stored` remain amount-based rather than owner/location-aware.
- `Marketplace#find_matching_orders` still uses the synthetic NPC buy-order path with fixed capacity; `Market::Order` still has no storage-reservation field.

The owner-intent wiki remains unchanged in meaning: one settlement-wide market, player ownership separate from settlement capacity, docked craft capacity counted without merging contents, and physical logistics kept distinct. No runtime, database, market simulation, or specs were run. This recheck updates the source checkpoint only; it does not authorize implementation or change the review disposition.


## Current-source path reconciliation — 2027-01-01 (develop 0f6a0852)

**Scope:** focused static read of Inventory, InventoryManager, TaskExecutionEngineV2, Marketplace, TradeExecutionService, GuaranteedMarketSale, DemandService, Order, and directly relevant specs. A prior reference to V1 was corrected after owner clarification. No tests, runtime, database, or market simulation were run.

### Ownership and physical-transfer path

- **Correction: V1 craft-loading evidence is retired.** `AIManager::TaskExecutionEngine.load_materials_onto_craft` belongs to the retiring V1 implementation and is not evidence of current V2 cargo behavior. In the separately inspected `AIManager::TaskExecutionEngineV2`, `deploy_unit_from_effect` reads cargo directly from `@settlement.inventory.items` and consumes the item before creating deployed units; `transfer_resource_from_effect` currently logs a transfer message and returns `true` without moving inventory. This is an explicit V2 behavior gap, not a completed cargo-transfer path. No equivalent V2 method loading materials from `craft.docked_at.inventory` into a craft inventory was identified in this source pass. The missing operation should be assessed through the existing [Luna V2 task-effect coverage research brief](../../backlog/drafts/ai-manager/2026-12-25-HIGH-RESEARCH-LUNA-V2-TASK-EFFECT-COVERAGE.md), against the exact selected task chain, before a handler implementation draft is created.
- InventoryManager.transfer_item selects the source row by item name only within the source inventory, decrements it, and creates or increments a destination row. On creation it assigns owner = to_inventory.inventoryable; on an existing destination row it increments quantity without reconciling owner or metadata. It bypasses Inventory#remove_item / #add_item, so it also bypasses their owner/metadata selection and capacity checks. This is stronger evidence for the ownership-preservation concern: the method implements a container-to-container move, but its destination-owner assignment can convert player-owned cargo into settlement/craft-owned cargo.
- InventoryManager specs exercise project interception and quantity movement, but do not assert preservation of source ownership, metadata, destination capacity, or behavior when multiple same-name owner rows exist.
- Inventory#remove_item(name, amount, owner, metadata) accepts an owner argument but does not use it in the item query; it filters by name and metadata only. current_storage_of and total_stored likewise aggregate by name / all rows, not owner or physical location. The owner argument is therefore not currently an effective ownership filter on this removal path.

### Market execution versus physical delivery

- Marketplace#place_order creates an order and matches it. find_matching_orders only matches sell orders against a synthetic NPC buy order with hard-coded capacity 1000; buy-side matching returns no matches.
- TradeExecutionService.execute! collects tax, routes payment, calls seller_organization.remove_inventory, and creates trade, price-history, and supply-chain records. For the NPC buyer route, Marketplace::GuaranteedMarketSale only transfers funds; it does not add the purchased item to the buyer settlement inventory. The trade service records a SupplyChain row with status Awaiting Launch, but the inspected code does not perform physical delivery.
- DemandService.fulfill_buy_order pays the supplier, reduces/destroys the buy order, and updates project progress; the inspected method does not move inventory. The retired V1 craft-loading method is not evidence that V2 market fulfillment and physical delivery are joined.
- Market::Order has no storage-reservation field in the inspected model. No inspected placement or execution path reserves destination settlement capacity before accepting a trade.

### Capacity implementation detail

- Inventory#add_item first calls can_store?, then passes amount + total_stored to capacity_exceeded?; that helper itself adds total_stored again before comparing against inventoryable_capacity. This appears to double-count existing stored quantity in that branch. Existing Inventory specs stub capacity_exceeded? and can_store? for add_item examples, so those examples do not validate the real calculation.
- Surface settlement inventories report infinite available capacity and skip capacity_exceeded?, but can_store? for ordinary materials still derives available general storage from attached general storage units. Thus the surface path is not simply an unrestricted successful store: its precheck and later surface-pile fallback are separate gates. Do not describe the path as a fully working infinite-capacity policy without testing the real flow.
- Orbital settlement capacity remains split across structure aggregation and inventoryable-specific attached-unit aggregation; the inventory method does not delegate to OrbitalSettlement#total_storage_capacity. Docked craft capacity remains absent from the inspected settlement storage helpers.

### Updated disposition

The market and physical-delivery boundary is clearer: current market trade execution removes seller inventory and records a supply-chain obligation, while the inspected NPC payment and buy-order fulfillment paths do not themselves deliver inventory. Do not call buying a completed ownership-only transfer without specifying the ledger/claim representation that records the buyer's entitlement while goods remain staged elsewhere.

The minimum next review is to map the intended buyer entitlement and staged-goods representation onto the existing Item, Inventory, and SupplyChain records, then decide whether the first bounded implementation should address (a) inventory owner/capacity correctness, (b) market reservation/entitlement, or (c) physical delivery integration. These are separable concerns; do not combine them into a broad inventory rewrite. Separately, the V2 `transfer_resource` stub is a confirmed no-op at the handler level, but whether it is selected by the prepared Luna mission and what exact source/destination/location semantics it must implement are not established by this orbital-market review. Reuse the existing effect-coverage research brief to map selected actions to authoritative domain operations and persisted outcomes; create small implementation drafts only for confirmed gaps after that pass. The existing source/spec evidence is sufficient to reject a new per-structure marketplace or a shuttle prerequisite, but not sufficient to select one implementation task without the relevant evidence and owner review.

**No implementation, data, UI, task dispatch, test, Rake, or database operation was performed.**
