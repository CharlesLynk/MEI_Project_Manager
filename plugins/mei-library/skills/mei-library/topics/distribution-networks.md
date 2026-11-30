---
name: distribution-networks
description: Designs, reviews and maintains utility primary/secondary distribution (overhead and underground, typically 4–35 kV) — feeder voltage drop and regulation (ANSI C84.1), conductor and transformer sizing, NESC (IEEE C2) clearances and loading districts, pole/guy checks, underground duct banks and burial depth, overcurrent coordination (fuses, reclosers), and reliability indices (IEEE 1366). Use when asked to "design a feeder extension", "check NESC clearance", "pole loading", "size a pad-mount transformer for a subdivision", "voltage drop on a primary feeder", "fuse-recloser coordination" or "SAIFI/SAIDI".
---
# Distribution Networks (Utility Overhead & Underground)

Task templates: [tasks/distribution-networks.md](../tasks/distribution-networks.md)

## When to use
- Line extensions, new services, subdivision/commercial underground residential distribution (URD).
- Feeder voltage drop, regulator/capacitor placement and conversion studies.
- NESC clearance and strength checks for new attachments, joint use, or field violations.
- Fuse, recloser and sectionalizer coordination on radial feeders.
- Reliability analysis and vegetation/inspection program planning.

## Inputs to ask for (if missing)
1. System: nominal voltage (e.g., 12.47Y/7.2 kV, 13.2 kV, 24.9 kV, 34.5 kV), grounded wye or delta, substation source impedance / available fault current.
2. Load: kVA per customer or customer count and class, diversity, growth, motor starting.
3. Route: lengths, terrain, road/rail/water crossings, buildings nearby, joint-use attachments.
4. Construction: overhead (pole class/height, framing, conductor type e.g., ACSR, AAC) or underground (cable type, duct bank, pad-mounts).
5. Loading district/zone (NESC Rule 250), extreme wind and ice data for the location.
6. Utility construction standards (company or RUS), protection philosophy (fuse saving vs. fuse blowing).

## Method
### Step 1 — Load estimate
- Residential: diversified kVA per home from utility tables or AMI data (e.g., 3–8 kVA/home diversified depending on climate, heating type, EVs).
- Commercial: connected load × demand factor; use peak interval data where available.
- Transformer sizing: diversified kVA with planned overload per IEEE C57.91 loading guide (residential transformers often loaded above nameplate at peak due to thermal time constants).

### Step 2 — Voltage drop
- Three-phase approximate: %VD = (P·R + Q·X) / (10 · kV_LL²), with P kW, Q kvar, R and X total ohms per phase.
- Uniformly distributed load along a section: equivalent to the total load lumped at the midpoint (half the drop of end-lumped).
- Single-phase lateral (line-to-neutral): the same kVA draws 3× the per-phase current of a balanced three-phase line and adds the neutral/earth return impedance, so %VD is several times the three-phase value — compute with Carson's equations or the utility's single-phase impedance tables.
- Service voltage limits: ANSI C84.1 Range A 114–126 V on a 120 V base (±5%); Range B 110–127 V tolerable for limited occurrences.
- Budget allocation example: primary 3–5%, transformer 1.5–2.5%, secondary/service 2–3%; set per company standard.

### Step 3 — Voltage regulation & var support
- Step-voltage regulators (±10% in 32 steps of 5/8%) with line-drop compensation (R and X settings in volts on 120 V base).
- Fixed/switched capacitor sizing ~ to cancel base kvar; 2/3 rule (place 2/3 of the reactive load at 2/3 of feeder length for uniform load) as a first estimate.
- Check high-voltage at light load after capacitors.

### Step 4 — Conductors and ampacity
- Overhead: ampacity per IEEE 738 (ambient, wind, emissivity, max conductor temperature); check sag at max temp.
- Underground: ampacity per IEEE 835 / Neher-McGrath (soil thermal resistivity, depth, duct bank configuration, load factor).
- Also check thermal withstand for fault current (I²t) and losses (evaluated cost).

