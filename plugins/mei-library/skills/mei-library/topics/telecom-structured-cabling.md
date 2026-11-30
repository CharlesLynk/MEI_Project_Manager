---
name: telecom-structured-cabling
description: Designs structured cabling and telecom infrastructure for commercial buildings per ANSI/TIA-568, 569, 606, 607 and BICSI - horizontal and backbone cabling, channel lengths, category/fiber selection, telecom room sizing, pathways and conduit fill, PoE power and bundle heating, labeling, bonding (TMGB/TBB) and testing. Use when asked to "design structured cabling", "count drops", "size a telecom room", "calculate conduit fill for data cable", "size the TBB", "plan PoE", "write a cabling spec" or "review a fiber/copper test report".
---
# Telecom & Structured Cabling

Task templates: [tasks/telecom-structured-cabling.md](../tasks/telecom-structured-cabling.md)

## When to use
- Planning voice/data/Wi-Fi/security cabling for offices, schools, healthcare, industrial or multi-tenant buildings.
- Locating and sizing telecommunications rooms (TR), equipment rooms (ER) and entrance facilities (EF).
- Selecting Category 6/6A copper, OM3/OM4/OM5 multimode or OS2 single-mode fiber for horizontal and backbone.
- Sizing pathways (conduit, cable tray, J-hooks, sleeves) and firestopping.
- Designing PoE for access points, cameras, lighting; checking bundle temperature rise.
- Labeling/administration and bonding/grounding of telecom systems; reviewing certification test results.

## Inputs to ask for (if missing)
1. Floor plans with work areas, outlet density (drops per work area), Wi-Fi AP, camera, access control and AV locations.
2. Building size, floors, ceiling type (plenum or not), core/riser locations.
3. Applications: 1/2.5/5/10GBASE-T, Wi-Fi 6/6E/7 uplinks, PoE class/type per device, fiber backbone speed.
4. Owner standards (manufacturer warranty program, label scheme, color code).
5. Service provider entrance requirements, campus links, distances.
6. Electrical grounding system and location of the main electrical service.

## Method
### Step 1 - Count outlets and drops
- Typical: 2 drops per office work area; 1-2 per open-plan desk; 2 per Wi-Fi AP location (Wi-Fi 6E/7 uplink redundancy/multi-gig); 1 per camera, per access-control panel, per printer/AV/display.
- Wi-Fi: about 1 AP per 1,500-2,500 ft2 (140-230 m2) for capacity in offices; confirm with predictive survey.
- Add 10-20% spare drops or spare cable in pathways.

### Step 2 - Horizontal cabling rules (TIA-568.0/568.1/568.2)
- Topology: star from the TR to each outlet; maximum horizontal permanent link 90 m (295 ft); channel 100 m (328 ft) including up to 10 m total patch/equipment cords.
- Category 6A supports 10GBASE-T to 100 m; Category 6 supports 10GBASE-T only to about 37-55 m depending on alien crosstalk; prefer 6A for APs and new builds.
- Locate TRs so no outlet exceeds 90 m of cable route (allow for vertical drops and slack, roughly 15-20 ft per run); at least one TR per floor (TIA-569).
- Average run length estimate = (shortest + longest)/2 x 1.1 + 15 ft slack/vertical; cable boxes = total ft / 1,000.

### Step 3 - Backbone
- Multimode OM4 for in-building up to about 400 m at 10G (application dependent); OS2 single-mode for campus and future-proofing.
- Fiber count: at least 12-24 strands per TR backbone (plus 50% spare); copper backbone only for legacy voice/alarm.
- Loss budget (TIA-568.3-D maximums): fiber attenuation (MM OM3/OM4/OM5 3.0 dB/km at 850 nm, 1.5 dB/km at 1300 nm; SM 1.0 dB/km inside plant, 0.5 dB/km outside plant and indoor-outdoor) + 0.75 dB per mated connector pair + 0.3 dB per splice. Compare with application loss limits.

