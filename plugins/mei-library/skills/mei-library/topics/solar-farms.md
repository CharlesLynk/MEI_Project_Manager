---
name: solar-farms
description: Plans and reviews utility-scale (front-of-the-meter) solar PV plants — DC/AC block design, 1,500 V string sizing, single-axis tracker layout and GCR, inverter/skid selection, MV collection system, main power transformer, reactive capability (IEEE 2800), energy yield/P50-P90, and interconnection (FERC Order 2023 cluster studies, NERC registration). Use when asked to "lay out a solar farm", "size a 100 MW PV plant", "design the collector system", "pick ILR / DC:AC ratio", "estimate P50/P90", "check IEEE 2800 compliance" or "prepare an interconnection request".
---
# Solar Farms (Utility-Scale PV)

Task templates: [tasks/solar-farms.md](../tasks/solar-farms.md)

## When to use
- Feasibility and conceptual design of 5 MW to 500+ MWac ground-mount plants (fixed tilt or single-axis tracker).
- Block design: strings per combiner/inverter, inverter skid sizing, DC:AC ratio and clipping trade-off.
- MV collection (typ. 34.5 kV), main power transformer (MPT), substation and gen-tie basics.
- Interconnection application data: capability curves, short-circuit and dynamic model requirements, POI rating.
- Energy yield and P50/P90 for financing; independent engineer (IE) style review of a developer's design.
For behind-the-meter rooftops use `solar-pv`; for hybrid storage use `battery-storage-bess`; for project economics use `financial-feasibility`.

## Inputs to ask for (if missing)
1. Site: coordinates, parcel boundary, buildable acres, slope (N-S and E-W), flood zone, wetlands/setbacks, geotech (pile refusal, corrosivity).
2. Target POI capacity (MWac) and voltage, distance to POI, interconnection queue position/utility/RTO (PJM, MISO, ERCOT, CAISO, SPP...).
3. Meteorological data: TMY/satellite source (NSRDB, SolarAnywhere, Solargis), albedo, design T_min/T_max, snow, soiling.
4. Equipment: module (bifacial factor, Voc, temp coefficients, 1,500 V rating), tracker (1P/2P, row length, max slope, stow strategy), inverter (central vs. string, MVA vs. temperature/altitude).
5. Offtake: PPA (as-generated, shaped, hub-settled), merchant exposure, curtailment expectations.
6. Constraints: ILR or clipping limits, reactive power requirements, harmonic limits at POI, budget per Wdc.
7. Tax-credit status: begin-construction date/evidence and target placed-in-service date (federal wind/solar credit deadlines — see Step 11).

## Method
### Step 1 — Capacity definitions
- MWac at POI (interconnection limit) ≠ sum of inverter MVA ≠ MWdc. Track all three.
- Inverter MVA ≥ (P_POI + losses to POI) / PF_required; losses (MV collection + MPT + gen-tie) typ. 1.5–3%.
- ILR (MWdc/MWac) typ. 1.25–1.40 for trackers; higher ILR raises clipping but lowers LCOE until marginal kWh value falls.

### Step 2 — String sizing (1,500 V)
- Voc_max = Voc × [1 + βVoc (T_min − 25)] per module → modules/string = floor(1,500 / Voc_max).
- Check Vmp at hot cell temperature above inverter MPPT minimum at full power (derating window).
- NEC 691 (≥ 5 MWac, utility-controlled, not on buildings) allows engineered design under PE supervision with documented deviations from 690.
- Bifacial: string current and Isc checks must include rear-side gain (2026 NEC 690.8(A)(1)(a)(2) manufacturer method, or engineered calc).

