# DC Battery Banks - task templates

Method and reference data: [topics/dc-battery-banks.md](../topics/dc-battery-banks.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Size a substation 125 VDC battery (IEEE 485)
- ID: `size-substation-125-vdc-battery`
- Use when: Designing switchgear DC supply.
- Request: Size a 125 VDC [VLA/VRLA] battery per IEEE 485 for duty cycle [PERIODS: AMPS, DURATIONS, RANDOM LOADS], duration [HOURS], voltage window [VMIN-VMAX], lowest electrolyte temperature [F], design margin [%], aging factor 1.25. Use cell Kt data [PASTE MANUFACTURER DATA OR USE ILLUSTRATIVE].
- Deliver: cell count and end voltage, section-by-section calculation table, corrections, selected cell size, and assumptions.

## Build a DC load profile (duty cycle)
- ID: `build-dc-load-profile-duty`
- Use when: Collecting DC loads for sizing.
- Request: Build a battery duty cycle from these loads [LIST: DEVICE, CURRENT, CONTINUOUS/MOMENTARY, WHEN IT OCCURS], duration [HOURS].
- Deliver: period table and text load profile diagram, identification of random loads placed at worst time, and the 1-minute peak, ready for IEEE 485 sizing.

## Size a battery charger
- ID: `size-battery-charger`
- Use when: Selecting rectifier/charger rating.
- Request: Size a battery charger for battery [AH, CHEMISTRY, CELLS], continuous load [A], Ah removed in duty cycle [AH], recharge time [HOURS], equalize voltage [V].
- Deliver: charger current calculation (1.1 lead-acid / 1.4 Ni-Cd factor), selected standard size, redundancy option, output voltage range check, and AC input requirements.

## Determine cell count and voltage window
- ID: `determine-cell-count-volt-window`
- Use when: Matching battery to equipment voltage limits.
- Request: Determine cell count for a [NOMINAL] VDC system with equipment limits [VMIN, VMAX], chemistry [VLA/VRLA/NI-CD/LI-ION], float/equalize per manufacturer [VALUES], cable drop allowance [V].
- Deliver: cell count options with float/equalize/end voltages and the recommended configuration.

## Size a 48 VDC telecom battery
- ID: `size-48-vdc-telecom-battery`
- Use when: Telecom or RTU site backup.
- Request: Size a 48 VDC battery for telecom load [A OR W], backup [HOURS], temperature range [F], chemistry [VRLA/LI-ION], growth [%].
- Deliver: Ah requirement with temperature, design margin and aging factors, string count and model selection approach, rectifier sizing, and enclosure/ventilation notes.

## Calculate battery room hydrogen ventilation
- ID: `calculate-battery-room-hydrogen-ventilation`
- Use when: Battery room HVAC design.
- Request: Calculate hydrogen ventilation for [NUMBER] cells of [CHEMISTRY, AH], charger max current [A], float/equalize currents [MA/AH OR MANUFACTURER DATA], room volume [FT3].
- Deliver: H2 generation rate, airflow to keep below 1% by volume (25% LFL), natural vs mechanical ventilation, alarm/interlock recommendations, and references (IEEE 1635/ASHRAE Guideline 21, IFC).

## Review a battery capacity test
- ID: `review-battery-capacity-test`
- Use when: Deciding whether to replace.
- Request: Review this capacity test [PASTE: TEST RATE, DURATION, END VOLTAGE, CELL VOLTAGES OVER TIME, TEMPERATURE, RATED CAPACITY].
- Deliver: temperature-corrected capacity %, weak cells, comparison to IEEE 450/1188 criteria (80% replacement, interval changes), and recommended actions.

## Create a battery maintenance program
- ID: `create-battery-maint-program`
- Use when: Setting up IEEE 450/1188 maintenance.
- Request: Create a maintenance program for [NUMBER] batteries [CHEMISTRY, SIZE, LOCATION, AGE].
- Deliver: monthly/quarterly/annual tasks per IEEE 450 (VLA) or IEEE 1188 (VRLA), ohmic trending plan, capacity test intervals, acceptance criteria, records template, and safety requirements (NFPA 70E Article 320, PPE, eyewash).

## Compare battery chemistries
- ID: `compare-battery-chemistries`
- Use when: Selecting VLA, VRLA, Ni-Cd or Li-ion.
- Request: Compare VLA, VRLA, Ni-Cd and Li-ion (LFP) for [APPLICATION, VOLTAGE, DURATION, ENVIRONMENT TEMPERATURE RANGE, SPACE LIMITS, MAINTENANCE CAPABILITY].
- Deliver: comparison table (life, temperature behavior, maintenance, footprint, ventilation/fire code, cost, TCO over [YEARS]) and recommendation.

## Troubleshoot a DC ground fault
- ID: `troubleshoot-dc-ground-fault`
- Use when: Ground detector alarm on ungrounded DC system.
- Request: Troubleshoot a DC ground alarm on a [125/250] VDC ungrounded system: detector readings [POS/NEG TO GROUND VOLTAGES], circuits [LIST], recent work/weather [INFO].
- Deliver: interpretation of readings (which pole is grounded, severity), safe fault-location procedure (portable locator, circuit isolation with operations approval), common causes, and risks of a second ground.

## Troubleshoot battery float voltage problems
- ID: `troubleshoot-battery-float-volt-problems`
- Use when: Cells drifting high/low.
- Request: Troubleshoot float issues: string [CHEMISTRY, CELLS, AGE], charger setting [V], cell voltages [PASTE], temperatures [VALUES], specific gravity or ohmic values [IF AVAILABLE].
- Deliver: diagnosis (charger setting, temperature compensation, weak/shorted cells, connection resistance), corrective actions, and when to equalize.

## Size DC cables and protection
- ID: `size-dc-cables-prot`
- Use when: Battery to DC panel design.
- Request: Size cables and protective devices from battery [VOLTAGE, AH, INTERNAL RESISTANCE OR SHORT-CIRCUIT CURRENT] to DC panel at [DISTANCE], 1-minute peak [A], allowable drop [%].
- Deliver: cable size for voltage drop and ampacity, available DC short-circuit current estimate, fuse/breaker DC ratings, and NEC 480 disconnect/OCPD placement.

## Write a battery and charger specification
- ID: `write-battery-charger-spec`
- Use when: Procurement documents.
- Request: Write a specification for a [VOLTAGE] VDC battery system: chemistry, capacity basis (IEEE 485 calc attached), rack/seismic, charger (rating, regulation, ripple, alarms, temperature compensation), monitoring, installation per IEEE 484/1187, testing (acceptance capacity test), documentation, warranty.
- Deliver: markdown spec with a submittal checklist.

## Plan an acceptance capacity test
- ID: `plan-acceptance-capacity-test`
- Use when: New battery installation.
- Request: Plan an acceptance capacity test for [BATTERY: CELLS, AH, CHEMISTRY] per IEEE 450/1188: test rate and duration, load bank sizing, end voltage, temperature correction, readings schedule, safety, and pass criteria.
- Deliver: step-by-step procedure and data sheet template.

## Design a battery room layout
- ID: `design-battery-room-layout`
- Use when: Space planning and code items.
- Request: Design a battery room for [BATTERY: CELLS, RACK TYPE, DIMENSIONS], chargers [NUMBER/SIZE], DC panel.
- Deliver: layout requirements (working space per NEC 110.26/480, aisle widths, seismic anchoring), ventilation, spill containment, eyewash, signage, fire code thresholds (IFC 1207/NFPA 855 if applicable), and lighting/receptacles.

## Quick battery runtime estimate
- ID: `dc-battery-quick-battery-runtime-est`
- Use when: Sanity check of an existing battery.
- Request: Quick estimate: battery [AH at rate, CHEMISTRY, AGE/STATE OF HEALTH %], load [A constant], temperature [F].
- Deliver: approximate runtime with Peukert/rate adjustment explained, temperature and aging effects, and a one-line verdict vs required [HOURS].

## Generate a battery inspection log spreadsheet
- ID: `generate-battery-inspection-log-spreadsheet`
- Use when: Field data collection.
- Request: Generate a battery inspection log for [NUMBER] cells, chemistry [TYPE]: columns for date, cell number, float voltage, specific gravity or ohmic value, temperature, connection resistance, notes; summary formulas (average, deviation from average, % change from baseline) and alarm thresholds.
- Deliver: column definitions and formula descriptions.

## Size a Ni-Cd battery (IEEE 1115)
- ID: `size-ni-cd-battery-ieee`
- Use when: Harsh environment or long life.
- Request: Size a Ni-Cd battery per IEEE 1115 for duty cycle [PERIODS], voltage window [VMIN-VMAX], temperature range [F], duration [HOURS]. Use manufacturer Kt data [PASTE OR ILLUSTRATIVE].
- Deliver: cell count, end voltage per cell, section calculation, temperature derating, aging/design margin, selected cell, and charger factor 1.4.

## Explain battery replacement need to management
- ID: `explain-battery-replacement-need-management`
- Use when: Budget request.
- Request: Explain to [MANAGEMENT] why battery [LOCATION/SYSTEM] needs replacement: test results [CAPACITY %, AGE, TRENDS], consequences of failure [PROTECTION TRIPS UNAVAILABLE, OUTAGE], cost [ESTIMATE].
- Deliver: plain-language one-pager with risk, evidence, recommended timeline, and cost.

## Assess lithium-ion for DC/UPS replacement
- ID: `assess-lithium-ion-dc-ups`
- Use when: Replacing lead-acid with Li-ion.
- Request: Assess replacing [EXISTING LEAD-ACID SYSTEM] with lithium-ion for [APPLICATION]: charger compatibility, BMS integration, voltage window, fire code (NFPA 855/IFC 1207, UL 9540A), sizing differences, cost/TCO.
- Deliver: feasibility checklist, risks, and recommendation.
