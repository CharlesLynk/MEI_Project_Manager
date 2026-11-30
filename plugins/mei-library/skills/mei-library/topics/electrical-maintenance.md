---
name: electrical-maintenance
description: Builds and runs electrical preventive/predictive maintenance programs per NFPA 70B-2023 and ANSI/NETA MTS — Electrical Maintenance Program (EMP), equipment condition assessment, intervals, test scopes, acceptance values, and deficiency follow-up. Use when asked to "set up an EMP", "NFPA 70B compliance", "maintenance interval for switchgear", "interpret insulation resistance results", "NETA test scope", "breaker maintenance", "transformer testing" or "prioritize electrical deficiencies".
---
# Electrical Maintenance

Task templates: [tasks/electrical-maintenance.md](../tasks/electrical-maintenance.md)

## When to use
- Creating or auditing an Electrical Maintenance Program (EMP) for a facility (NFPA 70B-2023 is now a mandatory "shall" standard where adopted/enforced).
- Setting maintenance intervals by equipment type and condition (Condition 1/2/3).
- Writing a test scope for a NETA-accredited firm or reviewing the resulting report.
- Interpreting test data: insulation resistance, polarization index, contact/micro-ohm, TTR, winding resistance, breaker trip timing, ground resistance, DGA.
- Prioritizing and closing out deficiencies after an outage.

## Inputs to ask for (if missing)
1. Equipment inventory: type, voltage, rating, manufacturer, age, location (switchgear, MCC, panelboards, transformers, breakers, ATS, cables, UPS, generators, motors).
2. Current single-line diagram, short-circuit/coordination and arc-flash study dates.
3. Maintenance history: last service date per asset, prior test reports, open deficiencies.
4. Operating environment: dust, moisture, corrosive atmosphere, temperature, vibration, outdoor.
5. Criticality: what does a failure shut down or endanger (life safety, process, data center, revenue)?
6. Outage windows available, redundancy (N, N+1, 2N), budget constraints.
7. In-house qualified persons vs. contracted NETA technicians (ETT certification levels).

## Method
### Step 1 — Establish the EMP framework (NFPA 70B-2023, Chapter 4 onward)
- Written program with: EMP coordinator, scope (all equipment covered), inventory, single-line diagram, survey and analysis, maintenance procedures, intervals, records, and periodic EMP audit.
- Tie to NFPA 70E: energized work justification, ESWP, LOTO/electrically safe work condition, arc-flash labels and PPE.
- Document the "fundamental tools": up-to-date SLD and the system studies of NFPA 70B-2023 Chapter 6 — short-circuit (6.3), coordination (6.4) and incident energy/arc-flash (6.7) — reviewed at intervals not exceeding 5 years (aligned with 70E 130.5).

### Step 2 — Assess equipment condition (NFPA 70B-2023, Section 9.3)
Rate each asset on three criteria; the worst (highest-numbered) rating governs:

| Criterion | Condition 1 | Condition 2 | Condition 3 |
|---|---|---|---|
| Physical condition (9.3.1) | Like new; enclosure clean, free of moisture, tight; no unaddressed monitoring notification; no active predictive recommendations; prior maintenance done per EMP | All of Cond. 1 plus any of: results deviate from past data or mfr calls for more frequent maintenance; last cycle required major component repair/replacement; monitoring notifications since last assessment; active predictive recommendations | Changes in operation noted, or any of: missed the last two successive EMP cycles; last two cycles required major repairs; active/unaddressed monitoring notification; urgent actions from predictive techniques |
| Criticality | Failure would not endanger personnel | Same as 1 | Failure could endanger personnel |
| Operating environment | Within rated environment | Within rated environment | Harsh (chemicals, extreme temperature, moisture, dust, vibration) |

### Step 3 — Set intervals (NFPA 70B-2023, 9.2.2 and Table 9.2.2)
- 9.2.2: where manufacturer recommendations are not provided/available and failure presents unacceptable risk, intervals shall not exceed Table 9.2.2. Manufacturer instructions govern when they exist.
- Excerpt of Table 9.2.2 (months, Condition 1 / 2 / 3):

