---
name: industrial-electrical-design
description: Designs industrial plant power systems - motor circuits per NEC 430, MCCs, VFDs, industrial control panels and SCCR, power factor correction, harmonics per IEEE 519, motor starting, hazardous (classified) locations and process power distribution. Use when asked to "size a motor circuit", "design an MCC", "select a VFD", "calculate capacitor kvar", "check IEEE 519 harmonics", "classify a hazardous area", "compute SCCR for a control panel" or "lay out power for a production line".
---
# Industrial Electrical Design

Task templates: [tasks/industrial-electrical-design.md](../tasks/industrial-electrical-design.md)

## When to use
- New production line, process skid or plant expansion with motor loads.
- Motor branch circuits, feeders, MCC lineups, VFD and soft-starter selection.
- Industrial control panel (UL 508A / NEC 409) SCCR and disconnect requirements.
- Power factor correction, harmonic mitigation and motor-starting voltage dip.
- Electrical equipment in Class/Division or Zone classified areas.

## Inputs to ask for (if missing)
1. Motor list: tag, hp/kW, voltage, phase, service factor, NEMA design/code letter, starting method, duty (continuous/intermittent), drive type.
2. Plant distribution: transformer kVA and %Z, bus voltage, available fault current at MCC.
3. Process requirements: speed control, redundancy, critical loads, restart after power loss.
4. Area classification drawings or process materials (gas/vapor/dust groups, ignition temperatures).
5. Utility tariff: power factor penalty threshold, demand charges.
6. Harmonic-producing loads (VFDs, rectifiers, welders) and PCC definition for IEEE 519.
7. Environment: ambient, washdown (NEMA 4X), corrosive, dust (NEMA 12).

## Method
### Step 1 - Motor branch circuit (NEC 430 Part II-IV)
1. FLC from Table 430.250 (3ph) / 430.248 (1ph), not nameplate.
2. Branch conductor >= 125% FLC (430.22), checked at the terminal temperature column (110.14(C)).
3. Overload: 125% of nameplate FLA if SF >= 1.15 or temp rise <= 40 C, otherwise 115% (430.32(A)(1)); may go to 140%/130% if the motor will not start (430.32(C)).
4. Short-circuit/ground-fault protection, Table 430.52 max % of FLC:

| Device | Design B (typ.) |
|---|---|
| Non-time-delay fuse | 300% |
| Dual-element (time-delay) fuse | 175% |
| Instantaneous-trip breaker (MCP) | 800% (1100% Design B energy-efficient, with listed combination) |
| Inverse-time breaker | 250% |

Round up to next standard size permitted (430.52(C)(1) Exception No.1), and higher if motor won't start (Exception No.2: non-time-delay fuse <= 400% (<= 600 A), time-delay fuse <= 225%, inverse-time breaker <= 400% for FLC <= 100 A / 300% above).
5. Disconnect: hp-rated, in sight (430.102); feeder: 125% of largest FLC + sum of others (430.24); feeder OCPD per 430.62 (largest branch SCPD + sum of other FLCs).
6. EGC from Table 250.122 based on the SCPD rating, but not larger than the circuit conductors (250.122(D)).

Table 430.250 FLC (A), 3-phase induction motors:

| hp | 208 V | 230 V | 460 V | 575 V |
|---|---|---|---|---|
| 10 | 30.8 | 28 | 14 | 11 |
| 20 | 59.4 | 54 | 27 | 22 |
| 25 | 74.8 | 68 | 34 | 27 |
| 30 | 88 | 80 | 40 | 32 |
| 40 | 114 | 104 | 52 | 41 |
| 50 | 143 | 130 | 65 | 52 |
| 75 | 211 | 192 | 96 | 77 |
| 100 | 273 | 248 | 124 | 99 |
| 150 | - | 360 | 180 | 144 |
| 200 | - | 480 | 240 | 192 |

### Step 2 - Starting method and voltage dip
- Locked-rotor kVA/hp from code letter (Table 430.7(B)): F 5.0-5.59; G 5.6-6.29; H 6.3-7.09; J 7.1-7.99; K 8.0-8.99; L 9.0-9.99. NEMA Design B LRC typically ~6-7 x FLC.
- Approx. dip at bus: VD% ~ (Starting kVA) / (Starting kVA + Short-circuit kVA at bus) x 100.
- Limits (IEEE 3002.7 / Red Book practice): <= 15% at motor terminals for starting; <= 10% at buses serving sensitive loads; flicker per IEEE 1453.
- Options: across-the-line < soft starter (~2-4 x FLC) < VFD (~1-1.5 x FLC).
- Autotransformer starter taps 50/65/80% give line current ~25/42/64% of DOL LRC; wye-delta gives 33% of DOL LRC and torque.

