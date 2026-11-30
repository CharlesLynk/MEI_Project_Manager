---
name: design-reports-documentation
description: Produces electrical design reports and engineering documentation packages for US projects - basis of design, calculation packages (NEC Art. 220 loads, conductor/OCPD sizing, voltage drop, short-circuit point-to-point, coordination, arc flash, grounding, SCCR), drawing lists, CSI Division 26/27/28 specifications, submittal and RFI responses, code compliance narratives, revision control and PE seal readiness. Use when asked to "write a basis of design", "assemble a calc package", "electrical design narrative", "code compliance report for permit", "review a submittal", "answer this RFI", "drawing index" or "issue for construction checklist".
---
# Design Reports & Documentation

Task templates: [tasks/design-reports-documentation.md](../tasks/design-reports-documentation.md)

## When to use
- Preparing a basis of design (BOD) or design narrative at SD/DD/CD milestones.
- Assembling a calculation package for permit or owner review, ready for a PE seal.
- Writing code compliance narratives for the AHJ (NEC, IECC/ASHRAE 90.1 lighting/power, IBC emergency systems).
- Reviewing contractor submittals, responding to RFIs, issuing ASIs/bulletins.
- QA/QC checking of a drawing set before issue for permit/construction.

## Inputs to ask for (if missing)
1. Project type, location (state/county - determines adopted NEC/IBC/IECC editions and PE seal rules), owner standards.
2. Design phase and deliverable list (BOD, calcs, drawings, specs, reports), schedule.
3. Utility service data: voltage, available fault current, X/R, metering requirements.
4. Load data: equipment schedules (mechanical, process, lighting, receptacles, EV chargers), demand factors, future growth allowance.
5. Special systems: emergency/legally required/optional standby (NEC 700/701/702), fire pumps (695), PV/ESS (690/706), healthcare (517), hazardous areas.
6. Client templates, title block, CAD/BIM standards, numbering conventions.

## Method
### Step 1 - Basis of design (BOD) contents
Project description; codes and standards with editions; utility service; distribution concept (one-line narrative, voltages, redundancy); load summary and spare capacity; emergency/standby power; grounding and bonding concept; lighting and controls (energy code path); fire alarm; low-voltage systems; sustainability targets; assumptions and open items.

### Step 2 - Calculation package structure
| Calc | Method/reference | Key outputs |
|---|---|---|
| Service/feeder load | NEC 220 Parts III-IV (or 220.87 measured max demand for existing); relocated to Article 120 in NEC 2026 | Demand kVA, service ampacity |
| Conductor sizing | NEC 310.16, 110.14(C) terminal temps, 310.15 adjustments/corrections | Size per circuit with derating |
| OCPD sizing | NEC 240, 430 (motors), 440 (HVAC), 450 (transformers) | Ratings and types |
| Voltage drop | Informational notes in 210.19 (branch) and 215.2 (feeder): 3 % branch or feeder, 5 % total - recommendation, not mandatory (note numbers vary by edition) | % drop per run |
| Short-circuit | IEEE 3002.3 / point-to-point screening, software for final | Available fault at each bus; equipment AIC/SCCR check (110.9, 110.10) |
| Coordination | NEC 700.32, 701.32, 708.54, 517.31(G), 620.62 where selective coordination is required | TCC plots |
| Arc flash | NFPA 70E / IEEE 1584-2018 | Labels |
| Grounding | NEC 250, IEEE 80, IEEE 3003.x (IEEE 142 Green Book withdrawn) | GEC/EGC sizes, ground grid |
| Generator/UPS sizing | Motor starting, step loads, NFPA 110 | kW/kVA, transient dip |
| Lighting power | IECC / ASHRAE 90.1 | LPD compliance |

Each calc sheet: purpose, inputs with sources, method/equations, results, conclusions, assumptions, preparer/checker/date/revision.

