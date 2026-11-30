---
name: indoor-substations
description: Designs indoor unit substations and electrical rooms/vaults - transformer type and kVA selection (dry-type, cast-coil, less-flammable liquid), MV primary switch and fuse, LV switchgear, NEC 450 room and vault rules, ventilation and heat loss, working clearances, floor loading and arrangement. Use when asked to "design an indoor substation", "size a unit substation transformer", "do I need a transformer vault", "ventilate a transformer room", "lay out an electrical room" or "select primary fuses for a transformer".
---
# Indoor Substations

Task templates: [tasks/indoor-substations.md](../tasks/indoor-substations.md)

## When to use
- Unit substations (MV primary section + transformer + LV switchgear) inside buildings, plants, data centers, hospitals.
- Choosing transformer technology for indoor use and deciding if a vault or rated room is required.
- Sizing transformer kVA, primary protection, secondary main and bus.
- Electrical room layout, ventilation and heat rejection, access and equipment removal paths.

## Inputs to ask for (if missing)
1. Primary voltage, available fault MVA/kA, grounding of the MV system, BIL class.
2. Secondary voltage and connected/demand load (kVA), growth allowance, load profile (nonlinear %).
3. Configuration: single-ended, double-ended (secondary selective), N+1.
4. Building constraints: room dimensions, ceiling height, floor rating, access route, fire rating of construction, sprinkler.
5. Ambient and room HVAC capability; altitude.
6. Owner preference: dry-type VPI vs cast-coil vs liquid (FR3/K-class), temperature rise, efficiency (DOE 2016 / 2029 levels).

## Method
### Step 1 - Size the transformer
- kVA >= demand kVA x (1 + growth 20-25%); FLA = kVA / (1.732 x kV).
- Standard sizes: 500, 750, 1000, 1500, 2000, 2500, 3000, 3750 kVA.
- Double-ended: each transformer carries the whole substation with tie closed - use AA/FA (fan-cooled +33% dry-type) rating for the contingency.
- Double-ended contingency check: total demand <= one transformer's FA rating; main and tie breakers rated for that current; if not, add automatic load shedding on tie closure.
- Tie scheme: two mains + N.O. tie with key or electrical interlock (main-tie-main, 2-of-3); closed-transition transfer only if both sources are synchronized and the gear is rated for the paralleled fault level.
- Nonlinear loads: K-factor (K-4/K-13) or derate per IEEE C57.110.
- Typical %Z: 5.75% for 750-2500 kVA (dry/cast often 5.75-7%); nameplate tolerance +/-7.5% (two-winding); higher Z reduces LV fault but increases voltage regulation.

### Step 2 - Choose technology
| Type | Indoor rules (NEC 450) | Notes |
|---|---|---|
| Dry-type VPI, 150 C rise | 450.21(B): > 112.5 kVA in a transformer room of fire-resistant construction (min 1 h). Exceptions: Class 155+ insulation with a fire-resistant heat-insulating barrier or 6 ft horizontal / 12 ft vertical separation from combustibles; or Class 155+ and completely enclosed except ventilation openings | Common, economical |
| Cast-coil | Same as dry; better for moisture, harsh environments | Higher cost, lower losses options |
| Less-flammable liquid (K-class, e.g. natural ester) | 450.23: no vault if listed, liquid confinement, sprinkler or space separation per listing | High overload capacity, compact |
| Mineral oil | 450.26: vault required (Part III), except <= 112.5 kVA in a vault-like room of 4 in reinforced concrete | Avoid indoors |
| Dry-type > 35 kV | 450.21(C): vault | - |
- Temperature rise options: 150 C (standard, 220 C insulation), 115 C, 80 C (longer life, overload margin ~ +15% / +30%).

### Step 3 - Primary protection (NEC 450.3(A), over 1000 V)
Table 450.3(A), maximum % of transformer rated current:

| Location / Z | Primary CB | Primary fuse | Secondary > 1000 V CB / fuse | Secondary <= 1000 V CB or fuse |
|---|---|---|---|---|
| Any location, Z <= 6% | 600% | 300% | 300% / 250% | 125% |
| Any location, 6% < Z <= 10% | 400% | 300% | 250% / 225% | 125% |
| Supervised, primary only | 300% | 250% | not required | not required |
| Supervised, Z <= 6% | 600% | 300% | 300% / 250% | 250% |
| Supervised, 6% < Z <= 10% | 400% | 300% | 250% / 225% | 250% |
- Note 1: where the percentage does not match a standard size, the next higher standard (<= 1000 V) or commercially available (> 1000 V) rating is permitted.
- Fuse selection (E-rated current-limiting or power fuse): >= 1.4-2 x FLA to ride through inrush (~12 x FLA for 0.1 s) and cold-load pickup; curve left of transformer damage curve (IEEE C57.109 / C57.12.59).
- Primary switch: load-break interrupter (C37.20.3) or vacuum breaker with relays when > ~2.5-3 MVA or for selective coordination.

