---
name: hvac-electrical
description: Designs and checks the electrical side of HVAC and refrigeration equipment per NEC Article 440, 430 and 424 - MCA/MOCP verification, branch circuit and feeder sizing for RTUs, chillers, heat pumps, split systems, electric heat, VFD fans and pumps, disconnects, service receptacles, noncoincident loads, coordination with mechanical schedules and generator starting. Use when asked to "size the circuit for an RTU", "verify MCA and MOCP", "size a chiller feeder", "electric duct heater circuit", "HVAC disconnect requirements", "coordinate the mechanical schedule with electrical" or "why does the AC trip the breaker".
---
# HVAC Electrical

Task templates: [tasks/hvac-electrical.md](../tasks/hvac-electrical.md)

## When to use
- Coordinating mechanical equipment schedules with panel schedules and one-line diagrams.
- Sizing branch circuits, OCPDs and disconnects for packaged rooftop units (RTU), condensing units, heat pumps, chillers, cooling towers, AHUs, fan coils, VAV reheat, electric duct heaters and unit heaters.
- Sizing a feeder or service where HVAC is a dominant load (noncoincident heating/cooling, largest motor).
- Field troubleshooting of compressor/fan tripping, voltage problems, phase loss, nuisance trips on start.
- Generator/UPS coordination for HVAC loads (chillers, CRAC units) including starting kVA.

## Inputs to ask for (if missing)
1. Equipment nameplate or submittal data: voltage/phase, MCA, MOCP ("Max fuse or HACR breaker"), RLA per compressor, FLA per fan, electric heat kW, SCCR.
2. Mechanical schedule (tag, location, quantity) and which items are on VFDs or soft starters.
3. Distances and installation (rooftop conduit, ambient temperature adjustment, conductors in sunlight).
4. Panel/service voltage and available fault current at the equipment.
5. Operating modes: heating and cooling simultaneous or not; heat pump auxiliary/emergency heat staging.
6. Standby power requirements (which units on generator) and starting method.

## Method
### Step 1 - Use the nameplate MCA and MOCP (NEC 440.4(B), 440.33, 440.22)
- Conductor ampacity >= nameplate MCA (after ambient/fill corrections).
- OCPD rating <= nameplate MOCP; if the nameplate says "HACR breaker or fuse", use that type.
- Never upsize the breaker above MOCP to stop nuisance trips - investigate the cause.

### Step 1a - Nameplate terms (Article 440)
| Term | Meaning | Used for |
|---|---|---|
| RLA (rated-load current) | Compressor current at rated conditions, set by the manufacturer | Conductors (125%), disconnect (115%) |
| BCSC (branch-circuit selection current) | Value >= RLA marked when the protector allows higher continuous current | Replaces RLA in sizing when marked (440.4(C)) |
| LRA | Locked-rotor current of the compressor | Disconnect hp equivalence (440.12), starting kVA |
| MCA | Minimum circuit ampacity, already includes 125% of largest motor | Conductor ampacity directly |
| MOCP / Max fuse or HACR breaker | Maximum overcurrent protective device | OCPD maximum and type |
| SCCR | Short-circuit current rating of the unit | Must be >= available fault current |

### Step 2 - Verifying MCA/MOCP when no nameplate exists (design stage)
- Single motor-compressor branch conductors: >= 125% of RLA or branch-circuit selection current, whichever is greater (440.32).
- Multiple motors/compressors on one circuit (440.33): MCA = 1.25 x largest RLA (or FLC) + sum of other RLAs/FLCs + other loads (125% for continuous resistive loads per equipment listing rules).
- OCPD for a single compressor (440.22(A)): <= 175% of RLA, may go up to 225% if needed to start.
- Combination equipment (440.22(B)): MOCP = largest compressor RLA x 2.25 (max) + sum of other motor loads; round down to standard size; must not exceed the nameplate value.
- Fan motors use NEC Table 430.250 FLC for sizing (hand off to motors-drives for VFD details).

