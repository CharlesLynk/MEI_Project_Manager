---
name: energy-efficiency
description: Identifies, quantifies and verifies electrical energy-efficiency measures in commercial and industrial facilities — ASHRAE Standard 211 audits (Level 1/2/3), end-use breakdown, lighting retrofits and controls (ASHRAE 90.1), premium-efficiency motors and VFDs, transformers, power factor, HVAC and plug loads, savings calculations, utility rebates, and M&V per IPMVP and ASHRAE Guideline 14. Use when asked to "do an energy audit", "calculate savings from LED retrofit", "VFD savings", "motor replacement payback", "benchmark EUI", "M&V plan", "ISO 50001" or "reduce our electric bill with efficiency".
---
# Energy Efficiency (Electrical End Uses)

Task templates: [tasks/energy-efficiency.md](../tasks/energy-efficiency.md)

## When to use
- Walk-through or detailed audits of buildings and plants; building an ECM (energy conservation measure) list.
- Calculating kWh/kW savings, cost and payback for lighting, motors, VFDs, transformers, controls, HVAC electrical loads.
- Benchmarking (EUI, ENERGY STAR score) and setting targets; ISO 50001 energy management programs.
- Measurement & verification (M&V) plans and savings reports for performance contracts or utility programs.
- Code compliance for lighting power/controls in renovations (ASHRAE 90.1 / IECC).
For tariff structure use `utility-rate-analysis`; PF/harmonics `power-quality`; project economics `financial-feasibility`.

## Inputs to ask for (if missing)
1. 12–36 months of utility bills (kWh, kW, cost), interval data if available, other fuels.
2. Facility: type, floor area, operating hours/shifts, weather location, occupancy.
3. Equipment inventory: lighting (fixture type, watts, count, hours, controls), motors (hp, efficiency, load, hours, control method), HVAC, air compressors, transformers, process loads, plug loads.
4. Blended and marginal rates (energy $/kWh by TOU, demand $/kW), rebate program rules.
5. Constraints: budget, payback hurdle, downtime windows, code edition (ASHRAE 90.1-20__/IECC 20__).
6. M&V needs: who verifies savings, contract (ESPC, utility program), required option.
7. Local building performance standards (BPS) or benchmarking ordinances that set EUI/emissions targets and penalties.

## Method
### Step 1 — Benchmark
- Site EUI = annual site energy (kBtu) / ft²; 1 kWh = 3.412 kBtu. Compare with ENERGY STAR Portfolio Manager median/score (CBECS-based).
- Electricity intensity kWh/ft²-yr and load factor LF = kWh / (peak kW × hours in period).
- Regress monthly kWh vs CDD/HDD (and production) to separate baseload, weather and process.
- Night/weekend baseload from interval data: baseload > 40–50% of daytime peak in an office signals scheduling/controls opportunities.

### Step 2 — Audit level (ASHRAE Standard 211)
| Level | Scope | Output |
|---|---|---|
| Level 1 | Walk-through, bill analysis | Low/no-cost measures, potential capital list |
| Level 2 | Detailed survey, end-use breakdown | ECM savings and cost (±20–30%) |
| Level 3 | Investment-grade, metering/modeling | Detailed capital projects (±10–15%) |
- Accuracy ranges are planning conventions, not values set by the standard.

### Step 3 — Lighting
- kW saved = Σ (W_old − W_new) × qty / 1,000; kWh = kW × hours × (1 − control fraction factors).
- Controls savings (planning ranges): occupancy sensors 20–40% in intermittently occupied spaces, daylight harvesting 20–40% in perimeter zones, high-end trim 10–20%.
- Demand savings ≈ kW reduced × coincidence factor (CF 0.7–1.0 depending on schedule).
- Check lighting power density (W/ft²) and mandatory controls against ASHRAE 90.1 Section 9 (or IECC C405) for the adopted edition; maintain IES recommended illuminance (lux/fc).
- Metal halide 400 W lamp ≈ 455–460 W with ballast; T8 4-lamp fluorescent ≈ 110–115 W; LED high-bay 100–200 W.

| Typical fixture (input W) | Legacy | LED replacement |
|---|---|---|
| 400 W metal halide high-bay | ~458 | 130–200 |
| 6-lamp T5HO high-bay | ~351 | 150–200 |
| 2×4 troffer, 3-lamp T8 | ~85–90 | 30–40 |
| 2×4 troffer, 2-lamp T8 | ~56–60 | 25–32 |
| 250 W HPS wall pack/area | ~295 | 60–100 |

