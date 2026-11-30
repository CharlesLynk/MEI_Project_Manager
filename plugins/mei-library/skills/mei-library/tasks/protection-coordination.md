# Protection Coordination - task templates

Method and reference data: [topics/protection-coordination.md](../topics/protection-coordination.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Full coordination study
- ID: `full-coord-study`
- Use when: New system needs all device settings.
- Request: Perform a protection coordination study for [FACILITY]: one-line [DESCRIPTION WITH DEVICES, CT RATIOS, TRIP UNITS, FUSES], fault data [MAX/MIN PER BUS], utility device [TYPE, SETTINGS], transformers [KVA, %Z], large motors [DATA].
- Deliver: device settings table, TCC path list with findings, coordination time intervals achieved, damage curve protection checks, and recommendations.

## Set LSIG trip units
- ID: `set-lsig-trip-units`
- Use when: Setting LV power breaker trip units.
- Request: Recommend LSIG settings for a [MAIN/FEEDER] breaker [FRAME, SENSOR, PLUG] serving [LOAD DESCRIPTION, MAX LOAD A], downstream largest device [TYPE, RATING, INST PICKUP], upstream device [TYPE, SETTINGS], fault at bus [KA BOLTED, ARCING KA].
- Deliver: long-time pickup/delay, short-time pickup/delay/I2t, instantaneous, ground fault pickup/delay with reasoning and NEC 230.95/240.87 checks.

## Set an overcurrent relay for a transformer feeder
- ID: `set-overcurrent-relay-xfmr-feeder`
- Use when: MV feeder relay protecting a transformer.
- Request: Set 50/51 and 50N/51N on a [KV] feeder relay, CT [RATIO], protecting a [KVA, %Z, CONNECTION] transformer, secondary main [TYPE, SETTINGS], system grounding [METHOD], utility upstream [SETTINGS].
- Deliver: pickups, curve (IEEE U1-U5), time dial with calculated operating times at key currents, inrush and damage curve checks, CTI to upstream/downstream, and secondary amps for the relay.

## Selective coordination for emergency system
- ID: `selective-coord-emergency-system`
- Use when: NEC 700.32 compliance must be proven.
- Request: Demonstrate selective coordination per NEC [700.32/701.32/620.62/517.31(G)] for the emergency system: ATS [RATING], panels and breakers [TYPES, FRAMES, RATINGS], fault levels [KA PER BUS], generator and normal source paths.
- Deliver: device pair table using manufacturer selectivity tables or fuse ratios, pass/fail per pair to the available fault, problem pairs with fixes, and a compliance statement draft.

## Review someone's TCC
- ID: `review-someones-tcc`
- Use when: Checking a submitted coordination plot.
- Request: Review this TCC/settings: [DEVICES AND SETTINGS ON THE PLOT, FAULT LEVELS, DAMAGE CURVES SHOWN]. Check overlaps including tolerance bands, CTI margins, inrush and motor starting clearance, transformer and cable damage protection, ground fault coordination, arcing current region.
- Deliver: findings table (pair, issue, fault range, recommended setting change).

## Troubleshoot a non-selective trip
- ID: `troubleshoot-non-selective-trip`
- Use when: The main tripped instead of the feeder.
- Request: Investigate a non-selective trip: event [DESCRIPTION, FAULT LOCATION], devices that operated [LIST], settings [AS-FOUND], relay/trip unit event logs [DATA IF AVAILABLE], fault level [KA].
- Deliver: probable sequence of events, why selectivity was lost (instantaneous overlap, GF settings, ZSI wiring, CT saturation), corrective settings, and tests to verify.

## Fuse coordination
- ID: `fuse-coord`
- Use when: Fuses in series need selectivity.
- Request: Coordinate fuses: upstream [CLASS, RATING], downstream [CLASS, RATINGS], fault level [KA], loads [DESCRIPTION].
- Deliver: selectivity ratio check per manufacturer tables, time-current overlap check in the overload region, recommended ratings/classes, and impact on arc flash (current-limiting effect).

## Ground fault protection scheme
- ID: `ground-fault-prot-scheme`
- Use when: Designing GFP for a 480Y/277 V service.
- Request: Design ground fault protection for a [A] 480Y/277 V service with feeders [LIST].
- Deliver: main GFP pickup and delay within 230.95 limits, feeder GFP levels (215.10 and healthcare 517.17 additional level if applicable), coordination steps, ZSI recommendation, neutral sensor placement for multiple sources, and performance testing requirement.

## Motor protection coordination
- ID: `prot-coord-motor-prot-coord`
- Use when: Checking motor starting vs protective devices.
- Request: Coordinate protection for motor [HP, V, FLA, LRA, START TIME, SF]: overload class [10/20/30], SCPD [TYPE, RATING, INST SETTING], upstream feeder device [SETTINGS].
- Deliver: starting curve vs OL and SCPD clearance (including asymmetrical inrush), stall protection check, coordination with feeder, and recommended settings.

## Coordination vs arc flash trade-off
- ID: `coord-vs-arc-flash-trade`
- Use when: Incident energy is too high at a bus.
- Request: Reduce incident energy at [BUS] (currently [CAL/CM2] at [ARCING KA], upstream device [SETTINGS]) while keeping coordination with [DOWNSTREAM DEVICES].
- Deliver: options (lower short-time, instantaneous with ZSI, maintenance switch/ERMS, differential, arc detection), estimated new clearing time and energy, coordination penalty for each, and recommendation meeting 240.87.

## Setting sheet for field technicians
- ID: `setting-sheet-field-technicians`
- Use when: Issuing settings for commissioning.
- Request: Produce relay/trip unit setting sheets for devices [LIST WITH MODELS] from these study settings [TABLE].
- Deliver: one sheet per device with device ID, location, model, CT/PT ratios, each function enabled/disabled, pickup in primary and secondary units, delays, curve, as-left columns, and signature fields for NETA testing.

## Quick relay operating time
- ID: `quick-relay-operating-time`
- Use when: Need relay time at a given current fast.
- Request: Quick calc: relay curve [IEEE U1/U2/U3 or IEC], pickup [A PRIMARY], time dial [TD], fault current [A].
- Deliver: multiple of pickup, operating time using the IEEE C37.112 equation with constants shown, and the time at 2 other currents [VALUES] for comparison.

## Transformer protection philosophy
- ID: `xfmr-prot-philosophy`
- Use when: Defining protection for a large transformer.
- Request: Define protection for a [MVA] [KV/KV] transformer, connection [TYPE], grounding [METHOD], importance [CRITICAL/STANDARD].
- Deliver: recommended functions (87T, 50/51, 51G/50N, 63 sudden pressure, 49, 26/71) per IEEE C37.91, CT requirements, settings approach, and a protection one-line description.

## Explain coordination to management
- ID: `explain-coord-management`
- Use when: Justifying a coordination study budget.
- Request: Explain to plant management why a protection coordination study and settings update are needed for [FACILITY], given [RECENT EVENTS/CHANGES].
- Deliver: plain-language explanation of selectivity, outage cost impact, safety (arc flash), code requirements, scope and typical duration, and a 5-bullet business case.

## Breaker selectivity table check
- ID: `breaker-selectivity-table-check`
- Use when: Verifying MCCB pairs in the instantaneous region.
- Request: Check selectivity between upstream [BREAKER MODEL, FRAME, TRIP SETTINGS] and downstream [BREAKER MODEL, RATING] at available fault [KA].
- Deliver: explanation of why curve overlap is not conclusive, what the manufacturer selectivity table value means, how to read it for this pair, pass/fail at [KA], and alternatives if it fails.

## Utility coordination request
- ID: `utility-coord-request`
- Use when: Coordinating with the utility's upstream device.
- Request: Prepare a coordination submission to [UTILITY] for a [KV] customer service: our main protection [RELAY, CT, PROPOSED SETTINGS], transformer [DATA], utility device [IF KNOWN].
- Deliver: cover letter text, settings table, TCC description showing margins to the utility device, and the list of utility data requested.

## Coordination spreadsheet
- ID: `coord-spreadsheet`
- Use when: Hand-checking relay curves in Excel.
- Request: Build a spreadsheet to plot relay curves for [NUMBER] relays with IEEE C37.112 curves.
- Deliver: input table layout (pickup, TD, curve constants A, B, p), current range column (log steps from 1.1x pickup to max fault), operating time formulas, CTI calculation between adjacent relays at [FAULT CURRENTS], and instructions for a log-log chart.

## Generator protection and coordination
- ID: `gen-prot-coord`
- Use when: Standby generator breaker settings.
- Request: Coordinate a [KW, V] generator breaker [TYPE] with downstream ATS and distribution [DEVICES], generator decrement curve [X''d, X'd, EXCITATION SUPPORT Y/N], alternator damage curve [IF AVAILABLE].
- Deliver: settings that protect the alternator, still clear downstream faults with limited fault current, selectivity per 700.32, and verification approach.

## Review a protection settings submittal
- ID: `review-prot-settings-submittal`
- Use when: Contractor submitted relay files.
- Request: Review this relay settings submittal [EXPORTED SETTINGS SUMMARY] against the approved coordination study [SETTINGS TABLE].
- Deliver: discrepancy table (device, function, study value, submitted value, impact), missing functions, logic/trip matrix concerns, and approval recommendation.

## Code compliance check of overcurrent protection
- ID: `code-compliance-check-overcurrent-prot`
- Use when: Verifying NEC overcurrent requirements.
- Request: Check NEC [EDITION] overcurrent protection compliance for: [LIST OF DEVICES, RATINGS, CONDUCTORS, LOCATIONS].
- Deliver: checklist covering 240.4 conductor protection, 240.6 standard sizes, 240.21 taps, 240.87 arc energy reduction, 230.95/215.10 GFP, 450.3 transformers, 430.52 motors, and selective coordination articles, with pass/fail and corrective actions.
