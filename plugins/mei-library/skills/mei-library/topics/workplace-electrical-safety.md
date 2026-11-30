---
name: workplace-electrical-safety
description: Builds and audits workplace electrical safety per OSHA 29 CFR 1910 Subpart S and NFPA 70E-2024 - electrical safety program (ESP), shock and arc flash risk assessment for tasks, approach boundaries, energized work permits, establishing an electrically safe work condition, PPE and rubber insulating equipment, working clearances, GFCI and temporary power, test instruments and site inspections. Use when asked to "audit our electrical safety program", "do I need an energized work permit", "what are the approach boundaries", "which glove class", "electrical safety inspection checklist", "OSHA Subpart S compliance" or "write an EEWP".
---
# Workplace Electrical Safety

Task templates: [tasks/workplace-electrical-safety.md](../tasks/workplace-electrical-safety.md)

## When to use
- Writing or auditing an Electrical Safety Program (ESP) per NFPA 70E-2024 110.3 and OSHA 1910.332-.335.
- Task-level risk assessment (shock + arc flash) before work on or near energized equipment.
- Preparing an energized electrical work permit (EEWP) per 130.2.
- Facility walk-through inspection against OSHA 1910.303-.305 (working space, guarding, grounding, wiring methods, cords).
- Selecting PPE, rubber insulating gloves and test instruments; incident follow-up.

## Inputs to ask for (if missing)
1. Facility type, voltages present (AC/DC), number of qualified and unqualified workers, contractors.
2. Existing ESP, LOTO program, arc flash study and label status, training records.
3. Task description: equipment, voltage, whether covers are removed, diagnostic vs repair, duration.
4. Equipment condition (installed, maintained per NFPA 70B, doors closed, no evidence of impending failure).
5. Available PPE inventory, test instruments (CAT rating), rubber goods testing dates.
6. Recent incidents, OSHA citations, insurance audit findings.

## Method
### Step 1 - Hierarchy: de-energize first
NFPA 70E-2024 110.2: ESWC policy with hazard elimination as first priority; ESWC required at >= 50 V when inside the limited approach boundary or when interacting with equipment with increased arc flash likelihood. Exceptions (110.2(B)): energized work only if de-energizing introduces additional hazards or increased risk (life support, alarm systems, hazardous location ventilation), or is infeasible due to equipment design/operational limitations (diagnostics, testing, continuous process). Convenience and cost are not justifications. Normal operation is permitted when all 7 conditions are met: properly installed, properly maintained, rated for the available fault current, used per listing/instructions, doors closed and secured, covers in place and secured, no evidence of impending failure. Note: NFPA 70E-2027 has been issued - confirm the adopted edition before citing section numbers.

### Step 2 - Establish an electrically safe work condition (ESWC, 120.6 in 2024; 120.5 in 2021)
1. Determine all possible sources (drawings, labels, field check). 2. Interrupt load current, open the disconnecting device for each source. 3. Visually verify open blades/withdrawn breaker where possible. 4. Release stored electrical energy. 5. Release or block stored mechanical energy. 6. Apply LOTO per established procedures. 7. Test each phase conductor or circuit part at each point of work, phase-to-phase and phase-to-ground, with an adequately rated test instrument; verify the tester on a known source before and after (live-dead-live, 110.6(E)), or use a listed absence-of-voltage tester (UL 1436). 8. Ground where induced voltages or stored energy could re-energize (temporary protective grounds rated for available fault current, ASTM F855).

### Step 3 - Shock risk assessment (130.4)
Approach boundaries for AC systems (Table 130.4(E)(a), phase-to-phase):

| Nominal voltage | Limited approach (exposed movable conductor) | Limited approach (fixed part) | Restricted approach |
|---|---|---|---|
| < 50 V | Not specified | Not specified | Not specified |
| 50-150 V | 10 ft 0 in | 3 ft 6 in | Avoid contact |
| 151-750 V | 10 ft 0 in | 3 ft 6 in | 1 ft 0 in |
| 751 V-15 kV | 10 ft 0 in | 5 ft 0 in | 2 ft 2 in |
| 15.1-36 kV | 10 ft 0 in | 6 ft 0 in | 2 ft 7 in |
DC systems (Table 130.4(E)(b)): < 50 V not specified; 50-300 V: 10 ft 0 in / 3 ft 6 in / avoid contact; 301 V-1 kV: 10 ft 0 in / 3 ft 6 in / 1 ft 0 in; higher DC voltages per the table.
Unqualified persons stay outside the limited approach boundary unless escorted by a qualified person; only qualified persons with shock PPE cross the restricted approach boundary.
OSHA cross-check (1910.333(c)(3), Table S-5, qualified persons): <= 300 V avoid contact; 301-750 V 1 ft 0 in; 751 V-2 kV 1 ft 6 in; 2-15 kV 2 ft 0 in; 15-37 kV 3 ft 0 in. Unqualified persons near overhead lines: 10 ft up to 50 kV plus 4 in per 10 kV above 50 kV.

