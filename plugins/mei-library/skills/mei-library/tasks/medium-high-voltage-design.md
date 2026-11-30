# Medium/High-Voltage Design - task templates

Method and reference data: [topics/medium-high-voltage-design.md](../topics/medium-high-voltage-design.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Develop an MV distribution scheme
- ID: `develop-mv-dist-scheme`
- Use when: Laying out a campus or plant MV system.
- Request: Develop the MV distribution for [FACILITY], utility supply [KV, FAULT MVA, X/R, NUMBER OF FEEDS], demand [MVA NOW/FUTURE], load centers [LIST WITH MVA AND DISTANCES], reliability target [N/N+1/2N].
- Deliver: recommended voltage and configuration with justification, one-line description, equipment schedule (switchgear, transformers, cables), grounding method, and a list of follow-up studies.

## Compare distribution configurations
- ID: `compare-dist-configurations`
- Use when: Deciding radial vs selective vs loop.
- Request: Compare simple radial, primary selective, secondary selective and loop configurations for [FACILITY] with [N] substations of [KVA EACH] and critical loads [DESCRIPTION].
- Deliver: comparison table (reliability, outage impact, maintenance flexibility, relative cost, footprint, complexity) and a recommendation with an outage scenario walk-through.

## Select MV system grounding
- ID: `select-mv-system-grounding`
- Use when: Choosing solid, LRG or HRG.
- Request: Recommend the system grounding for a [KV] system serving [LOAD TYPES], continuity needs [DESCRIPTION], cable lengths [TOTAL FT] (charging current if known [A]).
- Deliver: comparison of solid, low-resistance, high-resistance and ungrounded options, recommended method, resistor rating (ohms, A, time), relaying approach, and cable insulation level implication (100/133%).

## Size MV feeder cable
- ID: `size-mv-feeder-cable`
- Use when: Selecting a 5-35 kV feeder cable.
- Request: Size an MV cable for [LOAD MVA] at [KV], installation [DUCT BANK/TRAY/CONDUIT IN AIR], length [FT], soil rho [C-CM/W], grounding [METHOD], fault [KA, CLEARING TIME].
- Deliver: insulation type and level, conductor size from NEC 311.60 or Neher-McGrath basis, short-circuit withstand of conductor and shield (ICEA P-32-382), voltage drop, termination/splice notes, and pulling considerations.

## Insulation coordination and arresters
- ID: `insulation-coord-arresters`
- Use when: Selecting BIL and surge arresters.
- Request: Perform an insulation coordination check for a [KV] system, grounding [METHOD], equipment BILs [LIST], overhead line exposure [Y/N], altitude [FT].
- Deliver: arrester class and MCOV/duty-cycle rating per location, protective margins (BIL / protective level) versus 20% minimum, lead length guidance per IEEE C62.22, and altitude correction notes.

## Review MV switchgear specification
- ID: `review-mv-switchgear-spec`
- Use when: Checking a metal-clad spec before bid.
- Request: Review this MV switchgear specification: [PASTE SPEC SECTIONS OR KEY DATA]. System [KV, FAULT KA, X/R, GROUNDING]. Check standards (C37.20.2/.3/.7), ratings (voltage class, BIL, continuous, interrupting, close-and-latch), arc-resistant type, relays, CT/VT, control power, testing.
- Deliver: findings table with recommended spec changes and missing items.

## Utility interconnection checklist
- ID: `utility-interconnection-checklist`
- Use when: Preparing a primary-service application.
- Request: Prepare a utility primary-service interconnection package outline for [UTILITY NAME/TYPE], service [KV], load [MVA], onsite generation [Y/N, KW].
- Deliver: checklist of utility requirements to confirm (metering, protection relays, ownership demarcation, fault data, transfer trip), documents to submit, typical review timeline questions, and a list of design decisions dependent on utility answers.

## Quick MV fault and current estimate
- ID: `quick-mv-fault-current-est`
- Use when: Fast sanity check of ratings.
- Request: Quick estimate: utility [KV], fault [MVA], transformer [MVA, %Z] stepping to [KV].
- Deliver: primary and secondary full-load currents, fault current at both sides (infinite and with source), recommended breaker continuous and interrupting ratings, and a one-line verdict.

## Duct bank and manhole layout
- ID: `duct-bank-manhole-layout`
- Use when: Routing MV cables underground.
- Request: Lay out an MV duct bank from [ORIGIN] to [DESTINATION], length [FT], circuits [NUMBER, KV, CABLE SIZE], bends [DESCRIPTION], soil [RHO, TEMP].
- Deliver: duct configuration (rows x columns, duct size, spacing, spares), burial depth basis, mutual heating ampacity note, manhole/pull point locations based on pulling tension and sidewall pressure estimates, and drawing notes.

## Explain MV options to an owner
- ID: `explain-mv-options-owner`
- Use when: A client must approve an MV scheme.
- Request: Explain to an owner/facility manager why [RECOMMENDED MV SCHEME] is proposed for [FACILITY] versus [ALTERNATIVE].
- Deliver: plain-language summary of reliability, safety, maintenance, staffing (qualified persons for MV), cost and lifecycle, with a simple outage scenario table and 3 questions the owner needs to answer.

## MV transformer specification
- ID: `mv-xfmr-spec`
- Use when: Writing a liquid or dry MV transformer spec.
- Request: Write a transformer specification for [MVA], [PRIMARY KV]-[SECONDARY KV], [LIQUID/DRY], cooling [ONAN/ONAF or AA/FA], installation [INDOOR/OUTDOOR], grounding [METHOD].
- Deliver: specification bullets (ratings, %Z and tolerance, BIL, taps, winding material, efficiency, sound, accessories, protection devices, testing per C57.12.90/.91, documentation) in Division 26 format.

## Review an MV one-line
- ID: `review-mv-one-line`
- Use when: Peer review of a medium-voltage design.
- Request: Peer-review this MV one-line: [DESCRIPTION OR LIST OF EQUIPMENT, RATINGS, CTS, RELAYS]. Check voltage class, BIL, interrupting duties, grounding consistency, insulation levels, arrester placement, relay functions (50/51, 50N/51N, 87, 27/59, 81), interlocks, metering.
- Deliver: findings table (issue, risk, recommendation, priority).

## Motor starting on MV bus
- ID: `medium-high-motor-starting-on-mv-bus`
- Use when: Large MV motor start may sag the bus.
- Request: Estimate motor starting voltage dip for a [HP] [KV] motor, LRA [x FLA or code letter], starting method [ATL/RVSS/AUTOTRANSFORMER/VFD], bus fault level [MVA], transformer [MVA, %Z].
- Deliver: dip estimate at motor terminals and upstream bus, comparison of starting methods, acceptability vs 10-15% criteria, and when a dynamic motor starting study is required.

## Value-engineer an MV design
- ID: `value-engineer-mv-design`
- Use when: Reducing cost of a medium-voltage scope.
- Request: Value-engineer this MV design: [SUMMARY]. Consider metal-enclosed vs metal-clad, fused switches vs breakers, cable size/route, aluminum conductor, transformer sizes and fan ratings, arc-resistant scope.
- Deliver: options table with savings estimate, reliability/safety impact, and a recommendation that preserves code compliance.

## NEC over-1000 V compliance check
- ID: `nec-over-1000-v-compliance`
- Use when: Verifying an MV room or yard against NEC.
- Request: Check NEC [EDITION] compliance for this MV installation: [DESCRIPTION: ROOM/YARD, EQUIPMENT, VOLTAGE, WIRING METHOD, FENCING].
- Deliver: checklist covering 110.31 enclosures, 110.34 working space and illumination, wiring methods (Article 305/311), burial depth, shielding/grounding, warning signs, and fence requirements, with pass/fail and fixes.

## MV cable failure troubleshooting
- ID: `mv-cable-failure-troubleshooting`
- Use when: Splices or terminations keep failing.
- Request: Troubleshoot repeated MV cable failures: cable [TYPE, KV, INSULATION LEVEL], age [YEARS], failure locations [SPLICE/TERMINATION/MID-RUN], grounding [METHOD], test history [VLF/TAN DELTA/PD RESULTS], environment [WET/DUCT/TRAY].
- Deliver: ranked root-cause hypotheses, diagnostic tests (IEEE 400 series) to confirm, and repair vs replace recommendation.

## Equipment list spreadsheet
- ID: `equipment-list-spreadsheet`
- Use when: You need an MV equipment register.
- Request: Create an MV equipment list for [PROJECT] from this one-line description: [DESCRIPTION].
- Deliver: CSV-formatted table with Tag, Description, Location, kV class, BIL, Continuous A, Interrupting kA, Standard, Grounding, Relays, CT ratio, Notes, ready to paste into Excel.

## Upgrade an existing 4.16 kV system
- ID: `upgrade-existing-4-16-kv`
- Use when: Converting or expanding an old MV system.
- Request: Evaluate upgrading an existing [4.16 KV / 2.4 KV] system: equipment age and condition [DESCRIPTION], current demand [MVA], future demand [MVA], utility options [KV].
- Deliver: options (keep and reinforce, convert to 13.8 kV, hybrid), pros/cons, phasing plan to minimize outages, rough order cost ranking, and risks.

## Arc-resistant switchgear decision
- ID: `arc-resistant-switchgear-decision`
- Use when: Deciding if arc-resistant gear is justified.
- Request: Assess whether arc-resistant switchgear (IEEE C37.20.7) is justified for [FACILITY], [KV], fault [KA], operations practices [REMOTE RACKING Y/N, STAFFING], room [DIMENSIONS, CEILING HEIGHT].
- Deliver: benefits vs constraints (plenum/venting, room height, cost, accessibility type 2B), alternatives (remote racking, arc detection, maintenance mode), and recommendation.

## Commissioning test list for MV
- ID: `commissioning-test-list-mv`
- Use when: Planning acceptance testing of new MV gear.
- Request: Create an acceptance testing plan for new MV equipment: [LIST: SWITCHGEAR, TRANSFORMERS, CABLES, RELAYS, ARRESTERS] per NETA ATS.
- Deliver: test matrix (equipment, test, standard, acceptance criteria, responsible party, hold point), energization sequence, and documentation required for handover.
