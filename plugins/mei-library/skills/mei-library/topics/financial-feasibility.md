---
name: financial-feasibility
description: Builds financial feasibility analyses for energy projects (solar PV, wind, BESS, EV charging, efficiency, generators/microgrids) — cash-flow models, LCOE/LCOS, NPV, IRR, payback, savings-to-investment ratio, federal tax credits (ITC §48E / PTC §45Y as amended by the 2025 OBBBA, storage, FEOC, prevailing wage, adders, transferability), depreciation, PPA vs. lease vs. ownership, sensitivity and P50/P90 cases. Use when asked to "is this solar project worth it", "calculate LCOE", "NPV and IRR of a battery", "payback with the ITC", "compare PPA vs purchase", "build a pro forma" or "sensitivity analysis on energy savings".
---
# Financial Feasibility of Energy Projects

Task templates: [tasks/financial-feasibility.md](../tasks/financial-feasibility.md)

## When to use
- Go/no-go and sizing decisions for PV, wind, BESS, EV charging, efficiency retrofits, CHP/generators, microgrids.
- Comparing ownership structures: cash purchase, loan, lease, PPA, ESPC/shared savings.
- Computing LCOE/LCOS for technology comparison or PPA price setting.
- Preparing a client-ready pro forma with incentives, depreciation and sensitivity.
Technical inputs come from `solar-pv`, `solar-farms`, `wind-energy`, `battery-storage-bess`, `ev-charging`, `energy-efficiency`; bill values from `utility-rate-analysis`.

## Inputs to ask for (if missing)
1. Technical: capacity, year-1 production/savings (kWh, kW), degradation, availability, useful life, replacement events (inverters, battery augmentation).
2. Capex: equipment, BOS, EPC, interconnection/upgrades, soft costs, contingency (AACE class).
3. Opex: O&M $/kW-yr, insurance, land lease, property tax, asset management, monitoring, escalation.
4. Revenue/savings: avoided retail energy and demand $, export credits, PPA price and escalator, RECs/SRECs, capacity/ancillary revenue, merchant curve.
5. Tax and incentives: taxpayer status (taxable, tax-exempt/direct pay, transferability), begin-construction and placed-in-service dates, prevailing wage & apprenticeship (PWA), domestic content, energy community, FEOC sourcing (material-assistance cost ratio), state incentives, utility rebates.
6. Financing: equity/debt split, interest rate, tenor, DSCR target, discount rate (nominal WACC or real), inflation, tax rate (federal 21% corporate + state).

## Method
### Step 1 — Cash flow structure
- Year 0: −capex + upfront rebates. Years 1..N: revenue/savings − opex − debt service (levered) − taxes + tax credits + depreciation tax shield; replacements in their year; terminal salvage − decommissioning.
- Production_t = E1 × (1 − d)^(t−1) × availability; value_t = production_t × price_1 × (1 + e)^(t−1).
- State real vs nominal consistently: (1 + i_nom) = (1 + i_real)(1 + f).
- For a taxable owner, avoided utility cost raises taxable income (the bill was deductible) — model savings after tax.

