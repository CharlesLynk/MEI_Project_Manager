---
name: solar-pv
description: Designs and reviews residential and commercial (behind-the-meter) solar PV systems — module/inverter selection, string sizing with temperature-corrected Voc/Vmp, NEC 690 conductor and OCPD sizing, rapid shutdown, 705.12 interconnection (120% rule, supply-side), energy yield via PVWatts/SAM, and permit packages. Use when asked to "size a solar system", "design PV strings", "how many modules per string", "check the 120% rule", "size PV wire and breakers", "estimate kWh from solar", "review a solar permit set" or "rooftop PV layout".
---
# Solar PV (Residential & Commercial)

Task templates: [tasks/solar-pv.md](../tasks/solar-pv.md)

## When to use
- Sizing a rooftop or carport/ground-mount PV system up to a few MW behind the meter.
- String sizing (modules per string, strings per MPPT) for string, central or microinverter/optimizer architectures.
- NEC 690/705 calculations for a permit set: max voltage, max circuit current, conductor ampacity, OCPD, disconnects, rapid shutdown, labeling.
- Point-of-interconnection selection: load-side breaker (120% rule), busbar/center-fed rules, supply-side tap, main breaker derate.
- Energy yield and offset estimates (PVWatts, SAM) and quick self-consumption checks.
- Reviewing an installer's design or a single-line diagram (SLD) for code issues.
For utility-scale (front-of-meter, NEC 691, MV collection) use `solar-farms`; for batteries use `battery-storage-bess`; for economics use `financial-feasibility`.

## Inputs to ask for (if missing)
1. Site: address/lat-long, roof planes (tilt, azimuth, usable area, setbacks), shading, ground snow and wind loads, AHJ and NEC edition adopted (2017/2020/2023/2026).
2. Load: 12 months of kWh (and kW demand for commercial), target offset %, utility tariff and net-metering/net-billing rules.
3. Module datasheet: Pmax, Voc, Isc, Vmp, Imp, temperature coefficients (Voc, Pmax), max system voltage, max series fuse, bifacial gain if any.
4. Inverter datasheet: AC rating, max DC input voltage, MPPT window, start voltage, max input current per MPPT, max Isc per MPPT, UL 1741 SB / IEEE 1547 listing.
5. Climate design temperatures: ASHRAE extreme annual mean minimum dry-bulb (cold) and 2% (or 0.4%) annual design dry-bulb (hot).
6. Electrical service: voltage/phase, main breaker and busbar rating, panel location, available fault current, existing PV/ESS.
7. Mounting and wiring route: conduit on roof (height above roof), run lengths, number of current-carrying conductors per raceway.
8. Utility interconnection rules: export limits, required IEEE 1547 category and grid-support settings (utility source requirement document), meter/disconnect requirements.

## Method
### Step 1 — Size the array to the load
- Annual target kWh / specific yield (kWh/kWdc-yr from PVWatts at site tilt/azimuth) = kWdc. Typical specific yield (planning only): 1,100–1,300 kWh/kWdc-yr Northeast/Northwest, 1,400–1,700 Sun Belt / Southwest fixed tilt; run PVWatts for the real number.
- DC:AC ratio (ILR): 1.10–1.35 typical for string inverters; check clipping in PVWatts/SAM hourly output.
- Under net billing (exports valued below retail), size closer to daytime self-consumption or pair with storage; under 1:1 NEM, size to annual kWh within the utility cap.

### Step 2 — Maximum system voltage (NEC 690.7)
- Voc_max = N × Voc_STC × [1 + βVoc × (T_min − 25 °C)] (βVoc negative, %/°C as fraction).
- T_min = ASHRAE extreme annual mean minimum design dry-bulb (690.7(A)(1) Informational Note).
- Alternative: Table 690.7(A) correction factors for crystalline Si when the coefficient is unknown (below). The 2026 NEC removes the 100 kW threshold, so a licensed PE may use an engineered calculation for any size system (690.7(A)(3)).
- Limits: 600 V for one- and two-family dwellings; 1,000 V for other buildings (690.7); 1,500 V ground-mount/utility (equipment listing governs).
- N_max = floor(V_inverter,max / Voc_max per module).
- 2026 NEC 690.4(G): fractions < 0.5 may be dropped, but only on the final result after all correction factors.