| Application | Fiber | Max reach | Max channel insertion loss |
|---|---|---|---|
| 1000BASE-SX | OM3/OM4 | 550 m (IEEE) | about 3.5 dB |
| 10GBASE-SR | OM3 / OM4 | 300 m / 400 m | 2.6 dB / 2.9 dB |
| 10GBASE-LR | OS2 | 10 km | 6.2 dB |
- MPO/MTP trunks: use the trunk maker's connector loss (often 0.35-0.5 dB low-loss) for the design, but verify against the 0.75 dB TIA ceiling.

### Step 4 - Spaces and pathways (TIA-569)
- TR size guide (TIA-569-B table, still the common design basis): serving 5,000 ft2 (500 m2) -> 10 x 7 ft (3.0 x 2.2 m); 8,000 ft2 (800 m2) -> 10 x 9 ft (3.0 x 2.8 m); 10,000 ft2 (1,000 m2) -> 10 x 11 ft (3.0 x 3.4 m). Add a TR when the served area exceeds 10,000 ft2 or any run would exceed 90 m; at least one TR per floor. Dedicated HVAC (24/7), at least 2 x 20 A 120 V dedicated circuits (plus UPS circuits), door 36 in (910 mm) minimum, ceiling 8 ft (2.4 m) minimum, no water/steam piping overhead.
- Conduit fill: 1 cable 53%, 2 cables 31%, 3+ cables 40% of internal area; no more than two 90-degree bends between pull points; max 100 ft (30 m) between pull boxes.
- Bend radius: 4-pair UTP 4 x cable OD installed; fiber per manufacturer (typ. 10 x OD unloaded, 20 x under tension).
- Cable tray/J-hooks: support every 4-5 ft (1.2-1.5 m); maintain separation from power and fluorescent lighting; firestop all penetrations with listed systems.
- Plenum spaces require CMP cable (NEC 800/722 listings); risers CMR.

### Step 5 - PoE and bundle heating
| Standard | PSE output | PD available |
|---|---|---|
| IEEE 802.3af (Type 1) | 15.4 W | 12.95 W |
| IEEE 802.3at (Type 2) | 30 W | 25.5 W |
| IEEE 802.3bt Type 3 | 60 W | 51 W |
| IEEE 802.3bt Type 4 | 90 W | 71.3 W |
- Power by class (PSE output / PD input, W): Class 1 4.0/3.84; Class 2 7.0/6.49; Class 0 and 3 15.4/12.95; Class 4 30/25.5; Class 5 45/40; Class 6 60/51; Class 7 75/62; Class 8 90/71.3. Classes 5-8 use all four pairs (802.3bt).
- Pairs: 802.3af/at power over 2 pairs; 802.3bt Type 3/4 over 4 pairs - all four pairs must be terminated and continuous (no split-pair 'two devices on one cable' tricks).
- Switch PoE budget = sum of PD class power x 1.1 (or PSE allocation); keep N+1 power supplies.
- Bundles carrying > 60 W per cable: NEC 725.144 / Table 725.144 (referenced from 722.144 and 840.160 in the 2023 NEC) ampacity by AWG, bundle size and cable temperature rating, or use LP-listed cable within its marked current; TIA TSB-184-A guidance on temperature rise; prefer smaller bundles (< 24-48) and 23 AWG Cat 6A.
- Reach derating: higher bundle temperature raises insertion loss; TIA derates permanent-link length above 20 C ambient (more severely for UTP than shielded) - check the cable maker's table for hot ceilings.

### Step 6 - Administration and bonding
- Labeling per TIA-606 class (1-4): identifiers for TR, rack, patch panel, port (e.g., FS.AN-PP:port); label both ends and the outlet faceplate; maintain records.
- Bonding per TIA-607: TMGB near the service entrance bonded to the electrical service ground; TGB in each TR; TBB (backbone bonding conductor) minimum 6 AWG, sized by length:

