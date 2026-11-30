---
name: wind-energy
description: Assesses and designs wind energy projects from small/distributed turbines to utility-scale wind farms — wind resource (shear, Weibull/Rayleigh), air density, power curves and AEP, loss and uncertainty (P50/P90), turbine class (IEC 61400-1), electrical collection and interconnection, NEC 694 for small wind. Use when asked to "estimate wind turbine output", "calculate AEP", "extrapolate wind speed to hub height", "pick a turbine class", "design a wind farm collector system", "is this site good for wind" or "size a small wind turbine".
---
# Wind Energy

Task templates: [tasks/wind-energy.md](../tasks/wind-energy.md)

## When to use
- Screening a site for wind (distributed 10 kW–3 MW or utility-scale 50 MW+).
- Converting met-mast/lidar/reanalysis data to hub-height speed and annual energy production (AEP).
- Comparing turbine models (power curve, rotor, hub height, IEC class).
- Wind farm electrical design: turbine step-up (GSU), 34.5 kV collection, substation, reactive/ride-through.
- Small wind on buildings or farms: NEC 694, interconnection, tower and setback checks.
For storage hybrids use `battery-storage-bess`; for economics `financial-feasibility`.

## Inputs to ask for (if missing)
1. Wind data: source (met mast heights, lidar/sodar, reanalysis ERA5/MERRA-2, NREL WIND Toolkit), period, mean speed per height, direction rose, turbulence intensity.
2. Site: elevation (air density), terrain/roughness, obstacles, setbacks (property lines, residences, roads), FAA/radar constraints, wildlife.
3. Turbine: model, rated kW, rotor diameter, hub height, certified power curve and air density, IEC class, cut-in/rated/cut-out.
4. Layout or number of turbines, spacing, prevailing direction.
5. Grid: POI voltage and distance, interconnection limit, curtailment expectations.
6. Offtake/net metering (small wind) or PPA (utility).
7. Schedule: begin-construction and target placed-in-service dates (federal wind credit deadlines — see Step 10).

## Method
### Step 1 — Power in the wind
- P = ½ ρ A V³ ; A = π D²/4. Power density (W/m²) = ½ ρ V³.
- Betz limit: Cp,max = 16/27 = 0.593; modern turbines peak Cp ≈ 0.45–0.50 (rotor), lower for small wind.
- For a Rayleigh distribution (Weibull k = 2): mean power density = ½ ρ (6/π) V̄³ ≈ 1.91 × ½ ρ V̄³ (energy pattern factor ~1.91).

### Step 2 — Air density
- ρ = P/(R T): ρ ≈ 1.225 kg/m³ at sea level, 15 °C. Roughly −1.1 to −1.2% per 100 m (330 ft) of elevation; −1% per ~3 °C warming.
- Power curve density adjustment (IEC 61400-12-1, pitch-regulated): V_adj = V_site × (ρ_site/ρ_ref)^(1/3) before reading the reference curve.

| Elevation (ISA, 15 °C at sea level) | ρ (kg/m³) | vs sea level |
|---|---|---|
| 0 m | 1.225 | 100% |
| 500 m (1,640 ft) | 1.167 | 95.3% |
| 1,000 m (3,280 ft) | 1.112 | 90.7% |
| 1,500 m (4,920 ft) | 1.058 | 86.4% |
| 2,000 m (6,560 ft) | 1.007 | 82.2% |

### Step 3 — Vertical extrapolation (shear)
- Power law: V2 = V1 × (h2/h1)^α. α ≈ 0.10–0.14 open water/flat open, 0.14–0.20 grassland/crops, 0.20–0.30+ forest/complex (measure it from two heights: α = ln(V2/V1)/ln(h2/h1)).
- Log law: V2 = V1 × ln(h2/z0)/ln(h1/z0); z0 = roughness length (0.0002 m water, 0.03 m open grass, 0.1–0.25 crops, 0.5–1 m forest).
- Long-term correction: MCP (measure-correlate-predict) against 10–20 yr reference.
- Forested sites: apply displacement height (~2/3 of canopy height) before using the log law.

### Step 4 — Distribution and AEP
- Weibull: f(v) = (k/c)(v/c)^(k−1) exp[−(v/c)^k]; c ≈ V̄ / Γ(1 + 1/k); k = 2 → Rayleigh, c = 2V̄/√π.
- Bin probability p_i = F(v_hi) − F(v_lo), F(v) = 1 − exp[−(v/c)^k].
- Gross AEP = 8,760 × Σ p_i × P(v_i). Capacity factor = AEP / (P_rated × 8,760).
- Quick screen: NCF > 30–35% good for utility-scale onshore today; < 20% generally weak.
- Estimate k from 10-min data: k ≈ (σ/V̄)^−1.086 (Justus empirical fit, valid 1 ≤ k ≤ 10); then c = V̄/Γ(1 + 1/k).
- Use the measured frequency distribution directly when the record is long-term corrected — the Weibull fit is a convenience, not a requirement.

