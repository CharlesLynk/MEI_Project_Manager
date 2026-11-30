---
name: arc-flash
description: Performs and reviews arc flash risk assessments per NFPA 70E-2024 Article 130 and IEEE 1584-2018 - data collection, short-circuit and protective device coordination inputs, arcing current and incident energy, arc flash boundary, PPE selection (incident energy or PPE category method), labels and mitigation (maintenance switch, ZSI, arc flash relays, remote racking). Use when asked to "do an arc flash study", "calculate incident energy", "what PPE category", "arc flash boundary", "review arc flash labels", "reduce incident energy", "IEEE 1584 inputs" or "DC arc flash for batteries".
---
# Arc Flash

Task templates: [tasks/arc-flash.md](../tasks/arc-flash.md)

## When to use
- New facility or major modification requiring an arc flash risk assessment (NFPA 70E 130.5).
- Five-year review (or after changes) of an existing incident energy analysis (130.5(G): review at intervals not to exceed 5 years).
- Selecting PPE for a specific task, or checking whether the PPE category tables are applicable.
- Designing mitigation to bring equipment below 8, 12 or 40 cal/cm2.
- Auditing labels for content and durability (130.5(H)), and NEC 110.16 field marking.
- Checking NEC 240.67 / 240.87 arc energy reduction for fuses and breakers rated (or adjustable to) 1200 A or more.

## Inputs to ask for (if missing)
1. One-line diagram with utility available fault (3-phase and X/R), transformers (kVA, %Z, X/R), cables (size, length, conduit), motors contributing fault current.
2. Protective devices: make/model/trip unit settings, fuse types and ratings, relay curves and CT ratios.
3. Equipment type, voltage, electrode configuration, conductor gap, enclosure dimensions (IEEE 1584 Table 8 defaults if unknown).
4. Working distance per task and equipment class.
5. Operating scenarios: utility only, generator, tie closed/open, maintenance mode.
6. Tasks to be performed and equipment condition (normal operating condition per NFPA 70E 110.2 / 130.2: installed and maintained properly, doors closed and secured, covers in place, no evidence of impending failure).

## Method
### Step 1 - Data collection and model
Build the short-circuit model (ANSI/IEEE C37 methods), include motor contribution for the first cycles, and verify every protective device setting in the field. Use IEEE 1584.1 as the data-collection checklist.

### Step 2 - Bolted fault current at each bus
Point-to-point screening: I_sc(xfmr, infinite bus) = FLA x 100 / %Z; FLA = kVA x 1000 / (1.732 x V). Cable: f = 1.732 L I / (C n V), M = 1 / (1 + f), I = M x I_upstream (C from conductor tables). Bussmann practice multiplies marked %Z by 0.9 (UL 1561 +/-10% tolerance) for the maximum case; also run a minimum-source case, because low current can lengthen clearing time.

### Step 3 - IEEE 1584-2018 model inputs and validity (clause 4.2)
| Parameter | Range |
|---|---|
| Voltage | 208 V - 15 kV, 3-phase AC, 50/60 Hz |
| Bolted fault | 500 A - 106 kA (208-600 V); 200 A - 65 kA (601 V - 15 kV) |
| Gap | 6.35-76.2 mm (208-600 V); 19.05-254 mm (601 V - 15 kV) |
| Working distance | >= 305 mm (12 in) |
| Enclosure | width >= 4 x gap; height/width capped at 1244.6 mm (49 in) in the CF equations |
| Electrode configurations | VCB, VCBB, HCB (enclosed); VOA, HOA (open air) |

Typical defaults (IEEE 1584-2018 Tables 8 and 10; use field data when available):

| Equipment class | Gap (mm) | Enclosure H x W x D (mm) | Working distance |
|---|---|---|---|
| 15 kV switchgear | 152 | 1143 x 762 x 762 | 914.4 mm (36 in) |
| 15 kV MCC | 152 | 914.4 x 914.4 x 914.4 | 914.4 mm (36 in) |
| 5 kV switchgear | 104 | 914.4 x 914.4 x 914.4 or 1143 x 762 x 762 | 914.4 mm (36 in) |
| 5 kV MCC | 104 | 660.4 x 660.4 x 660.4 | 914.4 mm (36 in) |
| LV switchgear | 32 | 508 x 508 x 508 | 609.6 mm (24 in) |
| LV MCC and panelboards | 25 | 355.6 x 304.8 x (<= 203.2 shallow / > 203.2 deep) | 457.2 mm (18 in) |
| LV cable junction box | 13 | 355.6 x 304.8 x (shallow or deep) | 457.2 mm (18 in) |

