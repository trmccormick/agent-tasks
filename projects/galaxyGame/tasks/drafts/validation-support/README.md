# Validation Support

**Role:** Supporting verification across the active workstreams  
**Status:** Draft organization only

Keep targeted validation and baseline evidence here when it supports StarSim planetary-generation fixes, JSON materials and blueprint-build corrections, or HLT prototype readiness.

## Current RSpec evidence — 2026-12-06

Latest supplied full-suite result: **4,963 examples, 146 failures, 53 pending**. The initial failure inventory and task reconciliation are recorded in [the Dec 6 RSpec triage report](../../summaries/2026-12-06-RSPEC-FAILURE-INVENTORY-TRIAGE.md).

Existing asset investigations:
- [Terrain/biome asset-path contract reconciliation](../visual-asset-generation-and-presentation/2026-12-06-HIGH-BUG-FIX-TERRAIN-BIOME-ASSET-PATH-CONTRACT.md) — 113 failed examples grouped under one shared path-contract investigation.
- [AssetRegistry artifact-path spec isolation](2026-12-06-MEDIUM-TEST-FIX-ASSET-REGISTRY-PATH-SPECS.md) — two artifact-path examples.

Additional bounded draft:
- [UnitModuleAssembly inventory-seeding and storage-fixture diagnosis](2026-12-06-MEDIUM-TEST-FIX-UNIT-MODULE-ASSEMBLY-INVENTORY-SETUP.md) — eight recurring failures; first establish that inventory seed calls actually persist items before changing assembly code.

The remaining failures are mapped to existing review/draft work or explicitly held in the triage report. Do not create remediation tasks from the failure count alone.

Validation is not a separate numbered development phase or a reason to delay independent parallel work. Define checks from the relevant code, wiki contracts, and task acceptance criteria. Use cross-workstream integration checks only where there is an actual dependency.

This folder is not a dispatch queue.
