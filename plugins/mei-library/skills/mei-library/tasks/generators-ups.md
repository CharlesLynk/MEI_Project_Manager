# Generators & UPS (Standby and Emergency Power) - task templates

Method and reference data: [topics/generators-ups.md](../topics/generators-ups.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Size a standby generator
- ID: `generator`
- Use when: Selecting a generator for a building.
- Request: Size a standby generator for loads [LIST: kW, PF, MOTOR hp, NEMA CODE, START METHOD, NONLINEAR], voltage [V], altitude [FT], max ambient [F], fuel [DIESEL/NG], allowable voltage dip [%].
- Deliver: load schedule by NEC branch, running kW/kVA, step-loading sequence, largest motor SkVA check, nonlinear load %, derated generator rating, recommended kW/kVA with justification.

## Load classification by NEC 700/701/702/708
- ID: `load-classification-by-nec-700`
- Use when: Separating emergency and standby loads.
- Request: Classify loads for [OCCUPANCY TYPE, JURISDICTION] into emergency (700), legally required (701), optional (702), COPS (708) or healthcare EES (517): [LOAD LIST].
- Deliver: classification table with code basis, transfer time requirements, wiring separation and selective coordination implications, and number of ATSs needed.

## Motor starting voltage dip check
- ID: `29-motor-starting-volt-dip-check`
- Use when: A large motor must start on the generator.
- Request: Check motor starting on generator [kW/kVA, ALTERNATOR, SkVA CURVE DATA] for motor [hp, NEMA CODE, STARTER TYPE] with preloaded [kW].
- Deliver: starting kVA and PF, estimated voltage dip, compliance with [15%/20%/NFPA 20] limit, and options (soft starter, VFD, sequence change, larger alternator) with effect on dip.

## Size a UPS and battery
- ID: `size-ups-battery`
- Use when: Protecting IT or control loads.
- Request: Size a UPS for critical load [kW, kVA, GROWTH %], runtime [MINUTES] to [END VOLTAGE], redundancy [N/N+1/2N], topology preference [DOUBLE-CONVERSION/MULTI-MODE], battery [VRLA/LI-ION], room temperature [F].
- Deliver: UPS rating and module configuration, battery power requirement with aging/temperature/design margins, W/cell or kWh needed, battery selection approach, and breaker/feeder sizes.

## NFPA 110 compliance review
- ID: `nfpa-110-compliance-review`
- Use when: Auditing an existing EPSS.
- Request: Audit an emergency power supply system [GENERATOR, ATS, FUEL, ROOM, DOCUMENTATION] for NFPA 110 [EDITION] Level [1/2], Type [10/60], Class [HOURS].
- Deliver: compliance checklist (installation, fuel, room, accessories, maintenance and testing records, annunciators), deficiencies with section references, and corrective action plan.

## ATS selection and specification
- ID: `ats-selection-spec`
- Use when: Choosing transfer switches.
- Request: Specify ATSs for [APPLICATION] with load [A], voltage [V], available fault current [kA], upstream OCPD [TYPE/RATING], system grounding [SOLIDLY GROUNDED 4-WIRE, SERVICE GFP?], transition need [OPEN/DELAYED/CLOSED/SOFT-LOAD].
- Deliver: ATS ratings, 3-pole vs 4-pole decision with reasoning, WCR verification per UL 1008, bypass-isolation need, controls and exerciser features.

## Generator testing and maintenance program
- ID: `gen-testing-maint-program`
- Use when: Setting up or improving PM.
- Request: Create a testing and maintenance program for generator [kW, FUEL, AGE], ATS [N], UPS [IF ANY], per NFPA 110 Chapter 8 and manufacturer, building load available during tests [kW].
- Deliver: weekly/monthly/annual/triennial task list, load bank requirements if monthly load < 30%, record templates, and fuel quality testing schedule.

## Fuel tank sizing
- ID: `fuel-tank-sizing`
- Use when: Determining on-site fuel storage.
- Request: Size fuel storage for generator [kW, FUEL CONSUMPTION AT 25/50/75/100% FROM SPEC SHEET], required runtime [CLASS HOURS OR OWNER TARGET], expected load [%], tank type [SUB-BASE/DAY TANK + BULK].
- Deliver: required usable gallons at rated load, actual runtime at expected load, tank selection, code references (NFPA 30/37, UL 142/2085), and refueling logistics notes.

## Quick generator size estimate
- ID: `29-quick-gen-size-est`
- Use when: A ballpark size is needed for budgeting.
- Request: Quick estimate: building [TYPE, FT2], backed-up loads [DESCRIPTION OR kW], largest motor [hp, START METHOD].
- Deliver: running kW estimate, motor-start allowance, suggested generator size range, typical installed cost range, and a note on what must be verified.

## Troubleshoot generator failure to transfer
- ID: `troubleshoot-gen-failure-transfer`
- Use when: The generator ran but did not pick up load.
- Request: Troubleshoot an event where generator [MODEL] [DID NOT START/STARTED BUT DID NOT TRANSFER/TRANSFERRED THEN TRIPPED]: sequence of events [LOGS, ALARMS], ATS [MODEL, SETTINGS], loads [DESCRIPTION].
- Deliver: ranked causes (battery, controls, frequency/voltage not acceptable, ATS sensing, overload, ground fault), checks to perform, and corrective/preventive actions.

## Selective coordination for emergency systems
- ID: `29-selective-coord-emergency-systems`
- Use when: Verifying 700.32 / 701.32 compliance.
- Request: Review selective coordination for emergency system [ONE-LINE: GENERATOR BREAKER, ATS, PANELS, OCPD TYPES/RATINGS/SETTINGS], fault currents [kA at each bus, on normal and generator source].
- Deliver: method (TCC overlay, manufacturer tables for fuses/breakers), coordination results per pair, non-coordinating pairs, and fixes (settings, devices, fuses).

## Data center redundancy design
- ID: `data-center-redundancy-design`
- Use when: Defining N+1/2N power topology.
- Request: Propose a power topology for a [kW IT] data center targeting [TIER/AVAILABILITY GOAL]: utility feeds [N], generators [N+1/2N], UPS [N+1/2N, TOPOLOGY], distribution [A/B PDUs].
- Deliver: one-line description, failure mode analysis of single points of failure, maintenance concurrency, efficiency at typical loading, and capex comparison of two options.

## Generator vendor bid comparison
- ID: `gen-vendor-bid-comparison`
- Use when: Comparing genset proposals.
- Request: Compare generator bids [VENDOR A/B/C: kW STANDBY/PRIME, ALTERNATOR SIZE, SkVA AT 15% DIP, EPA TIER, ENCLOSURE dBA, FUEL TANK, CONTROLS, WARRANTY, SERVICE, PRICE, LEAD TIME].
- Deliver: normalized comparison table, compliance gaps vs. spec, lifecycle cost (fuel, maintenance), and recommendation.

## Emissions and permitting check
- ID: `emissions-permitting-check`
- Use when: Installing a new diesel or gas generator.
- Request: Determine emissions requirements for generator [kW, FUEL, EPA TIER/CERTIFICATION] used for [EMERGENCY ONLY/DEMAND RESPONSE/PEAK SHAVING] in [STATE/AIR DISTRICT].
- Deliver: applicable federal rules (40 CFR 60 IIII/JJJJ, 63 ZZZZ), hour limits for maintenance/testing and non-emergency use, local permit triggers, recordkeeping, and implications for DR participation.

## UPS battery replacement and maintenance plan
- ID: `ups-battery-replacement-maint-plan`
- Use when: Managing UPS batteries over life.
- Request: Build a battery maintenance and replacement plan for UPS [MODEL, kW] with batteries [VRLA/LI-ION, STRINGS, AGE, ROOM TEMP], monitoring [AVAILABLE DATA].
- Deliver: inspection and impedance/conductance trending per IEEE 1188 (or Li-ion BMS checks), replacement criteria, expected life at room temperature, discharge test schedule, and budget forecast.

## Residential standby generator sizing
- ID: `residential-standby-gen-sizing`
- Use when: A homeowner wants whole-home backup.
- Request: Size a home standby generator for service [A, V], loads [HVAC TONS/LRA, WELL PUMP, RANGE, DRYER, EV, OTHER], whole-home vs essential circuits, fuel [NG/LP], NEC 702 load calc approach [220/120 OR LOAD MANAGEMENT].
- Deliver: required kW with and without load management, ATS type (service-rated), gas supply check, placement clearances, and estimated cost.

## Generator + PV/BESS hybrid backup
- ID: `gen-pv-bess-hybrid-backup`
- Use when: Combining a generator with solar and batteries.
- Request: Design a hybrid backup with generator [kW], BESS [kW/kWh], PV [kWDC] for [FACILITY] loads [PROFILE] and outage target [HOURS/DAYS].
- Deliver: control strategy (who forms the grid, generator charging BESS, PV curtailment in island), fuel saved, sizing reduction potential for the generator, interconnection and transfer scheme, and code references (700/702/705/706).

## Explain backup power options to a client
- ID: `explain-backup-power-options-client`
- Use when: Client is deciding between generator, UPS and batteries.
- Request: Explain to [CLIENT TYPE] the backup power options for their [FACILITY] with critical needs [LOADS, RUNTIME, TOLERANCE FOR INTERRUPTION]. Compare generator only, UPS + generator, BESS, and hybrid.
- Deliver: plain-language comparison table (transfer time, runtime, cost, maintenance, emissions), recommendation, and next steps.

## Load bank test procedure
- ID: `load-bank-test-procedure`
- Use when: Annual or commissioning load bank testing.
- Request: Write a load bank test procedure for generator [kW, VOLTAGE] per NFPA 110 [ANNUAL / ACCEPTANCE], load bank [RESISTIVE/REACTIVE, CONNECTION POINT].
- Deliver: safety and connection steps, load steps and durations, readings to record (kW, V, A, Hz, temps, pressures), acceptance criteria, and a data sheet template.

## Generator room and installation review
- ID: `gen-room-installation-review`
- Use when: Checking a generator installation design.
- Request: Review a generator installation [INDOOR ROOM/OUTDOOR ENCLOSURE: LAYOUT, AIRFLOW, EXHAUST, FUEL, FIRE RATING, CLEARANCES, CONDUCTORS, GROUNDING].
- Deliver: checklist against NFPA 110, NFPA 37, NEC 445/700 (115% conductors, separation, fire protection of feeders where required), cooling air and exhaust sizing checks, and deficiencies with fixes.
