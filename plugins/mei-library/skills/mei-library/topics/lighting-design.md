---
name: lighting-design
description: Designs interior, exterior and emergency lighting - IES illuminance targets, lumen (zonal cavity) method, point-by-point calculation, light loss factors, uniformity, glare, fixture selection (LED lm/W, CCT, CRI, L70), controls and energy code LPD compliance (ASHRAE 90.1 / IECC), and NFPA 101 egress lighting. Use when asked to "how many fixtures do I need", "do a lighting calc", "check foot-candles", "meet LPD", "design egress lighting", "lay out parking lot lights", "select LED fixtures" or "write a lighting controls narrative".
---
# Lighting Design

Task templates: [tasks/lighting-design.md](../tasks/lighting-design.md)

## When to use
- Fixture quantity and layout for offices, classrooms, warehouses, manufacturing, retail, healthcare.
- Exterior and site lighting (parking lots, walkways, facades) with light trespass limits.
- Emergency/egress lighting compliance.
- LED retrofit evaluation (energy, payback, light levels).
- Energy code compliance documents (LPD and controls).

## Inputs to ask for (if missing)
1. Space type, dimensions (L x W), ceiling height, work-plane height (typically 2.5 ft / 0.76 m), mounting height.
2. Surface reflectances (ceiling / wall / floor; default 80/50/20 offices, 50/30/20 industrial).
3. Task and target illuminance (horizontal and vertical), age of occupants, uniformity requirements.
4. Fixture candidates: lumens, wattage, photometric file (IES/LDT), CCT, CRI, distribution.
5. Environment: dirt level (clean/medium/dirty), cleaning interval, ambient temperature, wet/hazardous rating.
6. Code basis: energy code edition, local exterior lighting zone (LZ0-LZ4), NFPA 101 edition.
7. Controls expectations (occupancy, daylight, networked, tunable white).

## Method
### Step 1 - Target illuminance (typical maintained design values from IES practice)
| Space | fc | lux |
|---|---|---|
| Open/private office (desk) | 30-50 | 300-500 |
| Classroom | 30-50 | 300-500 |
| Conference room | 30 | 300 |
| Corridor / stairs | 5-10 | 50-100 |
| Warehouse, bulk storage | 10-20 | 100-200 |
| Warehouse, active picking | 20-30 | 200-300 |
| Manufacturing, medium assembly | 50-75 | 500-750 |
| Fine inspection | 100-200+ | 1000-2000+ (task lights) |
| Retail sales floor | 30-75 | 300-750 |
| Parking garage (general) | 2-5 avg (min ~1) | 20-50 |
| Surface parking lot | 0.5-2 avg | 5-20 |
1 fc = 10.76 lux. IES targets in the current RPs (RP-1 offices, RP-7 industrial, RP-8 roadway/parking, RP-20 garages) vary with occupant age and task category; these ranges are planning values - confirm against the RP the owner or AHJ references.

### Step 2 - Light loss factor
- LLF = LLD x LDD x (other factors: ballast/driver, ambient temperature, voltage, surface depreciation).
- LED LLD at L70 basis = 0.70 (or use L80/L90 from TM-21 projection at design hours); LDD clean 0.90-0.95, medium 0.85, dirty 0.75-0.80.
- Typical overall LLF for LED interior: 0.75-0.85.
- TM-21 projections may not be reported beyond 6x the LM-80 test duration - do not claim L90 at 100,000 h from 6,000 h data.

### Step 3 - Lumen (zonal cavity) method
- Room cavity ratio: RCR = 5 h_rc (L + W) / (L x W), h_rc = mounting height - work plane.
- Coefficient of utilization CU from fixture photometric table at RCR and reflectances.
- N = (E x A) / (lumens per fixture x CU x LLF).
- Achieved E = N x lumens x CU x LLF / A.
- Spacing: keep S/MH <= fixture spacing criterion (SC from photometric report) for uniformity.
- Pendant fixtures: use ceiling cavity ratio CCR = 5 h_cc (L + W)/(L x W) and effective ceiling reflectance before reading CU.

### Step 4 - Point-by-point (verification)
- Horizontal: E_h = I(theta) x cos(theta) / d^2 = I x cos^3(theta) / h^2 (I in cd, h in ft -> fc; in m -> lux).
- Vertical: E_v = I x cos^2(theta) x sin(theta) / h^2 (for face/vertical planes).
- Use software (AGi32, DIALux evo, Visual) with photometric files for final design; grid 2-5 ft spacing.
- Uniformity targets: max/min <= 3:1 to 4:1 interior general; avg/min <= 4:1 parking (IES RP-8 / RP-20 guidance); max/min <= 20:1 parking lots common in specifications.

