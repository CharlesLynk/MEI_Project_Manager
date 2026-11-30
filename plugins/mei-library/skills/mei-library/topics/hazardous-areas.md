---
name: hazardous-areas
description: Classifies hazardous (classified) locations and selects/reviews electrical equipment and wiring per NEC Articles 500-506, NFPA 497/499 and API RP 500/505 - Class/Division and Zone systems, gas/dust groups, temperature codes, protection techniques (XP, IS, purge, Ex d/e/ia/p/n/t), seals and markings. Use when asked to "classify this area", "draw an area classification", "is this equipment OK for Class I Div 2", "what T-code do I need", "Zone vs Division", "where do conduit seals go", "intrinsic safety loop check" or "review hazardous area drawing".
---
# Hazardous Areas (Classified Locations)

Task templates: [tasks/hazardous-areas.md](../tasks/hazardous-areas.md)

## When to use
- Producing or reviewing area classification drawings for process plants, paint booths, fuel facilities, grain/dust handling, battery rooms, wastewater.
- Selecting equipment and wiring methods for a classified area, or reviewing nameplates/markings in the field.
- Intrinsic safety (IS) entity parameter verification for a loop.
- Evaluating ventilation as a means to reduce classification.
- Converting between the Division (Art. 500-503) and Zone (Art. 505/506) systems.

## Inputs to ask for (if missing)
1. Materials handled: names, flash point, LFL/UFL, vapor density, autoignition temperature (AIT), minimum ignition energy / MESG / MIC group; dust layer and cloud ignition temperatures, conductivity.
2. Release sources: pumps, seals, flanges, valves, vents, open vessels, sampling points; process pressure and temperature; frequency of release (normal, abnormal).
3. Ventilation: indoor/outdoor, ACH or cfm/ft2, natural/mechanical, alarms on loss of ventilation.
4. Layout drawings, elevations, pits/trenches/sumps below grade.
5. Code basis the AHJ uses (NEC edition, NFPA 30, 30A, 33, 58, 61, 820, API RP 500 or 505, owner standards).
6. Proposed equipment list with markings, or existing equipment to verify.

## Method
### Step 1 - Determine the class and group (NEC 500.5-500.6, 505.6, 506.6)
| Material | Division system | Zone system |
|---|---|---|
| Gases/vapors (Class I) | Groups A (acetylene), B (hydrogen), C (ethylene), D (propane, gasoline) | Groups IIC (acetylene, hydrogen), IIB (ethylene), IIA (propane) |
| Combustible dusts (Class II) | E (metal), F (carbonaceous), G (grain, flour, plastics) | Zone 20/21/22, IIIC (conductive), IIIB (non-conductive), IIIA (flyings) |
| Fibers/flyings (Class III) | Class III Div 1/2 | Zone 20-22 IIIA |
Groups follow MESG and MIC ratio per NFPA 497 / IEC 60079-20-1. Equipment for IIC is suitable for IIB and IIA; Group B Div equipment is not automatically Group A.

| Material | Div group | Zone group | AIT, C (typical published; confirm in NFPA 497 / SDS) | T-code needed |
|---|---|---|---|---|
| Acetylene | A | IIC | 305 | T2 |
| Hydrogen | B | IIC | 500-560 | T1 |
| Ethylene | C | IIB | 450 | T2 |
| Diethyl ether | C | IIB | 160 | T4 |
| Propane | D | IIA | 450-470 | T2 (T1 only if AIT > 450 is confirmed) |
| Methane / natural gas | D | IIA | 537-600 | T1 |
| Gasoline | D | IIA | about 280 | T3 |
| n-Hexane | D | IIA | 225 | T3 |

### Step 2 - Determine the division or zone
| Condition | Division | Zone |
|---|---|---|
| Ignitable concentration continuously or for long periods | Div 1 | Zone 0 (gas) / Zone 20 (dust) |
| Likely under normal operation, repair or leakage | Div 1 | Zone 1 / Zone 21 |
| Not likely in normal operation; only in abnormal conditions, or adjacent to Div 1/Zone 1 without positive-pressure ventilation | Div 2 | Zone 2 / Zone 22 |
Use NFPA 497 (vapors) and NFPA 499 (dusts) figures or API RP 500/505 for extents (e.g., distances around pumps, compressors, vents). Heavier-than-air vapors spread at grade - include pits and trenches below grade as more severe.

