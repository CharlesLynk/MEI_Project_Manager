---
name: grounding
description: Designs grounding and bonding systems - NEC Article 250 (grounding electrode system, GEC, EGC, bonding jumpers, separately derived systems), building and electrode resistance, soil resistivity (Wenner), substation ground grids per IEEE 80 (touch/step voltage, GPR, grid resistance, conductor sizing), and system grounding methods. Use when asked to "size a GEC or EGC", "design a ground grid", "check touch and step voltage", "interpret a Wenner soil test", "calculate ground rod resistance", "ground a transformer secondary" or "fix a neutral-ground bonding problem".
---
# Grounding

Task templates: [tasks/grounding.md](../tasks/grounding.md)

## When to use
- Building services and separately derived systems (transformers, generators) per NEC 250.
- Substation and switchyard ground grids (IEEE 80) and safety evaluation.
- Soil resistivity testing interpretation and electrode design (rods, rings, Ufer).
- Troubleshooting objectionable neutral current, stray voltage, ground loops, noise.
- Telecom/data center bonding (TIA-607, IEEE 1100) and lightning protection interface (NFPA 780).

## Inputs to ask for (if missing)
1. System type: service, separately derived system, substation; voltage, system grounding method.
2. Service/derived conductor size (for 250.66 / 250.102) and OCPD ratings (for 250.122).
3. Available electrodes: metal water pipe, building steel, concrete-encased (rebar), ground ring, rods.
4. Soil resistivity data (Wenner spacings and readings), seasonal moisture, frost depth.
5. For IEEE 80: max ground fault current, split factor Sf, decremental factor, fault clearing time, grid area, surface layer (crushed rock) resistivity and thickness.
6. Utility/owner resistance target (e.g. <= 5 ohms substation, <= 25 ohms single rod, data center <= 1-5 ohms).

## Method
### Step 1 - System grounding and bonding (NEC 250)
- Service: main bonding jumper at service equipment only (250.24, 250.28); no neutral-ground bond downstream (250.142(B)).
- Separately derived systems (250.30): one system bonding jumper (at source or first disconnect), supply-side bonding jumper, GEC to nearest effective electrode (structural steel or water pipe within 5 ft of entry).
- Generators: 4-pole transfer switch when the generator neutral is bonded (SDS); 3-pole when not separately derived.
- Effective ground-fault current path (250.4(A)(5)): earth is never the fault return path.

### Step 2 - Grounding electrode system (250.50-250.53)
- Bond all present: underground metal water pipe (>= 10 ft in earth), building steel, concrete-encased electrode (>= 20 ft of 1/2 in rebar or 4 AWG Cu), ground ring (>= 20 ft of 2 AWG Cu, >= 30 in deep), rods/plates.
- Rod: >= 8 ft in contact with soil (250.52(A)(5)), 5/8 in min (1/2 in if listed stainless/listed); single rod needs supplemental electrode unless <= 25 ohms (250.53(A)(2)); rods >= 6 ft apart.
- Water pipe requires supplemental electrode (250.53(D)(2)).
- Plate electrode: >= 2 ft2 exposed, >= 30 in deep (250.52(A)(7), 250.53(H)).

### Step 3 - Conductor sizing
GEC, Table 250.66 (copper, based on largest service conductor or equivalent area):

| Service conductor (Cu) | Service conductor (Al) | GEC Cu | GEC Al |
|---|---|---|---|
| 2 AWG or smaller | 1/0 or smaller | 8 AWG | 6 AWG |
| 1 or 1/0 | 2/0 or 3/0 | 6 AWG | 4 AWG |
| 2/0 or 3/0 | 4/0 or 250 | 4 AWG | 2 AWG |
| Over 3/0 to 350 kcmil | Over 250 to 500 | 2 AWG | 1/0 |
| Over 350 to 600 kcmil | Over 500 to 900 | 1/0 | 3/0 |
| Over 600 to 1100 kcmil | Over 900 to 1750 | 2/0 | 4/0 |
| Over 1100 kcmil | Over 1750 | 3/0 | 250 kcmil |
- GEC to rods only: not required larger than 6 AWG Cu (250.66(A)); to concrete-encased: 4 AWG Cu (250.66(B)); ground ring: not larger than ring conductor.
- Main/system/supply-side bonding jumpers: Table 250.102(C)(1) (same breakpoints; > 1100 kcmil Cu use 12.5% of phase area).
- EGC: Table 250.122 by OCPD (Cu). Upsize proportionally with phase conductors (250.122(B)).

| OCPD (A) | EGC Cu | OCPD (A) | EGC Cu |
|---|---|---|---|
| 15 | 14 | 400 | 3 |
| 20 | 12 | 500 | 2 |
| 60 | 10 | 600 | 1 |
| 100 | 8 | 800 | 1/0 |
| 200 | 6 | 1000 | 2/0 |
| 300 | 4 | 1200 | 3/0 |
| 2000 | 250 kcmil | 4000 | 500 kcmil |
- Parallel runs: full-size EGC from Table 250.122 in each raceway (250.122(F)); not required larger than the phase conductors (250.122(A)).

