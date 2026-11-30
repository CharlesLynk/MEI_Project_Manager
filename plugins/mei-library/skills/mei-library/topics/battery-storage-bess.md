---
name: battery-storage-bess
description: Sizes, specifies and reviews battery energy storage systems (BESS) for residential backup, commercial peak shaving/demand charge management, solar self-consumption, and utility-scale capacity/arbitrage — kW/kWh sizing, usable energy, round-trip efficiency, degradation and augmentation, PCS/inverter and AC/DC coupling, NEC 706/480/705, UL 9540/9540A, NFPA 855 and IFC 1207 siting. Use when asked to "size a battery", "how many kWh do I need", "peak shaving with storage", "design a BESS", "check NFPA 855 spacing", "AC vs DC coupled", "augmentation plan" or "backup runtime with batteries".
---
# Battery Energy Storage Systems (BESS)

Task templates: [tasks/battery-storage-bess.md](../tasks/battery-storage-bess.md)

## When to use
- Residential/small commercial backup and solar self-consumption sizing.
- C&I demand charge management (peak shaving), TOU arbitrage, demand response.
- Utility-scale/front-of-meter: resource adequacy, energy arbitrage, ancillary services, solar shifting (hybrid).
- Specifying and reviewing BESS layouts against NEC 706, UL 9540/9540A, NFPA 855, IFC 1207.
- Degradation, warranty and augmentation planning.
For PV sizing see `solar-pv` / `solar-farms`; tariffs `utility-rate-analysis`; economics `financial-feasibility`; generator backup `generators-ups`.

## Inputs to ask for (if missing)
1. Use case(s) and priority: backup, peak shaving, TOU, self-consumption, capacity contract, frequency regulation.
2. Load data: 15-minute interval data for ≥ 12 months (C&I), or critical load list with kW and hours (backup).
3. Tariff: demand charges ($/kW, ratchets, coincident peak), TOU energy prices, export/NEM rules, DR programs.
4. Site: indoor/outdoor, available area, distance to buildings/property lines/egress, ambient temperature range, flood zone, AHJ and adopted NFPA 855/IFC/IRC edition.
5. Electrical: service voltage, main/busbar rating, available fault current, existing PV (inverter type, AC/DC coupling options).
6. Product preferences: chemistry (LFP, NMC), cabinet/container size, PCS rating, warranty terms (throughput, cycles, EOL capacity).
7. Financial: incentives (ITC eligibility incl. FEOC sourcing, state programs such as SGIP/ConnectedSolutions), discount rate.

## Method
### Step 1 — Define power and energy
- Power (kW) = max discharge needed (peak shave depth, backup load, contract).
- Energy (kWh) = ∫ (load − target) dt over the worst day (peak shaving) or Σ critical kW × hours (backup).
- Duration = kWh/kW: 1–2 h (demand/ancillary), 4 h (RA/capacity typical), 6–8 h+ (long-duration).
- Backup: check surge (motor/well-pump/AC compressor locked-rotor kVA) against the inverter's 10-s surge rating, not just continuous kW.

### Step 2 — Nameplate from required usable energy
E_nameplate = E_required / (DoD × η_discharge × SOH_EOL × (1 − aux fraction))
| Factor | Typical |
|---|---|
| Usable DoD | 90–100% of nameplate usable (LFP; check spec whether "usable" already) |
| Round-trip efficiency (AC-AC) | 85–90% utility (incl. aux), 88–92% residential units |
| One-way discharge efficiency | ≈ √RTE ≈ 0.93–0.95 |
| End-of-life SOH | 60–80% (warranty) |
| Auxiliary (HVAC, controls) | 1–3% of throughput, higher in hot climates |
- Alternative: size at beginning of life and plan augmentation (add modules in yrs 5–10) instead of oversizing.
- Cold sites: LFP charge current is limited below ~0 °C unless the unit has cell heaters — check winter backup capacity.

### Step 3 — C-rate and cycles
- C-rate = kW/kWh; LFP typically 0.25–1C. Higher C → more heat, faster fade.
- Annual throughput = cycles/yr × usable kWh; compare to warranty MWh throughput cap.
- Degradation: calendar + cycle; LFP ~1.5–3%/yr typical in moderate duty (vendor curve rules).

