---
name: medium-high-voltage-design
description: Designs medium- and high-voltage distribution (1 kV to 69 kV and up) - system configuration, voltage level selection, MV switchgear, transformers, MV cable and insulation level, BIL and surge arresters, system grounding and NEC/IEEE clearances. Use when asked to "design a 13.8 kV distribution", "pick a primary selective or ring scheme", "select MV switchgear", "choose cable insulation level 100% or 133%", "size a 15 kV feeder", "coordinate BIL and arresters" or "plan a customer-owned substation".
---
# Medium/High-Voltage Design

Task templates: [tasks/medium-high-voltage-design.md](../tasks/medium-high-voltage-design.md)

## When to use
- Campus, plant, data center or hospital with customer-owned MV distribution.
- Choosing between radial, primary-selective, secondary-selective, loop or ring-bus schemes.
- Specifying MV switchgear (metal-clad vs metal-enclosed), MV cable, transformers, arresters.
- Utility interconnection at 4.16-34.5 kV primary service or 69-138 kV transmission service.
- Upgrading capacity or reliability of an existing MV system.

## Inputs to ask for (if missing)
1. Utility supply: voltage, available 3ph and SLG fault MVA/kA and X/R, number of feeds, utility protection requirements.
2. Total demand (MVA) now and at build-out, largest motor, critical loads and reliability target (N, N+1, 2N).
3. Site layout: building locations, distances, duct bank vs overhead vs cable tray routes.
4. System grounding preference (solidly grounded, low-resistance, high-resistance) and ground-fault clearing time.
5. Environment: altitude (> 3,300 ft derates BIL/ampacity), ambient, contamination, seismic zone.
6. Owner standards: switchgear make, relay platform, spare philosophy, arc-resistant requirement.

## Method
### Step 1 - Select distribution voltage
| Demand / distance | Typical voltage |
|---|---|
| < ~3 MVA, short runs | 4.16 kV or 480 V radial |
| 3-20 MVA, campus/plant | 12.47 / 13.2 / 13.8 kV |
| 20-50 MVA or long feeders | 24.94 / 34.5 kV |
| > 50 MVA, large industrial | 69-138 kV service, customer substation stepping to 13.8 kV |
Rule: keep MV feeder currents roughly <= 1200-2000 A; I = MVA x 1000 / (1.732 x kV).

### Step 2 - Choose configuration
| Scheme | Reliability | Cost | Notes |
|---|---|---|---|
| Simple radial | Low | 1.0x | Single outage = loss of load |
| Primary selective | Medium | ~1.3x | Two feeders, manual/auto transfer at each transformer |
| Secondary selective (double-ended) | High | ~1.5x | Tie breaker, each transformer sized for full load (or with fans) |
| Loop (open loop) | Medium-high | ~1.3x | Sectionalizing switches, common in campuses |
| Ring bus / breaker-and-a-half | Very high | 2x+ | HV substations |
Cost multipliers are planning ratios, not quotes.

### Step 3 - System grounding
| Method | Ground-fault current | Use |
|---|---|---|
| Solidly grounded | High (near 3ph) | 4-wire 12.47/24.94/34.5 kV utility style, single-phase loads |
| Low-resistance (LRG) | 200-1,200 A typical (often 400 A) | Industrial 4.16-13.8 kV 3-wire, limits damage, trips fast |
| High-resistance (HRG) | <= ~10 A, set >= system charging current | <= 5 kV continuity-critical; alarm, not trip |
| Ungrounded | Capacitive only | Legacy; transient overvoltages, avoid |
Neutral resistor rating: R = V_LN / I_R; time rating 10 s typical for LRG (IEEE 32 / C57.32), continuous for HRG.
- Grounding source on a delta system: zig-zag or wye-delta grounding transformer sized for I_R for the resistor time rating.
- LRG ground relaying (51G/50N) must still operate with the resistor current; set pickup 10-20% of I_R.

### Step 4 - Insulation, BIL and arresters
| Equipment class (kV max) | Metal-clad BIL (C37.20.2) | Typical systems |
|---|---|---|
| 4.76 | 60 kV | 2.4, 4.16 kV |
| 8.25 | 95 kV | 6.9 kV |
| 15 | 95 kV | 12.47, 13.2, 13.8 kV |
| 27 | 125 kV | 24.94 kV |
| 38 | 150 kV | 34.5 kV |
- Cable insulation level (ICEA S-93-639 / AEIC CS8): 100% where ground faults clear within 1 min; 133% where up to 1 h (typical for LRG/HRG); 173% for indefinite.
- 15 kV class cable wall (EPR/XLPE): 175 mil at 100%, 220 mil at 133%; 25 kV: 260 / 320 mil; 35 kV: 345 / 420 mil.
- Surge arrester MCOV: effectively grounded >= 1.05 x V_LN max; ungrounded/HRG >= V_LL max; LRG with fast trip - check arrester temporary-overvoltage (TOV) curve against the healthy-phase voltage for the fault clearing time.
- Apply at transformer primaries and cable-overhead transitions (IEEE C62.22). Protective margin >= 20% (BIL / arrester protective level >= 1.2).
- Altitude > 1000 m (3,300 ft): apply dielectric and current derating per IEEE C37.20.2.