### Step 3 - Ventilation credit
- "Adequate ventilation" (NFPA 497/API RP 500): sufficient to keep concentrations below 25 % LFL; for enclosed areas commonly accepted as 1 cfm/ft2 of floor area or 6 air changes/hour, with failure alarms. The two criteria match at a 10 ft ceiling; below 10 ft the 1 cfm/ft2 rule governs, above 10 ft 6 ACH governs.
- Dilution estimate: Q_air = (release rate / (k x LFL)) with safety factor k = 0.25 for 25 % LFL; convert volumes at actual T.

### Step 4 - Temperature class
Equipment maximum surface temperature must be below the material AIT (and below dust layer ignition temperature for Class II).

| T-code | Max surface temp C (F) |
|---|---|
| T1 | 450 (842) |
| T2 | 300 (572) |
| T3 | 200 (392) |
| T4 | 135 (275) |
| T5 | 100 (212) |
| T6 | 85 (185) |
Subdivisions in the Division system: T2A 280, T2B 260, T2C 230, T2D 215, T3A 180, T3B 165, T3C 160, T4A 120 C. T-codes are referenced to 40 C ambient unless the marking states another range. Unmarked equipment: per NEC 500.8(C), non-heat-producing equipment and heat-producing equipment not exceeding 100 C need no T-code marking; everything else must be marked.
- Class II: surface temperature must stay below the dust layer/cloud ignition temperature; for organic dusts that may dehydrate or carbonize, not above the lower of the ignition temperature or 165 C (329 F).

### Step 5 - Select protection technique
| Technique | Division use | Zone use / EPL |
|---|---|---|
| Explosionproof (XP) | Class I Div 1 and 2 | Ex d (flameproof) Zone 1 (Gb) |
| Intrinsic safety | IS Div 1 | Ex ia Zone 0 (Ga); ib Zone 1 (Gb); ic Zone 2 |
| Purged/pressurized | Type X/Y (Div 1), Z (Div 2) | Ex px/py Zone 1, pz Zone 2 |
| Nonincendive / nonsparking | Div 2 | Ex nA, nC, ec (Zone 2, Gc) |
| Increased safety | - | Ex e / eb Zone 1 |
| Encapsulation, oil immersion, powder filling | - | Ex m, o, q |
| Dust-ignition-proof / enclosure | DIP Class II Div 1 | Ex t (ta, tb, tc) Zone 20-22 |
Equipment must be listed/marked for the class, division/zone, group and T-code. Zone-marked equipment in Division areas: NEC 501.5 permits equipment marked per 505.9(C)(2) for Zone 0, 1 or 2 in Class I Div 2, and Zone 0 equipment in Div 1 (same gas, suitable T-code). Zone 1 equipment is not automatically Div 1.

| Example marking | Meaning |
|---|---|
| Class I, Div 1, Groups C, D, T4 | Division XP or IS equipment for ethylene/propane-type gases, max 135 C surface |
| Class I, Zone 1, AEx db IIB T4 Gb | US Zone listing, flameproof, IIB gases, 135 C, EPL Gb |
| Class I, Zone 0, AEx ia IIC T4 Ga | Intrinsically safe, two-fault, any gas group, usable in Div 1 per 501.5 |
| Class II, Div 1, Groups E, F, G, T3B | Dust-ignition-proof, 165 C max surface |
| Zone 21, AEx tb IIIC T135C Db | Dust enclosure protection, conductive dust, 135 C max surface |

### Step 6 - Wiring methods and seals
- Class I Div 1: threaded RMC/IMC (5 full threads engaged), MC-HL, ITC-HL, explosionproof boxes; flexible connections listed for the location.
- Class I Div 2 (501.10(B)(1)): all Div 1 methods plus enclosed gasketed busways and wireways; PLTC/PLTC-ER and ITC/ITC-ER with listed fittings; MC, MV, TC/TC-ER cable (including in tray); RTRC and Sch 80 PVC only in industrial establishments with qualified maintenance where metal conduit lacks corrosion resistance. Flexible: listed flexible metal fittings, FMC/LFMC/LFNC with listed fittings, extra-hard-usage cords with EGC (501.10(B)(2)).
- Seals Div 1 (501.15(A)): within 18 in (450 mm) of each explosionproof enclosure that contains arcing/sparking devices or high temperatures (> 80 % of AIT in C); conduits metric designator 53 (trade size 2) and larger entering enclosures with splices, taps or terminals; in each conduit leaving a Div 1 location, within 10 ft of the boundary on either side, with no union, coupling, box or fitting between seal and boundary (except listed explosionproof reducers at the seal).
- Seals Div 2 (501.15(B)): at enclosures required to be explosionproof, and at the Div 2 -> unclassified boundary.
- Only explosionproof unions, couplings, reducers, elbows and capped elbows/conduit bodies (L, T, cross) no larger than the trade size are allowed between seal and enclosure. Sealing compound thickness >= trade size and never less than 5/8 in (16 mm); drains/breathers where condensation can collect.
- Intrinsic safety (Art. 504): IS conductors separated from non-IS by >= 2 in (50 mm) or a grounded metal partition (504.30); light blue identification permitted (504.80); install per the control drawing (504.10(A)); bond barriers to the IS ground (manufacturers typically require < 1 ohm).

