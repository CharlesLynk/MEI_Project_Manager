---
name: short-circuit-studies
description: Performs short-circuit studies per ANSI/IEEE (IEEE 3002.3, C37.010, C37.13) - per-unit impedance model, 3-phase and SLG fault currents, X/R and asymmetry, motor contribution, point-to-point method, equipment duty (interrupting/withstand/SCCR) evaluation and NEC 110.9/110.10/110.24 compliance. Use when asked to "calculate available fault current", "run a short-circuit study", "check breaker AIC", "compute X/R", "find fault current at a panel", "evaluate equipment duty" or "label available fault current per 110.24".
---
# Short-Circuit Studies

Task templates: [tasks/short-circuit-studies.md](../tasks/short-circuit-studies.md)

## When to use
- New system design: verify interrupting and withstand ratings of all equipment.
- Existing facilities: utility transformer change, added generation/motors, 110.24 labeling (service equipment, non-dwelling) and NFPA 70E updates.
- Input to protection coordination and arc flash (IEEE 1584) studies.
- Quick hand checks of a software study (ETAP, SKM PTW, EasyPower).

## Inputs to ask for (if missing)
1. Utility data: 3ph and SLG fault MVA or kA, X/R, at the point of service (max and min).
2. Transformers: kVA, voltages, %Z (and X/R), connection (Delta-wye, grounding).
3. Cables/busway: size, material, length, raceway type (steel/non-magnetic), sets per phase.
4. Rotating machines: motor hp/kVA and X''d (or lump at ~4x FLA LV), generators X''d/X'd, inverter-based resources (~1.1-1.5 x rated).
5. Equipment list with interrupting / short-time / SCCR ratings and test X/R.
6. Operating scenarios: tie closed, generator parallel, max/min utility.

## Method
### Step 1 - Per-unit model
- Choose S_base (e.g. 10 or 100 MVA) and V_base per zone.
- Z_base = kV^2 / MVA_base. Z_pu = Z_ohm / Z_base.
- Utility: Z_pu = MVA_base / MVA_sc ; split R/X with X/R.
- Transformer: Z_pu = (%Z/100) x (MVA_base / MVA_xfmr) ; typical X/R 5-8 (500-2500 kVA), 15-30 for > 10 MVA.
- Cable: R and X per 1000 ft from NEC Chapter 9 Table 9 (or manufacturer), divided by sets.
- Motors LV: subtransient ~0.17-0.25 pu on motor kVA (~1 kVA/hp) -> ~4-6 x FLA contribution; MV induction/synchronous per IEEE multipliers.
- Change of base: Z_new = Z_old x (MVA_new / MVA_old) x (kV_old / kV_new)^2.

### Step 2 - Quick transformer secondary (infinite bus)
- I_sc = FLA / Z_pu = (kVA x 100) / (1.732 x V_LL x %Z).
- 480 V reference: 500 kVA 5.75% -> 10.5 kA; 1000 kVA -> 20.9 kA; 1500 kVA -> 31.4 kA; 2000 kVA -> 41.8 kA; 2500 kVA -> 52.3 kA.
- 208 V: 75 kVA 3.5% Z -> 5.9 kA; 112.5 kVA 3.5% -> 8.9 kA (dry-type Z varies widely, use nameplate).
- Use the minimum %Z (nameplate - 7.5% tolerance) for maximum duty when the nameplate is not yet known.

### Step 3 - Point-to-point (LV hand method)
- 3ph: f = (1.732 x L x I_sc) / (C x n x V_LL) ; M = 1 / (1 + f) ; I_sc(downstream) = M x I_sc(upstream).
- 1ph L-L: f = 2 L I / (C n V_LL); L-N: f = 2 L I / (C n V_LN) using L-N fault at transformer ~1.5 x 3ph for 3ph-4W.
- C = conductor constant (ft x A / V) from published tables (depends on size, material, raceway).
- Alternatively, impedance method: Z_total = Z_source + Z_xfmr + Z_cable (complex), I = V_LN / |Z_total|.

Bussmann "C" values, copper, three single conductors, 600 V (SPD handbook Table 4):

| Size | Steel conduit | Nonmagnetic | Size | Steel conduit | Nonmagnetic |
|---|---|---|---|---|---|
| 12 | 617 | 617 | 2/0 | 10,755 | 11,245 |
| 10 | 982 | 982 | 3/0 | 12,844 | 13,656 |
| 8 | 1,557 | 1,559 | 4/0 | 15,082 | 16,392 |
| 6 | 2,425 | 2,430 | 250 | 16,483 | 18,311 |
| 4 | 3,806 | 3,826 | 350 | 19,704 | 22,646 |
| 2 | 5,907 | 5,989 | 500 | 22,185 | 26,980 |
| 1/0 | 8,925 | 9,210 | 750 | 24,137 | 31,051 |
Values differ slightly between handbook editions; C values give less impedance than NEC Table 9 (75 C), so the method is mildly conservative for duty, not for minimum fault.