Common arrester ratings (duty-cycle / MCOV, kV):

| System | Effectively grounded 4-wire | HRG / ungrounded (MCOV >= V_LL max) |
|---|---|---|
| 4.16 kV | 3 / 2.55 | 6 / 5.1 |
| 12.47 kV | 9-10 / 7.65-8.4 | 15 / 12.7 |
| 13.8 kV | 10 / 8.4 | 18 / 15.3 |
| 34.5 kV | 27 / 22 | rare; MCOV >= 36.5 kV |
LRG systems fall between the two columns (13.8 kV LRG cleared in < ~1 s: commonly 15 / 12.7); always confirm against the manufacturer's TOV curve and the system maximum voltage.

### Step 5 - Equipment selection
- Metal-clad switchgear (IEEE C37.20.2): drawout vacuum breakers, compartmentalized - plant main/feeder breakers.
- Metal-enclosed interrupter switchgear (C37.20.3) with fuses: transformer primaries, economic.
- Arc-resistant construction per IEEE C37.20.7 type 2B where personnel present.
- Breaker interrupting rating >= available fault at X/R; check asymmetry (C37.010 tests at X/R 17).
- Common metal-clad ratings: 1200 / 2000 / 3000 A continuous; 25, 31.5, 40, 50, 63 kA short-circuit (C37.06 preferred ratings).
- Transformers: liquid-filled outdoor (IEEE C57.12.00), dry/cast-coil indoor (C57.12.01); %Z commonly 5.75-8% for 2.5-10 MVA, higher Z limits fault but raises voltage regulation.

### Step 6 - MV cable
- Conductor ampacity from NEC 311.60 tables (2023) or IEEE 835 / Neher-McGrath for duct banks; check short-circuit withstand of conductor and shield (ICEA P-32-382 conductor, P-45-482 shield).
- Shield grounding: both ends (circulating currents, derate) vs single-point (standing voltage) for large single conductors.
- Pulling: max tension 0.008 lb/cmil Cu x number of conductors (up to 3; use 0.8 x n for more), not above grip/eye rating; sidewall pressure typically <= 500-1000 lb/ft; min bend radius 8-12x OD (shielded).
- Terminations IEEE 48 class 1; splices IEEE 404; field test per IEEE 400.2 (VLF) after installation.

### Step 7 - Clearances and NEC over 1000 V
- Working space Table 110.34(A) (conditions 1/2/3): 1001-9000 V: 4/5/6 ft; 9001-25,000 V: 5/6/9 ft; 25,001 V-75 kV: 6/8/10 ft.
- Locked rooms/fencing 110.31; outdoor fence >= 7 ft (or 6 ft fabric + 1 ft of three or more strands of barbed wire), clearance to live parts per NESC/IEEE 1119.
- Wiring methods over 1000 V: Article 305 (NEC 2023), Article 311 conductors, 225/230 Part VIII.
- Outdoor substations: NESC (IEEE C2) for utility-type clearances.
- Minimum cover over 1000 V (Table 305.15(A) in 2023, 300.50 earlier): direct-buried cable 30 in (to 22 kV); rigid nonmetallic conduit listed for direct burial 18 in; RMC/IMC 6 in. Owners and utilities commonly specify 30-36 in to top of duct bank.

### Step 8 - Voltage regulation and motor starting
- Steady-state: keep MV bus within ANSI C84.1 Range A; transformer taps +/- 2 x 2.5%.
- Approx. voltage drop of a transformer: %VD = %R cos phi + %X sin phi (per unit load).
- Motor start dip at MV bus <= ~10-15%; hand off detailed study to load-flow tools (ETAP/SKM/EasyPower).

ANSI C84.1 service-voltage ranges:

| Nominal | Range A | Range B |
|---|---|---|
| 120 V (LV basis) | 114-126 V (+/-5%) | 110-127 V (-8.3/+5.8%) |
| 480 V | 456-504 V | 440-508 V |
| 4.16 kV | 4,050-4,370 V (-2.5/+5%) | 3,950-4,400 V |
| 13.8 kV | 13,460-14,490 V (-2.5/+5%) | 13,110-14,520 V |
Utilization voltage (LV) Range A minimum is 110 V on a 120 V basis (440 V for 480 V systems).

### Step 9 - Quick reference
Transformer full-load current (A) = kVA / (1.732 x kV):