### Step 3 — Array layout
| Parameter | Typical (single-axis) | Notes |
|---|---|---|
| GCR (ground coverage ratio) | 0.30–0.40 | Lower GCR → less backtracking loss, more land |
| Rotation range | ±52° to ±60° | Backtracking on |
| Land use | ~5–7 acres/MWac | Fixed tilt ~4–5 acres/MWac (NREL land-use studies) |
| Bifacial gain | 3–10% | Depends on albedo, height, GCR, torque-tube shading |
| Row pitch | = collector width / GCR | |
- Respect tracker slope limits (often 8–15% N-S); grading cost drives layout on rolling terrain.
- Stow: wind stow (often 30–45 mph trigger per tracker vendor), hail stow (steep angle), snow stow; model stow losses in yield.

| Albedo (typical) | Value |
|---|---|
| Grass / vegetation | 0.18–0.25 |
| Bare soil / dry dirt | 0.15–0.30 |
| Desert sand | 0.30–0.40 |
| White gravel / engineered | 0.4–0.6 |
| Fresh snow | 0.6–0.9 |

### Step 4 — DC system
- Strings per combiner (or direct to string inverters); fuse at 1.56 × Isc ≤ module max series fuse.
- DC home-run feeders (aluminum common), loss target ≤ 1.5% DC at STC.
- Grounding per 690/691 and IEEE 80 for the substation grid; lightning per NFPA 780 / IEC 62305 risk assessment.
- Harness/trunk-bus systems reduce combiner count; confirm listing and fuse-in-harness ratings.

### Step 5 — Inverters / power conversion stations
- Central skids 3–5+ MVA (inverter + MV transformer + RMU) or string inverters 250–350 kW with AC combiner to pad-mount transformers.
- Derate MVA for ambient and altitude per datasheet curve (e.g., rated to 35–40 °C, decreasing above).
- Required features: UL 1741 / IEEE 1547.1 (distribution) or IEEE 2800-2022 (transmission IBR) capability: voltage/frequency ride-through, reactive capability, power-frequency response, plant-level controller (PPC).
- Night-time reactive (Q at night) and auxiliary power: decide whether inverters supply kvar at night and size aux transformers (tracker motors, HVAC, SCADA).

### Step 6 — MV collection system
- Feeder current I = S / (√3 × V_LL): at 34.5 kV, 1 MVA ≈ 16.7 A.
- Feeders sized for 20–35 MVA each; cable ampacity per NEC 311 / IEEE 835 tables or Neher-McGrath with soil thermal resistivity (RHO) from field tests (typ. 90–120 °C·cm/W; dry soil higher).
- Losses: target collection losses ≤ 1–1.5% at rated output. Daisy-chained feeder with evenly distributed blocks: 3φ loss ≈ I_end² × R × L (equivalent to full current over one-third of the length per phase × 3).
- Grounding: effectively grounded via MPT grounding bank or wye-grounded LV winding; check TOV for single-line-to-ground faults.
- Cable: 100% vs 133% insulation level per grounding; concentric neutral sized for ground-fault duty; jacket and splice count drive reliability.

### Step 7 — Substation and MPT
- MPT rating (ONAN/ONAF/ONAF) ≥ inverter MVA; impedance typ. 8–10% on ONAN base; OLTC common for POI voltage regulation.
- Protection: 87T, 87B, 50/51, 21/67 on gen-tie per utility requirements; revenue metering at POI; telemetry to RTO/BA.
- Harmonics at POI per IEEE 519-2022 (or IEEE 2800 for transmission IBR) and utility specs; resonance study with collector cable capacitance and capacitor banks.

### Step 8 — Reactive power and grid code
- IEEE 2800-2022 (transmission-connected IBR): reactive capability equivalent to ±0.95 PF at rated active power at the reference point of applicability; voltage and frequency ride-through; fast frequency response options.
- FERC Order 827: non-synchronous generators provide reactive power (0.95 leading/lagging at high-side of generator substation) for new interconnections.
- NERC PRC-024 (frequency/voltage protection settings), PRC-029-1 (IBR ride-through), MOD-026/027 (model validation) — confirm current effective versions with the Regional Entity.
- NERC registration: Category 2 GO/GOP covers non-BES IBRs ≥ 20 MVA aggregate connected at ≥ 60 kV (registration criteria revised 2024; compliance phased in from 2025–2026).
- Capacitor banks/STATCOM if inverters alone cannot meet POI requirement at night or at low output.