### Step 2 — Federal incentives (law as of Oct 2026: IRC as amended by P.L. 119-21, signed July 4, 2025)
| Item | Status / rule |
|---|---|
| §48E ITC / §45Y PTC base | 6% ITC ×5 with PWA → 30%; PTC 2026: 0.6 ¢/kWh base, 3.1 ¢/kWh with PWA (inflation factor 2.0570, published Sept 2026; 2025 was 0.6/3.0 ¢); projects < 1 MWac exempt from PWA |
| Wind & solar | Credit only if construction began by July 4, 2026, or placed in service by Dec 31, 2027; the BOC window has closed, so new starts must reach COD by end-2027 |
| Begin construction | Notice 2025-42 (physical work test only; 5% safe harbor kept for solar ≤ 1.5 MWac) was vacated by D.D.C. on June 6, 2026 (Oregon Environmental Council v. IRS); appeal/remand pending — rely on documented physical work and continuity (4-year continuity safe harbor) |
| Energy storage and other non-wind/solar (§48E/§45Y) | 100% for construction beginning through 2033, 75% in 2034, 50% in 2035, 0% after |
| FEOC | Specified-foreign-entity owner ban for tax years beginning after July 4, 2025; material-assistance rule for construction beginning after 2025 — non-PFE cost ratio ≥ 40% (generation) / ≥ 55% (storage) for 2026 starts, rising to 60% / 75% for 2030+ (Notice 2026-15) |
| Adders | Energy community +10 pts, domestic content +10 pts (ITC with PWA); low-income allocation for ≤ 5 MW where available |
| Leased residential property | No §48E/§45Y for leased solar water heating or small wind that would have qualified under §25D (from 2026); third-party-owned residential PV remains eligible subject to the solar deadlines |
| Monetization | Transferability (§6418) kept, but not to specified foreign entities; sale typically ~$0.90–0.95 per $1 (market-dependent); elective (direct) pay §6417 for tax-exempt entities |
| Residential §25D / §25C | Ended: §25D for expenditures after Dec 31, 2025; §25C for property placed in service after Dec 31, 2025 |
| EV charging §30C | Ended for property placed in service after June 30, 2026 |
| §179D / §45L | §179D: no deduction if construction began after June 30, 2026; §45L: homes acquired after June 30, 2026 not eligible |
| Depreciable basis | Reduced by 50% of ITC claimed (§50(c)(3)) |
| Depreciation | 5-yr MACRS kept for §48E/§45Y property; §48 energy property beginning construction after 2024 lost 5-yr classification; 100% bonus depreciation permanently restored for property acquired after Jan 19, 2025 — confirm with tax advisor |

| 5-yr MACRS (half-year convention) | Yr 1 | Yr 2 | Yr 3 | Yr 4 | Yr 5 | Yr 6 |
|---|---|---|---|---|---|---|
| % of depreciable basis | 20.00 | 32.00 | 19.20 | 11.52 | 11.52 | 5.76 |

### Step 3 — Metrics
- NPV = Σ CF_t/(1 + i)^t. IRR: NPV = 0. Simple payback = net capex / year-1 net cash flow; discounted payback from cumulative PV.
- LCOE = [Σ (Capex_t + O&M_t + Fuel_t − Incentives_t)/(1+i)^t] / [Σ E_t/(1+i)^t].
- Simplified (NREL): LCOE = (Capex × CRF × PFF + Fixed O&M)/(8,760 × CF) + Variable O&M; CRF = i(1+i)^n/[(1+i)^n − 1].
- LCOS (storage) = PV(capex + O&M + charging cost + augmentation) / PV(MWh discharged).
- SIR = PV(savings)/PV(investment) (FEMP/NIST); DSCR = CFADS/debt service (lenders target ~1.2–1.4 on P50, ~1.0 on P99).

### Step 4 — Structures compared
| Structure | Customer pays | Customer gets tax credits? | Notes |
|---|---|---|---|
| Cash | Capex | Yes (if taxable) | Highest NPV if tax appetite |
| Loan | Debt service | Yes | Interest deductibility |
| Lease | Fixed monthly | No (lessor) | Off-balance-sheet considerations |
| PPA | $/kWh delivered | No (developer) | No capex; escalator 0–3% |
| ESPC/shared savings | % of savings | Varies | M&V required |
- After the 2025 law, third-party ownership (lease/PPA) is the only federal credit path for residential solar; check the developer's BOC/COD and FEOC position before relying on a quoted PPA price.

### Step 5 — Value of energy (behind the meter)
- Separate energy $/kWh (TOU-weighted to production profile), demand $/kW (with realistic reduction), export credits (NEM vs net billing), fixed charges (not avoided).
- Escalation: utility rates historically ~2–3%/yr nominal in many areas; run low/high cases.

### Step 6 — Sensitivity and risk
- Tornado: ±10–20% on capex, production (P50 vs P90), energy price, escalation, discount rate, O&M, ITC eligibility (0 vs 30%+).
- Break-even: capex or $/kWh at NPV = 0. Scenario: policy risk (credit lost if COD misses Dec 31, 2027 for wind/solar, FEOC ratio not met, BOC evidence challenged), curtailment, merchant tail.