| TBB length | Size |
|---|---|
| < 13 ft (4 m) | 6 AWG |
| 13-20 ft (4-6 m) | 4 AWG |
| 20-26 ft (6-8 m) | 3 AWG |
| 26-33 ft (8-10 m) | 2 AWG |
| 33-41 ft (10-13 m) | 1 AWG |
| 41-52 ft (13-16 m) | 1/0 |
| 52-66 ft (16-20 m) | 2/0 |
| > 66 ft (20 m) | 3/0 |
- Bond racks, cable tray, shields; NEC 800.100 / 250.94 intersystem bonding termination.

### Step 7 - Testing and acceptance
- Copper: certify 100% of permanent links to category limits (TIA-1152-A Level IIIe/2G field tester); report pass/fail with margin.
- Fiber: Tier 1 (OLTS loss + length + polarity) for all; Tier 2 (OTDR) for backbones/campus.
- Copper parameters reported: wire map, length, insertion loss, NEXT/PS NEXT, ACR-F/PS ACR-F, return loss, propagation delay and delay skew, DC resistance unbalance (PoE); for Cat 6A also alien crosstalk sampling where the spec requires it.
- Marginal results (marked "*" / within tester accuracy) are passes per TIA but should be listed; reject "pass*" only if the owner spec says so.
- Fiber OLTS reference: one-cord (one-jumper) reference method (ANSI/TIA-526-14-C for multimode, TIA-526-7-A for single-mode; called Method B in older editions) so both connectors at the link ends are included in the measurement.
- Multimode testing with encircled-flux-compliant launch (IEC 61280-4-1) - without it, loss readings vary by 0.5 dB or more between testers.
- Retest after any re-termination; keep native tester files (not just PDFs) for warranty submission.
- Deliverables: as-builts, test reports, label schedule, warranty registration.

### Step 8 - Telecom room layout
- Racks: 19 in, 45U typical; 36 in (915 mm) clear front and rear working space; vertical cable managers 6-10 in between racks.
- Patch panel count = drops / 24 (or 48 high-density) + spares; horizontal managers per 1-2 panels.
- Power: dedicated 20 A circuits per rack (plus 30 A for PoE-heavy switches), UPS sized for switch load x runtime.
- Cooling: switch heat dissipation (including PoE delivered power that leaves the room vs. switch losses) - typical TR load 1-5 kW.

### Step 9 - Specification and submittals
- Single-manufacturer end-to-end system for a 20-25 year warranty; installer certified by that manufacturer.
- Specify jacket rating (CMP/CMR/CM), color code by service, faceplate style, label format, testing, as-built requirements.
- Submittals: cut sheets, warranty program, test equipment calibration, sample labels, installer certifications.

### Step 10 - Copper category quick reference
| Category | Bandwidth | Supports to 100 m | Notes |
|---|---|---|---|
| Cat 5e | 100 MHz | 1000BASE-T, 2.5GBASE-T | Legacy; not for new APs |
| Cat 6 | 250 MHz | 1G, 2.5G, 5GBASE-T; 10GBASE-T to about 37-55 m | Alien crosstalk limits 10G |
| Cat 6A | 500 MHz | 10GBASE-T | Default for new horizontal and Wi-Fi 6E/7 |
| Cat 8 | 2,000 MHz | 25/40GBASE-T to 30 m (2 connectors) | Data center switch-to-server only |

### Step 11 - Outside plant and entrance
- Entrance protectors (primary protection, UL 497) on all copper entering the building, bonded to the TMGB / intersystem bonding termination with a short conductor (NEC 800.90, 800.100).
- Outside plant cable entering the building: transition to listed premises cable within 50 ft (15 m) of the point of entrance (NEC 800.48 / 770.48) unless in rigid/IMC conduit.
- Campus: OS2 single-mode, armored or innerduct, spare conduits (at least one empty spare per route).

