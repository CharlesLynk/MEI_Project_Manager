---
name: utility-rate-analysis
description: Analyzes electric utility bills and tariffs for commercial, industrial and residential customers — bill reconstruction, energy/demand/TOU components, ratchets, power factor penalties, riders, load factor, rate schedule comparison, interval-data (Green Button) analysis, net metering/net billing (e.g., California NBT) export value, and cost impact of PV, BESS, EV and load shifting. Use when asked to "analyze my electric bill", "which rate schedule is cheapest", "why is my demand charge so high", "calculate PF penalty", "model TOU savings", "value solar exports under net billing" or "audit utility bills for errors".
---
# Utility Rate Analysis

Task templates: [tasks/utility-rate-analysis.md](../tasks/utility-rate-analysis.md)

## When to use
- Rebuilding a bill line by line to verify charges and find billing errors.
- Comparing eligible rate schedules (general service, TOU, real-time pricing, EV rates, standby/departing load).
- Explaining demand charges, ratchets, coincident peak (CP) charges, PF adjustments to a client.
- Quantifying the bill impact of PV, storage, EV charging, efficiency, demand response or load shifting with interval data.
- Budget forecasting and rate-case impact analysis.
For storage dispatch use `battery-storage-bess`; efficiency measures `energy-efficiency`; PF correction design `power-quality`; investment metrics `financial-feasibility`.

## Inputs to ask for (if missing)
1. 12+ months of bills (PDF) — all pages including rider/adjustment lines.
2. Interval data (15-min or hourly kW/kWh; Green Button CSV) for at least 12 months.
3. Current rate schedule and tariff sheets (utility website / state PUC filing), service voltage (secondary/primary/transmission), meter ownership.
4. Load characteristics: operating hours, seasonal production, large motors, PF/kvar data, planned additions.
5. Deregulated market? Supplier contract (fixed/index, capacity tags PLC/NSPL, transmission ICAP), vs. utility delivery charges.
6. Planned DER: PV size/profile, BESS, EV; applicable NEM/NBT/VDER rules.
7. Tax status: sales-tax exemptions (manufacturing, nonprofit), franchise/municipal taxes on the bill.

## Method
### Step 1 — Understand the tariff structure
| Component | Basis | Notes |
|---|---|---|
| Customer/basic charge | $/month | Fixed |
| Energy | $/kWh, flat/tiered/TOU/seasonal | Generation + delivery may be split |
| Demand (non-coincident) | $/kW of max 15/30-min demand in month | Often the largest C&I line |
| On-peak / TOU demand | $/kW in defined windows | Shift loads out of window |
| Coincident peak / capacity | $/kW at system peak hours (PJM 5CP, ERCOT 4CP) | Annual impact from few hours |
| Ratchet | % of highest demand in prior 11 months | One spike costs a year |
| Power factor adjustment | kVA billing or kW × (target PF/actual PF) | Typical target 0.85–0.95 |
| Riders/surcharges | $/kWh or % | Fuel, transmission, public purpose, taxes |
| Voltage discounts | Primary/transmission service | Customer owns transformation |
| Standby / backup | $/kW reserved capacity | Applies to on-site generation (CHP, sometimes large PV/BESS) |

### Step 2 — Reconstruct the bill
- Bill = customer + Σ energy_i × kWh_i + billed kW × demand rate + riders + taxes.
- Billed demand = max(actual kW adjusted for PF, ratchet %, contract minimum).
- Reconcile within ±1%; flag mismatches (wrong multiplier, rate code, estimated reads, tax exemption missing).
- Prorate correctly when a rate change or seasonal boundary falls inside a billing period (most utilities prorate by days).

### Step 3 — Key indicators
- Load factor LF = kWh / (kW_peak × hours in period). LF < 40% → demand-driven bill; > 70% → energy-driven.
- Blended rate = total $/kWh; marginal energy rate = $ per extra kWh at that time; marginal demand rate = $/kW.
- Demand share = demand $ / total $.
- PF = kW / kVA = kWh / √(kWh² + kvarh²).

### Step 4 — Interval data analysis
- Load duration curve; top 1%, 5% hours and peak kW per month; heat map (hour × day).
- Identify peak drivers (start-up coincidence, HVAC pull-down, EV charging, process batches).
- Peak-shaving depth vs. energy (kWh above threshold) table for BESS/DR sizing.
- Count how many intervals per month are within 5% of the peak — "needle" peaks (few intervals) are cheap to shave; "plateau" peaks are not.