### Step 4 - Soil resistivity and electrode resistance
- Wenner 4-pin (IEEE 81): rho = 2 pi a R (a = pin spacing, consistent units; ohm-m with a in m). Test several spacings (e.g. 5, 10, 20, 40, 80 ft) and two perpendicular traverses; fit two-layer model.
- Single rod (Dwight): R = rho / (2 pi L) x [ln(4L / a) - 1] (L length, a radius, m).
- Typical: 10 ft x 5/8 in rod in 100 ohm-m soil ~ 33 ohms; doubling length cuts R ~40-45%.
- Multiple rods: spacing >= rod length to limit mutual resistance; n rods give less than R/n.
- Fall-of-potential test: current probe >= 5-10 x electrode diagonal; potential probe at 61.8%.

### Step 5 - Substation grid (IEEE 80-2013)
1. Tolerable limits (50 kg person; use 70 kg where justified):
   - E_touch50 = (1000 + 1.5 Cs rho_s) x 0.116 / sqrt(t_s)
   - E_step50 = (1000 + 6 Cs rho_s) x 0.116 / sqrt(t_s)  (70 kg: 0.157)
   - Cs ~ 1 - 0.09 (1 - rho/rho_s) / (2 h_s + 0.09) (h_s surface layer thickness, m).
2. Grid conductor: A_kcmil = I_kA x K_f x sqrt(t_c); K_f = 7.00 annealed soft-drawn Cu (IEEE 80 Table 2, Ta 40 C); mechanical minimum commonly 2/0-4/0 Cu.
3. Grid resistance (Sverak): R_g = rho [1/L_T + (1/sqrt(20A)) (1 + 1/(1 + h sqrt(20/A)))].
4. Max grid current I_G = D_f x S_f x 3I_0; GPR = I_G x R_g. If GPR < E_touch, design is safe (with checks).
5. Otherwise compute mesh voltage E_m = rho K_m K_i I_G / L_M and step voltage E_s = rho K_s K_i I_G / L_S; compare with limits; refine spacing, add rods/perimeter, increase surface layer.
6. Fence grounding, transferred potentials (communications, pipes), gate swing area.

IEEE 80 geometry factors (D spacing, d conductor diameter, h depth, all m):
- n = n_a x n_b x n_c x n_d; n_a = 2 L_C / L_p; n_b = sqrt(L_p / (4 sqrt(A))); n_c = n_d = 1 for rectangular grids.
- K_i = 0.644 + 0.148 n.
- K_m = (1/2pi) [ln(D^2/(16 h d) + (D + 2h)^2/(8 D d) - h/(4d)) + (K_ii/K_h) ln(8/(pi (2n - 1)))]; K_h = sqrt(1 + h/1 m); K_ii = 1 with rods on the perimeter/corners, else 1/(2n)^(2/n).
- K_s = (1/pi) [1/(2h) + 1/(D + h) + (1/D)(1 - 0.5^(n-2))].
- L_M = L_C (no rods) or L_C + [1.55 + 1.22 (L_r / sqrt(L_x^2 + L_y^2))] L_R with perimeter rods; L_S = 0.75 L_C + 0.85 L_R.

Decrement factor D_f = sqrt(1 + (T_a/t_f)(1 - e^(-2 t_f / T_a))), T_a = X/(omega R):

| t_f (s) | X/R 10 | X/R 20 | X/R 30 | X/R 40 |
|---|---|---|---|---|
| 0.05 | 1.232 | 1.378 | 1.462 | 1.515 |
| 0.10 | 1.125 | 1.232 | 1.316 | 1.378 |
| 0.25 | 1.052 | 1.101 | 1.148 | 1.192 |
| 0.50 | 1.026 | 1.052 | 1.077 | 1.101 |
| 1.00 | 1.013 | 1.026 | 1.039 | 1.052 |
- Split factor S_f: fraction of 3I_0 that flows through the grid to remote earth; overhead shield wires and cable sheaths return the rest (often 0.2-0.7); 1.0 is conservative.

### Step 6 - Special systems
- High-resistance grounding: resistor current >= total system charging current (I_R >= 3 I_C0, where I_C0 is the per-phase charging current); alarm on first fault.
- Data centers/telecom: TMGB/TGB busbars (ANSI/TIA-607-D), mesh-BN (IEEE 1100), equipotential bonding.
- Lightning: NFPA 780 down conductors bonded to grounding electrode system (250.106).
- Pools 680.26 equipotential bonding; health care 517.13 redundant grounding.