### Step 3 - VFD application
- Size drive by output current (not hp), duty (normal/heavy, 110%/150% for 60 s), altitude and ambient derating.
- Conductors to VFD: 125% of drive rated input current (430.122). Input reactor or DC choke (3-5%) for harmonics and line transients.
- Long motor leads: dv/dt filter beyond ~100-300 ft depending on drive/cable; inverter-duty motors (NEMA MG 1 Part 31); shaft grounding rings for bearing currents.
- Use VFD cable with symmetrical grounds for EMC.
- Bypass contactor: the motor circuit must then also meet 430 Part II-IV for across-the-line operation (OL and SCPD for both paths).
- Drive SCPD: use the fuse/breaker type and maximum size listed in the drive's instructions to keep its SCCR.

### Step 4 - Power factor correction
- kvar = kW x (tan(acos PF1) - tan(acos PF2)).
- Capacitor conductor >= 135% of rated current (460.8(A)); discharge to 50 V within 1 min (460.6).
- Motor-applied capacitors: do not exceed kvar that raises PF above ~0.95 at no load (self-excitation); place on line side of overload relay or adjust OL setting (460.9).
- With VFDs: avoid capacitors on drive outputs; use detuned (e.g. 4.7th / 282 Hz at 60 Hz) filters to avoid resonance: h_r = sqrt(kVA_sc / kvar).

kvar per kW multiplier (tan difference):

| Existing PF | to 0.90 | to 0.95 | to 1.00 |
|---|---|---|---|
| 0.70 | 0.536 | 0.692 | 1.020 |
| 0.75 | 0.398 | 0.553 | 0.882 |
| 0.80 | 0.266 | 0.421 | 0.750 |
| 0.85 | 0.135 | 0.291 | 0.620 |
| 0.90 | - | 0.156 | 0.484 |

### Step 5 - Harmonics (IEEE 519-2022)
| Bus voltage at PCC | Individual V harmonic | V THD |
|---|---|---|
| <= 1 kV | 5.0% | 8.0% |
| 1-69 kV | 3.0% | 5.0% |
- Current distortion limits, 120 V-69 kV (% of I_L, odd harmonics):

| Isc/IL | 3<=h<11 | 11<=h<17 | 17<=h<23 | 23<=h<35 | 35<=h<=50 | TDD |
|---|---|---|---|---|---|---|
| < 20 | 4.0 | 2.0 | 1.5 | 0.6 | 0.3 | 5.0 |
| 20-50 | 7.0 | 3.5 | 2.5 | 1.0 | 0.5 | 8.0 |
| 50-100 | 10.0 | 4.5 | 4.0 | 1.5 | 0.7 | 12.0 |
| 100-1000 | 12.0 | 5.5 | 5.0 | 2.0 | 1.0 | 15.0 |
| > 1000 | 15.0 | 7.0 | 6.0 | 2.5 | 1.4 | 20.0 |
- Even harmonics limited to 25% of the odd limits; I_L is the maximum demand load current (12-month average of monthly peaks).
- Typical input THDi: 6-pulse drive without reactor ~80-100%; with 3-5% reactor ~35-45%; 18-pulse or AFE ~3-8%.
- Mitigation: line reactors, 18-pulse/active front end drives, active harmonic filters, K-rated or harmonic-mitigating transformers.

### Step 6 - Industrial control panels and machinery
- SCCR of panel per UL 508A Supplement SB (weakest component / tested combinations); mark SCCR (409.110); must be >= available fault (409.22).
- Industrial machinery: NFPA 79 and NEC Article 670 (nameplate FLA and SCCR).
- Disconnect lockable (110.25), field-marked available fault and date for service equipment.