### Step 7 - Intrinsic safety entity check
Barrier/associated apparatus (Uo/Voc, Io/Isc, Po, Co/Ca, Lo/La) vs field device (Ui/Vmax, Ii/Imax, Pi, Ci, Li) and cable:
- Vmax >= Voc; Imax >= Isc; Pi >= Po.
- Ca >= Ci + C_cable; La >= Li + L_cable (or L/R ratio method).
- Typical cable: 60 pF/ft (200 pF/m) and 0.2 uH/ft (0.66 uH/m) if data unavailable (ANSI/ISA-RP12.06.01 defaults).
- IEC 60079-14 50 % rule (Zone/IECEx practice, and where the control drawing requires it): if lumped Ci and Li of the field device both exceed 1 % of Co and Lo, only 50 % of Co and Lo may be used (Co capped at 1 uF for IIA/IIB, 600 nF for IIC).
- Simple apparatus (switches, RTDs, thermocouples, LEDs; no source above 1.5 V, 100 mA, 25 mW) needs no listing, but its T-code and Ci/Li still count.

### Step 8 - Documentation and marking checks
Area classification drawing (plan and elevation), material property table, equipment list with marking verification, control drawings for IS/purge, inspection records (NFPA 70B / IEC 60079-17 style detailed inspection).

## Checks & common mistakes
- Using flash point alone; ignoring heated liquids above flash point (classifiable) and below-grade pits.
- Selecting T-code by ambient rather than material AIT; ignoring surface temperature of motors on VFDs (need inverter-duty marking with T-code for VFD operation).
- Missing seals or seal fittings without compound; unions between seal and enclosure.
- Mixing Zone and Division equipment without code permission; "IIC" vs "Group A" assumptions.
- Div 2 general-purpose enclosures with arcing contacts not hermetically sealed or nonincendive.
- Crediting ventilation that has no failure alarm or interlock.
- IS cable capacitance exceeding Ca on long runs; grounding of barriers missing (< 1 ohm to IS ground).
- Seal placed beyond 18 in, or a box/union installed between the boundary seal and the Div 1 boundary.
- Group IIB equipment used with hydrogen (needs IIC or "IIB + H2"); Division Group C/D listing assumed valid for Group B.
- T-code chosen without checking the ambient range on the nameplate (T-code is referenced to 40 C unless marked otherwise).
- Class II: ignoring dust layers on hot surfaces and the 165 C limit for organic dusts that can carbonize.
- Classification drawing without elevations, so pits, trenches and the 18 in heavier-than-air layer are missed.
- Simple apparatus (RTD, switch) left out of the loop T-code and Ci/Li check.
- OSHA 29 CFR 1910.307 (hazardous (classified) locations) not cited in the compliance basis for existing facilities.

### Edge cases
| Situation | Approach |
|---|---|
| Lighter-than-air gas (hydrogen, natural gas) indoors | Classify the upper part of the room and roof pockets; vent at high points; IIC/Group B equipment for hydrogen |
| Liquid handled above its flash point | Treat as flammable for classification even if it is a combustible liquid at ambient |
| Battery rooms (vented lead-acid) | Ventilation per NFPA 1 / IFC to keep hydrogen < 1 % (25 % LFL); classification usually avoided by ventilation |
| Purged control room or analyzer house | NFPA 496 Type X/Y/Z, loss-of-pressure alarm or power interlock, door warning signs |
| Fuel dispensing, garages, spray booths | Use NEC 511, 514, 516 and NFPA 30A/33 tables rather than generic extents |
| Zone and Division equipment in the same area | Allowed per 501.5 and 505.9; document each item's basis on the equipment list |