| Equipment | Task | C1 | C2 | C3 |
|---|---|---|---|---|
| All equipment | Infrared thermography | 12 | 12 | 6 |
| Switchgear, substations | Visual inspection | 12 | 12 | 6 |
| Switchgear, substations | Cleaning, lubrication, mechanical, electrical testing | 60 | 36 | 12 |
| Panelboards/switchboards, MCCs, LV/MCCB/ICCB, MV breakers | All tasks | 60 | 36 | 12 |
| Power and distribution transformers | Visual / other tasks | 12 / 60 | 12 / 36 | 6 / 12 |
| Protective relays, electromechanical | All tasks | 36 | 24 | 12 |
| Protective relays, solid-state/microprocessor | All tasks | 60 | 36 | 12 |
| Grounding and bonding | Visual / electrical testing | 12 / 60 | 12 / 36 | 6 / 36 |
| UPS | Visual / cleaning, mechanical, electrical | 6 / 12 | 3 / 6 | 1 / 3 |
| Wiring devices | Visual inspection | 12 | 3 | 1 |
| Portable tools and equipment | Visual before each use; electrical testing | 3 | 3 | 3 |
- Re-rate after every inspection; condition can move up or down. Record the governing criterion so the interval can be defended in an audit.

### Step 4 — Define test scope by equipment (ANSI/NETA MTS section 7.x)
| Equipment | Visual/mechanical | Electrical tests |
|---|---|---|
| LV power CB (draw-out) | Clean, lube per mfr, torque check, racking, interlocks | IR, contact resistance, primary injection of trip unit (LT/ST/I/G) |
| MCCB | Visual, torque | IR, contact resistance (where accessible), primary injection on frames ≥ ~400 A or critical |
| Switchgear bus | Clean, inspect insulators, torque/IR scan | IR (phase-phase, phase-ground), bus contact resistance |
| Dry/liquid transformer | Clean, fans, gauges, leaks | IR + PI, TTR, winding resistance, PF/DF (MV), DGA + oil quality (liquid) |
| MV cable | Terminations, splices | IR; VLF withstand/tan delta or PD per IEEE 400.2/400.3 |
| Grounding | Connections | Fall-of-potential or clamp-on ground resistance, point-to-point continuity |
| ATS | Mechanical operation | IR, contact resistance, timing, transfer under load |
| Protective relays | Settings vs. study | Pickup, timing, targets, trip circuit check |

### Step 5 — Apply acceptance criteria
- Insulation resistance: NETA Table 100.1 (apparatus other than rotating machinery), minimum DC test voltage / recommended minimum IR:

| Nominal rating (V) | Test voltage (VDC) | Min IR (MΩ) |
|---|---|---|
| 250 | 500 | 25 |
| 600 | 1,000 | 100 |
| 1,000 | 1,000 | 100 |
| 2,500 | 1,000 | 500 |
| 5,000 | 2,500 | 1,500 |
| 8,000 | 2,500 | 2,500 |
| 15,000 | 2,500 | 5,000 |
| 25,000 | 5,000 | 10,000 |
| 34,500 and up | 5,000 | 100,000 |
Correct readings to 20 °C (Table 100.14) before trending; control wiring ≥ 2 MΩ.
- Polarization index PI = R10min / R1min; IEEE 43: PI ≥ 2.0 for Class B/F/H windings (≥ 1.5 Class A); PI may be disregarded if R1min > 5,000 MΩ; dielectric absorption ratio DAR = R60s / R30s as a screening index.
- Contact/bus resistance: investigate values that deviate from adjacent poles or similar units by more than 50% of the lowest value (NETA).
- TTR: within 0.5% of adjacent coils or the calculated nameplate ratio (NETA).
- Winding resistance: temperature-corrected values should compare within 1% of factory or previous results (NETA); phase-to-phase comparison is a screening check only (connection-dependent).
- Bolted connections: torque to manufacturer value; absent that, NETA Table 100.12.1 (heat-treated steel, cadmium/zinc plated, SAE Grade 5): 3/8 in = 20 lbf·ft, 1/2 in = 48 lbf·ft, 5/8 in = 96 lbf·ft; silicon bronze/aluminum/stainless bus bolts use their own sub-tables (lower values).
- Ground resistance: system design value; NETA commonly cites ≤ 5 Ω for large commercial/industrial; NEC 250.53(A)(2) 25 Ω applies only to the single-rod supplemental electrode rule.
- Trip-unit timing: within manufacturer published time-current band.
- DGA: evaluate per IEEE C57.104 (gas levels and rates of change), not a single sample.