### Step 4 - Arc flash risk assessment (130.5)
Use the label/study incident energy, or the PPE category method when the equipment is within the table parameters (Table 130.7(C)(15)(a), AC):

| Equipment | Max fault / clearing time / working distance | PPE cat | AFB |
|---|---|---|---|
| Panelboards/other <= 240 V | 25 kA / 0.03 s / 18 in | 1 | 19 in |
| Panelboards/other > 240-600 V | 25 kA / 0.03 s / 18 in | 2 | 3 ft |
| 600 V class MCCs | 65 kA / 0.03 s / 18 in | 2 | 5 ft |
| 600 V class MCCs | 42 kA / 0.33 s / 18 in | 4 | 14 ft |
| 600 V switchgear (PCB or fused) and switchboards | 35 kA / 0.5 s / 18 in | 4 | 20 ft |
| Other 600 V class (277-600 V) equipment | 65 kA / 0.03 s / 18 in | 2 | 5 ft |
| NEMA E2 motor starters 2.3-7.2 kV | 35 kA / 0.24 s / 36 in | 4 | 40 ft |
| Metal-clad switchgear 1-15 kV | 35 kA / 0.24 s / 36 in | 4 | 40 ft |
| Arc-resistant switchgear 1-15 kV, doors closed and latched | 35 kA / 0.24 s / 36 in | N/A | N/A |
| Other equipment 1-15 kV | 35 kA / 0.24 s / 36 in | 4 | 40 ft |
DC (Table 130.7(C)(15)(b), storage batteries/DC switchboards, 2 s arc at 18 in): 100-250 V: < 4 kA cat 2 / 3 ft; 4-7 kA cat 2 / 4 ft; 7-15 kA cat 3 / 6 ft. > 250-600 V: < 1.5 kA cat 2 / 3 ft; 1.5-3 kA cat 2 / 4 ft; 3-7 kA cat 3 / 6 ft; 7-10 kA cat 4 / 8 ft.
PPE category minimum arc rating (Table 130.7(C)(15)(c)): Cat 1 = 4 cal/cm2; Cat 2 = 8; Cat 3 = 25; Cat 4 = 40. Outside the table parameters (higher fault current, longer clearing, shorter working distance) -> incident energy analysis required. Estimate likelihood using Table 130.5(C) (e.g., voltage testing with covers off = likely; normal operation of properly installed, maintained, closed equipment = not likely).

### Step 5 - EEWP content (130.2(B))
Circuit/equipment and location; description of work; justification; work practices; shock and arc flash risk assessment results (boundaries, IE or PPE category); means to restrict access of unqualified persons; evidence of job briefing; energized work approval signature(s). Exemptions: testing, troubleshooting and voltage measuring by qualified persons; thermography and visual inspection outside the restricted approach boundary; access/egress with no electrical work beyond the RAB; general housekeeping beyond the RAB.

### Step 6 - PPE and rubber insulating equipment (130.7, OSHA 1910.137 Table I-4, ASTM D120)
| Glove class | Max use voltage AC | Max use voltage DC (ASTM) | Proof/retest AC | Proof/retest DC |
|---|---|---|---|---|
| 00 | 500 V | 750 V | 2,500 V | 10,000 V |
| 0 | 1,000 V | 1,500 V | 5,000 V | 20,000 V |
| 1 | 7,500 V | 11,250 V | 10,000 V | 40,000 V |
| 2 | 17,000 V | 25,500 V | 20,000 V | 50,000 V |
| 3 | 26,500 V | 39,750 V | 30,000 V | 60,000 V |
| 4 | 36,000 V | 54,000 V | 40,000 V | 70,000 V |
- Test intervals (1910.137 Table I-5): gloves before first issue and every 6 months; blankets and sleeves every 12 months; line hose and covers upon indication of damage; equipment tested but not issued may not be placed in service unless tested within the previous 12 months. Air test before each use; leather protectors over rubber gloves.
- Test instruments (110.6): rated for the circuit voltage and the overvoltage category (UL/IEC 61010-1 CAT III/IV), visually inspected before each use, operation verified on a known source before and after an absence-of-voltage test at >= 50 V.
- Arc-rated clothing per ASTM F1506; face shield + balaclava or hood per the category/energy; insulated hand tools per ASTM F1505 (1,000 V rated).

