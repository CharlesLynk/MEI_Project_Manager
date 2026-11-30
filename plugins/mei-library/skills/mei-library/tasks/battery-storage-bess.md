# Battery Energy Storage Systems (BESS) - task templates

Method and reference data: [topics/battery-storage-bess.md](../topics/battery-storage-bess.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Size a battery for peak shaving
- ID: `size-battery-peak-shaving`
- Use when: Reducing demand charges at a C&I site.
- Request: Size a BESS for peak shaving using 15-min interval data [FILE OR SUMMARY: MONTHLY PEAKS, LOAD SHAPES], tariff [DEMAND $/KW, RATCHET, TOU], target threshold options [KW LIST], chemistry [LFP/OTHER], RTE [%], EOL SOH [%].
- Deliver: kW and kWh needed per threshold, recommended rating (BOL and EOL usable), annual demand savings with a realistic performance derate, and the sizing table.

## Residential backup battery sizing
- ID: `residential-backup-battery-sizing`
- Use when: A homeowner wants outage backup.
- Request: Size a home battery for backup of [CRITICAL LOADS WITH W AND HOURS/DAY], outage duration target [HOURS/DAYS], existing PV [KWDC] if any, largest motor loads [WELL PUMP/AC WITH LRA], service [MAIN/BUSBAR].
- Deliver: daily critical kWh, kW continuous and surge needs, number of battery units, whether whole-home or partial backup is feasible, and the NFPA 855/IRC location limits for the chosen size.

## NFPA 855 / IFC 1207 siting review
- ID: `nfpa-855-ifc-1207-siting`
- Use when: Checking a BESS layout against fire codes.
- Request: Review BESS siting for [INDOOR ROOM/OUTDOOR CONTAINER/RESIDENTIAL GARAGE]: units [MODEL, KWH EACH, QUANTITY], UL 9540 listing [Y/N], UL 9540A report [SUMMARY], spacing [FT], distances to buildings/lot lines/egress [FT], fire protection [DETECTION/SUPPRESSION/EXPLOSION CONTROL], adopted code [NFPA 855 EDITION / IFC EDITION].
- Deliver: compliance checklist with section references, gaps, and what documentation (HMA, ERP, commissioning plan) the AHJ will request.

## AC-coupled vs DC-coupled comparison
- ID: `ac-coupled-vs-dc-coupled`
- Use when: Choosing a configuration with solar.
- Request: Compare AC- and DC-coupled storage for a [KWDC/KWAC] PV system with [KW/KWH] battery, goals [CLIPPING CAPTURE/BACKUP/TOU/EXPORT LIMIT], existing equipment [DESCRIPTION].
- Deliver: efficiency path for each, clipping recapture estimate, interconnection/busbar impacts, incentive/charging-source considerations, cost differences, and recommendation.

## Degradation and augmentation plan
- ID: `degradation-augmentation-plan`
- Use when: Planning to maintain contracted capacity over life.
- Request: Build a degradation and augmentation plan for a [MW/MWH] BESS with contract requirement [MWH USABLE AT POI FOR YEARS], cycling [CYCLES/YR, DOD], temperature [CONDITIONS], vendor degradation curve [DATA], augmentation cost [$/KWH, YEAR].
- Deliver: year-by-year SOH and usable MWh table, augmentation years and sizes, cost PV comparison vs. initial oversizing, and layout/electrical provisions needed for future modules.

## PCS and electrical sizing
- ID: `pcs-elec-sizing`
- Use when: Sizing the inverter, breakers and feeders for a BESS.
- Request: Size the electrical system for a [KW/KWH] BESS at [VOLTAGE, PHASE], PCS [MODEL, CONTINUOUS A, PF RANGE], DC bus [V, MAX A], interconnection point [PANEL/SWITCHBOARD RATINGS], NEC [EDITION].
- Deliver: AC and DC continuous currents, OCPD and conductor sizes with ampacity basis, disconnect requirements (706.15/705.20), 705.12 busbar check, and DC fault current/arc flash notes.

## Value stack for a utility-scale BESS
- ID: `value-stack-utility-scale-bess`
- Use when: Estimating revenues in an organized market.
- Request: Estimate the value stack for a [MW/MWH] BESS in [RTO/NODE] with services [ENERGY ARBITRAGE, REGULATION, RESERVES, CAPACITY/RA], price data [SUMMARY OR ASSUMPTIONS], cycling limits [CYCLES/YR], RTE [%].
- Deliver: revenue by stream, cycles used, degradation impact, capacity accreditation considerations, and a base/low/high revenue table.

## BESS technical specification for RFP
- ID: `bess-technical-spec-rfp`
- Use when: Procuring a storage system.
- Request: Write a technical specification for a [KW/KWH] BESS at [SITE] for [USE CASE].
- Deliver: scope, performance requirements (usable energy at POI, RTE, availability, response time), listings (UL 9540, 9540A, 1973, 1741), fire safety (NFPA 855 compliance package), controls/EMS and communications, warranties (capacity, throughput), testing (FAT/SAT/capacity test), O&M, and documentation deliverables.

## Commissioning and capacity test procedure
- ID: `commissioning-capacity-test-procedure`
- Use when: Accepting an installed BESS.
- Request: Write a site acceptance and capacity test procedure for a [KW/KWH] BESS with PCS [MODEL], metering at [POINT], aux loads [DESCRIPTION].
- Deliver: pre-functional checks, protection and islanding tests, full charge/discharge at rated power, RTE calculation method (including aux), BMS/fire-system interlock tests, acceptance criteria, and data sheets.

## Quick battery runtime estimate
- ID: `quick-battery-runtime-est`
- Use when: Someone asks how long a battery will last.
- Request: Quick estimate: battery [USABLE KWH, MAX KW], load [KW AVERAGE, PEAKS], inverter efficiency [%], reserve SOC [%].
- Deliver: runtime in hours, whether peaks exceed inverter capacity, and a one-line note on how cold temperature or aging changes the answer.

## Troubleshoot BESS underperformance
- ID: `troubleshoot-bess-underperformance`
- Use when: Usable energy or RTE is below expectations.
- Request: Diagnose a BESS delivering [MWH] vs expected [MWH] with RTE [%] vs spec [%]: data [BMS SOC/SOH, CELL VOLTAGE SPREAD, TEMPERATURES, AUX KWH, PCS LOGS, ALARMS].
- Deliver: ranked causes (SOC calibration, cell imbalance, thermal derates, aux consumption, PCS limits, metering location), tests to confirm, corrective actions, and warranty claim considerations.

## Microgrid / islanding design with BESS
- ID: `microgrid-islanding-design-bess`
- Use when: Providing resilient power to a facility.
- Request: Design a BESS-based microgrid for [FACILITY] with critical loads [KW/KWH PROFILE], PV [KW], generator [KW, IF ANY], service [DETAILS], resilience target [HOURS].
- Deliver: architecture (MID/ATS location, grid-forming inverter needs), sizing of BESS for target hours, transfer sequence, protection considerations in island mode, NEC 705/706/702 references, and single-line description.

## Vendor comparison of BESS offers
- ID: `vendor-comparison-bess-offers`
- Use when: Evaluating multiple storage bids.
- Request: Compare BESS proposals [VENDOR A/B/C: CHEMISTRY, KWH NAMEPLATE vs USABLE, RTE AND WHERE MEASURED, AUX, WARRANTY YEARS/THROUGHPUT/EOL %, LISTINGS, 9540A RESULTS, PRICE, LEAD TIME, FEOC/DOMESTIC CONTENT].
- Deliver: normalized $/usable kWh at EOL, technical compliance table, risk flags, and recommended vendor.

## Explain a battery proposal to a client
- ID: `explain-battery-proposal-client`
- Use when: Translating BESS benefits for management.
- Request: Explain to [CLIENT TYPE] a proposed [KW/KWH] battery that will [PEAK SHAVE/BACKUP/SHIFT SOLAR]. Include their numbers: current peak [KW], target [KW], savings [$/YR], cost [$], incentives [LIST], safety measures [LIST].
- Deliver: one-page plain-language summary, a simple chart description, FAQ on safety and lifespan, and decision points for the client.

## Interconnection for storage export/non-export
- ID: `interconnection-storage-export-non-export`
- Use when: Filing a storage interconnection application.
- Request: Prepare interconnection details for a [KW/KWH] BESS [WITH/WITHOUT PV] at [UTILITY], mode [NON-EXPORT/LIMITED EXPORT/EXPORT], equipment [PCS MODEL, PCS/UL 3141 FUNCTION], IEEE 1547 settings [PROFILE].
- Deliver: operating mode description, export control method and response time, utility data requirements, relay/metering needs, and documentation list.

## Emergency response plan outline
- ID: `emergency-response-plan-outline`
- Use when: The AHJ or fire department requests an ERP.
- Request: Draft an emergency response plan outline for a [KWH] [LFP/NMC] BESS at [SITE] with fire protection [SYSTEMS], disconnects [LOCATIONS], monitoring [REMOTE/ON-SITE].
- Deliver: contacts, system description, hazards (thermal runaway, off-gas, stranded energy), shutdown procedure, firefighting tactics guidance from manufacturer, post-incident handling, and training/pre-incident planning items per NFPA 855.

## Build a peak-shaving spreadsheet
- ID: `build-peak-shaving-spreadsheet`
- Use when: You want to test thresholds against interval data.
- Request: Design a spreadsheet that takes 15-min interval data and a battery [KW/KWH/RTE/SOC LIMITS] to simulate threshold peak shaving per month.
- Deliver: tab layout, Excel formulas for charge/discharge logic, SOC tracking, monthly peak before/after, demand savings, charging cost, and a sensitivity table for 3 thresholds.

## TOU arbitrage and solar self-consumption
- ID: `tou-arbitrage-solar-self-consumption`
- Use when: Shifting PV energy to evening peak rates.
- Request: Evaluate TOU shifting with battery [KW/KWH, RTE] and PV [KWDC, HOURLY PROFILE] under tariff [TOU WINDOWS AND PRICES, EXPORT CREDIT VALUES].
- Deliver: daily dispatch logic, kWh shifted per year, value per kWh shifted net of losses, annual savings, and comparison with export-only.

## Battery room ventilation and environmental check
- ID: `battery-room-ventilation-environmental-check`
- Use when: Indoor battery rooms or VRLA/lithium in buildings.
- Request: Check environmental requirements for an indoor battery room with [CHEMISTRY, KWH, MODEL], room [SIZE, CONSTRUCTION RATING], HVAC [CAPACITY], heat rejection [KW], code [NEC 480/706, NFPA 855, IFC 1207].
- Deliver: heat load and HVAC sizing check, ventilation/explosion control needs (hydrogen for lead-acid, off-gas for Li-ion), fire separation, detection, signage, and working space clearances (110.26).

## Repurpose or second-life battery screening
- ID: `repurpose-or-second-life-battery`
- Use when: Considering used EV batteries for stationary storage.
- Request: Screen a proposal to use second-life [EV MODULE TYPE, SOH %, QUANTITY] for a [KW/KWH] stationary system.
- Deliver: technical risks (cell variability, BMS integration, thermal behavior), listing pathway (UL 1974, UL 9540/9540A), insurance and AHJ acceptance issues, expected life and cost per usable kWh vs new LFP, and go/no-go criteria.
