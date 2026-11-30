# Data Centers & IT - task templates

Method and reference data: [topics/data-centers-it.md](../topics/data-centers-it.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Size a UPS system
- ID: `size-ups-system`
- Use when: New or replacement UPS for IT load.
- Request: Size a UPS for IT load [KW] (growth [PERCENT]), redundancy [N/N+1/2N], runtime [MIN], battery type [VRLA/LI-ION], input voltage [V], output [V], PF of load [VALUE].
- Deliver: module count/rating, loading in normal and failover, battery energy estimate, efficiency losses (kW and BTU/h), input breaker/feeder size, and a comparison of two configurations.

## Plan rack power distribution
- ID: `plan-rack-power-dist`
- Use when: Choosing rPDU and circuits per rack.
- Request: Plan rack power for [NUMBER] racks at [KW/RACK] (peak [KW]), dual-corded [Y/N], distribution voltage options [208 V 3PH / 415/240 V], whips or busway.
- Deliver: rPDU options with usable kW (80% continuous, A/B failover), circuits per rack, panel/busway sizing, and recommendation with growth headroom.

## Assess Tier / TIA-942 rating
- ID: `assess-tier-tia-942-rating`
- Use when: Gap analysis against a target availability level.
- Request: Assess this facility [DESCRIPTION: UTILITY FEEDS, GENERATORS, UPS, DISTRIBUTION, COOLING, SINGLE POINTS] against target [UPTIME TIER/TIA-942 RATED LEVEL].
- Deliver: concurrent maintainability and fault-tolerance gap list by subsystem, single points of failure, remediation options with relative cost, and a caution on certification differences.

## Estimate cooling load and CRAH count
- ID: `est-cooling-load-crah-count`
- Use when: Matching cooling to IT load.
- Request: Estimate cooling for [IT KW], UPS efficiency [%], lighting [KW], room [FT2], delta-T [F], redundancy [N+1/N+2], cooling type [CRAH/IN-ROW/REAR-DOOR/LIQUID].
- Deliver: total heat (kW, BTU/h, tons), airflow (CFM), unit count with redundancy, and hot/cold aisle containment notes.

## Estimate PUE and energy cost
- ID: `est-pue-energy-cost`
- Use when: Benchmarking or business case.
- Request: Estimate PUE and annual energy cost for [IT KW] with UPS efficiency [%], transformer losses [%], cooling type and efficiency [KW/TON OR PUE CONTRIBUTION], lighting/misc [KW], utility rate [$/KWH], hours [8760].
- Deliver: load breakdown table, PUE, annual kWh and cost, and top 5 improvement opportunities with savings estimates.

## Size a standby generator for a data center
- ID: `size-standby-gen-data-center`
- Use when: Backup power design.
- Request: Size generator(s) for a data center with IT [KW], UPS [MODEL/RATING/EFFICIENCY, RECHARGE %], mechanical loads [KW, LARGEST MOTOR], misc [KW], redundancy [N+1], fuel autonomy [HOURS].
- Deliver: load build-up, step-load sequence, kW/kVA selection with rating type (standby/prime/data center continuous), fuel tank size, and harmonic/UPS compatibility notes.

## Design an IT room per NEC 645
- ID: `design-it-room-per-nec`
- Use when: Small server room in an office.
- Request: Design electrical for a server room [FT2, RACKS, KW], dedicated HVAC [Y/N], fire suppression [TYPE]. Determine if NEC 645 applies (645.4 conditions) and design branch circuits (645.5), disconnecting means/EPO (645.10), underfloor/cable rules, grounding/bonding, UPS.
- Deliver: compliance checklist, panel schedule, and EPO design notes.

## Write a data center electrical basis of design
- ID: `write-data-center-elec-basis`
- Use when: Kickoff document for a project.
- Request: Write an electrical Basis of Design for [DATA CENTER PROJECT]: capacity [MW IT], phases, target [TIER/RATING], utility [SERVICE], topology [2N/N+1/BLOCK REDUNDANT], UPS/battery, generator, distribution voltage, rack density, monitoring, codes.
- Deliver: BOD document in markdown with design criteria tables and assumptions.

## Compare 2N vs N+1 vs block redundant topologies
- ID: `compare-2n-vs-n-1`
- Use when: Choosing distribution topology.
- Request: Compare 2N, distributed redundant (catcher/block) and N+1 topologies for [IT MW] with [RACK DENSITY], cost sensitivity [HIGH/MEDIUM], maintenance strategy.
- Deliver: comparison table (availability characteristics, stranded capacity, capital cost index, efficiency at typical load, complexity), and recommendation.

## Plan high-density AI rack power and cooling
- ID: `plan-high-density-ai-rack`
- Use when: GPU clusters at 30-100+ kW per rack.
- Request: Plan power and cooling for [NUMBER] AI racks at [KW/RACK], cooling [DIRECT-TO-CHIP/REAR-DOOR/IMMERSION], room [EXISTING/NEW].
- Deliver: power distribution (voltage, busway, circuits per rack, A/B), UPS/generator impact, liquid cooling heat split (liquid vs air), CDU sizing basis, floor loading notes, and phasing.

## Troubleshoot UPS alarms or bypass events
- ID: `troubleshoot-ups-alarms-or-bypass`
- Use when: UPS went to bypass or battery unexpectedly.
- Request: Troubleshoot UPS [MAKE/MODEL, TOPOLOGY]: event log [PASTE EVENTS], load [KW], input conditions [VOLTAGE/FREQUENCY, GENERATOR?], battery age [YEARS].
- Deliver: likely causes ranked (overload, input out of tolerance, generator frequency, battery failure, fan/temp, inverter fault), checks, and corrective/preventive actions.

## Create a data center commissioning plan (L1-L5)
- ID: `create-data-center-commissioning-plan`
- Use when: Preparing integrated systems testing.
- Request: Create a commissioning plan for [DATA CENTER] with systems [UTILITY, GENERATORS, UPS, PDUs, COOLING, BMS/EPMS].
- Deliver: Level 1-5 activities, load bank requirements, IST scenarios (utility loss, UPS module failure, maintenance bypass, cooling failure), acceptance criteria, and roles.

## Build a capacity planning spreadsheet
- ID: `build-capacity-planning-spreadsheet`
- Use when: Tracking power by rack and circuit.
- Request: Design a capacity tracking spreadsheet for [NUMBER] racks with A/B circuits: columns for rack, circuit A/B, breaker, measured kW, failover threshold, % used, alarm flags, cooling zone, UPS source.
- Deliver: column definitions with formulas (e.g., failover % = (A+B)/usable single-side), conditional-formatting rules, and summary dashboard metrics.

## Specify a UPS for procurement
- ID: `specify-ups-procurement`
- Use when: Writing a UPS spec.
- Request: Write a UPS specification for [KW/KVA], topology [DOUBLE CONVERSION], modularity, redundancy, efficiency at [25/50/75/100%] load, battery [TYPE/RUNTIME], bypass and maintenance bypass, monitoring, testing (FAT), warranty and service.
- Deliver: CSI-style spec (26 33 53) in markdown with a bidder compliance table.

## Explain redundancy levels to executives
- ID: `explain-redundancy-levels-executives`
- Use when: Budget approval for a data center.
- Request: Explain to [EXECUTIVES] the cost and risk tradeoffs of [TIER II vs TIER III vs TIER IV] for [BUSINESS CONTEXT], with estimated costs [IF KNOWN].
- Deliver: plain-language comparison, what failures each level survives, maintenance impact, and a recommendation tied to business downtime cost.

## Quick estimate of server room power and cooling
- ID: `quick-est-server-room-power`
- Use when: Early budget for an IT closet.
- Request: Quick estimate for an IT room with [NUMBER] racks/devices [LIST OR KW], UPS runtime [MIN].
- Deliver: total kW, UPS kVA, circuits needed, BTU/h and tons of cooling, and a one-line verdict on whether existing [HVAC/ELECTRICAL CAPACITY] is sufficient.

## Review a single-line for concurrent maintainability
- ID: `review-single-line-concurrent-maintainability`
- Use when: Design review.
- Request: Review this data center one-line [DESCRIBE: UTILITY, MV, GENERATORS, SWITCHGEAR, UPS, PDUs, STS, RPPs]. Walk each component and determine if it can be taken out of service without dropping critical load; identify single points of failure and maintenance hazards.
- Deliver: component-by-component table and recommendations.

## Plan lithium-ion UPS battery compliance
- ID: `plan-lithium-ion-ups-battery`
- Use when: Choosing Li-ion for UPS.
- Request: Assess lithium-ion UPS batteries for [KWH/ROOM] vs VRLA: code requirements (NFPA 855, IFC 1207 thresholds, UL 9540/9540A), room separation, detection/suppression, ventilation, BMS.
- Deliver: compliance checklist, comparison table (footprint, life, TCO), and AHJ questions.

## Design EPMS/DCIM monitoring
- ID: `design-epms-dcim-monitoring`
- Use when: Visibility into power chain.
- Request: Design an EPMS/DCIM monitoring scope for [DATA CENTER]: meters at [SWITCHGEAR, UPS, PDUs, RPPs, RACKS], environmental sensors, alarms, integration with BMS.
- Deliver: point list by level, communication architecture, alarm thresholds, dashboards/KPIs (PUE, capacity, redundancy status), and reporting.

## Calculate data hall white space capacity
- ID: `calculate-data-hall-white-space`
- Use when: Fitting racks in a room.
- Request: Calculate capacity of a data hall [DIMENSIONS, CLEARANCES, COLUMN GRID] with racks [WIDTH x DEPTH], aisle widths [HOT/COLD], containment [TYPE], power per rack [KW].
- Deliver: max rack count and layout description, total IT kW, power and cooling density per ft2, and constraints (floor loading, egress).