### Step 5 — NESC (IEEE C2) overhead checks
| Topic | NESC rule |
|---|---|
| Vertical clearance above ground, roads, rail, water | Rule 232, Table 232-1 (at max sag: 120 °F, max operating temp, or ice condition per 232A) |
| Clearances between wires on different supports | Rule 233 |
| Clearance from buildings, signs, bridges, pools | Rule 234 |
| Clearances on the same structure (spacing, climbing space) | Rules 235, 236 |
| Loading districts (Heavy/Medium/Light/Warm Island) | Rule 250B, Table 250-1 (½ in, ¼ in radial ice, none) |
| Extreme wind / extreme ice with concurrent wind | Rules 250C, 250D |
| Grades of construction (B, C) | Section 24 (Rules 241–243) |
| Load factors and strength factors | Section 25–26 (Tables 253-1, 261-1) |
Use utility standard framing drawings and pole-loading software with the edition adopted by the state; the values below are the base table values — exceptions and footnotes (e.g., residential driveways, Rule 232C additions above 22 kV) can change them.

NESC Table 232-1 — vertical clearance above surfaces, ft (values identical in the 2007 and 2017 editions; 2023 application guides show the same rail and road values). Columns: (1) insulated comm, messengers, grounded guys, neutrals meeting 230E1, supply cables meeting 230C1; (2) supply cables 0–750 V meeting 230C2/C3 (e.g., triplex); (3) open supply 0–750 V, supply cables > 750 V meeting 230C2/C3; (4) open supply > 750 V to 22 kV phase-to-ground (covers 12.47Y/7.2, 24.9Y/14.4, 34.5Y/19.9 kV).
| Surface under the line | (1) | (2) | (3) | (4) |
|---|---|---|---|---|
| Track rails of railroads (non-electrified) | 23.5 | 24.0 | 24.5 | 26.5 |
| Roads, streets, other areas subject to truck traffic (truck > 8 ft) | 15.5 | 16.0 | 16.5 | 18.5 |
| Driveways, parking lots, alleys | 15.5 | 16.0 | 16.5 | 18.5 |
| Other land traversed by vehicles (cultivated, grazing, forest, orchards) | 15.5 | 16.0 | 16.5 | 18.5 |
| Spaces and ways subject to pedestrians or restricted traffic only | 9.5 | 12.0 | 12.5 | 14.5 |
| Water areas not suitable for sailboating | 14.0 | 14.5 | 15.0 | 17.0 |
| Sailboating water < 20 acres | 17.5 | 18.0 | 18.5 | 20.5 |
| Sailboating water 20–200 acres | 25.5 | 26.0 | 26.5 | 28.5 |
| Sailboating water 200–2,000 acres | 31.5 | 32.0 | 32.5 | 34.5 |
| Sailboating water > 2,000 acres | 37.5 | 38.0 | 38.5 | 40.5 |
| Boat ramps / rigging areas | +5 ft over the water area served | | | |
| Along (not overhanging) roads where vehicles unlikely to cross | 13.5 | 14.0 | 14.5 | 16.5 |
Governing sag (Rule 232A): largest final sag of 50 °C (120 °F) no wind, maximum design operating temperature, or 0 °C (32 °F) with the Rule 230/250 radial ice.

NESC Table 234-1 — clearance from buildings, ft (2017 values; columns: neutral meeting 230E1 / triplex 0–750 V / open supply > 750 V–22 kV):
| Clearance | Neutral | Triplex | 750 V–22 kV |
|---|---|---|---|
| Horizontal to walls, projections, windows, balconies | 4.5 | 5.0 | 7.5 |
| Vertical over roofs/projections not accessible to pedestrians | 3.0 | 3.5 | 12.5 |
| Vertical over balconies and roofs accessible to pedestrians | 10.5 | 11.0 | 13.5 |
| Over swimming pools — water surface or edge (234E, A) | 22.0 | 22.5 | 25.0 |
Horizontal clearances apply at rest and with conductor displaced by 6 lb/ft² wind (Rule 234A); grain bins have their own rule (234F).

