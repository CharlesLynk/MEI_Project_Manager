---
name: lightning-protection
description: Assesses lightning risk and designs or reviews lightning protection systems (LPS) per NFPA 780 and UL 96A - strike frequency vs tolerable frequency, Class I/II materials, rolling sphere and protective angle zones, strike termination spacing, down conductors, grounding, bonding/side-flash distance and surge protection. Use when asked to "do a lightning risk assessment", "does this building need lightning protection", "lay out air terminals", "rolling sphere check", "size down conductors", "side flash distance", "NFPA 780 review" or "UL Master Label requirements".
---
# Lightning Protection

Task templates: [tasks/lightning-protection.md](../tasks/lightning-protection.md)

## When to use
- Deciding whether a structure needs an LPS (owner, insurer or AHJ request).
- Designing strike termination, conductor and grounding layout for a building, tank, tower or industrial structure.
- Reviewing a contractor's LPS shop drawing or inspecting an existing system (UL 96A / LPI-175 certification).
- Coordinating SPDs at service entrance and signal entries as part of a complete protection scheme.
- Post-strike damage evaluation.

## Inputs to ask for (if missing)
1. Structure dimensions (L x W x H, roof shape, penthouses, rooftop equipment) and height of tallest point.
2. Location: county/state and lightning ground flash density Ng (flashes/km2/yr) from a lightning detection network map.
3. Construction (structural steel, concrete, wood, roof material), contents value/flammability, occupancy, consequence of outage.
4. Surroundings: taller structures within 3H, hilltop, isolated.
5. Soil type and resistivity if known, existing grounding electrode system, foundation details.
6. Special occupancies: flammable vapors/explosives (NFPA 780 Ch. 7-8), wind turbines, communication towers, watercraft, heliports.
7. Whether UL Master Label or LPI certification is required.

## Method
### Step 1 - Risk assessment (NFPA 780 Annex L, simplified method)
- Equivalent collection area (rectangular structure, flat ground): Ae = L W + 6 H (L + W) + 9 pi H^2 (units consistent; convert ft2 to m2 x 0.0929).
- Expected strike frequency: Nd = Ng x Ae(m2) x C1 x 1e-6 (strikes/yr).
- Location coefficient C1 (objects within 3H): surrounded by taller structures or trees 0.25; surrounded by equal or lower structures 0.5; isolated 1; isolated on hilltop 2.
- Tolerable frequency: Nc = 1.5e-3 / C, C = C2 x C3 x C4 x C5 (construction, contents, occupancy, consequence coefficients from Annex L tables).
- If Nd > Nc -> LPS recommended; if Nd <= Nc -> optional. Use the detailed (IEC 62305-2 style) method in Annex L when loss of life or service risk must be quantified.
- Ng: use a 10-year or longer average from a lightning detection network map; contiguous US values range from under 1 (West Coast) to above 10 fl/km2/yr (Florida, Gulf Coast).

| Coefficient | Values (NFPA 780 Annex L) |
|---|---|
| C3 contents | 0.5 low value, nonflammable; 1.0 standard value, nonflammable; 2.0 high value, moderate flammability; 3.0 exceptional value, flammable liquids, computers/electronics; 4.0 exceptional value, irreplaceable cultural items |
| C4 occupancy | 0.5 unoccupied; 1.0 normally occupied; 3.0 difficult to evacuate or risk of panic |
| C5 consequence | 1 continuity of facility services not required, no environmental impact; 5 continuity required, no environmental impact; 10 consequences to the environment |

C2 structural coefficient (structure vs roof; matrix as commonly reproduced from Annex L, confirm in the edition in use):

| Structure \ Roof | Metal | Nonmetallic | Combustible |
|---|---|---|---|
| Metal | 0.5 | 1.0 | 2.0 |
| Nonmetallic | 1.0 | 1.0 | 2.5 |
| Combustible | 2.0 | 2.5 | 3.0 |