### Step 7 — Quick reference: capital recovery factor (CRF)
| n (yr) | 6% | 8% | 10% |
|---|---|---|---|
| 15 | 0.1030 | 0.1168 | 0.1315 |
| 20 | 0.0872 | 0.1019 | 0.1175 |
| 25 | 0.0782 | 0.0937 | 0.1102 |
| 30 | 0.0726 | 0.0888 | 0.1061 |
- Example: $1,600/kWdc × 0.0937 (8%, 25 yr) = $150/kWdc-yr; + $18 O&M = $168/kWdc-yr ÷ 1,400 kWh/kWdc ≈ $0.12/kWh (pre-incentive, flat production).
- Typical planning lives: PV modules 25–35 yr, string inverters 10–15 yr, central inverters 15–20 yr (with overhauls), LFP BESS 10–20 yr (with augmentation), wind turbines 25–30 yr, EVSE 8–12 yr, LED fixtures 10–20 yr.

| Indicative installed cost (US; quotes govern) | Value | Basis |
|---|---|---|
| Residential PV | ~$3.0–4.0/Wdc | LBNL 2024 median ≈ $4.0; NREL Q1-2024 modeled ≈ $3.15 |
| Commercial PV | ~$1.7–2.4/Wdc | NREL Q1-2024 ≈ $1.72; LBNL large non-res ≈ $2.4 |
| Utility PV | ~$1.0–1.4/Wdc | NREL Q1-2024 ≈ $1.12 |
| Utility BESS 4-h | ~$200–350/kWh | BNEF 2025 global turnkey ≈ $110/kWh plus US tariffs/EPC |
| C&I BESS | ~$400–700/kWh | 2025 market range |
| DCFC 150 kW | ~$90k–170k/port | 2025 market range, excl. utility upgrades |

