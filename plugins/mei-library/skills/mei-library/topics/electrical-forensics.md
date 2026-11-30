---
name: electrical-forensics
description: Plans and documents electrical failure and fire investigations using the scientific method of NFPA 921 - scene documentation, evidence preservation (ASTM E860/E1188/E1459/E1492), arc mapping, distinguishing arc beads from fire melting, overcurrent vs high-resistance connection failures, equipment failure analysis, shock/electrocution incident reconstruction, hypothesis testing and expert reports. Use when asked to "investigate an electrical fire", "was this caused by an arc fault", "arc mapping", "analyze a failed breaker/transformer/cable", "electrocution incident investigation", "evidence preservation protocol" or "write a forensic report".
---
# Electrical Forensics

Task templates: [tasks/electrical-forensics.md](../tasks/electrical-forensics.md)

## When to use
- Origin and cause support for fires where electrical systems or appliances are suspected.
- Failure analysis of electrical equipment (switchgear, transformers, cables, motors, breakers, connectors, batteries).
- Shock, electrocution or arc flash injury investigations (OSHA reporting, litigation, insurance subrogation).
- Planning joint examinations and protocols with multiple interested parties.
- Reviewing another expert's report for methodology gaps.

## Inputs to ask for (if missing)
1. Incident summary: date/time, location, occupancy, injuries, first observations, 911/fire department reports, witness statements.
2. Electrical system: service size/voltage, panel schedules, one-lines, recent work/permits, utility event data (outage, recloser operations), AMI/meter interval data.
3. Photos and video (pre-incident, during, post), alarm/BMS/SCADA/relay event logs, sequence-of-events records.
4. Evidence status: what was collected, by whom, chain of custody, storage conditions; parties notified (spoliation risk).
5. Equipment data: make/model/serial, age, recalls (CPSC), maintenance and test records.
6. For injuries: body path, voltage, contact duration, PPE worn, medical findings.

## Method
### Step 1 - Apply the scientific method (NFPA 921, 2024 edition)
Recognize the need -> define the problem -> collect data -> analyze the data -> develop hypotheses (inductive reasoning) -> test hypotheses (deductive reasoning, against all data) -> select final hypothesis. A cause that cannot be tested against the data is "undetermined". Avoid expectation bias and confirmation bias; negative corpus (naming an ignition source for which there is no supporting evidence, only because other causes were eliminated) is not acceptable under NFPA 921.

### Step 2 - Scene and evidence handling
- Document before disturbing: overall-to-detail photographs, sketch with measurements, video, drone, 3D scan.
- Notify interested parties before destructive work; follow ASTM E860 (examining and preparing items that are or may become involved in litigation) and E1188 (collection and preservation of information and physical items by a technical investigator); label per ASTM E1459 (physical evidence labeling and related documentation); lab receipt/storage per ASTM E1492. ASTM E2332 (investigation of physical component failures) was withdrawn by ASTM - cite it only as historical guidance.
- Chain of custody form for every item; store dry, protect fracture surfaces and arc sites; do not energize or operate evidence.
- Collect exemplars and the circuit from source to load (panel, breaker, conductors, devices, appliance).

### Step 3 - Fire pattern and origin first
Electrical evidence is interpreted within the origin determined from fire patterns, witness data and arc mapping. An appliance at the origin is a candidate, not a conclusion.

### Step 4 - Arc mapping (NFPA 921)
1. Trace each branch circuit from the panel to every load, mark every arc site with location and distance; a complete map (all circuits, full length) is required for valid inference.
2. Plot arc sites on a plan. Energized conductors exposed to fire arc where insulation fails. When an arc severs the conductor (or the OCPD opens), everything downstream is de-energized, so later arcs can only occur upstream; therefore the arc site farthest downstream (electrically farthest from the source) on a circuit is generally the earliest.
3. Arc sites tend to cluster near the area of origin, but are not necessarily located at the origin; combine with fire patterns and timeline.
4. Requires that circuits were energized; confirm with utility/meter data, breaker positions, witness reports of lights/power.

### Step 5 - Interpret conductor damage
| Feature | Arc (electrical activity) | Fire melting |
|---|---|---|
| Location | Localized bead/notch at a discrete point; matching damage on adjacent conductor | Extended region, globules, tapering, droplets along length |
| Demarcation | Sharp line between melted and unmelted metal | Gradual transition |
| Surface | Bead with possible porosity, round | Irregular, gravity-affected flow |
| Opposing conductor | Corresponding damage | None |
| Also consider | Alloying (Cu-Al, Cu-Zn), eutectic melting, mechanical damage | Copper melts at about 1,084 C (1,984 F); aluminum at 660 C (1,220 F) |
Laboratory: stereo microscopy, SEM/EDS, metallography, CT/X-ray of devices; never cut before documenting and with all parties' agreement.

