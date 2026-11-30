---
name: low-voltage-design
description: Designs low-voltage (up to 1000 V) distribution systems per NEC - load calculation, branch circuits, feeders, services, panelboards, overcurrent protection, conductor and EGC sizing, working space and one-line development. Use when asked to "design a 480/277 V distribution", "size a feeder", "size a service", "build a panel schedule", "do an NEC load calc", "pick a breaker and wire" or "lay out a one-line for a 208Y/120 V system".
---
# Low-Voltage Design

Task templates: [tasks/low-voltage-design.md](../tasks/low-voltage-design.md)

## When to use
- Developing the one-line and riser for a new LV system (service, switchboard, panelboards, transformers).
- Sizing branch circuits, feeders and services (conductor, OCPD, EGC, raceway).
- Producing panel schedules and load summaries with NEC demand factors.
- Checking an existing LV system for added load (tenant fit-out, EV chargers, HVAC upgrade).
- Selecting system voltage (480Y/277 V vs 208Y/120 V vs 240/120 V) and step-down transformer locations.

## Inputs to ask for (if missing)
1. Occupancy and code edition adopted by the AHJ (NEC 2020 / 2023 / 2026; local amendments).
2. Utility service voltage, available fault current at the service point, utility metering requirements.
3. Load list: lighting, receptacles, HVAC, motors (hp, voltage, phases), kitchen, EV, process, with continuous vs non-continuous status.
4. Building area (ft2) and use for Table 220.12 general lighting load when no fixture list exists.
5. Distances: service to each panel (one-way ft), routing method (conduit type, cable tray, direct burial).
6. Ambient conditions: rooftop runs, high-temperature spaces, number of current-carrying conductors bundled.
7. Owner standards: spare capacity (typically 20-25%), copper vs aluminum feeders, breaker brand, metering.

## Method
### Step 1 - Select system voltage
| Load profile | Typical choice |
|---|---|
| Large commercial / industrial, motors > ~5 hp, LED lighting | 480Y/277 V 3ph 4W, with dry-type step-downs to 208Y/120 V |
| Small commercial, mostly plug load | 208Y/120 V 3ph 4W |
| Single-family / small retail | 120/240 V 1ph 3W |
| Very long runs / large motors | 480 V (or MV distribution, see medium-high-voltage-design) |

### Step 2 - Load calculation (NEC Article 220; Article 120 in NEC 2026)
- General lighting (non-dwelling): Table 220.12 unit loads (2020/2023 values below) or the energy-code LPD route of 220.12(B) (requires a power monitoring system with alarm, no 220.42 demand factors, and the 125% continuous multiplier re-applied).
- Table 220.12 values already include the 125% continuous multiplier (table note) - do not multiply them by 1.25 again.
- Dwelling units: 3 VA/ft2 (220.14(J) in 2020; 220.41 in 2023), which includes general lighting and general-use receptacles.
- Receptacles: 180 VA per yoke (220.14(I)); non-dwelling demand 220.44 - first 10 kVA at 100%, remainder at 50%. Offices/banks with unknown receptacle count: larger of 180 VA/yoke or 1 VA/ft2 (220.14(K)).
- Motors: 125% of largest motor FLC plus sum of other FLCs (220.50, 430.24). Use Table 430.248/430.250 FLC, not nameplate.
- Continuous loads (>= 3 h): conductor and OCPD at 125% (210.19(A)(1), 210.20(A), 215.2(A)(1), 215.3, 230.42).
- Kitchen equipment demand 220.56; optional calc for existing buildings 220.87 (max demand data from 1 year, or 30-day recording, x 125%).
- 3-phase current: I = VA / (1.732 x V_LL); single-phase: I = VA / V.

Table 220.12 selected unit loads (NEC 2020/2023, VA/ft2, 125% included):

| Occupancy | VA/ft2 | Occupancy | VA/ft2 |
|---|---|---|---|
| Office | 1.3 | Retail | 1.9 |
| School/university | 1.5 | Hospital | 1.6 |
| Manufacturing facility | 2.2 | Warehouse | 1.2 |
| Restaurant | 1.5 | Parking garage | 0.1 |
| Religious facility | 2.2 | Hotel/motel (incl. apartment houses without cooking) | 1.7 |

Older editions (2017 and before) used much higher values (office 3.5, store 3, school 3) and a 0.25 VA/ft2 warehouse value; confirm the edition the AHJ enforces.

### Step 3 - Size the OCPD and conductors
1. OCPD >= 1.25 x continuous + 1.0 x non-continuous; round up to standard size (240.6(A)).
2. Conductor ampacity >= same value at the terminal temperature limit (110.14(C): circuits <= 100 A or 14-1 AWG use 60 C column unless equipment listed 75 C; > 100 A use 75 C).
3. Apply derating with the 90 C rating if insulation allows (THHN/XHHW-2): ambient correction Table 310.15(B)(1), bundling Table 310.15(C)(1).
4. Small conductor limits 240.4(D): 14 Cu 15 A, 12 Cu 20 A, 10 Cu 30 A.
5. Next-size-up rule 240.4(B) only for OCPD <= 800 A; above 800 A the conductor ampacity must be >= the OCPD rating (240.4(C)).
6. 100%-rated breakers (listed assemblies only) allow OCPD and conductor at 100% of continuous load - verify the whole assembly listing, not only the trip unit.

