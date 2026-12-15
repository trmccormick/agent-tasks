# Consortium Profit Distribution / Dividends — Unresolved Option

**Status:** Unresolved design option  
**Area:** World Trade Consortium (WTC) / organization finance  
**Disposition:** Retain as an available option; do not implement or test as a requirement.

## Context

Consortium profit distribution or dividends may be one possible way for the WTC to distribute surplus to its members. The project's ownership, governance, and financial model have not yet established whether this is how the WTC should operate.

The earlier review found a dormant `BaseOrganization#distribute_consortium_profits` method, but that does not establish an implemented feature or an approved design:
- the current revenue and cost calculations return `0.0`;
- no active caller was identified;
- the method records financial transaction entries but does not itself transfer account balances.

## Decision boundary

Keep profit distribution/dividends available for consideration when the WTC's broader financial and governance model is decided. Do not create implementation work, add tests that formalize this behavior, or assume it is part of the current design before that decision.

The durable design note is in `docs/wiki/storyline/04_institutions_and_factions.md`.