### Step 4 — Motors
- Input kW = hp × 0.746 × LF / η.
- Savings from efficiency upgrade: kWh = hp × 0.746 × LF × hours × (1/η_old − 1/η_new).
- Federal minimum for general-purpose motors is NEMA Premium (IE3) level per DOE 10 CFR 431 Subpart B; DOE's 2023 final rule raises 100–250 hp motors to IE4 (super-premium) levels and expands scope, with compliance from June 1, 2027. Rewinds can lose 0.5–2 points.
- Right-sizing: motors loaded < 40% have poor η and PF; estimate load by slip or measured kW.

| NEMA Premium full-load η (4-pole TEFC, 1,800 rpm) | % |
|---|---|
| 1 hp | 85.5 |
| 5 hp | 89.5 |
| 10 hp | 91.7 |
| 25 hp | 93.6 |
| 50 hp | 94.5 |
| 100 hp | 95.4 |
| 200 hp | 96.2 |

### Step 5 — Variable frequency drives (fans and pumps)
- Affinity: Q ∝ N, H ∝ N², P ∝ N³ (ideal). With static head/pressure setpoint use system curve: P ∝ N^2–2.5 practical.
- Savings = Σ over load profile bins (hours_i × (P_baseline,i − P_VFD,i)); include VFD losses 2–4%.
- Baseline method matters: throttled valve/damper, inlet vanes, or on/off cycling give different curves.
- Check harmonics impact (IEEE 519) and motor insulation (NEMA MG1 Part 31 inverter-duty).

| Speed / flow | Ideal P (N³) | With static pressure (N^2.5) |
|---|---|---|
| 100% | 100% | 100% |
| 90% | 73% | 77% |
| 80% | 51% | 57% |
| 70% | 34% | 41% |
| 60% | 22% | 28% |
| 50% | 13% | 18% |

### Step 6 — Transformers, PF and distribution
- Dry-type distribution transformers: DOE efficiency (10 CFR 431 Subpart K, 2016 levels; 2024 final rule sets new levels with compliance in 2029) — replace oversized, lightly loaded units; no-load loss runs 8,760 h.
- Transformer loss = P_NL + P_LL × (load/rated)². Annual kWh = P_NL × 8,760 + Σ P_LL × (L_i)² × h_i.
- Power factor correction reduces I²R losses ∝ (1/PF)² and PF penalties (see `utility-rate-analysis`).
- Conductor losses: I²R; upsizing feeders with high load factor can pay back.

### Step 7 — HVAC and other electrical loads (screening)
- Chiller kW/ton, rooftop unit EER/IEER, economizers, schedule/setpoint optimization, demand-controlled ventilation, ECM fan motors.
- Compressed air: leaks (often 20–30% of output), pressure reduction ~1% energy per 2 psi.
- Plug/process: schedules, smart strips, server consolidation; refrigeration door gaskets and anti-sweat controls.

### Step 8 — Interactive effects and bundling
- Lighting retrofit reduces cooling load (+ savings) but raises heating load (−) — typical factor depends on climate/HVAC type.
- Sequence ECMs: reduce load first (lighting, envelope, controls), then right-size equipment.
- Bundle quick-payback measures with longer ones to meet a portfolio hurdle.

### Step 9 — M&V (IPMVP / ASHRAE Guideline 14)
| IPMVP option | Basis | Use |
|---|---|---|
| A | Key parameter measured, others stipulated | Lighting (measure kW, stipulate hours) |
| B | All parameters measured at ECM | VFD with kWh logging |
| C | Whole-facility meter regression | Multiple ECMs, savings > ~10% of bill |
| D | Calibrated simulation | New construction, no baseline |
- ASHRAE Guideline 14 calibration: monthly CV(RMSE) ≤ 15% and NMBE ±5%; hourly CV(RMSE) ≤ 30% and NMBE ±10%.
- Adjust baseline for weather/production (routine) and non-routine changes.

### Step 10 — Typical ECM screening ranges (planning only; verify per site)
| ECM | Typical savings | Typical simple payback | Measure life (yr) |
|---|---|---|---|
| LED retrofit (from MH/fluorescent) | 40–70% lighting kWh | 1–4 yr | 10–20 |
| Lighting controls (occupancy/daylight) | 20–40% of controlled load | 2–5 yr | 8–15 |
| VFD on variable-flow fan/pump | 20–50% of motor kWh | 1–4 yr | 10–15 |
| Premium motor at failure (vs rewind) | 2–5% of motor kWh | 1–5 yr (incremental) | 15–20 |
| Compressed air leak program | 10–30% of compressor kWh | < 1 yr | 1–2 (repeat) |
| Scheduling/setpoints (BAS) | 5–15% of HVAC kWh | < 1 yr | 3–5 (persistence) |
| Transformer replacement (lightly loaded) | No-load loss reduction | 5–15 yr | 25–30 |

