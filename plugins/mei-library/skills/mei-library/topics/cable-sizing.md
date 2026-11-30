---
name: cable-sizing
description: Sizes LV and MV power cables by ampacity (NEC 310.16 / 311, Neher-McGrath), derating for ambient, bundling, rooftop and duct banks, terminal temperature, voltage drop, short-circuit withstand, parallel sets, conduit fill and pulling limits. Use when asked to "size a cable", "what wire size for X amps", "calculate voltage drop", "derate conductors", "check conduit fill", "size parallel feeders", "check cable short-circuit withstand" or "compare copper vs aluminum".
---
# Cable Sizing

Task templates: [tasks/cable-sizing.md](../tasks/cable-sizing.md)

## When to use
- Selecting conductor size for branch circuits, feeders, services and MV feeders.
- Applying ambient, bundling, rooftop and duct bank corrections.
- Checking voltage drop for long runs, motors, EV chargers, PV strings.
- Verifying conductor and shield short-circuit withstand.
- Comparing copper vs aluminum, parallel sets, raceway fill and pull tension.

## Inputs to ask for (if missing)
1. Load current (or kVA/hp), voltage, phases, power factor, continuous or not.
2. OCPD type and rating (or let the skill choose).
3. Conductor material and insulation (THHN/THWN-2, XHHW-2, MC, MV-90 EPR/XLPE), voltage class.
4. Installation: raceway type, cable tray, direct burial, duct bank, free air; number of current-carrying conductors together.
5. Ambient temperature (and rooftop exposure), soil thermal resistivity (rho) for buried cables.
6. One-way length; allowed voltage drop.
7. Available fault current and clearing time (for withstand).

## Method
### Step 1 - Design current
- I = P / (1.732 V PF) 3ph ; I = P / (V PF) 1ph ; motors use NEC FLC tables.
- Required ampacity = 1.25 x continuous + non-continuous (210.19, 215.2, 230.42); motors 1.25 x FLC (430.22); EVSE 1.25 (625.41); PV 1.25 x 1.25 Isc for source circuits (690.8).

### Step 2 - Base ampacity and terminal limit
- LV: NEC Table 310.16 (raceway/cable, <= 3 CCC, 30 C); 310.17 free air; 310.14(B) engineering supervision (Neher-McGrath, Annex B).
- Termination 110.14(C): <= 100 A or 14-1 AWG -> 60 C column unless equipment rated 75 C (most modern gear); > 100 A -> 75 C.
- MV: NEC 311.60 tables (2023) for 2001-35,000 V; duct bank tables assume rho = 90 C-cm/W, 100% LF, 20 C earth.

Table 310.16, copper (A):

| Size | 60 C | 75 C | 90 C | Size | 60 C | 75 C | 90 C |
|---|---|---|---|---|---|---|---|
| 14 | 15 | 20 | 25 | 2/0 | 145 | 175 | 195 |
| 12 | 20 | 25 | 30 | 3/0 | 165 | 200 | 225 |
| 10 | 30 | 35 | 40 | 4/0 | 195 | 230 | 260 |
| 8 | 40 | 50 | 55 | 250 | 215 | 255 | 290 |
| 6 | 55 | 65 | 75 | 300 | 240 | 285 | 320 |
| 4 | 70 | 85 | 95 | 350 | 260 | 310 | 350 |
| 3 | 85 | 100 | 115 | 400 | 280 | 335 | 380 |
| 2 | 95 | 115 | 130 | 500 | 320 | 380 | 430 |
| 1 | 110 | 130 | 145 | 600 | 350 | 420 | 475 |
| 1/0 | 125 | 150 | 170 | 750 | 400 | 475 | 535 |
(14/12/10 AWG copper remain limited to 15/20/30 A OCPD by 240.4(D). 3 AWG at 90 C was 110 A in NEC 2017 and earlier.)

Aluminum Table 310.16 at 75 C (A): 2 AWG 90; 1/0 120; 2/0 135; 3/0 155; 4/0 180; 250 205; 350 250; 500 310; 600 340; 750 385.

### Step 3 - Derating
Ambient correction (Table 310.15(B)(1), 30 C base):

| Ambient C (F) | 75 C insulation | 90 C insulation |
|---|---|---|
| 21-25 (70-77) | 1.05 | 1.04 |
| 26-30 (79-86) | 1.00 | 1.00 |
| 31-35 (87-95) | 0.94 | 0.96 |
| 36-40 (96-104) | 0.88 | 0.91 |
| 41-45 (105-113) | 0.82 | 0.87 |
| 46-50 (114-122) | 0.75 | 0.82 |
| 51-55 (123-131) | 0.67 | 0.76 |
| 56-60 (132-140) | 0.58 | 0.71 |

