# Wind Energy - task templates

Method and reference data: [topics/wind-energy.md](../topics/wind-energy.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Calculate annual energy production
- ID: `calculate-annual-energy-production`
- Use when: Estimating AEP for a turbine at a site.
- Request: Calculate AEP for turbine [MODEL, RATED KW, ROTOR D, POWER CURVE TABLE] at hub height [M] with mean wind [M/S AT HEIGHT], Weibull k [VALUE OR ASSUME 2], shear [ALPHA OR TWO HEIGHTS], air density [VALUE OR ELEVATION/TEMP]. Apply density correction per IEC 61400-12-1.
- Deliver: hub-height Weibull parameters, bin table (bin, hours, kW, MWh), gross AEP, loss assumptions, net AEP and capacity factor.

## Extrapolate wind to hub height
- ID: `extrapolate-wind-hub-height`
- Use when: Met data are at a lower height than the hub.
- Request: Extrapolate measured wind speeds [V1 AT H1, V2 AT H2] to hub height [H] for terrain [DESCRIPTION]. Compute the shear exponent from the data, compare power law and log law (roughness [Z0]), and discuss stability effects.
- Deliver: hub-height mean speed under each method, sensitivity of AEP to the shear assumption, and recommended value with uncertainty.

## Site screening for wind
- ID: `site-screening-wind`
- Use when: Deciding whether a site is worth measuring.
- Request: Screen [SITE/COORDINATES] for [DISTRIBUTED/UTILITY-SCALE] wind using available data [WIND TOOLKIT/REANALYSIS VALUES], terrain [DESCRIPTION], grid distance [MILES, KV], constraints [RESIDENCES, AIRPORTS, RADAR, WILDLIFE].
- Deliver: estimated hub-height wind and capacity factor range, key fatal-flaw checks, setback-limited buildable area, and a go/no-go with recommended measurement campaign.

## Turbine class suitability
- ID: `turbine-class-suitability`
- Use when: Checking whether a turbine model is suitable for the site.
- Request: Assess IEC 61400-1 suitability of turbine [MODEL, CLASS, TURBULENCE CATEGORY] at site with mean hub wind [M/S], 50-yr extreme [M/S], ambient turbulence [TI AT 15 M/S], shear [ALPHA], inflow angle [DEG], spacing [D] for wake-added turbulence.
- Deliver: parameter-by-parameter comparison with class envelope, flagged exceedances, and whether a site-specific load assessment is required.

## Compare turbine models
- ID: `compare-turbine-models`
- Use when: Choosing between turbine offers.
- Request: Compare turbines [MODEL A/B/C: RATED KW, ROTOR D, HUB HEIGHTS, POWER CURVES, PRICE, AVAILABILITY WARRANTY, NOISE MODES] at site wind [WEIBULL PARAMETERS, DENSITY].
- Deliver: specific power, net AEP and capacity factor per model, $/MWh-yr of capex, noise/setback implications, grid-code capability, and a ranked recommendation.

## Wind farm loss and uncertainty review
- ID: `wind-farm-loss-uncertainty-review`
- Use when: Reviewing a P50/P90 report for financing.
- Request: Review this wind energy assessment: [PASTE: DATA PERIOD, MCP METHOD, SHEAR, WAKE MODEL, LOSSES, UNCERTAINTY TABLE, P50/P90].
- Deliver: reviewer findings on each component, whether long-term correction and uncertainty combination are appropriate, adjusted P50/P90 (1-yr and 10-yr), and list of clarifications.

## Collector system for a wind farm
- ID: `collector-system-wind-farm`
- Use when: Designing the 34.5 kV collection system.
- Request: Design the collector system for [N] turbines of [MW] at [KV] with GSU [KVA, Z], layout coordinates or string lengths [DATA], soil RHO [VALUE].
- Deliver: feeder strings (turbines per feeder), cable size per segment with ampacity basis, losses at rated output, fault current contribution notes, grounding and lightning considerations (IEC 61400-24), and a feeder schedule table.

## Small wind turbine sizing
- ID: `small-wind-turbine-sizing`
- Use when: A farm or business wants a single turbine.
- Request: Size a small wind turbine for [FARM/BUSINESS] with usage [KWH/YR], site wind [MEAN AT HEIGHT OR DATA SOURCE], obstacles [HEIGHTS/DISTANCES], tower height options [FT], net metering rules [DESCRIPTION], budget [$].
- Deliver: candidate turbine sizes certified to ANSI/ACP 101-1, expected AEP with realistic losses, NEC 694 and interconnection requirements, tower height recommendation, and simple payback.

## Grid code and reactive capability
- ID: `grid-code-reactive-capability`
- Use when: Checking a wind plant against interconnection requirements.
- Request: Check grid compliance for a [MW] wind plant with turbines [MODEL, TYPE 3 DFIG/TYPE 4 FULL CONVERTER, P-Q CAPABILITY], collector [DATA], MPT [DATA], POI [KV], requirements [IEEE 2800 / FERC 827 / TO SPEC].
- Deliver: reactive capability at POI, ride-through capability comparison, plant controller functions needed, gaps, and mitigation (STATCOM/caps).

## Quick capacity factor estimate
- ID: `quick-capacity-factor-est`
- Use when: A fast sanity check is needed.
- Request: Quick estimate: turbine [RATED KW, ROTOR D] at hub mean wind [M/S] (assume Rayleigh), air density [VALUE].
- Deliver: specific power (W/m2), approximate gross and net capacity factor ranges, AEP range in MWh, and a one-line verdict on site quality.

## Measurement campaign plan
- ID: `measurement-campaign-plan`
- Use when: Planning met mast or lidar measurements.
- Request: Plan a wind measurement campaign for [PROJECT SIZE] at [SITE] with terrain [DESCRIPTION] and planned hub height [M].
- Deliver: instrument choice (mast/lidar/sodar), heights, number of locations, sensor specs and calibration (IEC 61400-12-1 class), duration, data recovery target, reference data for MCP, and budget-level cost categories.

## Layout and wake loss optimization
- ID: `layout-wake-loss-optimization`
- Use when: Arranging turbines on a site.
- Request: Propose a turbine layout for [N] turbines of rotor [D] on site [BOUNDARY/AREA, SETBACKS], wind rose [DIRECTION FREQUENCIES], terrain [DESCRIPTION].
- Deliver: spacing strategy (crosswind/downwind in D), estimated wake loss range, trade-off between turbine count and wake loss, setback compliance check, and recommended layout description.

## Noise and shadow flicker screening
- ID: `noise-shadow-flicker-screening`
- Use when: Preparing for local permitting.
- Request: Screen sound and shadow flicker impacts for turbines [MODEL, SOUND POWER LEVEL, HUB, ROTOR] at locations [COORDINATES] relative to receptors [RESIDENCES WITH DISTANCES], local limits [DBA, HOURS/YR].
- Deliver: simplified sound level estimate at receptors, flicker risk ranking, mitigation options (noise-reduced modes, curtailment schedules), and studies needed for the permit.

## Wind project permitting checklist
- ID: `wind-project-permitting-checklist`
- Use when: Mapping approvals for a wind project.
- Request: List permits and studies for a [MW] wind project in [STATE/COUNTY] with turbine tip height [FT], near [AIRPORTS/MILITARY/RADAR], habitat [DESCRIPTION].
- Deliver: table of approvals (FAA 7460-1, DoD clearinghouse, USFWS guidelines and eagle permits, local zoning, state siting), triggers, durations, and critical-path items.

## Wind + storage hybrid evaluation
- ID: `wind-storage-hybrid-evaluation`
- Use when: Adding a battery to firm wind output.
- Request: Evaluate adding [MW/MWH] storage to a [MW] wind plant at POI limit [MW] with hourly generation profile [DATA OR DESCRIPTION], prices [MARKET/PPA SHAPE], curtailment history [DATA].
- Deliver: curtailment recovered, shifting value, coupling configuration, POI/controls changes, interconnection modification needs, and a preliminary economic indicator.

## Troubleshoot turbine underperformance
- ID: `troubleshoot-turbine-underperformance`
- Use when: A turbine produces less than its power curve.
- Request: Diagnose a turbine underperforming its power curve: SCADA 10-min data summary [WIND, POWER, PITCH, YAW, RPM, ALARMS], period [DATES], density [VALUE], expected curve [TABLE].
- Deliver: power curve comparison method (density-normalized binning), likely causes (anemometer calibration, yaw misalignment, pitch offset, icing, derates), checks to run, and estimated lost MWh.

## Electrical system single-line for a wind farm
- ID: `elec-system-single-line-wind`
- Use when: Defining main electrical equipment.
- Request: Produce a single-line description for a [MW] wind farm: [N] turbines at [V] with GSUs, [N] collector feeders at [KV], substation with MPT [KV/KV], gen-tie [MILES], POI [SUBSTATION].
- Deliver: equipment list with ratings, grounding transformer/zig-zag need, protection zones, metering and SCADA points, and items to confirm with the utility.

## Repowering assessment
- ID: `repowering-assessment`
- Use when: Evaluating replacing older turbines.
- Request: Assess repowering an existing [MW] wind farm with [N] turbines of [MODEL/AGE], options [PARTIAL: NEW ROTORS/NACELLES; FULL: NEW TURBINES], existing collector and interconnection limits [DATA], historical net AEP [MWH].
- Deliver: expected AEP uplift per option, electrical infrastructure reuse and upgrade needs, interconnection implications, tax credit timing considerations, and recommendation.

## Client explanation of wind variability
- ID: `client-explanation-wind-variability`
- Use when: An offtaker asks why monthly output swings.
- Request: Explain to a non-technical offtaker why a [MW] wind project's monthly and annual output varies, using its P50 [MWH], P90 [MWH], inter-annual variability [%], and seasonal profile [DATA].
- Deliver: a plain-language explanation, a simple table of expected low/typical/high years, and how contract terms or storage can manage the risk.

## Build a wind AEP spreadsheet
- ID: `build-wind-aep-spreadsheet`
- Use when: You want a reusable bin-method calculator.
- Request: Design a spreadsheet for wind AEP with inputs [MEAN WIND, HEIGHTS, SHEAR, WEIBULL K, DENSITY, POWER CURVE TABLE, LOSS CATEGORIES, UNCERTAINTIES].
- Deliver: tab layout, Excel formulas for Weibull CDF per bin, density-adjusted wind speeds, gross AEP, loss tree, net AEP, P90 calculation, and a test case with expected results.
