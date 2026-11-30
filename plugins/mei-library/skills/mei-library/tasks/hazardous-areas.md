# Hazardous Areas (Classified Locations) - task templates

Method and reference data: [topics/hazardous-areas.md](../topics/hazardous-areas.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Area classification for a process unit
- ID: `area-classification-process-unit`
- Use when: Creating an area classification drawing.
- Request: Classify the area around [PROCESS UNIT] handling [MATERIALS WITH FLASH POINT, AIT, LFL, VAPOR DENSITY], equipment [PUMPS, COMPRESSORS, VALVES, VENTS, OPEN VESSELS], indoor/outdoor [ ], ventilation [DESCRIPTION]. Use [DIVISION/ZONE] system per NFPA 497 or API RP 500/505.
- Deliver: material property table, release source list with classification and extent, plan/elevation description for the drawing, and assumptions.

## Equipment suitability check
- ID: `equipment-suitability-check`
- Use when: Verifying a nameplate against the classified location.
- Request: Is this equipment suitable? Location [CLASS/DIVISION/ZONE, GROUP], material AIT [C]. Equipment marking [PASTE NAMEPLATE MARKING, e.g. Class I Div 1 Groups C D T4 / Ex db IIB T4 Gb].
- Deliver: decode of each element of the marking, yes/no for suitability with NEC 500.8/505.9 basis, and what to replace if not suitable.

## Conduit seal location review
- ID: `conduit-seal-location-review`
- Use when: Checking seal placement on drawings or in the field.
- Request: Review conduit seals for [AREA, CLASS I DIV 1/2] with these runs: [LIST: CONDUIT SIZE, ENCLOSURE TYPE AND CONTENTS, ROUTING, BOUNDARY CROSSINGS].
- Deliver: required seal locations per NEC 501.15 (within 18 in of enclosures, size-based rules, boundary seals within 10 ft), drain/breather needs, missing or extra seals, and installation notes (dam, fill depth).

## Division to Zone conversion
- ID: `division-zone-conversion`
- Use when: Converting a facility or drawing between systems.
- Request: Convert the existing Division classification of [AREA DESCRIPTION, CURRENT CLASSIFICATIONS] to the Zone system per NEC 505.
- Deliver: mapping of each area to Zone 0/1/2 with reasoning (Div 1 may split into Zone 0 and Zone 1), group conversion, equipment marking implications, documentation and PE supervision requirements of NEC 505.7.

## Intrinsic safety loop verification
- ID: `intrinsic-safety-loop-verification`
- Use when: Checking entity parameters for an IS loop.
- Request: Verify the IS loop [LOOP TAG]: associated apparatus [Voc/Uo, Isc/Io, Po, Ca/Co, La/Lo], field device [Vmax/Ui, Imax/Ii, Pi, Ci, Li], cable [LENGTH, pF/ft, uH/ft or L/R].
- Deliver: entity comparison table with pass/fail per parameter, cable length limit, grounding requirements for the barrier, and control drawing items to confirm.

## Ventilation adequacy evaluation
- ID: `ventilation-adequacy-evaluation`
- Use when: Trying to reduce classification by ventilation.
- Request: Evaluate ventilation for [ROOM, FLOOR AREA FT2, VOLUME FT3] handling [MATERIAL, LFL %, RELEASE RATE IF KNOWN], ventilation [CFM, TYPE, PICKUP LOCATIONS, ALARMS].
- Deliver: cfm/ft2 and ACH, dilution calculation to 25 % LFL, adequacy conclusion per NFPA 497/API RP 500, the classification effect, and required interlocks/alarms.

## T-code selection
- ID: `t-code-selection`
- Use when: Choosing the temperature class for equipment.
- Request: Select the T-code for equipment in an area with [MATERIALS AND AITS] (and dust layer ignition temperature [C] if Class II). Equipment types [MOTORS ON VFD, LUMINAIRES, HEATERS].
- Deliver: governing material, maximum allowable surface temperature, minimum T-code for each equipment type, notes on VFD-driven motors and ambient temperature rating.

## Combustible dust area classification
- ID: `combustible-dust-area-classification`
- Use when: Grain, flour, sugar, plastic or metal dust handling.
- Request: Classify [FACILITY AREA] handling [DUST TYPE, PARTICLE SIZE, KST IF KNOWN, CONDUCTIVE?], equipment [CONVEYORS, BAGHOUSE, BIN VENTS], housekeeping [DUST LAYER THICKNESS/FREQUENCY].
- Deliver: Class II group (E/F/G) or Zone 20/21/22 and IIIA/B/C, extents per NFPA 499, housekeeping influence, equipment requirements (DIP, Ex t), and NFPA 652/61 links.

## Field audit of a classified area
- ID: `field-audit-classified-area`
- Use when: Inspecting existing installations.
- Request: Create a field audit checklist for [AREA, CLASSIFICATION] and evaluate these observations: [PASTE NOTES/PHOTOS DESCRIPTIONS].
- Deliver: checklist (marking, enclosure integrity, missing bolts, flamepath damage, seals, flexible fittings, cable glands, IS separation, purge alarms), findings table with severity, and corrective actions.

## Purged/pressurized enclosure design
- ID: `purged-pressurized-enclosure-design`
- Use when: Putting general-purpose equipment in a classified area.
- Request: Design a purge/pressurization system for [EQUIPMENT/ANALYZER HOUSE] in [CLASS/DIVISION/ZONE], volume [FT3], heat load [W].
- Deliver: Type X/Y/Z (or px/py/pz) selection per NFPA 496, purge volume (typically 4 enclosure volumes, 10 for motors), pressure setpoints, alarms/interlocks, and protective gas supply requirements.

## Quick classification sanity check
- ID: `quick-classification-sanity-check`
- Use when: Fast answer about a single source.
- Request: Quick check: [SOURCE, e.g. gasoline dispenser, propane cylinder exchange, battery charging area] in [INDOOR/OUTDOOR] setting.
- Deliver: typical classification and extents with the governing code reference (NFPA 30A, 58, etc.), and one line on what conditions would change it.

## Wiring method selection
- ID: `wiring-method-selection`
- Use when: Choosing cable/conduit systems for a classified area.
- Request: Select wiring methods for [CIRCUITS: POWER, CONTROL, INSTRUMENT] in [CLASS I DIV 1/DIV 2/ZONE 1/2], environment [CORROSIVE/OUTDOOR], budget priority [COST/SPEED].
- Deliver: allowed options per NEC 501.10/505.15 with pros/cons table (RMC, MC-HL, ITC-HL, TC-ER-HL, PLTC), fittings and gland requirements, and recommendation.

## Hydrogen / battery room classification
- ID: `hydrogen-battery-room-classification`
- Use when: Battery charging or hydrogen generation areas.
- Request: Evaluate classification for [BATTERY ROOM/H2 AREA] with [BATTERY TYPE AND CAPACITY OR H2 SOURCE], charging current [A], room volume [FT3], ventilation [CFM].
- Deliver: hydrogen evolution estimate, ventilation needed to stay below 1 % H2 (25 % LFL) per IFC/NFPA 1 guidance, whether the room is classified (Group B/IIC), and equipment implications.

## Review area classification drawing
- ID: `review-area-classification-drawing`
- Use when: QA of another engineer's classification drawing.
- Request: Review this area classification drawing/notes: [PASTE NOTES, LEGEND, SOURCE LIST, MATERIAL DATA]. Check material groups/AIT, source-by-source extents, elevation views, below-grade areas, ventilation credits, boundary consistency and referenced standards.
- Deliver: comments table (location, comment, reference, required change) and sign-off status.

## Explain classification to operators
- ID: `explain-classification-operators`
- Use when: Operators and contractors need to understand restrictions.
- Request: Write a plain-language briefing about the classified areas at [FACILITY/AREA]: classifications [LIST].
- Deliver: what "Div 1/Div 2" or "Zone 1/2" means in practice, prohibited items (phones, non-rated tools, extension cords), hot work permit link, how to recognize rated equipment, and a 1-page poster text.

## Motor and VFD in a classified area
- ID: `hazardous-areas-motor-vfd-in-classified-area`
- Use when: Applying a VFD to a motor in Class I Div 2 or Zone.
- Request: Evaluate [MOTOR HP, ENCLOSURE, MARKING] driven by [VFD MODEL, SPEED RANGE, CARRIER FREQUENCY] in [CLASSIFICATION].
- Deliver: marking requirements for inverter duty in classified areas, T-code under VFD operation, thermal protection needs, cable/filters to limit surface temperature and sparking, and a checklist for the motor data sheet.

## Material property table builder
- ID: `material-property-table-builder`
- Use when: Compiling the material data for a classification study.
- Request: Build the material property table for these substances: [LIST].
- Deliver: table with flash point, AIT, LFL/UFL, vapor density, NEC group (Div) and IEC group (Zone), with the source to verify each value (NFPA 497 Table, SDS, IEC 60079-20-1) and a flag where values are uncertain.

## Portable equipment in a classified area
- ID: `portable-equipment-in-classified-area`
- Use when: Contractors want to bring tools or lights into the area.
- Request: Write a procedure for use of portable electrical equipment (lights, tools, gas monitors, tablets) in [CLASSIFICATION] at [FACILITY].
- Deliver: equipment approval criteria (markings), hot work/gas test alternative, inspection before use, extension cord prohibition/approved alternatives, and a permit form section.

## Cost comparison of protection techniques
- ID: `cost-comparison-prot-techniques`
- Use when: Choosing between XP, purged and IS approaches.
- Request: Compare protection concepts for [INSTRUMENTATION/CONTROL SYSTEM DESCRIPTION, NUMBER OF LOOPS/DEVICES] in [CLASSIFICATION]: explosionproof, intrinsic safety, purged cabinet, nonincendive/Zone 2.
- Deliver: comparison table (installed cost class, maintenance, live work allowed, flexibility, inspection burden), and recommendation.

## Code compliance letter for AHJ
- ID: `code-compliance-letter-ahj`
- Use when: The AHJ asks for justification of a classification.
- Request: Draft a letter to the AHJ justifying the area classification of [AREA] as [CLASSIFICATION], based on [MATERIALS, VENTILATION, RELEASE SOURCES, STANDARDS USED].
- Deliver: formal letter with basis, references to NEC/NFPA 497/API RP, ventilation calculations summary, and attachments list.