Bundling (Table 310.15(C)(1)): 4-6 CCC 0.80; 7-9 0.70; 10-20 0.50; 21-30 0.45; 31-40 0.40; 41+ 0.35.
- Bundling does not apply to nipples <= 24 in, or to underground conduits separated per 310.15(C)(1) exceptions; for cable tray use Article 392 rules instead.
- Rooftop: raceways or cables less than 7/8 in above the roof in direct sunlight - add 33 C (60 F) to ambient (310.15(B)(2)); XHHW-2 exempt.
- Neutral counts as CCC if it carries harmonic currents on 4-wire wye with major nonlinear load (310.15(E)); EGCs never count.
- Derating may start from the 90 C column, but final result <= terminal-temperature ampacity.

### Step 4 - Voltage drop
- Approx: VD = k x K x I x L / CM, k = 2 (1ph) or 1.732 (3ph), K = 12.9 Cu / 21.2 Al.
- AC precise: VD = k x I x L x (R cos phi + X sin phi) / 1000, R and X in ohm/1000 ft from NEC Chapter 9 Table 9 (k = 2 for 1ph, 1.732 for 3ph).
- Targets: 3% feeder or branch, 5% total (NEC informational notes); motors starting <= 15% at terminals; fire pump 695.7 (5% running at motor, 15% starting at controller).
- Circular mils (Table 8): 12 AWG 6,530; 10 AWG 10,380; 8 AWG 16,510; 6 AWG 26,240; 4 AWG 41,740; 2 AWG 66,360; 1/0 105,600; 2/0 133,100; 3/0 167,800; 4/0 211,600.

Chapter 9 Table 9 excerpt, copper, 75 C, ohm/1000 ft (R in PVC / steel; X_L in PVC / steel):

| Size | R PVC | R steel | X PVC | X steel |
|---|---|---|---|---|
| 6 AWG | 0.49 | 0.49 | 0.051 | 0.064 |
| 2 AWG | 0.19 | 0.20 | 0.045 | 0.057 |
| 1/0 | 0.12 | 0.12 | 0.044 | 0.055 |
| 4/0 | 0.062 | 0.063 | 0.041 | 0.051 |
| 250 | 0.052 | 0.054 | 0.041 | 0.052 |
| 350 | 0.038 | 0.039 | 0.040 | 0.050 |
| 400 | 0.033 | 0.035 | 0.040 | 0.049 |
| 500 | 0.027 | 0.029 | 0.039 | 0.048 |

### Step 5 - Short-circuit withstand
- ICEA P-32-382 (copper): (I/A)^2 x t = 0.0297 x log10((T2 + 234)/(T1 + 234)); aluminum: 0.0125 with 228.
- I amps, A circular mils, t seconds; T1 = 75/90 C operating, T2 = 150 C (thermoplastic) / 250 C (XLPE/EPR).
- Rearranged: A_min = I x sqrt(t) / sqrt(0.0297 x log10((T2+234)/(T1+234))). Copper shortcuts: XLPE/EPR 90 -> 250 C: A_min = 13.9 x I x sqrt(t); thermoplastic 75 -> 150 C: A_min = 18.9 x I x sqrt(t) (A_min in cmil, I in A).
- MV shields: check SLG fault current vs shield area (tape or wire), solidly grounded systems especially (ICEA P-45-482).
- EGC: Table 250.122 minimum; verify withstand when large faults and slow clearing (250.4(A)(5) effective path).

### Step 6 - Parallel sets, raceway and pulling
- Parallel 1/0 AWG and larger, same length/material/size/insulation/termination; each raceway holds all phases + neutral + EGC (310.10(G), 300.20).
- EGC in each parallel raceway sized from the OCPD (250.122(F)).
- Fill: Chapter 9 Table 1 - 53% / 31% / 40%; conductor areas Table 5, conduit areas Table 4.
- THHN area (in2): 12 0.0133; 10 0.0211; 8 0.0366; 6 0.0507; 4 0.0824; 2 0.1158; 1/0 0.1855; 3/0 0.2679; 4/0 0.3237; 250 0.3970; 350 0.5242; 500 0.7073.
- EMT 40% fill area (in2): 1 0.346; 1-1/4 0.598; 1-1/2 0.814; 2 1.342; 2-1/2 2.343; 3 3.538; 3-1/2 4.618; 4 5.901.
- Pulling tension Cu 0.008 lb/cmil per conductor (Al 0.006); sidewall pressure <= 500-1000 lb/ft per manufacturer; avoid jam ratio 2.8-3.2 for 3 single conductors.

### Step 7 - Selection logic
1. Required ampacity -> smallest size meeting it after derating and terminal limit.
2. Check OCPD protects conductor (240.4); next-size-up only <= 800 A.
3. Upsize for voltage drop if needed; upsize EGC proportionally (250.122(B)).
4. Check SC withstand; check raceway fill and pull.
5. Compare Cu vs Al (Al ~1.6x area for same ampacity, AA-8000 alloy, lugs rated AL9CU).