### Step 7 - Facility inspection checklist (OSHA 1910.303-.305 / NEC)
| Area | Requirement |
|---|---|
| Working space | Depth per 1910.303(g) Table S-1 / NEC 110.26: 0-150 V to ground: 3/3/3 ft (Conditions 1/2/3); 151-600 V (NEC 2023: 151-1000 V): 3 / 3.5 / 4 ft; width >= 30 in or equipment width; headroom 6.5 ft (OSHA 6.25 ft for installations before Aug 13, 2007); equipment doors open >= 90 deg; no storage |
| Personnel doors | Equipment >= 800 A with OCPD/switching: doors within 25 ft of working space open in egress direction with listed panic/fire exit hardware (NEC 110.26(C)(3)) |
| Guarding | Live parts >= 50 V guarded (1910.303(g)(2)); dead-front covers, no open knockouts, filler plates in panels |
| Identification | Disconnects legibly marked with purpose (1910.303(f)); panel directories legible |
| Grounding | Equipment grounding continuity; no reverse polarity; 3-prong integrity |
| GFCI | Construction: 120 V single-phase 15/20 A receptacles not part of permanent wiring (1926.404(b)(1)(ii)) or assured equipment grounding conductor program; NFPA 70E 110.8 (120 V 15/20/30 A for maintenance, construction, outdoors); NEC 210.8, 590.6 |
| Flexible cords | Not substitute for fixed wiring; not through walls/doors/windows; no splices except hard/junior hard service 14 AWG and larger spliced to retain insulation and jacket properties (1910.305(g)(2)(ii)); strain relief |
| Hazardous locations | Equipment marked for class/division or zone (1910.307) |
| Labels | Arc flash labels present, legible, durable, current |

### Step 8 - Program elements and audits (110.3)
ESP documented with principles, controls, procedures, risk assessment procedure, job safety planning and briefing (110.3(I)), incident investigation (110.3(J)), LOTO (110.3(K)) and auditing (110.3(L)): ESP audit at intervals <= 3 years; field work audit <= 1 year; LOTO program and procedure audit <= 1 year by a qualified person covering at least one LOTO in progress; audits documented. Host/contract employer duties and documented meeting (110.5). Training per 110.4.

### Step 9 - Temporary power and portable equipment
- Construction sites: GFCI on 120 V, single-phase, 15/20 A receptacles not part of permanent wiring, or an assured equipment grounding conductor program tested before first use, after repair, and every 3 months (6 months for fixed cord sets/receptacles not exposed to damage) (1926.404(b)(1)); NEC 590.6 for temporary installations (GFCI/SPGFCI).
- Cords and cord-and-plug equipment: inspect before each use/shift for external defects (1910.334(a)(2), 70E 110.7(C)); remove damaged items from service; use hard/extra-hard usage types; do not use cords to raise or lower equipment.
- Portable generators: bonding per NEC 250.34; GFCI on receptacles per manufacturer/590.6.
- Battery rooms: ventilation for hydrogen, eyewash, insulated tools, DC arc flash and shock boundaries (NFPA 70E Art. 320).

### Step 10 - Incident response and KPIs
- Electrical contact response: de-energize or use insulated rescue hook, call EMS, CPR/AED; every shock is a medical evaluation (delayed cardiac effects); preserve scene for investigation.
- Record and report per OSHA 1904 (1904.39: fatality within 8 h; in-patient hospitalization, amputation, eye loss within 24 h).
- KPIs: % of tasks with job briefings, EEWPs issued vs energized work observed, overdue rubber goods tests, label currency (% buses with study < 5 years), field audit findings closed on time, near-miss reports per 100 workers.

### Step 11 - Task decision quick table (verify against Table 130.5(C) of the adopted edition)
| Task (equipment in normal operating condition unless noted) | Arc flash PPE likely needed? | EEWP? |
|---|---|---|
| Operating a breaker/switch with doors closed, normal condition | No | No |
| Same operation with evidence of impending failure / abnormal condition | Yes | De-energize upstream instead |
| Voltage testing, removing bolted covers, opening hinged doors exposing parts | Yes | No (testing exempt) |
| IR thermography / visual inspection outside the RAB | No (shock awareness only) | No |
| Racking a breaker in/out of switchgear | Yes (use remote racking where available) | Per ESP |
| Repair/replace a component on an energized circuit | Yes | Yes - justify or de-energize |