### Step 3 - Core formulas (US)
- Three-phase current: I = kVA x 1000 / (1.732 x V_LL); single-phase: I = VA / V.
- Voltage drop (approx.): Vd(1ph) = 2 x K x I x L / CM; Vd(3ph) = 1.732 x K x I x L / CM; K = 12.9 (Cu) or 21.2 (Al) ohm-cmil/ft at 75 C; or Vd = 1.732 x I x L x (R cos phi + X sin phi)/1000 with NEC Ch. 9 Table 9 ohm/kft values.
- Transformer secondary fault (infinite source): I_sc = FLA x 100 / %Z. Eaton/Bussmann worst case: multiplier = 100 / (0.9 x %Z), because UL 1561 allows marked %Z to vary +/-10 %; optionally x 1.1 for utility voltage variation.
- Point-to-point: f = 1.732 x L x I / (C x n x V_LL) (3ph); f = 2 x L x I / (C x n x V_LL) (1ph L-L); f = 2 x L x I / (C x n x V_LN) (1ph L-N); M = 1/(1+f); I_next = M x I_prev; L = one-way length (ft), n = sets per phase, C from Eaton/Bussmann tables.
- Single-phase center-tapped transformer: I_L-N at secondary terminals ~ 1.5 x I_L-L (Bussmann note; theoretical 1.33-1.67).
- Second (downstream) transformer, 3ph: f = I_sc(P) x V_P x 1.732 x %Z / (100,000 x kVA); M = 1/(1+f); I_sc(S) = (V_P / V_S) x M x I_sc(P).
- Motor contribution: add ~4 x total motor FLA (4-6 x commonly accepted) at each bus.
- Motor feeder: 125 % of largest motor FLC + sum of other FLCs (430.24), FLC from NEC Tables 430.248/250, not nameplate.

Point-to-point C values, 600 V, three single conductors in conduit (Eaton/Bussmann SPD handbook, Table "C Values for Conductors"):
| Size | Cu steel | Cu nonmag. | Al steel | Al nonmag. |
|---|---|---|---|---|
| 12 AWG | 617 | 617 | 376 | 376 |
| 10 AWG | 981 | 982 | 599 | 599 |
| 6 AWG | 2,425 | 2,430 | 1,481 | 1,482 |
| 2 AWG | 5,907 | 6,044 | 3,713 | 3,730 |
| 1/0 | 8,925 | 9,317 | 5,777 | 5,838 |
| 4/0 | 15,082 | 16,673 | 10,741 | 11,174 |
| 250 kcmil | 16,483 | 18,594 | 12,122 | 12,862 |
| 350 kcmil | 19,704 | 22,737 | 15,484 | 16,813 |
| 500 kcmil | 22,185 | 26,706 | 18,756 | 21,391 |
| 750 kcmil | 24,137 | 29,735 | 21,766 | 25,976 |
Steel conduit gives the lower C (more reactance) - using the nonmagnetic value in steel conduit overstates downstream fault current only slightly but is not conservative for clearing-time checks.

### Step 4 - Drawing set and index
E0.x general (legend, abbreviations, notes, drawing index), E1.x site, E2.x lighting, E3.x power, E4.x enlarged plans, E5.x one-line and riser, E6.x schedules (panels, feeders, equipment), E7.x details, E8.x fire alarm/systems. One-line shows: utility, transformers (kVA, %Z, voltage), OCPDs, conductor sizes, available fault current, grounding, metering, generator/ATS.

### Step 5 - Specifications (CSI MasterFormat)
26 05 00 common work, 26 05 19 conductors, 26 05 26 grounding, 26 05 33 raceways, 26 05 73 power system studies (short-circuit, coordination, arc flash), 26 24 13 switchboards, 26 24 16 panelboards, 26 29 13 motor controllers, 26 32 13 engine generators, 26 36 00 transfer switches, 26 43 13 SPDs, 26 51 00 interior lighting, 27 xx communications, 28 46 00 fire detection and alarm (28 31 00 in pre-2016 MasterFormat and many legacy masters). Edit to project; delete non-applicable; coordinate with drawings (no conflicting requirements).

### Step 6 - Submittal review and RFIs
- Review stamp outcomes: No exceptions taken / Make corrections noted / Revise and resubmit / Rejected.
- Check: ratings (voltage, ampacity, AIC/SCCR >= available fault), listings (UL), dimensions vs space and NEC 110.26 working clearances, options per spec, coordination with other trades.
- RFI response: restate question, answer referencing drawing/spec/code, cost/schedule impact statement, attach sketch (SKE-x).

