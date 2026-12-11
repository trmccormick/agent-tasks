# Unresolved: HLT In-Flight CO₂ Processing

**Origin:** `2026-09-19-HIGH-FEATURE-VENUS-SKIMMER-IN-FLIGHT-PROCESSING.md`  
**Disposition:** Preserve the later HLT Mk2 onboard fuel-support capability, but do not implement the old fixed-fraction/market-driven workflow. The exact process, execution event, and equipment fit remain open.

## Established direction

- HLT Mk2 captures the actual Venus atmospheric mixture and retains recoverable constituents as cargo.
- Onboard processing is limited to obtaining the craft's own mission fuel and operational reserves. The craft is not a mobile bulk refinery.
- CO₂ processed onboard must be removed from the cargo available to Luna. All products and coproducts must be accounted for.
- CO may be vented, retained with mixed-volatiles cargo, or stored in optional dedicated capacity. These are options; no automatic market-based routing rule is approved.
- This is later HLT Mk2 work, not an HLT Prototype dependency.

See `docs/wiki/logistics/skimmer_and_mixed_volatiles.md`.

## Corrections to the old task

### Stoichiometry

For `CO₂ → CO + ½ O₂`, the balanced mass fractions are:

- O₂: `16/44` of converted CO₂ mass.
- CO: `28/44` of converted CO₂ mass.

The old task used `32/44` O₂ and `12/44` CO, which is incorrect. Any later implementation must also apply the selected process efficiency and preserve a complete mass balance.

Gaseous O₂ production is not the same operation as LOX storage. Liquefaction, cryogenic storage, energy demand, heat rejection, and tank interfaces must be defined separately.

### Processing and routing choices still open

1. **Processing quantity:** The owner direction is mission fuel and operating reserves only. A fixed 50% cracking fraction is not approved. Define the amount from the actual mission fuel/reserve requirement and the installed equipment.
2. **CO destination:** Optional dedicated CO storage, retention in mixed cargo, or venting are possible. The September task's market-price threshold is not approved.
3. **Venting location:** A craft cannot automatically return CO to Venus's atmosphere after it has departed. Define when and where venting is possible and how any loss is recorded.
4. **Equipment and energy:** Define the actual CO₂ conversion process, efficiency, energy/heat requirements, product phase, and installed tank/storage interfaces. Do not assume a `craft.tanks` association or direct gas-to-LOX transfer.
5. **Execution event:** `Mission::TransitEngine` is a stateless transfer planner and arrival-gate helper, not an in-flight processing loop. Its `has_arrived?` helper is not a transit tick. The mission/craft execution event that should trigger processing must be established before implementation.
6. **Cargo representation:** Reuse the agreed mixed-volatiles Item and preserve constituent mass. Subtract processed CO₂ from cargo and track all produced/retained/vented products without duplicating or losing mass.

## Do not carry forward

- No fixed 50% CO₂ conversion fraction.
- No market-price threshold as the CO routing authority.
- No `TransitEngine.process_in_flight_chemistry` hook.
- No assumption that O₂ is already LOX.
- No assumption that CO vented during transit returns to Venus.
- No new service or code task until the process, execution event, and operational-data/equipment contract are decided.

No implementation task is ready yet. This unresolved record preserves the design boundary without pulling later Venus Mk2 work into the current HLT Prototype.