| kVA | 4.16 kV | 12.47 kV | 13.8 kV | 34.5 kV |
|---|---|---|---|---|
| 1,000 | 139 | 46.3 | 41.8 | 16.7 |
| 2,500 | 347 | 116 | 105 | 41.8 |
| 5,000 | 694 | 232 | 209 | 83.7 |
| 10,000 | 1,388 | 463 | 418 | 167 |
| 20,000 | 2,776 | 926 | 837 | 335 |

Duct bank practice: concrete-encased PVC (Schedule 40) 4-6 in ducts, 7.5 in centers typical, 30-36 in cover to top of encasement, red-dyed concrete cap or warning tape, 25% spare ducts, manholes at <= 400-500 ft or where pull calcs require.

### Step 10 - Deliverables
- One-line with protection functions (ANSI device numbers), CT/PT ratios, grounding, interlocks.
- Design basis memo, equipment specifications (Division 26 sections 26 13 xx), cable and duct bank drawings with pull calcs, utility interconnection package.
- Studies to hand off: short-circuit, coordination, arc flash, load flow, motor starting, insulation coordination.

## Checks & common mistakes
- Specifying 100% insulation cable on a resistance-grounded system that does not trip on ground fault.
- Arrester MCOV too low for HRG/ungrounded systems (arrester failure on SLG fault).
- Breaker rating checked at symmetrical kA only; X/R above test value not adjusted.
- Secondary-selective transformers not sized for the full load with tie closed.
- Ignoring cable shield fault capacity on solidly grounded systems.
- No provisions for maintenance: spare breaker cubicles, test positions, lockout, key interlocks.
- Utility protection requirements (relay types, recloser coordination) discovered late.
- LRG resistor sized for 10 s but ground relaying backup slower than 10 s (resistor burns before backup clears).
- Mixing ANSI C84.1 LV percentages (+/-5%) into MV regulation criteria (-2.5/+5%).
- Pull calculation done for the straight run only - bends multiply tension (T_out = T_in x e^(f x theta)).

## Output template
```markdown
# MV Distribution Design Basis - <Project>
**Utility:** <kV, fault MVA, X/R> | **Demand:** <MVA now / future> | **Grounding:** ...
## Configuration & one-line description
## Equipment schedule
| Tag | Type | kV class | BIL | Bus A | Interrupting kA | Standard |
## Transformers
| Tag | MVA | Primary/Secondary | %Z | Cooling | Grounding |
## MV cable schedule
| Feeder | Size | Insulation level | Ampacity | Shield SC kA | Route | Length |
## Surge protection & insulation coordination
## Voltage profile (C84.1 Range A/B)
## Clearances / NEC 110.34
## Assumptions / open items
```

## Standards referenced
NFPA 70 Articles 110 Part III, 225, 230 Part VIII, 305, 311, 450; IEEE C2 (NESC); IEEE C37.20.2, C37.20.3, C37.20.7, C37.010/C37.04/C37.06; IEEE C57.12.00 / C57.12.01; IEEE C62.22, C62.11; IEEE 32 / C57.32 (neutral grounding devices); IEEE 48, 404, 400.2; IEEE 3001.x/3002.x (former Red Book IEEE 141); IEEE 835; ICEA S-93-639, P-32-382, P-45-482; ANSI C84.1.

## Worked example
Plant demand 9 MVA, utility 13.8 kV, 3ph fault 250 MVA (X/R 12). Feeder currents: 9,000 / (1.732 x 13.8) = 377 A total.
- Scheme: double-ended 13.8 kV metal-clad lineup, two utility feeds, N.O. tie; four 2,500 kVA transformers in secondary-selective pairs.
- Fault: 250 MVA / (1.732 x 13.8 kV) = 10.5 kA -> 15 kV class, 1200 A, 25 kA breakers (X/R 12 < 17, no derate).
- Grounding: LRG 400 A at plant transformer neutral -> 133% insulation cable, 15 kV (220 mil), 500 kcmil Cu EPR on long run, 4/0 Cu to 2.5 MVA units (FLA 105 A).
- Arresters: on LRG the healthy phases rise toward 13.8 kV during an SLG fault, so the effectively-grounded rule (1.05 x 7.97 = 8.4 kV MCOV) is not enough. With ground relaying clearing in < 1 s, select 15 kV duty-cycle / 12.7 kV MCOV station- or intermediate-class arresters, after confirming the TOV curve. Margin: 95 kV BIL / ~40 kV protective level = 2.4 -> OK.

### Worked example 2 - LRG resistor and duct pull
- Resistor: R = 13,800 / 1.732 / 400 = 19.9 ohm, 400 A, 10 s; energy per event ~ 7,967 V x 400 A x 10 s = 31.9 MJ -> specify stainless-steel grid resistor, 10 s rating, with 51G backup clearing well under 10 s.
- Pull: 3 x 500 kcmil Cu in one duct -> T_max = 0.008 x 3 x 500,000 = 12,000 lb -> above a typical 10,000 lb basket grip; use a pulling eye or split the run with a manhole, and check sidewall pressure at each bend.
