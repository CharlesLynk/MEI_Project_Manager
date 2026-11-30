# Lightning Protection - task templates

Method and reference data: [topics/lightning-protection.md](../topics/lightning-protection.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Lightning risk assessment
- ID: `lightning-risk-assessment`
- Use when: Deciding whether a structure needs an LPS.
- Request: Perform an NFPA 780 Annex L simplified risk assessment for [STRUCTURE] at [LOCATION], dimensions L [FT] x W [FT] x H [FT], ground flash density Ng [FL/KM2/YR], surroundings [ISOLATED/SIMILAR/TALLER], construction [TYPE], contents [TYPE], occupancy [TYPE], consequence [CONTINUITY REQUIRED?].
- Deliver: Ae calculation in ft2 and m2, Nd, coefficients C1-C5 with justification, Nc, Nd/Nc ratio and a clear recommendation.

## Air terminal layout for a flat roof
- ID: `air-terminal-layout-flat-roof`
- Use when: Laying out strike termination devices.
- Request: Lay out air terminals for a [SHAPE] roof [L x W FT], height [FT], parapet [Y/N, HEIGHT], rooftop equipment [LIST WITH SIZES].
- Deliver: Class I or II determination, perimeter terminal count and spacing, interior grid for roofs wider than 50 ft, terminals on equipment, cross-run conductors, a terminal schedule table and a coordinate-style layout description I can draw in CAD.

## Rolling sphere check of a complex building
- ID: `rolling-sphere-check-complex-building`
- Use when: Multi-level roofs or adjacent structures need zone verification.
- Request: Check the zone of protection with the 150 ft rolling sphere for [BUILDING DESCRIPTION: ROOF LEVELS, HEIGHTS, SETBACKS, ADJACENT TOWERS].
- Deliver: which lower roofs and walls are protected by upper-level terminals (show the geometric calculation for each), which need their own terminals, and a summary table by roof area.

## Down conductors and grounding design
- ID: `down-conductors-grounding-design`
- Use when: Sizing and placing down conductors and electrodes.
- Request: Design down conductors and grounding for [STRUCTURE], perimeter [FT], height [FT], structural steel [CONTINUOUS? Y/N], soil [TYPE/RESISTIVITY], existing service ground [DESCRIPTION].
- Deliver: number and location of down conductors, conductor material/size, guard requirements near grade, electrode type and quantity, ground ring decision, interconnection with the electrical grounding system, and a bill of materials.

## Side-flash bonding calculation
- ID: `side-flash-bonding-calculation`
- Use when: Deciding whether nearby metal bodies must be bonded.
- Request: Calculate side-flash separation for these metal bodies near LPS conductors: [LIST: ITEM, DISTANCE TO CONDUCTOR, HEIGHT ABOVE NEAREST BOND, MEDIUM AIR/SOLID].
- Deliver: a table with h, Km, required D = (h/6) x Km, actual distance, bond required yes/no, and bonding conductor size.

## Review an LPS shop drawing
- ID: `review-lps-shop-drawing`
- Use when: Checking a contractor submittal.
- Request: Review this lightning protection shop drawing/submittal: [PASTE DESCRIPTION OR NOTES], structure [DIMENSIONS], required certification [UL MASTER LABEL/LPI]. Check against NFPA 780 and UL 96A: material class, terminal height/spacing, corners and ridge ends, two-path rule, bend radius, down conductor count/spacing, grounding, bonding, SPDs.
- Deliver: findings table (item, issue, reference, required correction) and an approval recommendation.

## LPS inspection checklist
- ID: `lps-inspection-checklist`
- Use when: Annual visual inspection or post-roof-work check.
- Request: Create an inspection checklist for the existing LPS at [FACILITY] (installed [YEAR], class [I/II], roof type [TYPE]).
- Deliver: visual inspection items, continuity and ground resistance test steps (method, acceptance notes), common deterioration points, a record form, and recommended inspection frequency per NFPA 780 Annex D.

## Quick strike frequency estimate
- ID: `quick-strike-frequency-est`
- Use when: A client asks "how often will lightning hit this building?"
- Request: Quick estimate: building [L x W x H FT] in [CITY/STATE] (Ng [VALUE] if known), surroundings [DESCRIPTION].
- Deliver: equivalent collection area, expected strikes per year and "one strike every N years", and a one-paragraph explanation in plain language.

## Surge protection coordination
- ID: `surge-prot-coord`
- Use when: Specifying SPDs as part of a lightning protection scheme.
- Request: Specify SPDs for [FACILITY] with LPS: service [VOLTAGE/CONFIGURATION/AMPACITY], distribution levels [LIST], sensitive loads [LIST], telecom/data/coax/fire alarm entries [LIST].
- Deliver: SPD schedule (location, type per UL 1449, MCOV, In, SCCR, lead length guidance), cascade strategy, signal-line protectors, and NEC Art. 242 / NFPA 780 references.

## Post-strike damage investigation
- ID: `post-strike-damage-investigation`
- Use when: Equipment failed after a reported lightning event.
- Request: Investigate suspected lightning damage at [FACILITY] on [DATE/TIME]: damaged equipment [LIST], LPS present [Y/N, DESCRIPTION], SPDs [LIST], grounding [DESCRIPTION].
- Deliver: data to request (lightning detection network report, utility events), physical evidence to look for, likely coupling paths (direct, induced, ground potential rise), conclusions template, and corrective actions.

## Storage tank lightning protection
- ID: `storage-tank-lightning-prot`
- Use when: Protecting flammable liquid tanks.
- Request: Recommend lightning protection for [TANK TYPE: FIXED ROOF/FLOATING ROOF] tank, diameter [FT], height [FT], product [FLAMMABLE LIQUID], shell thickness [IN], seals [TYPE].
- Deliver: NFPA 780 Chapter 7 and API RP 545 requirements summary, shunts/bypass conductors for floating roofs, grounding, bonding of appurtenances, and an inspection list.

## Communication tower / antenna mast protection
- ID: `communication-tower-antenna-mast-prot`
- Use when: Adding antennas or a rooftop mast.
- Request: Design lightning protection and grounding for a [HEIGHT FT] [ROOFTOP MAST/FREE-STANDING TOWER] with [ANTENNAS/COAX LIST] at [SITE].
- Deliver: strike termination, down conductor path, bonding of coax shields at tower top/base/entry, grounding electrode system, single-point entry panel, SPDs on feedlines, and NEC Art. 810/820 and NFPA 780 references.

## Explain LPS to a building owner
- ID: `explain-lps-building-owner`
- Use when: The owner questions the cost or value.
- Request: Explain to a non-technical building owner why [STRUCTURE] does or does not need lightning protection, based on: risk ratio [Nd/Nc], contents [DESCRIPTION], insurance requirement [Y/N], estimated cost [$].
- Deliver: a one-page memo in plain English covering risk, what an LPS does and does not do (surge protection is separate), maintenance needs, and a recommendation.

## Bill of materials and cost estimate
- ID: `bill-materials-cost-est`
- Use when: Budgeting an LPS installation.
- Request: Prepare a bill of materials for an LPS on [STRUCTURE DESCRIPTION] with [NUMBER] air terminals, [LENGTH FT] roof conductor, [NUMBER] down conductors of [HEIGHT FT], [NUMBER] ground rods, bonding points [LIST], class [I/II], material [COPPER/ALUMINUM].
- Deliver: BOM table (item, spec, quantity, unit), labor-hour estimate by activity, and a budget range with stated assumptions.

## PV array on an LPS-protected roof
- ID: `pv-array-on-lps-protected`
- Use when: Adding solar panels to a roof with lightning protection.
- Request: Integrate a rooftop PV array [SIZE kW, LAYOUT, RACKING TYPE] with the existing LPS [DESCRIPTION].
- Deliver: whether arrays are within the zone of protection (rolling sphere/height check), additional terminals needed, separation distance vs bonding decision, DC SPDs per NEC 690/242, and a coordination note for the PV installer.

## Code compliance summary for permit
- ID: `code-compliance-summary-permit`
- Use when: The AHJ or insurer wants a compliance statement.
- Request: Write an NFPA 780 / UL 96A compliance summary for the LPS design of [PROJECT]: design data [PASTE].
- Deliver: compliance matrix (requirement, NFPA 780 section, design provision, complies Y/N), certification path (UL Master Label or LPI), and outstanding items.

## Ground resistance test plan
- ID: `ground-resistance-test-plan`
- Use when: Measuring LPS grounding electrodes.
- Request: Write a ground resistance test procedure for the LPS electrodes at [SITE] using [FALL-OF-POTENTIAL/CLAMP-ON] method, electrode type [RODS/RING], site constraints [PAVED, URBAN].
- Deliver: step-by-step IEEE 81 procedure, probe spacing (62 % rule), safety precautions, data sheet columns, and interpretation guidance (NFPA 780 does not set an ohm limit).

## Retrofit for a historic building
- ID: `retrofit-historic-building`
- Use when: Protecting a structure with aesthetic constraints.
- Request: Propose a discreet LPS retrofit for historic [BUILDING TYPE] with [ROOF MATERIAL, STEEPLE/CHIMNEYS, HEIGHT], restrictions [NO PENETRATIONS/COLOR MATCH].
- Deliver: material and routing options (concealed conductors, color-matched, low-profile terminals), Class determination, grounding without disturbing foundations, and the trade-offs table.

## Specification section 26 41 13
- ID: `spec-section-26-41-13`
- Use when: Writing the LPS specification for bid documents.
- Request: Write CSI section 26 41 13 Lightning Protection for Structures for [PROJECT] with [CLASS I/II], [COPPER/ALUMINUM], certification [UL MASTER LABEL/LPI], SPD requirements [Y/N].
- Deliver: Part 1 General (references, submittals, qualifications, certification), Part 2 Products, Part 3 Execution (installation, inspection, testing, closeout).

## Explosives / flammable-vapor facility protection
- ID: `explosives-flammable-vapor-facility-prot`
- Use when: Structures with explosive or flammable contents.
- Request: Recommend lightning protection for [FACILITY: EXPLOSIVES MAGAZINE/FUEL LOADING RACK/SOLVENT BUILDING] with [DESCRIPTION].
- Deliver: applicable NFPA 780 chapter (7 or 8) requirements in summary, reduced rolling sphere where required, mast/catenary option, bonding of vapor openings, grounding, SPDs, and inspection frequency.