## Checks & common mistakes
- Runs over 90 m because routing up/down walls and slack loops were ignored.
- Category 6 installed for Wi-Fi 6E/7 APs that need 5/10 Gb uplinks.
- Conduit sized with 53% fill for multiple cables; too many bends without pull boxes.
- Large tight bundles of high-power PoE in insulated ceilings - temperature rise and derated reach.
- TBB undersized, TGBs not bonded to building steel/panelboard ground; split-ground "isolated" earth electrodes.
- No labeling standard - impossible to trace moves/adds/changes.
- Fiber budget still computed with 3.5 dB/km at 850 nm (old C.3 value) - conservative but can hide a design that fails 10GBASE-SR margins with extra MPO connections.
- TR sized 10 x 8 ft for a 10,000 ft2 serving area (TIA table calls for 10 x 11 ft).
- Outside-plant cable run deep into the building beyond 50 ft without listed transition.
- Patch cords longer than allowed (channel exceeds 100 m) because the permanent link was installed at exactly 90 m.
- PoE switch budget sized on PSE class allocation without checking that LLDP power negotiation is enabled (allocations otherwise default to class maximum).

## Output template
```markdown
# Structured Cabling Design - <Building>
## Outlet count by floor/space type
| Floor | Work areas | Data drops | AP | Camera/ACS | Spare | Total |
## TR/ER locations and max run check (<= 90 m)
## Cable selection (horizontal Cat, backbone fiber/strands) and quantities
## Pathways (conduit/tray sizes, fill %, firestop)
## PoE budget per switch / bundle heating check
## Labeling scheme (TIA-606 class) and bonding (TMGB/TGB/TBB sizes)
## Testing & acceptance criteria
```

## Standards referenced
ANSI/TIA-568.0-E / 568.1-E / 568.2-D / 568.3-D, ANSI/TIA-569-E, ANSI/TIA-606-D, ANSI/TIA-607-D, ANSI/TIA-1152-A, TIA TSB-184-A, ANSI/BICSI N1 and BICSI TDMM, IEEE 802.3af/at/bt, NFPA 70 Articles 725/722 and 800/805, 250.94.

## Worked example
Office floor 24,000 ft2: 160 work areas x 2 drops = 320; 12 APs x 2 = 24; 10 cameras; 6 access-control; 8 printers/AV -> 368 + 15% spare = 423 Cat 6A drops.
- TRs: farthest outlet route 260 ft from core TR (< 295 ft) -> one TR, but floor > 10,000 ft2 -> enlarge to about 12 x 10 ft or add a second TR; choose 2 TRs for growth.
- Cable: average run 150 ft x 423 = 63,450 ft -> 64 boxes (1,000 ft) Cat 6A CMP.
- Conduit stub per desk cluster: 8 Cat 6A (OD 0.29 in, area 0.066 in2) = 0.53 in2 -> 40% fill needs >= 1.32 in2 internal -> 1-1/4 in EMT (1.496 in2, 35% fill) meets it; choose 1-1/2 in EMT (2.036 in2) if larger-OD Cat 6A or future cables are likely.
- PoE: 12 APs x 30 W + 10 cameras x 15.4 W + 6 ACS x 15.4 W = 606 W x 1.1 = 667 W -> switch with >= 740 W PoE budget.
- TBB from TMGB to TR-2 is 45 ft (13.7 m) -> 1/0 AWG Cu.

### Worked example 2 - Backbone fiber verification
(a) In-building riser, OM4, 120 m, 10GBASE-SR, 2 connector pairs: 0.12 x 3.0 = 0.36 dB + 2 x 0.75 = 1.5 dB -> 1.86 dB <= 2.9 dB -> OK. With a third connector pair (cross-connect) 2.61 dB -> still OK but only 0.29 dB margin; keep cross-connects off 10G multimode links or use low-loss connectors.
(b) Campus link, OS2, 1.2 km, 10GBASE-LR, 2 connector pairs and 2 splices: 1.2 x 0.5 = 0.6 dB + 1.5 dB + 2 x 0.3 = 0.6 dB -> 2.7 dB <= 6.2 dB -> OK, with room for future 40/100G single-mode optics.
(c) Field acceptance: Tier 1 OLTS result must be below the calculated limit for each link; OTDR (Tier 2) to locate any splice > 0.3 dB.