### Step 8 - Common Cu/Al equivalents at 75 C (Table 310.16)
| Copper | Ampacity | Aluminum equivalent | Ampacity |
|---|---|---|---|
| 6 AWG | 65 | 4 AWG | 65 |
| 3 AWG | 100 | 1 AWG | 100 |
| 1/0 | 150 | 3/0 | 155 |
| 3/0 | 200 | 250 kcmil | 205 |
| 4/0 | 230 | 300 kcmil | 230 |
| 250 kcmil | 255 | 400 kcmil | 270 |
| 350 kcmil | 310 | 500 kcmil | 310 |
| 500 kcmil | 380 | 750 kcmil | 385 |
- Larger Al sizes need bigger conduit and lugs; confirm termination range and conduit fill before value-engineering.

### Step 9 - Special circuits
- Motors: 125% FLC; VFD input 125% of drive input current; multi-motor 430.24.
- Transformer secondaries: tap rules 240.21(C) (10 ft / 25 ft).
- PV: 690.8(A)-(B) 156% of Isc for source circuits; EVSE 125% continuous; fire pump per 695.6 (locked-rotor tolerant).
- Feeder taps 240.21(B): 10 ft rule (tap >= 1/10 of OCPD) and 25 ft rule (tap >= 1/3 of OCPD).
- Dwelling services/feeders: 310.12 permits 83% of the service rating (e.g. 200 A service -> conductor rated >= 166 A: 2/0 Cu or 4/0 Al at 75 C).

## Checks & common mistakes
- Applying derating to the 75 C ampacity and forgetting 90 C base is allowed (or vice versa: ending above terminal limit).
- Counting EGC or switch legs that never carry current simultaneously as CCC.
- Voltage drop computed with one-way length but factor 1 instead of 2 for single-phase.
- Using 310.16 for direct-buried MV cable instead of 311.60 / Neher-McGrath.
- Parallel conductors of unequal length (unequal current sharing).
- Not upsizing EGC with phase conductors.
- Ignoring duct bank mutual heating (inner ducts run hottest).
- Using Table 8 DC resistance for 250 kcmil+ feeders at low PF - skin and proximity effect and reactance matter; use Table 9.
- Mixing Table 9 R (PVC) with steel conduit runs - steel adds reactance and AC resistance.

## Output template
```markdown
# Cable Sizing - <Circuit tag>
**Load:** <A/kVA, V, ph, PF> | **OCPD:** <A> | **Install:** <method> | **Ambient:** <C/F>
## Ampacity
| Step | Value | Reference |
| Required ampacity | | 210.19/215.2/430.22 |
| Base ampacity (size, column) | | 310.16 |
| Ambient factor | | 310.15(B)(1) |
| Bundling factor | | 310.15(C)(1) |
| Derated ampacity / terminal limit | | 110.14(C) |
## Voltage drop
| Length | R, X | PF | VD V | VD % | Limit |
## Short-circuit withstand
## Raceway fill & pulling
## Result: <sets x size material insulation + EGC in conduit>
```

## Standards referenced
NFPA 70 Articles 110.14(C), 240.4, 250.122, 300.20, 310, 311, 392 (cable tray), Chapter 9 Tables 1, 4, 5, 8, 9; ICEA P-32-382, P-45-482, ICEA S-93-639/S-94-649; IEEE 835 (ampacity tables); Neher-McGrath (AIEE 1957); IEEE 1185 (installation); UL 44, UL 83.

## Worked example
Feeder 3ph 480 V, 180 A continuous, 9 CCC in one raceway (three circuits), 40 C ambient, 400 ft, THHN Cu, PF 0.9.
- Required ampacity = 1.25 x 180 = 225 A (OCPD 225 A).
- Derating from 90 C column: 0.91 (40 C) x 0.70 (7-9 CCC) = 0.637 -> need 225/0.637 = 353 A at 90 C -> 400 kcmil (380 A, 90 C) gives 380 x 0.637 = 242 A; check 75 C limit 335 A -> OK, 242 A >= 225 A.
- VD at 180 A: 400 kcmil Cu in steel conduit R 0.035, X 0.049 ohm/kft (Table 9) -> Z_eff = 0.035 x 0.9 + 0.049 x 0.436 = 0.0529 -> VD = 1.732 x 180 x 400 x 0.0529 / 1000 = 6.6 V = 1.37% -> OK.
- EGC (225 A) = 4 AWG Cu. Better design: split into three raceways (3 CCC each), then 4/0 Cu (260 A x 0.91 = 237 A at 90 C; 75 C limit 230 A) works -> saves copper.

### Worked example 2 - EV charger branch circuit
48 A continuous Level 2 EVSE, 240 V 1ph, 200 ft one-way, Cu THWN-2 in PVC, 30 C.
- OCPD = 1.25 x 48 = 60 A; conductor >= 60 A -> 6 AWG Cu (65 A at 75 C, terminals 75 C rated).
- VD = 2 x 12.9 x 48 x 200 / 26,240 = 9.4 V = 3.9% -> exceeds 3%; 4 AWG: 5.9 V = 2.5% -> OK.
- EGC: 60 A -> 10 AWG (10,380 cmil) x (41,740 / 26,240) = 16,510 cmil -> 8 AWG Cu (250.122(B)).
- Result: 60 A 2P breaker, 2 x 4 AWG + 1 x 8 AWG EGC Cu.
