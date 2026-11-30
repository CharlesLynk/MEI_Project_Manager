# Arc Flash - task templates

Method and reference data: [topics/arc-flash.md](../topics/arc-flash.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Arc flash study scope and data request
- ID: `arc-flash-study-scope-data`
- Use when: Starting a new arc flash risk assessment.
- Request: Prepare the scope and data collection plan for an arc flash study at [FACILITY], voltage levels [LIST], number of buses [ESTIMATE], utility [NAME], generators [Y/N].
- Deliver: scope statement, utility data request letter, field data sheet columns per IEEE 1584.1, list of operating scenarios, schedule, and deliverables list.

## Incident energy estimate per IEEE 1584-2018
- ID: `incident-energy-est-per-ieee`
- Use when: You need incident energy for a specific bus.
- Request: Estimate incident energy for [EQUIPMENT TYPE] at [VOLTAGE], bolted fault [KA], electrode configuration [VCB/VCBB/HCB/VOA/HOA], gap [MM], enclosure [H x W x D], working distance [IN], upstream device [TYPE, SETTINGS OR CLEARING TIME AT IARC AND IARC_MIN].
- Deliver: input validity check, arcing currents (full and reduced), clearing times, incident energy (cal/cm2 and J/cm2), arc flash boundary, PPE requirement, and a statement of which values need software confirmation.

## Review an arc flash study
- ID: `review-arc-flash-study`
- Use when: Checking a consultant's study before accepting it.
- Request: Review this arc flash study: [PASTE SUMMARY TABLE, ASSUMPTIONS, SCENARIOS]. Check utility data date and source, motor contribution, reduced arcing current case, clearing time device selection (line side of mains), gaps/configurations, working distances, 2-second rule use, label content per NFPA 70E 130.5(H), and device duty.
- Deliver: findings table with severity and a list of questions for the consultant.

## Mitigation options to get below 8 cal/cm2
- ID: `mitigation-options-get-below-8`
- Use when: Equipment has high incident energy and you need to reduce it.
- Request: Bus [BUS NAME] at [VOLTAGE] has [E CAL/CM2] at [WORKING DISTANCE], driven by upstream device [DEVICE/SETTINGS], clearing time [S], arcing current [KA]. Target [8/12/40 CAL/CM2].
- Deliver: ranked mitigation options (maintenance switch, ZSI, setting changes, arc flash relay, current-limiting fuses, remote racking, IR windows) with estimated new E for each (show scaling), coordination impact, cost class and implementation notes.

## PPE category table applicability check
- ID: `ppe-category-table-applicability-check`
- Use when: Deciding if the PPE category method can be used.
- Request: Can I use the NFPA 70E PPE category method for [EQUIPMENT TYPE] at [VOLTAGE], available fault [KA], upstream device clearing time at arcing current [S], working distance [IN]?
- Deliver: comparison with the applicable row of Table 130.7(C)(15)(a) or (b), yes/no answer, the PPE category and AFB if yes, and what analysis is required if no.

## Arc flash label generator
- ID: `arc-flash-label-gen`
- Use when: Producing compliant label text from study results.
- Request: Generate arc flash label text for these buses: [TABLE: BUS, VOLTAGE, IE, WD, AFB, LAB, RAB, GLOVE CLASS]. Use the incident energy method (do not also list PPE category).
- Deliver: label text per bus in NFPA 70E 130.5(H) / ANSI Z535.4 format (signal word, nominal voltage, AFB, IE at WD, shock boundaries, glove class, study date), plus label material recommendation for [ENVIRONMENT].

## DC arc flash for a battery system
- ID: `dc-arc-flash-battery-system`
- Use when: Assessing a battery room, UPS or DC plant.
- Request: Estimate DC arc flash for [BATTERY TYPE] system, nominal [V DC], bolted fault [A] (or cell data [INTERNAL RESISTANCE, NUMBER OF CELLS]), protective device [TYPE, CLEARING TIME], working distance [IN], open air or enclosed.
- Deliver: bolted fault estimate, NFPA 70E Annex D maximum power method calculation step by step, enclosure multiplier, AFB, PPE recommendation, and limitations of the method.

## Quick time-scaling estimate
- ID: `quick-time-scaling-est`
- Use when: Fast "what if" on clearing time.
- Request: Quick estimate: bus has [E1 CAL/CM2] with clearing time [T1 S] at [WD IN]. If clearing time changes to [T2 S] and/or working distance to [WD2 IN], what is the new incident energy and approximate AFB?
- Deliver: the scaled values with the formula used, and a one-line caution about when linear scaling is not valid.

## Explain arc flash labels to electricians
- ID: `explain-arc-flash-labels-electricians`
- Use when: Training crews to read labels correctly.
- Request: Explain how to read this arc flash label to field electricians: [PASTE LABEL TEXT].
- Deliver: field-friendly explanation of each line, what PPE to wear, where to set up barricades, what changes if the door is open vs closed, and 5 common misreadings with corrections.

## Line side of main breaker evaluation
- ID: `line-side-main-breaker-evaluation`
- Use when: Equipment main section incident energy is suspiciously low.
- Request: Evaluate the line-side compartment of main breaker [MAIN] in [SWITCHBOARD] fed by transformer [kVA, %Z, PRIMARY FUSE/RELAY].
- Deliver: bolted and arcing current on the secondary, upstream primary device clearing time (reflect current through the transformer ratio), incident energy for line side vs load side, labeling approach (separate labels), and mitigation options.

## Five-year study update plan
- ID: `five-year-study-update-plan`
- Use when: The existing study is approaching 5 years or the system changed.
- Request: Plan an update of the arc flash study at [FACILITY] last done [YEAR] with changes [LIST: NEW UTILITY DATA, TRANSFORMERS, GENERATOR, SETTINGS].
- Deliver: change impact assessment, data to re-collect, buses likely to increase, label replacement plan, budget hours, and communication plan to the workforce.

## Energy-reducing maintenance switch procedure
- ID: `energy-reducing-maint-switch-procedure`
- Use when: Implementing NEC 240.87 maintenance mode.
- Request: Write the operating procedure and label approach for an energy-reducing maintenance switch on breaker [BREAKER] serving [EQUIPMENT], normal E [CAL/CM2], maintenance-mode E [CAL/CM2].
- Deliver: step-by-step procedure (enable, verify indicator, perform work, disable), dual-label strategy, training points, and NEC 240.87 documentation requirements.

## Arc flash results spreadsheet
- ID: `arc-flash-results-spreadsheet`
- Use when: You need a working table to sort and prioritize results.
- Request: Build a spreadsheet layout for arc flash study results with columns [BUS, KV, CONFIG, GAP, IBF, IARC, IARC_MIN, DEVICE, T, WD, E, AFB, PPE, LABEL DATE, MITIGATION].
- Deliver: column definitions, Excel formulas to flag E > 8, > 12, > 40 cal/cm2, AFB in ft-in from mm, scenario max selection, conditional formatting rules and a pivot summary design.

## Troubleshoot unexpected high incident energy
- ID: `troubleshoot-unexpected-high-incident-energy`
- Use when: A bus shows far higher energy than expected.
- Request: Bus [BUS] shows [E CAL/CM2], much higher than neighbors. Data: Ibf [KA], Iarc [KA], Iarc_min [KA], device [DEVICE/SETTINGS], clearing time [S], working distance [IN].
- Deliver: diagnostic reasoning (long-time region at reduced current, wrong device in model, missing instantaneous, fuse not current-limiting at this current, motor contribution), checks to perform in the model, and likely fixes.

## Arc-resistant switchgear specification
- ID: `arc-resistant-switchgear-spec`
- Use when: Specifying new MV or LV gear with arc resistance.
- Request: Specify arc-resistant switchgear for [VOLTAGE] lineup, available fault [KA], arc duration rating [S], accessibility type [1/2/2B/2C], room layout [CEILING HEIGHT, PLENUM/VENTING PATH].
- Deliver: specification clauses per IEEE C37.20.7, venting/plenum coordination, what arc resistance does and does not cover (doors open, racking), and owner operating rules.

## Arc flash risk assessment for a specific task
- ID: `arc-flash-risk-assessment-specific`
- Use when: Planning one job, not the whole study.
- Request: Perform an arc flash risk assessment for task [TASK, e.g. racking breaker, voltage testing, removing cover] on [EQUIPMENT] with label data [IE, AFB, WD] and equipment condition [MAINTAINED? DOORS CLOSED? EVIDENCE OF FAILURE?].
- Deliver: likelihood per NFPA 70E Table 130.5(C), PPE required, additional protective measures (remote operation, barricades), and a go/no-go statement.

## Coordination vs arc flash trade-off
- ID: `arc-flash-coord-vs-arc-flash-trade`
- Use when: Faster settings would hurt selectivity.
- Request: Balance coordination and arc flash for [MAIN/FEEDER] settings: current settings [LTPU/LTD/STPU/STD/INST], downstream largest device [DEVICE], E at downstream bus [CAL/CM2]. Required selective coordination [Y/N per NEC 700/701/517].
- Deliver: alternative setting sets with expected coordination margin and E, recommended approach (ZSI, maintenance switch), and TCC review notes.

## Client executive summary of arc flash results
- ID: `client-executive-summary-arc-flash`
- Use when: Presenting results to management.
- Request: Summarize arc flash study results for management at [FACILITY]: results [PASTE TABLE], budget constraints [VALUE].
- Deliver: one-page executive summary with counts by energy band (< 1.2, 1.2-8, 8-40, > 40 cal/cm2), top risks, recommended mitigations with cost classes, compliance status, and next steps.

## Arc flash boundary vs shock boundaries table
- ID: `arc-flash-boundary-vs-shock`
- Use when: Creating a boundary quick-reference for a facility.
- Request: Create a boundary quick-reference table for equipment at [FACILITY]: [LIST EQUIPMENT WITH VOLTAGE AND AFB FROM STUDY].
- Deliver: table with voltage, LAB, RAB (from NFPA 70E Table 130.4(E)(a)), AFB, which boundary governs barricade placement, glove class, and notes.

## IEEE 1584 input validity triage
- ID: `ieee-1584-input-validity-triage`
- Use when: Equipment falls outside the model's range.
- Request: These buses fall outside IEEE 1584-2018 ranges: [LIST WITH VOLTAGE, IBF, GAP, CONFIGURATION, SINGLE-PHASE/DC].
- Deliver: for each, the parameter out of range, recommended alternative approach (nearest valid configuration with justification, Lee method for > 15 kV, DC methods, single-phase guidance), and how to document it in the report.