| Table 690.7(A) — lowest expected ambient | Factor | Lowest expected ambient | Factor |
|---|---|---|---|
| 24 to 20 °C | 1.02 | −11 to −15 °C | 1.16 |
| 19 to 15 °C | 1.04 | −16 to −20 °C | 1.18 |
| 14 to 10 °C | 1.06 | −21 to −25 °C | 1.20 |
| 9 to 5 °C | 1.08 | −26 to −30 °C | 1.21 |
| 4 to 0 °C | 1.10 | −31 to −35 °C | 1.23 |
| −1 to −5 °C | 1.12 | −36 to −40 °C | 1.25 |
| −6 to −10 °C | 1.14 | | |
- The table is conservative versus typical modern mono-Si coefficients (−0.24 to −0.29%/°C); using the datasheet coefficient often adds a module per string.

### Step 3 — Minimum string voltage (hot case)
- T_cell ≈ T_amb,design + 25–35 °C (roof-mounted, low airflow higher).
- Vmp_hot = N × Vmp_STC × [1 + βVmp × (T_cell − 25)] (use βPmax if βVmp not published).
- N_min = ceil(V_MPPT,min / Vmp_hot per module); add 5–10% margin for degradation and voltage drop.
- Check the full-power MPPT window (narrower than the operating window on many inverters) and start-up voltage on winter mornings.

### Step 4 — Maximum circuit current and conductors (NEC 690.8)
| Item | Rule |
|---|---|
| PV string max current | I_max = 1.25 × Isc (690.8(A)(1)(a)(1)); PE-engineered calc per (a)(3) (≥ 100 kW in 2023, any size in 2026); 2026 adds manufacturer-instruction method (a)(2), useful for bifacial |
| Inverter output max current | Continuous output rating (690.8(A)(1)(e)) |
| Conductor ampacity | ≥ 1.25 × I_max before adjustment/correction, AND ≥ I_max after correction (690.8(B)) |
| Terminal temperature | Check 75 °C (or 60 °C) column at terminations (110.14(C)) |
| Rooftop raceway | Add 33 °C (60 °F) to ambient only if raceway < 7/8 in (22 mm) above roof (310.15(B)(2)) |
- Net string factor = 1.25 × 1.25 = 1.56 × Isc for conductor sizing (unadjusted).
- Correction: Table 310.15(B)(1) ambient; adjustment: Table 310.15(C)(1) for > 3 current-carrying conductors (4–6 → 80%, 7–9 → 70%, 10–20 → 50%).
- Voltage drop (not code-mandated, design target): DC ≤ 1.5–2%, AC ≤ 1–2%, total ≤ 3%. Vd = 2 × L × R × I / 1000 (R in Ω/kft, NEC Chapter 9 Table 8 for DC).

- Ambient correction, 90 °C insulation (Table 310.15(B)(1), 30 °C basis): 31–35 °C 0.96; 36–40 °C 0.91; 41–45 °C 0.87; 46–50 °C 0.82; 51–55 °C 0.76; 56–60 °C 0.71; 66–70 °C 0.58.

### Step 5 — Overcurrent protection
- String fuses required when > 2 strings are paralleled and backfeed can exceed module max series fuse rating (690.9(A)); fuse ≥ 1.56 × Isc and ≤ module max series fuse.
- Inverter AC OCPD ≥ 1.25 × continuous output current (690.9(B), 240.4/240.6 standard sizes).
- Microinverter AC branch: modules per branch limited by the manufacturer table (e.g., 16 × 1.21 A = 19.4 A × 1.25 = 24.2 A → 30 A branch).

### Step 6 — Point of interconnection (NEC 705)
- Load side, busbar (705.12(B)(3) in the 2017/2020 numbering; same options carried in 2023/2026):
  - (1) Sum of 125% inverter output current + main OCPD ≤ busbar ampacity, or
  - (2) "120% rule": 125% inverter output current + main OCPD ≤ 1.20 × busbar ampacity, PV breaker at opposite end from main,
  - (3) sum of all breakers except main ≤ busbar (with label), plus center-fed and other options.
- Supply side (705.11): conductors ≥ OCPD rating; 2026 reinstates actual-length limits for unprotected conductors inside buildings (705.11(C)(1)) and points the disconnect to 705.20.
- Main-breaker derate (e.g., 200 → 175 A) only after a load calculation (Art. 220; Art. 120 in 2026 NEC).
- Power control systems (705.13, UL 3141 / PCS CRD) can limit current to the busbar.

| Busbar / main | Max 125% PV current (120% rule) | Max inverter output current | ≈ kWac at 240 V |
|---|---|---|---|
| 100 A / 100 A | 20 A | 16 A | 3.8 |
| 125 A / 100 A | 50 A | 40 A | 9.6 |
| 200 A / 200 A | 40 A | 32 A | 7.7 |
| 225 A / 200 A | 70 A | 56 A | 13.4 |
| 200 A / 175 A (derated) | 65 A | 52 A | 12.5 |