Submittal checklist by equipment:
| Equipment | Verify |
|---|---|
| Switchboard/switchgear | Bus rating, short-circuit rating vs study, 240.87 arc energy reduction method for breakers >= 1200 A, ground fault protection (230.95), metering |
| Panelboards | Fully rated vs series-rated (240.86 label), main type, spaces, SPD |
| Transformers | kVA, %Z (affects downstream fault), taps, DOE 2016 efficiency, K-factor |
| Generator/ATS | kW at site altitude/temperature, transient dip, ATS withstand/closing rating vs available fault |
| Industrial control panels | SCCR marked (409.110) >= available fault |

### Step 7 - QA/QC and revision control
Discipline checklist, cross-discipline coordination (mechanical loads vs panel schedules), revision clouds and deltas, transmittal logs, consistent tags between one-line, schedules and plans. PE seal per state board rules (only work under responsible charge, sealed by licensed PE in that state).

### Step 8 - Quick reference values
Standard OCPD ampere ratings (NEC 240.6(A)), A: 15, 20, 25, 30, 35, 40, 45, 50, 60, 70, 80, 90, 100, 110, 125, 150, 175, 200, 225, 250, 300, 350, 400, 450, 500, 600, 700, 800, 1000, 1200, 1600, 2000, 2500, 3000, 4000, 5000, 6000 (plus 1, 3, 6, 10, 601 for fuses).

Copper THHN/THWN-2 ampacity, 75 C column (NEC Table 310.16), not more than 3 current-carrying conductors, 30 C ambient:

| AWG/kcmil | 14 | 12 | 10 | 8 | 6 | 4 | 3 | 2 | 1 | 1/0 | 2/0 | 3/0 | 4/0 | 250 | 350 | 500 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Ampacity A | 20* | 25* | 35* | 50 | 65 | 85 | 100 | 115 | 130 | 150 | 175 | 200 | 230 | 255 | 310 | 380 |
*OCPD limited to 15/20/30 A by NEC 240.4(D). Circular mils (NEC Ch. 9 Table 8): 12 AWG 6,530; 10 AWG 10,380; 8 AWG 16,510; 6 AWG 26,240; 4 AWG 41,740; 3 AWG 52,620; 2 AWG 66,360; 1/0 105,600; 4/0 211,600.

Typical interrupting ratings: 10, 14, 18, 22, 25, 35, 42, 50, 65, 85, 100, 200 kA.

Labeling and documentation hooks the report should cite:
| NEC section | Requirement |
|---|---|
| 110.24 | Max available fault current marked at service equipment (other than dwellings) with date of calculation; update on modifications |
| 110.16 | Arc flash warning label; 110.16(B) (2023) adds a detailed label with application date for service and feeder-supplied equipment rated 1000 A or more (other than dwellings) |
| 240.86 | Series-combination rating marked on the end-use equipment |
| 240.87 | Documentation of the arc energy reduction method where breaker trip can be set >= 1200 A |

### Step 9 - Writing style for engineering reports
- Lead with conclusions and required actions (executive summary <= 1 page), then supporting detail.
- One idea per paragraph; tables for repeated data; units on every number (US first, SI in parentheses when the client requests).
- State every assumption with its consequence ("Utility fault assumed infinite - results conservative for equipment rating, non-conservative for arc flash clearing time").
- Separate facts, calculations and engineering judgment; mark preliminary values "FOR REVIEW - NOT FOR CONSTRUCTION".
- Number recommendations (R-1, R-2...) with priority, owner and cost class so they can be tracked.

## Checks & common mistakes
- Code editions not stated or not matching jurisdiction adoption.
- Using nameplate FLA instead of NEC Table FLC for motor feeders/OCPDs.
- Ignoring terminal temperature limits (60/75 C) when picking ampacity column.
- Equipment AIC below available fault; series ratings used without labeling (240.86).
- Voltage drop calc with one-way length used as round trip or vice versa.
- Point-to-point with total circuit length instead of one-way length, or forgetting n for parallel sets.
- Using nonmagnetic-conduit C values for runs in steel conduit (or vice versa) without stating it.
- Omitting the 0.9 x %Z tolerance and motor contribution when the result is close to an equipment rating.
- Panel schedules not matching mechanical equipment schedules (MCA/MOCP).
- Specs copied from another project with wrong voltage, conflicting products or outdated section numbers.
- Calcs without checker signature, inputs without sources, missing revision history.

