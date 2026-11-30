# HVAC Electrical - task templates

Method and reference data: [topics/hvac-electrical.md](../topics/hvac-electrical.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Size the circuit for an RTU
- ID: `size-circuit-rtu`
- Use when: Rooftop unit branch circuit.
- Request: Size the branch circuit for an RTU: nameplate [V/PH, MCA, MOCP, HACR OR FUSE], distance [FT], ambient [F], raceway [TYPE/HEIGHT ABOVE ROOF], conductor [CU/AL].
- Deliver: conductor size with ambient correction, OCPD type and rating (<= MOCP), voltage drop, disconnect rating and location (440.12/440.14), service receptacle (210.63), and grounding (440.9).

## Verify MCA/MOCP for equipment without nameplate
- ID: `verify-mca-mocp-equipment-without`
- Use when: Design stage before submittals.
- Request: Calculate MCA and MOCP for HVAC equipment with compressors [RLA EACH], fan motors [HP OR FLA EACH], other loads [ELECTRIC HEAT KW, CONTROLS], voltage [V/PH].
- Deliver: MCA per 440.33, MOCP per 440.22 (rounded down), conductor and OCPD sizes, and a note to re-verify against submittal nameplate.

## Size an electric duct heater circuit
- ID: `size-electric-duct-heater-circuit`
- Use when: Electric reheat or heating coil.
- Request: Size the circuit for an electric heater [KW, VOLTAGE, PHASE, STAGES].
- Deliver: current, 125% sizing (424.4(B)), subdivision need if over 48 A (424.22), conductor and OCPD per circuit, disconnect, interlocks (airflow, limits) per 424.63-65, and a panel schedule entry.

## Size a chiller feeder
- ID: `size-chiller-feeder`
- Use when: Large chiller or plant feeder.
- Request: Size the feeder for [NUMBER] chillers [NAMEPLATE MCA/MOCP OR RLA, STARTER TYPE: VFD/SOFT/WYE-DELTA], plus pumps and towers [LIST].
- Deliver: feeder ampacity, conductor and OCPD sizes, SCCR check vs available fault current [KA], starting kVA, and generator considerations.

## Coordinate mechanical schedule with panel schedules
- ID: `coordinate-mechanical-schedule-panel-schedules`
- Use when: Design coordination between disciplines.
- Request: Coordinate this mechanical equipment schedule [PASTE: TAG, V/PH, MCA, MOCP, HP, KW] with electrical.
- Deliver: electrical coordination table (tag, circuit, conductors, OCPD, disconnect, panel, notes), discrepancies (voltage mismatches, missing data, MOCP below calculated), and an RFI list for the mechanical engineer.

## Calculate HVAC impact on a service
- ID: `calculate-hvac-impact-on-service`
- Use when: Adding heat pumps or electrifying heating.
- Request: Calculate service impact of HVAC changes at [BUILDING]: existing demand [KW/A], new equipment [LIST: HEAT PUMPS, AUX HEAT, RTUs], removed equipment [LIST], noncoincident loads (220.60).
- Deliver: new calculated load, service/feeder adequacy, recommended upgrades, and assumptions.

## Troubleshoot an AC unit tripping its breaker
- ID: `troubleshoot-ac-unit-tripping-its`
- Use when: Field service issue.
- Request: Troubleshoot a [UNIT TYPE] tripping [BREAKER SIZE/TYPE]: nameplate [MCA/MOCP/RLA/LRA], measured voltage [PER PHASE], running amps [PER LEG], trip timing [ON START/AFTER RUNNING], conditions [AMBIENT, REFRIGERANT SIDE INFO].
- Deliver: ranked causes (breaker type/size, voltage, unbalance, locked rotor, ground fault, refrigerant-side high head, capacitor), field tests, and fixes.

## Check heat pump circuits including aux heat
- ID: `check-heat-pump-circuits-including`
- Use when: Residential/commercial heat pump.
- Request: Check electrical for heat pump [MODEL/NAMEPLATE] with air handler and auxiliary heat [KW, STAGES], voltage [V/PH].
- Deliver: separate circuits (outdoor unit and air handler/heat), conductor/OCPD sizes from nameplates, 125% heat sizing, subdivision, disconnects, and feeder load considering simultaneous operation.

## Plan generator support for HVAC
- ID: `plan-gen-support-hvac`
- Use when: Emergency/standby HVAC.
- Request: Plan generator support for HVAC loads [LIST: RLA/LRA, STARTERS] on a [KW] generator with other loads [KW].
- Deliver: step-load sequence with time delays, starting kVA per step, voltage dip estimate vs limit, recommendation for soft starters/VFDs, and ATS/load-shed logic.

## Specify VFDs for HVAC fans and pumps
- ID: `specify-vfds-hvac-fans-pumps`
- Use when: Mechanical spec coordination.
- Request: Specify VFDs for HVAC [LIST: TAG, HP, VOLTAGE, FAN/PUMP], BAS interface [BACNET/HARDWIRED], bypass [Y/N], location [MECHANICAL ROOM/ROOFTOP].
- Deliver: requirements table (rating, enclosure, input reactor/harmonics, bypass type, disconnect, BAS points), electrical sizing per drive, and installation notes.

## Review an HVAC electrical design
- ID: `review-hvac-elec-design`
- Use when: QA of drawings.
- Request: Review HVAC electrical on these drawings [PASTE: EQUIPMENT, CIRCUITS, CONDUCTORS, OCPD, DISCONNECTS, RECEPTACLES]. Check against NEC 440/424/430/210.63/110.26, MCA/MOCP compliance, HACR requirements, SCCR, rooftop ambient correction.
- Deliver: findings table (item, issue, NEC reference, correction).

## Size a mini-split / VRF system electrical
- ID: `size-mini-split-vrf-system`
- Use when: Multi-zone systems.
- Request: Size electrical for a VRF/mini-split system: outdoor units [MCA/MOCP EACH], indoor units [POWER SOURCE/FLA], branch selectors, controls.
- Deliver: circuit list, conductor/OCPD per unit, indoor unit circuit grouping per manufacturer, disconnects, and panel space needs.

## Write the electrical coordination section of an HVAC spec
- ID: `write-elec-coord-section-hvac`
- Use when: Division 23/26 coordination.
- Request: Write a Division 23/26 coordination section for [PROJECT]: who provides starters, VFDs, disconnects, control power, interlock wiring, BAS wiring, smoke detector wiring; submittal re-verification of MCA/MOCP; SCCR requirements.
- Deliver: responsibility matrix (item, furnished by, installed by, wired by) and spec text.

## Quick estimate of HVAC electrical load
- ID: `quick-est-hvac-elec-load`
- Use when: Early design load estimate.
- Request: Quick estimate HVAC electrical load for [BUILDING TYPE, AREA FT2, CLIMATE, SYSTEM TYPE].
- Deliver: cooling tons estimate, kW/ton assumption, fan and pump kW, heating kW if electric, total kVA and amps at [VOLTAGE], and the main assumptions.

## Calculate SCCR for rooftop equipment
- ID: `calculate-sccr-rooftop-equipment`
- Use when: High available fault current near service.
- Request: Check SCCR for HVAC equipment [LIST: TAG, MARKED SCCR] supplied from [TRANSFORMER KVA/%Z or AVAILABLE FAULT], feeder [SIZE/LENGTH].
- Deliver: available fault current at each unit (point-to-point method), comparison with marked SCCR, and options (current-limiting fuses, longer conductors, higher-rated equipment).

## Create an HVAC electrical commissioning checklist
- ID: `create-hvac-elec-commissioning-checklist`
- Use when: Start-up verification.
- Request: Create an electrical start-up checklist for [EQUIPMENT TYPES]: nameplate vs installed OCPD/conductors, torque of terminations, voltage and unbalance, phase rotation, insulation resistance, disconnect and receptacle, grounding, control interlocks, BAS points, running current vs RLA/FLA.
- Deliver: checklist with acceptance criteria.

## Explain MCA and MOCP to a contractor
- ID: `explain-mca-mocp-contractor`
- Use when: Training or field dispute.
- Request: Explain to [ELECTRICIAN/CONTRACTOR] what MCA and MOCP mean on [EQUIPMENT] nameplate [VALUES], why conductors are not sized at 125% of MCA, why breakers cannot exceed MOCP, and what HACR means.
- Deliver: plain-language explanation with a worked example and common mistakes.

## Plan electrification of a gas-heated building
- ID: `plan-electrification-gas-heated-building`
- Use when: Converting to heat pumps.
- Request: Plan electrification of [BUILDING: AREA, EXISTING GAS EQUIPMENT, HEATING LOAD MBH] with [HEAT PUMP/VRF/ELECTRIC BOILER] options.
- Deliver: estimated new electrical load (including backup heat at design temperature), service/transformer upgrade needs, distribution changes, and a phased implementation plan.

## Generate an HVAC equipment electrical schedule spreadsheet
- ID: `generate-hvac-equipment-elec-schedule`
- Use when: Electrical schedule for drawings.
- Request: Generate an equipment connection schedule for [PASTE MECH EQUIPMENT LIST].
- Deliver: spreadsheet-ready table (tag, description, location, V/PH, MCA, MOCP, HP/KW, circuit, conductor size, conduit, OCPD, disconnect type/size, starter/VFD by, BAS interface, notes) with formulas/rules described for conductor and OCPD checks.

## Size condensing unit and evaporator circuits for refrigeration
- ID: `size-condensing-unit-evaporator-circuits`
- Use when: Walk-in coolers and freezers.
- Request: Size circuits for refrigeration [CONDENSING UNITS: MCA/MOCP; EVAPORATORS: FANS + DEFROST HEATERS KW; DOOR HEATERS], voltage [V/PH].
- Deliver: circuits per component, defrost heater 125% sizing, interlocks (defrost timer, door switch), disconnects in sight, receptacle requirement, and panel schedule entries.
