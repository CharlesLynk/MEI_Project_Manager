---
name: power-quality
description: Diagnoses and mitigates power quality problems in commercial, industrial and DER-connected systems — harmonics and IEEE 519-2022 compliance at the PCC (TDD, THDv), capacitor resonance, voltage sags/swells/interruptions (IEEE 1159, ITIC/CBEMA), ANSI C84.1 voltage ranges, unbalance (NEMA MG1 derating), flicker (IEEE 1453), transients and surge protection, grounding-related noise, and power factor correction. Use when asked to "check IEEE 519 compliance", "why are VFDs tripping", "size a harmonic filter", "capacitor bank resonance", "analyze a power quality meter report", "voltage sag ride-through" or "derate a motor for voltage unbalance".
---
# Power Quality

Task templates: [tasks/power-quality.md](../tasks/power-quality.md)

## When to use
- Harmonic studies for VFDs, UPS, rectifiers, LED drivers, EV chargers, PV/BESS inverters.
- IEEE 519 compliance checks at the point of common coupling (PCC) for utility or customer specs.
- Troubleshooting nuisance tripping, overheating neutrals/transformers, capacitor failures, flicker, sensitive equipment resets.
- Planning PQ monitoring campaigns and interpreting PQ analyzer reports.
- Specifying mitigation: line reactors, multi-pulse/active front ends, passive/active filters, detuned capacitors, SPDs, sag ride-through.
For PF penalty economics use `utility-rate-analysis`; generators/UPS behavior with nonlinear loads `generators-ups`.

## Inputs to ask for (if missing)
1. One-line diagram: utility source (fault MVA or X/R), transformers (kVA, %Z), cables, capacitor banks, major loads.
2. PCC location (agreed with utility), service voltage, maximum demand load current I_L (12-month average of monthly peak demand).
3. Nonlinear loads: type (6-pulse VFD, AFE, UPS, rectifier), kW, harmonic spectrum (manufacturer or measured), existing reactors/filters.
4. PQ measurements: analyzer type/class (IEC 61000-4-30 Class A preferred), duration (≥ 1 week), CT/PT ratios, event logs, waveform captures.
5. Symptoms and timing: trips, failures, flicker complaints, alarms correlated with process events.
6. Equipment sensitivity: ride-through specs, SEMI F47 compliance, controls power supplies.
7. On-site generation: PV/BESS/generator kW vs. annual average demand (decides IEEE 519 vs IEEE 1547/2800 limits for that equipment).

## Method
### Step 1 — Classify the phenomenon (IEEE 1159)
| Category | Magnitude | Duration |
|---|---|---|
| Sag (dip) | 0.1–0.9 pu | 0.5 cycle – 1 min |
| Swell | 1.1–1.8 pu | 0.5 cycle – 1 min |
| Interruption (momentary 0.5 cyc–3 s / temporary 3 s–1 min) | < 0.1 pu | 0.5 cycle – 1 min |
| Sustained interruption | 0 pu | > 1 min |
| Undervoltage / overvoltage | 0.8–0.9 / 1.1–1.2 pu | > 1 min |
| Transients (impulsive/oscillatory) | kV, kHz–MHz | µs–ms |
| Waveform distortion | harmonics, interharmonics, notching | steady state |
| Voltage fluctuation (flicker) | 0.1–7% | intermittent |
| Imbalance (voltage) | 0.5–2% typical | steady state |

### Step 2 — Steady-state voltage (ANSI C84.1)
- Range A (normal design): service voltage ±5% of nominal (e.g., 114–126 V on 120 V base; 456–504 V at 480 V).
- Range B (infrequent, corrective action required): +5.8% / −8.3% at service (110–127 V on 120 V base).
- Utilization voltage minimums are lower (voltage drop allowance): Range A 108 V, Range B 104 V on 120 V base.

