---
name: protection-coordination
description: Performs overcurrent protection coordination (time-current curves) for LV and MV systems - relay (50/51, 50N/51N, 87) settings, breaker trip unit LSIG settings, fuse ratios, transformer and cable damage curves, motor starting, coordination time intervals, NEC selective coordination (700/701/708/620/517) and arc-energy reduction trade-offs. Use when asked to "coordinate breakers", "set relays", "make a TCC", "set LSIG", "check selective coordination", "set ground fault protection", "why did the main trip instead of the feeder" or "pick fuse ratios".
---
# Protection Coordination

Task templates: [tasks/protection-coordination.md](../tasks/protection-coordination.md)

## When to use
- New systems: setting all protective devices from utility to largest branch.
- NEC-mandated selective coordination (emergency, legally required, critical operations, elevators, healthcare essential).
- Investigating nuisance or non-selective tripping.
- Balancing coordination against arc-flash incident energy (lower settings, maintenance mode, ZSI).
- Relay setting sheets for commissioning.

## Inputs to ask for (if missing)
1. One-line with device types (relay model, trip unit, fuse class/rating), CT ratios, PT ratios.
2. Short-circuit results: max and min fault at each bus (3ph and SLG), X/R.
3. Utility upstream device and settings (the "ceiling" curve).
4. Transformer kVA, %Z, connection, inrush; cable sizes and insulation (damage curves).
5. Motor data: FLA, LRA, start time, SF; drives.
6. Requirements: selective coordination scope (NEC article), arc-flash targets, GFP requirements.

## Method
### Step 1 - Plot fixed limits first
- Utility relay/fuse curve (upper bound).
- Transformer: inrush point (~8-12 x FLA at 0.1 s), ANSI damage curve (IEEE C57.109; frequent vs infrequent fault categories; Delta-wye SLG shift 0.58).
- Cable damage: I^2 t from ICEA P-32-382 (Cu: (I/A)^2 t = 0.0297 log((T2+234)/(T1+234))).
- Motors: starting curve (LRA for start time, plus asymmetrical inrush ~1.5-1.7 x LRA for instantaneous settings).

Transformer through-fault categories (IEEE C57.109, liquid-immersed):

| Category | 3-phase kVA | Curves to plot |
|---|---|---|
| I | 15-500 | Single curve: I^2 t = 1250 (pu^2 s), from 2 s at 25 pu |
| II | 501-5,000 | Thermal I^2 t = 1250 (infrequent); frequent faults: mechanical I^2 t = 2 x (1/Z_t)^2 |
| III | 5,001-30,000 | As II, mechanical curve with K = 2 x (1/(Z_t + Z_s))^2 (frequent faults) |
| IV | > 30,000 | As III, always include mechanical curve |
- Frequent fault = feeder faults on overhead lines or > ~10 (Cat II) / > ~5 (Cat III) faults over life; for unit substations with cable secondaries, plot both and justify.
- Dry-type transformers: IEEE C57.12.59 (similar shape, Cat I/II).

### Step 2 - Margins
| Pair | Coordination time interval (CTI) |
|---|---|
| Electromechanical relay - relay | 0.3-0.4 s |
| Static/microprocessor relay - relay | 0.2-0.25 s |
| Relay - downstream fuse | 0.2 s (plus fuse tolerance) |
| LV breaker - LV breaker (solid-state) | Curves not overlapping incl. tolerance bands |
| Fuse - fuse (same type, current-limiting) | Manufacturer selectivity ratio, typically 2:1 (Class L/J/RK1) |
(IEEE 242 / IEEE 3004.x practice; add breaker clearing time 3-5 cycles to MV relay margins.)

### Step 3 - Relay curves (IEEE C37.112)
t = TD x (A / (M^p - 1) + B), M = I / pickup.

| Curve (SEL designation) | A | B | p |
|---|---|---|---|
| Moderately inverse (U1) | 0.0515 | 0.1140 | 0.02 |
| Very inverse (U3) | 19.61 | 0.491 | 2 |
| Extremely inverse (U4) | 28.2 | 0.1217 | 2 |
SEL U2 is "Inverse" (not a C37.112 curve); other vendors use their own names and TD scaling - always confirm the curve equation in the relay manual.
- 51 pickup: 125-150% of max load (transformer feeders: above FA rating, consider cold load); 50 instantaneous: > 1.25-1.6 x max through-fault at downstream bus (transformer secondary fault reflected) and above inrush.
- 51N/50N: residual or zero-sequence CT; on LRG system pickup 10-20% of resistor current.
- Differential 87T/87B for large transformers (> ~5-10 MVA) and MV buses.
- CT check: CT should not saturate below the 50 setting; secondary burden x 20 x rated current within C-class voltage (e.g. C200).