Electrode configuration: VCB = vertical conductors, arc can run off the ends (most switchgear, MCC vertical bus); VCBB = vertical conductors terminating on an insulating barrier (line-side lugs above a barrier); HCB = horizontal conductors pointing at the worker (horizontal bus, many main lugs) - usually the highest energy. When unsure, run VCB and HCB and keep the worst.

### Step 4 - Arcing current, duration and incident energy
1. Intermediate arcing current I_arc_Voc = 10^(k1 + k2 lg I_bf + k3 lg G) x (k4 I_bf^6 + ... + k9 I_bf + k10) (Eq. 1, Table 1) at 600, 2,700 and 14,300 V. Above 600 V interpolate to system voltage (Eqs. 16-18). At or below 600 V use only the 600 V value and Eq. 25: I_arc = 1 / sqrt[(0.6/V_oc)^2 x (1/I_arc_600^2 - (0.6^2 - V_oc^2)/(0.6^2 x I_bf^2))].
2. Variation factor VarCf = k1 V^6 + ... + k7 (Table 2, V in kV); I_arc_min = I_arc x (1 - 0.5 VarCf). For LV, I_arc_600 inside the energy equation stays at the full value; only I_arc is reduced.
3. Read clearing time T from the upstream device TCC at both I_arc and I_arc_min (current through the device, not the bus total; include breaker opening time - e.g. 3-5 cycles for MV breakers + relay time - and trip-unit tolerance bands).
4. Enclosure size correction factor CF: EES = (Height1 + Width1)/2 in inches (minimum 20 in for typical boxes). "Shallow" only if V < 600 V, H and W < 508 mm and depth <= 203.2 mm. Typical: CF = b1 EES^2 + b2 EES + b3; shallow: CF = 1/(b1 EES^2 + b2 EES + b3) (Table 7). A 508 x 508 mm opening gives EES = 20 in and CF = 1.000 for VCB.
5. Incident energy (Eq. 6, LV): E = (12.552/50) T x 10^(k1 + k2 lg G + k3 I_arc_600/(k4 I_bf^7 + ... + k10 I_bf) + k11 lg I_bf + k12 lg D + k13 lg I_arc + lg(1/CF)) in J/cm2; T in ms, G and D in mm, currents in kA (Table 3). Compute for both arcing currents and keep the larger. AFB = distance where E = 1.2 cal/cm2 (5.0 J/cm2), Eq. 10.
6. Duration: IEEE 1584-2018 treats 2 s as a reasonable maximum where the worker can move away; document the basis and do not apply it in confined spaces, bucket trucks or behind obstructions.
Use software (ETAP, SKM, EasyPower) or a verified script for production work. Hand checks: E is exactly linear in T; at fixed currents E ~ D^k12, with -k12 = 1.598 (VCB), 1.809 (VCBB), 2.030 (HCB), 1.598 (VOA), 1.990 (HOA) at 600 V.

### Step 5 - PPE selection (NFPA 70E 130.5(G) and 130.7)
- Incident energy method: arc rating of clothing >= calculated E at working distance (Table 130.5(G) guidance for clothing).
- PPE category method: only if equipment parameters are within Table 130.7(C)(15)(a) (AC) or (b) (DC) limits (max fault current and clearing time); otherwise an incident energy analysis is required. Do not mix methods on the same equipment.
- PPE category minimum arc ratings (Table 130.7(C)(15)(c)): Cat 1 = 4 cal/cm2, Cat 2 = 8, Cat 3 = 25, Cat 4 = 40.
- Above 40 cal/cm2: no PPE category; require de-energization or engineering mitigation (energized work only if justified per 110.2/130.2). 40 cal/cm2 is not a code ceiling, but most owners adopt it as one.

