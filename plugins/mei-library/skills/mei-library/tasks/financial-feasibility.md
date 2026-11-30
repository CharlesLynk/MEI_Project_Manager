# Financial Feasibility of Energy Projects - task templates

Method and reference data: [topics/financial-feasibility.md](../topics/financial-feasibility.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Build a solar project pro forma
- ID: `build-solar-project-pro-forma`
- Use when: Evaluating a PV investment.
- Request: Build a 25-year pro forma for a [kWDC/kWAC] PV project with capex [$], year-1 production [kWh], degradation [%/YR], value of energy [$/kWh AND ESCALATION OR PPA PRICE], O&M [$/kW-YR], inverter replacement [YEAR, $], tax status [TAXABLE/TAX-EXEMPT], credit eligibility [ITC %, BEGIN-CONSTRUCTION DATE, PWA, ADDERS], discount rate [%].
- Deliver: annual cash flow table, NPV, IRR, simple and discounted payback, LCOE, and key assumptions.

## Calculate LCOE
- ID: `calculate-lcoe`
- Use when: Comparing technologies or setting a PPA price.
- Request: Calculate LCOE for [TECHNOLOGY] with capex [$/kW], fixed O&M [$/kW-YR], variable O&M [$/MWh], fuel [IF ANY], capacity factor [%], life [YEARS], degradation [%], discount rate [% REAL OR NOMINAL], incentives [ITC/PTC].
- Deliver: LCOE with and without incentives, the formula and CRF used, and a sensitivity table for capex, CF and discount rate.

## Check tax credit eligibility
- ID: `check-tax-credit-eligibility`
- Use when: Confirming whether the ITC/PTC applies.
- Request: Assess federal credit eligibility for [PROJECT TYPE, SIZE MWac, LOCATION, OWNER TYPE] with begin-construction evidence [DATE, PHYSICAL WORK OR SAFE HARBOR], placed-in-service target [DATE], wage/apprenticeship plan [Y/N], equipment sourcing [COUNTRY/FEOC STATUS], site [ENERGY COMMUNITY?].
- Deliver: applicable credit (48E/45Y or other), deadlines under the 2025 OBBBA, base vs bonus rate, adders, FEOC risk, monetization path (transfer/direct pay), and items to confirm with tax counsel.

## Battery storage economics
- ID: `battery-storage-economics`
- Use when: Evaluating a BESS investment.
- Request: Evaluate BESS economics for [kW/kWh] with capex [$], revenues/savings [DEMAND $/YR, ARBITRAGE, DR, CAPACITY], degradation and augmentation [SCHEDULE, $], O&M [$/YR], RTE [%], credit [ITC %], life [YEARS], discount [%].
- Deliver: cash flow table, NPV, IRR, payback, LCOS, and break-even capex.

## PPA vs purchase vs lease comparison
- ID: `ppa-vs-purchase-vs-lease`
- Use when: A client chooses a financing structure.
- Request: Compare cash purchase, loan [RATE, TERM], lease [$/MONTH, TERM], and PPA [$/kWh, ESCALATOR, TERM] for a [kWDC] system producing [kWh/YR] at a site paying [$/kWh, ESCALATION], owner tax status [TAXABLE/TAX-EXEMPT].
- Deliver: 25-year savings and NPV per option, cash required, who gets incentives, risks, and recommendation.

## Sensitivity and tornado analysis
- ID: `sensitivity-tornado-analysis`
- Use when: Testing how robust a project is.
- Request: Run sensitivity on project [BASE CASE INPUTS AND RESULTS] for capex, production (P50 vs P90), energy price, escalation, O&M, discount rate, and tax credit loss.
- Deliver: tornado table (low/high input, NPV/IRR range), break-even values, scenario results (downside/base/upside), and the top three risks.

## Quick payback estimate
- ID: `quick-payback-est`
- Use when: A client wants a fast answer.
- Request: Quick estimate: project cost [$], incentives [$ OR %], annual savings [$], escalation [%], O&M [$/YR].
- Deliver: simple payback, an approximate 20-year NPV at [DISCOUNT %], and a one-line caveat on what could change the result.

## Energy efficiency portfolio business case
- ID: `energy-efficiency-portfolio-business-case`
- Use when: Bundling ECMs for capital approval.
- Request: Build a business case for an ECM portfolio [TABLE: ECM, COST, REBATE, kWh, kW, $ SAVINGS, LIFE, O&M CHANGE] with discount rate [%], energy escalation [%], hurdle [IRR OR PAYBACK].
- Deliver: NPV, IRR, SIR per ECM and bundle, ranking by NPV/profitability index, recommended bundle within budget [$], and a cash flow chart description.

## Debt sizing and DSCR
- ID: `debt-sizing-dscr`
- Use when: Structuring project finance.
- Request: Size debt for a [PROJECT] with CFADS [P50 AND P99 BY YEAR], target DSCR [P50 x, P99 x], tenor [YEARS], interest rate [%], amortization [SCULPTED/MORTGAGE].
- Deliver: maximum debt amount, annual debt service schedule, min/average DSCR, equity required, levered IRR, and sensitivity to interest rate.

## Investor-ready financial summary
- ID: `investor-ready-financial-summary`
- Use when: Presenting to investors or a board.
- Request: Write a two-page financial summary for [PROJECT] with metrics [NPV, IRR, LCOE, PAYBACK, DSCR], assumptions [TABLE], incentives [STATUS], risks [LIST].
- Deliver: executive summary, key metrics table, assumptions with sources, risk/mitigation matrix, and decision request.

## Wind project economics
- ID: `wind-project-economics`
- Use when: Evaluating a wind farm or turbine.
- Request: Evaluate economics for a [MW] wind project with net P50 [MWh/YR], P90 [MWh/YR], capex [$/kW], O&M [$/kW-YR], PPA or merchant price [$/MWh, SHAPE, BASIS RISK], PTC vs ITC option [ELIGIBILITY AND DEADLINES], life [YEARS], discount [%].
- Deliver: PTC vs ITC comparison, NPV/IRR at P50 and P90, LCOE, and key sensitivities.

## EV charging station business model
- ID: `ev-charging-station-business-model`
- Use when: Testing if public charging pays off.
- Request: Model a charging station with [N] ports at [kW], capex [$ HARDWARE, INSTALL, UTILITY UPGRADES], grants [$], pricing [$/kWh OR $/MIN], utilization ramp [SESSIONS/DAY BY YEAR], energy and demand costs [TARIFF], network/maintenance fees [$], life [YEARS].
- Deliver: annual P&L, NPV, IRR, break-even utilization, and impact of demand charge mitigation.

## Generator / microgrid resilience value
- ID: `gen-microgrid-resilience-value`
- Use when: Justifying backup power with avoided outage costs.
- Request: Quantify the value of a [GENERATOR/MICROGRID] for [FACILITY] with outage frequency [EVENTS/YR, DURATIONS], cost of outage [$/HR, SPOILAGE, SAFETY], system cost [$], O&M [$/YR], ancillary revenues [DR $].
- Deliver: expected annual avoided loss, NPV over [YEARS], payback, and sensitivity to outage frequency.

## Review a developer's financial model
- ID: `review-developers-financial-model`
- Use when: Validating someone else's spreadsheet.
- Request: Review this financial model summary [PASTE: INPUTS, CASH FLOWS, RESULTS]. Check production vs technical reports, degradation, escalation, tax credit treatment and basis reduction, depreciation, nominal/real consistency, replacement reserves, and terminal value.
- Deliver: findings table (item, issue, impact on NPV/IRR), corrected metrics estimate, and questions for the modeler.

## Spreadsheet template for energy project finance
- ID: `spreadsheet-template-energy-project-finance`
- Use when: You need a reusable model.
- Request: Design a spreadsheet template for energy project finance with inputs [CAPEX, PRODUCTION, DEGRADATION, PRICES, O&M, INCENTIVES, TAX, DEBT, DISCOUNT RATE].
- Deliver: tab structure, input cells with units, Excel formulas (NPV, XIRR, LCOE via PV of costs/PV of energy, payback with MATCH, DSCR), scenario switches, and a test case with expected outputs.

## Explain financial metrics to a non-financial client
- ID: `explain-financial-metrics-non-financial`
- Use when: A facility owner is confused by NPV and IRR.
- Request: Explain the results of [PROJECT] (cost [$], savings [$ /YR], NPV [$], IRR [%], payback [YEARS], LCOE [$/kWh]) to a non-financial decision maker.
- Deliver: plain-language meaning of each metric, how they relate, what risks could change them, and a one-paragraph recommendation.

## Repair vs replace inverter or equipment
- ID: `repair-vs-replace-inverter-or`
- Use when: Aging energy equipment needs a decision.
- Request: Decide repair vs replace for [EQUIPMENT: INVERTER/UPS/TRANSFORMER/CHARGER] with repair cost [$], expected remaining life after repair [YEARS], replacement cost [$], efficiency/availability gain [%], O&M differences [$], downtime cost [$/DAY].
- Deliver: EAC comparison, NPV difference over [YEARS], break-even, and recommendation.

## Community solar or shared project economics
- ID: `community-solar-or-shared-project`
- Use when: Evaluating subscription-based solar.
- Request: Model a community solar project [MWac, STATE PROGRAM RULES, BILL CREDIT RATE, SUBSCRIBER DISCOUNT %, LOW-INCOME REQUIREMENTS, CUSTOMER ACQUISITION COST, CHURN], capex [$], O&M [$], credits [ITC + ADDERS].
- Deliver: revenue build-up, NPV/IRR to developer, subscriber savings per year, and key program risks.

## Compare incentive scenarios
- ID: `compare-incentive-scenarios`
- Use when: Understanding the impact of credit rules.
- Request: Compare project returns for [PROJECT] under scenarios: (a) no federal credit, (b) base 6% credit, (c) 30% with PWA, (d) 30% + energy community and/or domestic content adders, (e) credit transferred at [$0.XX per $1].
- Deliver: NPV/IRR/payback table per scenario, value of each adder, and what evidence/documentation each scenario requires.

## Escalation and discount rate selection memo
- ID: `escalation-discount-rate-selection-memo`
- Use when: Justifying financial assumptions.
- Request: Write a memo justifying financial assumptions for [PROJECT/ORGANIZATION]: discount rate options (WACC, hurdle, FEMP real rate), real vs nominal basis, energy price escalation sources (EIA AEO, utility history, rate cases), inflation, and degradation.
- Deliver: recommended values with rationale, consistency rules, and how sensitive the results are to each choice.