### Step 7 - Typical soil resistivity (screening only - always test)
| Soil | rho (ohm-m) |
|---|---|
| Wet organic / clay | 10-50 |
| Moist loam | 50-200 |
| Sand and gravel | 200-1,000 |
| Dry sand / rock | 1,000-10,000+ |
Improvement options: deeper (sectional) rods to reach wet layers, ground rings, chemical rods / bentonite or conductive concrete backfill, counterpoise.

### Step 8 - Troubleshooting stray current
- Measure neutral-to-ground voltage at panels (< ~2 V typical under load) and EGC current with clamp meter (should be ~0).
- Find downstream N-G bonds, shared neutrals, miswired receptacles, multiple bonded generators.
- Net-current clamp test: clamp all phase + neutral conductors together; any reading is current returning on EGC, raceway or building steel.

## Checks & common mistakes
- Neutral bonded to ground at a subpanel -> objectionable current on EGCs and raceways.
- SDS with 3-pole transfer switch and bonded generator neutral (parallel neutral paths).
- Relying on a single rod (usually > 25 ohms) with no supplemental electrode.
- Using GEC table (250.66) for EGC sizing or vice versa.
- IEEE 80: ignoring surface layer derating, decrement factor, or split factor (overly conservative or unsafe).
- Not checking touch voltage outside the fence (fence 3 ft beyond grid edge without perimeter conductor).
- Soil test with short pin spacing only (misses deep layer).
- Using the 70 kg body-weight constant (0.157) for publicly accessible areas - use 50 kg unless justified.
- Grid conductor sized at t_c = relay time only - use backup clearing time for conductor sizing.

## Output template
```markdown
# Grounding Design - <Facility/Substation>
**System:** <V, grounding method> | **Soil:** <rho model> | **Code basis:** NEC 250 / IEEE 80
## Electrode system
| Electrode | Present | Bonded with | Size |
## Conductor sizing
| Conductor | Basis | Table | Size |
## Electrode/grid resistance
| Element | Formula | R (ohm) | Target |
## IEEE 80 safety (if substation)
| Item | Value | Limit | Status |
| Touch (mesh) V | | | |
| Step V | | | |
| GPR | | | |
## Drawings/details required
## Assumptions / open items
```

## Standards referenced
NFPA 70 Article 250 (Parts II-VI), 680.26, 517.13; IEEE 80-2013; IEEE 81 (soil and ground impedance measurement); IEEE 142 (Green Book) / IEEE 3003.1-3003.2; IEEE 1100 (Emerald Book); ANSI/TIA-607-D; NFPA 780; UL 467 (grounding connectors); IEEE 837 (exothermic/compression connections).

## Worked example
Substation grid 200 x 150 ft (61 x 45.7 m, A = 2,788 m2), rho = 100 ohm-m, 4 in crushed rock rho_s = 3,000 ohm-m (h_s = 0.1 m), t_s = 0.5 s, L_T = 1,830 m conductor, h = 0.5 m, I_G = 4 kA.
- Cs = 1 - 0.09 (1 - 100/3000)/(0.2 + 0.09) = 1 - 0.087/0.29 = 0.70.
- E_touch50 = (1000 + 1.5 x 0.70 x 3000) x 0.116 / 0.707 = 4,150 x 0.164 = 681 V; E_step50 = (1000 + 12,600) x 0.164 = 2,231 V.
- R_g = 100 [1/1830 + (1/236)(1 + 1/(1 + 0.5 x 0.0847))] = 100 [0.000546 + 0.00424 x 1.959] = 0.88 ohm.
- GPR = 4,000 x 0.88 = 3,540 V > 681 V -> compute mesh voltage E_m (example 2).
- Conductor: 20 kA, 0.5 s: A = 20 x 7.0 x 0.707 = 99 kcmil -> use 4/0 Cu (mechanical).

### Worked example 2 - Mesh and step voltage for the same grid
1,830 m laid as 15 conductors along the 61 m side and 20 along the 45.7 m side -> D ~ 3.24 m; 4/0 Cu, d = 0.0134 m; no ground rods.
- L_p = 213.4 m; n_a = 2 x 1830 / 213.4 = 17.15; n_b = 1.005 -> n = 17.24; K_i = 0.644 + 0.148 x 17.24 = 3.20.
- K_h = sqrt(1.5) = 1.225; K_ii = 1/(2n)^(2/n) = 0.663 -> K_m = 0.565.
- E_m = 100 x 0.565 x 3.20 x 4,000 / 1,830 = 395 V < 681 V -> touch OK.
- K_s = 0.502; L_S = 0.75 x 1,830 = 1,373 m -> E_s = 100 x 0.502 x 3.20 x 4,000 / 1,373 = 467 V < 2,231 V -> step OK.
- Adding 20 x 3 m perimeter rods (K_ii = 1, L_M = 1,926 m) lowers E_m to ~300 V - useful margin if rho or I_G increase.