### Step 7 - Hazardous (classified) locations
| System | Classes | Notes |
|---|---|---|
| Class/Division (Art. 500-503) | Class I (gas), II (dust), III (fibers); Div 1 / Div 2 | US traditional |
| Zone (Art. 505/506) | Zone 0/1/2 (gas), 20/21/22 (dust) | IEC-style protection Ex d, e, i, p |
- Area extent from NFPA 497 (gas) / NFPA 499 (dust) or API RP 500/505.
- Equipment marked for class, group (A-D gas, E-G dust) and T-code below autoignition temperature.
- T-codes: T1 450 C, T2 300 C, T3 200 C, T4 135 C, T5 100 C, T6 85 C (max surface temperature).
- Seals 501.15; intrinsically safe circuits Art. 504 separation.

### Step 8 - MCC lineup
- Bus rating >= feeder ampacity; bracing >= available fault (e.g. 42/65 kA); NEMA wiring Class I/II and Type A/B/C.
- Spare buckets 10-20%; smart MCC networking (EtherNet/IP), arc-resistant option (IEEE C37.20.7 tested MCC).
- Starter sizes (NEMA, 460 V max hp): Size 1 10 hp; 2 25 hp; 3 50 hp; 4 100 hp; 5 200 hp; 6 400 hp.

## Checks & common mistakes
- Sizing motor conductors on nameplate FLA instead of NEC table FLC.
- Using the overload setting for short-circuit device sizing (two different rules).
- Forgetting VFD input current is higher than motor FLC at low PF line side (use drive data).
- Capacitors added to a VFD-rich bus without resonance check.
- Panel SCCR 5 kA (default UL 508A) installed where 35 kA available.
- Classified area drawings missing; general-purpose equipment in Div 2.
- No restart/undervoltage strategy - motors restarting simultaneously after a dip.
- Motor conductor checked at 75 C when the starter or disconnect terminals are only rated 60 C (110.14(C)(1)(a)).
- IEEE 519 limits applied at each drive's terminals instead of at the PCC with the utility.

## Output template
```markdown
# Industrial Power Design - <Area/Line>
**Bus:** <V> | **Transformer:** <kVA, %Z> | **Available fault at MCC:** <kA>
## Motor schedule
| Tag | hp | FLC | Starter/VFD | OL setting | SCPD | Conductor | EGC | Disconnect |
## MCC / feeder sizing
## Motor starting check (largest motor)
## Power factor & harmonics (IEEE 519)
## Control panel SCCR
## Hazardous area equipment list
## Assumptions / open items
```

## Standards referenced
NFPA 70 Articles 409, 430, 440, 460, 500-506, 670; NFPA 79; NFPA 497/499; API RP 500/505; UL 508A (Supplement SB); NEMA MG 1; NEMA ICS 18 (MCCs); UL 845; IEEE 519-2022; IEEE 3002.7 (motor starting); IEEE 1453.

## Worked example
50 hp, 460 V, Design B, SF 1.15, nameplate 62 A, across-the-line, inverse-time breaker.
- FLC (Table 430.250) = 65 A; conductor >= 1.25 x 65 = 81.3 A -> 4 AWG Cu THHN at 75 C (85 A), only if starter and breaker terminals are 75 C rated; with 60 C terminals use 3 AWG (85 A at 60 C).
- Overload = 1.25 x 62 = 77.5 A (set OL relay).
- Breaker max = 2.5 x 65 = 162.5 A -> next standard 175 A permitted.
- EGC: 175 A SCPD -> 6 AWG Cu (Table 250.122, 200 A row).
- Starting: LRC ~6.5 x 65 = 423 A -> 1.732 x 480 x 423 = 352 kVA. Bus fault 25 kA at 480 V = 20.8 MVA -> dip ~ 352/(352+20,800) = 1.7% -> OK.
- PF: plant 800 kW at 0.80 -> 0.95: kvar = 800 x (0.750 - 0.329) = 337 kvar -> 350 kvar automatic bank, detuned since 40% of load is VFDs.

### Worked example 2 - 25 hp with time-delay fuses
25 hp, 460 V, SF 1.0, nameplate 32 A, combination starter with Class RK5 dual-element fuses.
- FLC = 34 A; conductor >= 42.5 A -> 8 AWG Cu (50 A at 75 C; 60 C value 40 A fails, so 75 C terminals required, else 6 AWG).
- Overload (SF 1.0) = 1.15 x 32 = 36.8 A.
- Fuse max = 1.75 x 34 = 59.5 A -> 60 A; if nuisance blowing on start, up to 2.25 x 34 = 76.5 A -> 70 A (Exception No. 2).
- EGC for 60 A fuse: 10 AWG Cu.