### Step 6 — Prioritize deficiencies
| Priority | Definition | Action window |
|---|---|---|
| P1 Immediate | Imminent failure or personnel hazard | Before re-energizing / within 24–72 h |
| P2 Urgent | Out of tolerance, degrading trend | Next available outage, ≤ 90 days |
| P3 Planned | Minor, non-critical | Next scheduled maintenance |
| P4 Monitor | Watch item | Trend at next test |
Risk score = likelihood (1–5) × consequence (1–5); fund P1/P2 first.

### Step 7 — Outage planning
- Group work by outage zone from the SLD; sequence de-energization, LOTO points, temporary power/generators, and restoration.
- Pre-outage meeting: switching orders, roles, PPE, contingency (failed breaker spare, rental transformer).
- Post-outage: as-found/as-left settings, labels updated, SLD redlined.

### Step 8 — Records and KPIs
- CMMS work orders per asset; keep as-found/as-left data for trending.
- KPIs: % PM compliance, overdue PMs, P1/P2 open count and age, failures per 100 assets, deficiency recurrence.
- Test records (70B 8.6.2): who tested, equipment ID/nameplate, environmental conditions, date, test performed, pass/fail criteria and results; keep as-found and as-left.

### Step 9 — Test categories and breaker specifics (NFPA 70B-2023, 8.3)
| Category | Meaning | Example |
|---|---|---|
| Online standard | Equipment energized, routine | IR thermography, ultrasound, partial discharge survey |
| Online enhanced | Energized, extra diagnostics | Continuous PD/temperature monitoring trend review |
| Offline standard | De-energized or external source | IR/megger, contact resistance, primary injection |
| Offline enhanced | Diagnostic when a problem is suspected | NEMA AB 4 testing of an MCCB that trips under normal load |
- Electronic trip units: verify calibration of all functions with the manufacturer's test set; primary injection proves CTs/sensors and wiring.
- MCCBs: inverse-time test at 300% of rating must clear within the NETA Table 100.7 maximum for the ampere range and voltage class; instantaneous pickup within Table 100.8 tolerance; 70B treats trip testing of breakers ≤ 250 A as optional unless critical.
- Record trip-unit firmware and settings file; compare to the coordination study, not to the last test sheet.

### Step 10 — Predictive and condition-monitoring add-ons
| Technology | Detects | Typical trigger |
|---|---|---|
| Airborne ultrasound | Tracking, corona, arcing in enclosed MV gear | Annual with IR; before opening MV doors |
| Partial discharge (TEV/HFCT/UHF) | MV insulation degradation, cable terminations | Condition 2/3 MV gear, aged XLPE terminations |
| Wireless temperature sensors | Hot joints on bus/stabs/cable lugs | Gear with no IR window access, high incident energy |
| Oil quality + DGA | Transformer insulation and fault gases | Annual; increase per IEEE C57.104 status |
| Battery ohmic + float current | VRLA/VLA cell degradation | Quarterly per IEEE 1188/450 |
Active monitoring notifications feed directly into the 70B physical-condition rating — close or explain them, or the asset drops to Condition 3.

## Checks & common mistakes
- Treating NFPA 70B as "recommended" — 2023 edition is a standard with mandatory language.
- Comparing IR readings without temperature correction or at different test voltages.
- Only spot IR test on 1 min — no PI/DAR on rotating machines or transformers.
- Testing trip units by secondary injection only when primary injection is required to prove the sensors/CTs.
- Re-energizing with P1 findings because the outage window closed.
- Settings found ≠ coordination study and nobody updates the study or the arc-flash labels.
- No baseline: acceptance (NETA ATS) data missing, so trends are impossible.
- Lubricating breaker mechanisms with the wrong product (use manufacturer-specified grease only).
- Ignoring ground fault protection test required by NEC 230.95(C) at first installation.
- Applying a 12-month IR interval to Condition 3 assets — Table 9.2.2 requires 6 months.
- Using generic intervals when the manufacturer publishes shorter ones (manufacturer governs per 9.2.2).
- Comparing MV insulation readings to the 600 V row of Table 100.1 (wrong test voltage and minimum).
- Studies older than 5 years or not updated after modifications — labels and PPE selection are then invalid.
- Monitoring alarms left "acknowledged" but unresolved; under 9.3.1 they force Condition 3.

