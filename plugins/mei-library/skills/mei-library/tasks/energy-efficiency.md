# Energy Efficiency (Electrical End Uses) - task templates

Method and reference data: [topics/energy-efficiency.md](../topics/energy-efficiency.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Level 2 energy audit
- ID: `level-2-energy-audit`
- Use when: Building an ECM list for a facility.
- Request: Perform an ASHRAE Standard 211 Level 2 audit for [FACILITY TYPE, FT2, HOURS] using bills [12-36 MONTHS kWh/kW/$], equipment inventory [LIGHTING, MOTORS, HVAC, COMPRESSORS, PLUG/PROCESS], rates [ENERGY/DEMAND].
- Deliver: end-use breakdown, ECM list with kWh, kW, $ savings, cost, payback, and life, interactive effects, and recommended implementation order.

## LED lighting retrofit calculation
- ID: `led-lighting-retrofit-calculation`
- Use when: Quantifying savings from new fixtures.
- Request: Calculate savings for an LED retrofit: existing fixtures [TYPE, INPUT W, QUANTITY PER AREA], proposed [W, QUANTITY], hours [PER AREA], controls [OCCUPANCY/DAYLIGHT %], rates [$/KWH, $/KW-MO], coincidence factor [VALUE], HVAC interaction [CLIMATE/SYSTEM].
- Deliver: savings table by area, total kWh/kW/$, cost and rebate, payback, and new LPD vs. ASHRAE 90.1 allowance.

## VFD savings on fans or pumps
- ID: `vfd-savings-on-fans-or`
- Use when: Justifying a drive on a variable load.
- Request: Estimate VFD savings for a [FAN/PUMP] with motor [HP, EFFICIENCY], current control [THROTTLE/DAMPER/INLET VANES/CYCLING], load profile [% FLOW vs HOURS BINS], static head or pressure setpoint [VALUE].
- Deliver: baseline and VFD kW per bin (using system curve, not pure cube law), annual kWh savings, drive losses, harmonics note, cost, and payback.

## Motor replacement vs. rewind
- ID: `energy-efficiency-motor-replacement-vs-rewind`
- Use when: A motor fails and you must decide quickly.
- Request: Compare rewinding motor [HP, CURRENT EFFICIENCY, AGE] vs. buying NEMA Premium [EFFICIENCY], load [%], hours [H/YR], rate [$/KWH], prices [REWIND $, NEW $].
- Deliver: annual kWh difference, incremental cost, simple payback, LCC over [YEARS], and recommendation with a rule of thumb for this hp size.

## Benchmark a building
- ID: `benchmark-building`
- Use when: Comparing energy use with peers.
- Request: Benchmark [BUILDING TYPE] of [FT2] in [CLIMATE/CITY] with annual energy [KWH, THERMS], operating hours [VALUE].
- Deliver: site and source EUI, comparison with ENERGY STAR Portfolio Manager median for the type, electricity intensity, load factor, weather regression summary if monthly data provided, and the top 5 areas to investigate.

## M&V plan per IPMVP
- ID: `m-v-plan-per-ipmvp`
- Use when: Savings must be verified for a contract or program.
- Request: Write an M&V plan for ECMs [LIST WITH EXPECTED SAVINGS] at [FACILITY] under [ESPC/UTILITY PROGRAM].
- Deliver: IPMVP option per ECM with justification, measurement boundary, baseline period and model, independent variables, metering equipment and duration, adjustments (routine/non-routine), ASHRAE Guideline 14 statistical criteria, and reporting schedule.

## Quick savings estimate
- ID: `quick-savings-est`
- Use when: A fast number is needed in a meeting.
- Request: Quick estimate: replace [N] fixtures of [W] with [W] running [H/YR] at [$/KWH]; or reduce motor [HP] by [%] load.
- Deliver: kWh and $ savings per year, a payback range for typical costs, and one line on what could make the real savings lower.

## Transformer replacement analysis
- ID: `xfmr-replacement-analysis`
- Use when: Old dry-type transformers are lightly loaded.
- Request: Evaluate replacing dry-type transformers [KVA, AGE, NO-LOAD AND LOAD LOSSES OR NAMEPLATE EFFICIENCY, LOADING PROFILE] with DOE-compliant units [LOSS DATA], rate [$/KWH].
- Deliver: annual losses existing vs new (no-load x 8,760 + load losses x load^2), savings, cost, payback, and right-sizing recommendation.

## Compressed air system electrical savings
- ID: `compressed-air-system-elec-savings`
- Use when: Compressors are a big share of the bill.
- Request: Assess a compressed air system: compressors [HP, CONTROL TYPE, HOURS], pressure [PSIG], estimated leak rate [% OR CFM], demand profile [DESCRIPTION], rate [$/KWH].
- Deliver: specific power (kW/100 cfm), savings from leak repair, pressure reduction (≈1% per 2 psi), VSD trim compressor and sequencing, with kWh, $ and payback per measure.

## Lighting controls code compliance
- ID: `lighting-controls-code-compliance`
- Use when: A renovation triggers ASHRAE 90.1 or IECC lighting rules.
- Request: Check lighting power and controls for a renovation of [SPACE TYPES, FT2 EACH] under [ASHRAE 90.1-YEAR / IECC-YEAR] with proposed fixtures [W PER SPACE] and controls [DESCRIPTION].
- Deliver: LPD calculation per space vs allowance, mandatory control checklist (occupancy, daylight, automatic shutoff, bi-level, exterior), gaps, and fixes.

## Interval data opportunity hunt
- ID: `interval-data-opportunity-hunt`
- Use when: You have 15-minute data and want low-cost savings.
- Request: Analyze interval data [FILE/SUMMARY] for [FACILITY] with known schedule [OCCUPIED HOURS].
- Deliver: baseload vs. peak analysis, after-hours waste estimate, weekend/holiday load, start-up spikes, schedule anomalies, and a list of no-cost/low-cost measures with estimated kWh and $.

## Efficiency project proposal for management
- ID: `efficiency-project-proposal-management`
- Use when: Seeking capital approval for ECMs.
- Request: Write a capital request for ECMs [LIST WITH SAVINGS, COST, REBATES, LIFE] at [FACILITY], company hurdle [IRR/PAYBACK].
- Deliver: executive summary, bundled financials (NPV, IRR, payback), non-energy benefits (maintenance, safety, comfort), risks, M&V approach, and implementation timeline.

## Utility rebate application support
- ID: `utility-rebate-application-support`
- Use when: Filing for prescriptive or custom incentives.
- Request: Prepare the technical content for a [PRESCRIPTIVE/CUSTOM] rebate application with utility [NAME] for ECMs [LIST]: baseline equipment [DATA], proposed equipment [DATA, DLC/ENERGY STAR LISTINGS], hours [VALUES].
- Deliver: savings calculation worksheet, required documentation checklist (spec sheets, invoices, pre/post photos, pre-approval), and common rejection reasons to avoid.

## ISO 50001 energy management setup
- ID: `iso-50001-energy-management-setup`
- Use when: Starting a formal energy management program.
- Request: Outline an ISO 50001 implementation for [ORGANIZATION/SITE] with energy spend [$], main uses [LIST], metering [EXISTING].
- Deliver: energy review method, significant energy uses (SEUs), EnPIs and baselines (ISO 50006), metering plan, action plan template, roles, and a 12-month roadmap.

## Power factor and distribution loss reduction
- ID: `power-factor-dist-loss-reduction`
- Use when: Reducing I²R losses inside a plant.
- Request: Estimate distribution loss reductions for a plant with feeders [LENGTH, CONDUCTOR, LOAD A, PF], transformers [DATA], proposed PF correction to [VALUE] and conductor upsizing [OPTIONS].
- Deliver: current and loss reduction per feeder, annual kWh and $, cost, payback, and a note to coordinate with the power-quality resonance check.

## Data center / IT room efficiency
- ID: `data-center-it-room-efficiency`
- Use when: Reducing PUE in a server room.
- Request: Assess efficiency of an IT space with IT load [KW], total facility load [KW], UPS [MODEL/EFFICIENCY/LOADING], cooling [TYPE/SETPOINTS], airflow management [DESCRIPTION].
- Deliver: current PUE, losses by subsystem, measures (UPS eco-mode or right-sizing, containment, setpoints per ASHRAE TC 9.9, economization), savings and payback.

## Spreadsheet for ECM savings tracking
- ID: `spreadsheet-ecm-savings-tracking`
- Use when: Building a reusable ECM calculator.
- Request: Design a spreadsheet to calculate and track ECM savings with inputs per measure [BASELINE kW, PROPOSED kW, HOURS, CF, RATES, COST, REBATE, LIFE, INTERACTIVE FACTOR].
- Deliver: tab layout, Excel formulas for kWh, kW, $, simple payback, NPV, SIR, portfolio totals, and a dashboard summary table.

## Troubleshoot savings that did not appear
- ID: `troubleshoot-savings-that-did-not`
- Use when: Post-retrofit bills did not drop as expected.
- Request: Investigate why savings from [ECMs IMPLEMENTED, DATE] are below the estimate [EXPECTED vs ACTUAL]. Data: bills before/after [DATA], weather [HDD/CDD], production/occupancy changes [DATA], control settings [DESCRIPTION].
- Deliver: weather/production-normalized comparison, likely causes (overrides, schedule changes, rebound, wrong baseline hours), field checks, and corrective actions.

## Explain efficiency results to occupants
- ID: `explain-efficiency-results-occupants`
- Use when: Communicating a retrofit to staff or tenants.
- Request: Write a short occupant communication about [ECMs: LIGHTING, CONTROLS, HVAC SCHEDULES] at [BUILDING], savings [KWH, $, CO2], and what changes occupants will notice.
- Deliver: a plain-language announcement, a FAQ (comfort, light levels, sensors, overrides), and tips for occupants to help.

## Vendor proposal review for ESPC
- ID: `vendor-proposal-review-espc`
- Use when: Evaluating an energy services company offer.
- Request: Review an ESPC proposal [PASTE: ECMs, BASELINE, SAVINGS GUARANTEE, M&V OPTIONS, TERM, FINANCING, ESCALATION]. Check baseline realism, stipulated vs measured savings, escalation rates, M&V costs, and risk allocation.
- Deliver: findings table, savings at risk, negotiation points, and a recommendation.
