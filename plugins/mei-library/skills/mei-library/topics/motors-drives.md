---
name: motors-drives
description: Sizes and protects low-voltage induction motor circuits and variable frequency drives per NEC Article 430 - full-load current tables, conductors, overloads, short-circuit protection, disconnects, starting method and voltage dip, voltage unbalance derating (NEMA MG 1), VFD selection, cable length/reflected wave and harmonics. Use when asked to "size a motor circuit", "pick a breaker for a motor", "select a VFD", "calculate motor starting current", "derate for voltage unbalance", "soft starter vs VFD" or "troubleshoot motor tripping".
---
# Motors & Drives

Task templates: [tasks/motors-drives.md](../tasks/motors-drives.md)

## When to use
- Designing a motor branch circuit or motor feeder (conductors, OCPD, overload, disconnect, controller).
- Selecting starting method: across-the-line (FVNR), reduced-voltage soft starter, VFD, wye-delta.
- Selecting and applying VFDs: rating, input/output filters, cable length, bypass, harmonic limits.
- Checking voltage dip during starting, motor torque/speed, energy savings from speed control.
- Troubleshooting nuisance tripping, overheating, bearing damage or insulation failures.

## Inputs to ask for (if missing)
1. Motor nameplate: hp (kW), voltage, phases, FLA, service factor, design letter, code letter, rpm, efficiency, insulation class, inverter-duty rating.
2. Load type: centrifugal (variable torque), conveyor/positive displacement (constant torque), high inertia; duty cycle and starts per hour.
3. Supply: system voltage, available fault current, transformer kVA and %Z (for voltage dip).
4. Distance motor-to-starter/VFD, installation method, ambient temperature, conductor material and insulation.
5. Process control needs: speed range, bypass requirement, network control, STO/safety.
6. Harmonic constraints at the point of common coupling (IEEE 519) and any generator supply.

## Method
### Step 1 - Full-load current for sizing
- Use NEC tables, not nameplate, for conductors and short-circuit/ground-fault protection (430.6(A)(1)): Table 430.248 (single-phase), Table 430.250 (three-phase).
- Selected Table 430.250 values (induction motors, amperes):

| hp | 208 V | 230 V | 460 V | 575 V |
|---|---|---|---|---|
| 5 | 16.7 | 15.2 | 7.6 | 6.1 |
| 7.5 | 24.2 | 22 | 11 | 9 |
| 10 | 30.8 | 28 | 14 | 11 |
| 15 | 46.2 | 42 | 21 | 17 |
| 20 | 59.4 | 54 | 27 | 22 |
| 25 | 74.8 | 68 | 34 | 27 |
| 30 | 88 | 80 | 40 | 32 |
| 40 | 114 | 104 | 52 | 41 |
| 50 | 143 | 130 | 65 | 52 |
| 60 | 169 | 154 | 77 | 62 |
| 75 | 211 | 192 | 96 | 77 |
| 100 | 273 | 248 | 124 | 99 |
| 150 | - | 360 | 180 | 144 |
| 200 | - | 480 | 240 | 192 |
- Use nameplate FLA for overload sizing (430.6(A)(2)).

### Step 2 - Branch circuit conductors (430.22)
- Ampacity >= 125% of table FLC; apply ambient and bundling correction (310.15); check voltage drop (target <= 3% branch at full load).
- Feeder for several motors (430.24): 125% of the largest motor FLC + sum of the other motor FLCs + other loads.
- VFD line-side conductors: >= 125% of the drive rated input current (430.122(A)). Output (drive-to-motor) conductors: >= 125% of the motor table FLC (430.122(B)), or the larger of that and the drive's marked minimum conductor size where the drive is marked 'Suitable for Output Motor Conductor Protection'.

### Step 3 - Overload protection (430.32)
- Separate overload trip setting: SF >= 1.15 or temp rise <= 40 C -> 125% of nameplate FLA; all others -> 115%.
- If it trips on starting, 430.32(C) allows up to 140% / 130% respectively.
- VFDs listed with electronic overload satisfy this when set to the motor FLA.

### Step 4 - Short-circuit and ground-fault protection (430.52, Table 430.52)
| Device | Max % of FLC (Design B typical) |
|---|---|
| Non-time-delay fuse | 300% |
| Dual-element time-delay fuse | 175% |
| Inverse-time breaker | 250% |
| Instantaneous-trip breaker (in listed combination) | 800% (higher allowed for Design B energy-efficient per 430.52(C)(3)) |
- If the calculated value is not a standard size, the next higher standard size is permitted (430.52(C)(1) Exception 1); if the motor will not start, further exceptions apply.
- VFD circuits: use the OCPD type and maximum rating marked in the drive instructions (430.130) to keep the drive's SCCR.

### Step 5 - Disconnect and controller
- Disconnect rated in hp, or at least 115% of FLC (430.110); within sight of the controller (430.102(A)) and of the motor unless the exception conditions are met (430.102(B)).
- Controller hp rating >= motor hp (430.83); NEMA size or IEC AC-3 rating.

