---
name: dc-battery-banks
description: Sizes and maintains stationary DC battery systems (substation/switchgear 125 VDC, telecom 48 VDC, UPS, control power) - load profile, IEEE 485 lead-acid sizing with temperature, design margin and aging factors, cell count and voltage window, charger sizing, hydrogen ventilation, and IEEE 450/1188 maintenance and capacity testing. Use when asked to "size a battery bank", "build a duty cycle", "size a battery charger", "how many cells", "battery room ventilation", "review a battery capacity test" or "VLA vs VRLA vs NiCd".
---
# DC Battery Banks

Task templates: [tasks/dc-battery-banks.md](../tasks/dc-battery-banks.md)

## When to use
- Sizing a 125 VDC or 250 VDC battery for substations, switchgear tripping/closing, generator controls.
- Sizing 24/48 VDC batteries for telecom, SCADA RTUs, fire/security panels, solar/remote sites.
- Selecting chemistry (vented lead-acid VLA, VRLA AGM/gel, nickel-cadmium, lithium-ion) and charger.
- Designing the battery room: rack, ventilation for hydrogen, spill containment, eyewash, working space.
- Planning maintenance, interpreting capacity tests and deciding replacement.

## Inputs to ask for (if missing)
1. DC loads: continuous (relays, lights, inverters), momentary (breaker trip coils, closing/spring charge motors, inrush), with timing.
2. Required duration (backup time) - e.g., 2, 4 or 8 h per utility/owner standard or NERC/IEEE practice.
3. System nominal voltage and the allowable voltage window at the equipment (min and max).
4. Lowest expected electrolyte temperature; room conditioned or not.
5. Chemistry preference, design life, footprint/weight limits, seismic zone.
6. Recharge time requirement and AC supply for chargers; single or redundant chargers/batteries.

## Method
### Step 1 - Load profile (duty cycle)
- List each load with current (A), start time and duration; build a period table (A1 for t1, A2 for t2...).
- Momentary loads (< 1 min) are treated as 1-minute loads in IEEE 485 unless cell data for shorter time is available.
- Include random loads (e.g., breaker closing at an unknown time) at the most severe point - usually the end of the profile.

