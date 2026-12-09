---
status: draft
resume: false
priority: MEDIUM
type: architecture review
system_domain: ai-manager / resource-acquisition
mvp_alignment: Luna operational benchmark and ongoing settlement survival
last_updated: 2026-12-09
---

# Review AI Manager acquisition and shortage-escalation outcomes

## Objective

Reconcile the current local-acquisition, Earth-import, and shortage-escalation paths against the intended player-first economy and the actual persisted/delivered outcomes. This is a focused source review before implementation, not a request to build a new acquisition subsystem.

The current code review found that the local GCC path calls a player-contract method that only logs; the external USD path creates a LogisticsContract but does not itself prove delivery; the player-sell/EAP check is a placeholder; and EscalationService/EmergencyMissionService retain stubbed timing, manifest, mission-persistence, broadcast, and site-selection behavior.

## Required review

1. Trace the full local path: shortage/need → market decision → player contract → fulfillment → inventory receipt.
2. Trace the external path: EAP/price input → USD affordability gate → LogisticsContract → provider/transport scheduling → arrival → inventory receipt and financial settlement.
3. Trace shortage escalation: inventory/consumption timing, scheduled resupply, local production/harvesting, emergency player mission, and import fallback.
4. Trace `ServiceCoordinator#process_resource_requests`: verify when a request is considered available, when acquisition should be ordered, and when it may truthfully be marked fulfilled. The current condition appears to order and fulfill only when local inventory already meets the requested quantity.
5. For every step, identify the authoritative model/service/job and the persisted state that proves the step occurred.
6. Reconcile existing Market, Logistics, Contract, MaterialRequest, EscalationService, and EmergencyMissionService implementations before proposing edits.
7. Check whether current owner-confirmed player-first, GCC/USD, LDC/EAP, and NPC-corporation rules are represented by the actual path.
8. Separate immediate Luna survival/resupply requirements from later multi-system source optimization.
9. Produce a concise gap list and thin implementation drafts. Do not implement during this review.

## Acceptance criteria

- [ ] Local and external acquisition call paths are documented end to end.
- [ ] Contract creation is distinguished from contract fulfillment and delivered inventory.
- [ ] EAP enforcement and player-market behavior are verified against code, not comments.
- [ ] Escalation stubs and placeholders are enumerated with their real dependencies.
- [ ] The review identifies the smallest corrections needed for the Luna benchmark.
- [ ] The wiki is updated with verified implementation status and open design questions.
- [ ] No new acquisition, market, or logistics subsystem is proposed without evidence.

## Boundaries

- Read-only review; no code, schema, mission data, or economy-rule changes.
- Do not assume all materials are locally available or invent resource thresholds.
- Do not merge network-scale coordination into the Luna acquisition task.
- Stop for owner review if current code conflicts with the approved economy rules.

**Status:** Draft — not approved for dispatch.
