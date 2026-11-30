---
name: electrical-machine-safety-reports
description: Produces electrical and machine safety assessments and compliance reports for industrial machinery and control panels - hazard identification, ISO 13849-1 / ANSI B11.0 risk assessment, required performance level (PLr), safeguarding and safety distances, NFPA 79 electrical review, SCCR verification and NEC 409/670 nameplate checks. Use when asked to "write a machine safety report", "risk assess this machine", "what PL do I need", "light curtain safety distance", "NFPA 79 compliance review", "check panel SCCR", "UL 508A panel review" or "safeguarding gap analysis".
---
# Electrical & Machine Safety Reports

Task templates: [tasks/electrical-machine-safety-reports.md](../tasks/electrical-machine-safety-reports.md)

## When to use
- New or modified machine/cell needs a documented risk assessment before commissioning or acceptance.
- Safeguarding gap analysis of existing equipment (OSHA 1910.212 general requirement, 1910.217 presses).
- NFPA 79 / NEC Article 409 and 670 review of an industrial control panel or machine.
- Selecting safety function architecture (category, PL, SIL) and calculating safety distances for guards, light curtains, two-hand controls.
- Verifying short-circuit current rating (SCCR) against available fault current at the point of installation.
- Writing the safety section of a machine acceptance, FAT/SAT or field evaluation report.

## Inputs to ask for (if missing)
1. Machine description, tasks and life-cycle phases (operation, setup, cleaning, maintenance, troubleshooting).
2. Energy sources and magnitudes (voltage, pneumatic, hydraulic, gravity, stored energy), stopping times measured or vendor-stated.
3. Existing safeguards: fixed guards, interlocked doors (switch type), presence-sensing devices, E-stops, safety relay/PLC model.
4. Operator exposure: frequency and duration, number of people, skill level, ability to avoid the hazard.
5. Electrical data: supply voltage, panel FLA, available fault current at the feeder, component SCCRs, enclosure type, area classification.
6. Applicable standards set by the client/AHJ (NFPA 79, UL 508A, ANSI B11 series, RIA R15.06, ISO 13849-1, IEC 62061, CSA Z432 if Canada).
7. Prior incidents, near misses, OSHA citations.

## Method
### Step 1 - Define limits and tasks (ANSI B11.0 / ISO 12100)
- Use, space, time and environmental limits; list every task by life-cycle phase. Most injuries occur during non-production tasks - include clearing jams, setup, cleaning.

### Step 2 - Identify hazards per task
Mechanical (crushing, shearing, entanglement, impact), electrical (shock, arc flash, burns), thermal, noise, ergonomic, fluid injection, stored energy, unexpected start-up. Record each as Task -> Hazard -> Hazardous event -> Harm.

### Step 3 - Estimate risk and required PL (ISO 13849-1 risk graph)
Parameters: S1 slight (reversible) / S2 serious (irreversible or death); F1 seldom/short exposure / F2 frequent/continuous; P1 avoidance possible / P2 scarcely possible.

| S | F | P | PLr |
|---|---|---|---|
| S1 | F1 | P1 | a |
| S1 | F1 | P2 | b |
| S1 | F2 | P1 | b |
| S1 | F2 | P2 | c |
| S2 | F1 | P1 | c |
| S2 | F1 | P2 | d |
| S2 | F2 | P1 | d |
| S2 | F2 | P2 | e |

Alternative: ANSI B11.0 / RIA R15.06 matrix (severity x probability -> negligible/low/medium/high) when the client uses ANSI practice; map high risk -> control reliable (typically PL d, Cat 3).

### Step 4 - Apply the hierarchy of controls
Elimination/substitution -> guards and safeguarding devices -> awareness means (ANSI Z535 signs) -> training/procedures -> PPE. Never rely on administrative controls for an S2/F2 hazard.