### Step 2 - Material class (NFPA 780 Ch. 4)
| Item | Class I (structure <= 75 ft / 23 m) | Class II (> 75 ft) |
|---|---|---|
| Main conductor, copper | 57,400 cmil | 115,000 cmil |
| Main conductor, aluminum | 98,600 cmil | 192,000 cmil |
| Air terminal, solid copper (min dia.) | 3/8 in | 1/2 in |
| Air terminal, aluminum (min dia.) | 1/2 in | 5/8 in |
| Air terminal, tubular copper or aluminum | 5/8 in | - |
| Bonding conductor, copper / aluminum | 26,240 / 41,100 cmil | 26,240 / 41,100 cmil |
Any part of a structure above 75 ft requires Class II materials for that portion, and its Class II conductors run to ground and interconnect with the rest of the system. Never install copper on aluminum surfaces or aluminum on copper (or in copper runoff); keep aluminum at least 18 in from the point of earth contact and out of concrete/masonry; use bimetallic fittings at Cu-Al transitions.

### Step 3 - Zone of protection
- Rolling sphere: radius 150 ft (46 m) standard; roll over the structure; any surface touched by the sphere needs a strike termination device. For structures <= 150 ft the protected zone is under the sphere's arc between contact points.
- Horizontal protected distance at height h2 from an edge at height h1 (both <= R): x = sqrt(h1 (2R - h1)) - sqrt(h2 (2R - h2)), R = 150 ft.
- Protective angle (simplified): 1:2 (about 63 deg from vertical) for structures not exceeding 25 ft, 1:1 (45 deg) for structures not exceeding 50 ft (lower roofs of multi-level buildings). Eaves 50-150 ft high: use the rolling sphere; above 150 ft the sphere tangent is vertical, so every upper edge needs strike termination.
- Rooftop units, vents, masts: metal >= 3/16 in thick can serve as strike termination (bond with main conductor); thinner items need air terminals.

### Step 4 - Strike termination layout
- Air terminal height >= 10 in above protected object; spacing <= 20 ft along ridges and perimeter; <= 25 ft when terminal height >= 24 in.
- Located within 24 in of ridge ends, outside corners and roof edges.
- Flat or gently sloping roofs wider than 50 ft: add interior terminals in a grid with spacing not exceeding 50 ft, interconnected by cross-run conductors at intervals not exceeding 150 ft.
- Pitched roof = span <= 40 ft with slope >= 1/8, or span > 40 ft with slope >= 1/4; anything flatter is "flat or gently sloping".
- Air terminals taller than 24 in must be braced at not less than half their height.
- Open courtyards in flat roofs need perimeter terminals when the opening perimeter exceeds 300 ft and both dimensions exceed 50 ft.
- Conductors: two-way path from every air terminal to ground; horizontal/downward course; bend radius >= 8 in and included angle >= 90 deg.

### Step 5 - Down conductors
- Minimum two down conductors, as widely separated as practical (diagonal corners).
- Average spacing along the perimeter not exceeding 100 ft (30 m); structures over 250 ft perimeter need one down conductor per 100 ft of perimeter or fraction thereof.
- Structural steel frame (electrically continuous) may serve as down conductor if bonded at top and grounded at base.
- Protect against physical damage for >= 6 ft above grade (guard, conduit - bond both ends if ferrous).

### Step 6 - Grounding electrodes (NFPA 780 Ch. 4)
- Each down conductor terminates in a grounding electrode: ground rods >= 1/2 in dia., >= 8 ft long, copper-clad steel/solid copper/stainless; ground ring, concrete-encased electrode, or radials/plates in shallow-soil conditions.
- Place rods at least 2 ft outside the foundation at the base of each down conductor; space multiple rods well apart (ideally >= the sum of their lengths), or the extra rods add little.
- Ground ring recommended for structures with many down conductors, high-resistivity soil, or Class II.
- Interconnect LPS grounding with the electrical service grounding electrode system (common bonding per NEC 250.106).
- Measure with fall-of-potential (IEEE 81); NFPA 780 does not set an ohm value - aim for low impedance and good geometry.

### Step 7 - Bonding and side flash
- Bond grounded metal bodies that are within the calculated bonding distance: D = h / (6n) x Km, h = vertical distance between the bond under consideration and the nearest interconnection to the LPS or ground; n = 1 (one down conductor), 1.5 (two), 2.25 (three or more) counting down conductors spaced >= 25 ft apart within 100 ft of the bond; Km = 1 through air, 0.5 through dense material (concrete, brick, wood).
- Isolated masts: D = h / 6; overhead ground wires: D = l / (6n), l = conductor length from the nearest grounded point.
- Bond at roof level and grade: water, gas (on customer side of the meter), HVAC, antenna masts, railings.
- Common bonding: interconnect all grounded media (electric service, telephone, CATV/antenna grounds, underground metallic piping) with the LPS within 12 ft vertically of the base of the structure; structures over 60 ft use a ground loop conductor for this interconnection.