### Step 4 - Fault types
- 3-phase bolted: I3 = E / Z1 (usually max for ungrounded/resistance-grounded).
- SLG: I_SLG = 3E / (Z1 + Z2 + Z0 + 3Zf); can exceed I3 at solidly grounded wye secondaries of Delta-wye transformers.
- L-L: I_LL = 0.866 x I3.
- Resistance-grounded: I_SLG ~ V_LN / R_N.
- Delta-wye transformer: Z0 seen from the secondary = transformer Z only (primary source Z0 is blocked); secondary SLG reflects on primary as 0.577 pu of the equivalent 3ph current.

### Step 5 - ANSI duty calculations
| Network | Use | Machine impedances |
|---|---|---|
| 1/2-cycle (first cycle) | LV breakers/fuses interrupting; MV momentary (close-and-latch) | X''d, motors with multipliers |
| 1.5-4 cycle (interrupting) | MV breaker interrupting | Increased motor impedance, small motors dropped |
| 30-cycle | Relay settings, min fault | Generators X'd, no motors |
- X/R from separate R and X networks (IEEE method), not complex Z ratio.

Rotating-machine reactance multipliers (IEEE 3002.3 / C37.010 practice, applied to X''d):

| Machine | First-cycle network | Interrupting network |
|---|---|---|
| Synchronous generators | 1.0 | 1.0 |
| Synchronous motors | 1.0 | 1.5 |
| Induction motors > 1000 hp (<= 1800 rpm) or > 250 hp (3600 rpm) | 1.0 | 1.5 |
| Induction motors 50-1000 hp | 1.2 | 3.0 |
| Induction motors < 50 hp | 1.67 (or LV lumped model) | Neglect |
- Asymmetry: RMS asymmetrical factor at 1/2 cycle I_asym/I_sym = sqrt(1 + 2 e^(-2 pi / (X/R))); approximate peak factor sqrt(2) x (1 + e^(-pi/(X/R))).

| X/R | RMS asym factor | Peak factor | MF vs X/R 4.9 (peak basis) |
|---|---|---|---|
| 1.7 | 1.03 | 1.64 | 0.76 |
| 3.2 | 1.13 | 1.94 | 0.90 |
| 4.9 | 1.25 | 2.16 | 1.00 |
| 6.6 | 1.33 | 2.29 | 1.06 |
| 10 | 1.44 | 2.45 | 1.13 |
| 15 | 1.52 | 2.56 | 1.19 |
| 20 | 1.57 | 2.62 | 1.22 |
| 30 | 1.62 | 2.69 | 1.25 |

### Step 6 - Equipment evaluation
- LV test X/R: power CBs (C37.13 / UL 1066) 6.6 unfused (PF 15%), 4.9 fused; MCCBs (UL 489) >20 kA X/R 4.9, 10-20 kA 3.2, <= 10 kA 1.7; fuses X/R 4.9 (UL 248).
- If system X/R > test X/R, multiply duty by: MF = [1 + e^(-pi/(X/R)_sys)] / [1 + e^(-pi/(X/R)_test)] (peak-based, LV MCCB/ICCB) or per C37.13 RMS formula for unfused power breakers: MF = sqrt(1 + 2e^(-2pi/(X/R)_sys)) / sqrt(1 + 2e^(-2pi/6.6)).
- MV breakers (C37.010 / C37.04 rated on symmetrical basis at X/R 17): apply E/X multiplying factors for local vs remote sources when X/R > 17.
- Compare: device AIC >= duty (110.9); equipment SCCR >= available (110.10); busway/switchboard withstand; series ratings only if tested (240.86).
- Flag: >= 100% fail, 95-100% marginal.

### Step 7 - Report and labeling
- Single-line with fault kA and X/R at every bus.
- 110.24: field-marked maximum available fault current and date at non-dwelling service equipment; update when modified.
- Document utility data source, date, and the study's validity (re-run when system changes).

### Step 8 - Remedies when equipment is overdutied
| Remedy | Effect | Notes |
|---|---|---|
| Replace device/equipment with higher rating | Direct fix | Check bus bracing, not only breaker |
| Current-limiting fuses upstream (tested series rating) | Lets through lower peak | Only listed series combinations (240.86) |
| Higher-impedance transformer or current-limiting reactor | Reduces Isc | Worse voltage regulation, motor start dip |
| Open tie breaker (operating restriction) | Halves contribution | Must be interlocked, not procedural only |
| Split bus / separate transformers | Reduces fault level | Cost, space |

