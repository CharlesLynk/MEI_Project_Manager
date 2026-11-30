# Utility Rate Analysis - task templates

Method and reference data: [topics/utility-rate-analysis.md](../topics/utility-rate-analysis.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Reconstruct and audit a bill
- ID: `reconstruct-audit-bill`
- Use when: Verifying a utility bill line by line.
- Request: Reconstruct this bill [PASTE BILL LINES: kWh BY PERIOD, kW, kvar/PF, CHARGES] using tariff [SCHEDULE NAME + RATES OR SHEET TEXT].
- Deliver: line-by-line calculated vs billed table with differences, explanation of any mismatch (multiplier, ratchet, rider, tax), and a dispute note if errors are found.

## Compare eligible rate schedules
- ID: `compare-eligible-rate-schedules`
- Use when: Choosing the cheapest tariff.
- Request: Compare annual cost under schedules [LIST WITH RATE STRUCTURES] using 12 months of data [MONTHLY kWh BY TOU, kW, PF OR INTERVAL FILE]. Include eligibility rules and riders.
- Deliver: annual cost table per schedule, monthly breakdown for the best two, savings vs current, switching rules/risks, and recommendation.

## Explain demand charges to a client
- ID: `explain-demand-charges-client`
- Use when: A client asks why their bill is so high.
- Request: Explain to [CLIENT TYPE] how demand charges work on their tariff [DEMAND RATE, RATCHET, TOU DEMAND WINDOWS] using their data [MONTHLY PEAK kW, DEMAND $].
- Deliver: plain-language explanation, what drove their highest peaks, the value of 1 kW reduced, and three practical actions.

## Power factor penalty analysis
- ID: `power-factor-penalty-analysis`
- Use when: The bill shows a PF adjustment.
- Request: Quantify the PF penalty on tariff [PF CLAUSE TEXT/TARGET] with monthly kW, kWh, kvarh [DATA].
- Deliver: monthly penalty $, annual total, kvar needed to reach [TARGET PF], capacitor bank size options (fixed/automatic), estimated cost and payback, and a reminder to run a harmonic resonance check.

## Interval data load profile analysis
- ID: `interval-data-load-profile-analysis`
- Use when: You have 15-min data and want insights.
- Request: Analyze interval data [FILE/SUMMARY, INTERVAL LENGTH, PERIOD].
- Deliver: monthly peaks with timestamps, load duration curve summary, heat map description (hour x weekday), baseload, load factor, top 20 peak intervals and their likely causes, and kWh above thresholds [kW LIST] for storage/DR sizing.

## Solar savings under net billing
- ID: `solar-savings-under-net-billing`
- Use when: Estimating bill savings for PV under export credits.
- Request: Estimate bill savings for PV [kWDC, HOURLY PRODUCTION PROFILE] at site with load [HOURLY/INTERVAL DATA] on tariff [TOU RATES, FIXED CHARGES, EXPORT CREDIT VALUES/NEM RULES, TRUE-UP].
- Deliver: self-consumed vs exported kWh, value of each, demand impact, monthly bill before/after, annual savings, and comparison to a simple blended-rate estimate.

## Coincident peak / capacity tag management
- ID: `coincident-peak-capacity-tag-management`
- Use when: Reducing capacity costs in deregulated markets.
- Request: Evaluate capacity/transmission tag reduction in [PJM 5CP/ERCOT 4CP/ISO-NE/NYISO] for a site with load [kW PROFILE], curtailable loads [kW, DURATION], backup/BESS [IF ANY], current tag [kW] and price [$/kW-YR].
- Deliver: how the tag is set, savings per kW reduced, curtailment strategy and alert sources, expected number of events, and risks.

## Quick blended rate and load factor
- ID: `quick-blended-rate-load-factor`
- Use when: Fast sanity check of a bill.
- Request: Quick calculation: monthly bill [$], kWh [VALUE], peak kW [VALUE], days [N], demand charges [$].
- Deliver: blended $/kWh, load factor, demand share of the bill, and a one-line interpretation of whether the bill is demand- or energy-driven.

## Budget forecast for next year
- ID: `budget-forecast-next-year`
- Use when: Planning the electricity budget.
- Request: Forecast next year's electricity cost for [FACILITY] using 12-24 months of history [DATA], known changes [NEW LOADS, PRODUCTION, EFFICIENCY], approved/pending rate changes [%/RATE CASE], supply contract [TERMS].
- Deliver: monthly forecast table by component, total budget with low/base/high, and key drivers.

## Supply contract comparison (deregulated)
- ID: `supply-contract-comparison-deregulated`
- Use when: Evaluating retail electricity offers.
- Request: Compare retail supply offers [SUPPLIER A/B/C: FIXED/INDEX, $/kWh, PASS-THROUGHS, CAPACITY/TRANSMISSION TREATMENT, SWING LIMITS, TERM, GREEN CONTENT] for load [kWh/YR, LOAD SHAPE, TAGS].
- Deliver: normalized all-in cost per offer, risk exposure (pass-throughs, bandwidth), contract red flags, and recommendation.

## EV charging rate selection
- ID: `ev-charging-rate-selection`
- Use when: Adding chargers and choosing a tariff.
- Request: Compare tariffs for EV charging load [kW, kWh/MONTH, HOURLY PROFILE] at [SITE]: options [EXISTING METER/SEPARATE EV RATE/DEMAND HOLIDAY].
- Deliver: monthly cost per option at 3 utilization levels, effective $/kWh, metering/installation implications, and recommendation.

## Storage savings using tariff and interval data
- ID: `storage-savings-using-tariff-interval`
- Use when: Validating a vendor's battery savings claim.
- Request: Validate a BESS savings claim [VENDOR CLAIM $/YR, BATTERY kW/kWh] against tariff [DETAILS] and interval data [DATA].
- Deliver: realistic monthly demand reduction (with forecast-miss derate), energy shifting value, charging losses, ratchet effects, annual savings range, and comparison with the vendor's claim.

## Billing error recovery letter
- ID: `billing-error-recovery-letter`
- Use when: Requesting a refund from the utility.
- Request: Draft a letter to [UTILITY] disputing charges on account [NUMBER] for periods [DATES] with the error [DESCRIPTION: WRONG RATE, MULTIPLIER, TAX, ESTIMATED READ] and calculated overcharge [$].
- Deliver: professional letter with the tariff references, calculation summary table, requested correction/refund, and supporting documents list.

## Tariff change impact (rate case)
- ID: `tariff-change-impact-rate-case`
- Use when: A utility proposes new rates.
- Request: Assess the impact of a proposed rate change [CURRENT vs PROPOSED STRUCTURE/PRICES, EFFECTIVE DATE] on [CUSTOMER] with usage [12-MONTH DATA].
- Deliver: annual cost before/after by component, % change, which operating changes reduce the impact, and comments to submit if intervening.

## Primary service vs secondary service evaluation
- ID: `primary-service-vs-secondary-service`
- Use when: Considering taking service at higher voltage.
- Request: Evaluate moving from secondary to primary service: load [kW, kWh], secondary vs primary rates [SCHEDULES], customer-owned transformer cost [$], losses [%], O&M and risk.
- Deliver: annual rate savings, transformer losses and O&M, capex, payback, and technical requirements (switchgear, protection, metering).

## Build a bill calculator spreadsheet
- ID: `build-bill-calculator-spreadsheet`
- Use when: You want a reusable tariff model.
- Request: Design a spreadsheet that calculates monthly bills from 15-min interval data for tariff [STRUCTURE: TOU ENERGY, DEMAND, RATCHET, PF ADJ, RIDERS].
- Deliver: tab layout, Excel formulas (TOU tagging, monthly max demand, PF-adjusted demand, ratchet, totals), validation against an actual bill, and a scenario tab for load changes.

## Load shifting value
- ID: `load-shifting-value`
- Use when: Evaluating moving production or HVAC to off-peak.
- Request: Estimate savings from shifting [kW FOR HOURS] of [LOAD TYPE] from [PEAK WINDOW] to [OFF-PEAK WINDOW] on tariff [TOU RATES, DEMAND WINDOWS], considering [LABOR/PRODUCTION CONSTRAINTS].
- Deliver: energy and demand savings per month, annual value, operational risks, and a recommended schedule.

## Demand response program evaluation
- ID: `demand-response-program-evaluation`
- Use when: Deciding whether to enroll in DR.
- Request: Evaluate DR program [NAME: PAYMENT $/kW-YR AND $/kWh, EVENT NUMBER/DURATION, NOTICE, PENALTIES] for a site with curtailable loads [LIST, kW, ACCEPTABLE DURATION], backup generation [IF ANY, EMISSIONS RULES].
- Deliver: committed kW recommendation, expected revenue, penalty risk, operational plan per event, and baseline methodology implications.

## Multi-site portfolio rate review
- ID: `multi-site-portfolio-rate-review`
- Use when: Managing many accounts.
- Request: Review a portfolio of [N] accounts [TABLE: SITE, UTILITY, RATE, ANNUAL kWh, PEAK kW, $, PF].
- Deliver: ranked opportunities (rate switches, PF penalties, high demand share, low load factor), estimated savings per site, data gaps, and a prioritized action plan.

## Explain TOU changes to residents or tenants
- ID: `explain-tou-changes-residents-or`
- Use when: Customers move to time-of-use pricing.
- Request: Explain the new TOU rate [WINDOWS AND PRICES] to [RESIDENTS/TENANTS] with typical usage [kWh/MONTH, APPLIANCES, EV].
- Deliver: plain-language explanation, bill impact example, top behaviors that save money (EV timers, laundry, pre-cooling), and a one-page handout outline.
