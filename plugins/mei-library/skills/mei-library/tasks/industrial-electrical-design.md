# Industrial Electrical Design - task templates

Method and reference data: [topics/industrial-electrical-design.md](../topics/industrial-electrical-design.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Size a motor branch circuit
- ID: `size-motor-branch-circuit`
- Use when: New motor needs conductor, OL and SCPD.
- Request: Size a motor branch circuit for [HP] [VOLTAGE] [PHASE], nameplate FLA [A], SF [1.0/1.15], design/code letter [LETTER], starter [ATL/SOFT/VFD], SCPD type [INVERSE TIME CB/MCP/DUAL-ELEMENT FUSE], length [FT].
- Deliver: NEC 430 step-by-step (table FLC, conductor 430.22, overload 430.32, SCPD Table 430.52, disconnect 430.102/430.109, EGC 250.122), voltage drop, and the final callout.

## Design an MCC lineup
- ID: `design-mcc-lineup`
- Use when: Grouping motors into an MCC.
- Request: Design an MCC for these loads: [MOTOR LIST WITH HP, STARTER TYPE, LOCATION], bus voltage [V], available fault [KA].
- Deliver: bucket schedule (tag, size, starter/VFD, SCPD, OL, wire), horizontal and vertical bus ratings, bracing, NEMA class/type, spare buckets, feeder sizing per 430.24/430.62, and arc-resistant/smart MCC recommendations.

## Power factor correction study
- ID: `power-factor-correction-study`
- Use when: Utility charges a PF penalty.
- Request: Design power factor correction: demand [KW], present PF [VALUE], target PF [VALUE], utility penalty structure [DESCRIPTION], VFD share of load [%], transformer [KVA, %Z].
- Deliver: required kvar, bank type (fixed/automatic/detuned), resonance check h = sqrt(kVA_sc/kvar), location recommendation, NEC 460 conductor and protection sizing, and simple payback.

## IEEE 519 harmonic compliance check
- ID: `ieee-519-harmonic-compliance-check`
- Use when: Utility or owner asks for harmonic compliance.
- Request: Evaluate IEEE 519-2022 compliance at PCC [LOCATION, KV], short-circuit current [KA], max demand load current IL [A], nonlinear loads [VFD HP, TYPE, FILTERING]. Measured/estimated harmonics [DATA IF ANY].
- Deliver: Isc/IL ratio, applicable TDD and voltage THD limits, estimated compliance, mitigation options ranked (reactors, 18-pulse, AFE, active filter) with pros/cons.

## Select a VFD
- ID: `select-vfd`
- Use when: Specifying a drive for a pump, fan or conveyor.
- Request: Select a VFD for [APPLICATION] motor [HP, V, FLA], load type [VARIABLE/CONSTANT TORQUE], overload need [%/S], ambient [TEMP], altitude [FT], motor lead length [FT], harmonic requirement [IEEE 519 Y/N].
- Deliver: drive rating (normal/heavy duty), input protection and conductors (430.122), reactor/filter needs, dv/dt or sine filter, cable type, bypass, enclosure, and a datasheet summary.

## Hazardous area equipment review
- ID: `hazardous-area-equipment-review`
- Use when: Checking equipment in a classified area.
- Request: Review equipment for a classified area: classification [CLASS/DIV or ZONE, GROUP], material [GAS/DUST, AUTOIGNITION TEMP], equipment list [MARKINGS, T-CODES, PROTECTION METHODS], wiring method [DESCRIPTION].
- Deliver: compliance table (item, marking required, marking provided, NEC 500-506 reference, OK/not OK), seal requirements, and corrections.

## Control panel SCCR calculation
- ID: `control-panel-sccr-calculation`
- Use when: Determining a UL 508A panel SCCR.
- Request: Determine the SCCR of an industrial control panel per UL 508A Supplement SB: components [LIST WITH SCCR/INTERRUPTING RATINGS, CURRENT-LIMITING DEVICES], available fault at installation [KA].
- Deliver: power circuit component table, weakest-link SCCR, effect of current-limiting fuses/breakers, compliance with NEC 409.22, and options to raise SCCR.

## Motor starting voltage dip check
- ID: `industrial-elec-motor-starting-volt-dip-check`
- Use when: Largest motor may dim lights or drop contactors.
- Request: Check motor starting for [HP] motor, LRA [A or code letter], starter [TYPE], bus [V], transformer [KVA, %Z], utility fault [MVA], other running load [KVA].
- Deliver: voltage dip estimate at bus and motor terminals, comparison vs limits (15% motor, 10% sensitive bus, contactor dropout ~70%), and starting method recommendation.

## Plant electrical load list
- ID: `plant-elec-load-list`
- Use when: Building a load list for a new production line.
- Request: Build a plant electrical load list from these equipment items: [LIST: TAG, DESCRIPTION, HP/KW, V, DUTY].
- Deliver: CSV-ready table with Tag, Description, Rated kW, Load factor, Efficiency, PF, Running kW, kvar, kVA, Duty (C/I/S), Demand kVA, Feeding MCC, plus totals and recommended transformer size.

## Troubleshoot motor overheating/tripping
- ID: `troubleshoot-motor-overheating-tripping`
- Use when: A motor trips on overload or runs hot.
- Request: Troubleshoot motor [HP, V, FLA, SF], driven load [EQUIPMENT], symptom [OL TRIPS/HOT/BEARING FAILURES], measured currents [A PER PHASE], voltages [V PER PHASE], VFD [Y/N], ambient [TEMP].
- Deliver: voltage unbalance and derating per NEMA MG 1, current unbalance, likely causes ranked, field tests (insulation resistance, PI, vibration, thermography), and fixes.

## Industrial transformer and substation sizing
- ID: `industrial-xfmr-substation-sizing`
- Use when: Sizing a plant unit substation from a load list.
- Request: Size the plant transformer for load list [SUMMARY OR TABLE], diversity [FACTOR], growth [%], largest motor [HP], harmonic load [%].
- Deliver: demand kVA, transformer kVA and %Z recommendation, secondary fault current, motor start check, and secondary switchgear main rating.

## Review an industrial electrical design package
- ID: `review-industrial-elec-design-package`
- Use when: EPC design review for a process plant.
- Request: Review this industrial electrical package: [ONE-LINE, MOTOR SCHEDULE, MCC SCHEDULE, CABLE SCHEDULE EXCERPTS]. Check NEC 430 sizing, SCCR vs available fault, VFD input protection, hazardous area compliance, grounding, cable tray fill, voltage drop.
- Deliver: comment sheet table (drawing, item, comment, severity, required action).

## Explain VFD vs soft starter to operations
- ID: `explain-vfd-vs-soft-starter`
- Use when: Plant team must choose a starting method.
- Request: Explain to plant operations and maintenance the trade-offs between across-the-line, soft starter and VFD for [APPLICATION, HP].
- Deliver: plain-language comparison (energy, mechanical stress, harmonics, cost, maintenance, failure modes, bypass), a recommendation, and a 5-bullet summary for management.

## Value-engineer motor and drive scope
- ID: `value-engineer-motor-drive-scope`
- Use when: Reducing cost of a motor-heavy project.
- Request: Value-engineer the motor/drive scope: [MOTOR AND DRIVE LIST WITH COSTS IF AVAILABLE]. Consider replacing VFDs with soft starters where speed control is not needed, grouping drives, 18-pulse vs active filter, MCC vs distributed starters, cable sizing, aluminum feeders.
- Deliver: options table (change, saving, energy impact, risk) and the recommended package.

## VFD submittal review
- ID: `vfd-submittal-review`
- Use when: Vendor drive submittal needs approval.
- Request: Review this VFD submittal: [PASTE DATA: MODEL, RATINGS, DUTY, INPUT CURRENT, HARMONIC MITIGATION, SCCR, ENCLOSURE, OPTIONS] against specification [REQUIREMENTS] and application [MOTOR, LOAD, ENVIRONMENT].
- Deliver: compliance table, deviations, missing documentation (harmonic analysis, heat loss, dimension drawings), and approval recommendation.

## Industrial machinery (NFPA 79) compliance
- ID: `industrial-machinery-nfpa-79-compliance`
- Use when: Checking a machine's electrical before installation.
- Request: Check this machine's electrical for NFPA 79 / NEC 670: nameplate data [FLA, LARGEST MOTOR, SCCR, VOLTAGE], disconnect [TYPE], control voltage [V], emergency stop [DESCRIPTION], available fault at the point of connection [KA].
- Deliver: checklist (nameplate, supply conductors, disconnect, SCCR vs available fault, E-stop category, control transformer protection, grounding) with pass/fail.

## Cable tray design
- ID: `cable-tray-design`
- Use when: Routing power and control cables in tray.
- Request: Design cable tray for [AREA] with cables [LIST: TYPE, SIZE, OD, VOLTAGE, FUNCTION].
- Deliver: tray type and width per NEC 392 fill rules, segregation of power/control/instrumentation, ampacity rules for cables in tray (392.80), support spacing, grounding/bonding of tray, and a tray schedule.

## Quick plant demand estimate
- ID: `quick-plant-demand-est`
- Use when: Early estimate for a new facility.
- Request: Quick estimate of electrical demand for a [INDUSTRY TYPE] plant producing [CAPACITY], area [FT2], major processes [LIST], HVAC [TYPE].
- Deliver: estimated connected and demand kW/kVA with typical load factors, transformer sizes, utility service voltage recommendation, and key assumptions to validate.

## Area classification drawing brief
- ID: `area-classification-drawing-brief`
- Use when: Starting a hazardous area classification.
- Request: Prepare a brief for an area classification of [FACILITY/AREA] handling [MATERIALS WITH FLASH POINT, AUTOIGNITION, VAPOR DENSITY], release sources [LIST], ventilation [NATURAL/MECHANICAL, ACH].
- Deliver: method (NFPA 497/499 or API RP 500/505), preliminary classification per source with extents, data still needed, and drawing notes.

## Motor protection settings sheet
- ID: `industrial-elec-motor-prot-settings-sheet`
- Use when: Setting a multifunction motor relay.
- Request: Create a setting sheet for a motor protection relay on [HP, V, FLA, SF, LRA, START TIME, HOT/COLD STALL TIME], CT ratio [RATIO], ground CT [Y/N].
- Deliver: settings for 49 thermal, 50/51, 50G, 46 unbalance, 37 undercurrent, 66 starts per hour, 27/59, with reasoning per IEEE 3004.8 and a TCC sanity check description.