### Step 9 - Data quality
- Request utility data in writing (max and min, present and future); if unavailable, infinite bus at transformer primary is conservative for duty, not for arc flash.
- Field-verify transformer nameplates and cable lengths; length errors dominate LV results far from the source.
- Note software, version, and calculation standard (ANSI vs IEC) in the report.
- Model every operating scenario that can exist: normal, tie closed (momentary or continuous), generator paralleled, future utility upgrade.
- Inverter-based sources (PV, BESS) contribute only ~1.1-1.5 x rated current - get manufacturer fault data, do not model as synchronous machines.
- Keep the impedance model as the base for the coordination and arc flash studies so all three stay consistent.

## Checks & common mistakes
- Using infinite source when utility data is available (overly conservative for LV gear, unconservative for min fault/arc flash).
- Ignoring motor contribution at LV MCCs and switchgear.
- Treating X/R as Z ratio from complex reduction instead of separate R and X networks.
- Forgetting SLG can exceed 3ph near Delta-wye solidly grounded transformers.
- Not dividing cable impedance by number of parallel sets.
- Series ratings claimed without manufacturer-tested labeled combinations.
- Evaluating only max fault: minimum fault is needed for protective device sensitivity and arc flash.
- Applying the MCCB peak-based MF to an unfused LV power breaker (use the RMS formula and X/R 6.6).
- Point-to-point C value taken for nonmagnetic conduit when the run is in steel (overstates downstream fault current only slightly, but understates minimum).

## Output template
```markdown
# Short-Circuit Study - <Facility>
**Utility:** <MVA_sc, X/R, max/min> | **Base:** <MVA> | **Software/Method:** ...
## Impedance data
| Element | From-To | R pu | X pu | Source |
## Fault results
| Bus | kV | I3 sym kA | X/R | I_SLG kA | Asym kA (1/2 cyc) |
## Equipment duty evaluation
| Equipment | Device | Rating kA | Test X/R | Adjusted duty kA | % | Status |
## Recommendations (replace, series-rate, current-limiting fuses, higher Z transformer)
## 110.24 labels
## Assumptions / open items
```

## Standards referenced
IEEE 3002.3 (short-circuit studies; former IEEE 399 Brown Book), IEEE 551 (Violet Book), IEEE C37.010, C37.04, C37.13, C37.5; UL 489, UL 1066, UL 248; NFPA 70 Articles 110.9, 110.10, 110.24, 240.86; Eaton/Bussmann SPD handbook (point-to-point); IEC 60909 (for comparison only).

## Worked example
1,500 kVA, 13.8 kV-480 V, Z = 5.75%, X/R 7; utility 250 MVA, X/R 12. 80 ft of 4 sets 500 kcmil Cu in steel conduit to a 480 V MCC with 300 hp of motors.
- Base 1.5 MVA: Z_util = 1.5/250 = 0.0060 pu ; Z_xfmr = 0.0575 pu. Total ~0.0635 pu -> I = 1,804 / 0.0635 = 28.4 kA at transformer secondary.
- Cable: Z ~0.056 ohm/kft (R 0.029, X 0.048, Table 9 steel) x 0.08 / 4 = 0.0011 ohm; Z_base = 0.48^2/1.5 = 0.1536 ohm -> 0.0073 pu. Total 0.0708 pu -> 25.5 kA.
- Motors: 300 hp ~ 361 A (Table 430.250) x 4 = 1.4 kA -> MCC duty ~26.9 kA.
- X/R ~ 7.5 > MCCB test 4.9 -> MF = (1 + e^(-pi/7.5))/(1 + e^(-pi/4.9)) = 1.658/1.527 = 1.09 -> 29.2 kA adjusted duty -> 35 kA MCC bracing/breakers pass at 83%; specify 42 kA if a future 2,000 kVA transformer is possible (impedances were added as magnitudes - conservative).

### Worked example 2 - Point-to-point to a panel
1,000 kVA, 480 V, 5.75% (infinite primary) -> 20.9 kA at the switchboard; 200 ft of one set 4/0 Cu in steel conduit to panel P1.
- f = 1.732 x 200 x 20,900 / (15,082 x 1 x 480) = 1.00 -> M = 1/(1 + 1.00) = 0.50 -> I_sc at P1 = 10.5 kA.
- 14 kAIC fully rated breakers are adequate (75% duty, before any X/R adjustment); with two sets of 500 kcmil instead (C = 22,185), f = 0.34 -> 15.6 kA, so 14 kAIC would fail and 22 kAIC is needed.
- L-N fault at the switchboard ~1.5 x 20.9 = 31.4 kA (for single-pole device checks at the source end).