### Step 7 — Safety functions
- Rapid shutdown (690.12): outside array boundary ≤ 30 V within 30 s; inside boundary ≤ 80 V within 30 s or listed PV hazard control system (UL 3741); initiation device labeled at service.
- Arc-fault (690.11) for DC circuits ≥ 80 V on/in buildings; ground-fault (690.41(B)).
- Disconnects (690.13/690.15; 2026 points to 705.20 and 110.25 lockability); grounding and bonding (690.43, 690.45, 690.47).
- Fire setbacks/pathways per IFC 1205 / IRC R324 as adopted (typ. 36 in pathways, 18 in ridge setback; check roof-coverage exceptions).
- Labels: 690.53 DC source label, 690.56 rapid shutdown, 705.10 directory, busbar labels for the 705.12 option used.

### Step 8 — Grid support (IEEE 1547-2018 / UL 1741 SB)
| Category | Applies to | Meaning |
|---|---|---|
| Normal performance A | Synchronous-type DER (rare for PV) | Constant PF / fixed Q; reactive 0.44 pu inject, 0.25 pu absorb |
| Normal performance B | Inverter-based DER (typical utility requirement) | Volt-var, volt-watt, constant PF, watt-var; 0.44 pu inject and absorb |
| Abnormal (ride-through) I | Rotating machines, low penetration | Minimum ride-through |
| Abnormal II | Aligned with NERC PRC-024 | Bulk-system reliability |
| Abnormal III | High-penetration areas (e.g., CA Rule 21, Hawaii) | Widest ride-through; limited momentary cessation |
- The utility source requirement document (SRD) sets the category and default curves; the inverter must be certified UL 1741 SB (tested to IEEE 1547.1-2020) and set to the SRD profile.

### Step 9 — Energy yield
- PVWatts: inputs kWdc, module type, array type, tilt, azimuth, system losses (default 14%: soiling, shading, mismatch, wiring, connections, LID, nameplate, availability), DC:AC, inverter efficiency (96–98.5%).
- Year-1 kWh × degradation (0.25–0.5%/yr modern mono-Si per datasheet warranty) for lifetime.
- Performance ratio PR = E_AC / (H_POA × P_STC) ≈ 0.75–0.85.
- Shading: run solar-access tool (TSRF ≥ 75–80% often required by incentive programs); in heavy-snow climates add 2–10% snow loss for low-tilt arrays (not in the 14% default).

### Step 10 — Architecture choice
| Architecture | Best for | Watch |
|---|---|---|
| String inverter | Unshaded, uniform planes | Rapid shutdown needs MLPE or UL 3741 |
| String + optimizers | Mixed orientation, shading | Fixed string voltage designs (vendor rules) |
| Microinverters | Small/complex residential | Branch circuit limits (modules per 20/30 A branch) |
| 3-phase commercial string | 50 kW–2 MW rooftops/carports | 1,000 V DC, combiner fusing, AFCI |

### Step 11 — Indicative installed cost (US, 2024 data; quotes govern)
| Segment | $/Wdc before incentives | Basis |
|---|---|---|
| Residential rooftop | ~3.0–4.0 (LBNL 2024 median ≈ 4.0; NREL Q1-2024 modeled ≈ 3.15) | LBNL Tracking the Sun; NREL cost benchmark |
| Small non-residential | ~2.5–3.2 (LBNL median ≈ 3.2) | LBNL |
| Large commercial rooftop/ground | ~1.7–2.4 (NREL modeled ≈ 1.72; LBNL median ≈ 2.4) | NREL, LBNL |
- Federal credits changed in 2025: homeowner §25D ended for expenditures after Dec 31, 2025; commercial and third-party-owned PV use §48E/§45Y subject to the wind/solar deadlines — see `financial-feasibility`.

## Checks & common mistakes
- Using record low temperature instead of ASHRAE extreme annual mean minimum (overly conservative) — or using STC Voc with no correction (unsafe).
- Applying 1.25 only once to Isc for conductor sizing; forgetting the after-correction check.
- Checking 120% rule with breaker size instead of 125% of inverter output current (2017+ wording), or PV breaker not at opposite end.
- Leaving ESS/hybrid inverter output current out of the busbar check — include every source that can backfeed the bus.
- Exceeding inverter max Isc per MPPT with bifacial or high-current modules.
- Missing raceway fill adjustment when multiple strings share a conduit.
- DC:AC ratio so high that clipping erases the gain; not checking start voltage on winter mornings.
- Ignoring utility interconnection limits (export caps, non-export relays, NEM tariff sizing limit).
- Inverter left at the factory grid profile instead of the utility SRD (IEEE 1547 category/curves) — fails the witness test.
- Not confirming the AHJ's NEC edition — 2026 NEC renumbers Art. 220 → 120 and changes 705/706 references.
- Exposed rooftop conductors without sunlight-resistant rating; USE-2 run inside buildings.

