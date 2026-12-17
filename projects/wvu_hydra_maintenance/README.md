# WVU Hydra Maintenance

Shared inventory, cross-application maintenance findings, and reusable operational guidance for WVU's legacy Hydra Head applications and related systems.

## Scope

- Track shared runtime, dependency, infrastructure, security, and operational concerns across the applications.
- Record application-specific differences and exceptions; do not assume identical configurations.
- Keep legacy Hydra work focused on maintenance and migration support for WVU Knapsack (Hyku), rather than broad modernization.
- Include ACDA in the wider maintenance inventory while preserving its distinct architecture (including PostgreSQL).

## Organization

- `reports/` — dated cross-application findings and incident reports.
- `inventory/` — maintained application/runtime inventory as it is established.
- `tasks/` — approved and draft work following the standard task lifecycle.

Application-specific implementation and status remain in each application's project folder. Shared reports should link back to those records rather than duplicate their full task histories.

## Evidence rules

Distinguish repository configuration from deployed runtime state, and distinguish service connectivity from end-to-end operational capability (including import, recovery, and migration workflows). Mark unverified deployment details and test-environment scope explicitly.
