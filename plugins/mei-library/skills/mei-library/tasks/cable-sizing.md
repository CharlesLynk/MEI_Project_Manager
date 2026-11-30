# Cable Sizing - task templates

Method and reference data: [topics/cable-sizing.md](../topics/cable-sizing.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Size a cable from load current
- ID: `size-cable-from-load-current`
- Use when: You need the wire size for a known load.
- Request: Size a cable for [LOAD A or KVA/HP], [VOLTAGE], [PHASE], PF [VALUE], continuous [Y/N], [CU/AL] [INSULATION], installed in [RACEWAY/TRAY/BURIED], ambient [TEMP], [N] current-carrying conductors, length [FT], terminals [60/75 C].
- Deliver: step table (required ampacity, base ampacity, correction factors, derated ampacity, terminal limit), voltage drop, EGC, conduit size, and the final callout.

## Derating calculation
- ID: `derating-calculation`
- Use when: Many conductors share a raceway or high ambient.
- Request: Calculate derated ampacity for [SIZE] [CU/AL] [INSULATION] with [N] current-carrying conductors in one raceway, ambient [TEMP F/C], rooftop exposure [Y/N, HEIGHT ABOVE ROOF], neutral harmonic load [Y/N].
- Deliver: Table 310.15(B)(1) and 310.15(C)(1) factors, which column you start from and why, final ampacity vs 110.14(C) terminal limit, and the max OCPD allowed.

## Voltage drop calculation
- ID: `volt-drop-calculation`
- Use when: Long run, check whether the wire is big enough.
- Request: Calculate voltage drop for [SIZE] [CU/AL] in [STEEL/PVC/AL CONDUIT], [VOLTAGE] [PHASE], load [A], PF [VALUE], one-way length [FT].
- Deliver: VD by K-factor method and by NEC Chapter 9 Table 9 effective-Z method, % drop, comparison to 3%/5% recommendation, and the minimum size meeting [TARGET %].

## Size parallel feeders
- ID: `size-parallel-feeders`
- Use when: High-ampacity feeder needs multiple sets.
- Request: Size parallel conductors for a [A] feeder at [V], [CU/AL], [INSULATION], each set in its own [CONDUIT TYPE], ambient [TEMP], length [FT].
- Deliver: number of sets vs conductor size options (3, 4, 5, 6 sets), ampacity per set, 310.10(G) compliance, EGC per raceway (250.122(F)), conduit sizes, voltage drop, and the most economical option.

## Short-circuit withstand of cable
- ID: `short-circuit-withstand-cable`
- Use when: Verifying a small cable on a high-fault bus.
- Request: Check short-circuit withstand of [SIZE] [CU/AL] [INSULATION TYPE] cable for fault [KA] cleared in [CYCLES/S] by [DEVICE].
- Deliver: ICEA P-32-382 calculation with T1/T2 used, maximum withstand current for the clearing time, pass/fail, and minimum size if it fails; include EGC and MV shield checks if applicable.

## Copper vs aluminum comparison
- ID: `copper-vs-aluminum-comparison`
- Use when: Evaluating aluminum to save cost.
- Request: Compare copper vs aluminum for feeder [A, V, LENGTH, RACEWAY, SETS].
- Deliver: equivalent sizes (Table 310.16 at 75 C), conduit size changes, weight, voltage drop, termination requirements (AL9CU lugs, torque, antioxidant), approximate material cost difference using [CU $/LB, AL $/LB OR "TYPICAL"], and a recommendation.

## Conduit fill calculation
- ID: `conduit-fill-calculation`
- Use when: Choosing conduit size for mixed conductors.
- Request: Calculate conduit fill for conductors [LIST: QTY, SIZE, INSULATION TYPE] in [EMT/RMC/PVC 40/PVC 80].
- Deliver: conductor areas from Chapter 9 Table 5, total area, allowed fill (Table 1), minimum trade size from Table 4, jam ratio check if 3 single conductors, and a note if derating applies due to conductor count.

## Review a cable schedule
- ID: `review-cable-schedule`
- Use when: Checking another engineer's cable schedule.
- Request: Review this cable schedule: [PASTE TABLE: TAG, FROM, TO, LOAD, OCPD, SIZE, INSULATION, RACEWAY, LENGTH]. Check ampacity with derating, terminal temperature, OCPD protection (240.4), voltage drop, EGC sizing and upsizing, parallel rules, fill.
- Deliver: findings table (cable tag, issue, correction, reference) and a corrected schedule for failing lines.

## MV cable ampacity in duct bank
- ID: `mv-cable-ampacity-in-duct`
- Use when: Sizing medium-voltage cable underground.
- Request: Determine ampacity for [KV] [SIZE] [CU/AL] [EPR/XLPE] cables in a duct bank of [ROWS x COLUMNS], [N] loaded circuits, depth [IN], soil rho [C-CM/W], earth temp [C], load factor [%].
- Deliver: NEC 311.60 table basis and adjustments, when Neher-McGrath/engineering supervision (311.60(B)) is required, hottest duct position, and recommended size with margin.

## Quick wire size lookup
- ID: `quick-wire-size-lookup`
- Use when: Fast answer for a simple circuit.
- Request: Quick answer: what copper THHN size for a [A] [CONTINUOUS/NON-CONTINUOUS] load on a [V] circuit, [LENGTH] ft, 75 C terminals, normal conditions?
- Deliver: wire size, breaker size, EGC, conduit size, VD %, in five lines with NEC references.

## Cable pulling tension check
- ID: `cable-pulling-tension-check`
- Use when: Planning a difficult pull.
- Request: Estimate pulling tension and sidewall pressure for [N] x [SIZE] [CU/AL] [CABLE TYPE], weight [LB/FT], in [CONDUIT SIZE/TYPE], route [STRAIGHT SECTIONS AND BENDS WITH RADII AND ANGLES], coefficient of friction [VALUE OR TYPICAL].
- Deliver: section-by-section tension, max allowed (0.008 lb/cmil Cu / 0.006 Al), sidewall pressure at bends vs limit, pull direction recommendation, and pull box locations if needed.

## Cable schedule spreadsheet with formulas
- ID: `cable-schedule-spreadsheet-formulas`
- Use when: Building a reusable sizing spreadsheet.
- Request: Design a cable sizing spreadsheet layout for [PROJECT TYPE].
- Deliver: column list with units (inputs and calculated), Excel formulas for design current, derated ampacity (with lookup tables for 310.16, ambient and bundling factors), voltage drop with Chapter 9 Table 9 R/X lookups, EGC lookup, and pass/fail flags, plus a sample of 3 filled rows.

## Cable submittal review
- ID: `cable-submittal-review`
- Use when: Contractor proposes a cable substitution.
- Request: Review this cable submittal/substitution: specified [CABLE TYPE, INSULATION, RATING, STANDARD], proposed [CABLE DATASHEET KEY DATA]. Application [CIRCUIT, ENVIRONMENT, RACEWAY].
- Deliver: comparison table (voltage rating, temperature rating, ampacity, listing UL 44/83/1569/1277, jacket, sunlight/wet rating, tray rating, fill impact), acceptability, and conditions of approval.

## Value-engineer feeders
- ID: `value-engineer-feeders`
- Use when: Reducing copper cost across a project.
- Request: Value-engineer these feeders [LIST WITH SIZES, LENGTHS, LOADS]: consider aluminum, splitting raceways to avoid bundling derating, 90 C derating credit, real load vs OCPD, busway alternatives, parallel set optimization.
- Deliver: per-feeder recommendation table (current, proposed, savings estimate, code check) and total savings.

## Explain derating to a junior engineer
- ID: `explain-derating-junior-engineer`
- Use when: Training a new team member.
- Request: Teach a junior engineer how NEC conductor ampacity, correction/adjustment factors and terminal temperature limits interact.
- Deliver: a short lesson with the logic flow, two worked examples (one where the 90 C column helps, one where the 75 C terminal governs), common mistakes, and 5 quiz questions with answers.

## Troubleshoot hot conductors
- ID: `troubleshoot-hot-conductors`
- Use when: Thermography found hot cables or terminations.
- Request: Troubleshoot hot conductors: circuit [SIZE, INSULATION, OCPD], load currents measured [A PER PHASE AND NEUTRAL], thermography [TEMPS, LOCATIONS], installation [RACEWAY, BUNDLING, AMBIENT].
- Deliver: ampacity check with real conditions, harmonic/neutral overload check, termination problem indicators, ranked causes, and corrective actions with urgency.

## PV conductor sizing
- ID: `pv-conductor-sizing`
- Use when: Sizing DC and AC conductors for solar.
- Request: Size PV conductors: module Isc [A], strings in parallel [N], string Voc [V], inverter output [A, V], rooftop raceway height [IN], ambient design temp [C], lengths [FT].
- Deliver: 690.8 current calculations (125% x 125%), conductor sizing with rooftop and ambient corrections, OCPD for source circuits if needed, voltage drop DC and AC, and EGC per 690.45.

## Tap conductor sizing
- ID: `tap-conductor-sizing`
- Use when: Applying 240.21 tap rules.
- Request: Size tap conductors from a [A] feeder to [EQUIPMENT/LOAD A], tap length [FT], location [INSIDE/OUTSIDE], transformer involved [Y/N, KVA].
- Deliver: applicable 240.21(B) or (C) rule, minimum tap ampacity, conductor size, termination OCPD requirement, physical protection, and pass/fail summary.

## Direct-buried cable design
- ID: `direct-buried-cable-design`
- Use when: Burying cable to a remote building or pole.
- Request: Design a direct-buried or underground circuit to [DESTINATION], [LOAD A, V, PHASE], length [FT], soil [TYPE], traffic [DRIVEWAY/LAWN].
- Deliver: wiring method and cable type (USE-2, UF, RHW-2, MV-90), burial depth per Table 300.5 (or 305 for over 1000 V), ampacity basis, voltage drop, EGC, warning tape, and sleeve/marker details.

## Code compliance summary for a cable
- ID: `code-compliance-summary-cable`
- Use when: Documenting why a size was chosen.
- Request: Write a one-page code compliance justification for circuit [TAG]: [ALL CIRCUIT DATA].
- Deliver: a documented calculation sheet with every NEC reference (210.19/215.2, 310.15, 310.16, 110.14(C), 240.4, 250.122, Chapter 9), assumptions, and a signature block placeholder for the engineer of record.
