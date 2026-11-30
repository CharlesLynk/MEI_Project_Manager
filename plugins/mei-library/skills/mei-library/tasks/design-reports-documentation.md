# Design Reports & Documentation - task templates

Method and reference data: [topics/design-reports-documentation.md](../topics/design-reports-documentation.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Basis of design document
- ID: `basis-design-document`
- Use when: Starting a project and documenting design criteria.
- Request: Write an electrical basis of design for [PROJECT TYPE, SIZE, LOCATION], utility [VOLTAGE, AVAILABLE FAULT], loads [SUMMARY], special systems [EMERGENCY, GENERATOR, PV, EV], owner standards [ ].
- Deliver: BOD sections (codes with editions, service, distribution concept, emergency power, grounding, lighting/controls, fire alarm, low voltage, spare capacity, assumptions, open items).

## Service load calculation
- ID: `service-load-calculation`
- Use when: Sizing a new service per NEC Article 220.
- Request: Calculate the service load for [OCCUPANCY] with [AREA FT2], lighting [W/FT2 OR SCHEDULE], receptacles [COUNT/VA], HVAC [UNITS WITH MCA], motors [LIST], kitchen [EQUIPMENT], EV chargers [ ], future growth [%].
- Deliver: NEC 220 calculation table with demand factors and code references, total demand kVA and amperes at [VOLTAGE], and recommended service size.

## Feeder and branch circuit sizing
- ID: `design-reports-feeder-branch-circuit-sizing`
- Use when: Sizing conductors and OCPDs for a list of loads.
- Request: Size conductors and OCPDs for these circuits: [TABLE: LOAD, VOLTAGE/PHASE, CONTINUOUS/NONCONTINUOUS, LENGTH, AMBIENT, CONDUCTORS IN RACEWAY].
- Deliver: table with design current (125 % continuous), OCPD, conductor size from NEC 310.16 with terminal temperature and adjustment/correction factors, EGC size (250.122), voltage drop, and notes.

## Voltage drop calculation
- ID: `design-reports-volt-drop-calculation`
- Use when: Checking long runs.
- Request: Calculate voltage drop for [CIRCUITS: VOLTAGE, PHASE, LOAD A, PF, ONE-WAY LENGTH FT, CONDUCTOR MATERIAL/SIZE, RACEWAY TYPE].
- Deliver: drop in volts and percent using both the K-factor method and the NEC Chapter 9 Table 9 (R cos + X sin) method, comparison to 3 %/5 % recommendations, and upsizing recommendations.

## Point-to-point short-circuit calculation
- ID: `point-point-short-circuit-calculation`
- Use when: Screening available fault current for equipment ratings.
- Request: Calculate available fault current using the point-to-point method from [UTILITY/TRANSFORMER: kVA, %Z, VOLTAGE, UTILITY FAULT IF KNOWN] through [FEEDERS: LENGTH, SIZE, SETS, CONDUIT TYPE] to [BUSES].
- Deliver: step-by-step f and M values per bus, fault current, motor contribution allowance, equipment AIC/SCCR comparison, and NEC 110.24 label values.

## Calculation package assembly
- ID: `calculation-package-assembly`
- Use when: Putting together calcs for permit or PE seal.
- Request: Assemble the electrical calculation package for [PROJECT] from these calcs [LIST WITH STATUS].
- Deliver: package table of contents, standard calc cover sheet (purpose, inputs, method, results, assumptions, preparer/checker/rev), missing calcs list, cross-check list between calcs and drawings, and seal-readiness checklist.

## Code compliance narrative for permit
- ID: `code-compliance-narrative-permit`
- Use when: The AHJ wants a written compliance narrative.
- Request: Write an electrical code compliance narrative for [PROJECT] under [NEC YEAR, IBC YEAR, IECC/ASHRAE 90.1 YEAR, LOCAL AMENDMENTS].
- Deliver: sections for service, distribution, grounding, emergency/standby systems, selective coordination, energy code (lighting power, controls, receptacle control), fire alarm, and a compliance matrix with code sections.

## Submittal review comments
- ID: `submittal-review-comments`
- Use when: Reviewing switchgear, panelboard or equipment submittals.
- Request: Review this electrical equipment submittal: [PASTE DATA: EQUIPMENT, RATINGS, OPTIONS, DIMENSIONS] against spec section [SECTION] and drawings [REFERENCES]. Check voltage, ampacity, AIC/SCCR vs available fault, listings, options, dimensions vs working space, metering, finishes.
- Deliver: review comments table and stamp recommendation.

## RFI response
- ID: `rfi-response`
- Use when: Answering a contractor RFI.
- Request: Respond to RFI [NUMBER]: question [PASTE], related drawings/specs [REFERENCES], field conditions [DESCRIPTION].
- Deliver: formal response (restated question, answer with code/drawing/spec references, sketch description if needed, cost/schedule impact statement, and follow-up items).

## QA/QC drawing check
- ID: `qa-qc-drawing-check`
- Use when: Checking a drawing set before issue.
- Request: Perform a QA/QC checklist review of the electrical drawing set for [PROJECT], phase [DD/CD/IFC], with sheet list [LIST] and notes [PASTE KEY DATA].
- Deliver: discipline checklist (one-line vs schedules vs plans consistency, fault labels, panel loads vs mechanical MCA/MOCP, working clearances, emergency separation, notes/legends), findings table and sign-off status.

## Quick motor feeder sizing
- ID: `quick-motor-feeder-sizing`
- Use when: Fast motor circuit sizing in a meeting.
- Request: Quick sizing: [HP] motor, [VOLTAGE/PHASE], [STARTER/VFD], service factor [ ].
- Deliver: NEC Table FLC, conductor size (125 %), branch-circuit short-circuit and ground-fault protection range (Table 430.52), overload setting basis, and EGC size in a short table.

## Panel schedule generator
- ID: `panel-schedule-gen`
- Use when: Producing panel schedules from a load list.
- Request: Create a panel schedule for panel [NAME, VOLTAGE, MAIN/MLO, BUS RATING, AIC] with circuits [LIST: LOAD, VA, POLES, TYPE].
- Deliver: balanced circuit arrangement by phase, schedule table, connected and demand load per phase and total, % phase imbalance, spare/space count, and feeder recommendation.

## Electrical specification editing
- ID: `elec-spec-editing`
- Use when: Adapting master specs to a project.
- Request: Edit specification section [SECTION NUMBER/TITLE] for [PROJECT: TYPE, VOLTAGE, OWNER STANDARDS, MANUFACTURERS]. Here is the master text: [PASTE].
- Deliver: edited section with deletions/insertions marked, coordination notes with drawings, and a list of items requiring owner decision.

## Generator sizing report
- ID: `design-reports-gen-sizing-report`
- Use when: Selecting a standby generator and documenting it.
- Request: Size a standby generator for [LOADS: EMERGENCY/LEGALLY REQUIRED/OPTIONAL WITH kW, MOTORS WITH HP AND STARTING METHOD, NONLINEAR LOADS], step loading [ATS SEQUENCE], allowable voltage dip [%], site [ALTITUDE, AMBIENT].
- Deliver: load table, step loading analysis, motor starting kVA, derating, recommended kW/kVA rating, and NEC 700/701/702 and NFPA 110 notes.

## Design report for client
- ID: `design-report-client`
- Use when: Issuing a design phase report.
- Request: Write the [SD/DD/CD] electrical design report for [CLIENT/PROJECT] from these inputs [PASTE LOADS, CALC RESULTS, DECISIONS, OPEN ITEMS].
- Deliver: executive summary, design criteria, system descriptions, calculation summaries, cost-impacting decisions, risks, open items with owners, and revision history.

## Selective coordination compliance
- ID: `selective-coord-compliance`
- Use when: Emergency/legally required systems require selectivity.
- Request: Evaluate selective coordination for [SYSTEM: EMERGENCY/LEGALLY REQUIRED/ELEVATOR/HEALTHCARE ESSENTIAL] with devices [LIST: TYPE, RATING, SETTINGS] and fault currents [BY BUS].
- Deliver: requirement source (NEC 700.32/701.32/620.62/517.31(G)), coordination method (manufacturer tables, TCC), pass/fail per device pair, and design changes.

## Drawing index and sheet list
- ID: `drawing-index-sheet-list`
- Use when: Setting up a new drawing set.
- Request: Create the electrical drawing index for [PROJECT: BUILDINGS, FLOORS, SYSTEMS].
- Deliver: sheet numbering scheme (E0-E8 or client standard), sheet titles, scale guidance, which content goes on each sheet, and a legend/abbreviation list starter.

## Grounding design report
- ID: `design-reports-grounding-design-report`
- Use when: Documenting the grounding and bonding system.
- Request: Write the grounding and bonding design section for [FACILITY: SERVICE, SEPARATELY DERIVED SYSTEMS, GENERATORS, STRUCTURE STEEL, LPS, TELECOM].
- Deliver: system description, GEC/EGC/bonding jumper sizes with NEC 250 tables cited, electrode system, SDS grounding, testing requirements (IEEE 81) and a details list.

## Change order impact assessment
- ID: `change-order-impact-assessment`
- Use when: Evaluating a design change late in the project.
- Request: Assess the electrical impact of this change: [CHANGE DESCRIPTION, e.g. added 300 kW chiller]. Existing design [SERVICE, PANELS, FEEDERS, GENERATOR].
- Deliver: affected calcs (load, fault, coordination, arc flash, voltage drop), equipment changes, drawing/spec revisions list, cost and schedule impact categories, and a memo to the owner.

## Closeout documentation package
- ID: `closeout-documentation-package`
- Use when: Preparing turnover documents at project end.
- Request: List and organize the electrical closeout package for [PROJECT].
- Deliver: required documents (as-builts, O&M manuals, test reports per NETA ATS, studies and labels, warranties, training records, spare parts, fire alarm record of completion), responsible party, format, and acceptance checklist.
