# Low-Voltage Design - task templates

Method and reference data: [topics/low-voltage-design.md](../topics/low-voltage-design.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Design a complete LV distribution
- ID: `lvdesign`
- Use when: Starting the one-line for a new building or plant area.
- Request: Design the low-voltage distribution for [PROJECT TYPE], [AREA FT2], service [VOLTAGE/PHASE], available utility fault current [KA], NEC edition [2020/2023/2026]. Loads: [LOAD LIST WITH KVA/HP, CONTINUOUS Y/N]. Panel locations and distances: [LIST].
- Deliver: a one-line description (service, main, distribution, transformers, panels), load summary table with NEC demand factors, feeder schedule (OCPD, sets x size, EGC, conduit, length, VD%), equipment AIC/SCCR table, and an assumptions list.

## Size a single feeder
- ID: `feeder`
- Use when: You need breaker, wire, EGC and conduit for one feeder.
- Request: Size a feeder: [CONTINUOUS KVA] continuous + [NON-CONTINUOUS KVA] non-continuous, [VOLTAGE] [PHASE], [LENGTH FT] one-way, [CU/AL] [INSULATION] in [RACEWAY], ambient [TEMP], [N] current-carrying conductors, terminals rated [60/75 C].
- Deliver: step-by-step calc (design current, OCPD per 215.3, conductor per 215.2 and 110.14(C), derating, voltage drop, EGC per 250.122, conduit fill), with NEC references on each line and the final callout.

## Review a consultant's one-line
- ID: `oneline`
- Use when: Checking someone else's LV one-line before issue.
- Request: Review this LV one-line/feeder schedule: [PASTE ONE-LINE DESCRIPTION OR TABLE]. Code [NEC EDITION], available fault [KA]. Check OCPD vs conductor ampacity, 125% continuous, terminal ratings, derating, EGC sizing and upsizing for VD, transformer primary/secondary protection (240.21(C), 450.3(B)), AIC/SCCR, GFPE (230.95), 240.87.
- Deliver: findings table (item, issue, NEC reference, severity, correction) and a prioritized fix list.

## Build a panel schedule
- ID: `build-panel-schedule`
- Use when: Turning a load list into a balanced panel schedule.
- Request: Build a panel schedule for panel [NAME], [VOLTAGE] [PHASE] [WIRES], bus [A], main [MLO/MCB A], AIC [KA]. Loads: [LIST: DESCRIPTION, VA, VOLTAGE, POLES, CONTINUOUS Y/N].
- Deliver: a circuit-by-circuit table (ckt, description, VA, breaker, wire, phase A/B/C), phase totals and imbalance %, connected and demand load per NEC 220, feeder design current, and at least 20% spare spaces.

## Quick service size estimate
- ID: `quick-service-size-est`
- Use when: Early-phase utility service request.
- Request: Quick estimate of service size for [BUILDING TYPE], [AREA FT2], [VOLTAGE], major equipment [HVAC TONS / ELEVATORS / KITCHEN / EV PORTS].
- Deliver: estimated demand kVA using typical W/ft2 densities and NEC 220 factors, design amps, recommended service rating, and a one-paragraph caveat on what could change it.

## Select system voltage
- ID: `select-system-volt`
- Use when: Choosing between 480Y/277 V and 208Y/120 V.
- Request: Compare 480Y/277 V vs 208Y/120 V distribution for [PROJECT DESCRIPTION] with loads [SUMMARY: LIGHTING, RECEPTACLES, HVAC, MOTORS] and building size [FT2/FLOORS].
- Deliver: comparison table (feeder sizes, copper weight, transformer count, voltage drop, equipment availability, fault levels, first cost, energy losses), and a recommendation with rationale.

## Add load to an existing panel
- ID: `add-load-existing-panel`
- Use when: Tenant improvement or new equipment on existing service.
- Request: Check if existing [PANEL/SERVICE] rated [A] at [VOLTAGE] can take new load [DESCRIPTION, KVA]. Existing data: [12-MONTH PEAK DEMAND KW OR 30-DAY RECORDING / PANEL SCHEDULE].
- Deliver: NEC 220.87 calculation (peak x 125% + new load), remaining capacity, feeder and breaker check, space availability, and a go / no-go with required upgrades.

## Code compliance check of a branch circuit
- ID: `code-compliance-check-branch-circuit`
- Use when: Verifying a branch circuit against NEC rules.
- Request: Check NEC [EDITION] compliance for this branch circuit: load [DESCRIPTION, VA, CONTINUOUS Y/N], breaker [A], conductor [SIZE, MATERIAL, INSULATION], location [DWELLING/COMMERCIAL, ROOM TYPE], length [FT].
- Deliver: checklist covering 210.19, 210.20, 240.4(D), 110.14(C), GFCI 210.8, AFCI 210.12, voltage drop, EGC, and box/receptacle rating, each marked pass/fail with reference.

## Transformer step-down sizing
- ID: `xfmr-step-down-sizing`
- Use when: Adding a dry-type 480-208Y/120 V transformer.
- Request: Size a step-down transformer from [PRIMARY V] to [SECONDARY V] for loads [LIST OR KVA], nonlinear content [%], growth [%].
- Deliver: kVA selection, K-factor recommendation, primary and secondary OCPD per 450.3(B), primary and secondary conductors per 240.21(C) tap rules, system bonding jumper and GEC per 250.30/250.66, secondary fault current estimate.

## Voltage drop study for long runs
- ID: `vdrop`
- Use when: Many long feeders/branches need VD verification.
- Request: Run a voltage drop study for these circuits: [TABLE: CIRCUIT, V, PHASE, LOAD A, PF, LENGTH FT, SIZE, MATERIAL, RACEWAY]. Use NEC Chapter 9 Table 9 effective Z where PF < 1 and large conductors.
- Deliver: table with VD volts and % per circuit, cumulative feeder + branch %, circuits exceeding 3%/5%, and upsizing recommendations with EGC upsizing per 250.122(B).

## Spreadsheet-ready feeder schedule
- ID: `spreadsheet-ready-feeder-schedule`
- Use when: You need a table to paste into Excel.
- Request: Convert these feeders [LIST] into a spreadsheet-ready feeder schedule.
- Deliver: a CSV-formatted table with columns Feeder ID, From, To, Voltage, Phase, Load kVA, Design A, OCPD A, Sets, Phase Size, Neutral Size, EGC Size, Material, Insulation, Conduit Size, Length ft, VD %, plus a second block listing the Excel formulas for design current and voltage drop.

## Value-engineer LV distribution
- ID: `value-engineer-lv-dist`
- Use when: Budget is over and you need savings without code risk.
- Request: Value-engineer this LV design: [ONE-LINE / FEEDER SCHEDULE SUMMARY], budget gap [$ OR %]. Consider aluminum feeders, energy-code-based lighting load (220.12(B)), demand factors, panel consolidation, busway vs cable, transformer locations, 100%-rated breakers.
- Deliver: options table (change, estimated savings, technical risk, code reference, impact on future capacity) and the recommended package.

## Explain the design to a client
- ID: `explain-design-client`
- Use when: An owner needs a plain-language summary.
- Request: Explain this electrical distribution design to a non-technical owner: [DESIGN SUMMARY]. Cover what the service size means, why panels and transformers are where they are, spare capacity, what drives cost, and what future additions it allows.
- Deliver: a one-page plain-English summary with a short glossary and 3 decisions the owner must make.

## Review a switchboard submittal
- ID: `review-switchboard-submittal`
- Use when: Vendor shop drawings arrived for approval.
- Request: Review this switchboard/panelboard submittal: [PASTE KEY DATA: BUS RATING, MAIN, FEEDER BREAKERS, AIC, SERIES RATINGS, ENCLOSURE, DIMENSIONS] against the design [DESIGN REQUIREMENTS].
- Deliver: compliance table (item, specified, submitted, comply Y/N, comment), list of exceptions, and an action stamp recommendation (No Exceptions / Make Corrections Noted / Revise and Resubmit).

## Troubleshoot nuisance tripping
- ID: `troubleshoot-nuisance-tripping`
- Use when: A breaker trips repeatedly.
- Request: Troubleshoot nuisance tripping: breaker [TYPE, A, TRIP UNIT], circuit serves [LOADS], trips when [CONDITION/TIME], measured currents [VALUES], conductor [SIZE], GFCI/AFCI/GFP [Y/N].
- Deliver: ranked likely causes (overload, inrush, harmonics/neutral heating, ground fault, loose termination, wrong device), field tests to confirm each, and corrective actions.

## Write a design basis memo
- ID: `write-design-basis-memo`
- Use when: Documenting LV design criteria for the team.
- Request: Write an electrical design basis memo for [PROJECT] covering codes [NEC/LOCAL], service [VOLTAGE/AMPS], voltage drop criteria, spare capacity, conductor material, wiring methods, derating approach, equipment ratings, metering, GFPE/240.87 strategy, labeling.
- Deliver: a structured memo with numbered criteria the design team can follow and a table of owner standards to confirm.

## Neutral sizing with harmonics
- ID: `neutral-sizing-harmonics`
- Use when: Heavy nonlinear loads on a 4-wire feeder.
- Request: Determine neutral sizing for a 208Y/120 V feeder serving [LOAD TYPES: IT, LED DRIVERS, VFD] totaling [KVA], estimated third-harmonic content [%].
- Deliver: neutral current estimate, whether the neutral counts as current-carrying (310.15(E)), derating impact, recommended neutral size (100% or 200%), and transformer K-factor advice.

## Working space and room layout check
- ID: `working-space-room-layout-check`
- Use when: Validating an electrical room on architectural plans.
- Request: Check this electrical room layout: room [L x W x H], equipment [LIST WITH DIMENSIONS, VOLTAGE, AMPS], door locations [DESCRIPTION].
- Deliver: NEC 110.26 checks (depth by condition, width, height, dedicated space, two entrances for >= 1200 A, panic hardware, illumination), a pass/fail table, and a revised layout suggestion in text.

## Answer an RFI
- ID: `answer-rfi`
- Use when: Contractor asks a design question during construction.
- Request: Draft a response to this contractor RFI: [PASTE RFI]. Relevant design info: [DRAWING/SPEC EXCERPT]. Code [NEC EDITION].
- Deliver: a concise RFI response (answer, technical justification with NEC references, any drawing revision required, cost/schedule impact flag) in a format ready to send.

## QA checklist before issue
- ID: `qaqc`
- Use when: Final self-check of an LV drawing set.
- Request: Generate a QA/QC checklist for an LV power drawing set for [PROJECT TYPE] under NEC [EDITION]: one-line, panel schedules, feeder schedule, plans, details, specifications.
- Deliver: a checklist grouped by sheet type with 40+ check items, each with the code or standard reference, and a column for reviewer initials.
