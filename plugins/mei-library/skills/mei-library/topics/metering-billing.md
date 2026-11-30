---
name: metering-billing
description: Specifies, verifies and analyzes revenue and sub-metering and electric bills — meter forms and Blondel's theorem, ANSI C12.1/C12.20 accuracy classes, instrument transformer selection (IEEE C57.13 accuracy and burden), meter testing (full load/light load/PF), multipliers, interval data, demand/ratchet/power-factor/TOU tariff analysis, bill audits and tenant sub-meter allocation. Use when asked to "check my electric bill", "explain demand charges", "rate/tariff comparison", "size CTs for a meter", "which meter form", "meter test results", "sub-metering plan", "billing multiplier" or "load factor".
---
# Metering & Billing

Task templates: [tasks/metering-billing.md](../tasks/metering-billing.md)

## When to use
- Selecting a meter form, CTs/VTs and wiring for revenue or check metering.
- Verifying meter accuracy or investigating a suspected billing error (wrong multiplier, crossed CTs, failed phase).
- Analyzing utility bills and interval data: demand, ratchet, power factor penalties, time-of-use, rate optimization.
- Designing tenant/department sub-metering and cost allocation.
- Estimating savings from demand reduction, PF correction or load shifting.

## Inputs to ask for (if missing)
1. Service: voltage, configuration (1φ 3W, 3φ 3W delta, 3φ 4W wye), service size (A), self-contained vs. transformer-rated.
2. Meter nameplate: form, class, test amperes (TA), voltage, kh, register multiplier; CT/VT ratios and accuracy class.
3. 12–24 months of bills and the full tariff sheet (rate schedule, riders, fuel/transmission adjustments).
4. Interval data (15-min or 5-min kW/kvar) — AMI download or green button export.
5. Purpose: audit, rate change, sub-meter design, PF correction, peak shaving, EV charging impact.
6. Jurisdiction rules: state PUC meter testing and billing adjustment rules (accuracy limits, back-billing period).

## Method
### Step 1 — Meter form and Blondel's theorem
- Blondel: an N-wire system needs N−1 measuring elements for exact energy measurement.
| Service | Self-contained | Transformer-rated | Blondel? |
|---|---|---|---|
| 1φ 2W 120 V | 1S | 3S | Yes |
| 1φ 3W 120/240 V (residential) | 2S | 4S | No (1 voltage, 2 currents) |
| 1φ 3W 120/240 V, Blondel metering | 12S (also 25S) | 5S / 45S | Yes |
| Network 120/208 V (2 phases + N) | 12S (also 25S) | 5S / 45S | Yes |
| 3φ 3W delta (240/480 V) | 13S (12S common per utility) | 5S / 45S | Yes |
| 3φ 4W wye 208Y/120, 480Y/277 | 16S | 9S | Yes (3 elements) |
| 3φ 4W wye, 2½-element | 14S | 6S, 36S (also 29S) | No |
| 3φ 4W wye, 2-element 3-CT (5S/45S wired) | — | 45S | No |
| 3φ 4W delta 240/120 V | 16S | 9S | Yes |
| 3φ 4W delta, 2½-element | 15S | 8S | No |
Confirm form numbers against the meter manufacturer and the utility's metering manual before ordering (some forms are wired for more than one service).
- 2½-element meters assume balanced voltages — accept only per utility standard.
- Self-contained typically up to 200 A (Class 200) or 320 A (Class 320); above that, CTs.

### Step 2 — Accuracy classes (ANSI C12.1 / C12.20)
- ANSI C12.20 accuracy classes 0.1, 0.2, 0.5 (±% of true energy within the specified current range); C12.1 covers general code, test plans and in-service performance.
- Revenue-grade sub-meters: specify C12.20 class 0.5 (or 0.2 for large accounts) including CTs.

### Step 3 — Instrument transformers (IEEE C57.13 / C57.13.6)
- CT accuracy class 0.3 (metering) at specified burden B-0.1/B-0.2/B-0.5/B-0.9/B-1.8; high-accuracy 0.15/0.15S per C57.13.6 for extended low-current range.
- Rating factor (RF): continuous current = RF × rated primary (e.g., 200:5 RF 4.0 → 800 A continuous at 30 °C ambient).
- Pick ratio so normal load is within the accurate range (typically 10%–RF × rated); oversized CTs lose accuracy at light load.
- Total secondary burden = meter + leads (2 × length × Ω/ft) + test switch; must be ≤ CT burden rating.
- Burden example: 80 ft one-way run of #10 Cu (≈ 1.02 Ω/1,000 ft at 20 °C, ≈ 1.24 Ω/1,000 ft at 75 °C) → 2 × 80 × 0.00124 = 0.198 Ω + meter 0.02 Ω + test switch/connections 0.03 Ω ≈ 0.25 Ω → a B-0.2 CT is exceeded; use B-0.5 (or larger wire / shorter run).
| IEEE C57.13 metering burden | Impedance (Ω) | VA at 5 A |
|---|---|---|
| B-0.1 | 0.1 | 2.5 |
| B-0.2 | 0.2 | 5.0 |
| B-0.5 | 0.5 | 12.5 |
| B-0.9 | 0.9 | 22.5 |
| B-1.8 | 1.8 | 45 |
| E-0.04 / E-0.2 (electronic, C57.13.6) | 0.04 / 0.2 | 1 / 5 |
- Multiplier = CT ratio × VT ratio (e.g., 800:5 × 1 = 160). Register reading × multiplier = kWh.