### Step 4 - LV breaker trip units (LSIG)
| Function | Typical setting guidance |
|---|---|
| Long-time pickup (L) | Rating plug / >= load; long-time delay to pass motor starting |
| Short-time pickup (S) | 2-5 x pickup; above downstream instantaneous; I2t in/out |
| Short-time delay | 0.1-0.4 s bands stepped upstream |
| Instantaneous (I) | Off (or override only) on mains when selectivity needed; on feeders to downstream |
| Ground fault (G) | Max 1200 A pickup and max 1 s delay at >= 3000 A (230.95(A)); feeders below main with 0.1-0.2 s steps |
- Instantaneous region selectivity between MCCBs must come from manufacturer selectivity tables, not curve inspection.
- GFP on the service main only: 230.95 plus 215.10/240.13 feeder GFP where required; 517.17 requires an additional GFP level in hospitals (feeder level, 6-cycle separation).

### Step 5 - Fuses and transformer protection
- Fuse-fuse: use published selectivity ratios (e.g. 2:1 for many current-limiting classes).
- Transformer primary fuse: above inrush point, left of damage curve; secondary main must coordinate with primary fuse including the Delta-wye 0.58 shift for SLG faults.
- Motor: OL relay class 10/20/30 (trips within 10/20/30 s at 600% FLA) vs start time; SCPD per 430.52 above LRA asymmetric inrush.

LV fuse classes (UL 248, 600 V, 200 kA IR typical unless noted):

| Class | Range | Characteristics / use |
|---|---|---|
| CC | 0.1-30 A | Compact, current-limiting; control circuits, small motors |
| J | 1-600 A | Current-limiting, rejection style; time-delay versions for motors |
| T | 1-1200 A | Very fast, compact; meters, panelboards |
| RK1 / RK5 | 0.1-600 A | Rejection Class R; RK1 more current-limiting than RK5 |
| L | 601-6000 A | Bolt-in, switchboard mains/feeders; time-delay |
| K5 / H | to 600 A | Legacy, 10 kA (H) - replace in high-fault locations |

Motor protection relay functions (MV and large LV motors): 49 thermal, 50/51 phase, 50G/51G ground, 46 unbalance, 51LR locked rotor / 48 incomplete sequence, 37 undercurrent, 27/59 under/overvoltage, 66 starts per hour, 87M differential (typically > ~1500 hp).

### Step 6 - NEC selective coordination
- Required: 620.62 elevators, 700.32 emergency, 701.32 legally required, 708.54 COPS, 517.31(G) healthcare essential (for faults lasting beyond 0.1 s), 695 fire pump specifics.
- Must hold for full range of overcurrents (all fault levels) - verify with selectivity tables for breakers or fuse ratios; document by a PE (700.32 requires selection by a licensed PE or qualified person).
- 240.87 arc energy reduction may lower instantaneous settings - verify it does not break required selectivity (use ZSI, differential, energy-reducing maintenance switch).

### Step 7 - Arc-flash interaction
- Faster settings reduce incident energy; check IEEE 1584 clearing times at arcing current (not bolted).
- Maintenance mode/ERMS, ZSI, 87B, optical arc detection as alternatives.
- Ensure arcing current (often 50-70% of bolted at 480 V) still falls in instantaneous/short-time zone; repeat the check at the IEEE 1584 reduced arcing current variation.

### Step 8 - Study workflow
1. Collect device data (nameplates, trip unit types, existing settings) and the short-circuit results.
2. Group the system into TCC paths from the largest load back to the utility (one path per plot, 4-6 devices max).
3. Set devices from the load upward; check each pair at max and min fault.
4. Resolve conflicts (raise upstream, lower downstream, switch curve family, add ZSI or differential).
5. Issue setting sheets per device with as-left fields for the field technician (NETA ATS/MTS).
6. Re-run arc flash with final settings; update labels.

### Step 9 - Quick multiples
| Item | Typical value |
|---|---|
| Transformer inrush | 8-12 x FLA for 0.1 s (dry/cast up to ~14x) |
| Induction motor LRA | ~6 x FLA (Design B); asymmetric first-cycle ~1.6 x LRA |
| Cold load pickup | 2-5 x normal for seconds after outage |
| Delta-wye SLG secondary fault seen on primary | 0.577 per-unit of 3ph-equivalent |
| Through-fault (infinite source) | 1 / Z_pu x FLA (17.4 x FLA at 5.75%) |