Reference temperatures for interpreting damage (approximate):
| Material | Melting / softening |
|---|---|
| Copper | 1,084 C (1,984 F); molten aluminum or zinc in contact lowers it by alloying |
| Aluminum | 660 C (1,220 F); typical compartment fires exceed this |
| Brass (yellow) | about 900-940 C |
| Steel (conduit, boxes) | about 1,400-1,500 C - steel melting is rare in structure fires |
| PVC / THHN insulation | softens about 80-100 C, chars well below copper melting |

### Step 6 - Failure mechanisms to evaluate
| Mechanism | Evidence | Physics check |
|---|---|---|
| High-resistance connection | Localized heating at terminal, oxidized/annealed metal, loose screw, aluminum creep | P = I^2 R; 20 A through 0.1 ohm -> 40 W concentrated (can ignite surrounding materials over time) |
| Overcurrent / overload | Uniform insulation degradation along the run, breaker condition | Compare load (A) to ampacity (NEC 310.16) and OCPD rating; check tripping per UL 489 curve |
| Ground fault / arc tracking | Carbon tracking, contamination, moisture | Fault current vs breaker instantaneous; AFCI/GFCI operation |
| Insulation damage | Pinch, staple, rodent, abrasion | Location vs. installation details |
| Equipment internal failure | Transformer, capacitor, battery cell thermal runaway | Protective device logs, DGA history, BMS data |
| Lightning / surge | Multiple simultaneous failures, pitting, SPD damage | Lightning detection network record for time/location |
| Utility event | Neutral loss (over/under voltage on 120/240 V), recloser data | Measured or modeled voltage imbalance |

Overload note: a sustained overload heats the entire conductor run uniformly; it rarely produces a single localized failure. A localized hot spot points to a connection, device or physical damage, not an overload.

### Step 7 - Shock and electrocution reconstruction
- Body current I = V / (R_body + R_contact + R_path); hand-to-hand/hand-to-foot internal resistance often taken ~500-1,000 ohm, higher with dry skin; IEC 60479-1 time/current zones for effects.
- Typical thresholds (60 Hz, adult): perception ~1 mA; let-go ~6-10 mA (GFCI Class A trips at 4-6 mA per UL 943); ventricular fibrillation risk increases sharply above ~50-100 mA for durations around 1 s.
- Identify the source of voltage on the touched object (fault, missing EGC, induced voltage, step/touch potential).
- OSHA reporting: fatality within 8 h; in-patient hospitalization, amputation or loss of an eye within 24 h (29 CFR 1904.39).
- Preserve: the tool/cord/appliance, GFCI and breaker (test only on exemplar or under protocol), receptacle wiring polarity and EGC continuity as found, medical examiner findings (entry/exit marks).

### Step 8 - Classify the cause and report
Cause classifications (NFPA 921): accidental, natural, incendiary, undetermined. State opinions to a reasonable degree of engineering certainty only if hypotheses survived testing. Report: scope, qualifications (NFPA 1033-2022 for fire investigators), data relied upon, methodology, analysis, hypotheses considered and rejected (and why), conclusions, limitations. Format expert opinions per ASTM E620 (reporting opinions of scientific or technical experts).

### Step 9 - Joint examination protocol (template elements)
1. Parties, representatives and experts invited; date, location, laboratory.
2. Item list with custody IDs and current condition photos.
3. Non-destructive steps first: visual, photography, radiography/CT, dimensional, continuity/insulation resistance (only if agreed).
4. Destructive steps in sequence, with stop points for party agreement (disassembly, sectioning, SEM/EDS).
5. Documentation rules: who photographs, video, notes shared; sample splits.
6. Post-exam storage and return of evidence.

### Step 10 - Equipment-specific clues
| Equipment | What to look for |
|---|---|
| Molded-case breaker | Handle position (tripped/on/off), contact welding, trip unit damage, calibration test on exemplar |
| Receptacles/switches | Backstab vs screw terminal, contact spring annealing, heat discoloration at a single terminal |
| Aluminum branch wiring | Terminal oxidation, CO/ALR rating, creep/loosening |
| Dry/liquid transformer | Winding failure location, DGA history, protective relay targets, oil level |
| Motors | Winding pattern (single-phasing, overload, turn-to-turn), bearing damage, VFD fault log |
| Li-ion batteries | Cell venting, ejection pattern, BMS logs, charger data, cell X-ray |
| Service/utility | Neutral corrosion, meter base damage, AMI voltage logs for high/low events |