### Step 6 - Label content (130.5(H))
Nominal voltage; arc flash boundary; and at least one of: available incident energy and working distance, OR PPE category (not both), OR minimum arc rating of clothing, OR site-specific PPE level. Label must be durable for the environment (new in 2024). Update labels when the study changes; review at least every 5 years. NEC 2023 110.16(B): service equipment and feeder-supplied equipment rated 1000 A or more also need nominal voltage, available fault current, OCPD clearing time and the label date (service equipment >= 1200 A in NEC 2020).

### Step 7 - Mitigation options (ranked by effect)
| Option | Mechanism | Typical effect |
|---|---|---|
| Energy-reducing maintenance switch (NEC 240.87) | Instantaneous pickup lowered during work | Clearing time to ~0.05 s |
| Zone-selective interlocking | Fast trip when downstream fault not seen | Removes intentional delay |
| Bus differential / arc flash relay (light + current) | Detection in ~ms, trip upstream | Often < 4-8 cal/cm2 |
| Current-limiting fuses (Class J/L/RK1) | Clear in < 1/2 cycle within range | Large reduction if I_arc in limiting range |
| Remote racking/switching, IR windows | Increase working distance / avoid exposure | Task-specific |
| Arc-resistant switchgear (IEEE C37.20.7) | Directs energy away with doors closed | Normal operating condition only |
| Split bus / smaller transformers / high-resistance grounding | Lower fault current / fewer arc paths | Design stage |

NEC 240.87 (breaker whose highest trip setting is, or can be adjusted to, 1200 A or more): ZSI, differential relaying, energy-reducing maintenance switching with local status indicator, energy-reducing active arc flash mitigation system, instantaneous trip or instantaneous override set below the available arcing current, or an approved equivalent; document that the setting is below the arcing current and performance-test at installation. NEC 240.67 (fuses 1200 A or more): fuse clearing time <= 0.07 s at the available arcing current, otherwise one of the listed means.

### Step 8 - DC systems (batteries, PV, DC drives)
NFPA 70E Annex D maximum power method (Doan): I_arc = 0.5 I_bf; E (cal/cm2) = 0.01 x V_sys x I_arc x T_arc / D^2 (D in cm, T in s); multiply by 3 for arc-in-a-box. Applicable up to 1000 V DC; conservative screening only (Stokes-Oppenlander / Ammerman iterative models give lower values).

### Step 9 - PPE category method limits
AC, Table 130.7(C)(15)(a) (NFPA 70E-2024; working distance 455 mm (18 in) for <= 600 V rows, 914 mm (36 in) for 1-15 kV rows):

| Equipment | Max available fault / max clearing time | Category | AFB |
|---|---|---|---|
| Panelboards/other equipment 240 V and below | 25 kA / 0.03 s (2 cycles) | 1 | 485 mm (19 in) |
| Panelboards/other equipment > 240 V to 600 V | 25 kA / 0.03 s (2 cycles) | 2 | 900 mm (3 ft) |
| 600 V class MCCs | 65 kA / 0.03 s (2 cycles) | 2 | 1.5 m (5 ft) |
| 600 V class MCCs | 42 kA / 0.33 s (20 cycles) | 4 | 4.3 m (14 ft) |
| 600 V class switchgear and switchboards | 35 kA / 0.5 s (30 cycles) | 4 | 6 m (20 ft) |
| Other 600 V class (277-600 V nominal) equipment | 65 kA / 0.03 s (2 cycles) | 2 | 1.5 m (5 ft) |
| NEMA E2 (fused contactor) motor starters 2.3-7.2 kV | 35 kA / 0.24 s (15 cycles) | 4 | 12 m (40 ft) |
| Metal-clad switchgear 1-15 kV | 35 kA / 0.24 s (15 cycles) | 4 | 12 m (40 ft) |
| Arc-resistant switchgear 1-15 kV, doors closed and secured | 35 kA / 0.24 s | N/A | N/A |
| Other equipment 1-15 kV | 35 kA / 0.24 s (15 cycles) | 4 | 12 m (40 ft) |

DC, Table 130.7(C)(15)(b) (storage batteries, DC switchboards, other DC sources; max arc duration 2 s, working distance 455 mm):

| Voltage | Available fault current | Category | AFB |
|---|---|---|---|
| 100-250 V | < 4 kA / 4 to < 7 kA / 7 to < 15 kA | 2 / 2 / 3 | 3 ft / 4 ft / 6 ft |
| > 250-600 V | < 1.5 kA / 1.5 to < 3 kA / 3 to < 7 kA / 7 to < 10 kA | 2 / 2 / 3 / 4 | 3 ft / 4 ft / 6 ft / 8 ft |