### Step 5 — Rate comparison
- Rerun 12 months of interval data through each eligible schedule (same kWh/kW), include riders.
- Check eligibility (demand thresholds, 12-month stay rules, required metering), and switching restrictions.
- Tools: NREL URDB (OpenEI) for tariff data, SAM/REopt for DER-on-bill modeling — always verify against the current tariff sheet.

### Step 6 — Power factor penalty and correction
- PF-adjusted demand (common form): kW_billed = kW_actual × (PF_target / PF_actual) when PF_actual < PF_target; or kVA demand billing.
- Required kvar = P × (tan φ1 − tan φ2); tan φ = √(1 − PF²)/PF.
- Hand off resonance/harmonic check to `power-quality` before installing capacitors.

| kvar per kW to correct (tan φ1 − tan φ2) | to 0.90 | to 0.95 | to 1.00 |
|---|---|---|---|
| from 0.70 | 0.536 | 0.692 | 1.020 |
| from 0.75 | 0.398 | 0.553 | 0.882 |
| from 0.80 | 0.266 | 0.421 | 0.750 |
| from 0.85 | 0.135 | 0.291 | 0.620 |

### Step 7 — DER on the bill
- PV: energy offsets at retail (NEM 1:1) or export credit at avoided-cost / ACC values (net billing such as California NBT, for interconnection applications after April 14, 2023), monthly vs. annual true-up, non-bypassable charges. PV reduces kWh more than kW (cloud day sets demand).
- BESS: demand savings depend on worst interval in each month — use 95th-percentile performance, not perfect foresight.
- EV: add charging profiles; consider EV rate or separate meter.
- Standby/departing-load charges: large on-site generation may move the account to a standby rate — include reservation charges before claiming PV/CHP savings.
- Non-bypassable charges (public purpose, nuclear decommissioning, wildfire funds) remain on every kWh imported, even under NEM.
- Load shifting: savings = kWh shifted × (on-peak − off-peak) − efficiency losses.
- Self-consumption ratio = PV kWh used on site / PV kWh produced; under net billing the bill value ≈ self-consumed kWh × retail + exported kWh × export rate.

### Step 8 — Deregulated markets
- Separate supply (energy, capacity, transmission tags, ancillaries) from utility delivery charges.
- Capacity tag (PLC) set by usage in system peak hours → curtail during forecast peaks to lower next year's cost.
- ERCOT 4CP: transmission cost allocated on the customer's demand in the four monthly system peaks (June–September) — one missed interval sets the next year's charge.

### Step 9 — Common bill errors
- Wrong meter multiplier (CT/PT ratio), estimated reads, wrong rate class, missing sales-tax exemption (manufacturing), duplicate charges, demand from test runs (generator testing reflected), unexplained ratchets.
- Refund lookback is set by the tariff/PUC rules (often 1–3 years) — file disputes promptly with the reconstruction attached.

### Step 10 — Quick formulas and data handling
| Quantity | Formula |
|---|---|
| Demand from interval kWh | kW = kWh_interval × (60 / interval minutes) |
| Monthly load factor | kWh / (kW_peak × days × 24) |
| Billed kVA (kVA-demand rate) | kW / PF at peak interval |
| Value of 1 kW shaved (annual) | demand rate × 12 (+ ratchet effect if peak sets ratchet) |
| Effective $/kWh of demand | demand $ / kWh in month |
- Clean interval data: check DST shifts, missing intervals (flag > 1%), meter multiplier changes, and timezone before aligning with TOU windows.
- Keep a tariff version log (schedule, sheet number, effective date) in every analysis.
- 15-min vs 30-min demand interval: a short spike shows less in a 30-min interval — confirm the tariff's demand interval and whether it is block or rolling.

### Step 11 — Demand response and peak-management programs
| Program type | Payment basis | Notes |
|---|---|---|
| Capacity DR (utility/ISO) | $/kW-yr or $/kW-month for committed curtailment | Penalties for non-performance; baseline method matters |
| Energy/economic DR | $/kWh curtailed vs baseline | Paid only when dispatched |
| Critical peak pricing (CPP) | High $/kWh on called event days | Bill credit on non-event hours |
| Interruptible / curtailable rate | Discounted demand rate | Mandatory curtailment, often with firm service level |
| Capacity-tag management (PJM 5CP, ERCOT 4CP) | Lower next-year capacity/transmission cost | Needs peak forecasting and 1–5 events/season |
- Value of a 1 kW reduction in a tag ≈ tag rate ($/kW-yr) — compare with the cost of curtailing on 5–15 alert days.
- Using a backup generator for DR may breach EPA 40 CFR 63 Subpart ZZZZ emergency-engine limits — check permits first.