NESC Table 250-1 — loading districts (Rule 250B):
| District | Radial ice | Horizontal wind pressure | Temperature | Constant k (lb/ft) |
|---|---|---|---|---|
| Heavy | 0.50 in | 4 lb/ft² | 0 °F | 0.30 |
| Medium | 0.25 in | 4 lb/ft² | 15 °F | 0.20 |
| Light | 0 | 9 lb/ft² | 30 °F | 0.05 |
| Warm Islands (≤ 9,000 ft) | 0 | 9 lb/ft² | 50 °F | 0.05 |

### Step 6 — Underground
- Burial depth, direct-buried supply cable (NESC Rule 352, Table 352-1): 0–600 V 24 in (600 mm); 601 V–50 kV 30 in (750 mm); > 50 kV 42 in (1.07 m). Utility standards often add depth (e.g., 36–42 in primary); NEC 300.5 governs customer-owned premises wiring.
- Separation from other underground structures: Rule 353 deliberate separation ≥ 12 in (300 mm) radial; otherwise Rule 354 random-separation conditions or conduit (Rule 320). Duct bank encasement and warning tape per utility standard.
- Pad-mount transformers: clearances to buildings/openings per utility and fire code; loop-feed with elbows and sectionalizing.
- Cable: concentric neutral, jacketed TRXLPE/EPR; test after installation (VLF withstand per IEEE 400.2).

### Step 7 — Protection coordination
- Fault currents at each device: 3-phase and line-to-ground (minimum fault at end of zone for reach).
- Fuse-to-fuse: total clearing time of protecting fuse ≤ 75% of minimum melt of protected fuse (common practice).
- Fuse saving: recloser fast curve clears temporary faults before lateral fuse damage; slow curve allows fuse to clear permanent faults.
- Transformer fuses: carry inrush (~12× for 0.1 s, ~25× for 0.01 s rule of thumb) and cold-load pickup, protect against damage curve (IEEE C57.109).
- Arrester ratings per IEEE C62.22 (MCOV vs. system grounding).

### Step 8 — Reliability (IEEE 1366)
- SAIFI = Σ customers interrupted / total customers served.
- SAIDI = Σ customer-minutes interrupted / total customers served.
- CAIDI = SAIDI / SAIFI. MAIFI for momentaries.
- Major event days by the 2.5 beta method; report with and without MEDs.
- Improve with sectionalizing, automation (FLISR), tree trimming cycles, animal guards, lightning protection.

### Step 9 — Inspection and maintenance program
| Asset | Typical activity | Notes |
|---|---|---|
| Poles | Visual + sound-and-bore/resistance drilling; groundline treatment | Cycle per utility/state rule (often 8–12 yr); remaining strength vs. NESC grade |
| Overhead lines | Patrol, IR scan of connectors/splices, drone inspection | NESC Rule 214 requires inspections at intervals experience shows necessary |
| Vegetation | Cycle trimming, hazard tree removal | Biggest SAIFI driver on many feeders |
| Pad-mounts, switches | Visual, IR, oil leaks, locks/penta bolts, signage | Public safety |
| URD cable | Fault history, VLF/tan delta or PD testing, injection or replacement | Prioritize by failures per mile |
| Reclosers/regulators/capacitors | Operation counters, controls, battery | Seasonal capacitor checks |

### Step 10 — Field clearance check (existing span)
1. Measure conductor height at the lowest point with a hot-stick/laser rangefinder; record conductor temperature (or load and ambient) and time.
2. Model sag at the NESC governing condition (Rule 232A) from the measured sag using ruling span and conductor properties (sag-tension software).
3. Compare the governing-condition height to Table 232-1 (plus Rule 232C additions above 22 kV to ground).
4. Document violations with photos, GPS, attachment owner; joint users must correct their own attachments.

## Checks & common mistakes
- Voltage drop with only R (ignoring X) on overhead primary — X dominates on larger conductors.
- Clearance checked at installation sag, not at the NESC governing condition.
- Ignoring joint-use attachments when evaluating pole loading.
- Fuse coordination with available fault current from the substation bus only (not at the device).
- Transformers sized to connected load (oversized → high no-load losses) or ignoring EV/heat pump growth.
- Using outdated NESC edition; states adopt editions on different timelines.
- Underground route without as-built depth records (hand-off to as-built-documentation).
- Treating a 34.5Y/19.9 kV line as "over 22 kV" — Table 232-1 voltages are phase-to-ground for effectively grounded systems.
- Comparing a field height measured on a cool morning to Table 232-1 without correcting to the governing sag.
- Assuming NEC burial depths apply to utility-owned cable (NESC Table 352-1 governs the utility side).
- Ignoring Rule 232C clearance additions for higher-voltage lines and altitude above 3,300 ft.

