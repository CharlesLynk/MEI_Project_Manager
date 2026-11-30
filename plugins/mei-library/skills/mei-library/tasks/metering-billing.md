# Metering & Billing - task templates

Method and reference data: [topics/metering-billing.md](../topics/metering-billing.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Audit an electric bill
- ID: `audit-electric-bill`
- Use when: Suspect the bill is wrong.
- Request: Audit this electric bill [PASTE BILL LINES: kWh, kW, PF, CHARGES] against tariff [PASTE RATE SCHEDULE], meter multiplier [VALUE], CT/VT ratios on site [VALUES].
- Deliver: recomputed bill line by line, discrepancies with $ impact, likely causes (multiplier, ratchet, estimated read), and a dispute letter outline.

## 12-month bill analysis
- ID: `12-month-bill-analysis`
- Use when: Understanding cost drivers.
- Request: Analyze 12 months of bills [PASTE: MONTH, kWh, ON-PEAK kW, BILLED kW, PF, TOTAL $] under tariff [RATE].
- Deliver: table with load factor, $/kWh, demand share %, PF penalties, ratchet effects, seasonal patterns, and top 3 savings opportunities with estimated $/yr.

## Rate comparison
- ID: `rate-comparison`
- Use when: Utility offers alternative tariffs.
- Request: Compare tariffs [RATE A DETAILS] vs. [RATE B DETAILS] (and [RATE C]) using 12 months of interval or billing data [DATA].
- Deliver: annual cost under each rate, monthly comparison table, sensitivity to load changes (e.g., +10% peak), eligibility constraints, and recommendation.

## Select meter form and CTs
- ID: `select-meter-form-cts`
- Use when: New transformer-rated service.
- Request: Select a revenue meter and instrument transformers for service [VOLTAGE, CONFIG, AMPS, LOAD RANGE]: meter form by Blondel, accuracy class (ANSI C12.20), CT ratio, accuracy class and burden (IEEE C57.13), rating factor, VTs if needed, test switch, secondary wiring length [FT].
- Deliver: specification table, burden calculation, multiplier, and wiring notes.

## CT burden check
- ID: `ct-burden-check`
- Use when: Long secondary run to the meter.
- Request: Check CT burden: CT [RATIO, CLASS, BURDEN RATING], secondary run [FT one way], wire [AWG], meter burden [VA/OHMS], test switch and other devices [VALUES].
- Deliver: total burden in ohms/VA, compliance with rating, accuracy implications, and fixes (larger wire, closer meter, higher-rated CT).

## Interpret meter test results
- ID: `interpret-meter-test-results`
- Use when: Utility test after a complaint.
- Request: Interpret meter test results [FULL LOAD %, LIGHT LOAD %, PF LOAD %] for meter [FORM/CLASS], state rule [TOLERANCE AND WEIGHTING IF KNOWN].
- Deliver: % registration, weighted average (e.g., (LL+4FL)/5 if applicable), pass/fail, and estimated billing adjustment for [PERIOD/USAGE] if failed.

## Transformer-rated site verification
- ID: `xfmr-rated-site-verification`
- Use when: Checking metering installation.
- Request: Create a site verification procedure for transformer-rated metering [FORM, CT/VT RATIOS]: phasor/vector check, CT polarity and ratio, burden, VT fuses, test switch, seals, meter programming (multiplier, demand interval).
- Deliver: step list, expected phasor angles for [PF], and a field data sheet.

## Demand charge reduction plan
- ID: `demand-charge-reduction-plan`
- Use when: High demand charges.
- Request: Develop a demand reduction plan from interval data [15-MIN KW DATA OR SUMMARY], tariff demand rules [BLOCK/ROLLING, RATCHET %], controllable loads [LIST WITH KW].
- Deliver: peak events analysis, load-shed/shift strategies, setpoint for demand limiting, annual savings with ratchet effect, and implementation steps.

## Power factor correction savings
- ID: `power-factor-correction-savings`
- Use when: PF penalty on the bill.
- Request: Calculate PF correction for load [KW, CURRENT PF, TARGET PF], tariff PF clause [CLAUSE], harmonic sources [VFD %].
- Deliver: kvar required (P(tan θ1 - tan θ2)), bank type (fixed/automatic, detuned), estimated cost, annual savings, payback, and resonance check inputs.

## Sub-metering plan
- ID: `sub-metering-plan`
- Use when: Allocating costs to tenants or departments.
- Request: Design a sub-metering plan for [BUILDING/CAMPUS] with tenants/departments [LIST], panel/feeder arrangement [DESCRIPTION], data system [BMS/EPMS].
- Deliver: meter locations, meter class (C12.20 0.5/0.2), CTs, communications, data intervals, and an allocation method (energy, coincident demand, common areas) with an example.

## Tenant bill allocation
- ID: `tenant-bill-allocation`
- Use when: Monthly tenant invoices.
- Request: Allocate the building bill [TOTAL kWh, kW, $ BY COMPONENT] to tenants using sub-meter data [TENANT kWh, kW AT BUILDING PEAK] and common area rule [FT2 SHARES].
- Deliver: allocation table per tenant (energy $, demand $, common $, total), method statement, and reconciliation to the utility bill.

## Interval data analysis
- ID: `interval-data-analysis`
- Use when: Finding waste in load profiles.
- Request: Analyze interval data [PASTE OR SUMMARIZE 15-MIN DATA FOR PERIOD].
- Deliver: base load, weekday/weekend profiles, peak timing and duration, load-duration curve description, after-hours waste estimate, anomalies, and recommended actions with kWh/kW savings.

## Billing multiplier error
- ID: `billing-multiplier-error`
- Use when: CTs changed and multiplier was not updated.
- Request: Estimate a billing correction: old multiplier [VALUE], correct multiplier [VALUE], period [DATES], billed kWh/kW [DATA], tariff [RATE].
- Deliver: corrected consumption and charges, refund/back-bill amount, applicable back-billing limits to check [STATE RULE], and a letter to the customer or utility.

## Meter accuracy specification
- ID: `meter-accuracy-spec`
- Use when: Writing specs for EPMS meters.
- Request: Write a specification for power/revenue meters for [APPLICATION: EPMS, tenant billing, PV production]: ANSI C12.20 class, measurements (kWh, kvarh, demand, PQ/THD), sampling, communications, data logging, CT/VT requirements, testing/certification.
- Deliver: CSI-style spec section text.

## TOU load shifting analysis
- ID: `tou-load-shifting-analysis`
- Use when: Moving loads to off-peak.
- Request: Evaluate load shifting under TOU tariff [PERIODS AND PRICES] for loads [LIST: KW, HOURS, FLEXIBILITY], with or without storage [KWH, EFFICIENCY].
- Deliver: shifted kWh, savings by period, demand effects, storage sizing if relevant, and payback.

## Solar/net metering billing check
- ID: `solar-net-metering-billing-check`
- Use when: PV customer bill confusion.
- Request: Check a net-metered bill: PV system [KW], delivered kWh [VALUE], received kWh [VALUE], tariff [NET METERING/NET BILLING RULES], TOU periods [IF ANY].
- Deliver: expected bill calculation, explanation of credits, discrepancies, and a plain-language summary for the customer.

## Explain demand charges to a client
- ID: `metering-billing-explain-demand-charges-client`
- Use when: Customer doesn't understand the bill.
- Request: Write a plain-language explanation of the demand charge and ratchet on [CUSTOMER]'s bill [KEY VALUES], with one simple example of how a single peak affects the next 11 months.
- Deliver: email under 250 words plus a small table showing actual vs. ratchet demand.

## Meter test program
- ID: `meter-test-program`
- Use when: Utility or campus meter population.
- Request: Design an in-service meter test program for [NUMBER] meters by type [LIST] following ANSI C12.1 (periodic, variable-interval or statistical sampling) and state rules [IF KNOWN].
- Deliver: test plan per meter group, sample sizes logic, acceptance criteria, records, and annual workload estimate.

## EV charging billing impact
- ID: `ev-charging-billing-impact`
- Use when: Adding chargers to an existing account.
- Request: Estimate the bill impact of adding [NUMBER] chargers [KW EACH] with usage profile [SESSIONS/DAY, TIMES], under tariff [RATE], with/without load management cap [KW].
- Deliver: monthly added kWh, demand increase, cost, $/kWh delivered to vehicles, and recommendations (managed charging, separate meter/EV rate).

## Quick load factor
- ID: `quick-load-factor`
- Use when: Fast KPI from one bill.
- Request: Quick calc: kWh [VALUE], peak kW [VALUE], billing days [DAYS].
- Deliver: load factor, average kW, and a one-line interpretation of demand vs. energy cost exposure.
