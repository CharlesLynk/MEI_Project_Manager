# Solar PV (Residential & Commercial) - task templates

Method and reference data: [topics/solar-pv.md](../topics/solar-pv.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Size a rooftop PV system
- ID: `size-rooftop-pv-system`
- Use when: You need a kWdc target from a customer's usage.
- Request: Size a PV system for [RESIDENTIAL/COMMERCIAL] site at [ADDRESS OR LAT/LONG], 12-month usage [MONTHLY KWH LIST], target offset [%], roof planes [TILT/AZIMUTH/USABLE FT2 EACH], shading [TSRF OR DESCRIPTION], tariff [RATE + NEM/NET BILLING RULES]. Use PVWatts-style specific yield and a DC:AC ratio of 1.1-1.35.
- Deliver: recommended kWdc/kWac, module count per plane, estimated annual kWh and offset %, monthly production vs. usage table, and assumptions.

## Design PV strings
- ID: `design-pv-strings`
- Use when: Choosing modules per string and strings per MPPT.
- Request: Design strings for module [MODEL: Voc, Vmp, Isc, Imp, betaVoc, betaPmax] on inverter [MODEL: max DC V, MPPT range, start V, max Isc per MPPT, number of MPPTs], site ASHRAE extreme minimum [T_MIN] and hot design [T_HOT], total modules [N].
- Deliver: cold Voc and hot Vmp per module, min/max modules per string, the chosen string configuration per MPPT, a pass/fail check table against every inverter limit, and the resulting DC:AC ratio.

## NEC 690 conductor and OCPD sizing
- ID: `nec-690-conductor-ocpd-sizing`
- Use when: Preparing the electrical calcs for a permit set.
- Request: Size conductors and overcurrent protection per NEC [EDITION] Article 690 for: strings [NUMBER x MODULES, Isc], conduit run [LENGTH, HEIGHT ABOVE ROOF, NUMBER OF CCC], ambient [DESIGN TEMP], inverter AC output [KW, V, A], wire type [PV WIRE/THWN-2, CU/AL]. Apply 690.8(A)/(B), Table 310.15(B)(1) and (C)(1) and 110.14(C) terminal limits.
- Deliver: a circuit table (I_max, 1.25 x I_max, wire size, corrected ampacity, OCPD, voltage drop %) and code references per line.

## Check the 120% rule / point of interconnection
- ID: `check-120-rule-point-interconnection`
- Use when: Deciding load-side breaker vs. supply-side tap.
- Request: Evaluate the point of interconnection for a [KWAC] inverter (continuous output [A]) at a service with main breaker [A], busbar [A], panel type [END-FED/CENTER-FED], existing PV/ESS [DESCRIPTION], NEC [EDITION]. Check 705.12(B)(3) options (sum rule, 120% rule, sum of branch breakers), main breaker derate (with load calc), supply-side connection 705.11 and power control systems 705.13.
- Deliver: each option with calculation and pass/fail, the recommended approach, required labels, and any load-calc evidence needed.

## Rapid shutdown and safety compliance review
- ID: `rapid-shutdown-safety-compliance-review`
- Use when: Verifying 690.12, AFCI and GFDI compliance.
- Request: Review rapid shutdown and safety functions for this design: [ARCHITECTURE: STRING/OPTIMIZER/MICRO, EQUIPMENT LIST, ARRAY LOCATION, INITIATOR LOCATION], NEC [EDITION]. Check 690.12 array boundary limits, UL 3741 or MLPE approach, 690.11 arc-fault, 690.41 ground-fault, 690.13/690.15 disconnects, and required 690.56 labels.
- Deliver: compliance checklist (requirement, design provision, status, fix) and the exact label list with locations.

## Estimate annual production quickly
- ID: `est-annual-production-quickly`
- Use when: A client wants a ballpark kWh number now.
- Request: Quick estimate: [KWDC] system at [CITY/STATE], tilt [DEG], azimuth [DEG], [FIXED/TRACKER], losses [%, DEFAULT 14].
- Deliver: estimated year-1 kWh (range), specific yield kWh/kWdc, monthly profile shape, year-25 output with [DEGRADATION %/YR], and a one-line caveat to confirm with PVWatts or SAM.

## Review an installer's permit set
- ID: `review-installers-permit-set`
- Use when: Checking a third-party PV plan set before submittal.
- Request: Review this PV permit set: [PASTE SLD, CALC SHEETS, EQUIPMENT DATASHEETS, SITE PLAN NOTES]. AHJ [JURISDICTION], NEC [EDITION], fire code [IFC/IRC EDITION]. Check string voltages, conductor/OCPD sizing, interconnection, grounding and bonding, rapid shutdown, fire setbacks/pathways, labeling and equipment listings (UL 1741 SB, UL 61730).
- Deliver: a findings table (sheet, item, issue, code section, severity, correction) and a resubmittal-ready summary.

## Troubleshoot low PV production
- ID: `troubleshoot-low-pv-production`
- Use when: A system underperforms its estimate.
- Request: Troubleshoot an underperforming PV system: size [KWDC/KWAC], expected [KWH/PERIOD], actual [KWH/PERIOD], monitoring data [STRING/INVERTER/MLPE DATA], weather/irradiance [SOURCE], symptoms [CLIPPING, ZERO STRINGS, FAULT CODES, SOILING].
- Deliver: weather-normalized performance ratio, ranked likely causes with the evidence for each, field tests to run (IV curve, Voc/Isc, insulation resistance, thermography), and corrective actions.

## Compare string inverter vs. microinverters
- ID: `compare-string-inverter-vs-microinverters`
- Use when: Choosing an architecture for a specific roof.
- Request: Compare [STRING INVERTER + OPTIMIZERS] vs [MICROINVERTERS] vs [STRING + UL 3741 ARRAY] for a [KWDC] system with roof planes [LIST], shading [DESCRIPTION], NEC [EDITION], budget [$].
- Deliver: comparison table (energy yield impact, rapid shutdown method, cost, warranty, monitoring, failure points, expansion/battery compatibility) and a recommendation with reasoning.

## Carport or ground-mount commercial array
- ID: `carport-or-ground-mount-commercial`
- Use when: Designing a 50 kW–2 MW behind-the-meter array.
- Request: Develop a conceptual design for a [CARPORT/GROUND-MOUNT] PV array of about [KWDC] at [SITE], service [VOLTAGE/AMPS], 12-month peak demand [KW], inverter option [3-PHASE STRING MODEL].
- Deliver: array layout assumptions, string/inverter count, AC combiner and feeder sizing, interconnection method (705.11 or 705.12), single-line diagram description, estimated kWh/yr, and items needing utility approval.

## Produce a single-line diagram description
- ID: `produce-single-line-diagram-description`
- Use when: You need SLD content for a drafter.
- Request: Generate a single-line diagram description for a PV system: modules [MODEL x N], strings [CONFIG], inverter [MODEL], rapid shutdown devices [MODEL], AC disconnect [RATING], interconnection [METHOD], service [MAIN/BUSBAR], conduit and wire schedule [IF KNOWN].
- Deliver: a numbered SLD component list from array to utility meter, a conductor/conduit schedule table, and the required notes and labels to place on the sheet.

## Customer-facing proposal summary
- ID: `customer-facing-proposal-summary`
- Use when: Explaining a PV design to a homeowner or facility manager.
- Request: Write a client-ready proposal summary for a [KWDC] PV system at [SITE] with production [KWH/YR], offset [%], equipment [LIST], interconnection approach [METHOD], estimated price [$] and incentives [LIST].
- Deliver: a one-page plain-English summary (what is installed, how much it produces, how it connects safely, what happens in an outage, maintenance needs) plus a short technical appendix.

## Build a PV design spreadsheet layout
- ID: `build-pv-design-spreadsheet-layout`
- Use when: You want a reusable calc sheet.
- Request: Design a spreadsheet for PV string and conductor sizing with inputs [MODULE DATA, INVERTER DATA, CLIMATE TEMPS, RUN LENGTHS, NEC EDITION].
- Deliver: tab structure, every input cell with units, every formula written in Excel syntax (cold Voc, hot Vmp, N_min/N_max, 1.25 x Isc, correction/adjustment factors, voltage drop, 120% rule), conditional-format pass/fail rules, and a test case with expected results.

## Add a battery to an existing PV system
- ID: `add-battery-existing-pv-system`
- Use when: Retrofitting storage onto installed solar.
- Request: Evaluate adding [BATTERY MODEL/KWH] to an existing PV system [KWDC, INVERTER MODEL, INTERCONNECTION METHOD], service [MAIN/BUSBAR], goal [BACKUP/SELF-CONSUMPTION/TOU]. Check AC vs DC coupling options, busbar loading with combined inverter currents under 705.12, backup panel/critical load approach, and NEC 706/NFPA 855 location limits.
- Deliver: two coupling options with pros/cons, interconnection calculation, required equipment list, and code risks.

## Bifacial and high-current module check
- ID: `bifacial-high-current-module-check`
- Use when: New modules may exceed inverter or conductor limits.
- Request: Check whether bifacial module [MODEL: Isc front, bifacial factor, Voc, coefficients] is compatible with inverter [MODEL: max Isc per MPPT, max input current] and conductors [SIZE/TYPE], albedo [VALUE], mounting height [FT], NEC [EDITION incl. 690.8(A)(1) method allowed].
- Deliver: max circuit current with and without bifacial gain, inverter Isc compliance, conductor and fuse implications, and a recommendation.

## Shading and layout optimization
- ID: `shading-layout-optimization`
- Use when: Roof obstructions or trees affect the array.
- Request: Optimize a PV layout on roof [DIMENSIONS, TILT, AZIMUTH] with obstructions [VENTS/CHIMNEY/TREES WITH HEIGHT AND DISTANCE], fire setbacks per [IFC/IRC EDITION], module size [DIMENSIONS].
- Deliver: recommended module placement logic, estimated shading loss by area, which modules to drop or put on separate MPPT/MLPE, inter-row spacing (if tilted racking) for winter solstice 9 am-3 pm, and resulting kWdc.

## Interconnection application package
- ID: `interconnection-application-package`
- Use when: Filing with the utility for net metering.
- Request: Prepare the technical content of an interconnection application for [UTILITY], program [NEM/NET BILLING/SIMPLIFIED LEVEL 1-2], system [KWDC/KWAC, INVERTER MODEL, UL 1741 SB/IEEE 1547 SETTINGS], service [DETAILS], export limit [IF ANY].
- Deliver: data fields checklist, inverter settings/grid profile statement, SLD notes the utility expects, export control method if needed, and a list of attachments.

## Vendor quote comparison
- ID: `vendor-quote-comparison`
- Use when: Several installers bid the same project.
- Request: Compare these PV quotes: [PASTE QUOTES: SIZE, EQUIPMENT, PRODUCTION ESTIMATE, PRICE, WARRANTIES, EXCLUSIONS]. Normalize to $/Wdc and $ per first-year kWh, check if production claims are realistic for [LOCATION/TILT/AZIMUTH], flag missing scope (main panel upgrade, permits, monitoring, roof work).
- Deliver: normalized comparison table, red flags per bid, and questions to send each vendor.

## Commissioning checklist
- ID: `commissioning-checklist`
- Use when: Preparing for system startup and inspection.
- Request: Create a commissioning and inspection checklist for a [SIZE] PV system with [ARCHITECTURE] and [INTERCONNECTION METHOD] per IEC 62446-1 practices and NEC [EDITION].
- Deliver: pre-energization checks (torque, polarity, Voc, Isc, insulation resistance, grounding), energization sequence, rapid shutdown test, inverter settings verification, as-built documentation list, and an inspector walk-through list.

## Explain PV temperature effects to a client
- ID: `explain-pv-temperature-effects-client`
- Use when: A customer asks why summer output is lower than expected.
- Request: Explain to a non-technical client why their [KWDC] system at [LOCATION] produces less per sunny hour in summer than in spring, using module coefficient [BETA_PMAX], typical cell temperatures, and their monitoring numbers [DATA].
- Deliver: a short plain-language explanation, one worked number example, and what is normal vs. what would indicate a fault.