## Checks & common mistakes
- Dividing total bill by kWh and calling it the "savings rate" for every measure.
- Ignoring ratchets and contract demand minimums when estimating demand savings.
- Using one sample bill instead of 12 months (seasonal rates, summer demand).
- Modeling on outdated tariff (rates change in rate cases; riders update quarterly).
- Assuming PV cuts demand charges proportionally.
- Missing that TOU windows changed (e.g., peak shifted to 4–9 pm in solar-heavy states).
- Confusing kVA demand billing with kW + PF adjustment.
- Recommending a rate switch without checking the 12-month stay rule or required meter change cost.
- Treating rolling-interval demand data as block intervals (or the reverse).
- Valuing PV exports at retail under a net-billing tariff (export credit is often a fraction of retail).

## Output template
```markdown
# Utility Bill & Rate Analysis — <Customer/Account>
**Utility:** __ | **Rate:** __ | **Service voltage:** __ | **Period:** __ | **Annual cost:** $__ | **kWh:** __ | **Peak kW:** __ | **LF:** __%
## 1. Bill reconstruction (one month) and reconciliation
| Line | Quantity | Rate | Calculated | Billed | Δ |
## 2. 12-month summary (kWh, kW, PF, $ by component, blended $/kWh)
## 3. Interval data insights (peaks, load duration, drivers)
## 4. Rate schedule comparison
| Schedule | Annual $ | Δ vs current | Eligibility notes |
## 5. Opportunities (PF correction, peak management, rate switch, DER) with $ and confidence
## 6. Billing errors found / refund requests
## 7. Assumptions & tariff references (sheet numbers, effective dates)
```

## Standards referenced
Utility tariff sheets on file with the state PUC (governing document), FERC-approved RTO tariffs for capacity/transmission (PJM, NYISO, ISO-NE, ERCOT 4CP methodology), ANSI C12 (electricity metering), Green Button (NAESB REQ.21 ESPI), NREL Utility Rate Database (OpenEI URDB), IEEE 1459 (power definitions), state NEM/net billing rules (e.g., CPUC NBT decision D.22-12-056).

## Worked example
Plant on demand rate: customer $250/mo; energy $0.14/kWh on-peak (90,000 kWh), $0.08 off-peak (210,000 kWh); demand $15/kW; PF adjustment to 0.90; ratchet 80% of 11-month max (1,000 kW). Month: 800 kW, PF 0.82.
- Energy = 90,000 × 0.14 + 210,000 × 0.08 = $12,600 + $16,800 = $29,400.
- PF-adjusted demand = 800 × 0.90/0.82 = 878 kW; ratchet = 0.8 × 1,000 = 800 kW → billed 878 kW × $15 = $13,170.
- Total = 250 + 29,400 + 13,170 = $42,820 → blended $0.143/kWh; LF = 300,000/(800 × 730) = 51%.
- PF correction to 0.95: kvar = 800 × (0.698 − 0.329) = 295 → 300 kvar (detuned if harmonics present). PF penalty removed: 78 kW × $15 = $1,170/mo ≈ $14,000/yr; capacitor bank ~$20–30k → payback ~1.5–2 yr.
- Ratchet note: the 1,000 kW spike sets an 800 kW floor for 11 months — demand control on that event is worth more than PF alone.

## Worked example 2 — flat vs TOU schedule
Same plant, one month: 300,000 kWh (90,000 on-peak), max demand 800 kW, max on-peak demand 700 kW (customer charge equal on both schedules).
- Schedule A (flat): 300,000 × $0.11 + 800 × $16 = $33,000 + $12,800 = $45,800.
- Schedule B (TOU): 90,000 × $0.16 + 210,000 × $0.07 + 700 kW × $14 on-peak demand + 800 kW × $4 facility demand = $14,400 + $14,700 + $9,800 + $3,200 = $42,100.
- B saves $3,700 this month; shifting 100 kW of batch load out of the peak window saves another 100 × $14 = $1,400/mo on B (worth only $0 on A unless the overall max drops).
- Repeat for all 12 months with interval data (summer windows/rates differ), then check the stay rule and meter requirements before switching.