### Step 6 - Starting current and voltage dip
- Locked-rotor kVA = hp x code-letter kVA/hp (Table 430.7(B)): A 0-3.14; B 3.15-3.54; C 3.55-3.99; D 4.0-4.49; E 4.5-4.99; F 5.0-5.59; G 5.6-6.29; H 6.3-7.09; J 7.1-7.99; K 8.0-8.99; L 9.0-9.99. Use the top of the range for worst-case dip.
- LRA = LRkVA x 1000 / (sqrt3 x V). Typical Design B LRA about 6-7 x FLA.
- Voltage dip (infinite source approx.): %dip ~ LRkVA / (LRkVA + kVA_tx / Z_pu) x 100. Target < 10-15% at the motor bus for frequent starts; < 3% at sensitive lighting buses.
- Soft starter: starting current 2.5-4 x FLA, torque falls with V^2. VFD: about 1.0-1.5 x FLA with full torque.

### Step 7 - Motor fundamentals
- Torque T (lb-ft) = 5252 x hp / rpm; T (N.m) = 9549 x kW / rpm.
- Synchronous speed = 120 f / poles; slip = (Ns - N)/Ns.
- Centrifugal loads (affinity): flow ~ N, head ~ N^2, power ~ N^3. 80% speed -> about 51% power (before drive/motor losses).

### Step 8 - Voltage unbalance (NEMA MG 1)
- % unbalance = 100 x max deviation from average / average voltage.
- Derating factor (NEMA MG 1 Figure 14-1, read from curve): <= 1% -> 1.00 (no derating); 2% -> 0.95; 3% -> 0.88; 4% -> 0.82; 5% -> about 0.75-0.76. Operation above 5% not recommended. Current unbalance at normal speed is roughly 6-10 x the voltage unbalance.