### Step 4 — Meter testing
- Test points: Full Load (FL) at TA, unity PF; Light Load (LL) at 10% TA, unity PF; Power Factor (PF) at TA, 0.5 lagging.
- % registration = (meter reading / standard reading) × 100; error = registration − 100.
- Weighted average often used by commissions: (LL + 4 × FL)/5 (check state rule). Many states allow ±2% in-service tolerance; verify.
- In-service test plans per ANSI C12.1: periodic, variable-interval or statistical sampling.
- Example: FL 99.82%, LL 99.41%, PF 99.70% → weighted (99.41 + 4 × 99.82)/5 = 99.74% → error −0.26%; within ±2% in-service limit (if that is the state rule) and within class 0.5 at FL — pass.
| Test point | Current | Voltage | PF | Purpose |
|---|---|---|---|---|
| FL | 100% TA | Rated | 1.0 | Main calibration |
| LL | 10% TA | Rated | 1.0 | Low-current accuracy (creep, CT range) |
| PF | 100% TA | Rated | 0.5 lag | Phase-angle error |
- Site checks for transformer-rated: phasor diagram (voltage/current angles per phase), CT ratio/polarity, open/shorted secondaries, test switch shorting, VT fuses.

### Step 5 — Bill anatomy and tariff analysis
| Component | Driver | Formula/notes |
|---|---|---|
| Customer charge | Fixed | $/month |
| Energy | kWh | $/kWh, by TOU period / block |
| Demand | Max 15- or 30-min kW (block or rolling) | $/kW; on-peak vs. facilities demand |
| Ratchet | % of max demand in prior 11 months | Billing kW = max(actual, ratchet% × prior peak) |
| Power factor | kW/kVA | Penalty if PF < threshold (e.g., 0.90): billed kW × (0.90/PF), or kvar/kVA charge |
| Riders | Fuel, transmission, taxes | Per kWh or % |
- Load factor LF = kWh / (peak kW × hours in period). Low LF → demand-heavy bill; demand control pays.
- Average cost $/kWh = total bill / kWh; compare marginal cost per period for decisions.

### Step 6 — Bill audit checklist
Multiplier vs. CT/VT on site; meter read dates and estimated reads; rate schedule eligibility; ratchet applied correctly; PF calculation; tax exemptions (manufacturing); duplicate charges; loss compensation for primary metering; meter swapped mid-cycle.

### Step 7 — Sub-metering and allocation
- Meter each tenant/department feeder; interval data to BMS/EPMS (Modbus/BACnet).
- Allocate: energy at blended or TOU rate, demand by coincident share (kW at building peak) rather than non-coincident peaks, common areas pro rata by ft².
- Check local law on resale/submetering for residential tenants.

### Step 8 — Savings estimates
- Demand reduction: ΔkW × demand rate × 12 (+ ratchet effects).
- PF correction: kvar = P × (tanθ1 − tanθ2); savings from avoided penalty; check harmonic resonance before adding capacitors.
- Load shifting: kWh shifted × (on-peak − off-peak price) − storage losses.

### Step 8a — Demand calculation detail
| Tariff feature | How to compute |
|---|---|
| Block interval (15-min) | kW = kWh in the 15-min block × 4 |
| Rolling/sliding demand | Highest average over any 15 (or 30) min window, updated every 5 (or 1) min — usually higher than block |
| On-peak demand | Max only within tariff on-peak hours/days; holidays may be off-peak |
| kVA billing | kVA = √(kW² + kvar²) per interval; PF penalty is built in |
| Coincident peak (CP) | Customer kW during the utility/ISO system peak hour — shaving that hour saves transmission charges |

