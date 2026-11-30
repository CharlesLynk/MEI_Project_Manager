# Thermography (Electrical IR Surveys) - task templates

Method and reference data: [topics/thermography.md](../topics/thermography.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Plan an annual IR survey
- ID: `plan-annual-ir-survey`
- Use when: Setting up the NFPA 70B annual infrared scan.
- Request: Plan an annual IR thermographic survey for [FACILITY] with equipment list [LIST], typical loads [% OF RATED], arc-flash incident energy summary [VALUES/PPE CATEGORIES], IR windows installed [Y/N WHERE], shifts available [SCHEDULE].
- Deliver: route sequence by SLD, scheduling at >= 40% load, team roles, 70E PPE per stop, camera requirements, and an estimated duration in hours.

## Classify a hot spot
- ID: `classify-hot-spot`
- Use when: Assigning NETA priority to an anomaly.
- Request: Classify this anomaly: component [DESCRIPTION], Tmax [TEMP], similar components [TEMPS], ambient [TEMP], phase currents [A/A/A], rated current [A], surface [TAPED/BARE/PAINTED], emissivity used [E]. Use NETA MTS Table 100.18 (both ΔT methods) and load normalization.
- Deliver: ΔT calculations, priority 1-4, probable cause, recommended action and timeframe, and confidence notes.

## Write a thermography report
- ID: `write-thermography-report`
- Use when: Turning raw images and notes into a deliverable.
- Request: Write an IR survey report for [FACILITY] from these findings [PASTE: ID, LOCATION, TMAX, REFERENCE, LOAD, AMBIENT, NOTES]. Thermographer [NAME/LEVEL], camera [MODEL/CAL DATE], criteria NETA MTS Table 100.18.
- Deliver: report with summary by priority, survey conditions, anomaly table, recommended actions, limitations, and placeholders for IR/visible images.

## Review a contractor IR report
- ID: `review-contractor-ir-report`
- Use when: Checking quality of a vendor's survey.
- Request: Review this thermography report [PASTE] for compliance with ASTM E1934 and NETA practice: load recorded, ΔT method stated, emissivity/reflection handling, image quality notes, location clarity, priorities consistent with ΔT, limitations listed.
- Deliver: findings table (issue, impact, required correction) and a score out of 10.

## Load correction estimate
- ID: `load-correction-est`
- Use when: Survey done at low load; estimating full-load severity.
- Request: Estimate full-load severity for anomalies measured at partial load: [PASTE: ID, ΔT MEASURED, MEASURED A, RATED A]. Use ΔT_corr = ΔT x (I_rated/I_meas)^n with n = 1.6 and 2.0.
- Deliver: table of corrected ΔT range and priority shift, flag items below ~30% load requiring rescan, and a note on reporting measured vs. corrected values.

## Emissivity and reflection guide
- ID: `emissivity-reflection-guide`
- Use when: Training technicians on measurement errors.
- Request: Create a field guide on emissivity and reflection for electrical IR on [EQUIPMENT TYPES/MATERIALS]. Include typical emissivity ranges, how to identify reflections, use of electrical tape/high-ε targets, IR window transmission correction, spot-size ratio, and outdoor wind/solar effects.
- Deliver: one-page laminated-card style checklist plus 5 example scenarios with correct technique.

## IR window business case
- ID: `ir-window-business-case`
- Use when: Justifying IR windows to management.
- Request: Build a business case for IR windows on [NUMBER] pieces of gear with incident energy [VALUES], current scan cost per year [USD], outage/cover-removal labor [HOURS], PPE category reductions expected.
- Deliver: cost comparison (5-year), safety benefits referencing NFPA 70E, window selection criteria (rating, field of view, transmission), and installation outage plan.

## Repair work orders from findings
- ID: `repair-work-orders-from-findings`
- Use when: Converting anomalies into actionable WOs.
- Request: Convert these IR anomalies [PASTE] into repair work orders. For each: scope (inspect, clean, replace hardware, torque per manufacturer/NETA Table 100.12), outage required, PPE/LOTO, parts, estimated hours, due date by priority, and rescan verification step.
- Deliver: WO table ready for CMMS import.

## Trend repeat anomalies
- ID: `trend-repeat-anomalies`
- Use when: Same assets show up hot every year.
- Request: Analyze multi-year IR findings [PASTE BY YEAR: ASSET, ΔT, PRIORITY, REPAIR DONE]. Identify repeat offenders, ineffective repairs, and systemic causes (hardware type, aluminum terminations, loading).
- Deliver: trend table, ranked root-cause hypotheses, recommended engineering fixes, and assets to downgrade to NFPA 70B Condition 2/3.

## Interpret a transformer thermal image
- ID: `interpret-xfmr-thermal-image`
- Use when: Liquid transformer shows uneven radiator temperatures.
- Request: Interpret thermal observations on transformer [KVA/TYPE]: tank and radiator temperatures [VALUES/PATTERN], bushing connections [TEMPS], load [%], ambient [TEMP], oil level gauge [READING].
- Deliver: diagnosis (blocked radiator, closed valve, low oil, bushing connection, overload), checks to confirm, urgency, and follow-up tests (DGA, oil level).

## Neutral and harmonic heating
- ID: `neutral-harmonic-heating`
- Use when: Neutral conductor appears hot on IR.
- Request: Assess a hot neutral finding: panel [DESCRIPTION], neutral temp [TEMP], phase currents [A], neutral current [A], loads [ELECTRONIC/LED/VFD MIX], neutral size [AWG].
- Deliver: likely cause (triplen harmonics, unbalance, shared neutral), calculation of expected neutral current range, measurements to take (THD, true RMS), and corrective options.

## Thermography procedure (written SOP)
- ID: `thermography-procedure-written-sop`
- Use when: Creating a company SOP.
- Request: Write a company SOP for electrical infrared inspection per ASTM E1934 and NFPA 70B-2023: qualifications (Level I/II), equipment and calibration, pre-survey planning, safety (NFPA 70E), measurement technique, documentation, severity criteria, reporting, repair verification, records retention.
- Deliver: SOP document with numbered sections and forms list.

## Outdoor substation IR survey plan
- ID: `outdoor-substation-ir-survey-plan`
- Use when: Scanning yard equipment and overhead connections.
- Request: Plan an IR survey of outdoor substation [VOLTAGE, EQUIPMENT LIST] with load profile [DATA]. Address wind correction, solar loading (night scan), distance/spot-size for high connections (lens selection), and safety clearances.
- Deliver: survey plan, lens/IFOV calculation for [DISTANCE], timing, and a findings data sheet.

## Explain IR results to a client
- ID: `explain-ir-results-client`
- Use when: Non-technical owner asks what the report means.
- Request: Write a plain-language email to [CLIENT ROLE] explaining IR survey results [SUMMARY BY PRIORITY], what Priority 1 means for safety and downtime, recommended repair timeline, and estimated costs [COSTS].
- Deliver: email under 250 words plus a 5-row action table.

## Budget an IR program
- ID: `budget-ir-program`
- Use when: Pricing a multi-site thermography contract.
- Request: Estimate cost for an annual IR program across [NUMBER] sites with equipment counts [LIST], travel [DISTANCES], two-person team rates [USD/H], report writing time, and repair verification rescans.
- Deliver: hours and cost per site, total, per-device unit price, and assumptions.

## Specify continuous temperature monitoring
- ID: `specify-continuous-temperature-monitoring`
- Use when: Critical gear needs 24/7 monitoring.
- Request: Specify a continuous thermal monitoring system for [SWITCHGEAR/BUS/MV JOINTS] at [VOLTAGE]: sensor type (wireless, fiber, IR), points to monitor, alarm thresholds based on ΔT between phases and absolute limits, integration [EPMS/BMS PROTOCOL].
- Deliver: specification section outline, point list, alarm philosophy table, and commissioning tests.

## Post-repair verification report
- ID: `post-repair-verification-report`
- Use when: Proving a repair fixed the anomaly.
- Request: Write a repair verification note for anomaly [ID] on [ASSET]: original ΔT [VALUE] at [LOAD], repair performed [DESCRIPTION], rescan ΔT [VALUE] at [LOAD].
- Deliver: before/after table, normalized comparison, closure statement or reason to keep open, and photo placeholders.

## IR route for an MCC lineup
- ID: `ir-route-mcc-lineup`
- Use when: Detailed bucket-level scanning plan.
- Request: Create an IR scanning checklist for MCC [LINEUP, NUMBER OF BUCKETS, SIZES] including main lugs, horizontal/vertical bus access points, bucket line/load connections, starters, overloads and control transformers.
- Deliver: bucket-by-bucket checklist table with load at scan, findings column, and notes on what cannot be seen with doors closed.

## Train an apprentice thermographer
- ID: `train-apprentice-thermographer`
- Use when: Onboarding a new technician.
- Request: Create a 1-day training outline for a new electrical thermographer on [CAMERA MODEL]: theory (emissivity, reflection, ΔT), 70E safety, hands-on exercises, image interpretation quiz with 10 scenario questions and answers.
- Deliver: agenda with timings, exercise descriptions and the quiz with answer key.

## Quick severity call
- ID: `quick-severity-call`
- Use when: Need an instant answer in the field.
- Request: Quick call: [COMPONENT] at [TEMP], similar phase [TEMP], ambient [TEMP], load [%].
- Deliver: ΔT values, NETA priority, one-line action and whether to notify operations now.