### Step 12 - OSHA standards frequently cited for electrical work
| Standard | Title | Typical finding |
|---|---|---|
| 1910.147 | The control of hazardous energy (lockout/tagout) - consistently in OSHA's top-10 list | No written ECPs, no annual periodic inspection, missing training certification |
| 1910.303 | General requirements | Blocked working space, unmarked disconnects, unguarded live parts |
| 1910.304 | Wiring design and protection | Missing EGC continuity, reversed polarity, GFCI not provided |
| 1910.305 | Wiring methods, components, and equipment for general use | Cords as fixed wiring, open knockouts, missing covers |
| 1910.333 | Selection and use of work practices | Energized work without justification, no verification of de-energization |
| 1910.335 | Safeguards for personnel protection | No insulated tools/PPE, no barricades or attendants |
| 1910.137 | Electrical protective equipment | Gloves past 6-month retest, no air test |

## Checks & common mistakes
- "Testing for absence of voltage" with a non-contact tester only, or skipping live-dead-live.
- Treating troubleshooting as exempt from PPE; it is exempt from the permit, not from PPE.
- Boundaries measured from the panel door instead of the exposed energized part.
- Class 00 gloves on > 500 V AC circuits; out-of-date glove test stamp; gloves in stock > 12 months since test issued without retest.
- Using the PPE category table outside its parameters (e.g., 480 V MCC fed by a breaker with 0.5 s clearing - not covered by the 0.03 s row).
- Mixing AC and DC tables; applying 70E boundaries but ignoring the more restrictive OSHA overhead-line distances.
- Working space used as storage; equipment doors that cannot open 90 deg (110.26(A)(2)); personnel doors without panic hardware at >= 800 A rooms (110.26(C)(3)).
- Arc flash labels inconsistent with the latest study; missing label durability.
- No escort/attendant control for unqualified persons inside the LAB.
- Citing 2021 section numbers (110.5 ESP, 110.6 training, 110.8 test instruments, 120.5 ESWC) in a 2024-edition program.

## Output template
```markdown
# Electrical Safety Assessment - <Site / Task>
Date: <> | Assessor: <> | Basis: NFPA 70E-2024, OSHA 1910 Subpart S
## 1. Task / equipment description and justification for energized work
## 2. Shock risk assessment (voltage, LAB, RAB, shock PPE, glove class)
## 3. Arc flash risk assessment (IE or category, AFB, PPE, likelihood per Table 130.5(C))
## 4. ESWC or EEWP (attach permit)
## 5. Inspection findings
| # | Location | Finding | OSHA / NEC ref | Risk | Corrective action | Owner | Due |
## 6. Program gaps (training, audits, LOTO, contractors)
```

## Standards referenced
OSHA 29 CFR 1904.39, 1910.137, 1910.147, 1910.269, 1910.301-.399 (Subpart S), 1926 Subpart K; NFPA 70E-2024 (Art. 100, 105, 110, 120, 130, 320, Annex F, J); NFPA 70 (NEC) 110.26, 210.8, 400, 590.6; NFPA 70B-2023; ASTM D120, F496, F855, F1505, F1506; UL 61010-1, UL 1436; ANSI Z535.

## Worked example
Task: troubleshoot a starter control fault in a 480 V MCC bucket, door open, circuit energized.
- Justification: diagnostic testing infeasible de-energized -> permit exemption for testing/troubleshooting by a qualified person, but PPE and job briefing still required.
- Shock: 480 V -> LAB 3 ft 6 in (fixed), RAB 1 ft 0 in. Hands will cross RAB -> Class 00 gloves (500 V max use) acceptable for 480 V AC; leather protectors; CAT III 600 V/CAT IV multimeter.
- Arc flash: label shows 6.8 cal/cm2 at 18 in, AFB 4 ft 2 in -> arc-rated clothing >= 8 cal/cm2, arc-rated face shield and balaclava, hearing protection; barricade 4 ft 2 in (larger than LAB) to keep unqualified persons out.
- Likelihood (Table 130.5(C)): voltage testing on exposed parts = likely -> PPE required.
- Inspection add-on: storage in front of MCC reduces clear depth to 2 ft (< 3.5 ft Condition 2) -> remove, mark floor.

## Worked example 2 - DC battery string (table method)
Task: retorque intercell connectors on a 60-cell VRLA string (nominal 120 VDC), no arc flash study.
- Short-circuit estimate: 60 cells x 0.9 mOhm = 0.054 ohm; Isc ~ 120 V / 0.054 ohm = 2,222 A (2.2 kA) - use manufacturer short-circuit data when available.
- Table 130.7(C)(15)(b), 100-250 V, < 4 kA -> PPE category 2 (>= 8 cal/cm2), AFB 3 ft.
- Shock (Table 130.4(E)(b), 50-300 V DC): LAB 3 ft 6 in fixed, RAB avoid contact -> Class 00 gloves (750 VDC max use) with protectors, insulated tools.
- Battery room: hydrogen ventilation verified, eyewash available, remove metal jewelry; the string cannot be fully de-energized (cells always live) -> document justification and job safety plan.
