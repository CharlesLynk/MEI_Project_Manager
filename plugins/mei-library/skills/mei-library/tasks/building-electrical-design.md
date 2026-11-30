# Building Electrical Design - task templates

Method and reference data: [topics/building-electrical-design.md](../topics/building-electrical-design.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Building service load calculation
- ID: `building-service-load-calculation`
- Use when: Sizing the service for a new commercial building.
- Request: Perform an NEC [EDITION] service load calculation for [OCCUPANCY], [AREA FT2], [VOLTAGE]. Loads: lighting [ACTUAL W OR TABLE 220.12], receptacles [COUNT OR UNKNOWN], HVAC [SCHEDULE WITH MCA], elevators [HP], kitchen [EQUIPMENT], EV [PORTS, KW], misc [LIST].
- Deliver: Article 220 calculation table (connected, demand factor, demand kVA, reference), service amps, recommended service rating with spare capacity, and GFPE/240.87 implications.

## Multifamily load calculation
- ID: `multifamily-load-calculation`
- Use when: Apartment building service and meter center sizing.
- Request: Calculate the service for a multifamily building with [N] units [UNIT TYPES WITH FT2, APPLIANCES, HEATING/COOLING], house loads [LIST], EV parking [PORTS], voltage [208Y/120 or 120/240].
- Deliver: per-unit load (220.82 or standard), building calculation by 220.84 optional method with Table 220.84 demand factor, house load, total service amps, meter center configuration, and unit feeder sizes.

## Emergency and standby power design
- ID: `emergency-standby-power-design`
- Use when: Defining 700/701/702 systems for a building.
- Request: Design emergency and standby systems for [BUILDING TYPE] with life safety loads [LIST], legally required loads [LIST], optional loads [LIST], code basis [NEC, NFPA 101, NFPA 110, IBC EDITIONS].
- Deliver: load segregation by NEC 700/701/702, ATS list with transfer times, wiring separation and fire-rating requirements, selective coordination scope, and a one-line description.

## Generator sizing
- ID: `gen-sizing`
- Use when: Selecting a standby generator kW.
- Request: Size a standby generator for loads [TABLE: LOAD, KW, KVA, MOTOR HP, STARTING METHOD, NONLINEAR Y/N], load steps [SEQUENCE], allowable voltage dip [%], altitude [FT], ambient [TEMP], fuel [DIESEL/NG].
- Deliver: step-by-step running kW and starting kVA per step, alternator oversizing for nonlinear loads, recommended kW rating, NFPA 110 level/class/type, and fuel tank size for [HOURS].

## EV charging infrastructure
- ID: `ev-charging-infrastructure`
- Use when: Adding EV chargers to a building or garage.
- Request: Design EV charging for [NUMBER] ports at [LEVEL 2 KW / DCFC KW] in [LOCATION], existing service [A, V] with peak demand [KW].
- Deliver: NEC 625 and 220.57 load, option with and without an energy management system (625.42/750.30), service/feeder upgrade needs, branch circuit sizing (125% continuous), GFCI/protection, and a phased plan.

## PV interconnection on a building service
- ID: `pv-interconnection-on-building-service`
- Use when: Connecting rooftop solar to the service.
- Request: Determine the PV interconnection for a [KW AC] inverter system on a [BUS A / MAIN A] [VOLTAGE] service.
- Deliver: NEC 705.11 supply-side vs 705.12 load-side options, 120% busbar rule calculation, breaker position requirements, rapid shutdown (690.12) and disconnect/labeling notes, and recommended option.

## GFCI/AFCI requirements check
- ID: `gfci-afci-reqs-check`
- Use when: Verifying GFCI and AFCI coverage on plans.
- Request: Check GFCI and AFCI requirements under NEC [EDITION] for this space list: [ROOMS/AREAS WITH OCCUPANCY TYPE, RECEPTACLE VOLTAGES AND AMPERES, EQUIPMENT].
- Deliver: table (location, receptacle/outlet, GFCI required Y/N and section 210.8(A)/(B)/(D)/(F), AFCI required Y/N per 210.12), and notes on 2023 expansions to 250 V receptacles.

## Energy code electrical compliance
- ID: `energy-code-elec-compliance`
- Use when: Preparing COMcheck-style documentation.
- Request: Prepare electrical energy code compliance for [BUILDING] under [ASHRAE 90.1 EDITION / IECC EDITION]: lighting [SPACE TYPES, AREAS, INSTALLED W], receptacles [AREAS], metering [BUILDING SIZE].
- Deliver: LPD compliance table, required controls by space, automatic receptacle control locations, energy monitoring requirements, and a checklist for drawings and specs.

## Electrical room sizing for architects
- ID: `elec-room-sizing-architects`
- Use when: Early coordination of space needs.
- Request: Provide electrical space requirements for [BUILDING TYPE, FT2, FLOORS] with service [A, V], generator [KW], and distribution concept [DESCRIPTION].
- Deliver: room-by-room list (main electrical, floor closets, generator, ATS, telecom) with approximate dimensions, working clearances (110.26), door requirements, fire ratings, ventilation, and stacking guidance.

## Review a building electrical drawing set
- ID: `review-building-elec-drawing-set`
- Use when: Peer review of permit drawings.
- Request: Peer-review this building electrical package summary: [ONE-LINE, LOAD CALC, PANEL SCHEDULES, EMERGENCY DESIGN, LIGHTING PLANS EXCERPTS]. Code basis [NEC, NFPA 101, ENERGY CODE].
- Deliver: comment table (sheet, issue, code reference, severity, recommended fix) and a list of missing items before permit submittal.

## Fire pump electrical design
- ID: `fire-pump-elec-design`
- Use when: Designing power to a fire pump.
- Request: Design the fire pump electrical service for a [HP] [V] fire pump, power source [UTILITY TAP/GENERATOR/BOTH], distance [FT].
- Deliver: NEC 695 requirements (supply arrangement, OCPD sized for locked-rotor current, conductor sizing, voltage drop at start <= 15%, routing protection), transfer switch, generator sizing impact, and a compliance checklist.

## Respond to plan review comments
- ID: `respond-plan-review-comments`
- Use when: The AHJ returned electrical comments.
- Request: Draft responses to these AHJ plan review comments: [PASTE COMMENTS]. Project data: [RELEVANT DESIGN INFO]. Code [EDITIONS].
- Deliver: response letter table (comment #, response, code reference, sheet revised) with professional, concise wording and a list of drawing changes required.

## Explain service sizing to an owner
- ID: `explain-service-sizing-owner`
- Use when: Owner questions why the service is so large.
- Request: Explain to the owner why the service for [BUILDING] is [A AT V], based on load calc [SUMMARY].
- Deliver: plain-language explanation of NEC demand calculations vs actual metered use, cost of downsizing risk, utility charges, future growth, and options (energy-code-based calc, load management) with pros/cons.

## Value-engineer building electrical
- ID: `value-engineer-building-elec`
- Use when: Budget reduction exercise on a building.
- Request: Propose value engineering for [BUILDING] electrical scope [SUMMARY, BUDGET GAP]. Consider service size via 220.12(B)/220.87, aluminum feeders, MC cable vs conduit where allowed, panel consolidation, generator size, lighting fixture types, controls approach.
- Deliver: options table (description, estimated savings, code check, risk, owner impact) and a recommended package.

## ATS and generator submittal review
- ID: `ats-gen-submittal-review`
- Use when: Checking vendor emergency equipment data.
- Request: Review this generator and ATS submittal: [KEY DATA: KW, ALTERNATOR, VOLTAGE DIP CURVES, ATS RATINGS, WCR, POLES, TRANSITION TYPE] against design [REQUIREMENTS: LOADS, NEC 700/701/702, NFPA 110].
- Deliver: compliance table, ATS withstand/closing rating vs available fault, neutral switching (3- vs 4-pole) check vs grounding, and approval recommendation.

## Healthcare essential electrical system
- ID: `healthcare-essential-elec-system`
- Use when: Designing hospital or clinic power.
- Request: Design the essential electrical system for a [HOSPITAL/AMBULATORY/NURSING] facility per NFPA 99 and NEC 517: categories of care spaces [LIST], loads [LIST], generator [KW].
- Deliver: branch assignment (life safety, critical, equipment), transfer switch arrangement, receptacle requirements by care category, grounding (517.13), selective coordination, and a one-line description.

## Load summary spreadsheet
- ID: `load-summary-spreadsheet`
- Use when: Need a calc table for Excel.
- Request: Turn this load data [LIST] into a spreadsheet-ready NEC load calculation.
- Deliver: CSV block with columns Category, Description, Quantity, Unit VA, Connected VA, Continuous (Y/N), Demand factor, Demand VA, NEC reference; followed by the Excel formulas for demand totals, design amps (3ph), and service size selection.

## Tenant fit-out power check
- ID: `tenant-fit-out-power-check`
- Use when: New tenant on an existing floor.
- Request: Evaluate electrical for a tenant fit-out: floor area [FT2], tenant use [TYPE], loads [LIST], existing floor panel(s) [RATINGS, SCHEDULES OR METERED DATA], building riser capacity [A].
- Deliver: added demand, panel capacity check (220.87 where data exists), new panel/transformer needs, energy code controls, and a scope narrative for the bid set.

## Quick generator size estimate
- ID: `quick-gen-size-est`
- Use when: Fast budget number for standby power.
- Request: Quick estimate of generator size for [BUILDING TYPE], [FT2], backed-up loads [LIFE SAFETY ONLY / LIFE SAFETY + HVAC / WHOLE BUILDING], largest motor [HP].
- Deliver: estimated kW range, likely limiting factor (running kW vs motor starting), fuel type recommendation, and a 3-line caveat.

## Electrical narrative for design phase
- ID: `elec-narrative-design-phase`
- Use when: Writing the SD/DD electrical narrative.
- Request: Write the electrical systems narrative for [PROJECT, PHASE SD/DD] covering codes, service, distribution, emergency/standby, lighting and controls, grounding, EV, PV readiness, fire alarm interface, and spare capacity.
- Deliver: a structured narrative (headings and bullets) suitable for an owner/architect package, with open questions at the end.