If the actual fault current or clearing time exceeds the listed limits, the table cannot be used. The 0.03 s rows assume the upstream device clears instantaneously at the arcing current - check the TCC. NFPA 70E-2027 has been issued; confirm rows and section numbers against the edition the site has adopted.

### Step 10 - Study deliverables and data collection checklist
- Field data sheet per bus: equipment type, manufacturer, voltage, bus configuration, gap, enclosure H x W x D, upstream device and settings as found, cable size/length/conduit type, nameplate photos.
- Report sections: executive summary, methodology, assumptions, scenarios, short-circuit and device duty check (AIC/SCCR), TCC plots and coordination comments, arc flash results table, mitigation, label samples, model files.
- Device duty check (NEC 110.9/110.10): flag every device whose interrupting rating < available fault - a separate hazard from arc flash.
- Revisit triggers: utility fault current change, transformer replacement, setting changes, new generator, major modification, 5-year maximum.

### Step 11 - Edge cases
| Situation | Handling |
|---|---|
| Line side of a main breaker or fused switch | Cleared by the upstream device (transformer primary fuse/relay); label separately, often > 40 cal/cm2 |
| Utility primary protection data unavailable | Request it; meanwhile assume the 2 s cap and list as an open item |
| Generator-only scenario | Low fault current can push breakers into the long-time region; often the worst case |
| Tie breaker closed (two sources) | Higher I_bf; check each upstream device's share of the current |
| Inverter sources (UPS, PV, BESS) | Contribution limited to ~1.1-1.5 x rating; model per manufacturer data |
| 208 V equipment on small transformers | IEEE 1584-2018 dropped the 2002 "< 125 kVA" exemption; calculate, noting arcs may not sustain at low current |
| Open-air work (VOA/HOA), outdoor bus | CF = 1 with open-air coefficients; working distance often larger |
| Equipment > 15 kV | Outside IEEE 1584; use the Lee method or NFPA 70E Annex D alternatives, documented as conservative |

## Checks & common mistakes
- Using the bus bolted current to read the TCC instead of the device's share of arcing current.
- Ignoring the reduced arcing current case - lower current can move the device into its short-time or long-time region and produce higher energy.
- Labeling the line side of the main breaker with the main's clearing time; the line side is cleared by the upstream (utility/transformer primary) device.
- Settings in the model differ from field settings; maintenance-mode labels without a procedure to enable the switch.
- Applying PPE category tables beyond their fault current/clearing time limits.
- Studies older than 5 years or not updated after a utility source change.
- Paper labels outdoors (2024 durability requirement).
- Setting an instantaneous or maintenance pickup just below I_arc without the trip-unit tolerance (+/-10-20%); set it below I_arc_min / tolerance.
- Applying the MV interpolation equations to a <= 600 V system, or reducing I_arc_600 inside the LV energy equation.
- Using a shallow-box CF for an enclosure deeper than 203.2 mm, or skipping CF for large MV gear (CF > 1 raises energy).
- Rounding T: E is linear in T, so 0.30 s vs 0.35 s is a 17% energy change.
- Quoting the AFB from the PPE category table when an incident energy analysis exists for the same equipment.
- Confusing the arc flash boundary with the shock approach boundaries of Table 130.4(E)(a) - they are independent.

## Output template
```markdown
# Arc Flash Risk Assessment - <Facility>
Basis: NFPA 70E-2024, IEEE 1584-2018 | Software: <> | Utility data date: <> | Scenarios: <>
## 1. Assumptions and data sources
## 2. Results by bus (worst scenario)
| Bus | kV | Config | Gap mm | Ibf kA | Iarc kA | Iarc_min kA | Device | T (s) | WD in | E cal/cm2 | AFB ft-in | PPE | Notes |
## 3. Equipment > 40 cal/cm2 and > 12 cal/cm2
## 4. Mitigation recommendations (option, new E, cost class)
## 5. Label schedule (text per label)
## 6. Field verification / open items
```

