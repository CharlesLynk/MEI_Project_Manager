---
name: generators-ups
description: Sizes, specifies and reviews standby/emergency generators, automatic transfer switches and UPS systems — load classification (NEC 700/701/702/708/517), generator kW/kVA sizing with motor starting and voltage dip, step loading, nonlinear loads, fuel and NFPA 110 Level/Type/Class, ATS selection (UL 1008), UPS topology/redundancy, battery runtime sizing (IEEE 485 / IEEE 1184), NFPA 111, testing and maintenance. Use when asked to "size a generator", "how big a backup generator", "motor starting voltage dip", "size a UPS", "battery runtime", "NFPA 110 compliance", "ATS selection" or "generator load bank testing".
---
# Generators & UPS (Standby and Emergency Power)

Task templates: [tasks/generators-ups.md](../tasks/generators-ups.md)

## When to use
- New or replacement standby generator for commercial, healthcare, data center, industrial or residential sites.
- Classifying loads into emergency, legally required, optional standby and critical operations power branches.
- Checking motor starting / voltage dip, transient response, nonlinear (VFD/UPS) loading.
- UPS selection (topology, rating, redundancy N, N+1, 2N) and battery runtime sizing (VRLA, Li-ion, flywheel).
- Writing test/maintenance programs and reviewing compliance with NFPA 110/111 and NEC.
For PV+BESS backup use `battery-storage-bess`; harmonics `power-quality`.

## Inputs to ask for (if missing)
1. Load list: each load kW/kVA, PF, motor hp and starting method (DOL, soft starter, VFD, Y-Δ), NEMA code letter, nonlinear content.
2. Classification required by code/owner: life safety (700), legally required (701), optional (702), COPS (708), healthcare essential electrical system (517 / NFPA 99).
3. Required transfer time and duration (NFPA 110 Type/Class; NFPA 111 for stored energy), redundancy goals.
4. Site: altitude, max ambient, sound limits (dBA at property line), emissions (EPA Tier, local air permit), fuel (diesel, natural gas, bi-fuel), tank location, seismic.
5. Electrical system: voltage, grounding (solidly grounded, neutral switching / 3- vs 4-pole ATS), available fault current, selective coordination needs.
6. UPS: critical load kW, growth, runtime, battery chemistry preference, room cooling, maintenance bypass needs.
7. Existing utility service and load calculation (needed for 702.4 sizing and for any load-shed scheme).

## Method
### Step 1 — Classify loads and transfer timing
| Branch | NEC | Transfer time | Notes |
|---|---|---|---|
| Emergency (life safety) | 700 | ≤ 10 s (700.12) | Separate wiring (700.10), selective coordination (700.32) |
| Legally required standby | 701 | ≤ 60 s (701.12) | Selective coordination (701.32) |
| Optional standby | 702 | Owner choice | Load management allowed; 702.4 capacity rules |
| Critical operations (COPS) | 708 | Per risk assessment | Hardening, 72 h fuel typical |
| Healthcare EES | 517 / NFPA 99 | Life safety & critical ≤ 10 s | Type 1 EES |
- NFPA 110: Level 1 (failure could cause loss of life), Level 2 (less critical); Type 10 = power restored within 10 s; Class = minimum hours at rated load without refueling.

| NFPA 110 Class | Minimum run at rated load | NFPA 110 Type | Max time to restore power |
|---|---|---|---|
| 0.083 | 5 min | U | Uninterruptible (UPS) |
| 0.25 | 15 min | 10 | 10 s |
| 2 | 2 h | 60 | 60 s |
| 6 | 6 h | 120 | 120 s |
| 48 | 48 h | M | Manual, no time limit |
| X | Other, per code/owner | | |

### Step 2 — Running load
- kW_run = Σ load kW (motors: hp × 0.746 / η). kVA_run = kW/PF.
- Size generator so steady load is ~50–80% of standby rating; avoid long operation < 30% (diesel wet stacking).
- Standby rating (emergency use, variable load) vs prime rating (unlimited hours, ~10% lower) — use correct rating for application.
- Derate for altitude and temperature per manufacturer (often ~3–4% per 1,000 ft above ~1,000–5,000 ft and ~1–2% per 10 °F above ~77–104 °F; datasheet governs).
- Natural gas sets typically deliver less kW than the same frame on diesel or LP; check gas pressure/flow at full load.
- NEC 702.4 (optional standby): size for the full load calculation (Art. 220/120) unless an automatic load management system limits the load; 2026 adds a listed PCS option for dwellings.

### Step 3 — Motor starting
- Starting kVA (DOL) = hp × LRkVA/hp (NEMA code letter, NEC Table 430.7(B): e.g., code G = 5.6–6.29, code H = 6.3–7.09).
| Starter | Starting kVA vs DOL |
|---|---|
| DOL | 100% |
| Autotransformer 65% tap | ~42% |
| Wye-delta | ~33% |
| Soft starter | 30–50% (setting) |
| VFD | ~100–150% of running kVA (no inrush) |
- Compare step kVA with manufacturer's motor-starting curve (SkVA at allowable voltage dip). Typical allowable dip 15–20%; NFPA 20 limits fire pump starting dip to 15% at controller line terminals.
- Start largest motors first; sequence steps with time delays on ATSs or load controllers.

