# Electrical Commissioning - task templates

Method and reference data: [topics/commissioning.md](../topics/commissioning.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Write an electrical Cx plan
- ID: `write-elec-cx-plan`
- Use when: Kicking off commissioning on a project.
- Request: Write an electrical commissioning plan for [PROJECT TYPE/SIZE], systems [LIST: SWITCHGEAR, GENERATORS, ATS, UPS, LIGHTING CONTROLS, EPMS], delivery method [METHOD], OPR summary [TEXT], key dates [DATES]. Follow ASHRAE Guideline 0 phases.
- Deliver: Cx plan with scope by level L1-L5, RACI, schedule integration, test matrix, issues-log procedure, and documentation requirements.

## Review OPR and BOD
- ID: `review-opr-bod`
- Use when: Design-phase Cx review.
- Request: Review the Owner's Project Requirements [PASTE OPR] against the Basis of Design [PASTE BOD] for electrical systems. Check reliability/redundancy, expansion capacity, power quality, metering, maintainability, and code drivers.
- Deliver: comment log (ref, comment, risk, recommended resolution) and a list of OPR items with no design response.

## Design review for commissionability
- ID: `design-review-commissionability`
- Use when: Checking CDs before bid.
- Request: Perform a Cx design review of electrical drawings/specs [PASTE OR DESCRIBE] at [50%/95%] CD. Check test provisions (test points, load bank connections, bypass), sequences of operation completeness, NETA ATS requirement in 26 08 00, training and O&M requirements, labeling, and spare capacity.
- Deliver: comment log with priority and spec section references.

## Write NETA ATS acceptance scope
- ID: `write-neta-ats-acceptance-scope`
- Use when: Defining acceptance testing for new gear.
- Request: Write the acceptance testing scope (ANSI/NETA ATS-2021) for [EQUIPMENT LIST WITH RATINGS] including settings from study [STUDY REFERENCE], GFP test per NEC 230.95(C), cable tests, and reporting.
- Deliver: Section 26 08 00-style specification text with a test matrix table (equipment, tests, acceptance reference, witness).

## Pre-functional checklist
- ID: `pre-functional-checklist`
- Use when: Installation verification before start-up.
- Request: Create a pre-functional checklist for [EQUIPMENT: e.g., 480 V switchboard / ATS / UPS] covering receipt, installation, anchorage, clearances (NEC 110.26), torque marking, grounding/bonding, labeling (110.16, 110.24), phasing, controls wiring, and documentation.
- Deliver: checklist table with yes/no/N/A, evidence required, and signature blocks.

## ATS functional test script
- ID: `ats-functional-test-script`
- Use when: Proving transfer switch operation.
- Request: Write a functional performance test script for ATS [RATING, TYPE open/closed transition, BRANCH life safety/critical/equipment], generator [KW], sequences [PASTE]. Include normal-failure, timing to 10 s (NEC 700.12 / NFPA 110 Type 10 where applicable), retransfer delay, cool-down, test switch, bypass-isolation, alarms.
- Deliver: step table (step, action, expected, actual, pass/fail, initials).

## Generator load bank test procedure
- ID: `gen-load-bank-test-procedure`
- Use when: Acceptance or annual load bank.
- Request: Write a load bank test procedure for generator [KW/KVA, VOLTAGE, FUEL] per NFPA 110: connection method, steps, duration, logging every 15 min (kW, kVA, V, A, Hz, oil pressure, coolant and exhaust temperature), block-load transient test, acceptance criteria, safety.
- Deliver: procedure and blank data sheet.

## UPS functional and battery test
- ID: `ups-functional-battery-test`
- Use when: Commissioning a UPS system.
- Request: Write commissioning tests for UPS [KVA, TOPOLOGY, MODULES, BATTERY TYPE/RUNTIME]: mode transfers, no-break verification with PQ recorder, efficiency points, battery discharge to runtime per IEEE 1188/450, alarms to [EPMS/BMS].
- Deliver: test scripts, acceptance criteria table, and required test equipment list.

## Integrated systems test plan
- ID: `integrated-systems-test-plan`
- Use when: Data center or hospital IST.
- Request: Develop an integrated systems test (IST) plan for [FACILITY TYPE] with topology [SLD DESCRIPTION, REDUNDANCY], critical load [KW], load banks available [KW], BMS/EPMS [SYSTEMS].
- Deliver: readiness criteria, scenario list (utility loss, gen fail-to-start, ATS/UPS failures, recovery), success criteria per scenario, monitoring plan, MOP outline, and a timeline.

## Issues log triage
- ID: `issues-log-triage`
- Use when: Too many Cx issues before turnover.
- Request: Triage this commissioning issues log [PASTE: ID, SYSTEM, DESCRIPTION, DATE, RESPONSIBLE]. Assign severity H/M/L based on safety, function and turnover impact, identify blockers for IST/occupancy, and propose resolution owners and dates.
- Deliver: sorted log, blocker list, and a weekly burn-down target.

## Factory witness test checklist
- ID: `factory-witness-test-checklist`
- Use when: Going to the switchgear factory.
- Request: Create a factory witness test (L1) checklist for [EQUIPMENT: switchgear/paralleling gear/UPS] per submittal [KEY DATA] and spec [REQUIREMENTS]: dimensional/nameplate checks, dielectric tests, control/sequence simulation, metering, interlocks, documentation.
- Deliver: checklist with acceptance criteria and a punch list template.

## Energization plan
- ID: `energization-plan`
- Use when: First-time energization of a new service.
- Request: Write a first energization plan for new service [VOLTAGE/AMPS] and distribution [SLD SUMMARY]: prerequisites (NETA ATS complete, AHJ inspection, utility coordination), switching sequence, phasing and rotation checks, voltage verification, load pickup steps, communication, emergency response.
- Deliver: step-by-step plan with hold points and sign-offs.

## Cx specification section
- ID: `cx-spec-section`
- Use when: Adding Cx requirements to Div 26.
- Request: Write specification section 26 08 00 Commissioning of Electrical Systems for [PROJECT TYPE] in CSI 3-part format: contractor responsibilities, submittals, checklists, testing, training (hours by system [HOURS]), documentation, issues resolution, retesting costs.
- Deliver: complete 3-part spec text.

## Training plan and agenda
- ID: `training-plan-agenda`
- Use when: Owner staff need system training.
- Request: Create an O&M training plan for [SYSTEMS] for audience [OPERATORS/ELECTRICIANS/FACILITY MANAGERS], hours available [HOURS]. Include classroom and hands-on, safety (70E), normal/abnormal operations, maintenance tasks, and video recording.
- Deliver: agenda per system with learning objectives, instructor, duration, and sign-in/competency form.

## Final Cx report
- ID: `final-cx-report`
- Use when: Closing out commissioning.
- Request: Write the final electrical commissioning report for [PROJECT] from these inputs [TEST RESULTS SUMMARY, ISSUES LOG, DEFERRED TESTS, TRAINING RECORDS].
- Deliver: executive summary, systems commissioned, test results summary, open issues with plans, deferred/seasonal tests, lessons learned, and appendix index.

## Lighting controls functional test
- ID: `lighting-controls-functional-test`
- Use when: Energy code acceptance testing.
- Request: Write functional tests for lighting controls [SYSTEM TYPE, ROOM TYPES, DAYLIGHT ZONES] per [ENERGY CODE: ASHRAE 90.1 / IECC / Title 24] acceptance requirements: occupancy/vacancy sensors, time switches, daylight dimming, plug-load control.
- Deliver: test procedures per control type, sampling plan, and pass/fail criteria.

## EPMS point-to-point verification
- ID: `epms-point-point-verification`
- Use when: Monitoring system acceptance.
- Request: Create an EPMS point-to-point verification plan for [NUMBER] meters/devices, protocol [MODBUS/BACNET/IEC 61850], points list [PASTE OR DESCRIBE].
- Deliver: verification method per point type (analog, status, alarm), tolerance for analog values vs. reference meter, sampling rules, and a test record table.

## Retro-commissioning of an existing facility
- ID: `retro-commissioning-existing-facility`
- Use when: Building performs poorly; no Cx was done.
- Request: Plan electrical retro-commissioning for existing [FACILITY] with complaints [SYMPTOMS: nuisance trips, generator failures, PQ issues], documents available [LIST].
- Deliver: investigation plan, field tests and monitoring, quick-win list, recommended corrective measures with cost categories, and a schedule.

## Readiness memo before IST
- ID: `readiness-memo-before-ist`
- Use when: Go/no-go for integrated testing.
- Request: Write a go/no-go readiness memo for IST on [DATE]: completed L3/L4 status [DATA], open issues [LIST], load banks and PQ recorders [STATUS], MOP approval [STATUS], staffing [STATUS].
- Deliver: readiness checklist with status, risks of proceeding, and recommendation with conditions.

## Quick test acceptance check
- ID: `quick-test-acceptance-check`
- Use when: Field result needs instant judgment.
- Request: Quick check: during commissioning of [EQUIPMENT], test [TEST] gave [RESULT]; spec/standard requires [CRITERION].
- Deliver: pass/fail, likely cause if failed, immediate next step, and whether it blocks energization or turnover.