### Step 9 — Energy yield and uncertainty
- PVsyst / SAM / PlantPredict hourly simulation; typical loss tree:
| Loss | Typical |
|---|---|
| Soiling | 1–3% (higher arid, no rain) |
| Shading/backtracking | 1–3% |
| Mismatch + DC wiring | 1.5–2.5% |
| Module temperature | 4–9% |
| Inverter efficiency | 1.5–2% |
| Clipping | 0.5–4% (ILR-dependent) |
| MV + MPT + gen-tie | 1.5–2.5% |
| Availability | 0.5–1% |
- P90 = P50 × (1 − 1.282 × σ_total) for one-year or 10-year σ; σ combines resource (inter-annual), model, measurement uncertainties (RSS).
- 10-year σ: divide the inter-annual component by √10 before RSS with the other (non-averaging) components.
- Degradation 0.4–0.5%/yr for financing cases (per warranty / IE).

| Exceedance | z (normal) | Use |
|---|---|---|
| P50 | 0 | Equity / base case |
| P75 | 0.674 | Some sponsor cases |
| P90 | 1.282 | Debt sizing (1-yr or 10-yr) |
| P95 | 1.645 | Conservative debt |
| P99 | 2.326 | Lender downside (DSCR ~1.0) |

### Step 10 — Interconnection and permitting
- FERC Order 2023: cluster study process, readiness deposits, site control requirements, withdrawal penalties (implemented in each RTO's tariff; ERCOT uses its own process).
- Studies: feasibility/cluster (power flow), system impact (short-circuit, stability with PSS/E/PSCAD models), facilities study; LGIA for > 20 MW.
- Permits: county CUP/zoning, SWPPP (NPDES), environmental (NEPA if federal nexus, endangered species), FAA glare if near airports.

### Step 11 — Federal tax-credit timing (as amended by P.L. 119-21, July 4, 2025)
- §45Y/§48E for solar: only if construction began by July 4, 2026, or the plant is placed in service by Dec 31, 2027. New-start projects today must reach COD by end-2027 to qualify.
- Begin-construction evidence: Notice 2025-42 (physical work test; 5% safe harbor only for ≤ 1.5 MWac solar) was vacated by the D.C. District Court on June 6, 2026 (Oregon Environmental Council v. IRS); appeal/remand outcome uncertain — document physical work regardless.
- FEOC: projects beginning construction after 2025 must meet the material-assistance cost ratio (≥ 40% non-PFE for 2026 starts, per Notice 2026-15); hand off to `financial-feasibility`.

### Step 12 — Indicative cost (US, Q1-2024 basis; EPC bids govern)
- NREL modeled utility-scale PV ≈ $1.12/Wdc (MSP ≈ $0.98/Wdc); tariffs, interconnection upgrades and gen-tie length can add $0.10–0.40/Wdc.
- O&M ≈ $15–25/kWdc-yr including inverter reserve (planning range).

## Checks & common mistakes
- Quoting MWdc in a PPA that is priced or capped on MWac at POI.
- Inverter MVA sized for active power only — no headroom for 0.95 PF at POI at high ambient.
- String length set from STC Voc or record-low temperature without documentation.
- Collector cable ampacity using default RHO without field thermal tests.
- Ignoring backtracking and terrain shading on undulating sites; tracker slope limits.
- P90 computed with a one-year σ but presented as the 10-year debt-sizing case (or vice versa).
- Missing IEEE 2800 / RTO ride-through requirements in inverter procurement specs.
- Schedule assumes credit eligibility without BOC evidence or a COD before Dec 31, 2027.
- No night-time aux load/kvar plan; tracker stow losses left out of the yield.

## Output template
```markdown
# Utility-Scale PV Concept — <Project> (<MWac> @ <kV> POI)
**Location:** __ | **ILR:** __ | **Tracker/GCR:** __ | **Module/Inverter:** __ | **Met source:** __ | **BOC/COD:** __
## 1. Capacity summary (MWdc / inverter MVA / MWac at POI)
## 2. Block design
| Block | Strings | MWdc | Inverter MVA | ILR |
## 3. String sizing (cold Voc, hot Vmp) and DC losses
## 4. MV collection
| Feeder | MVA | Current (A) | Cable | Length | Loss % |
## 5. Substation / MPT / reactive capability (IEEE 2800, FERC 827)
## 6. Energy yield — loss tree, P50, P90 (1-yr, 10-yr), specific yield, CF
## 7. Interconnection, NERC registration & permitting path
## 8. Tax-credit timing & FEOC risk
## 9. Risks and open items
```

## Standards referenced
NEC Articles 690, 691, 705, 311; NESC (ANSI C2) for utility-side facilities; IEEE 2800-2022; IEEE 1547-2018 (distribution-connected); IEEE 519-2022; IEEE 80 (substation grounding); IEEE 835; IEEE C57.12.00 (transformers); FERC Order 2023 and Order 827; NERC PRC-024, PRC-029, MOD-026/027 and Registry Criteria (Category 2 GO/GOP); IEC 61724-1; NFPA 780; NREL SAM, NSRDB, land-use and PV cost benchmark references; IRC §§45Y/48E as amended by P.L. 119-21.

## Worked example
Target 100 MWac at 230 kV POI; ILR 1.30; bifacial 580 W module, Voc 51.0 V, βVoc −0.25%/°C; T_min −10 °C; single-axis tracker, GCR 0.33.
- Voc_max = 51.0 × [1 + 0.0025 × 35] = 55.5 V → floor(1,500/55.5) = 27 modules/string (15.66 kWdc).
- Strings = 130,000/15.66 ≈ 8,300 → 8,300 × 15.66 = 130.0 MWdc.
- Inverter MVA ≥ (100 MW × 1.02 losses)/0.95 = 107.4 MVA → 25 skids × 4.4 MVA = 110 MVA (332 strings/skid, 5.2 MWdc each).
- Collection: 4 feeders × ~27.5 MVA → I = 27.5e6/(√3 × 34,500) = 460 A per feeder (e.g., 1,000 kcmil Al 35 kV, confirm with RHO test).
- MPT 34.5/230 kV, 84/112/140 MVA ONAN/ONAF/ONAF, Z ≈ 9%, OLTC.
- Yield (illustrative, Southwest): 2,050 kWh/kWdc → P50 ≈ 266,500 MWh/yr → AC capacity factor = 266,500/(100 × 8,760) = 30.4%.
- P90 (1-yr) with σ_total 6%: 266,500 × (1 − 1.282 × 0.06) ≈ 246,000 MWh.
- Land ≈ 100 × 6 = ~600 acres buildable.

## Worked example 2 — 1-yr vs 10-yr P90 and feeder loss
Same plant; uncertainty: inter-annual resource 5.0% (1-yr), all other components combined 4.5%.
- σ_1yr = √(5.0² + 4.5²) = 6.7% → P90_1yr = 266,500 × (1 − 1.282 × 0.067) ≈ 243,500 MWh.
- σ_10yr = √((5.0/√10)² + 4.5²) = √(2.5 + 20.25) = 4.8% → P90_10yr ≈ 250,200 MWh (use for 10-yr debt sizing; one-year P90 for liquidity reserves).
- Feeder loss: 460 A at feeder head, 3.0 km (9.84 kft) daisy chain, R ≈ 0.022 Ω/kft (1,000 kcmil Al, 90 °C) → loss ≈ 460² × 0.022 × 9.84 = 45.8 kW = 0.17% at rated; add the home-run section and transformer losses before comparing with the 1–1.5% target.
- Indicative capex: 130 MWdc × $1.12/Wdc ≈ $146M before interconnection upgrades and gen-tie.