Standard OCPD ratings (240.6(A)): 15, 20, 25, 30, 35, 40, 45, 50, 60, 70, 80, 90, 100, 110, 125, 150, 175, 200, 225, 250, 300, 350, 400, 450, 500, 600, 700, 800, 1000, 1200, 1600, 2000, 2500, 3000, 4000, 5000, 6000 A; additional fuse ratings 1, 3, 6, 10 and 601 A.

Common Table 310.16 ampacities (copper, A):

| Size | 60 C | 75 C | 90 C |
|---|---|---|---|
| 12 AWG | 20 | 25 | 30 |
| 10 AWG | 30 | 35 | 40 |
| 8 AWG | 40 | 50 | 55 |
| 6 AWG | 55 | 65 | 75 |
| 4 AWG | 70 | 85 | 95 |
| 2 AWG | 95 | 115 | 130 |
| 1/0 | 125 | 150 | 170 |
| 3/0 | 165 | 200 | 225 |
| 4/0 | 195 | 230 | 260 |
| 250 kcmil | 215 | 255 | 290 |
| 350 kcmil | 260 | 310 | 350 |
| 500 kcmil | 320 | 380 | 430 |

### Step 4 - Voltage drop
- VD (1ph) = 2 K I L / CM ; VD (3ph) = 1.732 K I L / CM ; K = 12.9 ohm-cmil/ft Cu, 21.2 Al (DC approx.).
- For large conductors / low PF use effective Z from Chapter 9 Table 9: VD = 1.732 I L (R cos phi + X sin phi)/1000.
- Recommendation: 3% branch or feeder, 5% total (informational notes to 210.19(A) and 215.2(A)). Mandatory only where an adopted energy code (ASHRAE 90.1 8.4.1: 2% feeder / 3% branch in 2010-2016 editions, 5% combined from 2019) or 647.4(D)/695.7 apply.
- Compute VD at the actual (demand) load, not at the 125% design current.

### Step 5 - EGC, neutral and raceway
- EGC from Table 250.122 by OCPD rating; increase proportionally to CM when phase conductors are upsized for VD (250.122(B)).
- Neutral: size for max unbalanced load (220.61); count neutral as current-carrying when > 50% harmonic (nonlinear) load on 4-wire wye (310.15(E)).
- Conduit fill Chapter 9 Table 1: 53% (1 wire), 31% (2), 40% (3+).
- Parallel sets only 1/0 and larger, identical (310.10(G)).

Table 250.122 (Cu EGC by OCPD): 15 A 14; 20 A 12; 60 A 10; 100 A 8; 200 A 6; 300 A 4; 400 A 3; 500 A 2; 600 A 1; 800 A 1/0; 1000 A 2/0; 1200 A 3/0; 2000 A 250 kcmil; 4000 A 500 kcmil.

Conduit fill quick data - THHN area (Chapter 9 Table 5, in2): 12 AWG 0.0133; 10 0.0211; 8 0.0366; 6 0.0507; 4 0.0824; 2 0.1158; 1/0 0.1855; 3/0 0.2679; 4/0 0.3237; 250 0.3970; 350 0.5242; 500 0.7073. EMT 40% area (Table 4, in2): 3/4 0.213; 1 0.346; 1-1/4 0.598; 1-1/2 0.814; 2 1.342; 2-1/2 2.343; 3 3.538; 3-1/2 4.618; 4 5.901.

### Step 6 - Equipment and short-circuit rating
- Every device: interrupting rating >= available fault current (110.9); equipment SCCR (110.10); series ratings only per 240.86 (tested combinations, labeled).
- Mark available fault current at service equipment (110.24).
- Working space depth, Table 110.26(A)(1) (conditions 1/2/3): 0-150 V to ground 3/3/3 ft; 151-600 V 3/3.5/4 ft; 601-1000 V 3/4/5 ft. Width >= 30 in or equipment width; height 6.5 ft; two entrances for >= 1200 A equipment > 6 ft wide (110.26(C)(2)).
- Ground-fault protection of equipment for >= 1000 A services/feeders on solidly grounded wye > 150 V to ground (230.95, 215.10); arc energy reduction for breakers rated or adjustable to >= 1200 A (240.87).

### Step 7 - Step-down transformers (450.3(B), 240.21(C))
| Protection scheme | Primary max | Secondary max |
|---|---|---|
| Primary only, I_pri >= 9 A | 125% (next size up allowed) | - |
| Primary only, 2-9 A | 167% | - |
| Primary and secondary | 250% | 125% (I_sec >= 9 A, next size up allowed); 167% (< 9 A) |
- Primary-only protection does not protect secondary conductors of 3-phase delta-wye units: use a secondary OCPD and a 240.21(C) tap rule (10 ft: conductor ampacity >= secondary OCPD; 25 ft: >= 1/3 of primary OCPD x voltage ratio).
- Bond the separately derived system per 250.30: one system bonding jumper, GEC sized from Table 250.66 on the secondary conductor size.

