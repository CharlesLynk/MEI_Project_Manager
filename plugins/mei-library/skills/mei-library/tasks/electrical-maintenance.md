# Electrical Maintenance - task templates

Method and reference data: [topics/electrical-maintenance.md](../topics/electrical-maintenance.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Build an NFPA 70B EMP
- ID: `build-nfpa-70b-emp`
- Use when: Starting or formalizing a facility's Electrical Maintenance Program.
- Request: Create an NFPA 70B-2023 Electrical Maintenance Program for [FACILITY TYPE] with service [VOLTAGE/AMPS], equipment inventory [PASTE LIST: TYPE, RATING, AGE, LOCATION], current SLD date [DATE], arc-flash study date [DATE], in-house staff [QUALIFIED PERSONS] and contractor [NETA FIRM].
- Deliver: EMP document outline with coordinator role, scope, inventory summary, procedures index, records/CMMS requirements, EMP audit frequency, and a gap list versus NFPA 70B-2023 mandatory elements.

## Condition-assess an equipment list
- ID: `condition-assess-equipment-list`
- Use when: Rating assets Condition 1/2/3 to set intervals.
- Request: Assess equipment condition per NFPA 70B-2023 Section 9.3 for these assets [PASTE: ASSET ID, TYPE, AGE, LAST MAINTENANCE DATE, ENVIRONMENT, ALARMS/FINDINGS, CRITICALITY]. Apply physical condition, criticality and operating environment criteria with the worst governing.
- Deliver: table (asset, physical, criticality, environment, governing condition, justification) and the resulting maintenance interval per Table 9.2.2 or manufacturer.

## Write a 5-year maintenance schedule
- ID: `write-5-year-maint-schedule`
- Use when: Turning condition ratings into a calendar.
- Request: Produce a 5-year electrical maintenance schedule for [ASSET LIST WITH CONDITION RATINGS], available outage windows [WINDOWS], redundancy [N/N+1/2N] and annual budget [USD]. Group work into outage zones from the SLD.
- Deliver: year-by-year table (asset, task: visual/IR/full test, month, outage zone, estimated hours, cost), annual IR scan line, and a leveled budget chart description.

## Write a NETA MTS test scope
- ID: `write-neta-mts-test-scope`
- Use when: Preparing an RFQ for a NETA testing firm.
- Request: Write a test scope of work for a NETA-accredited firm covering [EQUIPMENT LIST WITH RATINGS] per ANSI/NETA MTS-2023 Section 7.x. Include visual/mechanical, electrical tests, acceptance criteria references (Table 100.x), primary injection requirements, report format, as-found/as-left settings, deficiency classification and outage constraints [CONSTRAINTS].
- Deliver: RFQ-ready scope document with a bid form table (item, qty, unit price).

## Interpret insulation resistance results
- ID: `interpret-insulation-resistance-results`
- Use when: Reviewing megger readings from a test report.
- Request: Interpret these insulation resistance results [PASTE: ASSET, VOLTAGE CLASS, TEST VOLTAGE, 1-MIN READINGS PER PHASE, 10-MIN IF AVAILABLE, TEMPERATURE]. Correct to 20 °C per NETA Table 100.14, compare with NETA Table 100.1 minimums, compute PI/DAR where possible, and trend against prior values [PRIOR DATA].
- Deliver: results table (corrected value, criterion, PI, pass/fail, trend), probable causes for failures, and recommended actions with priority.

## Analyze breaker test data
- ID: `analyze-breaker-test-data`
- Use when: Checking contact resistance and trip-unit results.
- Request: Analyze circuit breaker test data for [BREAKER MAKE/MODEL/FRAME/TRIP UNIT]: contact resistance per pole [VALUES], insulation resistance [VALUES], primary injection results [TEST CURRENTS AND TRIP TIMES], settings as-found [SETTINGS] vs. coordination study [STUDY SETTINGS]. Apply the NETA 50% deviation rule and manufacturer time-current bands.
- Deliver: pass/fail table, discrepancies, and corrective actions before re-energization.

## Evaluate transformer test results
- ID: `evaluate-xfmr-test-results`
- Use when: Reviewing TTR, winding resistance, DGA for a transformer.
- Request: Evaluate transformer [KVA, VOLTAGES, TYPE dry/liquid, AGE] test results: TTR [VALUES], winding resistance [VALUES, TEMPERATURE], IR/PI [VALUES], power factor [VALUES], DGA history [PASTE GAS PPM BY DATE], oil quality [VALUES]. Use NETA MTS limits and IEEE C57.104 for DGA.
- Deliver: findings table, DGA interpretation with rates of change, condition rating, and recommended next tests or repairs with timing.

## Prioritize a deficiency backlog
- ID: `prioritize-deficiency-backlog`
- Use when: Too many open findings, limited budget.
- Request: Prioritize this electrical deficiency backlog [PASTE: ID, ASSET, FINDING, DATE FOUND, ESTIMATED COST] for a facility where downtime costs [USD/H] and life-safety loads are [LIST]. Score likelihood x consequence (1-5 each) and assign P1-P4.
- Deliver: ranked register with risk score, priority, action window, cost, and a funding plan for budget [USD] showing what is accepted as residual risk.

## Plan a switchgear outage
- ID: `plan-switchgear-outage`
- Use when: Organizing a maintenance shutdown.
- Request: Plan a maintenance outage for [SWITCHGEAR/BUS] serving [LOADS], outage window [DATE/HOURS], temporary power options [GENERATOR/TIE], work scope [TASKS], crew [SIZE].
- Deliver: switching/LOTO sequence outline, hour-by-hour timeline, roles, PPE and 70E requirements, contingency plans (failed breaker, test failure), restoration checklist, and communication plan to operations.

## Write a breaker maintenance procedure
- ID: `write-breaker-maint-procedure`
- Use when: Standardizing in-house PM tasks.
- Request: Write a step-by-step maintenance procedure for [LV POWER CIRCUIT BREAKER MAKE/MODEL] per manufacturer instructions and NETA MTS: prerequisites, electrically safe work condition, racking, inspection, cleaning, lubrication (manufacturer grease only), contact inspection, tests, documentation.
- Deliver: procedure with numbered steps, hold points, required tools/test equipment, acceptance criteria, and a data sheet form.

## Ground system test plan
- ID: `ground-system-test-plan`
- Use when: Verifying grounding electrode and bonding.
- Request: Create a grounding system test plan for [FACILITY/SUBSTATION] with electrode system [DESCRIPTION], soil [TYPE], design target [OHMS]. Choose fall-of-potential vs. clamp-on method and justify, define probe spacing, point-to-point continuity checks, and acceptance.
- Deliver: test procedure, data sheet, interpretation guidance (NETA vs. NEC 250.53 single-rod rule), and remediation options if high.

## Motor insulation trend review
- ID: `elec-maint-motor-insulation-trend-review`
- Use when: Deciding whether to rewind or keep running a motor.
- Request: Review motor insulation history for [MOTOR HP/VOLTAGE/INSULATION CLASS/AGE]: IR and PI by date [DATA], surge test results [DATA], operating environment [ENVIRONMENT]. Apply IEEE 43 minimums and PI criteria.
- Deliver: trend table with temperature-corrected values, interpretation, remaining-life judgment (qualitative), and recommendation (continue, clean/dry, rewind, replace) with cost comparison inputs needed.

## Audit an existing maintenance program
- ID: `audit-existing-maint-program`
- Use when: Checking compliance before an insurer visit.
- Request: Audit the electrical maintenance program described here [PASTE PROGRAM DOCS, CMMS EXPORT, LAST TEST REPORTS] against NFPA 70B-2023 and NFPA 70E-2024.
- Deliver: compliance checklist (requirement, evidence found, gap, severity), top 10 corrective actions with owners and dates, and an executive summary paragraph for management.

## CMMS work order templates
- ID: `cmms-work-order-templates`
- Use when: Loading electrical PMs into a CMMS.
- Request: Generate CMMS PM work order templates for [EQUIPMENT TYPES] including task steps, frequency by condition rating, craft and hours, required outage (Y/N), PPE category, parts, and data fields to capture (as-found/as-left).
- Deliver: CSV-style table ready to import (columns: PM code, asset class, frequency, task list, craft, hours, outage, data fields).

## Maintenance KPI dashboard
- ID: `maint-kpi-dashboard`
- Use when: Reporting program performance monthly.
- Request: Define an electrical maintenance KPI dashboard for [FACILITY/PORTFOLIO] using data [CMMS FIELDS AVAILABLE]. Include PM compliance %, overdue PMs, P1/P2 open count and aging, repeat deficiencies, failures per 100 assets, IR anomalies trend, and cost per asset.
- Deliver: KPI definitions with formulas, targets, data sources, chart types, and a sample month table with [SAMPLE DATA].

## MV cable testing strategy
- ID: `mv-cable-testing-strategy`
- Use when: Selecting VLF, tan delta or PD for aging cable.
- Request: Recommend a testing strategy for medium-voltage cable [VOLTAGE, INSULATION XLPE/EPR/PILC, AGE, LENGTH, FAILURE HISTORY]. Compare VLF withstand, tan delta and partial discharge per IEEE 400.2/400.3, including risk of failure during test and outage needs.
- Deliver: recommended test sequence, acceptance/assessment criteria to apply, decision tree for results, and cost/time estimate inputs.

## Generator PM plan
- ID: `gen-pm-plan`
- Use when: Maintaining standby generators beyond the vendor contract.
- Request: Create a maintenance and testing plan for standby generator [KW, FUEL, NFPA 110 LEVEL, ATS COUNT]. Include weekly inspection, monthly exercise under load (NFPA 110 Chapter 8 criteria), annual load bank if monthly load is insufficient, fuel testing, battery checks, and ATS maintenance.
- Deliver: task matrix by frequency with responsible party and record forms.

## Explain a deficiency to management
- ID: `explain-deficiency-management`
- Use when: Getting funding for an urgent repair.
- Request: Write a one-page memo to [MANAGEMENT ROLE] explaining deficiency [FINDING] on [ASSET] found during [TEST], its risk (likelihood, consequence, personnel hazard), options [REPAIR/REPLACE/MONITOR WITH COSTS], downtime needs, and recommended action.
- Deliver: memo in plain language with a decision request, cost table, and deadline.

## Post-maintenance report summary
- ID: `post-maint-report-summary`
- Use when: Condensing a 200-page NETA report.
- Request: Summarize this NETA test report [PASTE OR DESCRIBE KEY RESULTS] for [FACILITY].
- Deliver: executive summary (scope, % passed, critical findings), deficiency table by priority with recommended actions, assets whose condition rating should change, settings discrepancies vs. study, and next-cycle recommendations.

## Quick go/no-go before re-energizing
- ID: `quick-go-no-go-before`
- Use when: End of an outage and a test came back marginal.
- Request: Quick assessment: after maintenance on [ASSET], result [TEST AND VALUE] vs. criterion [CRITERION]; other results [SUMMARY]; load criticality [DESCRIPTION].
- Deliver: go/no-go recommendation with reasoning, any conditions for energizing (monitoring, reduced load, retest date), and risks of each choice in three bullets.