| k (Weibull shape) | Typical climate | Γ(1+1/k) | Effect on AEP at same V̄ |
|---|---|---|---|
| 1.5 | Variable, gusty inland | 0.903 | More high-wind hours; higher power density |
| 2.0 | Rayleigh default | 0.886 | Reference |
| 2.5–3.0 | Trade winds, steady coastal | 0.887–0.893 | Narrower distribution; lower power density, often higher CF for low-specific-power rotors |

### Step 5 — Losses (typical utility-scale; confirm with study)
| Category | Typical |
|---|---|
| Wake (array) | 5–12% (spacing dependent) |
| Availability (turbine + BOP + grid) | 2–5% |
| Electrical (collection + transformer) | 2–3% |
| Turbine performance (power curve, icing, high-wind hysteresis) | 1–4% |
| Environmental (icing, degradation, blade soiling) | 1–3% |
| Curtailment (grid, wildlife, noise, sector management) | 0–5%+ |
| Total net-to-gross | ~0.80–0.88 |
- Spacing: 3–5 D crosswind, 7–10 D downwind (prevailing) as starting point.
- P90 = P50 × (1 − 1.282 σ); σ includes measurement (2–4%), shear/vertical (2–5%), long-term (2–4%), inter-annual variability (~6% one-year), wake/flow model (3–6%).

### Step 6 — Turbine selection (IEC 61400-1)
| Class | V_ave at hub (m/s) | V_ref 10-min extreme (m/s) |
|---|---|---|
| I | 10.0 | 50 |
| II | 8.5 | 42.5 |
| III | 7.5 | 37.5 |
| S | site-specific | site-specific |
- Turbulence categories A+ / A / B / C with I_ref = 0.18 / 0.16 / 0.14 / 0.12. Site suitability check: mean speed, extreme wind, turbulence (incl. wake-added), inflow angle, shear.
- Lower-wind sites: larger rotor per kW (lower specific power, W/m²) raises CF. Typical new US onshore specific power ≈ 200–250 W/m².

### Step 7 — Electrical design (utility-scale)
- Turbine output typ. 690 V (DFIG/full converter) stepped up via pad-mount/nacelle GSU to 34.5 kV.
- Collector feeders 20–40 MVA each, daisy-chained turbines; I = S/(√3 V_LL); cable per IEEE 835 / Neher-McGrath with measured thermal resistivity.
- Substation 34.5 kV/HV, MPT with OLTC; grounding per IEEE 80; turbine grounding and lightning protection per IEC 61400-24.
- Grid code: IEEE 2800-2022 (transmission IBR: ride-through, reactive, frequency response), FERC Order 827 reactive power (0.95 lead/lag at high side of generator substation), FERC Order 661/661-A (wind LVRT, historical), NERC PRC-024/PRC-029; NERC Category 2 GO/GOP registration for IBRs ≥ 20 MVA at ≥ 60 kV.
- Power quality: flicker and harmonics per IEC 61400-21-1 test reports; IEEE 519-2022 at POI.
- Type 3 (DFIG) vs Type 4 (full converter): Type 4 decouples the generator, simplifies grid-code compliance and short-circuit contribution (≈ 1.1–1.5 pu).

### Step 8 — Small / distributed wind
- NEC Article 694: wind electric systems (disconnects, overspeed/shutdown, OCPD, surge protection 694.7(D)), plus 705 interconnection.
- Certification: ANSI/ACP 101-1 (formerly AWEA 9.1) small wind turbine standard (reports rated annual energy at 5 m/s and sound level); IEC 61400-2.
- Tower height rule of thumb: rotor bottom ≥ 30 ft (9 m) above obstacles within 300–500 ft.
- Building-mounted turbines usually underperform (turbulence) — prefer freestanding towers.
- Federal credit: homeowner §25D ended for expenditures after Dec 31, 2025, and leased residential small wind is excluded from §48E from 2026.

### Step 9 — Permitting
- FAA Form 7460-1 for structures > 200 ft AGL or near airports (14 CFR Part 77); DoD/radar review.
- Setbacks (often 1.1–1.5× tip height to property lines), sound limits (dBA at residences), shadow flicker (hours/yr), avian/bat (USFWS Land-Based Wind Energy Guidelines, eagle take permits).

### Step 10 — Federal credit timing (P.L. 119-21)
- Wind §45Y/§48E: construction must begin by July 4, 2026, or the facility must be placed in service by Dec 31, 2027.
- Notice 2025-42 removed the 5% safe harbor for all wind; it was vacated June 6, 2026 (D.D.C.), with appeal/remand pending — rely on documented physical work and continuity.
- FEOC material-assistance rules apply to projects beginning construction after 2025 (non-PFE cost ratio ≥ 40% for 2026 starts, Notice 2026-15).