## Output template
```markdown
# PV System Design — <Site>
**System:** __ kWdc / __ kWac | **ILR:** __ | **NEC:** 20__ | **AHJ:** __ | **Utility:** __ | **IEEE 1547 cat.:** __
## Design basis
| Parameter | Value | Source |
| T_min (ASHRAE) / T_hot | | |
| Module / inverter | | datasheet |
## String sizing
| Check | Per module | String (N=__) | Limit | Status |
| Voc_max (cold) | | | | |
| Vmp_hot | | | MPPT min | |
| Isc vs inverter max Isc | | | | |
## Conductors & OCPD
| Circuit | I_max | 1.25×I_max | Wire | Corrected ampacity | OCPD | Vd % |
## Interconnection (705.11 / 705.12)
## Rapid shutdown, AFCI, GFP, labels
## Grid-support settings (SRD profile)
## Energy estimate (PVWatts) — kWh/yr, specific yield, PR, offset %
## Open items / assumptions
```

## Standards referenced
NEC (NFPA 70) Articles 690, 705, 706, 310, 240, 250, 110, 220/120; UL 61730 (modules), UL 1741 (incl. SB), UL 3741 (PV hazard control), UL 1699B (DC AFCI), UL 3141 (power control systems), IEEE 1547-2018 / IEEE 1547.1-2020, IFC Section 1205 / IRC R324, ASHRAE Handbook — Fundamentals (climatic design data), NREL PVWatts / SAM methodology, IEC 61724-1 (performance monitoring), LBNL Tracking the Sun, NREL PV system cost benchmarks.

## Worked example
Residential, 200 A main/200 A busbar, 240 V; site T_min = −20 °C, T_hot design 35 °C. Module 400 W: Voc 37.0 V, Vmp 31.0 V, Isc 13.8 A, Imp 12.9 A, βVoc −0.27%/°C, βPmax −0.34%/°C. Inverter 7.6 kWac, max 600 V DC, MPPT 100–550 V, 31.7 A AC output.
- Voc_max/module = 37.0 × [1 + (−0.0027)(−45)] = 41.5 V → N_max = floor(600/41.5) = 14 (Table 690.7(A) factor 1.18 would give 43.7 V → 13).
- Vmp_hot (T_cell 70 °C) = 31.0 × [1 − 0.0034 × 45] = 26.3 V → N_min = ceil(100/26.3) = 4 (+margin).
- Design: 2 strings × 12 = 24 modules = 9.6 kWdc, ILR 1.26. String Voc_max 498 V < 600 V ✓; Vmp_hot 315 V in MPPT ✓.
- I_max = 1.25 × 13.8 = 17.3 A; unadjusted ≥ 1.25 × 17.3 = 21.6 A. 4 CCC in conduit at 40 °C: required table ampacity = 17.3/(0.91 × 0.80) = 23.7 A → 10 AWG PV wire/THWN-2 (40 A at 90 °C, 35 A at 75 °C) ✓. No string fuses (2 strings).
- DC Vd: 60 ft one-way, 10 AWG (1.24 Ω/kft): 2 × 60 × 1.24/1000 × 12.9 = 1.9 V / 372 V = 0.5% ✓.
- AC OCPD ≥ 1.25 × 31.7 = 39.6 A → 40 A, 8 AWG Cu.
- 120% rule: 200 + 39.6 = 239.6 A ≤ 1.2 × 200 = 240 A ✓ (PV breaker at opposite end of bus; label).
- PVWatts (illustrative 1,450 kWh/kWdc): 9.6 × 1,450 ≈ 13,900 kWh/yr vs. 14,500 kWh load → 96% offset.

## Worked example 2 — small panel, microinverters
100 A main / 100 A busbar, 240 V; 16 modules on microinverters rated 1.21 A AC each, one branch.
- Branch current = 16 × 1.21 = 19.4 A; 125% = 24.2 A → 30 A branch OCPD, 10 AWG Cu.
- 120% rule: 100 + 24.2 = 124.2 A > 120 A ✗.
- Option A: load calc (Art. 220/120) supports derating the main to 90 A → 90 + 24.2 = 114.2 A ≤ 120 A ✓ (replace main breaker; label).
- Option B: supply-side connection (705.11) with fused disconnect — no busbar limit; check meter-socket/utility tap rules.
- Option C: listed PCS (705.13) limiting busbar current, or cut to 13 micros (15.7 A × 1.25 = 19.7 A → 119.7 A ≤ 120 A ✓).
