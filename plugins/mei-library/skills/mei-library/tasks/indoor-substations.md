# Indoor Substations - task templates

Method and reference data: [topics/indoor-substations.md](../topics/indoor-substations.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Design an indoor unit substation
- ID: `design-indoor-unit-substation`
- Use when: New MV-to-LV substation inside a building.
- Request: Design an indoor unit substation: primary [KV, FAULT KA, GROUNDING], secondary [V], demand [KVA], growth [%], nonlinear load [%], configuration [SINGLE/DOUBLE-ENDED], room [DIMENSIONS, FIRE RATING, CEILING HEIGHT].
- Deliver: transformer kVA/type/rise/%Z, primary switch and fuse selection, secondary main and bus, secondary fault current, room requirements (NEC 450, 110.26/110.34), ventilation, and an equipment schedule.

## Do I need a vault?
- ID: `do-i-need-vault`
- Use when: Deciding fire separation for an indoor transformer.
- Request: Determine NEC 450 room/vault requirements for a [KVA] [DRY VPI/CAST/K-CLASS LIQUID/MINERAL OIL] transformer, [PRIMARY KV], location [DESCRIPTION, NEARBY COMBUSTIBLES, SPRINKLERED Y/N].
- Deliver: applicable section (450.21/450.23/450.26), required construction (rating, doors, sills, ventilation, drainage), alternatives that avoid a vault, and a compliance summary.

## Transformer room ventilation
- ID: `xfmr-room-ventilation`
- Use when: Sizing exhaust or cooling for a transformer room.
- Request: Calculate ventilation for an electrical room with transformers [KVA, NO-LOAD AND LOAD LOSSES OR EFFICIENCY], expected loading [%], other gear losses [KW], max room temp [F], outdoor design temp [F].
- Deliver: heat load in kW and Btu/h, airflow CFM for natural/mechanical ventilation, or cooling tons if closed room, vault opening area if applicable (450.45), and notes to the mechanical engineer.

## Primary fuse selection
- ID: `primary-fuse-selection`
- Use when: Choosing E-rated fuses for a transformer primary.
- Request: Select primary fuses for a [KVA], [PRIMARY KV]/[SECONDARY V], [%Z] transformer, connection [DELTA-WYE], secondary main [TYPE, SETTINGS].
- Deliver: candidate E-ratings, inrush check (12x FLA at 0.1 s, 25x at 0.01 s), damage curve protection including Delta-wye shift, 450.3(A) maximum, coordination with secondary main, and recommended fuse.

## Double-ended substation sizing
- ID: `double-ended-substation-sizing`
- Use when: Designing a secondary-selective substation.
- Request: Size a double-ended substation for total demand [KVA] split [BUS A KVA / BUS B KVA], growth [%], critical load [DESCRIPTION].
- Deliver: transformer AA/FA rating to carry full load with tie closed, %Z selection, main-tie-main ratings, fault duty with tie closed vs open, interlocking scheme (2-of-3 or auto-transfer), and operating modes table.

## Electrical room layout review
- ID: `elec-room-layout-review`
- Use when: Architect's room layout needs validation.
- Request: Review this substation room layout: room [L x W x H], door sizes/locations [DESCRIPTION], equipment [LIST WITH FOOTPRINTS, FRONT/REAR ACCESS], structural slab rating [PSF].
- Deliver: checks for working space (110.26/110.34), exits and panic hardware, dedicated space, equipment removal path, floor loading, housekeeping pads, ventilation openings, and a list of required changes.

## Transformer technology comparison
- ID: `xfmr-technology-comparison`
- Use when: Choosing dry, cast-coil or natural ester.
- Request: Compare VPI dry-type, cast-coil and less-flammable liquid (natural ester) transformers for a [KVA] indoor substation at [KV] in [ENVIRONMENT].
- Deliver: comparison table (NEC 450 room requirements, losses/efficiency, overload capability, footprint, weight, noise, moisture tolerance, maintenance, cost index, life) and a recommendation.

## Quick secondary fault current
- ID: `quick-secondary-fault-current`
- Use when: Fast check of switchgear AIC for a new transformer.
- Request: Quick estimate: [KVA] transformer, [%Z], secondary [V], primary source [MVA OR INFINITE], motor load [HP].
- Deliver: secondary FLA, bolted fault current (infinite and with source), motor contribution, total, and minimum switchgear AIC rating recommended.

## Transformer submittal review
- ID: `xfmr-submittal-review`
- Use when: Vendor transformer data needs approval.
- Request: Review this transformer submittal: [KEY DATA: KVA, VOLTAGES, BIL, %Z, TEMP RISE, LOSSES, SOUND, DIMENSIONS, WEIGHT, ACCESSORIES, TESTS] against the specification [REQUIREMENTS].
- Deliver: compliance table, deviations with impact (e.g. %Z out of tolerance changes fault and arc flash), DOE efficiency check, and approval recommendation.

## Unit substation specification
- ID: `unit-substation-spec`
- Use when: Writing the Division 26 spec section.
- Request: Write a specification for indoor unit substations for [PROJECT]: primary [KV], transformer [KVA, TYPE], secondary [V, GEAR TYPE].
- Deliver: Division 26 outline (Part 1 General, Part 2 Products, Part 3 Execution) with ratings, construction, primary section, transformer, secondary gear, metering, interlocks, factory and field tests, spare parts and training.

## Explain substation decisions to a facility manager
- ID: `explain-substation-decisions-facility-manager`
- Use when: Owner asks why the substation costs so much.
- Request: Explain to a facility manager the main choices in this indoor substation design [SUMMARY]: transformer type, double-ended vs single, room fire rating, ventilation, arc-flash features.
- Deliver: plain-language explanation of each choice, what it costs vs what it protects, maintenance implications, and a summary table.

## Replace an aging substation
- ID: `replace-aging-substation`
- Use when: Existing substation near end of life.
- Request: Plan replacement of an existing indoor substation: existing [AGE, KVA, TYPE, CONDITION FINDINGS], load data [PEAK KW], constraints [OUTAGE WINDOWS, ROOM ACCESS, TEMPORARY POWER OPTIONS].
- Deliver: replace-in-kind vs upsize decision, temporary power strategy, phased outage plan, demolition/rigging route considerations, and risk register.

## Value-engineer a substation
- ID: `value-engineer-substation`
- Use when: Reducing substation cost.
- Request: Value-engineer this indoor substation: [DESIGN SUMMARY]. Consider fan-cooled rating instead of larger kVA, fused switch vs breaker primary, aluminum windings/bus, temperature rise options, single vs double-ended, gear AIC tier, room location.
- Deliver: options table (change, savings, risk to reliability/safety/code, lifecycle impact) and recommended set.

## Neutral grounding of the secondary
- ID: `neutral-grounding-secondary`
- Use when: Defining SDS bonding at the substation.
- Request: Define grounding and bonding for the secondary of a [KVA] [PRIMARY KV]-[SECONDARY V] substation, secondary gear [DESCRIPTION], GFP [Y/N], building steel/water pipe available [Y/N].
- Deliver: system bonding jumper location (one point only), supply-side bonding jumper and GEC sizes (250.30, 250.66, 250.102(C)(1)), neutral sensor placement for GFP, and a detail description.

## Harmonic loading on transformers
- ID: `harmonic-loading-on-xfmrs`
- Use when: Data center or VFD-heavy substations.
- Request: Evaluate transformer derating for harmonics: [KVA] transformer, load [KVA], harmonic spectrum [ORDER: % OF FUNDAMENTAL] or load type [IT/LED/VFD %].
- Deliver: K-factor or FHL calculation per IEEE C57.110, derated capacity, recommended K-rating or oversizing, and neutral bus sizing advice.

## Troubleshoot an overheating transformer
- ID: `troubleshoot-overheating-xfmr`
- Use when: Transformer temperature alarms or hot room.
- Request: Troubleshoot an overheating indoor transformer: [KVA, TYPE, RISE], measured winding temps [C], load currents [A PER PHASE AND NEUTRAL], room temp [F], fans [WORKING Y/N], ventilation [DESCRIPTION].
- Deliver: loading vs rating, harmonic contribution, ventilation adequacy calc, ranked causes, immediate actions, and permanent fixes.

## Commissioning plan for a unit substation
- ID: `commissioning-plan-unit-substation`
- Use when: Preparing for energization.
- Request: Create a commissioning and energization plan for an indoor unit substation [DESCRIPTION].
- Deliver: NETA ATS test list per component (TTR, insulation resistance, winding resistance, breaker trip tests, relay/trip unit settings verification, ground fault performance test 230.95(C)), pre-energization checklist, energization sequence, and handover documents.

## Equipment and room data sheet
- ID: `equipment-room-data-sheet`
- Use when: Coordinating with architect and structural.
- Request: Produce a coordination data sheet for substation [TAG]: equipment list [ITEMS], weights, dimensions, heat losses, clearances, door/access needs, floor openings, cable entry, ventilation, fire rating.
- Deliver: a table ready for the architect, structural and mechanical engineers, with each item marked as confirmed or to be confirmed with the vendor.

## Code compliance check of an existing substation room
- ID: `code-compliance-check-existing-substation`
- Use when: Audit of an existing electrical room.
- Request: Audit an existing substation room against NEC [EDITION] and NFPA 70E: [ROOM DESCRIPTION, EQUIPMENT, CLEARANCES MEASURED, STORAGE, LABELS, LIGHTING, DOORS].
- Deliver: findings table (condition, requirement, reference, risk level, corrective action), and quick wins vs capital items.

## Spreadsheet of transformer losses and heat
- ID: `spreadsheet-xfmr-losses-heat`
- Use when: Building a heat/ventilation calc table.
- Request: Create a spreadsheet-ready table to compute heat dissipation for transformers and gear in [ROOM]: inputs per item (kVA, no-load loss W, load loss W, load %), formulas for total loss = NL + LL x (load%)^2, Btu/h, CFM = 3.16 x W / dT, and room totals.
- Deliver: CSV block with sample rows for [EQUIPMENT LIST] and the Excel formulas.