### Step 8 - Surge protection (NFPA 780 Ch. 4, NEC Art. 242)
- SPD at every service entrance (power): nominal discharge current In >= 20 kA 8/20 us per phase (NFPA 780 requirement for LPS-equipped structures).
- Signal, data and communication SPDs at the entrance: Imax >= 10 kA 8/20 us.
- NEC 230.67 (2020+) also requires an SPD on dwelling-unit services; NEC 242 covers installation.
- Short, straight SPD leads; listed per UL 1449.

### Step 9 - Inspection and maintenance
Intervals are set by the AHJ (NFPA 780 Sec. 1.7); Annex D guidance: visual inspection annually, complete in-depth inspection and testing (continuity, ground resistance) every 3-5 years, critical systems every 1-3 years, plus after any roof work, alteration or reported strike. Keep records.
- Visual: loose/broken conductors and terminals, bends and supports (fasteners about every 3 ft), corrosion at Cu-Al joints, guards at grade.
- Testing: continuity of every path (low-resistance ohmmeter), ground electrode resistance trended against the baseline (IEEE 81 fall-of-potential or clamp method).
- Changes: new rooftop units, PV, antennas, roofing, additions - each needs terminals, bonding and an updated drawing.
- Certification: UL Master Label or LPI-IP inspection after completion and after major changes, if the owner or insurer requires it.

## Checks & common mistakes
- Mixing Class I conductors on a Class II portion; aluminum in direct contact with earth or wet masonry.
- Dead-ends: air terminals with only one path to ground; sharp bends < 90 deg or radius < 8 in.
- Rooftop units, PV arrays and new antennas added later without terminals or bonding.
- Separate isolated "lightning ground" not bonded to the power grounding system (dangerous potential differences).
- No SPD at service entrance - structural LPS alone does not protect electronics.
- Using ESE or charge-dissipation devices as NFPA 780 equivalents - they are not recognized by NFPA 780/UL 96A.
- Rolling sphere checked in plan only, missing lower roofs and building edges.
- Side-flash distance computed without n or with Km = 0.5 for an air gap; h taken from grade when a closer interconnection exists (or the reverse).
- Common bonding made at the service only, more than 12 ft above the base of the structure, or gas bonded on the utility side of the meter.
- Cross-run conductors missing on long interior rows (> 150 ft) of flat-roof terminals.
- Copper conductors run over aluminum flashing/coping or aluminum conductors in copper runoff; no bimetallic fittings at transitions.
- Down conductor guard of ferrous conduit not bonded at both ends (choke effect).
- Risk assessment recorded as "not required" with Ng from a thunder-day map instead of flash density.

### Edge cases
| Situation | Approach |
|---|---|
| Tank or structure with flammable vapors | NFPA 780 Ch. 7 / API RP 545; metal >= 3/16 in needs only connection to the LPS, but floating roofs need shunts/bypass conductors and tight seals |
| Structure > 75 ft with lower portion < 75 ft | Class II only for the higher portion and its down conductors, interconnected with the Class I system |
| PV array on roof | Keep array within zone of protection or add terminals; bond frames per side-flash distance; SPDs on DC side |
| Shallow topsoil over rock | Ground ring or radials in trenches, rods driven at angle or laid horizontally; no single short rod |
| Steel-frame building | Frame can be down conductor; bond perimeter columns to the ground system at about 60 ft average spacing (LPI specification) |
| Communication tower or wind turbine | Use the special-occupancy chapters of the edition in use plus TIA-222 / IEC 61400-24; not only the general building rules |
| Isolated (non-bonded) LPS desired | Requires masts or overhead wires with separation >= side-flash distance (D = h/6 or l/6n) |