### Step 3 - Electric heat (Article 424)
- Fixed electric space-heating loads are continuous: conductors and OCPD >= 125% of the heater load (424.4(B)).
- Heaters > 48 A must be subdivided into circuits not exceeding 48 A each, protected at <= 60 A (424.22(B)/(C)); duct heaters need airflow interlock and listed limit controls (424.63-424.65).
- Electric boilers with resistance elements (424.72): in an ASME-rated and stamped vessel, subdivide into loads <= 120 A, each protected at <= 150 A; not in an ASME vessel, subdivide loads > 48 A into <= 48 A, protected at <= 60 A. Electrode-type boilers follow Part VIII (424.80-424.86).
- Voltage matters: a heater rated at 240 V on a 208 V system delivers (208/240)^2 = 75% of nameplate kW - confirm the heater voltage matches the service.
- Three-phase current: I = kW x 1000 / (sqrt3 x V); single-phase: I = kW x 1000 / V.

### Step 4 - Disconnecting means (440 Part II)
- Rating: ampere rating >= 115% of the sum of rated-load currents, and hp equivalent per 440.12 for the locked-rotor current.
- Location: within sight from and readily accessible from the equipment (440.14); may be mounted on the unit but not on panels that must be removed for access, and not obscuring the nameplate.
- 2023 NEC also requires lockable disconnects to remain lockable with the lock installed (110.25).
- Service receptacle: 125 V, 15/20 A within 25 ft (7.5 m) of HVAC equipment on rooftops, attics and crawl spaces, same level, not on the load side of the equipment disconnect (210.63).
- Rooftop: working space per 110.26; outdoor EMT with compression/set-screw fittings may require a wire-type equipment grounding conductor (440.9).

### Step 5 - Feeder and service considerations
- Noncoincident loads (220.60): include the larger of heating or cooling if they cannot run simultaneously; heat pump compressor plus auxiliary heat may both run - include both.
- Motor feeder (430.24): 125% of largest motor + sum of others; for HVAC equipment use MCA-based method per equipment.
- Feeder OCPD (430.62): not greater than the largest branch OCPD + sum of other loads.
- SCCR: HVAC equipment marked SCCR (440.4(B), 440.10 for industrial/commercial multimotor equipment) must be >= available fault current at the unit; long rooftop feeders reduce fault current - calculate it.

### Step 6 - Generator and starting
- Starting kVA (across-the-line compressor) = sqrt3 x V x LRA / 1000; sequence large units with time delays after transfer.
- Soft starters or VFDs on chillers and large fans reduce step load; scroll compressors in RTUs start across-the-line.
- Generator voltage dip limit typically 15-20% for HVAC motors (verify contactor drop-out and controls).
- Step-load example: three 25-ton RTUs, each largest compressor LRA 150 A at 460 V -> 1.732 x 460 x 150 / 1,000 = 120 kVA per start. Restarting all three together = 360 kVA starting step; staggering with 30-60 s time-delay relays (or BAS restart sequence) after transfer limits each step to 120 kVA plus running load - the generator vendor's sizing tool then sets the dip.
- Compressor anti-short-cycle timers (typically 3-5 min) already stagger restarts only if they are not all reset by the same power loss - do not rely on them.

### Step 7 - Troubleshooting checklist
1. Measure voltage at the unit under load (within +/-10% of nameplate; unbalance < 2%).
2. Compare running amps vs RLA/FLA; check single-phasing and phase rotation (scroll compressors run backward on wrong rotation).
3. Inspect breaker type (HACR as required), loose lugs, heat discoloration (thermal imaging).
4. Check refrigerant-side causes of high amps (high head pressure, dirty condenser, overcharge) - coordinate with HVAC technician.
5. Hard-start kits and capacitors on single-phase units.
6. Breaker trips only on hot days: compare running current at high head pressure with the breaker's thermal curve and ambient (rooftop panels in sun); thermal-magnetic breakers carry less in high ambient.
7. Instantaneous trips at start: measure inrush with a min/max clamp; check for a failed run capacitor, locked compressor (draws LRA) or a breaker below the MOCP that the manufacturer specified.
8. Ground faults: megger the compressor windings (refrigerant-cooled motors read low when liquid floods the shell - retest after crankcase heater runs).