| Augmentation sketch (100 MWh contract, 2.5%/yr fade, illustrative) | Yr 1 | Yr 5 | Yr 10 | Yr 15 |
|---|---|---|---|---|
| Installed BOL MWh | 110 | 110 | 110 + 12 | 110 + 12 + 14 |
| Usable MWh (before / after augmentation) | 110 | 99.4 | 87.6 / 99.6 | 87.7 / 101.7 |
| Action | Overbuild 10% | — | Add ~12 MWh | Add ~14 MWh |
- Leave space, conductors and PCS headroom for augmentation blocks on day one; mixed-age modules usually need separate DC blocks/PCS.

### Step 4 — Architecture
| Type | Pros | Watch |
|---|---|---|
| AC-coupled (separate PCS) | Retrofit to existing PV, flexible | Two conversions for PV charging (lower RTE) |
| DC-coupled (hybrid inverter / DC-DC) | Captures clipped PV, one inverter | Inverter limits, metering of charge source |
| Backup with automatic isolation | Islanding via microgrid interconnect device (MID) / ATS | NEC 702/705 transfer, load management |
- Interconnection: NEC 705.12 busbar rules include ESS inverter current; power control systems (705.13, UL 3141) can limit export/import.
- 2026 NEC: 706.16 deleted; ESS used for backup generally falls under Article 702 (optional standby), and 702.4 adds a listed-PCS (UL 3141) option for sizing in one- and two-family dwellings; 706.15 disconnect points to 705.20.

### Step 5 — Electrical sizing
- PCS AC current: I = P/(√3 × V_LL × PF) (3φ) or P/V (1φ). OCPD ≥ 1.25 × continuous output (706.31 / 705.30 / 240.4).
- DC side: max current per manufacturer (706.30), conductors per 310; battery disconnect within sight or remote control with lock (706.15).
- Arc flash and DC fault current: battery systems can deliver very high DC fault current — get manufacturer fault data; label per NFPA 70E.

### Step 6 — Fire & siting (NFPA 855 / IFC 1207)
- Listings: UL 9540 (system), UL 1973 (batteries), UL 1741 (PCS); UL 9540A test data (cell → module → unit → installation). UL 9540A 6th edition (March 2026) adds a large-scale fire test method aligned with NFPA 855 Annex G.
- NFPA 855 commercial: ESS units/groups limited to 50 kWh with 3 ft (914 mm) separation unless large-scale fire testing (LSFT) justifies otherwise; explosion control (NFPA 68/69), detection/suppression, emergency response plan, commissioning and decommissioning plans.
- NFPA 855-2026 changes: Hazard Mitigation Analysis required by default (4.4.1); the Maximum Stored Energy table that let small systems skip HMA was removed; testing now "UL 9540A and large-scale fire testing" (9.2) incl. vent-gas ignition; emergency response plan developed with the AHJ before training. Confirm the adopted edition — many AHJs still enforce 2020/2023 or IFC 1207.
- Residential (NFPA 855 Chapter 15 / IRC R328): individual units ≤ 20 kWh; aggregate ≤ 40 kWh in utility closets, basements, storage rooms; ≤ 80 kWh in attached/detached garages and on exterior walls/outdoors; 3 ft between units unless LSFT supports less; not in habitable rooms; impact protection in garages; smoke/heat alarms.
- Outdoor (IFC 1207 / NFPA 855 2023 basis): typically ≥ 10 ft from lot lines, public ways, buildings and combustible storage, reducible with LSFT data or approved barriers; "remote" outdoor locations (≥ 100 ft) have relaxed requirements. Fire-department access per AHJ.

| Siting quick check | Residential | Commercial / utility |
|---|---|---|
| Unit size trigger | 20 kWh per unit | 50 kWh per group |
| Spacing | 3 ft between units | 3 ft between groups (or LSFT) |
| Aggregate | 40 kWh closets/basements, 80 kWh garages/outdoor | Per HMA/LSFT and AHJ |
| Documents | Listing, manual, alarms | UL 9540A + LSFT, HMA, ERP, commissioning/decommissioning plans |