### Step 8 - Assemble deliverables
- One-line: service, main, distribution, transformers (kVA, %Z), feeders (sets x size, conduit), panels (bus, main, AIC).
- Panel schedules: circuit, load VA, phase balance (target imbalance < 10%), demand totals, spare spaces (>= 20%).
- Feeder schedule with ampacity, derating and VD columns.

## Checks & common mistakes
- Using 90 C ampacity at a 75 C terminal - final ampacity must respect 110.14(C).
- Forgetting the 125% continuous multiplier on both OCPD and conductor (unless 100%-rated breaker assembly).
- Applying 1.25 on top of Table 220.12 unit loads (2020+ values already include it) - oversized services.
- Mixing NEC editions: 2017 Table 220.12 values with 2020+ section numbers, or vice versa.
- Derating not applied for > 3 current-carrying conductors or rooftop conduit (310.15(B)(2)).
- EGC not upsized when phase conductors were upsized for voltage drop.
- Step-down transformer secondary conductor and OCPD per 240.21(C) and 450.3(B) missed.
- Panel AIC rating below available fault current after the utility upgrades its transformer.
- Single-phase loads piled on one phase - check phase balance on every panel.
- Using nameplate FLA instead of NEC table FLC for motor feeder sizing.
- Next-size-up rule used above 800 A, or on a conductor feeding multi-outlet receptacle circuits (240.4(B)(1)).
- Working space measured at 3 ft for 480 V switchboards with grounded walls opposite (condition 2 = 3.5 ft).

## Output template
```markdown
# LV Distribution Design - <Project>
**Code:** NEC <edition> | **Service:** <V, ph, A> | **Available fault:** <kA> | **AHJ:** ...
## Load summary
| Panel | Connected kVA | Demand kVA | Continuous kVA | Design A | Notes |
## Feeder schedule
| Feeder | From-To | OCPD | Sets x Size | Insul | Ampacity (derated) | EGC | Conduit | L (ft) | VD % |
## Transformers
| Tag | kVA | Pri/Sec V | %Z | Pri OCPD | Sec OCPD | Sec conductors | Tap rule | SBJ/GEC |
## Equipment ratings
| Equipment | Bus A | Main | AIC/SCCR | Available kA | OK? |
## Panel schedules (attached)
## Code checks (110.14(C), 210.19, 215.2, 240.4, 250.122, 110.26, 450.3)
## Assumptions / open items
```

## Standards referenced
NFPA 70 (NEC) Articles 110, 210, 215, 220 (120 in 2026), 230, 240, 250, 310, 408, 430, 450; Chapter 9 Tables 1, 4, 5, 8, 9; ANSI C84.1 (voltage ranges); UL 67 (panelboards), UL 891 (switchboards), UL 489 (MCCBs); IEEE 3001.2 (load estimating), IEEE 241 (commercial buildings, legacy Gray Book); ASHRAE 90.1 (voltage drop limits where adopted).

## Worked example
Feeder to a 208Y/120 V panel: 48 kVA continuous + 20 kVA non-continuous, 3ph, 150 ft, copper THHN in EMT, 30 C ambient.
- Design current = (1.25 x 48,000 + 20,000) / (1.732 x 208) = 80,000 / 360.3 = 222 A -> OCPD 225 A.
- Conductor at 75 C >= 222 A: 4/0 Cu (230 A). Neutral serves mostly linear loads -> 3 CCC, no bundling derating.
- VD at actual load (68 kVA -> 189 A): 1.732 x 12.9 x 189 x 150 / 211,600 = 3.0 V = 1.44% -> OK (< 3%).
- EGC Table 250.122 for 225 A OCPD (300 A row): 4 AWG Cu.
- Fill: 4 x 0.3237 + 0.0824 = 1.377 in2 > 2 in EMT 40% (1.342) -> 2-1/2 in EMT (2.343 in2, 24% fill).
- Result: 225 A, 3P breaker; 4 x 4/0 Cu + 1 x 4 Cu EGC in 2-1/2 in EMT.

### Worked example 2 - 45 kVA step-down transformer
480 V delta to 208Y/120 V, 45 kVA, primary and secondary protection, secondary panel 5 ft away.
- Primary FLA = 45,000 / (1.732 x 480) = 54.1 A; primary OCPD with secondary protection <= 250% (135 A), but 125% = 67.7 A -> 70 A breaker is enough and protects primary conductors.
- Primary conductors: 6 AWG Cu (65 A at 75 C) on a 70 A breaker is allowed by 240.4(B); 4 AWG gives margin if terminals are 60 C.
- Secondary FLA = 45,000 / (1.732 x 208) = 124.9 A; 125% = 156 A -> 150 A or (next size up) 175 A main; choose 150 A to match a 150 A panel.
- Secondary conductors (10 ft tap rule, 240.21(C)(2)): ampacity >= 150 A -> 1/0 Cu (150 A at 75 C).
- System bonding jumper and GEC from Table 250.66 for 1/0 Cu: 6 AWG Cu; supply-side bonding jumper 6 AWG Cu (Table 250.102(C)(1)).