| Nominal | Range A service | Range A utilization | Range B service | Range B utilization |
|---|---|---|---|---|
| 120 V | 114–126 | 108–125 | 110–127 | 104–127 |
| 208 V | 197–218 | 187–216 | 191–220 | 180–220 |
| 240 V | 228–252 | 216–250 | 220–254 | 208–254 |
| 480 V | 456–504 | 432–500 | 440–508 | 416–508 |
- Motors are rated at utilization voltage (115/200/230/460 V), not system nominal.

### Step 3 — Harmonics fundamentals
- THD_V = √(Σ V_h²)/V_1; TDD = √(Σ I_h²)/I_L (I_L = maximum demand load current, not the instantaneous fundamental).
- 6-pulse drive characteristic harmonics h = 6k ± 1 (5, 7, 11, 13...); typical current THD 30–45% (with DC choke/3% reactor), 80%+ without reactance.
- Triplen harmonics (3, 9, 15) add in the neutral of 4-wire systems — neutral current up to ~1.7× phase with single-phase electronic loads.
- Transformer derating for harmonics: K-factor (UL 1561) or IEEE C57.110 method.
- Interharmonics (cycloconverters, arc furnaces, some PV/VFD control loops) cause flicker and relay misoperation — not covered by THD.

### Step 4 — IEEE 519-2022 limits at the PCC
Voltage distortion (bus voltage at PCC):
| Bus voltage | Individual h (%) | THD_V (%) |
|---|---|---|
| V ≤ 1.0 kV | 5.0 | 8.0 |
| 1 kV < V ≤ 69 kV | 3.0 | 5.0 |
| 69 kV < V ≤ 161 kV | 1.5 | 2.5 |
| V > 161 kV | 1.0 | 1.5 |

Current distortion (120 V–69 kV), % of I_L, odd harmonics (2022 splits the first group into 2 ≤ h < 6 and 6 ≤ h < 11 with the same odd limit):
| I_SC/I_L | h < 11 | 11 ≤ h < 17 | 17 ≤ h < 23 | 23 ≤ h < 35 | 35 ≤ h ≤ 50 | TDD |
|---|---|---|---|---|---|---|
| < 20 | 4.0 | 2.0 | 1.5 | 0.6 | 0.3 | 5.0 |
| 20–50 | 7.0 | 3.5 | 2.5 | 1.0 | 0.5 | 8.0 |
| 50–100 | 10.0 | 4.5 | 4.0 | 1.5 | 0.7 | 12.0 |
| 100–1000 | 12.0 | 5.5 | 5.0 | 2.0 | 1.0 | 15.0 |
| > 1000 | 15.0 | 7.0 | 6.0 | 2.5 | 1.4 | 20.0 |
- Even harmonics (2022): h = 2, 4, 6 limited to 50% of the odd limit of their group; even harmonics above the 6th share the odd limits (2014 capped all even at 25%).
- Assessment (current): weekly 95th percentile of 10-min values ≤ 1.0× limit; weekly 99th percentile of 10-min values ≤ 1.5×; daily 99th percentile of very-short (3-s) values ≤ 2.0×. Voltage: weekly 95th percentile 10-min ≤ 1.0×, daily 99th percentile 3-s ≤ 1.5×. Measure ≥ 1 week covering full production cycles.
- Generation (DER): IEEE 519 applies when on-site generation is below ~10% of annual average demand; larger DER is held to IEEE 1547 (distribution) or IEEE 2800 (transmission) current-distortion limits.

### Step 5 — Short-circuit ratio and resonance
- I_SC at PCC (transformer-limited): I_SC ≈ I_FL / Z_pu (infinite source; include utility impedance for accuracy).
- Parallel resonance with capacitor bank: h_r ≈ √(kVA_SC / kvar_cap) ≈ √(kVA_xfmr / (kvar × Z_pu)).
- If h_r is near 5, 7, 11, 13 → detune (series reactor tuned ~4.2–4.7th) or use active filter.
- Detuning: tuned order h_t = 1/√(p), where p = reactor % of capacitor reactance (5.67% → 4.2; 7% → 3.78; 14% → 2.67 for triplen-rich systems). The reactor raises capacitor voltage by 1/(1 − p) — specify capacitor voltage rating accordingly.