### Step 2 - Number of cells and voltage window
- N_cells = V_max allowed / V per cell at equalize (or float if no equalize).
- End-of-discharge voltage per cell = V_min allowed / N_cells (plus cable voltage drop allowance).
- Typical per-cell values (lead-calcium float 2.20-2.25 V confirmed by the C&D KCR datasheet; for design use the selected product's published values):

| Chemistry | Nominal | Float | Equalize | End voltage (typ.) |
|---|---|---|---|---|
| VLA lead-calcium | 2.0 V | 2.20-2.25 V | 2.30-2.33 V | 1.75-1.81 V |
| VRLA | 2.0 V | 2.25-2.30 V | usually not used | 1.75-1.80 V |
| Ni-Cd | 1.2 V | 1.40-1.45 V | 1.50-1.55 V | 1.00-1.14 V |
- Common: 125 VDC = 60 lead-acid cells (or 92-95 Ni-Cd); 48 VDC = 24 lead-acid cells.

| Nominal system | Lead-acid cells | Float at 2.25 V/cell | Equalize at 2.33 V/cell | End at 1.75 V/cell |
|---|---|---|---|---|
| 24 VDC | 12 | 27.0 V | 28.0 V | 21.0 V |
| 48 VDC | 24 | 54.0 V | 55.9 V | 42.0 V |
| 125 VDC | 60 | 135.0 V | 139.8 V | 105.0 V |
| 125 VDC (58 cells, tight max) | 58 | 130.5 V | 135.1 V | 101.5 V |
| 250 VDC | 120 | 270.0 V | 279.6 V | 210.0 V |
- Fewer cells lowers the maximum (equalize) voltage but raises the required end voltage per cell (smaller usable window, larger cell); check both ends.

### Step 3 - IEEE 485 sizing (lead-acid)
- For each section S (first S periods), uncorrected size F_S = sum over P = 1..S of (A_P - A_(P-1)) x Kt, where Kt = capacity rating factor (Ah of the reference rating per ampere) for the time from the start of period P to the end of section S, to the chosen end voltage.
- Design cell size = max(F_S) x T x M x A:
  - T = temperature correction for the lowest electrolyte temperature (IEEE 485 Table 1, vented lead-acid, 1.215 SG): 77 F (25 C) 1.00; 70 F 1.04; 60 F 1.11; 50 F 1.19; 40 F 1.30 (interpolate, round to two decimals). Do not take credit (factor < 1.00) for temperatures above 77 F. VRLA/Ni-Cd: use the manufacturer's factors.
  - M = design margin, commonly 1.10-1.15 (load growth and uncertainty).
  - A = aging factor 1.25 (battery replaced at 80% of rated capacity per IEEE 450/1188).
- Select the next larger cell size; check the cell can also supply the 1-minute peak above end voltage.
- Kt from published data: Kt(t) = rated capacity (Ah at the reference rate, usually 8 h) / discharge amperes the cell delivers for time t to the chosen end voltage. Example, C&D Technologies KCR flooded lead-calcium, 1.75 V/cell, 77 F (datasheet 12-316, ratings include connector drop):

| Cell | 8 h Ah | 1 min A | 15 min A | 30 min A | 1 h A | 3 h A | 4 h A | 8 h A | Kt 1 min | Kt 4 h | Kt 8 h |
|---|---|---|---|---|---|---|---|---|---|---|---|
| KCR-5 | 200 | 243 | 165 | 128 | 94 | 50 | 41 | 25 | 0.823 | 4.878 | 8.000 |
| KCR-7 | 250 | 309 | 221 | 173 | 126 | 65 | 53 | 31 | 0.809 | 4.717 | 8.065 |
| KCR-9 | 330 | 412 | 294 | 231 | 168 | 87 | 71 | 41 | 0.801 | 4.648 | 8.049 |
| KCR-11 | 410 | 508 | 364 | 284 | 206 | 108 | 88 | 52 | 0.807 | 4.659 | 7.885 |
| KCR-13 | 495 | 655 | 450 | 351 | 254 | 131 | 106 | 61 | 0.756 | 4.670 | 8.115 |
- Kt varies by cell size within a family, so iterate: size with one cell's Kt, then re-check with the selected cell's own Kt. Interpolate between tabulated times (linear between 4 h and 8 h is acceptable for screening; use the manufacturer's sizing software or curves for final design).
- Ni-Cd: IEEE 1115 (different Kt and temperature behavior). Lithium-ion: manufacturer method with BMS limits; check NFPA 855 / IFC thresholds.

### Step 4 - Charger sizing
- A_charger = (1.1 x C_removed / H) + L_continuous (lead-acid; use 1.4 for Ni-Cd).
  - C_removed = Ah removed during the duty cycle; H = recharge time (8-24 h typical); L = continuous load during recharge.
- Pick next standard size; consider two 100% chargers for critical stations. Charger output voltage must cover equalize; check ripple limits (VRLA sensitive).

### Step 5 - Battery room and installation
- Hydrogen: each Ah of overcharge per cell evolves about 0.42 L (0.0148 ft3) of H2 at 32 F / 1 atm (Faraday). IFC 1207.6.1 / NFPA 1 give two paths for flooded lead-acid, Ni-Cd and VRLA rooms: (1) mechanical ventilation designed to limit H2 to 1% of room volume (25% of the 4% LFL), or (2) continuous ventilation of at least 1 cfm/ft2 of floor area (IMC 502.6.1 equivalent). Size path (1) by the IEEE 1635 / ASHRAE Guideline 21 method using float, equalize or worst-case charger current.
- Spill containment and neutralization for vented flooded batteries, eyewash per OSHA 1910.151(c), signage, PPE.
- NEC Article 480 (storage batteries): disconnect, overcurrent protection near the battery, working space; NFPA 70E Article 320 for DC arc/shock hazard and maintenance safety.
- Racks: seismic rated per IEEE 693/IBC zone; inter-tier cable sizing for voltage drop at 1-minute load (target total drop < 1-2% of nominal).
- Installation guidance: IEEE 484 (VLA), IEEE 1187 (VRLA), IEEE 1106 (Ni-Cd installation/maintenance).

### Step 6 - Maintenance and testing
- VLA (IEEE 450): monthly float voltage, pilot cell checks, electrolyte level; quarterly specific gravity/connection checks; annual connection resistance; performance test within the first 2 years of service, then at intervals not greater than 25% of expected service life; annual tests once the battery shows degradation (capacity dropped > 10% of rating since the previous test, or below 90% of rating) or has reached 85% of expected service life.
- VRLA (IEEE 1188): ohmic baseline trending (internal resistance/impedance/conductance), shorter capacity-test intervals; VRLA life is strongly temperature dependent (life roughly halves every 15-18 F / 8-10 C above 77 F).
- Replace when capacity < 80% of rated.
- Capacity % (constant current test) = (actual minutes to end voltage / rated minutes) x 100, corrected for temperature per standard.

### Step 7 - Chemistry selection quick guide
| Feature | VLA | VRLA (AGM) | Ni-Cd | Li-ion (LFP) |
|---|---|---|---|---|
| Design life at 77 F | 15-20 years | 5-12 years | 20-25 years | 10-20 years (BMS-managed) |
| Temperature tolerance | Good | Poor at high temp | Excellent (cold/hot) | Good, needs BMS limits |
| Maintenance | Water, SG checks | Low, ohmic trending | Low-moderate | BMS monitoring |
| H2 venting | Significant | Low (still vent) | Moderate | Not normal (off-gas on failure) |
| Footprint/weight | Large | Medium | Large | Small |
| Typical use | Substations, plants | Telecom, UPS, cabinets | Harsh/remote, oil & gas | UPS, data centers, ESS |

### Step 8 - DC system design notes
- Ungrounded 125 VDC systems: install ground-fault detection; locate grounds promptly (a second ground can cause false trips).
- Cable sizing between battery and DC panel: based on the 1-minute peak current and allowable voltage drop, plus the available DC short-circuit current (estimated from cell internal resistance: I_sc = V_open / R_internal_total).
- Protective device DC ratings: fuses/breakers rated for DC voltage and interrupting current.
- Short-circuit estimate example: 60 cells with 0.25 milliohm internal resistance each (manufacturer data) = 15 milliohm; I_sc ~ 2.06 x 60 / 0.015 = 8.2 kA plus cable resistance reduces it - DC breakers in the distribution panel must interrupt at least this.
- Redundant schemes: two batteries + two chargers (critical substations) with a normally open tie; or one battery + two chargers; NERC PRC-005 sets maintenance intervals for BES protection-system batteries.

### Step 9 - Battery cable and protection
- Inter-tier and battery-to-panel cable: size for the 1-minute current with a voltage drop that keeps the load bus above minimum at end of discharge; e.g., 2/0 Cu for a 400 A peak over 30 ft round trip drops 400 x 30 x 0.0967/1,000 = 1.16 V (0.9% of 125 V).
- Battery fuses or DC breakers at the battery (NEC 480.7 disconnecting means for systems over 60 VDC; overcurrent protection per Articles 480 and 240); interrupting rating >= battery short-circuit current at full charge.
- NFPA 70E: DC arc-flash per 130.5 and Annex D DC methods; label the battery and DC panels.

### Step 10 - Capacity test procedure (IEEE 450 / 1188)
1. Equalize/ensure full charge 3-7 days before; record float voltages and temperatures.
2. Discharge at a constant current equal to the rating for the chosen duration (e.g., 8 h rate) to the end voltage, logging string and cell voltages every 15 min or less.
3. Stop at the end voltage (or when a cell reverses); jumper out failed cells only per the standard's rules.
4. Capacity % = (actual time / rated time) x 100 with the temperature correction factor from the standard (time-adjusted method for tests >= 1 h).
5. Recharge and record the recharge time against the charger sizing assumption.

## Checks & common mistakes
- Sizing by Ah = load x hours alone - ignores high-rate momentary loads and voltage window.
- Forgetting temperature correction for unheated outdoor enclosures.
- Too many cells: equalize voltage exceeds equipment max (e.g., 140 VDC on a 125 VDC system).
- Charger sized only for continuous load - no recharge capacity.
- VRLA placed in hot cabinets without derating life; no ohmic trending.
- Missing battery disconnect and overcurrent near the battery; no ground-fault detection on ungrounded DC systems.
- Kt values taken from a different end voltage or a different cell family than the one selected.
- Aging factor omitted because the battery is new - capacity at end of life is what must meet the duty.
- Capacity test results not temperature-corrected; good batteries condemned (or bad ones passed).
- No ventilation calculation for VRLA 'sealed' batteries - they still vent hydrogen on overcharge/failure.

## Output template
```markdown
# DC Battery Sizing - <System>
**Nominal:** ... VDC | **Chemistry:** ... | **Duration:** ... h | **Min temp:** ... F
## Load profile
| Period | Load (A) | Duration (min) | Notes |
## Voltage window & cell count (Vmax, Vmin, cells, end V/cell)
## IEEE 485 calculation
| Section | Sum (A_P - A_(P-1)) x Kt | F_S (Ah) |
## Correction factors (T, M, A) & selected cell
## Charger sizing
## Room: ventilation (H2), containment, safety, NEC 480 items
## Maintenance & test plan (IEEE 450/1188)
```

## Standards referenced
IEEE 485 (sizing lead-acid), IEEE 1115 (sizing Ni-Cd), IEEE 450 (VLA maintenance/testing), IEEE 1188 (VRLA maintenance/testing), IEEE 484, IEEE 1187, IEEE 1106, IEEE 946 (DC auxiliary systems for generating stations), IEEE 1635 / ASHRAE Guideline 21 (battery ventilation), NFPA 70 Article 480, NFPA 70E Article 320, NFPA 855, International Fire Code Section 1207, OSHA 1910.151(c).

## Worked example
Substation 125 VDC, 8 h, VLA, 60 cells; window 105-140 VDC -> 140/60 = 2.33 V/cell equalize OK; 105/60 = 1.75 V/cell end voltage.
Profile: P1 0-1 min 120 A (trip coils + continuous); P2 1-479 min 20 A; P3 479-480 min 60 A (breaker closing + continuous).
Kt to 1.75 V from the C&D KCR-9 ratings (330 Ah; 1 min 412 A, 4 h 71 A, 8 h 41 A): 1 min 330/412 = 0.801; 480 min 330/41 = 8.049; 240 min 330/71 = 4.648; interpolated 479 min 8.035, 478 min 8.020.
- Section 1: 120 x 0.801 = 96.1 Ah.
- Section 2: 120 x 8.035 + (20 - 120) x 8.020 = 964.2 - 802.0 = 162.2 Ah.
- Section 3: 120 x 8.049 - 100 x 8.035 + (60 - 20) x 0.801 = 965.9 - 803.5 + 32.0 = 194.4 Ah (governs).
- Corrections: 60 F room T = 1.11, M = 1.10, A = 1.25 -> 194.4 x 1.526 = 296.7 Ah -> KCR-9 (330 Ah) confirmed (KCR-7 at 250 Ah is too small). 1-minute check: 120 A << 412 A.
- Charger: Ah removed = 120/60 + 20 x 478/60 + 60/60 = 162.3 Ah; 12 h recharge: 1.1 x 162.3 / 12 + 20 = 34.9 A -> 50 A charger.

### Worked example 2 - Ventilation and test review for the same bank
- Worst case (charger failed at full output into a charged battery): 50 A x 60 cells x 0.0148 ft3/Ah = 44.4 ft3/h H2 = 0.74 cfm. To hold 1%: Q = 0.74 / 0.01 = 74 cfm continuous exhaust. Room 12 x 25 ft = 300 ft2 -> the prescriptive 1 cfm/ft2 path would need 300 cfm; the calculated path (74 cfm, with ventilation-failure alarm) is far smaller.
- 48 VDC sister system (window 42-56 V): 24 lead-acid cells -> 56/24 = 2.33 V/cell equalize OK; 42/24 = 1.75 V/cell end voltage.
- Capacity test of the KCR-9 at the 8 h rate (41 A) reached 1.75 V/cell at 432 min: 432/480 = 90% before temperature correction -> at the IEEE 450 degradation threshold; move to annual testing and plan replacement budget (replace at 80%).