## Output template
```markdown
# Lightning Protection Report - <Structure>
Location: <> | Ng: <fl/km2/yr> | Dimensions: L <> W <> H <> | Edition: NFPA 780-<yr>
## 1. Risk assessment
| Ae (m2) | C1 | Nd | C2 | C3 | C4 | C5 | Nc | Nd/Nc | Decision |
## 2. Design basis (Class, materials, certification)
## 3. Strike termination layout
| Roof area | Method (sphere/angle) | Terminal height | Spacing | Qty |
## 4. Conductors and down conductors (qty, spacing, routing)
## 5. Grounding electrodes and interconnection
## 6. Bonding and side-flash calculations
| Metal body | h (ft) | Km | D required | Actual | Bond? |
## 7. SPD schedule (power, telecom, signal)
## 8. Inspection and maintenance plan
```

## Standards referenced
NFPA 780 (Standard for the Installation of Lightning Protection Systems), UL 96A, UL 96, LPI-175, LPI-177 (inspection), IEC 62305-1/-2/-3/-4, NFPA 70 (NEC) Art. 242 and 250.106, UL 1449, IEEE 81 (ground resistance testing), API RP 545 (storage tanks), NEC 230.67 (dwelling service SPD), TIA-222, IEC 61400-24.

## Worked example
Warehouse 200 x 100 ft, 40 ft high, flat roof, isolated (C1 = 1), Ng = 4 fl/km2/yr; steel frame with metal roof (C2 = 0.5), standard contents (C3 = 1), normally occupied (C4 = 1), continuity of service required (C5 = 5).
- Ae = 200x100 + 6x40x(300) + 9 pi 40^2 = 20,000 + 72,000 + 45,239 = 137,239 ft2 = 12,750 m2.
- Nd = 4 x 12,750 x 1 x 1e-6 = 0.051 strikes/yr (about 1 in 20 years).
- C = 0.5 x 1 x 1 x 5 = 2.5 -> Nc = 1.5e-3 / 2.5 = 6.0e-4. Nd/Nc = 85 -> LPS recommended.
- Class I (40 ft < 75 ft). Perimeter 600 ft / 20 ft = 30 perimeter terminals; roof width 100 ft > 50 ft -> interior row at mid-width (50 ft) with terminals <= 50 ft apart: 3 interior terminals, cross-run conductors to the perimeter.
- Down conductors: 600 ft / 100 = 6 (corners + mid-long sides), each to an 8 ft x 5/8 in copper-clad rod, interconnected by a ground ring bonded to the service ground.
- Side flash at a rooftop gas line 30 ft above the nearest interconnection, through air, two down conductors within 100 ft (n = 1.5): D = 30 / (6 x 1.5) x 1 = 3.3 ft; pipe is 3 ft from the conductor -> bond required. (With three or more down conductors in the zone, n = 2.25 and D = 2.2 ft.)
- SPD at the 480 V service, In = 20 kA per phase; telecom entry SPD, Imax >= 10 kA.

### Worked example 2 - Optional LPS, then lower-roof protection
Office 120 x 80 ft, 30 ft high, surrounded by taller buildings (C1 = 0.25), Ng = 0.5 fl/km2/yr; nonmetallic structure and roof (C2 = 1.0), C3 = C4 = C5 = 1.
- Ae = 9,600 + 6 x 30 x 200 + 9 pi 30^2 = 9,600 + 36,000 + 25,447 = 71,047 ft2 = 6,600 m2.
- Nd = 0.5 x 6,600 x 0.25 x 1e-6 = 8.3e-4 /yr; Nc = 1.5e-3 / 1 = 1.5e-3; Nd/Nc = 0.55 -> LPS optional (owner's choice).
- Same building moved to an open site with Ng = 2 (C1 = 0.5): Nd = 6.6e-3, Nd/Nc = 4.4 -> LPS recommended. Location and Ng dominate the result.
- Lower-roof check on another project: upper roof edge 60 ft, adjacent lower roof 20 ft, R = 150 ft.
- x = sqrt(60 x 240) - sqrt(20 x 280) = 120.0 - 74.8 = 45.2 ft. Lower roof within 45 ft of the upper wall is protected; beyond that, add terminals on the lower roof (perimeter <= 20 ft spacing).
- Down conductors (office, if protected): perimeter 400 ft > 250 ft -> 400 / 100 = 4 minimum, at the corners.