## Output template
```markdown
# Distribution Design Memo — [Feeder/Project] — Rev [__]
**System:** [kV, config] | **Source fault:** [3φ/SLG kA] | **NESC edition / district:** [__]
## 1. Load summary
| Section | Customers | Diversified kVA | Growth |
## 2. Conductor & transformer selection
## 3. Voltage drop
| Node | Cum. length | P/Q | %VD primary | %VD total | ANSI C84.1 Range A? |
## 4. NESC clearance & strength checks
| Span/Pole | Rule | Required | Design | OK? |
## 5. Protection coordination (devices, curves, margins)
## 6. Underground details (depth, duct, pad-mount locations)
## 7. Reliability impact & recommendations
## 8. Bill of materials / staking sheet summary
```

## Standards referenced
IEEE C2-2023 National Electrical Safety Code (Rules 214, 232 and Table 232-1, 233, 234 and Table 234-1, 235, 236, 250 and Table 250-1, 253, 261, 320, 352 and Table 352-1, 353, 354), ANSI C84.1 (voltage ratings), IEEE C57.91 (loading guide), IEEE C57.109 (through-fault duration), IEEE 738, IEEE 835, IEEE 400.2, IEEE 1366 (reliability indices), IEEE C62.22 (arresters), IEEE 1410 (lightning performance), USDA RUS bulletins (e.g., 1724E series, distribution construction specs).

## Worked example
12.47Y/7.2 kV three-phase overhead extension, 2.4 mi of 336.4 kcmil ACSR (R ≈ 0.31 Ω/mi, X ≈ 0.64 Ω/mi, approximate — use the utility conductor table); load 3,000 kW at 0.95 PF (Q = 986 kvar) uniformly distributed.
- Lumped at midpoint: L = 1.2 mi → R = 0.372 Ω, X = 0.768 Ω.
- %VD = (3,000 × 0.372 + 986 × 0.768) / (10 × 12.47²) = (1,116 + 757) / 1,555 = 1.20%.
- Upstream feeder drop already 2.3% → 3.5% at extension end; transformer 2% + secondary 2.5% → 8.0% total = 9.6 V on a 120 V base.
- With the substation bus regulated to 123 V: 123 − 9.6 = 113.4 V at the last customer < 114 V (ANSI C84.1 Range A minimum) → fails at peak.
- Action: 2/3 rule → 2/3 × 986 ≈ 660 kvar at 2/3 × 2.4 = 1.6 mi → install a 600 kvar switched bank (do not exceed the feeder's minimum-load kvar or it will run leading); set substation LTC/regulator LDC; recheck light-load overvoltage. Lateral fuses 65T coordinate with upstream 100T (TCT 65T at 1,800 A ≤ 75% of 100T MMT — verify on curves).

### Worked example 2 — road crossing clearance check
12.47Y/7.2 kV open primary (column 4) crossing a county road with truck traffic; required 18.5 ft at governing sag. Neutral (column 1) required 15.5 ft.
- Field: phase lowest point 20.4 ft, neutral 17.9 ft, measured at 21 °C conductor temperature (light load, morning).
- Sag-tension model (ruling span 250 ft, 1/0 ACSR): sag 3.2 ft at 21 °C → 4.6 ft at 50 °C (120 °F), 4.3 ft with 0.5 in ice (heavy district) → governing = 50 °C, +1.4 ft.
- Governing heights: phase 20.4 − 1.4 = 19.0 ft ≥ 18.5 → OK (margin 0.5 ft); neutral 17.9 − 1.4 = 16.5 ft ≥ 15.5 → OK (neutral sag change assumed equal — model it separately in practice).
- If the line is rated for 75 °C operation, rerun at 75 °C (Rule 232A2) — the margin likely disappears; document the design maximum operating temperature in the memo.
