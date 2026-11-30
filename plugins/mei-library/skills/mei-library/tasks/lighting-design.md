# Lighting Design - task templates

Method and reference data: [topics/lighting-design.md](../topics/lighting-design.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Interior lighting calculation
- ID: `interior-lighting-calculation`
- Use when: Determining fixture count for a room.
- Request: Design lighting for [SPACE TYPE], [L x W FT], ceiling [FT], work plane [FT], reflectances [C/W/F], target [FC]. Fixture candidate [TYPE, LUMENS, WATTS, CU TABLE OR SC], environment [CLEAN/MEDIUM/DIRTY].
- Deliver: RCR, CU, LLF breakdown, number of fixtures by lumen method, layout (rows x columns, spacing, S/MH vs SC), achieved maintained fc, LPD, and controls recommendation.

## Warehouse high-bay layout
- ID: `warehouse-high-bay-layout`
- Use when: Lighting racks and aisles.
- Request: Design warehouse lighting: area [L x W], mounting height [FT], rack height [FT], aisle width [FT], aisle orientation [DESCRIPTION], targets horizontal [FC] and vertical on rack faces [FC].
- Deliver: fixture type/distribution (aisle vs wide), spacing along aisles, point-by-point vertical illuminance check at rack face, LPD, occupancy-based dimming per energy code, and fixture schedule.

## Parking lot lighting
- ID: `parking-lot-lighting`
- Use when: Site lighting for a surface lot.
- Request: Design parking lot lighting for [AREA/DIMENSIONS], target average [FC] and uniformity [AVG/MIN OR MAX/MIN], pole height [FT], lighting zone [LZ0-LZ4], property-line limits [FC].
- Deliver: pole quantity and spacing, fixture distribution type and BUG rating, point-by-point approach, light trespass check, exterior LPD/allowance, controls (dusk-to-dawn, after-hours reduction), and branch circuit/voltage drop notes.

## Emergency egress lighting check
- ID: `emergency-egress-lighting-check`
- Use when: Verifying NFPA 101 egress illumination.
- Request: Check egress lighting for [PATH DESCRIPTION: CORRIDORS, STAIRS, DIMENSIONS], emergency fixtures [TYPE, LUMENS/CANDELA, LOCATIONS], power source [UNIT EQUIPMENT/GENERATOR].
- Deliver: point calculations at critical points, average and minimum fc vs 1.0/0.1 fc, max/min ratio vs 40:1, end-of-duration levels, exit sign locations per NFPA 101 7.10, and NEC 700 source requirements.

## LPD energy code compliance
- ID: `lpd-energy-code-compliance`
- Use when: Checking a lighting plan against the energy code.
- Request: Check lighting power density for [BUILDING] under [ASHRAE 90.1 EDITION/IECC EDITION] using [BUILDING AREA/SPACE-BY-SPACE] method: spaces [TYPE, AREA, INSTALLED W].
- Deliver: allowed vs installed W per space and total, pass/fail, trade-offs allowed by the chosen method, and required controls per space type.

## LED retrofit evaluation
- ID: `led-retrofit-evaluation`
- Use when: Replacing fluorescent or HID fixtures.
- Request: Evaluate an LED retrofit: existing fixtures [TYPE, QTY, INPUT W, HOURS/YEAR], proposed [TYPE, LUMENS, W, COST], energy rate [$/KWH], demand charge [$/KW], rebate [$/FIXTURE OR DLC REQUIREMENT].
- Deliver: light level comparison (lumens, LLF), kWh and kW savings, cost, simple payback, maintenance savings, and risks (glare, color, controls compatibility).

## Point-by-point check
- ID: `point-by-point-check`
- Use when: Verifying illuminance at specific points.
- Request: Calculate illuminance at points [COORDINATES] from fixtures [LOCATIONS, MOUNTING HEIGHT, CANDELA AT ANGLES OR PHOTOMETRIC SUMMARY].
- Deliver: horizontal and vertical illuminance per point using inverse-square/cosine law (E = I cos^3 theta / h^2), contribution per fixture table, and totals with LLF applied.

## Review a lighting design
- ID: `review-lighting-design`
- Use when: Peer review of lighting plans and calcs.
- Request: Review this lighting design: [SPACE LIST WITH FIXTURES, CALC RESULTS, CONTROLS NARRATIVE]. Check target illuminance per IES, LLF assumptions, uniformity, glare/UGR, LPD, controls per energy code, emergency lighting, circuiting.
- Deliver: findings table (space, issue, reference, fix) and summary of energy code risk.

## Lighting controls narrative
- ID: `lighting-controls-narrative`
- Use when: Writing a controls sequence for the energy code.
- Request: Write a lighting controls narrative for [BUILDING] with spaces [LIST], energy code [EDITION], system type [STANDALONE/NETWORKED/WIRELESS].
- Deliver: space-by-space control strategy (occupancy/vacancy, daylight, multilevel, time schedule, exterior), sequences of operation, functional testing requirements, and a device schedule.

## Fixture schedule
- ID: `fixture-schedule`
- Use when: Building the luminaire schedule for drawings.
- Request: Create a luminaire schedule for these fixture types [DESCRIPTIONS].
- Deliver: CSV-ready table with Type, Description, Mounting, Lumens, Input W, Efficacy lm/W, CCT, CRI, Voltage, Driver/dimming, Distribution, Listing (UL 1598, damp/wet), Emergency option, Basis of design and 2 approved equals placeholders.

## Quick fixture count
- ID: `quick-fixture-count`
- Use when: Budget estimate of fixtures.
- Request: Quick estimate: how many [FIXTURE TYPE, LUMENS] fixtures for a [SPACE TYPE] of [FT2] at [FC] target? Assume typical CU and LLF for this space.
- Deliver: count, W/ft2, expected maintained fc, and assumptions in 5 lines.

## Explain lighting choices to a client
- ID: `explain-lighting-choices-client`
- Use when: Owner/architect needs to approve fixtures.
- Request: Explain the lighting design for [PROJECT] to the owner/architect: targets, fixture types, color temperature, glare control, controls and energy savings.
- Deliver: one-page plain-language explanation, a comparison of 2 fixture options with pros/cons and cost tiers, and decisions needed from the owner.

## Lighting submittal review
- ID: `lighting-submittal-review`
- Use when: Contractor proposes substitute fixtures.
- Request: Review this lighting submittal/substitution: specified [FIXTURE DATA], proposed [FIXTURE DATA: LUMENS, W, PHOTOMETRY, CCT, CRI, L70, DRIVER, WARRANTY, DLC].
- Deliver: equivalence table, impact on illuminance and LPD, controls compatibility, photometric evidence required (LM-79/LM-80/TM-21), and approval recommendation with conditions.

## Value-engineer lighting
- ID: `value-engineer-lighting`
- Use when: Cutting lighting budget.
- Request: Value-engineer the lighting package [SUMMARY, BUDGET GAP]: consider higher-lumen fixtures with fewer units, standard vs architectural products, simplified controls meeting minimum code, reduced emergency fixtures via generator, mounting heights.
- Deliver: options table (change, savings, light quality impact, code check) and recommended package.

## Classroom lighting design
- ID: `classroom-lighting-design`
- Use when: Schools with whiteboards and AV needs.
- Request: Design classroom lighting: room [L x W x H], windows [ORIENTATION], whiteboard wall [LOCATION], AV mode needs [DESCRIPTION].
- Deliver: horizontal and vertical (board) targets, fixture types (general + wall wash), layout, daylight zones, scene controls (general/AV/daylight), LPD check, and glare notes.

## Troubleshoot flicker or dimming problems
- ID: `troubleshoot-flicker-or-dimming-problems`
- Use when: LEDs flicker or don't dim properly.
- Request: Troubleshoot LED lighting issues: symptom [FLICKER/DROPOUT/POPCORNING/LIMITED RANGE], fixtures [DRIVER TYPE, DIMMING PROTOCOL], dimmer/controls [MODEL, TYPE], wiring [0-10V ROUTING, SHARED NEUTRALS], load per circuit [FIXTURES].
- Deliver: ranked causes (compatibility, minimum load, 0-10V wiring polarity/induced voltage, inrush, harmonics), tests, and fixes.

## Lighting circuiting and inrush check
- ID: `lighting-circuiting-inrush-check`
- Use when: Assigning fixtures to circuits.
- Request: Circuit lighting for [AREA] with fixtures [TYPE, INPUT W, DRIVER INRUSH DATA], voltage [120/277 V], breaker [TYPE, CURVE].
- Deliver: max fixtures per 20 A circuit by continuous load (80%) and by inrush, recommended circuit count, emergency circuit separation, and a circuiting table.

## Exterior light trespass compliance
- ID: `exterior-light-trespass-compliance`
- Use when: Neighbor complaints or local ordinance review.
- Request: Check light trespass and sky glow compliance for [SITE] in lighting zone [LZ], ordinance [LIMITS AT PROPERTY LINE, CURFEW], fixtures [TYPES, BUG RATINGS, LOCATIONS, HEIGHTS].
- Deliver: property-line illuminance estimate approach, BUG rating compliance (IES TM-15, energy code/ordinance), shielding/aiming fixes, and curfew control recommendations.

## Lighting calculation report
- ID: `lighting-calculation-report`
- Use when: Submitting calcs to the owner or AHJ.
- Request: Write a lighting calculation report for [PROJECT] from these results [SPACE RESULTS: AVG, MAX, MIN, UNIFORMITY, LPD].
- Deliver: methodology (software, LLF, reflectances, grid), results table by space vs targets, energy code compliance summary, emergency lighting results, and assumptions/limitations.

## Industrial task lighting for inspection
- ID: `industrial-task-lighting-inspection`
- Use when: Fine inspection stations need high levels.
- Request: Design lighting for an inspection station: task [DESCRIPTION, DEFECT SIZE, SURFACE FINISH], general ambient [FC], workstation [DIMENSIONS], color critical [Y/N].
- Deliver: task illuminance target, general + task light approach, fixture types (CRI >= 90, high CCT if needed), glare and reflection control (veiling reflections), uniformity, and controls.