### Step 6 — Mitigation options
| Option | Typical result | Notes |
|---|---|---|
| 3–5% line reactor / DC choke | I_THD 6-pulse ~35–45% | Cheapest, per-drive |
| Passive harmonic filter (broadband) | I_THD 5–8% | Leading PF at light load |
| 12/18-pulse drive | I_THD ~10% / ~5% | Phase-shift transformer |
| Active front end (AFE) drive | I_THD < 5% | Regenerative capability |
| Active harmonic filter (shunt) | TDD < 5% at PCC | Size by harmonic current (A) |
| Detuned capacitor bank | PF correction w/o resonance | 5.67% or 7% reactor typical |
| K-rated / harmonic-mitigating transformer | Thermal relief | Not a TDD fix |
- Active filter sizing: I_AHF ≈ √(Σ I_h,measured²) − √(Σ I_h,target²) on the bus it serves, plus 20–25% margin; for a 6-pulse bus ≈ 0.3–0.4 × drive fundamental current.

### Step 7 — Sags, ride-through, transients
- Compare events to ITIC (CBEMA) curve (120 V IT equipment: 0% tolerated up to 20 ms, 70% to 0.5 s, 80% to 10 s, 90% steady state) and SEMI F47 (semiconductor tools: 50% for 200 ms, 70% for 0.5 s, 80% for 1 s).
- Mitigation: control-power ride-through (CVTs, DC UPS for contactor coils), drive ride-through/kinetic buffering, dynamic voltage restorers, UPS.
- Surge protection: SPDs per UL 1449 at service (Type 1/2) and panels (cascade), NEC Article 242; low-impedance grounding/bonding (IEEE 1100 practices).
- Most sags are from remote faults on the transmission/distribution system (0.1–0.5 s, 60–80% retained); design ride-through for those first.

### Step 8 — Unbalance and flicker
- Voltage unbalance (NEMA) = max deviation from average / average × 100%. NEMA MG1 recommends motors not be operated above 5% unbalance; derate above 1% (≈ 0.95 at 2%, ≈ 0.88 at 3%, ≈ 0.82 at 4%, ≈ 0.75 at 5%, per MG1 derating curve).
- Current unbalance ≈ 6–10× voltage unbalance for induction motors.
- IEC/IEEE alternative: negative-sequence ratio V2/V1 — analyzers usually report this; values are close to NEMA for small unbalance.
- Flicker per IEEE 1453 (Pst, Plt); arc furnaces, welders, large motor starts, wind/PV variability.

### Step 9 — Monitoring campaign setup
- Instrument: IEC 61000-4-30 Class A for compliance/disputes; Class S acceptable for troubleshooting surveys.
- Location: PCC (utility metering point) for IEEE 519; also at the suspect load/bus to establish direction and source.
- Duration: ≥ 7 days covering weekends, shift changes and batch processes; ≥ 30 days for flicker (Plt) or seasonal loads.
- Settings: 10-min aggregation, 3-s very-short values, sag/swell thresholds 90%/110%, waveform capture on events, harmonics to the 50th.
- Record the I_L used for TDD and its basis (12-month average of monthly peak demand) in the report.

## Checks & common mistakes
- Computing TDD against the measured fundamental instead of I_L (max demand) — inflates or deflates compliance.
- Assessing IEEE 519 at an internal bus instead of the agreed PCC.
- Adding capacitors without a resonance check; replacing failed caps with the same size.
- Short measurement windows that miss production cycles; Class S meters for compliance disputes.
- Treating K-rated transformers as harmonic cancellation.
- Blaming the utility for sags originating inside the plant (large motor starts) — check direction with PQ analyzer.
- Applying the 2014 even-harmonic rule (25%) to a 2022-edition spec, or vice versa — confirm the edition in the contract.
- Detuned bank built with capacitors rated at system voltage (overvoltage from the series reactor).