### Step 8 — Federal credit eligibility screen (run before any pro forma)
1. Technology: wind/solar (deadline-limited) vs storage/other §48E/§45Y (phase-down from 2034) vs terminated credits (§25C, §25D, §30C; §179D/§45L by date).
2. Wind/solar: construction began by July 4, 2026 (evidence: physical work or, if the vacatur stands, 5% cost incurred) → credit with 4-year continuity; otherwise COD must be ≤ Dec 31, 2027.
3. Owner: taxable (use or transfer) vs tax-exempt (elective pay §6417); not a specified foreign entity.
4. Construction start after 2025: material-assistance cost ratio meets the threshold for the start year (40% generation / 55% storage in 2026).
5. Rate: ≥ 1 MWac needs PWA for the 5× multiplier; add energy-community / domestic-content adders only with documentation.
6. Basis: ITC eligible basis (excludes most interconnection network upgrades except for ≤ 5 MW facilities' allowed costs) and 50% basis reduction.
7. Record each answer and its evidence in the assumptions table; set ITC = 0 in a downside case whenever any step is uncertain.

| Discount factor 1/(1+i)^t | t = 1 | t = 5 | t = 10 | t = 20 | t = 25 |
|---|---|---|---|---|---|
| 7% | 0.935 | 0.713 | 0.508 | 0.258 | 0.184 |

### Step 9 — Report for decision makers
- Lead with recommendation and the metric approvers use (NPV, IRR vs hurdle, payback). Show cash flow chart and assumptions table with sources.
- List every credit assumption with its legal trigger (BOC date, COD deadline, PWA, FEOC ratio, adders) and the evidence that supports it.

## Checks & common mistakes
- Assuming the 30% ITC without checking PWA, BOC/COD dates (OBBBA), FEOC sourcing and taxpayer capacity.
- Forgetting basis reduction, or claiming depreciation for a PPA customer.
- Using blended $/kWh for solar savings where demand charges and fixed charges are not avoided.
- Mixing nominal cash flows and real discount rates; no inverter/battery replacement reserve.
- Ignoring degradation, availability, curtailment and export value drop under net billing.
- Ranking mutually exclusive options by IRR or simple payback instead of NPV.
- Presenting LCOE as "profit" — compare it with the value of energy at that node/meter.
- Still budgeting §25D, §25C, §30C or post-June-2026 §179D benefits.
- Treating transferability proceeds as 100 cents on the dollar.

## Output template
```markdown
# Financial Feasibility — <Project>
**Basis:** nominal/real, discount __%, inflation __%, escalation __%, life __ yr, tax __%, structure __ | **Credit:** §48E/§45Y __% (PWA __, adders __, BOC date __, COD __, FEOC ratio __)
## 1. Assumptions (technical, cost, revenue, tax) with sources
## 2. Cash flow table
| Yr | Production | Revenue/Savings | O&M | Tax credit | Depreciation shield | Debt svc | Net CF | Cum. | PV |
## 3. Results
| Metric | Value |
| NPV @ __% | |
| IRR (unlevered / levered) | |
| Simple / discounted payback | |
| LCOE / LCOS | |
| SIR / min DSCR | |
## 4. Structure comparison (cash / loan / lease / PPA)
## 5. Sensitivity (tornado) and break-even
## 6. Policy/incentive risks and deadlines
## 7. Recommendation
```

## Standards referenced
Internal Revenue Code §§45Y, 48E, 48, 6417, 6418, 50(c), 168 (MACRS and bonus), 25C, 25D, 30C, 45L, 179D as amended by Public Law 119-21 (One Big Beautiful Bill Act, 2025); IRS Notice 2025-42 (beginning of construction; vacated June 2026, litigation pending); IRS Notice 2026-15 (FEOC material assistance); IRS FS-2025-05 (FAQs on terminated credits); 45Y inflation adjustment notices (2025, 2026); IRS Publication 946; NREL Annual Technology Baseline, PV cost benchmarks and SAM/REopt financial models; LBNL Tracking the Sun; NIST Handbook 135 / FEMP LCC; ASTM E917; AACE 18R-97 (estimate classes).

## Worked example
1 MWdc / 0.8 MWac behind-the-meter PV (< 1 MWac → PWA-exempt), assumed credit-eligible (construction began by July 4, 2026, or COD by Dec 31, 2027; FEOC ratio met if construction began in 2026). Capex $1.60/Wdc = $1,600,000; yield 1,400 MWh/yr, degradation 0.5%/yr; avoided energy $0.100/kWh escalating 2.5%; O&M $18/kWdc-yr escalating 2.5%; 25 yr; discount 7% nominal; pre-tax, unlevered, ITC 30% received in year 1, depreciation excluded for simplicity.
- Year-1 net savings = 1,400 × 1,000 × 0.10 − 18,000 = $122,000; ITC = $480,000.
- Cash flows: Y0 −1,600,000; Y1 +602,000; Y25 +192,000 (savings $224,500 − O&M $32,600).
- NPV @ 7% ≈ +$537,000; IRR ≈ 11.2%; simple payback ≈ 9 yr ((1.6M − 0.48M)/122k ≈ 9.2); discounted payback ≈ 14 yr.
- LCOE (no ITC) ≈ $0.119/kWh; with ITC ≈ $0.091/kWh → below the $0.10 avoided cost, consistent with positive NPV.
- If the ITC is lost (missed deadline): NPV ≈ 537,000 − 480,000/1.07 ≈ +$88,000 (IRR ≈ 7.6%) → marginal; adding depreciation tax benefit (taxable owner) would improve both cases.

## Worked example 2 — same project, taxable owner after tax
Federal 21% (state ignored), savings net of O&M taxed at 21%, ITC $480,000 in year 1, depreciable basis = 1,600,000 − 0.5 × 480,000 = $1,360,000; same 7% rate for comparison.
- 5-yr MACRS (20/32/19.2/11.52/11.52/5.76%): shield = 1,360,000 × 21% = $285,600 spread over 6 years → NPV ≈ +$420,000, IRR ≈ 10.8%.
- 100% bonus (property acquired after Jan 19, 2025): full $285,600 shield in year 1 → NPV ≈ +$449,000, IRR ≈ 11.3% (needs tax capacity in year 1).
- Selling the ITC at $0.92 (§6418) instead of using it: proceeds $441,600 → NPV ≈ +$384,000 (MACRS case), IRR ≈ 10.4%.
- After-tax NPV is below the pre-tax case because avoided utility cost was itself deductible; compare structures on the same after-tax basis.