## Output template
```markdown
# Electrical Maintenance Program — [Facility] — Rev [__]
**EMP coordinator:** [__] | **SLD rev/date:** [__] | **Arc-flash study date:** [__]
## 1. Scope and inventory summary
| Class | Qty | Voltage | Avg age | Condition 1/2/3 |
## 2. Condition assessment
| Asset ID | Physical | Criticality | Environment | Governing condition |
## 3. Maintenance schedule
| Asset | Task (visual/IR/full) | Interval (mo) | Last done | Next due | Outage req? |
## 4. Test scope & acceptance criteria (NETA MTS ref)
## 5. Test results review
| Asset | Test | As-found | Criterion | Pass/Fail | Note |
## 6. Deficiency register
| ID | Asset | Finding | Priority P1-P4 | Owner | Due | Status |
## 7. Outage plan & switching sequence
## 8. KPIs and next EMP audit date
```

## Standards referenced
NFPA 70B-2023 (Ch. 4 EMP, Ch. 6 studies 6.3/6.4/6.7, 8.3 test categories, 8.6.2 records, 9.2.2 and Table 9.2.2 intervals, 9.3 condition assessment), ANSI/NETA MTS-2023 (Sections 7.x, Tables 100.1, 100.12, 100.14), ANSI/NETA ATS-2021 (acceptance baseline), NFPA 70E-2024 (Article 120, 130.5), NFPA 70 (NEC) 230.95(C), 250.53, IEEE 43, IEEE 400.2/400.3, IEEE C57.104, IEEE C57.152, OSHA 29 CFR 1910.269 / 1910.333.

## Worked example
480 V main switchboard, 3,000 A draw-out main breaker, 18 years old, last maintained 7 years ago (missed two 36-month cycles), dusty process area.
- Condition: physical = 3 (missed 2 successive cycles, 9.3.1.3); environment = 3 (dust) → governing Condition 3 → 12-month maintenance/testing and 6-month IR thermography until restored.
- Results: IR phase-to-ground at 1,000 VDC: A 2,400 MΩ, B 2,100 MΩ, C 45 MΩ (corrected to 20 °C). C fails the ~100 MΩ minimum → P1; clean and dry, retest: 1,650 MΩ → pass.
- Contact resistance: A 42 µΩ, B 45 µΩ, C 71 µΩ. Lowest 42 → limit 42 × 1.5 = 63 µΩ; C exceeds → P2, inspect/dress primary contacts before next energization if outage allows.
- Primary injection: LT pickup at 3,000 A setting, 3x test at 9,000 A cleared in 18 s; mfr band 12–24 s → pass. GF 1,200 A / 0.3 s cleared in 0.28 s → pass; matches study.
- Plan: fix P1/P2 now, re-rate to Condition 2 after two clean cycles → 36-month interval; IR scan returns to 12 months.

### Worked example 2 — 13.8 kV:480 V, 2,000 kVA liquid-filled transformer
- IR (H–LG at 5,000 VDC per the 15 kV row; Table 100.1 lists 2,500 VDC minimum): 1-min 9,800 MΩ, 10-min 21,600 MΩ at 30 °C oil.
- PI = 21,600 / 9,800 = 2.20 → acceptable (≥ 2.0). Minimum 5,000 MΩ (15 kV class) → pass even before temperature correction (correction to 20 °C raises the value).
- TTR on nominal tap: calculated 13,800 / (480/√3) = 49.80 (delta-wye, H to X-phase); measured A 49.74, B 49.83, C 49.79 → max deviation (49.80 − 49.74)/49.80 = 0.12% ≤ 0.5% → pass.
- Winding resistance X-side, corrected to 75 °C: 0.981 / 0.986 / 0.983 mΩ vs. factory 0.978 / 0.982 / 0.980 → max +0.41% ≤ 1% → pass.
- DGA: acetylene 3 ppm, rising from 0 a year ago → flag per IEEE C57.104; resample in 3 months, rate physical condition 2 (active predictive recommendation) → 36-month testing, 12-month visual and IR.