E-rated fuse definition (IEEE C37.46): 100E and below melt in 300 s at 200-240% of the E rating; above 100E melt in 600 s at 220-264%. A 100E fuse therefore does not melt below ~200 A even with long overloads - the secondary main provides overload protection.

Dry-type temperature classes (IEEE C57.12.01, 30 C average / 40 C max ambient):

| Insulation system | Average winding rise | Typical use |
|---|---|---|
| 220 C | 150 C | Standard VPI / cast-coil |
| 220 C | 115 C | Longer life, ~15% overload margin |
| 220 C | 80 C | Data centers, ~30% overload margin, lower losses |
| 185 C | 115 C | Older designs |
| 150 C | 80 C | Small units |

### Step 4 - Secondary switchgear
- Main breaker frame >= 125% FLA for continuous (or 100%-rated); LV power circuit breakers (UL 1066 / C37.13, in UL 1558 switchgear) for 3000-4000 A mains.
- Short-circuit at secondary (infinite primary): Isc = FLA / Z_pu. Add motor contribution ~4 x motor FLA.
- GFP (230.95/215.10/240.13) and arc energy reduction (240.87) for >= 1200 A.
- Neutral grounding: secondary is separately derived (250.30) - system bonding jumper at transformer or first disconnect (only one point), GEC to building electrode system.

### Step 5 - Room layout
- Working space 110.26 (LV) and 110.34 (MV); two exits for >= 1200 A equipment > 6 ft wide (110.26(C)(2)); doors within 25 ft of working space open outward with listed panic hardware (110.26(C)(3)).
- Equipment removal path: largest shipping split, door size, ramp; transformer jacking/rolling space.
- Dedicated space 110.26(E): no foreign piping/ducts in zone above equipment up to 6 ft or structural ceiling.
- Clearances to walls for transformer ventilation: per manufacturer (often 6-12 in); 450.9 requires ventilation openings unobstructed.
- Floor loading: dry transformers 2,500 kVA ~ 12,000-16,000 lb; switchgear 1,500-2,500 lb per section - check slab and housekeeping pad (3.5-4 in).

### Step 6 - Ventilation and heat
- Heat to remove = no-load + load losses at expected load: P_loss = P_NL + P_LL x (load/rated)^2. Typical dry-type 1500 kVA total losses ~ 1.5-2.5% of kVA at full load (check DOE efficiency tables and vendor test data).
- Airflow: CFM = 3.16 x W / dT(F) (sea level). Typical dT 15-20 F.
- Vaults: 450.45 - natural ventilation openings >= 3 in2 per kVA of transformer capacity in service, never less than 1 ft2 net; ventilation to outdoors.
- Keep room <= 40 C (104 F) max and <= 30 C average over 24 h (IEEE C57.12.01 usual service conditions) for rated life.

### Step 7 - Vault requirements (where a vault is required, 450 Part III)
- Walls, roof and floor: 3-h fire rating (450.42); 6 in reinforced concrete is typical; 1-h permitted with automatic sprinkler, water spray, CO2 or halon protection (450.42 Exception).
- Doors: 3-h rated, tight-fitting (450.43(A)); 4 in sill to contain oil of the largest transformer (450.43(B)); locked, open outward with panic hardware (450.43(C)).
- Drainage where practicable for vaults > 100 kVA (450.46); no foreign piping or ducts (450.47); no storage (450.48).

### Step 8 - Supporting systems
- DC control power (battery) for breakers with shunt trip/relays; station batteries per IEEE 485.
- Lighting >= 30-50 fc at equipment fronts, emergency lighting (110.26(D)).
- Arc flash labels (110.16), signage, fire detection, oil containment for liquid units.

### Step 9 - Quick reference (480 V secondary, infinite primary)
| kVA | Sec. FLA (A) | Typical main | Isc @ 5.75% Z (kA) | Approx. footprint (xfmr + LV gear) |
|---|---|---|---|---|
| 750 | 902 | 1200 A | 15.7 | ~ 12 ft lineup |
| 1,000 | 1,203 | 1600 A | 20.9 | ~ 14 ft |
| 1,500 | 1,804 | 2000-2500 A | 31.4 | ~ 16-18 ft |
| 2,000 | 2,406 | 3000 A | 41.8 | ~ 18-20 ft |
| 2,500 | 3,007 | 4000 A | 52.3 | ~ 20-24 ft |
Footprints are planning values only - confirm with vendor drawings (depth typically 6-8 ft plus working space).