## Output template
```markdown
# Electrical Design Report - <Project> - <Phase>
Prepared by: <> | Checked by: <> | Rev: <> | Date: <> | Jurisdiction / codes: NEC <yr>, IBC <yr>, IECC <yr>
## 1. Project description and scope
## 2. Codes, standards and design criteria
## 3. Utility service and distribution concept
## 4. Load summary
| Panel/Bus | Connected kVA | Demand kVA | Demand A | Equipment rating | Spare % |
## 5. Calculation summaries (conductor, VD, SC, coordination, arc flash, grounding)
| Bus | Available fault kA | Equipment AIC/SCCR | OK? |
## 6. Special systems (emergency, standby, fire alarm, PV/ESS)
## 7. Drawing list and specification sections
## 8. Assumptions, exclusions, open items
## 9. Revision history
```

## Standards referenced
NFPA 70 (NEC) Art. 90, 110, 210, 215, 220 (120 in NEC 2026), 230, 240, 250, 310, 409, 430, 450, 517, 695, 700-702, 705, 706, 708; NFPA 110; NFPA 70E; IEEE 3000 series (3001.x-3007.x), IEEE 141/142/242/399 (withdrawn color books, legacy references), IEEE 1584-2018; UL 1561; IECC; ASHRAE 90.1; IBC; CSI MasterFormat; NCEES Model Rules / state PE board rules.

## Worked example
New 1,500 kVA, 480Y/277 V pad-mount transformer, 5.75 %Z, infinite utility (conservative); feeder 200 ft, 4 sets of 500 kcmil Cu in steel conduit to main switchboard MSB.
- FLA = 1,500,000 / (1.732 x 480) = 1,804 A; I_sc at transformer = 1,804 x 100 / 5.75 = 31,378 A (add motor contribution ~4 x motor FLA if significant).
- Point-to-point to MSB (C = 22,185 for 500 kcmil Cu, steel conduit, 600 V): f = 1.732 x 200 x 31,378 / (22,185 x 4 x 480) = 10.87e6 / 42.60e6 = 0.255; M = 1/1.255 = 0.797 -> I_sc,MSB = 25.0 kA.
- Worst case with 0.9 x %Z: I_sc = 1,804 x 100 / 5.175 = 34,860 A; f = 0.284; M = 0.779 -> 27.2 kA at MSB -> specify MSB 35 kA minimum (42 kA if motor contribution or future utility upgrade is expected).
- Voltage drop on a 100 A, 277 V single-phase lighting branch, 250 ft, 3 AWG Cu (52,620 cmil): Vd = 2 x 12.9 x 100 x 250 / 52,620 = 12.3 V = 4.4 % -> exceeds the 3 % branch recommendation; upsize to 1/0 (105,600 cmil): 6.1 V = 2.2 % OK.
- Report states: NEC 2023 (as adopted by the state), available fault 27.2 kA (worst case) at MSB, equipment rating 35 kA, labels per NEC 110.24 with date of calculation.

### Second example - downstream panel and 75 kVA transformer
From MSB (27.2 kA worst case), 150 ft of one set 4/0 Cu in steel conduit (C = 15,082) to distribution panel DP-1, which feeds a 75 kVA 480-208Y/120 V, 3.5 %Z transformer.
- DP-1: f = 1.732 x 150 x 27,163 / (15,082 x 1 x 480) = 0.975; M = 0.506 -> 13.8 kA -> 14 kA rated breakers are marginal; specify 18 kA or 22 kA.
- Transformer secondary: f = 13,755 x 480 x 1.732 x 3.5 / (100,000 x 75) = 5.34; M = 0.158; I_sc(S) = (480/208) x 0.158 x 13,755 = 5.0 kA (infinite-primary bound: FLA 208 A x 100 / 3.5 = 5.9 kA). With 0.9 x %Z: 5.5 kA -> 10 kA panelboard adequate.
- Document both values: the higher (worst-case) for equipment rating, the lower for arc flash clearing-time checks.
