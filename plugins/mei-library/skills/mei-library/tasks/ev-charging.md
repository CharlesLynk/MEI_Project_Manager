# EV Charging Infrastructure - task templates

Method and reference data: [topics/ev-charging.md](../topics/ev-charging.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Plan charging for a workplace
- ID: `plan-charging-workplace`
- Use when: Sizing Level 2 chargers for employees.
- Request: Plan EV charging for a workplace with [N] employees, expected EV adoption [% NOW / % IN 5 YRS], average commute [MILES], dwell [HOURS], parking [SPACES/LAYOUT], service [V/A, 12-MONTH PEAK KW].
- Deliver: port count now and future, charger power level, managed charging approach, electrical capacity needed, phasing plan, and rough cost.

## NEC 625 branch and feeder sizing
- ID: `nec-625-branch-feeder-sizing`
- Use when: Preparing the electrical design for EVSE.
- Request: Size branch circuits and feeders per NEC [EDITION] for EVSE [MODEL, MAX CURRENT, VOLTAGE, QUANTITY], run lengths [FT], panel [RATING], existing demand [KW FROM 12-MONTH DATA]. Apply 625.40, 625.41, 625.42, 220.57 and 220.87.
- Deliver: circuit table (EVSE, current, 125%, OCPD, conductor, Vd %), feeder/service calc, and whether an EMS is needed.

## Service capacity check with EMS
- ID: `service-capacity-check-ems`
- Use when: Avoiding a costly service upgrade.
- Request: Determine whether [N] EVSE at [KW EACH] fit on existing service [V/A] with 12-month peak [KW]. Compare unmanaged vs. energy-management-limited design per 625.42 and 750 (or Article 130 in 2026 NEC).
- Deliver: capacity calculation both ways, the maximum EMS setpoint that fits, expected charging performance at that setpoint, and documentation the AHJ needs.

## Fleet depot charging plan
- ID: `fleet-depot-charging-plan`
- Use when: Electrifying vans, buses or trucks.
- Request: Design depot charging for fleet [VEHICLE TYPES, QUANTITY, BATTERY KWH, KWH/MI, DAILY MILES, RETURN AND DEPARTURE TIMES].
- Deliver: daily energy per vehicle, required charging window and kW, charger mix (L2/DC), port count, aggregate site peak with smart scheduling, utility service size, demand-charge estimate, and phasing.

## DC fast charging site design
- ID: `dc-fast-charging-site-design`
- Use when: Building a public fast-charging station.
- Request: Conceptually design a DCFC station at [SITE] with [N] dispensers at [KW], expected sessions [PER DAY], utility service [AVAILABLE KV/KVA], site plan [DESCRIPTION].
- Deliver: power architecture (all-in-one vs. power cabinet + dispensers), transformer and switchgear sizing, single-line description, civil items, demand-charge estimate, and utilization break-even.

## NEVI compliance checklist
- ID: `nevi-compliance-checklist`
- Use when: Applying for or building a NEVI-funded site.
- Request: Check a proposed corridor station [DESIGN: PORTS, CONNECTORS, POWER PER PORT, PAYMENT, NETWORK/OCPP, LOCATION RELATIVE TO CORRIDOR] against 23 CFR 680 and state DOT requirements [STATE].
- Deliver: compliance matrix (requirement, design, status, fix), uptime/reporting obligations, workforce requirements, and accessibility items.

## Demand charge impact analysis
- ID: `demand-charge-impact-analysis`
- Use when: Estimating the true cost per kWh for fast charging.
- Request: Analyze demand charges for [N] DCFC at [KW] on tariff [DEMAND $/KW, ENERGY $/KWH, TOU, EV RATE OPTIONS] with utilization scenarios [SESSIONS/DAY, KWH/SESSION].
- Deliver: monthly bill per scenario, effective $/kWh, break-even utilization, and mitigation (power caps, EV rate, BESS buffer) with savings.

## Multifamily EV-ready design
- ID: `multifamily-ev-ready-design`
- Use when: Meeting code or offering charging in apartments.
- Request: Design EV charging for a multifamily building with [N] units, [N] parking spaces, local EV-ready ordinance [REQUIREMENT: % EV-CAPABLE / EV-READY / EVSE-INSTALLED], service [DETAILS].
- Deliver: space-by-space strategy, load management approach, panel and conduit provisions, metering/billing options for residents, and cost per space.

## Charger vendor comparison
- ID: `charger-vendor-comparison`
- Use when: Selecting EVSE hardware and software.
- Request: Compare EVSE offers [VENDOR A/B/C: POWER, CONNECTORS J1772/CCS1/J3400, LISTINGS UL 2594/2202, OCPP VERSION, ISO 15118, LOAD MANAGEMENT, PAYMENT, WARRANTY/UPTIME SLA, NETWORK FEES, PRICE].
- Deliver: normalized 10-year cost per port, feature compliance table, risks (vendor lock-in, network sunset), and recommendation.

## Quick charging time estimate
- ID: `quick-charging-time-est`
- Use when: Someone asks how long a charge takes.
- Request: Quick estimate: vehicle [BATTERY KWH, MAX AC KW, DC CURVE IF KNOWN], from [SOC %] to [SOC %] on charger [LEVEL, V, A OR KW].
- Deliver: time to charge, miles of range added per hour, and the limiting factor (vehicle onboard charger, EVSE, or DC taper).

## Troubleshoot charger faults
- ID: `troubleshoot-charger-faults`
- Use when: EVSE trips, fails to start or charges slowly.
- Request: Troubleshoot EVSE [MODEL] symptoms [GFCI TRIPS/NO START/SLOW CHARGING/COMMUNICATION LOSS], installation [CIRCUIT, BREAKER, WIRE, GROUNDING, LENGTH], measurements [VOLTAGE AT EVSE UNDER LOAD, LOGS].
- Deliver: ranked causes with checks (supply voltage drop, grounding, pilot signal, EMS limits, network/OCPP), test sequence, and fixes.

## Utility make-ready coordination
- ID: `utility-make-ready-coord`
- Use when: Engaging the utility for service and incentives.
- Request: Prepare a utility coordination package for EV charging at [SITE] with added load [KW], requested service [V/A/KVA], program [UTILITY MAKE-READY PROGRAM NAME].
- Deliver: load letter content, one-line and site plan notes, timeline with transformer/switchgear lead times, cost split between utility and customer, and questions to ask the utility.

## Add solar and storage to an EV site
- ID: `add-solar-storage-ev-site`
- Use when: Reducing grid demand at a charging hub.
- Request: Evaluate adding PV [KWDC] and BESS [KW/KWH] to a charging site with load profile [HOURLY KW], tariff [DETAILS], interconnection limit [KW].
- Deliver: peak demand reduction, energy cost savings, sizing trade-offs, interconnection approach, and a summary of whether the combination improves site economics.

## Accessibility and site layout review
- ID: `accessibility-site-layout-review`
- Use when: Checking ADA and usability of the parking layout.
- Request: Review an EV site layout [DESCRIPTION OR DIMENSIONS: SPACES, ACCESS AISLES, DISPENSER LOCATIONS, CABLE REACH, CURBS] for accessibility per ADA and US Access Board EV charging guidance and practical usability.
- Deliver: findings (item, issue, recommendation), number of accessible spaces needed, and equipment protection (bollards, wheel stops) recommendations.

## Specification for EVSE installation
- ID: `spec-evse-installation`
- Use when: Writing the electrical spec section.
- Request: Write a construction specification section for EV charging equipment at [PROJECT], including EVSE type [L2/DCFC], quantity [N], power [KW], network [OCPP], mounting [PEDESTAL/WALL], environment [NEMA RATING].
- Deliver: CSI-style section (general, products, execution) with listings, submittals, warranty, testing, commissioning, and training requirements.

## Client presentation on EV program
- ID: `client-presentation-on-ev-program`
- Use when: Pitching EV charging to a property owner.
- Request: Prepare a client explanation for [PROPERTY TYPE] on installing [N] chargers: costs [$], incentives [LIST], revenue model [FREE/PAID $/KWH OR $/HR], operating costs [ENERGY, DEMAND, NETWORK FEES], electrical upgrades needed [DESCRIPTION].
- Deliver: plain-language summary, simple 10-year cash flow table, and key decisions for the owner.

## Bidirectional charging (V2B/V2G) feasibility
- ID: `bidirectional-charging-v2b-v2g-feasibility`
- Use when: Considering vehicles as grid resources.
- Request: Assess V2B/V2G for [FLEET/SCHOOL BUSES/HOMES] with vehicles [MODEL, BIDIRECTIONAL CAPABILITY], chargers [UL 9741 MODEL], utility [PROGRAM/INTERCONNECTION RULES], use case [BACKUP/DEMAND REDUCTION/EXPORT].
- Deliver: technical requirements (705, IEEE 1547, UL 1741 SB), interconnection process, energy available per event, battery warranty implications, and value estimate.

## Build an EV load spreadsheet
- ID: `build-ev-load-spreadsheet`
- Use when: You need a reusable load and port calculator.
- Request: Design a spreadsheet to compute EV charging load: inputs [VEHICLES, MILES/DAY, KWH/MI, DWELL, CHARGER KW, VOLTAGE, EMS CAP, EXISTING PEAK].
- Deliver: tab layout, Excel formulas (daily kWh, ports needed, 220.57 load, 125% sizing, feeder current, service check, demand $), and a test case with expected outputs.

## Grant application technical narrative
- ID: `grant-application-technical-narrative`
- Use when: Applying for state or federal charging funds.
- Request: Write the technical narrative for a charging grant application for [PROJECT: LOCATION, PORTS, POWER, SITE HOST], program [NAME, SCORING CRITERIA].
- Deliver: project description, site readiness evidence, electrical design summary, utility coordination status, uptime/O&M plan, data reporting plan, and schedule milestones.

## Voltage drop and long-run design for parking lots
- ID: `volt-drop-long-run-design`
- Use when: Chargers are far from the electrical room.
- Request: Design feeders for EVSE located [DISTANCE FT] from the panel: EVSE [N x A at V], conductor options [CU/AL], conduit route [UNDERGROUND/SURFACE].
- Deliver: voltage drop for each option, recommended feeder to a local subpanel vs. individual home runs, conductor and conduit sizes, and cost comparison.
