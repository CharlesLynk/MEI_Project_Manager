# Electrical & Machine Safety Reports - task templates

Method and reference data: [topics/electrical-machine-safety-reports.md](../topics/electrical-machine-safety-reports.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Full machine risk assessment
- ID: `full-machine-risk-assessment`
- Use when: A new or modified machine needs a documented risk assessment before acceptance.
- Request: Perform a machine risk assessment for [MACHINE DESCRIPTION], tasks [LIST: OPERATION, SETUP, CLEANING, JAM CLEARING, MAINTENANCE], energy sources [VOLTAGE, PNEUMATIC, HYDRAULIC, GRAVITY], existing safeguards [LIST], exposure [FREQUENCY/DURATION, NUMBER OF PEOPLE]. Use ANSI B11.0 task-hazard method and the ISO 13849-1 risk graph.
- Deliver: a hazard register table (task, hazard, harm, S/F/P, PLr, existing controls, recommended controls, residual risk) and a prioritized action list.

## Determine required PL for a safety function
- ID: `determine-required-pl-safety-function`
- Use when: You need PLr for one hazard and a justification.
- Request: Determine the required performance level for safety function [SAFETY FUNCTION, e.g. guard door interlock stops spindle] on [MACHINE]. Hazard [HAZARD], worst injury [INJURY], exposure [FREQUENCY], avoidance possibility [SPEED/VISIBILITY].
- Deliver: S, F, P selection with written justification for each, resulting PLr, the typical architecture (Category) that achieves it, and two wrong choices people commonly make for this case.

## Light curtain safety distance
- ID: `light-curtain-safety-distance`
- Use when: Mounting a presence-sensing device at the right distance.
- Request: Calculate the minimum safety distance for a light curtain on [MACHINE]: detection capability [MM], curtain response time [MS], safety relay/PLC response [MS], measured machine stop time [MS] at [CONDITIONS], brake monitor allowance [MS], approach [NORMAL/PARALLEL].
- Deliver: ANSI B11.19 Ds calculation and ISO 13855 S calculation shown step by step, the governing value in inches and mm, and installation notes (reach-over, reach-around, muting if any).

## Verify achieved PL of a circuit
- ID: `verify-achieved-pl-circuit`
- Use when: Checking a safety circuit design against PLr.
- Request: Verify the achieved PL of this safety function: input [DEVICE, B10d or MTTFd], logic [SAFETY RELAY/PLC, PFHd or PL], output [CONTACTORS/VALVES, B10d], operations [CYCLES PER HOUR, HOURS/DAY, DAYS/YEAR], diagnostics [EDM, CROSS-MONITORING], PLr [PL].
- Deliver: nop and MTTFd per channel, DCavg, Category, CCF checklist, achieved PL vs PLr, and design changes if it falls short.

## NFPA 79 panel compliance review
- ID: `nfpa-79-panel-compliance-review`
- Use when: Reviewing an industrial control panel or machine electrical drawings.
- Request: Review this machine electrical design against NFPA 79 and NEC Art. 409/670: [PASTE DRAWING NOTES, BOM, OR DESCRIPTION]. Supply [VOLTAGE/PHASE], disconnect [TYPE], control voltage [V], E-stop design [DESCRIPTION].
- Deliver: a findings table (item, finding, NFPA 79/NEC reference, severity, corrective action) covering disconnect, OCPD, control transformer, grounding/bonding, E-stop category, wire colors, markings and SCCR.

## SCCR calculation for a control panel
- ID: `sccr-calculation-control-panel`
- Use when: Establishing the panel nameplate SCCR.
- Request: Determine the SCCR of an industrial control panel per UL 508A Supplement SB. Power circuit components: [LIST EACH COMPONENT WITH STANDARD/HIGH-FAULT SCCR AND REQUIRED OCPD]. Feeder OCPD in panel [TYPE/RATING]. Available fault at panel [KA].
- Deliver: component-by-component SCCR table, limiting component, panel SCCR, pass/fail vs available fault, and the cheapest upgrade path to reach [TARGET KA].

## Safeguarding gap analysis walk-through
- ID: `safeguarding-gap-analysis-walk-through`
- Use when: Auditing existing machines on a plant floor.
- Request: Create a safeguarding gap analysis for [NUMBER] machines in [AREA]: [LIST MACHINES WITH OBSERVATIONS]. Use OSHA 1910.212 (and 1910.217 for presses), ANSI B11.19 and NFPA 79.
- Deliver: a table per machine (hazard point, current guarding, gap, OSHA reference, risk rank, recommended fix, budget class $/$$/$$$) and a top-5 priority summary for management.

## E-stop category selection
- ID: `e-stop-category-selection`
- Use when: Deciding between stop category 0 and 1 for a machine.
- Request: Recommend the emergency stop and normal stop categories (0, 1, 2) for [MACHINE] with drives [VFD/SERVO, LOAD INERTIA], hazards [LIST], vertical axes [Y/N].
- Deliver: recommended category for E-stop and for each guard stop with reasoning, required components (STO, SS1, brakes), wiring concept in words, and NFPA 79 / IEC 60204-1 references.

## Troubleshoot nuisance safety trips
- ID: `troubleshoot-nuisance-safety-trips`
- Use when: A safety system trips randomly and operators want to bypass it.
- Request: Troubleshoot intermittent safety trips on [MACHINE]: safety devices [LIST], logic [RELAY/PLC MODEL], fault codes [CODES], when it happens [CONDITIONS], wiring [DESCRIPTION], recent changes [CHANGES].
- Deliver: ranked likely causes (misalignment, cross-fault detection, EDM timing, EMI, connector wear, power dips), tests to confirm each, fixes that keep the PL intact, and a warning section on why bypassing is not acceptable.

## Machine acceptance safety section (FAT/SAT)
- ID: `machine-acceptance-safety-section-fat`
- Use when: Preparing the safety validation part of a FAT or SAT.
- Request: Write the safety validation test protocol for [MACHINE] with safety functions [LIST WITH PLr].
- Deliver: a test table per safety function (test step, method, expected result, actual, pass/fail, signature), stop time measurement procedure, fault injection tests per ISO 13849-2 for Cat 3/4 channels, electrical tests per NFPA 79 Chapter 18, and acceptance criteria.

## Quick PLr estimate
- ID: `quick-plr-est`
- Use when: Fast first-pass answer during a design meeting.
- Request: Quick estimate: hazard [HAZARD] on [MACHINE], operator exposure [HOW OFTEN], injury [WORST CREDIBLE].
- Deliver: S/F/P in one line each, PLr, the typical Category/architecture, and one sentence on what would change the answer.

## Explain the safety design to operators
- ID: `explain-safety-design-operators`
- Use when: Operators and supervisors need to understand why safeguards exist.
- Request: Explain the safeguarding on [MACHINE] to operators with no engineering background: devices [LIST], what each one protects against, what operators must never do [BYPASSES].
- Deliver: a one-page plain-language handout (short sections, bullet points, no jargon), 5 do/don't statements, and 3 quiz questions with answers.

## Modification MOC safety review
- ID: `modification-moc-safety-review`
- Use when: A machine is being modified (new speed, new tooling, robot added).
- Request: Assess safety impact of this machine modification: original configuration [DESCRIPTION], change [CHANGE], affected safety functions [LIST], new stop times [IF KNOWN].
- Deliver: an MOC safety checklist with answers, which hazards and safety functions must be re-assessed, whether safety distances change (recalculate if data given), required re-validation tests, and document updates.

## Robot cell compliance check
- ID: `robot-cell-compliance-check`
- Use when: Reviewing an industrial robot cell layout.
- Request: Review the robot cell [DESCRIPTION: ROBOT MODEL, PAYLOAD, FENCING HEIGHT/DISTANCE, ACCESS DOORS, LOAD STATIONS, COLLABORATIVE MODES] against ANSI/RIA R15.06 and ISO 10218-2 concepts.
- Deliver: compliance checklist (perimeter guarding, interlocks, safety-rated speed/zones, teach mode, restart, LOTO points), gaps with severity, and recommended fixes.

## Risk assessment spreadsheet template
- ID: `risk-assessment-spreadsheet-template`
- Use when: Standardizing risk assessments across a plant.
- Request: Build a risk assessment spreadsheet template for [COMPANY/PLANT] using [ISO 13849-1 RISK GRAPH / ANSI B11.0 MATRIX].
- Deliver: column definitions (ID, task, hazard, S, F, P, PLr, controls, residual), dropdown value lists, formulas in Excel syntax to compute PLr from S/F/P, conditional formatting rules, and one filled example row.

## Fixed guard opening check
- ID: `fixed-guard-opening-check`
- Use when: Checking whether guard mesh or openings are safe.
- Request: Check guard openings on [MACHINE]: opening sizes [LIST IN INCHES/MM], distance from opening to hazard [VALUES], guard height and distance from hazard for reach-over [VALUES].
- Deliver: a table comparing each opening to ANSI B11.19 / ISO 13857 reach-through criteria (cite table, do not reproduce it in full), pass/fail, and fixes.

## Panel nameplate and marking review
- ID: `panel-nameplate-marking-review`
- Use when: Verifying markings before shipping a panel.
- Request: Review the nameplate and markings for panel [PANEL ID]: nameplate data [PASTE], labels present [LIST]. Check NEC 409.110 / 670.3, NFPA 79 marking requirements, UL 508A, NEC 110.16 arc flash warning and ANSI Z535 signage.
- Deliver: missing/incorrect items table with the correct text to print.

## Two-hand control check
- ID: `two-hand-control-check`
- Use when: Validating two-hand control on a press or machine.
- Request: Validate the two-hand control on [MACHINE]: device type [TYPE], mounting distance from hazard [IN], machine stop time [MS], control logic [DESCRIPTION].
- Deliver: safety distance calculation (ANSI B11.19 / OSHA 1910.217 where applicable), checks for concurrent actuation (0.5 s), anti-tie-down, anti-repeat, protection against accidental actuation, and a pass/fail list.

## Machine safety report for a client
- ID: `machine-safety-report-client`
- Use when: A formal report is needed for a customer or insurer.
- Request: Write a formal machine safety assessment report for [CLIENT] covering [MACHINE LIST], findings [PASTE FIELD NOTES], standards [LIST].
- Deliver: executive summary, scope and methodology, hazard register, safety function verification table, electrical/SCCR findings, prioritized recommendations with owner and due dates, and limitations.

## Residual risk communication plan
- ID: `residual-risk-communication-plan`
- Use when: Documenting what risks remain after controls.
- Request: For [MACHINE] with residual risks [LIST], define the information for use: ANSI Z535.4 warning signs (signal word, hazard, consequence, avoidance text), manual safety sections, required training and PPE.
- Deliver: a sign schedule table (location, signal word, exact text, pictogram description), manual text, and training topics.