### Step 11 — Indicative cost (US onshore; bids govern)
- Installed cost ≈ $1,500–2,000/kW for recent utility-scale projects (LBNL Land-Based Wind Market Report basis); O&M ≈ $30–50/kW-yr all-in.
- Distributed/small wind costs far more per kW ($3,000–8,000+/kW) — the tower and foundation dominate.
- Hand capex, O&M, P50/P90 and credit timing to `financial-feasibility`.

## Checks & common mistakes
- Averaging cubes wrong: energy depends on distribution, not V̄³ — always use bins or Weibull.
- No density correction at high-elevation or hot sites.
- Extrapolating with α = 1/7 when measured shear differs (forest, stable night conditions).
- Using the manufacturer's power curve as warranted without availability, wake and electrical losses.
- Short measurement period not long-term corrected (one year can be ±10% off the long-term mean).
- Ignoring curtailment/negative prices at the node.
- Small wind: rooftop installation and short towers — results far below brochure AEP.
- Reading an IEC class from mean speed only — extreme wind and effective turbulence often govern.
- Using reanalysis speeds directly at complex-terrain sites without local measurement.
- Applying a stall-regulated density correction (power scaling) to a pitch-regulated curve, or vice versa.
- Counting a federal credit for a wind project that neither began construction by July 4, 2026, nor can reach COD by Dec 31, 2027.

## Output template
```markdown
# Wind Energy Assessment — <Site>
**Data:** __ (heights, period, MCP ref) | **Hub:** __ m | **ρ:** __ kg/m³ | **Turbine:** __ (__ kW, D = __ m, IEC class __)
## 1. Wind resource (V̄ at hub, Weibull k/c, shear α, TI, rose)
## 2. Gross AEP (bin table)
| Bin (m/s) | Hours | P (kW) | MWh |
## 3. Loss tree and net AEP (P50), NCF
## 4. Uncertainty and P90 (1-yr / 10-yr)
## 5. Turbine suitability (IEC 61400-1)
## 6. Electrical concept (collector, substation, grid code)
## 7. Permitting constraints and credit timing
## 8. Recommendation / next measurements
```

## Standards referenced
IEC 61400-1 (design requirements), IEC 61400-2 (small wind), IEC 61400-12-1 (power performance), IEC 61400-21-1 (electrical characteristics), IEC 61400-24 (lightning), ANSI/ACP 101-1, NEC Articles 694 and 705, IEEE 2800-2022, IEEE 519-2022, IEEE 80, IEEE 835, FERC Orders 827 and 661-A, NERC PRC-024/PRC-029, 14 CFR Part 77, USFWS Land-Based Wind Energy Guidelines, NREL WIND Toolkit, ISO 2533 (standard atmosphere), IRC §§45Y/48E as amended by P.L. 119-21.

## Worked example
Met mast 7.0 m/s at 60 m, measured α = 0.14; hub 100 m; ρ = 1.165 kg/m³. Turbine 3.0 MW, D = 130 m (cut-in 3, rated 11, cut-out 25 m/s; reference curve at 1.225 kg/m³).
- Hub speed: 7.0 × (100/60)^0.14 = 7.0 × 1.074 = 7.5 m/s → IEC class III suitable.
- A = π × 65² = 13,273 m²; Rayleigh mean power density = 0.5 × 1.165 × 1.91 × 7.5³ ≈ 469 W/m² (specific power 3,000/13,273 = 226 W/m²).
- Rayleigh c = 2 × 7.5/√π = 8.46 m/s; hours above rated ≈ 18% of the year, below cut-in ≈ 12%.
- Binned gross AEP with density-adjusted speeds ((1.165/1.225)^(1/3) = 0.983) and a cubic curve from cut-in to rated: ≈ 9,970 MWh/yr (gross CF 37.9%).
- Net with 15% total losses: 9,970 × 0.85 ≈ 8,470 MWh/yr → NCF ≈ 32%.
- 30-turbine farm (90 MW): ~254,000 MWh/yr P50 before wake re-check; P90 (1-yr, σ 10%) ≈ 254,000 × (1 − 0.128) ≈ 221,500 MWh.

## Worked example 2 — small wind screening
Farm site, 10 m anemometer 4.5 m/s, grass/crops α = 0.20; 10 kW turbine, D = 7 m, 30 m tower; ρ ≈ 1.20 kg/m³.
- Hub speed = 4.5 × (30/10)^0.20 = 5.6 m/s.
- Rayleigh power density = 0.5 × 1.20 × 1.91 × 5.6³ ≈ 202 W/m²; A = π × 3.5² = 38.5 m².
- Average output at 20% overall conversion (small-wind Cp × drivetrain, below rated most of the time) ≈ 0.20 × 202 × 38.5 ≈ 1.55 kW → ≈ 13,600 kWh/yr, CF ≈ 16%.
- Cross-check against the ANSI/ACP 101-1 rated annual energy (at 5 m/s) scaled to site speed; a 5.6 m/s site is marginal — no federal homeowner credit after 2025, so payback rests on state incentives and retail rate.