### Step 10 - Specification and submittal points
- Transformer: kVA (AA/FA), BIL (95 kV for 15 kV class primary), taps 2 x 2.5% FCAN/FCBN, %Z tolerance +/-7.5%, sound level (NEMA ST 20), efficiency, temperature monitoring.
- Primary section: interrupter switch with key interlock to secondary main, fuse spare set, viewing window, surge arresters.
- LV gear: bus material and rating, AIC, metering, GFP, 240.87 method, provisions for future sections.
- Factory tests (IEEE C57.12.91 dry-type), field tests (NETA ATS).

## Checks & common mistakes
- Dry-type over 112.5 kVA placed in a non-rated room with combustibles.
- Room HVAC sized for people, not transformer losses.
- Primary fuse too small -> nuisance blowing on energization; too big -> no transformer protection.
- Double bonding of neutral (at transformer and at switchgear) creating parallel neutral current paths.
- No path to replace a transformer without demolishing walls.
- LV gear AIC chosen with utility transformer Z, ignoring motor contribution and future larger transformer.
- Using the supervised-location 250% secondary limit in a location that does not meet the "supervised" definition (qualified persons monitor and service).
- Secondary main sized to the FA rating while the cables and bus are sized to the AA rating.
- Vault doors or sill omitted for liquid units because the room "looks like" a vault - 450.43 details are part of the rating.
- Momentary paralleling of two transformers through the tie not included in the LV gear fault rating (fault level roughly doubles).
- Isc computed with nominal %Z: the -7.5% tolerance raises the actual fault current by ~8%.

## Output template
```markdown
# Indoor Unit Substation - <Tag/Location>
**Primary:** <kV, fault kA, BIL> | **Secondary:** <V> | **Configuration:** single/double-ended
## Transformer
| kVA (AA/FA) | Type | Rise | %Z | K-factor | FLA pri/sec | Losses kW |
## Primary protection
| Device | Rating | Inrush check | Damage curve check | 450.3(A) limit |
## Secondary switchgear
| Main | Bus A | AIC | GFP | 240.87 method |
## Room requirements
| Item | Requirement | Reference | Provided |
## Ventilation
| Heat kW | dT | CFM | Openings (vault) |
## Assumptions / open items
```

## Standards referenced
NFPA 70 Articles 110 Parts II-III, 230.95, 240.87, 250.30, 450 (Parts I-III); IEEE C57.12.01 (dry), C57.12.00 (liquid), C57.110 (harmonics), C57.109 / C57.12.59 (through-fault), C57.96 (dry loading); IEEE C37.20.1/.2/.3, C37.13; UL 1558, UL 1066, UL 891, UL 1562 (MV dry transformers); DOE 10 CFR 431; IEEE 485; NFPA 70E (labels).

## Worked example
13.8 kV to 480Y/277 V, demand 1,150 kVA, 25% growth -> 1,440 kVA -> 1,500 kVA dry-type VPI 150 C, AA/FA 2,000 kVA, Z = 5.75%.
- FLA primary = 1500 / (1.732 x 13.8) = 62.8 A; secondary = 1500 / (1.732 x 0.48) = 1,804 A -> 2,000 A main, 100% rated (125% limit = 2,255 A, so 2,000 A is within 450.3(A)).
- Secondary Isc = 1,804 / 0.0575 = 31.4 kA + motors 400 hp (~480 A x 4 = 1.9 kA) = 33.3 kA -> 42 kA or 65 kA gear (with -7.5% Z tolerance ~36 kA, still < 42 kA).
- Primary fuse: 100E or 125E (1.6-2 x FLA) -> check below damage curve and above 12 x 62.8 = 754 A at 0.1 s; 450.3(A) max 300% = 188 A -> OK.
- Losses ~ 2% of 1,500 = 30 kW -> CFM = 3.16 x 30,000 / 15 = 6,320 CFM (or 8.5 tons of cooling).
- Room: 1-h rated (450.21(B)), two exits (2,000 A gear > 6 ft wide), outward-opening panic doors.

### Worked example 2 - 750 kVA, 12.47 kV primary
- Primary FLA = 750 / (1.732 x 12.47) = 34.7 A; inrush point 12 x 34.7 = 417 A at 0.1 s.
- Fuse 1.5-2 x FLA = 52-69 A -> 65E; 450.3(A) any location Z <= 6% max 300% = 104 A -> OK.
- Secondary FLA = 902 A; 125% = 1,128 A -> 1,200 A main (next standard size, Note 1); Isc = 902 / 0.0575 = 15.7 kA -> 25 kA min, 35 kA preferred.
- Losses ~ 2% = 15 kW -> 3.16 x 15,000 / 15 = 3,160 CFM or ~4.3 tons of cooling.