### Step 5 - Verify the safety function (ISO 13849-1)
- Achieved PL from: Category (B, 1, 2, 3, 4), MTTFd per channel (low 3-10 y, medium 10-30 y, high 30-100 y), DCavg (none <60 %, low 60-90 %, medium 90-99 %, high >=99 %), CCF score >= 65 points (Cat 2-4).
- Electromechanical B10d -> MTTFd = B10d / (0.1 x nop), nop = d_op x h_op x 3600 / t_cycle. Also T10d = B10d / nop: replace the component before T10d if it is shorter than the 20-year mission time.
- Cap MTTFd per channel at 100 y (Cat B-3) or 2500 y (Cat 4) before reading the PL chart; a higher computed value earns no extra credit.
- Achieved PL >= PLr for each safety function. Use SISTEMA or equivalent and attach the report.

| Category | Basic idea | Fault behavior | Typical max PL |
|---|---|---|---|
| B | Basic safety principles, components suit the application | Single fault can cause loss of the function | b |
| 1 | B + well-tried components and principles | As B, lower probability | c |
| 2 | B + periodic test by the machine control (test rate >= 100x demand rate) | Fault between tests can cause loss | d |
| 3 | Single-fault tolerant, some faults detected | Accumulation of undetected faults can cause loss | e (d typical) |
| 4 | Single-fault tolerant, faults detected at or before next demand | Accumulated faults do not cause loss | e |

| PL | PFHd (1/h) | Approx. SIL (IEC 62061) |
|---|---|---|
| a | 1e-5 to <1e-4 | - |
| b | 3e-6 to <1e-5 | SIL 1 |
| c | 1e-6 to <3e-6 | SIL 1 |
| d | 1e-7 to <1e-6 | SIL 2 |
| e | 1e-8 to <1e-7 | SIL 3 |

### Step 6 - Calculate safety distances
- ANSI B11.19 (US): Ds = K x (Ts + Tc + Tr + Tbm) + Dpf, K = 63 in/s (1.6 m/s); Dpf for light curtains = 3.4 x (S - 0.276) in, S = object sensitivity in inches; Tbm = brake monitor allowance.
- OSHA 1910.217(c)(3)(iii)(e) press minimum: Ds = 63 in/s x Ts. Two-hand control (full-revolution clutch): Dm = 63 in/s x Tm.
- ISO 13855: S = K x T + C; for detection capability d <= 40 mm: K = 2000 mm/s, C = 8(d - 14); if S > 500 mm recompute with K = 1600 mm/s (minimum 500 mm). Minimum 100 mm in all cases.
- Fixed guard openings: reach-through per ANSI B11.19 / ISO 13857 tables; OSHA 1910.217 Table O-10 for presses.
- Stop time must be measured with a stop-time meter at worst case (max speed, max load, warm), not taken from the brochure. If only the vendor figure exists, add at least 20 % for brake wear and use the slower of two redundant stop channels.

| Device | US penetration factor (B11.19) | ISO 13855 additional distance C |
|---|---|---|
| Light curtain, d <= 40 mm | Dpf = 3.4 x (S - 0.276) in | 8 x (d - 14) mm |
| Safety mat | 48 in | 1200 mm |
| Two-hand control, encroachment not restricted | 550 mm (21.65 in) | 250 mm (2010 ed.); raised to 550 mm in the 2024 revision (confirm edition) |
| Two-hand control, encroachment prevented (shrouded) | may be 0 | may be 0 (S still >= 100 mm) |

### Step 7 - Electrical review (NFPA 79 / NEC)
| Item | Reference | Check |
|---|---|---|
| Supply disconnecting means, lockable in OFF | NFPA 79 Ch. 5 | Within sight, handle height, interlocked with door |
| SCCR marked, >= available fault current | NFPA 79 / NEC 409.22, 409.110, 670.3 | UL 508A Supplement SB method |
| Overcurrent protection of conductors, control transformer | NFPA 79 Ch. 7 | Primary/secondary OCPD sized |
| Equipment grounding, protective bonding circuit | NFPA 79 Ch. 8 | Continuity test |
| Control circuit voltage, grounded control, E-stop | NFPA 79 Ch. 9 | Stop Cat 0/1/2; E-stop Cat 0 or 1, hardwired or safety-rated |
| Wiring color, conductor sizes, labeling | NFPA 79 Ch. 13-14 | Red/black/blue/green-yellow conventions |
| Warning marks and arc flash label | NEC 110.16, NFPA 70E 130.5(H) | Durable label |
| Insulation resistance / continuity / functional tests | NFPA 79 Ch. 18 | Test records |

