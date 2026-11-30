# Motors & Drives - task templates

Method and reference data: [topics/motors-drives.md](../topics/motors-drives.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Size a motor branch circuit (NEC 430)
- ID: `motor`
- Use when: Designing a new motor circuit.
- Request: Size the branch circuit for a [HP] hp, [VOLTAGE] V, [PHASE]-phase motor, nameplate FLA [A], SF [SF], code letter [LETTER], [DISTANCE] ft, ambient [TEMP], conductors [CU/AL, INSULATION].
- Deliver: NEC table FLC, conductor size (430.22) with corrections and voltage drop, overload setting (430.32), SCPD options per Table 430.52 (breaker and fuse), disconnect (430.110), controller size, with code references.

## Size a multi-motor feeder
- ID: `size-multi-motor-feeder`
- Use when: MCC feeder or panel serving several motors.
- Request: Size a feeder per NEC 430.24 and 430.62 for motors [LIST: HP, VOLTAGE, FLC, SCPD] plus other loads [LIST].
- Deliver: feeder ampacity calculation, conductor size, feeder OCPD maximum, voltage drop at full load, and notes on VFD input currents.

## Select a VFD
- ID: `35-select-vfd`
- Use when: Specifying a drive for a pump, fan or conveyor.
- Request: Select a VFD for a [HP] hp, [VOLTAGE] V motor, FLA [A], load [VARIABLE TORQUE/CONSTANT TORQUE], speed range [RANGE], ambient [TEMP], altitude [FT], cable length to motor [FT], bypass [Y/N], network [PROTOCOL].
- Deliver: drive rating (normal/heavy duty current), derating, input reactor/DC choke, output filter (dV/dt or sine) need, enclosure, braking, and a datasheet summary.

## Calculate motor starting voltage dip
- ID: `calculate-motor-starting-volt-dip`
- Use when: Large motor on a small transformer or generator.
- Request: Calculate starting voltage dip for a [HP] hp motor, code letter [LETTER] or LRA [A], fed from a [KVA] kVA, [Z]% transformer (or generator [KW], Xd'' [PU]), cable [SIZE/LENGTH], starting method options [FVNR/SOFT START/VFD].
- Deliver: LRkVA, voltage dip for each method, comparison to limits, and recommendation.

## Compare starting methods
- ID: `compare-starting-methods`
- Use when: Choosing FVNR, soft starter or VFD.
- Request: Compare starting methods for [APPLICATION] with motor [HP/VOLTAGE], starts per hour [N], load torque profile [DESCRIPTION], power source [UTILITY/GENERATOR], energy profile [HOURS AT PART LOAD].
- Deliver: comparison table (starting current, torque, cost, efficiency, harmonics, maintenance), lifecycle cost estimate, and recommendation.

## Estimate VFD energy savings
- ID: `est-vfd-energy-savings`
- Use when: Justifying a drive retrofit.
- Request: Estimate energy savings from adding a VFD to [PUMP/FAN] with motor [HP], current control [THROTTLE VALVE/DAMPER/CYCLING], operating profile [% FLOW vs HOURS], static head fraction [IF PUMP], electricity rate [$/KWH], installed cost [$].
- Deliver: baseline vs VFD kWh table, savings, simple payback, and assumptions (efficiencies, minimum speed).

## Troubleshoot motor overload tripping
- ID: `troubleshoot-motor-overload-tripping`
- Use when: Motor trips on overload.
- Request: Troubleshoot overload trips on a [HP] hp motor: nameplate [FLA/SF], overload setting/class [VALUE], measured currents [A PER PHASE], voltages [V PER PHASE], load [DESCRIPTION], when it trips [ON START/AFTER X MIN].
- Deliver: voltage/current unbalance calculation and derating, ranked causes, field tests (IR, winding resistance, mechanical), and corrective actions.

## Calculate voltage unbalance derating
- ID: `calculate-volt-unbalance-derating`
- Use when: Utility voltage is uneven.
- Request: Calculate voltage unbalance per NEMA MG 1 for line voltages [VAB, VBC, VCA] on a [HP] hp motor.
- Deliver: % unbalance, derating factor, available hp, expected current unbalance and temperature effect, and recommended actions (utility, load balancing, protection settings).

## Write a VFD parameter set
- ID: `write-vfd-parameter-set`
- Use when: Commissioning a drive.
- Request: Write a commissioning parameter list for [DRIVE MAKE/FAMILY] driving [MOTOR NAMEPLATE] for [APPLICATION]: control mode, motor data, accel/decel, min/max speed, skip frequencies, PID/sleep mode (if pump), I/O assignments [LIST], network control [PROTOCOL], fault responses, STO.
- Deliver: parameter table (function, value, rationale) and startup checklist (autotune, rotation).

## Assess VFD harmonics vs IEEE 519
- ID: `assess-vfd-harmonics-vs-ieee`
- Use when: Several drives at one facility.
- Request: Assess harmonic impact of [NUMBER] drives [HP EACH, 6-PULSE/18-PULSE/AFE] on a [KVA] transformer, utility short-circuit [MVA OR ISC], PCC [LOCATION], max demand current [A].
- Deliver: estimated current THD/TDD, compare with IEEE 519 limits by ISC/IL ratio, mitigation options (reactors, passive filters, active filters, AFE) with cost/benefit, and measurement plan.

## Check cable length and reflected wave
- ID: `check-cable-length-reflected-wave`
- Use when: Long VFD-to-motor run.
- Request: Check reflected wave risk for a [VOLTAGE] V VFD feeding a [HP] hp motor through [LENGTH] ft of [CABLE TYPE], motor insulation [INVERTER DUTY / MG 1 PART 31 / UNKNOWN], carrier frequency [KHZ].
- Deliver: risk assessment, peak voltage expectation, mitigation (dV/dt filter, sine filter, reduced carrier, motor upgrade), cable spec and grounding recommendations, and bearing current protection.

## Specify a motor
- ID: `specify-motor`
- Use when: Purchase spec for a new motor.
- Request: Write a motor specification for [APPLICATION]: hp [HP], voltage [V], speed [RPM], enclosure [TEFC/ODP/EXPLOSION-PROOF], efficiency [PREMIUM/IE4], frame, mounting, inverter duty [Y/N], insulation class, SF, accessories (space heaters, RTDs, shaft grounding), testing.
- Deliver: spec table and notes per NEMA MG 1.

## Generate a motor list / load schedule spreadsheet
- ID: `generate-motor-list-load-schedule`
- Use when: Electrical load list for a plant.
- Request: Generate a motor load list for equipment [PASTE LIST: TAG, DESCRIPTION, HP, VOLTAGE, STARTER TYPE, DUTY].
- Deliver: spreadsheet-ready table with NEC FLC, kW running (using load factor [ASSUMED]), kVA, demand factor, starter/VFD, MCC bucket, conductor and OCPD sizes, plus totals and formulas described for each column.

## Plan motor insulation testing
- ID: `plan-motor-insulation-testing`
- Use when: Maintenance or pre-energization test.
- Request: Plan insulation tests for [MOTOR: HP, VOLTAGE, RANDOM/FORM WOUND, AGE] per IEEE 43.
- Deliver: test voltage, IR and PI acceptance criteria, temperature correction method, winding resistance balance check, safety steps, and a results record template with trending guidance.

## Design an MCC lineup
- ID: `35-design-mcc-lineup`
- Use when: Grouping starters and drives.
- Request: Design a motor control center for loads [LIST: TAG, HP, STARTER TYPE], voltage [V], available fault [KA], location [ENVIRONMENT], network [PROTOCOL].
- Deliver: bucket list (size, type), main bus rating, SCCR, spaces/spares, intelligent MCC features, arc-flash considerations, and an elevation layout summary.

## Choose overload class and settings for high inertia
- ID: `choose-overload-class-settings-high`
- Use when: Fan or centrifuge trips on start.
- Request: Select overload protection for a high-inertia load [DESCRIPTION, INERTIA OR ACCEL TIME], motor [HP/FLA/LRA], safe stall time [S].
- Deliver: acceleration time estimate, overload class (10/20/30) selection, coordination check vs. motor thermal limit, and alternative (soft start/VFD) if not achievable.

## Explain VFD vs soft starter to a client
- ID: `35-explain-vfd-vs-soft-starter`
- Use when: Client asks why drives cost more.
- Request: Explain to [CLIENT TYPE] the difference between a VFD and a soft starter for [APPLICATION], including cost [VALUES IF KNOWN], energy savings, process control, harmonics, maintenance.
- Deliver: a plain-language one-pager with a comparison table and a recommendation.

## Review a motor circuit design for code issues
- ID: `review-motor-circuit-design-code`
- Use when: Checking drawings or panel schedules.
- Request: Review these motor circuits [PASTE: HP, V, CONDUCTOR, BREAKER/FUSE, OVERLOAD, DISCONNECT, VFD] against NEC 430.
- Deliver: findings table (circuit, issue, NEC section, correction), with special attention to FLC source, Table 430.52 limits, drive manufacturer protection requirements, disconnect location and conductor sizing to VFDs.

## Create a motor and VFD commissioning checklist
- ID: `create-motor-vfd-commissioning-checklist`
- Use when: Startup of new drives.
- Request: Create a commissioning checklist for [NUMBER] motors and VFDs: pre-energization (IR test, terminations, grounding, cooling), energization, parameter entry, rotation, autotune, I/O and network checks, STO test, load test, documentation.
- Deliver: checklist table with acceptance criteria and sign-off.

## Quick motor current and torque estimate
- ID: `quick-motor-current-torque-est`
- Use when: Fast sanity check.
- Request: Quick estimate for a [HP] hp, [VOLTAGE] V, [PHASE]-phase, [RPM] rpm motor: NEC FLC, typical LRA, full-load torque (lb-ft and N.m), kW input at [EFFICIENCY] and [PF], and conductor/breaker ballpark.
- Deliver: a short table and one-line caveats.