### Step 5 - Fixture selection
- Efficacy: modern LED troffers 110-150 lm/W; high-bays 130-170 lm/W.
- CCT 3000-4000 K offices/schools; 4000-5000 K industrial; CRI >= 80 (>= 90 healthcare exam, retail).
- Glare: UGR <= 19 offices (CIE practice), shielding/cutoff; BUG rating for exterior (B-U-G per IES TM-15).
- Listings: UL 1598 luminaires; DLC QPL for utility rebates; wet/damp locations; Class I Div 2 where classified.

### Step 6 - Energy code compliance
- LPD (W/ft2): space-by-space or building area method - ASHRAE 90.1 Table 9.5.1 / 9.6.1 or IECC C405.3; confirm the edition the jurisdiction adopted.
- Controls: occupancy/vacancy sensors, automatic time-switch, daylight-responsive controls in sidelit/toplit zones, multilevel (bi-level) control, exterior dusk-to-dawn + reduction 50% after hours (90.1 9.4.1 / IECC C405.2).
- NEC 220.12(B): energy code LPD may be used for general lighting load when monitoring system and demand-limit conditions are met.

ASHRAE 90.1 building area method LPD (W/ft2):

| Building type | 90.1-2016 | 90.1-2019 |
|---|---|---|
| Office | 0.79 | 0.64 |
| Retail | 1.06 | 0.84 |
| School/university | 0.81 | 0.72 |
| Warehouse | 0.48 | 0.45 |
| Manufacturing facility | 0.90 | 0.82 |
| Hotel/motel | 0.75 | 0.56 |
| Parking garage | 0.15 | 0.18 |
Space-by-space examples (90.1-2019): open-plan office 0.61, classroom 0.71, hotel guest room 0.41, warehouse medium-to-bulky storage 0.33.

### Step 7 - Emergency and egress lighting (NFPA 101 7.9 / NEC 700)
- Initial average >= 1 fc (10.8 lux), minimum >= 0.1 fc at any point along egress path at floor; max/min <= 40:1; 90 min duration; may decline to 0.6 fc avg / 0.06 fc min at end.
- Exit signs per NFPA 101 7.10; unit equipment (NEC 700.12) or generator; transfer <= 10 s.
- Monthly 30-s and annual 90-min tests (NFPA 101 7.9.3).
- Emergency fixtures on normal circuits need listed transfer devices (UL 924) or a branch circuit emergency lighting transfer switch (700.25 / 700.26).

### Step 8 - Circuiting
- 277 V lighting circuits typically 20 A, loaded <= 16 A continuous (80%); LED driver inrush may limit fixtures per breaker (check manufacturer).
- 0-10 V dimming wiring classification (Class 1 vs Class 2, 725 / 2023 NEC Article 724/725 reorganization), separation from power.
- Typical capacity: 16 A x 277 V = 4,432 W per circuit -> ~138 fixtures at 32 W by load, but inrush often caps it near 30-60 drivers per 20 A breaker.

### Step 9 - Exterior lighting
- Lighting zones (90.1 / IECC / IES-IDA MLO): LZ0 undeveloped, LZ1 rural/dark, LZ2 suburban, LZ3 urban, LZ4 high-activity; allowances rise with zone.
- Choose BUG limits per zone (TM-15); full cutoff (U0) luminaires for parking.
- Pole spacing ~ 4-5 x mounting height for Type III/IV/V distributions; verify with point-by-point.

### Step 10 - LED retrofit evaluation
- Energy savings kWh/yr = (W_existing - W_new) x fixtures x operating hours / 1000; add controls savings (occupancy 20-40%, daylight 20-40% in perimeter zones) on the reduced load.
- Simple payback = (material + labor - rebates) / (kWh saved x blended $/kWh + maintenance savings).
- Re-check light levels: a one-for-one lamp swap at lower lumens often falls below target; model with new photometry.
- Typical existing loads: 2-lamp T8 troffer ~59 W input; 400 W metal halide high-bay ~455 W input with ballast.
- Example: 100 x 400 W MH (455 W) -> 100 x 160 W LED at 4,000 h/yr saves 100 x 295 x 4,000 / 1000 = 118,000 kWh/yr.