### Step 8 - SCCR verification (UL 508A SB4)
1. List every power-circuit component and its SCCR (standard or high-fault with specific fuse/breaker).
2. Apply current-limiting OCPD let-through only where allowed by SB4 rules and listed combinations.
3. Panel SCCR = lowest component/combination rating in the power circuit.
4. Compare with available fault current at the panel line terminals (from the short-circuit study or utility + transformer point-to-point). Fail if panel SCCR < available fault.
5. Unmarked components take the UL 508A Table SB4.1 default (e.g., 10 kA for terminal and power distribution blocks); these defaults usually set the panel rating.
6. Control-transformer secondaries with an isolated winding may be credited per SB4.3.1; if impedance is unknown use Z = 2.1 %.
7. NEC 409.22(B) requires the available fault current calculation to be documented with its date; recheck after utility or transformer changes.

### Step 9 - Residual risk and report
Re-score each hazard after controls; document residual risk, required training, signage and PPE. Sign-off by risk assessment team (engineering, operations, maintenance, EHS).

## Checks & common mistakes
- Assessing only normal operation - setup, maintenance and jam clearing are the high-risk tasks.
- Treating an E-stop as a safeguard; it is a complementary measure, not primary protection.
- Using catalog stop times or omitting brake wear allowance in safety distance.
- Single-channel interlock on a Cat 3/PL d function; one contactor without monitoring.
- Safety PLC "safe" outputs driving standard contactors with no feedback (EDM).
- SCCR assumed equal to main breaker interrupting rating; 5 kA default components left in a 65 kA panel.
- Control circuit taken from line-side of disconnect without marking and orange wiring (NFPA 79 excepted circuits).
- No re-validation after modification; MOC skipped.
- MTTFd above 100 y (Cat B-3) credited; T10d shorter than mission time ignored (no replacement interval set).
- Category 2 claimed without a test rate >= 100x demand rate or without an output path that can stop the machine when a test fails.
- ISO 13855 result below 500 mm left at the K = 1600 value instead of raised to 500 mm.
- Muting or blanking enabled on a light curtain without increasing S (floating blanking enlarges the effective resolution d).
- Reset button located where the operator cannot see the whole hazard zone, or reset inside the guarded area.
- LOTO (29 CFR 1910.147) replaced by a safety-rated interlock for servicing tasks; the minor-servicing exception applies only to routine, repetitive tasks that are integral to production and have alternative effective protection.

### Edge cases
| Situation | What to do |
|---|---|
| Collaborative robot cell | Use ISO 10218-2 / ISO/TS 15066 (power and force limiting); RIA R15.06 in the US |
| Machine shipped from EU with CE mark | Still check NFPA 79 / NEC 670 and SCCR marking; IEC 60204-1 compliance is not NFPA 79 compliance |
| Hazard needs PLr e with Cat 3 | Requires MTTFd high and DCavg medium or better; verify in SISTEMA |
| Gravity-loaded axis | Add mechanical brake test function and load-holding devices; stop Cat 0 alone may drop the load |
| Retrofit of an old press | OSHA 1910.217 applies regardless of age; control reliability and brake monitor required when hands enter the point of operation behind a two-hand control, presence-sensing device or Type B gate (1910.217(c)(5)) |