### Step 7 — Dispatch / value
- Peak shaving savings = Δ billed kW × demand rate × months (respect ratchets and coincident peak definitions).
- TOU arbitrage = kWh shifted × (P_peak − P_offpeak/RTE).
- Model with interval data (SAM, REopt, vendor tools) — single-day estimates overstate savings; forecast error costs 10–20% of theoretical demand savings.

| Use case | Typical duration | Value driver | Key constraint |
|---|---|---|---|
| Demand charge management | 1–3 h | $/kW-month avoided | Worst monthly peak, ratchets |
| TOU / net-billing self-consumption | 2–4 h | Peak − off-peak spread | RTE, export rules |
| Resource adequacy / capacity | 4 h (market rules) | $/kW-yr capacity | Accreditation (ELCC) declining with penetration |
| Frequency regulation / fast reserves | 0.5–1 h | $/MW-h availability | Cycling and warranty throughput |
| Backup / resilience | 4–24 h+ | Avoided outage cost | Reserve SOC conflicts with arbitrage |

### Step 8 — Commissioning and O&M
- Factory acceptance (FAT), site acceptance (SAT): capacity test at rated power, RTE test, protection/islanding tests, BMS alarms, HVAC, fire system interlocks.
- Track SOH, availability, RTE monthly; augmentation triggers when usable kWh < contract requirement.

### Step 9 — Chemistry quick reference (planning; datasheet governs)
| Chemistry | Typical use | Cycle life (to ~70–80%) | Thermal runaway risk | Notes |
|---|---|---|---|---|
| LFP (LiFePO4) | Stationary C&I/utility, residential | 4,000–8,000+ | Lower | Dominant stationary chemistry; lower energy density |
| NMC | Older utility, EV-derived | 2,000–4,000 | Higher | Higher density, more fire-protection scrutiny |
| Lead-acid (VRLA) | UPS, telecom | 300–1,000 (deep) | Low (H2 off-gas) | Ventilation per NEC 480 / IFC |
| Flow (vanadium, zinc) | Long-duration 4–10 h | 10,000+ | Very low | Lower RTE (~65–75%), larger footprint |
| Sodium-ion | Emerging stationary | Vendor data | Lower | Check listing status (UL 9540) |

### Step 10 — Indicative installed cost (US, 2025; quotes govern)
| Segment | $/kWh installed | Notes |
|---|---|---|
| Utility 4-h (turnkey + EPC) | ~200–350 | BNEF 2025 global turnkey ≈ $110/kWh (4-h); US higher with tariffs, EPC, interconnection |
| C&I behind-the-meter | ~400–700 | Small projects carry high soft costs |
| Residential (10–15 kWh) | ~1,000–1,500 | Includes hybrid inverter/gateway share |
- Federal: storage keeps full §48E through construction starts in 2033 (75% in 2034, 50% in 2035, none after); PWA required ≥ 1 MWac for the 30% rate; projects beginning construction in 2026 need ≥ 55% non-PFE material-assistance cost ratio (Notice 2026-15). Homeowner §25D battery credit ended after Dec 31, 2025.

## Checks & common mistakes
- Confusing kW and kWh; sizing energy from average load instead of worst-day peak shape.
- Using nameplate kWh as usable without DoD, RTE, aux and EOL degradation.
- Ignoring demand ratchets or that one missed peak per month wipes out savings.
- Overlooking the 120% rule / busbar limit when adding ESS inverter current to a panel with PV.
- Exceeding NFPA 855 per-group kWh or spacing; installing residential ESS in habitable spaces.
- Not obtaining UL 9540A/LSFT reports for the AHJ; no emergency response plan for fire department.
- Hot climate HVAC load omitted (aux can drop effective RTE by several points).
- Assuming ITC eligibility without FEOC (material-assistance) sourcing documentation for 2026+ construction starts.
- Backup sized on kWh only — motor surge exceeds inverter surge rating and the system drops on transfer.
- Stacking backup reserve and arbitrage without a reserved-SOC rule — the battery is empty when the outage arrives.