### Step 8 - Quick reference (screening values; use submittal data for design)
| Equipment | Typical electrical |
|---|---|
| Split system 3-5 ton | 208-230 V 1-ph, MCA 15-30 A |
| RTU 10 ton | 460 V 3-ph, MCA 20-30 A (208 V about 2x) |
| RTU 25 ton | 460 V 3-ph, MCA 50-70 A |
| Air-cooled chiller | about 1.0-1.3 kW/ton full load (screening) |
| Water-cooled centrifugal chiller | about 0.5-0.65 kW/ton full load |
| Fan coil / VAV with electric reheat | 277 V 1-ph or 480 V 3-ph by kW |

### Step 9 - Control power and interfaces
- Unit control transformers are factory-provided; field 24 VAC thermostat wiring per Class 2 (725/722).
- Smoke detector shutdown (NFPA 90A): supply-side duct detector for units > 2,000 CFM; return-side detectors at each story before connection to a common return for systems > 15,000 CFM serving more than one story - hand off to fire alarm; relay interface wiring to the unit.
- BAS interfaces (enable, status, alarm, BACnet card) - coordinate with building-automation.
- VFDs for fans and pumps: required above thresholds in ASHRAE 90.1; locate drives with disconnect and bypass per spec.

### Step 10 - Standard OCPD sizes and conductor quick reference
- Standard fuse/breaker ratings (240.6(A)): 15, 20, 25, 30, 35, 40, 45, 50, 60, 70, 80, 90, 100, 110, 125, 150, 175, 200, 225, 250, 300, 350, 400 A ...
- MOCP from the nameplate is a maximum - round down when calculating it (440.22), whereas motor SCPDs under 430.52 may round up.
- Copper THWN-2 ampacity (Table 310.16): 75 C column 12 AWG 25 A; 10 AWG 35 A; 8 AWG 50 A; 6 AWG 65 A; 4 AWG 85 A; 3 AWG 100 A; 2 AWG 115 A; 1 AWG 130 A; 1/0 150 A. 90 C column for derating: 8 AWG 55 A; 6 AWG 75 A; 4 AWG 95 A; 3 AWG 115 A. Small-conductor limits 240.4(D): 14 AWG 15 A, 12 AWG 20 A, 10 AWG 30 A, except where 240.4(G) / Article 440 permits motor-compressor circuits to exceed them.
- Ambient correction (Table 310.15(B)(1), 90 C insulation): 31-35 C 0.96; 36-40 C 0.91; 41-45 C 0.87; 46-50 C 0.82; 51-55 C 0.76.

### Step 11 - Heat pump and VRF specifics
- Heat pump air handler: the nameplate MCA already combines blower + strip heat at 125%; compressor (outdoor) circuit is separate; both may run together in defrost/auxiliary heat.
- VRF: outdoor units have their own MCA/MOCP; indoor fan coils are small single-phase loads often daisy-chained on one circuit per manufacturer limits; the communication bus is Class 2 - keep it away from power.
- Equipment SCCR is often only 5 kA; check against available fault current at the unit (440.4(B), 440.10).

## Checks & common mistakes
- Sizing conductors at 125% of MCA (MCA already includes the 125% factor).
- Breaker above MOCP or non-HACR type where nameplate requires HACR/fuses.
- Disconnect not in sight, or mounted on removable access panels.
- Electric heat circuits not at 125%, or > 48 A not subdivided.
- Missing the 25 ft service receptacle or putting it on the equipment load side.
- Rooftop conductor ampacity not corrected for ambient temperature.
- Mechanical schedule changed (different model) after electrical design - MCA/MOCP not re-verified.
- Heat pump feeder sized for compressor only, ignoring emergency/aux strip heat running simultaneously.
- SCCR of the unit (often 5 kA) below the available fault current at a rooftop close to the service transformer.
- Phase rotation not checked at start-up on scroll compressors.
- Generator sized on running kW only; RTUs restarting together after transfer stall the generator.
- Using Table 430.250 FLC for hermetic compressors instead of RLA/branch-circuit selection current.
- Ignoring a marked BCSC and sizing from the lower RLA.
- Rounding a calculated MOCP up to the next standard size (440.22 requires rounding down).
- Disconnect rated by amperes only, without checking the hp equivalence from LRA (440.12(A)(2)).
- VFD-driven fans without input reactors on generator-backed buses with harmonic limits.
- Electric boiler subdivided at 48 A when its ASME vessel permits 120 A branches (or the reverse: 120 A branches on a non-ASME vessel).
- 240 V heaters installed on 208 V service, losing a quarter of their heating capacity.
- Return-air smoke detection omitted on multi-story systems above 15,000 CFM.