## Output template
```markdown
# Hazardous Area Classification - <Area / Unit>
Basis: NEC <edition> Art. 500-506, NFPA 497/499, API RP 500/505 | Drawing: <> | Rev: <>
## 1. Material properties
| Material | Flash pt | AIT | LFL % | VD | Group (Div/Zone) | T-code required |
## 2. Release source list
| ID | Source | Grade (continuous/primary/secondary) | Ventilation | Classification | Extent |
## 3. Classification summary (plan/elevation notes)
## 4. Equipment verification
| Tag | Location class | Marking found | Required | OK? | Action |
## 5. Wiring and seal review
## 6. IS loop checks (if applicable)
| Loop | Voc | Isc | Ca | Ci+Ccable | La | Li+Lcable | OK? |
## 7. Recommendations
```

## Standards referenced
NFPA 70 (NEC) Art. 500-506, 510-516; NFPA 497; NFPA 499; NFPA 30, 30A, 33, 58, 61, 652; API RP 500 and RP 505; ISA/IEC 60079 series (60079-10-1, -10-2, -11, -14, -17); UL 1203, UL 913, UL 121201; ANSI/ISA 12.12.01; NFPA 496 (purged enclosures); ANSI/ISA-RP12.06.01; OSHA 29 CFR 1910.307 (hazardous (classified) locations).

## Worked example
Indoor solvent dispensing room, 30 x 40 ft, hexane drums (AIT ~225 C, Group D/IIA, heavier than air), mechanical exhaust 1,500 cfm with airflow alarm.
- Ventilation: 1,500 / 1,200 ft2 = 1.25 cfm/ft2 >= 1 cfm/ft2 -> adequate; alarm present.
- Dilution check: 0.5 lb/h evaporation -> 0.5 / 86.18 x 386.7 / 60 = 0.037 cfm vapor; Q = 0.037 / (0.25 x 0.011) = 13.6 cfm; x 10 mixing factor = 136 cfm << 1,500 cfm OK.
- Classification (NFPA 30 Table 7.3.3, drum and container filling): Class I Div 1 within 3 ft of vent or fill openings in all directions; Div 2 from 3 to 5 ft in all directions and up to 18 in above the floor within 10 ft horizontally of the openings; floor sump in a classified area Div 1 unless mechanically ventilated.
- T-code: AIT 225 C -> T3 (200 C) or better; T2D (215 C) also acceptable; T2 (300 C) NOT acceptable.
- Exhaust fan motor (in Div 2 zone): nonsparking TEFC with T3 marking, VFD-rated with T-code on VFD; light fixtures Class I Div 2 Group D T3.
- Seals: at receptacle in Div 1 within 18 in; boundary seal where conduit leaves the room.
- IS level transmitter: barrier Voc 28 V, Isc 93 mA, Ca 0.13 uF; transmitter Ci 0.01 uF + 300 ft cable x 60 pF/ft = 0.018 uF -> 0.028 uF <= 0.13 uF OK.

### Worked example 2 - IS loop in a hydrogen Zone 1 area (IIC), 50 % rule
Isolator certificate: Uo 25.2 V, Io 93 mA, Po 0.59 W (25.2 x 0.093 / 4, linear source), Co 107 nF, Lo 4.2 mH (IIC). Transmitter: Ui 30 V, Ii 100 mA, Pi 0.75 W, Ci 15 nF, Li 0.2 mH, marked AEx ia IIC T4 Ga. Cable 600 ft, no data.
- Voltage/current/power: 30 >= 25.2, 100 >= 93, 0.75 >= 0.59 -> OK.
- Ci/Co = 14 % and Li/Lo = 4.8 %, both > 1 % -> use 50 %: Ca = 53.5 nF, La = 2.1 mH.
- Cable: 600 x 60 pF = 36 nF, 600 x 0.2 uH = 0.12 mH.
- C total = 15 + 36 = 51 nF <= 53.5 nF OK (margin small: maximum cable = (53.5 - 15) / 0.06 = 641 ft); L total = 0.32 mH <= 2.1 mH OK.
- T4 (135 C) vs hydrogen AIT about 500-560 C (source-dependent) -> OK. Record the loop on the IS schedule with the control drawing number.