### Step 11 - Data sources and timeline building
| Source | What it gives | Retention risk |
|---|---|---|
| Utility AMI / outage management | Voltage, loss of power time, recloser operations | Overwritten in days to months - request preservation letter early |
| Fire alarm panel history | First device in alarm, troubles, AC power loss | Event buffer overwrites |
| Relay / meter / UPS / VFD logs | Fault current, phase, trip time | Lost on power-down or reset if not exported |
| Smart home, cameras, phones | Last activity time, video of first smoke/flame | Cloud retention limits |
| Lightning detection network | Strokes near time and location | Purchased report; specify radius and window |
| Permits, invoices, service calls | Recent work at the origin circuit | Third-party records - subpoena may be needed |
Align all clocks to a reference (note offsets) before building the timeline.

## Checks & common mistakes
- Declaring an arc bead the "cause" - most arcs are victims of fire, not the ignition source.
- Reading the arc map backwards: the earliest arc is generally the most downstream site, not the one closest to the panel.
- Ignoring arc mapping because the panel was not examined; moving evidence before documentation.
- Destructive examination without notifying interested parties (spoliation).
- Not verifying the circuit was energized at the time (utility/meter data, breaker positions).
- Confusing copper alloying/eutectic melting with arcing.
- Treating a tripped breaker as proof of an electrical cause - fire-induced arcing trips breakers too.
- Testing the original breaker/GFCI outside an agreed protocol (destroys "as found" state).
- Neglecting appliance recalls and exemplar testing.
- Overstating certainty; failing to document alternative hypotheses.

## Output template
```markdown
# Electrical Forensic Investigation Report - <Incident>
File No.: <> | Date of loss: <> | Investigator(s) and qualifications: <> | Parties present: <>
## 1. Assignment and scope
## 2. Data collected (scene, documents, interviews, logs, evidence list with custody IDs)
## 3. Electrical system description (service, panels, circuits involved)
## 4. Origin determination summary (fire patterns, witness, arc mapping plot)
## 5. Arc survey table
| Circuit | Breaker (pos./rating) | Arc site ID | Location | Distance from panel | Notes |
## 6. Laboratory examination results
## 7. Hypotheses tested
| Hypothesis | Supporting data | Contradicting data | Result |
## 8. Conclusions (cause classification) and limitations
## 9. Recommendations
```

## Standards referenced
NFPA 921-2024 (Guide for Fire and Explosion Investigations), NFPA 1033-2022, ASTM E860, E1188, E1459, E1492, E2332 (withdrawn), E620 (expert opinions), IEC 60479-1, UL 489, UL 943, UL 1699 (AFCI), NFPA 70 (NEC) 310.16, OSHA 29 CFR 1904.39, NFPA 70E, IEEE C57.104 (transformer DGA).

## Worked example
Kitchen fire in a single-family home; origin area at the countertop wall; 120/240 V panel.
- Arc survey: circuit 12 (20 A, countertop receptacles) shows arc sites at 3 locations (9 ft, 22 ft and 31 ft from the panel); the most downstream site at 31 ft is inside the receptacle box behind the coffee maker - the earliest arc on that circuit; breaker found tripped. Circuit 14 (lighting) arcs only above origin at ceiling - consistent with later fire attack.
- Receptacle at origin: backstab terminal with localized heating, annealed spring contact, oxidized copper - consistent with high-resistance connection.
- Physics check: coffee maker 12 A; an estimated 0.15 ohm connection -> P = 12^2 x 0.15 = 21.6 W concentrated in a small volume for daily cycles - credible ignition of the plastic receptacle body and adjacent combustibles.
- Alternatives: coffee maker internal failure (exemplar inspection: heater and thermal fuse intact, appliance arc-free internally) - rejected; smoking materials - no data supporting; cooking - range off per witness and knob positions.
- Conclusion: accidental, failure at the receptacle connection, with stated limitations (no pre-fire inspection of the receptacle available).

### Second example - shock incident reconstruction
Worker contacts a metal-cased drill on a 120 V circuit with an open EGC and a pinched cord (hot to case); standing on wet concrete.
- Assumed path hand-to-feet: R_body 1,000 ohm + R_contact/footwear 500 ohm = 1,500 ohm -> I = 120 / 1,500 = 80 mA, well above let-go (~6-10 mA) and in the fibrillation-risk range for ~1 s exposure.
- Sensitivity: dry skin and boots (3,000 ohm total) -> 40 mA; wet hands/bare contact (800 ohm) -> 150 mA. Conclusion robust: any credible case exceeds let-go.
- Protection check: a UL 943 Class A GFCI (trip 4-6 mA) would have operated; receptacle found non-GFCI, construction site -> evaluate OSHA 29 CFR 1926.404(b)(1)(ii) (GFCI on 120 V 15/20 A construction receptacles) or (b)(1)(iii) assured EGC program records.
- Evidence: cord sectioned only under joint protocol; EGC open at the plug confirmed by CT before disassembly.