## Checks & common mistakes
- Using initial lumens without LLF (over-promises light levels).
- Fixture count from lumen method without spacing check -> dark spots between rows.
- Ignoring vertical illuminance in warehouses (rack faces) and classrooms (whiteboards).
- LPD computed with nominal fixture watts instead of listed input watts.
- Emergency lighting checked by average only; minimum points fail at corridor turns and stairs.
- Exterior fixtures with uplight exceeding BUG limits for the lighting zone.
- LED driver inrush tripping breakers when too many fixtures per circuit.
- Using 90.1-2016 allowances where 90.1-2019 (or a later IECC) is adopted - allowances dropped 10-25%.
- Retrofit savings claimed with lamp watts instead of measured or listed system input watts (ballast losses ignored).
- Daylight zones drawn without checking the 90.1 sidelit/toplit area definitions (window head height, skylight area).
- Lumen method used for high-rack aisles - racks block light; use point-by-point with rack geometry.

## Output template
```markdown
# Lighting Design - <Space/Project>
**Space:** <type, L x W x H> | **Target:** <fc/lux> | **Reflectances:** <c/w/f> | **Code:** <90.1/IECC ed>
## Calculation
| Item | Value |
| RCR | |
| Fixture / lumens / W | |
| CU | |
| LLF (LLD x LDD) | |
| Fixtures required / provided | |
| Maintained avg fc | |
| Max/min, avg/min | |
## Layout (rows x columns, spacing, S/MH vs SC)
## LPD check
| Space | Area | Installed W | W/ft2 | Allowed | Status |
## Controls narrative
## Emergency lighting
## Assumptions / open items
```

## Standards referenced
IES Lighting Handbook 10th ed.; ANSI/IES RP-1 (offices), RP-7 (industrial), RP-8 (roadway and parking), RP-20 (parking facilities), LM-79, LM-80, TM-21, TM-15 (BUG); ASHRAE/IES 90.1 Section 9; IECC C405; NFPA 101 7.9-7.10; NFPA 70 Articles 410, 700, 220.12; UL 1598, UL 924 (emergency); DesignLights Consortium QPL.

## Worked example
Office 60 x 40 ft, 9 ft ceiling, work plane 2.5 ft, reflectances 80/50/20, target 35 fc. 2x4 LED troffer 4,000 lm, 32 W.
- h_rc = 9 - 2.5 = 6.5 ft; RCR = 5 x 6.5 x (60 + 40)/(60 x 40) = 3,250/2,400 = 1.35 -> CU ~0.80 (from photometric table).
- LLF = LLD 0.85 (L85 at design hours, TM-21) x LDD 0.95 (clean office) = 0.81.
- N = 35 x 2,400 / (4,000 x 0.80 x 0.81) = 84,000 / 2,592 = 32.4 fixtures.
- Layout: 8 x 4 = 32 gives 10 ft row spacing -> S/MH = 10/6.5 = 1.54 > fixture SC 1.3 (uniformity risk). Use 7 x 5 = 35 fixtures: 8.6 x 8.0 ft -> S/MH 1.32 -> about at SC, acceptable after point-by-point check.
- Achieved: 35 x 2,592 / 2,400 = 37.8 fc maintained.
- LPD = 35 x 32 W / 2,400 ft2 = 0.47 W/ft2 -> below the 90.1-2019 office allowance 0.64 (space-by-space open office 0.61); add occupancy + daylight zone controls along windows; trim high-end to 35 fc to save energy.

### Worked example 2 - Warehouse high-bay
200 x 100 ft, mounting 30 ft, active picking 20 fc, reflectances 50/30/20, LED high-bay 24,000 lm / 160 W.
- h_rc = 27.5 ft; RCR = 5 x 27.5 x 300 / 20,000 = 2.06 -> CU ~0.80 (photometric table).
- LLF = LLD 0.90 (L90 at design hours) x LDD 0.85 (medium) = 0.765 -> 14,688 maintained lm per fixture.
- N = 20 x 20,000 / 14,688 = 27.2 -> 28 fixtures (7 x 4): 28.6 x 25 ft spacing, S/MH = 1.04 -> OK for typical SC ~1.0-1.3.
- Achieved 20.6 fc; LPD = 28 x 160 / 20,000 = 0.22 W/ft2 < 0.45 (90.1-2019 warehouse) -> OK; add occupancy-based high/low dimming per aisle.