## Output template
```markdown
# Power Quality Study — <Facility / PCC>
**PCC:** __ | **V_nom:** __ | **I_SC:** __ kA | **I_L:** __ A | **I_SC/I_L:** __ | **Meter / window:** __ | **IEEE 519 edition:** __
## 1. Findings summary (pass/fail)
## 2. Voltage (C84.1 Range A/B), unbalance, flicker
## 3. Harmonics vs IEEE 519-2022
| h | Measured (% of I_L) | Limit | Status |
| TDD | | | |
| THD_V | | | |
## 4. Events (sags/swells/transients) vs ITIC / SEMI F47
## 5. Resonance check (h_r) and capacitor banks
## 6. Mitigation options with cost and expected result
## 7. Monitoring/verification plan
```

## Standards referenced
IEEE 519-2022, IEEE 1159-2019, IEEE 1453, IEEE 1100 (Emerald Book practices), IEEE 1250, IEEE 1459, IEEE C57.110, ANSI C84.1, NEMA MG 1 (Parts 14 and 31), UL 1561 (K-factor), UL 1449 (SPD), NEC Articles 242 and 250, IEC 61000-4-30 (measurement methods), IEC 61000-4-7, ITIC (CBEMA) curve, SEMI F47, IEEE 1547-2018, IEEE 2800-2022.

## Worked example
480 V service, 1,500 kVA transformer 5.75% Z; I_L (max demand) = 1,200 A; 6-pulse VFDs total ~600 kW. Measured at PCC: I_5 = 162 A, I_7 = 90 A, I_11 = 40 A, I_13 = 30 A.
- I_FL = 1,500/(√3 × 0.48) = 1,804 A; I_SC ≈ 1,804/0.0575 = 31,400 A → I_SC/I_L = 26 → row 20–50 (TDD limit 8%, h < 11 limit 7%).
- I_5 = 162/1,200 = 13.5% > 7% ✗; I_7 = 7.5% > 7% ✗; I_11 = 3.3% < 3.5% ✓; I_13 = 2.5% ✓.
- TDD = √(162² + 90² + 40² + 30²)/1,200 = 191.9/1,200 = 16.0% > 8% ✗.
- Planned 300 kvar PF bank: kVA_SC = 1,500/0.0575 = 26,090 kVA → h_r = √(26,090/300) = 9.3 → between 7th and 11th; risky with drift → use detuned bank (7% reactor, ~3.8th) or active filter.
- Mitigation: active harmonic filter sized for ≈ 200 A harmonic current (TDD target < 5%) or 5% reactors on all drives + verify; re-measure 1 week per IEEE 519-2022.
- Voltage unbalance 470/480/490 V: 10/480 = 2.1% → motor derate ≈ 0.95; investigate single-phase load distribution.

## Worked example 2 — sag event review
PQ log shows a sag to 60% retained voltage for 150 ms on all three phases (upstream fault cleared by utility breaker); a process line with SEMI F47 tools and 120 V AC control relays tripped.
- ITIC: 60% for 150 ms is below the 70% band (0.02–0.5 s) → outside the no-damage region; IT/control power may drop.
- SEMI F47: requirement is 50% for 200 ms → a compliant tool must ride through 60%/150 ms; the trip points to non-tool auxiliaries.
- Typical culprit: AC contactor/relay coils drop out near 60–70% within a cycle or two → feed control circuits from a CVT or small DC/UPS supply, or use DC-coil contactors with ride-through modules.
- Detuned bank check (from example 1): 7% reactor raises capacitor voltage to 480/(1 − 0.07) = 516 V → specify 525 V or higher capacitors.