### Step 9 - VFD application
- Size by output current (constant torque: heavy duty 150% for 60 s; variable torque: normal duty 110%), not by hp alone; derate for altitude > 3,300 ft (1,000 m), ambient > 104 F (40 C), and single-phase input.
- Motors: inverter-duty per NEMA MG 1 Part 31 (1,600 V peak insulation) for long leads; reflected wave rises with lead length - use output dV/dt or sine filters beyond the drive maker's limit (often 100-300 ft / 30-90 m at 480 V).
- Shaft grounding ring or insulated bearing for larger motors to prevent EDM bearing fluting.
- Harmonics: a bare 6-pulse drive draws roughly 80-100%+ current THD at its terminals; a 3-5% line reactor or DC link choke brings it to about 30-45%; 18-pulse or active front end gets about 5-8% (typical published ranges - use the drive maker's harmonic estimator). Compliance is judged as TDD at the PCC per IEEE 519, not at each drive.
- Bypass: two-contactor or three-contactor, with overload in bypass; generator sizing must consider drive harmonics.

### Step 10 - Energy and efficiency
- Premium efficiency (NEMA Premium / IE3) is the baseline for most general-purpose motors under DOE rules; IE4 for continuous-duty upgrades.
- Annual energy (kWh) = hp x 0.746 x load fraction x hours / efficiency.
- VFD savings on centrifugal loads: compare throttled vs speed-controlled power using the system curve, not pure cube law when static head is high.
- Payback = (installed cost) / (kWh saved x $/kWh).

### Step 11 - Testing and troubleshooting
- Insulation resistance (IEEE 43-2013): 1-minute IR corrected to 40 C, test voltage 500 VDC for windings < 1,000 V and 500-1,000 VDC for 1,000-2,500 V; recommended minimum IR(1 min) = 100 megohm for form-wound windings built after about 1970, 5 megohm for random-wound windings and form-wound windings rated below 1 kV (kV + 1 megohm for older windings); polarization index >= 2.0 for class B, F and H insulation (1.5 for class A).
- Winding resistance balance within about 2-5% phase to phase.
- Running checks: current per phase vs FLA, voltage unbalance, vibration, bearing temperature.
- Common trip causes: overload set wrong, single phasing, high inertia start time > overload class (use Class 20/30), VFD overvoltage on decel (add braking resistor or extend decel), ground fault from cable damage.

### Step 12 - Overload class and starting time
| Overload class | Trips at 600% current within | Use |
|---|---|---|
| Class 10 | 10 s | VFD/IEC motors, submersible pumps, hermetic loads |
| Class 20 | 20 s | General-purpose NEMA motors (default) |
| Class 30 | 30 s | High-inertia loads: fans with heavy wheels, crushers, centrifuges |
- Acceleration time estimate: t = (Wk2 x delta-rpm) / (308 x T_accel avg) seconds (Wk2 in lb-ft2 referred to motor shaft, T in lb-ft). Compare with the motor's safe stall time and the overload curve.

### Step 13 - Starting method comparison
| Method | Starting current (x FLA) | Starting torque (x full-voltage) | Notes |
|---|---|---|---|
| Across-the-line | 6-7 (Design B) | 1.0 | Cheapest; largest dip |
| Wye-delta (open transition) | ~2.0-2.3 | 0.33 | Six-lead motor; transition current spike |
| Autotransformer 65% tap | ~2.7-3 (line) | 0.42 | Good torque per line amp |
| Soft starter | 2.5-4 | (I/I_LR)^2 relative | Torque control on pumps; not for speed control |
| VFD | 1.0-1.5 | Up to 1.5 (HD rating) | Speed control, lowest dip, harmonics |

## Checks & common mistakes
- Sizing conductors/OCPD from nameplate FLA instead of NEC table FLC (or vice versa for overloads).
- Breaker sized at 125% like a feeder -> trips on start; motors use Table 430.52 percentages.
- Ignoring the drive's required fuse/breaker type -> SCCR not valid.
- Shared output conduit for multiple VFD motor leads -> crosstalk and induced voltage; use VFD-rated shielded cable.
- No voltage dip check on large motors fed from a small transformer or generator.
- Motor running at low speed on VFD without cooling consideration (TEFC on constant torque below about 50% speed).
- Using MG 1 derating at <= 1% unbalance (none required) or ignoring it at 3% (12% derate).
- Insulation resistance accepted at 5 megohm on a form-wound medium-voltage machine (minimum is 100 megohm).
- VFD output conductors sized from drive input current instead of 430.122(B).
- Code letter taken from the bottom of the range when checking worst-case voltage dip.
- Long motor leads (> 100-300 ft) from a VFD to a non-inverter-duty motor without dV/dt filter.

## Output template
```markdown
# Motor Circuit Design - <Tag>
**Motor:** hp / V / FLA / SF / code letter / rpm | **Load:** VT or CT | **Start:** FVNR/SS/VFD
## Sizing
| Item | Basis (NEC section) | Calc | Selected |
| Table FLC | 430.250 | | |
| Conductors | 430.22 (125%) | | |
| Overload | 430.32 | | |
| SCPD | 430.52 / drive manual | | |
| Disconnect | 430.110 | | |
## Starting (LRkVA, LRA, voltage dip)
## VFD (rating, duty, filters, cable length, harmonics)
## Unbalance / derating
## Recommendations & open items
```

## Standards referenced
NFPA 70 (NEC) Article 430 (430.6, 430.7, 430.22, 430.24, 430.32, 430.52, 430.110, 430.122, 430.130, Tables 430.248/250/52), Article 310; NEMA MG 1 (Parts 12, 14, 30, 31); NEMA ICS 7 (adjustable speed drives); IEEE 519 (harmonics); IEEE 3002.7 (motor starting studies); UL 61800-5-1.

## Worked example
50 hp, 460 V, 3-phase, Design B, code G, nameplate FLA 61 A, SF 1.15, 1,780 rpm, across-the-line start.
- Table FLC 430.250 = 65 A. Conductors: 1.25 x 65 = 81.3 A -> 4 AWG Cu THWN-2 at 75 C (85 A).
- Overload: SF 1.15 -> 1.25 x 61 = 76 A max setting.
- Inverse-time breaker: 2.5 x 65 = 162.5 A -> next standard 175 A. Dual-element fuses alternative: 1.75 x 65 = 114 A -> 125 A.
- Disconnect: 1.15 x 65 = 75 A, hp-rated -> 100 A, 50 hp at 480 V switch.
- LRkVA = 6.29 x 50 = 315 kVA; LRA = 315,000 / (1.732 x 460) = 395 A (6.1 x FLC). From a 500 kVA, 5.75%Z transformer: dip ~ 315/(315 + 500/0.0575) = 3.5% -> acceptable.
- Torque = 5252 x 50 / 1,780 = 148 lb-ft (200 N.m).
- Measured 460/467/450 V: avg 459, max dev 9 -> 1.96% unbalance -> derate about 0.95 -> 47.5 hp available; investigate supply.

### Worked example 2 - VFD on a 25 hp centrifugal fan, 460 V
Drive manual: rated input current 37 A, Class J fuses 50 A max; motor 400 ft from the drive; fan runs 6,000 h/yr at 80% speed, $0.12/kWh; full-speed input 20 kW.
- Line conductors: 1.25 x 37 = 46.3 A -> 8 AWG Cu at 75 C (50 A). Output conductors: 1.25 x 34 (Table 430.250) = 42.5 A -> 8 AWG Cu.
- SCPD: Class J 50 A per drive listing (keeps drive SCCR); overload = drive electronic overload set to nameplate FLA.
- Lead length 400 ft exceeds a typical 100-300 ft limit for standard motors -> inverter-duty motor (MG 1 Part 31) plus dV/dt output filter.
- Energy: 20 kW x 0.8^3 = 10.24 kW + about 3% drive loss = 10.5 kW; saving 9.45 kW x 6,000 h = 56,700 kWh = about $6,800/yr versus full-speed operation with damper (refine with real fan curve).