## Standards referenced
NFPA 70E-2024 (Art. 110, 120, 130; Annex D, H), IEEE 1584-2018 (and 1584.1 data collection guide), NFPA 70 (NEC) 110.16, 240.67, 240.87, IEEE C37.20.7, IEEE 3002.8 (short-circuit), IEEE 242 / 3004.x (protection and coordination), ASTM F1506 / F1959 (arc-rated clothing), OSHA 29 CFR 1910.269 and 1910.335, ANSI Z535.4.

## Worked example
480 V LV switchboard, VCB, G = 32 mm, enclosure 508 x 508 x 508 mm, working distance 457.2 mm (18 in), I_bf = 25 kA, upstream main breaker in short-time delay: total clearing 0.30 s at both arcing currents. IEEE 1584-2018 equations (Tables 1, 2, 3, 7; Eqs. 1, 2, 6, 10, 25) computed in Python:

| Quantity | Value |
|---|---|
| I_arc_600 (Eq. 1) | 20.082 kA |
| I_arc at 480 V (Eq. 25) | 18.336 kA |
| VarCf (0.48 kV) / I_arc_min | 0.2465 / 18.336 x (1 - 0.5 x 0.2465) = 16.076 kA |
| Width1 = Height1 = EES / CF | 20.0 in (typical box) / 0.9999 |
| E and AFB at I_arc (0.30 s) | 59.33 J/cm2 = 14.18 cal/cm2; 2,144 mm (7.0 ft) |
| E and AFB at I_arc_min (0.30 s) | 52.32 J/cm2 = 12.50 cal/cm2; 1,982 mm (6.5 ft) |

- Governing: 14.2 cal/cm2, AFB 7 ft 0 in. Arc rating >= 14.2 cal/cm2; a 25 cal/cm2 (Cat 3-level) system if the site uses fixed PPE levels.
- Distance check: at 24 in, E = 14.18 x (457.2/609.6)^1.598 = 8.95 cal/cm2.
- Mitigation: maintenance switch clears in 0.05 s at both currents: E = 2.36 cal/cm2 (9.89 J/cm2), AFB 699 mm (2.3 ft) -> 4 cal/cm2 clothing (Cat 1 level) while the switch is on.
- Cross-check: the same script reproduces IEEE 1584-2018 Annex D.2 (480 V, VCB, 45 kA, 610 x 610 x 254 mm: I_arc 28.793 kA, CF 1.085, E 11.585 J/cm2, AFB 1,029 mm; reduced 25.244 kA, 53.156 J/cm2, 2,669 mm) and matches 31,104 LV enclosed cases from the IEEE 1584 calculator spreadsheet within 0.001%.

## Worked example 2 - reduced arcing current governs
480 V MCC fed by a 1600 A LSI breaker, VCB, G = 25 mm, section 355.6 x 304.8 x 250 mm (deep), D = 457.2 mm, I_bf = 30 kA. Instantaneous pickup 20 kA; short-time band 0.40 s below it.
- I_arc_600 = 24.12 kA; I_arc = 22.03 kA; I_arc_min = 19.32 kA; EES = 20 in, CF = 1.000.
- Full current 22.03 kA > 20 kA -> T = 0.05 s: E = 2.66 cal/cm2, AFB 753 mm (2.5 ft).
- Reduced current 19.32 kA < 20 kA -> T = 0.40 s: E = 18.79 cal/cm2, AFB 2,557 mm (8.4 ft). Governs; label 18.8 cal/cm2. (Full case is marginal too: 20 kA x 1.10 = 22.0 kA.)
- Fix: instantaneous pickup <= 19.32 / 1.1 = 17.5 kA (check coordination with MCC buckets). Both cases then clear in 0.05 s: E = max(2.66, 18.79 x 0.05/0.40 = 2.35) = 2.66 cal/cm2.

## Worked example 3 - DC station battery (screening)
125 V DC battery, I_bf = 10 kA, T = 2 s (cap), D = 18 in = 45.72 cm. I_arc = 5 kA; E = 0.01 x 125 x 5,000 x 2 / 45.72^2 = 5.98 cal/cm2 open air; enclosed x3 = 17.9 cal/cm2. AFB (E = 1.2): 102 cm (3.3 ft) open air, 177 cm (5.8 ft) enclosed. Table 130.7(C)(15)(b), 100-250 V, 7-15 kA: Cat 3, AFB 6 ft - consistent with the enclosed value.
