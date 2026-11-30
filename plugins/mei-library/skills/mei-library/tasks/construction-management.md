# Electrical Construction Management - task templates

Method and reference data: [topics/construction-management.md](../topics/construction-management.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Build a CPM schedule for electrical scope
- ID: `build-cpm-schedule-elec-scope`
- Use when: Starting the electrical schedule for a job.
- Request: Build a CPM schedule for electrical scope on [PROJECT TYPE/SIZE], estimate hours by area/system [PASTE], GC milestones [DATES], switchgear lead time [WEEKS], crew size limits [MAX].
- Deliver: activity list with durations, logic (FS/SS with lags), critical path, total float, key milestones, and assumptions; formatted as a table importable to P6/MS Project.

## Manpower loading curve
- ID: `manpower-loading-curve`
- Use when: Planning crew size over time.
- Request: Create a manpower loading plan for [TOTAL HOURS] over [DURATION WEEKS] with schedule phases [PHASES AND DATES], crew mix [FOREMAN/JW/APPRENTICE RATIOS], max density [WORKERS PER AREA].
- Deliver: week-by-week headcount table, S-curve description of cumulative hours, peak manpower, and risks of stacking/overtime.

## Earned value report
- ID: `earned-value-report`
- Use when: Monthly cost/schedule health check.
- Request: Prepare an earned value report for electrical subcontract BAC [USD] with cost codes [PASTE: CODE, BUDGET, % COMPLETE BY QUANTITY, ACTUAL COST, PLANNED %]. Compute PV, EV, AC, CV, SV, CPI, SPI, EAC (two methods), VAC and TCPI.
- Deliver: table by cost code and total, interpretation of the top 3 problem codes, and corrective actions.

## Labor productivity analysis
- ID: `labor-productivity-analysis`
- Use when: Hours are running over budget.
- Request: Analyze labor productivity for [COST CODES] with installed quantities [DATA], budget units [HOURS/UNIT], actual hours [DATA] over [PERIOD].
- Deliver: earned vs. actual hours, productivity factor per code, trend, likely causes (sequence, access, design changes, crew mix), and a recovery plan with forecast at completion.

## Write an RFI
- ID: `write-rfi`
- Use when: A design conflict was found in the field.
- Request: Write an RFI for [ISSUE: e.g., conflict between panel schedule and one-line] referencing [DRAWING/SPEC SECTIONS], field condition [DESCRIPTION], proposed solution [SOLUTION], required response date [DATE], potential cost/schedule impact [Y/N].
- Deliver: RFI form text with a single clear question, attachments list, and an impact notice sentence.

## Price a change order
- ID: `price-change-order`
- Use when: Owner added scope after rough-in.
- Request: Price change order for [SCOPE DESCRIPTION] on [PROJECT], with quantities [LIST], labor units [UNITS OR ASK FOR DEFAULTS], conditions [OUT OF SEQUENCE/OCCUPIED/HEIGHT], burdened rate [USD/H], material quotes [USD], markup per contract [OH&P %], bond [%], schedule impact [DAYS].
- Deliver: itemized COR with labor, material, equipment, subs, markups, total, time extension request, and justification narrative.

## Delay notice letter
- ID: `delay-notice-letter`
- Use when: Owner/GC action is delaying your work.
- Request: Write a notice of delay/disruption to [GC/OWNER] under [CONTRACT FORM AND CLAUSE] for event [DESCRIPTION, DATE STARTED], affected activities [LIST], current impact estimate [DAYS/COST], mitigation steps taken.
- Deliver: formal letter reserving rights, factual and non-inflammatory, with a list of supporting records to keep.

## Measured-mile impact claim
- ID: `measured-mile-impact-claim`
- Use when: Quantifying lost productivity.
- Request: Quantify lost productivity using the measured-mile method: unimpacted period/area [HOURS AND QUANTITIES], impacted period/area [HOURS AND QUANTITIES], rate [USD/H].
- Deliver: productivity comparison table, lost hours, cost with markups per contract, assumptions and weaknesses an opposing reviewer would attack, and a narrative paragraph for the claim.

## Schedule of values
- ID: `schedule-values`
- Use when: Setting up billing at contract award.
- Request: Create a schedule of values for electrical contract [USD] with scope breakdown [SYSTEMS/AREAS], separating labor and material, mobilization, submittals, gear, testing, closeout/as-builts. Avoid front-loading.
- Deliver: SOV table with line items, values, % of contract, and notes on how % complete will be measured.

## Monthly pay application review
- ID: `monthly-pay-application-review`
- Use when: Checking a sub's or your own pay app.
- Request: Review pay application [PASTE SOV WITH % COMPLETE, STORED MATERIALS, PREVIOUS BILLINGS, RETAINAGE %] against installed quantities [DATA].
- Deliver: verified % per line, over/under-billing amounts, retainage calculation, stored-material documentation required, lien waiver requirements, and approval recommendation.

## 3-week lookahead
- ID: `3-week-lookahead`
- Use when: Weekly coordination meeting prep.
- Request: Create a 3-week lookahead for electrical crews based on master schedule [ACTIVITIES], current progress [STATUS], constraints [INSPECTIONS, MATERIAL DELIVERIES, OTHER TRADES].
- Deliver: day-by-day activity table with crew, area, prerequisites/constraints, and a list of constraints to clear this week.

## Submittal register
- ID: `submittal-register`
- Use when: Starting procurement on award.
- Request: Build a submittal register for electrical spec sections [LIST OR PASTE TOC] with lead times [KNOWN ITEMS], review period [DAYS], required-on-site dates from schedule [DATES].
- Deliver: register (spec section, item, type, required submit date, review return, order date, lead time, ROS date, float), sorted by criticality.

## Recovery schedule
- ID: `recovery-schedule`
- Use when: Behind schedule; need a plan.
- Request: Develop a recovery plan for electrical work [DAYS] behind on [PROJECT], current status [DATA], available resources [CREW/OT/SHIFTS], constraints [LIST]. Compare options: added crews, overtime (with productivity loss), second shift, resequencing, prefabrication.
- Deliver: option table with cost, days recovered and risks, recommended plan, and revised milestone dates.

## Prefabrication plan
- ID: `prefabrication-plan`
- Use when: Reducing field hours with shop work.
- Request: Identify prefabrication opportunities for [PROJECT SCOPE: e.g., multi-wire branch assemblies, rack assemblies, lighting whips, kitted boxes]. Estimate hours shifted from field to shop with productivity gain assumptions [%], logistics, and quality checks.
- Deliver: prefab list with quantities, shop vs. field hours, savings, schedule benefit, and BIM/spool drawing needs.

## Site safety plan for electrical work
- ID: `site-safety-plan-elec-work`
- Use when: Mobilizing on a new job.
- Request: Write an electrical contractor site-specific safety plan for [PROJECT] covering OSHA 29 CFR 1926 Subpart K, LOTO (1926.417), NFPA 70E energized work, temporary power and GFCI, fall protection for lifts/ladders, trenching, hot work, and emergency response.
- Deliver: plan outline with responsibilities, JHA template, and toolbox talk schedule.

## Weekly OAC meeting update
- ID: `weekly-oac-meeting-update`
- Use when: Owner-architect-contractor meeting prep.
- Request: Prepare the electrical contractor's weekly OAC meeting update for [PROJECT] from [PROGRESS, MANPOWER, RFIS, SUBMITTALS, CHANGE ORDERS, ISSUES].
- Deliver: one-page bullet update with decisions needed, owner/architect actions with dates, and risks to milestones.

## Punch list and closeout plan
- ID: `punch-list-closeout-plan`
- Use when: Approaching substantial completion.
- Request: Create a closeout plan for electrical scope on [PROJECT] with remaining items [PUNCH, TESTING, AS-BUILTS, O&M, TRAINING, ATTIC STOCK], retainage [USD], warranty start terms [TERMS].
- Deliver: closeout checklist with owner, due date, dependencies, and the documentation needed to release retainage.

## Subcontractor scope sheet
- ID: `subcontractor-scope-sheet`
- Use when: Buying out a low-voltage or fire alarm sub.
- Request: Write a subcontract scope sheet for [TRADE: fire alarm/low voltage/trenching] on [PROJECT] including inclusions, exclusions, interface responsibilities (boxes, conduit, power, programming), testing/Cx, closeout docs, schedule, and safety.
- Deliver: scope sheet table and a bid leveling template for comparing 3 subs.

## Owner-side review of EC performance
- ID: `owner-side-review-ec-performance`
- Use when: Owner's rep evaluating the electrical contractor.
- Request: As owner's representative, evaluate the electrical contractor's performance on [PROJECT] using [SCHEDULE DATA, EV DATA, QUALITY ISSUES, SAFETY RECORDS, CHANGE ORDER HISTORY].
- Deliver: scorecard (schedule, cost, quality, safety, communication), evidence, concerns, and requested corrective actions letter outline.

## Quick EV calc
- ID: `quick-ev-calc`
- Use when: Need CPI/SPI fast.
- Request: Quick calc: BAC [USD], % complete by quantity [%], planned % [%], actual cost [USD].
- Deliver: EV, PV, CV, SV, CPI, SPI, EAC (BAC/CPI), VAC in a 2-row table and a one-sentence verdict.