### Step 9 — Interval data analysis
- Build a load-duration curve and a 24 h × 7 day heat map (weekday vs. weekend, on-peak windows).
- Identify base load (night/weekend minimum), peak drivers (coincident equipment starts, chillers, compressors, EV charging), and peak duration — short peaks (< 30–60 min) are cheap to shave.
- Peak-shaving energy needed = Σ (kW above target × interval hours) for the worst day; size storage or load control accordingly.
- Validate: sum of intervals ≈ billed kWh (within ~1%); max interval kW ≈ billed demand.

## Checks & common mistakes
- Wrong multiplier after CT change — under/over billing for years.
- Using 2½-element or 5S in unbalanced wye systems without utility approval.
- CTs with excessive burden (long secondary runs, small wire).
- Comparing kW demand from a 1-min sub-meter to the utility's 15-min demand.
- Forgetting ratchet — a single peak sets demand billing for 11 months.
- PF penalty calculation confused between kW-adjust and kvar-charge tariffs.
- Allocating demand by non-coincident tenant peaks (sum > building peak).
- Applying generic accuracy limits instead of the state commission's rule.
- Ordering a 2S/4S (non-Blondel) where unbalanced 120/240 loads or net-metering export need Blondel accuracy.
- CT rating factor ignored: a 400:5 RF 1.5 CT on a 600 A continuous load runs at its limit at 30 °C and beyond it in a hot cabinet.
- Phasor check skipped after a CT replacement — a reversed CT on one phase makes a balanced 3-element meter register only 1/3 of true energy.
- Rolling vs. block demand confusion when comparing EPMS peaks to the bill.

## Output template
```markdown
# Metering & Billing Analysis — [Account/Facility] — [Period]
**Service:** [V, config] | **Meter:** [form, class, TA] | **CT/VT:** [ratios, class] | **Multiplier:** [__] | **Rate:** [schedule]
## 1. Metering configuration check (Blondel, CT sizing, burden)
## 2. Meter test results
| Test | % Registration | Limit | Pass/Fail |
## 3. Bill breakdown (12 months)
| Month | kWh | kW (on/billed) | PF | LF | Energy $ | Demand $ | PF $ | Total $ | $/kWh |
## 4. Findings (errors, ratchet, penalties)
## 5. Opportunities (demand, PF, rate change, load shift) with $/yr and payback
## 6. Recommendations & next steps
```

## Standards referenced
ANSI C12.1 (Code for Electricity Metering), ANSI C12.20-2015 (0.1, 0.2, 0.5 accuracy classes), ANSI C12.10 (physical aspects), ANSI C12.18/C12.19 (optical port, data tables), IEEE C57.13 and C57.13.6 (instrument transformers), ANSI C84.1, NFPA 70 (NEC) 230.82 (equipment on supply side — meters), state PUC metering rules, ASHRAE Guideline 14 (measurement of energy savings).

## Worked example
Plant, 480Y/277 V, 9S meter, CTs 800:5 → multiplier 160. Tariff: $0.072/kWh, $16.50/kW billed demand, 80% ratchet, PF adjust to 0.90.
- Month: register 3,125 kWh × 160 = 500,000 kWh; peak 1,350 kW at PF 0.82; prior 11-month max 1,600 kW.
- Ratchet: 0.80 × 1,600 = 1,280 kW < 1,350 → demand basis 1,350 kW.
- PF adjust: 1,350 × 0.90/0.82 = 1,482 kW billed → PF penalty 132 kW × $16.50 = $2,178/month.
- Bill: energy $36,000 + demand 1,482 × 16.50 = $24,453 → $60,453 (before riders). LF = 500,000/(1,350 × 730) = 0.51.
- PF correction to 0.95: kvar = 1,350 × (tan 34.9° − tan 18.2°) = 1,350 × (0.698 − 0.329) = 498 → 500 kvar automatic bank, ~$30,000 installed → eliminates ~$26,000/yr penalty (if PF stays low all year) → payback ≈ 1.2 yr; check harmonics (VFDs) and specify detuned reactors if needed.

### Worked example 2 — wrong multiplier and one reversed CT
Commercial account, 9S, CTs replaced 14 months ago from 400:5 to 800:5, but billing multiplier left at 80. Site test also finds phase B CT polarity reversed.
- Correct multiplier = 800/5 = 160; billed at 80 → registered energy billed at 50% of what the register implies.
- Reversed B CT on a balanced load: meter registers A + C − B = 1/3 of true energy. True kWh = 3 × register × 160.
- Combined: billed = register × 80 = (true/3/160) × 80 = true/6 → customer billed ~16.7% of actual energy.
- Example month: true 180,000 kWh → billed 30,000 kWh; under-billing 150,000 kWh/month.
- Back-billing period and method are set by the state PUC rule (often 6–36 months for utility error); correct the polarity and multiplier, document the phasor diagram before/after, and test at FL/LL/PF after the fix.
