# Solar Farms (Utility-Scale PV) - task templates

Method and reference data: [topics/solar-farms.md](../topics/solar-farms.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Conceptual design of a utility-scale plant
- ID: `conceptual-design-utility-scale-plant`
- Use when: Starting feasibility on a new site.
- Request: Develop a conceptual design for a [MWAC] PV plant at [COORDINATES], POI [KV, SUBSTATION], buildable area [ACRES], tracker [1P/2P SINGLE-AXIS OR FIXED], module [MODEL DATA], inverter [CENTRAL/STRING MODEL], target ILR [VALUE].
- Deliver: MWdc/inverter MVA/MWac summary, block design table, string length, land use check, collector feeder count, MPT rating, and a P50 yield estimate with a loss tree.

## Optimize DC:AC ratio
- ID: `optimize-dc-ac-ratio`
- Use when: Choosing ILR to minimize LCOE.
- Request: Evaluate ILR options [1.2/1.3/1.4/1.5] for a [MWAC] plant at [LOCATION] with module cost [$/WDC], BOS [$/WDC], PPA price or energy value [$/MWH, SHAPE], hourly simulation data [IF AVAILABLE].
- Deliver: table of MWdc, clipping loss %, net MWh, incremental capex, incremental LCOE and NPV per option, and the recommended ILR.

## 1,500 V string sizing per NEC 691
- ID: `1-500-v-string-sizing`
- Use when: Documenting the engineered string design.
- Request: Size 1,500 V strings for module [Voc, Vmp, Isc, coefficients, max system V], inverter [MPPT window, max DC V], site minimum temperature [DATA SOURCE + VALUE] and maximum cell temperature [VALUE], under NEC 691 engineered design.
- Deliver: calculation, modules per string, strings per tracker/combiner, DC fuse sizing, and the documentation statement required for a PE-stamped 691 design.

## MV collection system design
- ID: `mv-collection-system-design`
- Use when: Sizing 34.5 kV feeders and cables.
- Request: Design the MV collection system for [NUMBER] power stations of [MVA EACH] at [KV], site layout [DISTANCES/ROUTING], soil thermal resistivity [RHO] and ambient [TEMP], burial depth [IN].
- Deliver: feeder grouping, current per feeder and segment, cable size/material per segment with ampacity basis (IEEE 835/Neher-McGrath), losses at rated output, voltage rise, and grounding approach.

## Main power transformer specification
- ID: `main-power-xfmr-spec`
- Use when: Preparing an MPT RFQ.
- Request: Specify a main power transformer for a [MWAC] plant: collector [KV], POI [KV], inverter MVA [VALUE], reactive requirement [PF AT POI], utility grounding requirement [DESCRIPTION], site altitude/ambient [VALUES].
- Deliver: a datasheet (MVA ratings ONAN/ONAF, impedance, vector group, OLTC range, BIL, losses evaluation basis, accessories, tests per IEEE C57.12.00/C57.12.90) and vendor clarification list.

## Reactive power capability check
- ID: `reactive-power-capability-check`
- Use when: Verifying the plant meets 0.95 PF at the POI.
- Request: Check reactive capability at the POI for [MWAC] plant with inverters [MVA, P-Q CAPABILITY CURVE VS TEMP], collector [CABLE DATA], MPT [MVA, Z], gen-tie [LENGTH, CONDUCTOR], requirement [FERC 827 / IEEE 2800 / UTILITY SPEC].
- Deliver: P-Q at POI for full output and low output, losses in vars across the system, shortfall (if any) and options (more inverter MVA, capacitor banks, STATCOM) with sizing.

## P50/P90 energy yield review
- ID: `p50-p90-energy-yield-review`
- Use when: Reviewing a developer's or consultant's energy report.
- Request: Act as independent engineer. Review this energy yield assessment: [PASTE SUMMARY: MET SOURCE, LOSS TREE, P50, P90, UNCERTAINTIES, DEGRADATION]. Check met data choice, soiling, bifacial and backtracking assumptions, clipping, availability, uncertainty combination (1-yr vs 10-yr), and degradation.
- Deliver: findings table (item, reviewer comment, impact on MWh), adjusted P50/P90 range, and questions for the author.

## Interconnection request data package
- ID: `interconnection-request-data-package`
- Use when: Submitting into an RTO cluster study.
- Request: Prepare the technical data for an interconnection request to [RTO/UTILITY] under its FERC Order 2023 process for a [MWAC] [PV/PV+BESS] project at POI [SUBSTATION, KV].
- Deliver: required data checklist (one-line, MPT data, collector equivalent, inverter models PSS/E and PSCAD, P-Q curves, ride-through settings), site control and readiness items, study milestones, and risks that commonly trigger restudy or withdrawal penalties.

## IEEE 2800 compliance matrix
- ID: `ieee-2800-compliance-matrix`
- Use when: Writing inverter/PPC procurement requirements.
- Request: Build an IEEE 2800-2022 compliance matrix for a transmission-connected PV plant with inverter [MODEL] and plant controller [MODEL], TO requirements [PASTE OR DESCRIBE].
- Deliver: a table of clauses (reactive capability, voltage control, ride-through, frequency response, power quality, protection, modeling, measurement data) with requirement summary, equipment capability, gap, and verification method per IEEE 2800.2.

## Collector system loss quick estimate
- ID: `collector-system-loss-quick-est`
- Use when: Checking a quoted MV loss number.
- Request: Quick estimate of collector losses: feeders [NUMBER], each [MVA] at [KV], average segment lengths and conductor [SIZE/AL/CU], capacity factor [%].
- Deliver: I2R losses at rated output (%), estimated annual energy loss using a load-squared factor, and whether the quoted [VALUE] % is reasonable.

## Site layout and land-use screening
- ID: `site-layout-land-use-screening`
- Use when: Testing whether a parcel fits the target size.
- Request: Screen parcel [ACRES TOTAL, EXCLUSIONS: WETLANDS/FLOODPLAIN/SETBACKS/EASEMENTS, SLOPE DATA] for a [MWAC] single-axis tracker plant at GCR [VALUE].
- Deliver: buildable acres, achievable MWac at typical acres/MWac, row pitch, effect of slope on tracker selection and grading, substation/laydown area, and a go/no-go note.

## Tracker vs. fixed-tilt comparison
- ID: `tracker-vs-fixed-tilt-comparison`
- Use when: Deciding mounting technology.
- Request: Compare single-axis tracker vs fixed-tilt for [MWAC] at [LOCATION] with land [ACRES], terrain [SLOPE], wind/snow loads [VALUES], energy value [$/MWH], capex deltas [$/WDC].
- Deliver: yield difference (kWh/kWdc), land use, O&M differences, stow/hail risk, LCOE comparison, and recommendation.

## Substation protection and metering scope
- ID: `substation-prot-metering-scope`
- Use when: Defining the project substation for an EPC scope.
- Request: Define the protection, control and metering scope for a [MWAC] solar substation: collector feeders [NUMBER], MPT [RATING], gen-tie [LENGTH, KV], utility requirements [PASTE].
- Deliver: relay functions per zone (feeder, bus, transformer, gen-tie), CT/VT list, revenue metering and telemetry to RTO/BA, SCADA/PPC interfaces, and the relay settings coordination items to agree with the utility.

## EPC scope and technical specification outline
- ID: `epc-scope-technical-spec-outline`
- Use when: Writing an EPC RFP for a solar farm.
- Request: Write the technical specification outline for an EPC RFP for a [MWAC/MWDC] solar project at [SITE] with owner-furnished [MODULES/INVERTERS/MPT].
- Deliver: table of contents with key requirements per section (civil, structural/tracker, DC, inverters, MV, substation, SCADA, testing and commissioning per IEC 62446/IEEE, performance guarantees and capacity test method), plus a list of deliverables and hold points.

## Capacity test procedure
- ID: `capacity-test-procedure`
- Use when: Verifying plant performance at substantial completion.
- Request: Write a capacity test procedure for a [MWAC] PV plant using an ASTM E2848-style regression with met station data [POA IRRADIANCE, TEMP, WIND sensors].
- Deliver: test conditions and filtering criteria, regression model, reporting conditions selection, pass/fail tolerance with uncertainty, data required, and an example result table.

## Troubleshoot plant underperformance
- ID: `troubleshoot-plant-underperformance`
- Use when: An operating plant misses its budget.
- Request: Diagnose underperformance at a [MWAC] plant: budget [MWH], actual [MWH], period [DATES], SCADA data summary [AVAILABILITY, INVERTER OUTPUTS, TRACKER STATUS, POA], curtailment records [DATA].
- Deliver: an energy waterfall separating weather, availability, curtailment, tracker faults, soiling, clipping and unexplained loss; ranked causes; and recommended actions with estimated recoverable MWh.

## Hybrid PV+BESS plant configuration
- ID: `hybrid-pv-bess-plant-configuration`
- Use when: Adding storage to a solar farm.
- Request: Evaluate adding [MW/MWH] BESS to a [MWAC] PV plant with POI limit [MW], configuration options [AC-COUPLED AT MV / DC-COUPLED], charging rules [ITC/GRID CHARGING CONSTRAINTS], market [RTO].
- Deliver: comparison of AC vs DC coupling (clipping recapture, POI sharing, controls, MPT/inverter changes), single-line changes, interconnection modification implications, and a recommendation.

## Permitting and environmental checklist
- ID: `permitting-environmental-checklist`
- Use when: Planning the permit path for a solar farm.
- Request: List the permitting path for a [MWAC] solar project in [COUNTY, STATE] on [LAND TYPE], federal nexus [YES/NO], near airport [DISTANCE].
- Deliver: permits table (agency, permit, trigger, typical duration, key studies: glare, drainage/SWPPP, cultural, species, decommissioning bond), critical path, and early-stage risks.

## Board-level project summary
- ID: `board-level-project-summary`
- Use when: Presenting the plant to investors or management.
- Request: Write a two-page technical summary for investors of a [MWAC] project: site, design (MWdc, ILR, tracker, inverter, POI), P50/P90, interconnection status, key risks (curtailment, queue, supply chain, FEOC, tax credit deadlines), and schedule.
- Deliver: executive summary, key metrics table, risk register (risk, likelihood, impact, mitigation), and next steps.

## Vendor comparison for inverters
- ID: `vendor-comparison-inverters`
- Use when: Selecting central or string inverters.
- Request: Compare inverter offers [VENDOR A/B/C: MODEL, MVA VS TEMP, EFFICIENCY CEC/EURO, P-Q CURVE, IEEE 2800 CAPABILITY, MODELS AVAILABLE, WARRANTY, SERVICE, PRICE $/WAC, LEAD TIME, DOMESTIC CONTENT].
- Deliver: normalized technical-commercial comparison table, compliance gaps, lifecycle cost difference, and recommended vendor with conditions.
