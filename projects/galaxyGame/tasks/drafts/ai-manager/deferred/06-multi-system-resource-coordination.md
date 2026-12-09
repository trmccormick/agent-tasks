---
status: draft
resume: false
priority: LOW
type: feature / architecture
system_domain: ai-manager / network-coordination
mvp_alignment: Post-Luna, post-local-acquisition, multi-settlement
last_updated: 2026-12-09
---

# Coordinate resource supply across established settlements

## Objective

When multiple settlements can actually exchange resources, coordinate surplus and deficit across the existing network while reusing per-settlement acquisition and transport rules. This is a later optimization layer, not a replacement for local acquisition.

## Preconditions

- Luna/local acquisition and resupply paths are reliable.
- Foothold planning is connected to a real expansion workflow.
- At least two settlements have real inventories and operational production/consumption.
- Contracts, cargo movement, arrival, inventory receipt, and financial settlement work end to end.
- Usable route/connectivity and transport-cost inputs exist for the relevant network.

Until these conditions are met, keep this task deferred.

## Required work when unblocked

1. Inventory existing settlement, inventory, market, contract, logistics, wormhole, and AI Manager coordination APIs.
2. Identify real surplus and deficit quantities with reserve/survival constraints.
3. Rank feasible sources using actual capacity, route, delivery-time, and cost inputs.
4. Reuse local acquisition, market, GCC/USD, EAP, and logistics-go-between rules; do not duplicate them.
5. Preserve player-visible market opportunities and NPC settlement continuity.
6. Detect single-supplier/cascading risk only where the data supports it.
7. Test with multiple real settlement fixtures and verify actual cargo/inventory/ledger outcomes.

## Acceptance criteria

- [ ] The network coordinator proposes feasible surplus-to-deficit flows from actual data.
- [ ] Local acquisition remains the authoritative per-settlement path.
- [ ] Source ranking uses real route/cost/capacity inputs, not invented wormhole physics.
- [ ] Contracts, transport, arrival, inventory, and financial outcomes are verifiable.
- [ ] Player-first and NPC continuity rules are preserved.
- [ ] Multi-settlement tests cover insufficient supply, unavailable routes, and supplier failure.

## Boundaries

- No new `ResourceCoordinator` class/API until existing ownership and interfaces are reviewed.
- No wormhole physics, retargeting, or fleet-position optimization rewrite.
- No silent NPC-only market bypass.
- No dispatch before the preconditions are met.

**Status:** Draft — deferred; not approved for dispatch.