| ISO 8528-5 performance class | Typical use | Transient voltage dip (load step) | Transient frequency dip |
|---|---|---|---|
| G1 | Lighting, simple loads | ≤ 25% | ≤ 15% |
| G2 | General commercial (most standby) | ≤ 20% | ≤ 10% |
| G3 | Telecom, data, sensitive loads | ≤ 15% | ≤ 7% |
| G4 | Special, by agreement | Per contract | Per contract |

### Step 4 — Nonlinear loads
- VFDs/UPS rectifiers distort generator voltage (higher subtransient reactance X"d than utility). Keep nonlinear load < 30–50% of generator rating unless low X"d alternator, oversized alternator or AFE/filtered drives.
- UPS input with leading PF at light load (filters) can cause alternator instability — confirm compatibility.
- Quick distortion check: THD_V ≈ X"d (pu, on generator base) × I_harmonic (pu) per order × h — keep X"d ≤ 0.12–0.15 pu for heavy rectifier loads.

### Step 5 — Conductors, OCPD, ATS
- Generator conductors from terminals to first OCPD ≥ 115% of nameplate current (NEC 445.13).
- ATS (UL 1008): withstand/closing rating ≥ available fault current with specified OCPD; 3-pole vs 4-pole (switched neutral) per grounding scheme to avoid nuisance ground-fault trips; open, delayed, closed-transition or soft-load.
- Ground-fault indication for emergency systems (700.6(D)) and GFP on service (230.95) coordination.
- Closed-transition (≤ 100 ms parallel) usually needs utility approval and protective relaying; delayed-transition protects motor loads from out-of-phase transfer.

### Step 6 — Fuel and emissions
- Diesel consumption ≈ 0.07 gal/kWh at full load (≈ 0.27 L/kWh) — use OEM spec sheet at each load point.
- Tank = consumption at rated load × Class hours (+ unusable volume); NFPA 30/37 tank and installation; UL 142/UL 2085 tanks.
- Natural gas: verify utility supply pressure and that gas is acceptable to AHJ for Level 1 (on-site fuel often required for healthcare/high-rise).
- EPA: 40 CFR 60 Subpart IIII (new CI engines) and 40 CFR 63 Subpart ZZZZ (RICE NESHAP) — emergency engines limited to 100 h/yr for maintenance/testing and specified non-emergency use; state permits may be stricter.
- Diesel fuel quality: test annually per NFPA 110 (8.3.8) and polish/treat stored fuel; biodiesel blends shorten storage life.

### Step 7 — UPS selection
| Topology | Use |
|---|---|
| Standby/offline | Small desktop, low criticality |
| Line-interactive | Network closets, short sags |
| Double-conversion (online) | Data centers, labs, healthcare imaging |
| Multi-mode / eco-mode | Efficiency with fast transfer to double conversion |
- Rating: kW and kVA (modern units often unity PF output). Size for load × growth (20–30%) at ≤ 80% steady loading per module in redundant configurations.
- Redundancy: N, N+1 (modular), 2N (A/B feeds, dual-corded IT); include maintenance bypass and static bypass.

### Step 8 — Battery runtime sizing
- Battery power P_batt = P_load / η_inverter (and DC/DC if any).
- Apply factors (IEEE 485 approach for lead-acid): aging 1.25 (replace at 80% capacity), temperature correction (< 77 °F), design margin 1.10–1.15.
- Required W per cell = P_batt × factors / number of cells → choose battery from manufacturer constant-power table at the end voltage (e.g., 1.67–1.75 VPC) and runtime.
- Li-ion: per manufacturer; check NFPA 855 / UL 9540A applicability and BMS integration; VRLA maintenance per IEEE 1188; flywheels for < 30 s bridging to generator.
- NFPA 111 for stored-energy EPSS: Type (transfer time), Class (minutes of runtime), Level 1/2.

| Battery | Typical design life | Notes |
|---|---|---|
| VRLA (AGM) | 5–10 yr (20 °C) | Life halves per ~8–10 °C above 25 °C |
| Vented lead-acid | 15–20 yr | Hydrogen ventilation, spill containment |
| Li-ion (LFP/NMC) | 10–15 yr | Smaller footprint; NFPA 855 thresholds |
| Flywheel | 20 yr | Seconds of ride-through only |

### Step 9 — Testing and maintenance
- NFPA 110 Chapter 8: weekly inspection; monthly run ≥ 30 min under load ≥ 30% of nameplate kW (or manufacturer's minimum exhaust temperature); if not achievable, annual supplemental load bank (50% for 30 min + 75% for 60 min); Level 1 test at least every 36 months for the Class duration or 4 h, whichever is less; ATS monthly transfer.
- UPS: infrared scans, capacitor/fan replacement intervals, battery impedance/conductance trending, discharge tests.

## Checks & common mistakes
- Sizing on running kW only — ignoring largest motor start or step load.
- Using prime rating when standby is intended (or vice versa); ignoring altitude/heat derate.
- Undersized neutral or 3-pole ATS with separately derived generator (ground-fault nuisance trips).
- Mixing emergency (700) and other loads in same raceway/enclosure without permitted exceptions.
- No selective coordination study for 700/701/708 systems.
- Large VFD/UPS fraction on a small generator → voltage distortion and control instability.
- Lightly loaded diesel during monthly tests → wet stacking; no load bank plan.
- Battery runtime calculated from Ah at 20-h rate instead of constant-power data at short discharge rates.
- Optional standby sized below the 702.4 load calc with no automatic load management.
- Exceeding the 100 h/yr non-emergency cap by using an emergency engine for demand response or peak shaving.

## Output template
```markdown
# Standby Power Design — <Facility>
**Voltage:** __ | **Branches:** 700/701/702/708 | **NFPA 110:** Level __ / Type __ / Class __ | **Fuel:** __ | **Altitude/ambient:** __
## 1. Load schedule by branch
| Load | Branch | kW | kVA | Motor hp/code | Start method | Step |
## 2. Generator sizing (running, step loads, largest motor SkVA, voltage dip, nonlinear %)
## 3. Selected generator (standby kW/kVA, derate, alternator size, ISO 8528 class) & conductors/OCPD (445.13)
## 4. ATS schedule (rating, poles, transition, WCR)
## 5. Fuel & emissions
## 6. UPS (topology, rating, redundancy) & battery sizing
## 7. Testing & maintenance program
## 8. Open items
```

## Standards referenced
NEC Articles 445, 700, 701, 702, 708, 517, 695, 430, 230.95; NFPA 110; NFPA 111; NFPA 99; NFPA 20; NFPA 30/37; NFPA 855 (Li-ion UPS batteries as applicable); UL 1008 (ATS), UL 2200 (generator sets), UL 1778 (UPS), UL 142/2085 (tanks); IEEE 485, IEEE 1184, IEEE 1188; IEEE 446 (Orange Book practices); 40 CFR 60 Subpart IIII; 40 CFR 63 Subpart ZZZZ; ISO 8528-1/-5 (genset ratings and performance classes).

## Worked example
480 V building. Loads: egress lighting/fire alarm 20 kW (700); fire pump 50 hp code G DOL (695/700); elevator 40 hp on VFD (701); optional HVAC/IT 150 kW (702).
- Running: 20 + 50 × 0.746/0.92 (40.5) + 40 × 0.746/0.91 (32.8) + 150 = 243 kW.
- Fire pump start (worst step): 50 hp × ~6.0 kVA/hp ≈ 300 SkVA at ~0.35 PF; NFPA 20 limits dip to 15%.
- Select 350 kW / 437.5 kVA standby (0.8 PF) whose OEM curve gives ≥ 300 SkVA at ≤ 15% dip; load 243/350 = 69% ✓; VFD share 33 kW ≈ 9% ✓.
- Steps: (1) 700 loads at ≤ 10 s; (2) fire pump; (3) 701 elevator at 15 s; (4) 702 loads at 30–60 s with load shed.
- Current = 437,500/(√3 × 480) = 526 A → 445.13 conductors ≥ 605 A → 2 sets 350 kcmil Cu (2 × 310 = 620 A at 75 °C).
- Fuel: Class 24 at ~24.5 gal/h (OEM at 100%) → 588 gal usable → ~660 gal sub-base tank.
- UPS: 80 kW IT load, double-conversion 2 × 100 kW modules (N+1). P_batt = 80/0.95 = 84.2 kW × 1.25 aging × 1.10 margin = 115.8 kW; 240 cells → 483 W/cell for 10 min to 1.67 VPC → pick from VRLA constant-power table.

## Worked example 2 — small commercial optional standby (702)
120/240 V 1φ, 200 A service; load calc (Art. 220) = 34 kW. Desired loads: 5-ton AC (running 5 kW, LRA 120 A), well pump 1.5 hp (≈ 1.4 kW, LRA 45 A), lighting/receptacles/refrigeration 11 kW. Natural gas set rated 24 kW LP / 22 kW NG.
- 702.4: 22 kW < 34 kW load calc → requires automatic load management (shed AC/ranges) or a larger set.
- Running with all selected loads = 5 + 1.4 + 11 = 17.4 kW → 79% of 22 kW NG ✓ (no other loads allowed without shedding).
- AC start DOL: 120 A × 240 V = 28.8 kVA, likely > 25–30% dip on a 22 kW set ✗ → add a soft starter (~60–70% inrush reduction → ≈ 9–12 kVA) ✓; start the AC with a delay after transfer.
- Generator current = 22,000/240 = 92 A → 445.13: ≥ 106 A conductors → 2 AWG Cu (115 A at 75 °C) to a 100 A or 110 A OCPD per OEM.
- Service-rated ATS with 2-pole switching (neutral solid, not separately derived) — confirm bonding at the service only.