## Output template
```markdown
# Machine Safety Assessment - <Machine / Cell ID>
Site: <> | Date: <> | Rev: <> | Team: <names/roles> | Standards: ANSI B11.0, ISO 13849-1, NFPA 79
## 1. Machine limits and tasks
## 2. Hazard register
| ID | Task | Hazard | Harm | S | F | P | PLr / Risk | Existing controls |
## 3. Safety functions
| SF | Description | Device chain | Cat | MTTFd | DCavg | PL achieved | PLr | OK? |
## 4. Safety distances
| Device | Ts+Tc+Tr+Tbm | Dpf / C | Required | Installed | OK? |
## 5. Electrical (NFPA 79 / NEC) review
| Item | Finding | Ref | Severity | Action |
## 6. SCCR
Available fault current: <kA> | Panel SCCR: <kA> | Limiting component: <>
## 7. Residual risk, signage, training
## 8. Action list (owner, due date)
```

## Standards referenced
ANSI B11.0, ANSI B11.19, ANSI/RIA R15.06, ISO 12100, ISO 13849-1/-2, ISO 13855, ISO 13857, IEC 62061, IEC 60204-1, NFPA 79, NFPA 70 (NEC) Art. 409 and 670, UL 508A (Supplement SB), NFPA 70E, OSHA 29 CFR 1910.212 (machine guarding, general), 1910.217 (mechanical power presses), 1910.147 (control of hazardous energy), ANSI Z535.4, ISO 10218-2, ISO/TS 15066.

## Worked example
Palletizer infeed, operators reach in to clear jams ~10x per shift, crushing by pusher (serious).
- S2, F2, P1 (slow motion, visible) -> PLr = d.
- Light curtain d = 14 mm, response 20 ms; measured stop time 250 ms; brake monitor allowance 50 ms.
- ANSI B11.19: Ds = 63 x (0.020 + 0.250 + 0.050) + 3.4 x (0.55 - 0.276) = 20.2 + 0.9 = 21.1 in (536 mm).
- ISO 13855 check: S = 2000 x 0.32 + 8 x (14 - 14) = 640 mm > 500 -> K = 1600: S = 512 mm. Use the larger (US site): mount curtain >= 21.1 in from the hazard.
- Architecture: Cat 3, dual-channel curtain OSSDs -> safety relay -> two monitored contactors (EDM), MTTFd high, DCavg medium -> PL d achieved = PLr. OK.
- SCCR: available fault 22 kA at panel; VFD rated 5 kA standard, 65 kA with Class J fuses listed -> fuses installed, panel SCCR limited by 10 kA terminal block -> FAIL; replace with 65 kA-rated blocks, re-mark nameplate.

### Worked example 2 - Interlocked guard door, MTTFd from B10d and a short light curtain distance
Guard door opened every 10 min (t_cycle = 600 s), 220 days/yr, 16 h/day. Dual-channel interlock switch B10d = 2,000,000 and two monitored contactors B10d = 1,300,000 (vendor data). PLr = d.
- nop = 220 x 16 x 3600 / 600 = 21,120 operations/yr.
- Switch MTTFd = 2,000,000 / (0.1 x 21,120) = 947 y; contactor MTTFd = 1,300,000 / 2,112 = 616 y.
- Channel MTTFd = 1 / (1/947 + 1/616) = 373 y -> capped at 100 y (high).
- T10d: switch 2,000,000 / 21,120 = 94.7 y, contactor 61.6 y; both > 20 y mission time, no forced replacement.
- Cat 3, DCavg medium (EDM + cross-monitoring), MTTFd high, CCF >= 65 -> PL e region >= PLr d. OK.
- Second opening protected by a light curtain d = 30 mm, total T = 15 + 10 + 180 ms = 0.205 s.
- ISO 13855: C = 8 x (30 - 14) = 128 mm; S = 2000 x 0.205 + 128 = 538 mm > 500 -> K = 1600: S = 456 mm < 500 -> use S = 500 mm.
- ANSI B11.19: Dpf = 3.4 x (1.181 - 0.276) = 3.08 in; Ds = 63 x 0.205 + 3.08 = 16.0 in (406 mm). Mount at the larger value, 500 mm (19.7 in), if the client requires both standards.