## Output template
```markdown
# BESS Sizing & Design — <Site/Project>
**Use case:** __ | **Chemistry:** __ | **Rating:** __ kW / __ kWh (BOL), __ kWh usable at EOL | **Coupling:** AC/DC
## 1. Load/tariff analysis (peaks, target threshold, worst-day energy)
## 2. Sizing calc (DoD, RTE, SOH, aux) and C-rate
## 3. Degradation & augmentation schedule
| Year | SOH % | Usable kWh | Augment kWh |
## 4. Electrical (PCS current, OCPD, conductors, POI, 705.12 check)
## 5. Code & siting (UL 9540/9540A + LSFT, NFPA 855 edition, group size/spacing, HMA, IFC 1207, explosion control)
## 6. Savings / value stack and incentives (ITC %, FEOC status)
## 7. Commissioning & O&M requirements
## 8. Assumptions / open items
```

## Standards referenced
NEC Articles 706, 480, 705, 702, 710; NFPA 855 (2020/2023/2026); IFC Section 1207; IRC R328; UL 9540, UL 9540A (6th ed. 2026), UL 1973, UL 1741 (SB), UL 3141; IEEE 1547-2018; IEEE 2030.2.1 (BESS guide); IEEE 1679 (characterization of emerging storage technologies); NFPA 68/69; NFPA 70E; NREL REopt and SAM methods; IRC §48E (energy storage technology) as amended by P.L. 119-21; IRS Notice 2026-15 (material assistance).

## Worked example
C&I site, 480 V 3φ; monthly peak 1,200 kW; target 950 kW (shave 250 kW). Worst-day energy above threshold 700 kWh. Demand charge $18/kW-month. LFP, RTE 88% AC, discharge η 0.94, DoD 0.95, EOL SOH 0.80.
- E_nameplate (no augmentation) = 700/(0.95 × 0.94 × 0.80) = 980 kWh → choose 300 kW / 1,032 kWh (4 × 258 kWh cabinets; 3.4 h; 0.29C).
- Alternative: BOL 700/(0.95 × 0.94) = 784 kWh + augmentation at year ~7 (lower capex today).
- PCS current: 300,000/(√3 × 480 × 1.0) = 361 A → OCPD ≥ 1.25 × 361 = 451 A → 500 A breaker; 2 sets of 250 kcmil Cu (2 × 255 A at 75 °C = 510 A).
- Gross demand savings = 250 × $18 × 12 = $54,000/yr; with 15% forecast/miss derate = $45,900; charging losses ≈ 10,000 kWh/mo discharged × (1/0.88 − 1) × $0.10 ≈ $1,640/yr → net ≈ $44,300/yr.
- Capex 1,032 kWh × $550/kWh = $567,600 (indicative C&I 2025); storage ITC 30% (§48E; < 1 MWac so PWA-exempt; 2026 construction start must meet the 55% material-assistance ratio) → $397,300 net → simple payback ≈ 9.0 yr.
- Siting: each 258 kWh cabinet exceeds the 50 kWh group default, so separation must be justified by UL 9540A + large-scale fire test data/HMA and AHJ approval; outdoor pad with manufacturer-tested spacing.

## Worked example 2 — residential whole-home backup
Critical loads average 1.2 kW for 24 h, peak 7 kW running plus a 1.5 hp well pump (≈ 6 kVA surge). Battery units 13.5 kWh usable, 5 kW continuous, 10 kW surge each; discharge η 0.95.
- Energy: 1.2 × 24 / 0.95 = 30.3 kWh → 3 units = 40.5 kWh (2 units = 27 kWh ✗).
- Power: 3 × 5 = 15 kW continuous ≥ 7 kW ✓; surge 30 kW ≥ 7 kW running + 6 kVA start ✓.
- Siting: 40.5 kWh exceeds the 40 kWh utility-closet/basement aggregate ✗ → install in the garage (≤ 80 kWh, impact protection) or on an exterior wall; each unit ≤ 20 kWh ✓; 3 ft spacing unless listing/LSFT allows less.
- Busbar: include battery inverter output current in the 705.12 check together with any PV.
- Federal credit: none for a homeowner-owned system installed in 2026 (§25D ended); third-party-owned systems may still use §48E.