## Output template
```markdown
# HVAC Electrical Coordination - <Project>
| Tag | Equip | V/ph | MCA | MOCP | Conductors (A) | OCPD | Disconnect | SCCR vs AFC | Notes |
## Calculations for units without nameplate data (440.33 / 440.22)
## Electric heat circuits (424) incl. subdivision
## Feeder/service impact (noncoincident, largest motor)
## Generator starting sequence (if applicable)
## Code checklist (440.14, 210.63, 110.26, 440.9)
## Open items for mechanical (submittal re-verification)
```

## Standards referenced
NFPA 70 (NEC) Articles 440 (440.4(B), 440.9, 440.10, 440.12, 440.14, 440.22, 440.32, 440.33), 430 (Table 430.250, 430.24, 430.62), 424 (424.4, 424.22, 424.63-65), 220.60, 210.63, 110.25, 110.26; UL 60335-2-40 / UL 1995 (HVAC equipment listing); ASHRAE 90.1 (fan/pump VFD requirements); NFPA 110 (generator).

## Worked example
RTU, 460 V 3-ph, no nameplate yet: 2 scroll compressors RLA 25 A each, supply fan 5 hp (Table 430.250 = 7.6 A), 2 condenser fans at 1.4 A.
- MCA = 1.25 x 25 + 25 + 7.6 + 2 x 1.4 = 31.25 + 35.4 = 66.7 A -> 4 AWG Cu THWN-2 at 75 C (85 A); 6 AWG (65 A) fails.
- MOCP = 2.25 x 25 + 25 + 7.6 + 2.8 = 91.7 A -> round down to 90 A HACR breaker.
- Disconnect: 1.15 x (25 + 25 + 7.6 + 2.8) = 69.5 A -> 100 A, 3-pole, NEMA 3R, within sight; receptacle within 25 ft on separate circuit.
- Plus 30 kW, 480 V duct heater: I = 30,000 / (1.732 x 480) = 36.1 A x 1.25 = 45.1 A -> 8 AWG Cu (50 A at 75 C), 50 A OCPD; under 48 A so no subdivision required.
- Rooftop raceway: keep it at least 7/8 in (23 mm) above the roof to avoid the 60 F (33 C) ambient adder (310.15(B)(2)). Design ambient 105 F (41 C) -> 90 C column factor 0.87: 4 AWG THWN-2 95 A x 0.87 = 82.7 A >= 66.7 A, and the 75 C terminal limit (85 A) also >= 66.7 A -> OK.

### Worked example 2 - Split heat pump with 10 kW strip heat, 240 V 1-ph
Air handler: blower 3.5 A, strip heater 10 kW at 240 V; no nameplate MCA available yet (design stage).
- Heater current = 10,000 / 240 = 41.7 A (<= 48 A, no subdivision). MCA = 1.25 x (41.7 + 3.5) = 56.5 A -> 6 AWG Cu at 75 C (65 A); OCPD 60 A (next standard size, heater circuit at 125%).
- If the building is 208 V: heater output = (208/240)^2 x 10 = 7.5 kW and current 7,510 / 208 = 36.1 A - reselect a 208 V-rated heater or accept the lower heating capacity in the load calculation.
- Feeder/service (220.60): compressor (outdoor MCA, e.g., 28 A) and strip heat both run in auxiliary/defrost mode -> include both, not the larger of heating vs cooling.