## Checks & common mistakes
- Setting 50 elements below transformer inrush (trips on energization).
- Ignoring tolerance bands - curves "just touching" are not coordinated.
- Coordination proven only at max fault; min fault/arcing current lands in long-time region (slow, high incident energy).
- Delta-wye shift forgotten for secondary SLG faults on primary devices.
- GFP on main only - a feeder ground fault blacks out the whole service.
- Assuming MCCB selectivity from curves in the instantaneous region.
- Utility upstream device not checked - utility recloser trips first.
- Using the infinite-source through-fault for the 50 setting while the real source impedance makes faults much lower (50 may never pick up for secondary faults - fine - but check primary bushing fault coverage).
- Relay curve names copied between vendors (SEL U2 vs IEEE "very inverse") without checking the equation.

## Output template
```markdown
# Protection Coordination Study - <Facility>
**Fault data source:** <study ref> | **Scope:** <NEC 700/701/... selectivity?>
## Device settings table
| Device | Location | CT/Plug | Pickup | Curve/Band | TD/Delay | Inst | GF | Notes |
## TCC plots (list)
| TCC # | Path | Devices | Result |
## Coordination findings
| Pair | Fault level | CTI or overlap | Status | Remedy |
## Selective coordination compliance (NEC)
## Arc-flash impact of settings
## Assumptions / open items
```

## Standards referenced
IEEE 3004.1 (instrument transformers), 3004.5 (LV breakers), 3004.8 (motor protection), IEEE 242 (Buff Book, legacy), IEEE C37.112 (inverse-time curves), IEEE C37.91 (transformer protection), IEEE C57.109, C57.12.59, IEEE 1584-2018; NFPA 70 Articles 215.10, 230.95, 240.12, 240.87, 450.3, 517.17, 517.31, 620.62, 695, 700.32, 701.32, 708.54; NFPA 70E.

## Worked example
13.8 kV feeder relay (CT 200:5) protecting a 2,500 kVA, 5.75% Z, Delta-wye to 480 V; secondary main 4000 A LVPCB.
- Primary FLA = 2500/(1.732 x 13.8) = 104.6 A; FA rating ~139 A -> 51 pickup 160 A (4.0 A secondary), very inverse (C37.112 VI / SEL U3).
- Max secondary 3ph fault through-transformer = 104.6 / 0.0575 = 1,819 A primary (ignoring source). Inrush 12 x 104.6 = 1,255 A at 0.1 s.
- 50 pickup >= 1.6 x 1,819 = 2,910 A -> set 3,000 A (75 A secondary): above through-fault and inrush.
- At M = 1,819/160 = 11.4, TD 2: t = 2 x (19.61/(11.4^2 - 1) + 0.491) = 2 x (0.152 + 0.491) = 1.29 s. LV main short-time 0.4 s band + breaker -> CTI ~0.85 s, OK; could reduce TD to 1.2 (t = 0.77 s) for arc flash while keeping CTI 0.3 s.
- Damage curve check (2,500 kVA = Category II): through-fault = 1/0.0575 = 17.4 pu. Thermal (infrequent) I^2 t = 1250 -> t_allow = 1250 / 17.4^2 = 4.1 s; frequent-fault mechanical curve K = 2 x 17.4^2 -> 2.0 s at 17.4 pu. Relay at 1.29 s clears inside both; with TD 1.2 (0.77 s) the margin grows.
- SLG on the 480 V side: primary sees 0.577 x the equivalent current, so plot the damage curve shifted left by 0.58 and confirm the 51 curve stays below it.

### Worked example 2 - LV feeder under a 4000 A main
480 V switchboard, 52 kA bolted at the bus, 800 A feeder breaker to an MCC (largest MCC breaker 250 A with instantaneous 10x).
- Feeder: LTPU 800 A; STPU 4 x 800 = 3,200 A (above the 250 A breaker's 2,500 A instantaneous); STD 0.1 s, I2t out; instantaneous off or > max MCC fault if ZSI is not available; GF 400 A, 0.1 s.
- Main: LTPU 4,000 A; STPU 2.5 x 4,000 = 10,000 A; STD 0.3 s (one band above the feeder); instantaneous off with ZSI enabled; GF 1,200 A, 0.3 s (< 1 s at 3,000 A per 230.95).
- Arcing current at the MCC ~50-70% of bolted -> well above 10 kA, so the main clears a bus arc in its 0.3 s band (or ~0.08 s with ZSI) - check incident energy at both.