### Step 11 — Incentives (status Oct 2026)
- Utility prescriptive/custom rebates: usually require pre-approval before purchase.
- §179D deduction (commercial buildings): no deduction for property whose construction began after June 30, 2026 (P.L. 119-21); projects that began construction by that date can still claim it when placed in service — document the start date.
- §25C homeowner improvement credit ended for property placed in service after Dec 31, 2025.

## Checks & common mistakes
- Using blended $/kWh for kW-dominant savings (or vice versa) — split energy and demand.
- Ignoring operating hours reality (survey or data loggers beats estimates).
- Counting control savings on top of fixture savings without applying them to the new wattage.
- VFD savings on loads that already run near full speed, or constant-head systems using cube law.
- Claiming demand savings from a VFD whose monthly peak still occurs at 100% speed.
- Ignoring interactive HVAC effects and rebate eligibility rules (pre-approval required).
- Claiming savings without a defined baseline and M&V option.
- Retrofitting below code-required lighting controls when renovation triggers 90.1/IECC compliance.
- Counting a §179D deduction for a project that began construction after June 30, 2026.

## Output template
```markdown
# Energy Efficiency Assessment — <Facility>
**Area:** __ ft² | **Annual use:** __ kWh / __ kW peak | **EUI:** __ kBtu/ft² | **Rates:** __ $/kWh, __ $/kW-mo | **Audit level:** ASHRAE 211 Level __
## 1. Benchmark and end-use breakdown
## 2. ECM summary
| ECM | kWh/yr | kW | $/yr | Cost | Rebate | Net cost | Simple payback | Life |
## 3. Calculation details per ECM (assumptions, formulas)
## 4. Interactive effects and bundle results
## 5. M&V plan (IPMVP option, baseline, metering, adjustments)
## 6. Recommendations and implementation sequence
```

## Standards referenced
ASHRAE Standard 211 (commercial building energy audits), ASHRAE Standard 90.1 (Section 9 lighting, Section 10 motors), ASHRAE Standard 100, ASHRAE Guideline 14, IPMVP (EVO), IECC C405, DOE 10 CFR 431 (motors Subpart B, distribution transformers Subpart K), NEMA MG 1 (Table 12-12 premium efficiencies, Part 31), ISO 50001 / ISO 50002 / ISO 50015, ENERGY STAR Portfolio Manager, IES Lighting Handbook, IEEE 519-2022, IRC §179D and §25C as amended by P.L. 119-21.

## Worked example
Warehouse 100,000 ft², 200 × 400 W metal halide high-bays (458 W input), 4,000 h/yr, $0.11/kWh, $12/kW-month, CF 0.9.
- LED replacement 150 W: ΔkW = 200 × (458 − 150)/1,000 = 61.6 kW; kWh = 61.6 × 4,000 = 246,400.
- Occupancy sensors (20% on new load): 200 × 0.150 × 4,000 × 0.20 = 24,000 kWh → total 270,400 kWh/yr.
- Energy $ = 270,400 × 0.11 = $29,744; demand $ = 61.6 × 0.9 × 12 × 12 = $7,983 → $37,727/yr.
- Cost 200 × $350 = $70,000; rebate $15,000 → net $55,000 → simple payback 1.5 yr. New LPD = 30 kW/100,000 ft² = 0.30 W/ft² — compare with 90.1 allowance and verify illuminance (photometric layout).
- Add-on: 50 hp exhaust fan, LF 0.75, 6,000 h, η 91.0% → 94.5%: kWh = 50 × 0.746 × 0.75 × 6,000 × (1/0.910 − 1/0.945) = 167,850 × 0.0407 ≈ 6,830 kWh/yr ($751).
- M&V: IPMVP Option A — measure fixture kW pre/post on a sample; log hours for 2–4 weeks.

## Worked example 2 — VFD on a supply fan
40 hp AHU fan, LF 0.90, η 0.93 → full-speed input 40 × 0.746 × 0.90/0.93 = 28.9 kW; 5,000 h/yr; profile 20% of hours at 100% flow, 40% at 80%, 40% at 60%; baseline discharge damper (power fraction 1.00/0.92/0.83, assumed from fan curve); VFD with static-pressure reset, P ∝ N^2.5, 3% drive loss.
- Baseline = 28.9 × 5,000 × (0.2 × 1.00 + 0.4 × 0.92 + 0.4 × 0.83) ≈ 129,900 kWh/yr.
- VFD = 28.9 × 5,000 × (0.2 × 1.00 + 0.4 × 0.572 + 0.4 × 0.279)/0.97 ≈ 80,500 kWh/yr.
- Savings ≈ 49,500 kWh/yr (38%) ≈ $5,400/yr at $0.11/kWh; demand savings ≈ 0 if the monthly peak occurs at full flow (drive losses add ~0.9 kW then).
- M&V: Option B — log VFD kW and speed for 2–4 weeks; regress against OAT/occupancy to annualize.
