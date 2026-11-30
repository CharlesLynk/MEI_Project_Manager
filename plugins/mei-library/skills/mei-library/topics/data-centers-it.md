---
name: data-centers-it
description: Designs electrical infrastructure for data centers, server rooms and IT closets - IT load and rack density, UPS topology and sizing, redundancy (N, N+1, 2N) vs Uptime Tier / TIA-942 rating, rack PDU circuits, generator sizing, cooling heat load, PUE, NEC Article 645 and EPO. Use when asked to "size a UPS", "design a server room", "plan rack power", "choose 2N or N+1", "estimate PUE", "size a generator for a data center" or "check Tier III concurrent maintainability".
---
# Data Centers & IT

Task templates: [tasks/data-centers-it.md](../tasks/data-centers-it.md)

## When to use
- Planning power and cooling capacity for a new data hall, colocation suite, edge site or IT room.
- Selecting UPS topology, redundancy and battery runtime; sizing generators and switchgear.
- Designing rack power distribution (rPDU voltage, circuits, A/B feeds) and busway vs. under-floor whips.
- Assessing an existing site against a target Tier (Uptime Institute) or Rating (ANSI/TIA-942).
- Estimating PUE, losses and operating cost; capacity planning for AI/high-density racks.

## Inputs to ask for (if missing)
1. Rack count, kW per rack (design and peak), growth plan and phasing; any liquid-cooled/high-density zones.
2. Availability target (Tier I-IV or Rated-1 to Rated-4), concurrent maintainability and fault tolerance needs.
3. Utility service voltage, number of utility feeds, available fault current.
4. Required UPS runtime (minutes) and generator autonomy (hours of fuel).
5. Cooling approach (CRAC/CRAH, in-row, rear-door, direct-to-chip liquid) and climate.
6. Room geometry, raised floor or slab, fire suppression, EPO policy, AHJ requirements.
7. IT equipment power supply voltage range (most accept 200-240 V; some 415/240 V wye distribution).

## Method
### Step 1 - IT load
- Design IT load (kW) = racks x design kW/rack x diversity (often 0.8-1.0 for planning; use 1.0 for capacity sizing of critical paths).
- Typical densities: enterprise 4-8 kW/rack; colocation 6-15 kW/rack; AI/HPC 30-100+ kW/rack (usually liquid-assisted).
- Add growth (e.g., 25%) or phase the build with a defined ultimate capacity.

### Step 2 - Redundancy and topology
| Level | Power path | Typical meaning |
|---|---|---|
| Tier I / Rated-1 | Single path, N | Basic capacity, outages for maintenance |
| Tier II / Rated-2 | Single path, N+1 components | Redundant components |
| Tier III / Rated-3 | Multiple paths, one active, N+1 | Concurrently maintainable |
| Tier IV / Rated-4 | Multiple active paths, 2N or 2(N+1) | Fault tolerant + compartmentalized |
- Uptime Institute Tiers are certified by Uptime Institute; TIA-942 Ratings are audited by third parties - they are not interchangeable. Availability percentages often quoted (e.g., 99.982% for Tier III) are informal benchmarks, not design criteria.
- Concurrent maintainability test: every component and path element can be removed for maintenance without impacting IT load.

### Step 3 - UPS sizing
- UPS kW >= design IT load (kW) / max loading target. Keep normal steady-state loading <= 80% of module rating for N/N+1; in 2N each side normally carries about 50% of its own capacity and must carry 100% on failover.
- kVA = kW / PF (modern UPS often unity or 0.9 PF output rating).
- Modules N+1: number = ceil(load / module kW) + 1.
- Battery runtime: 5-10 min typical with generator; size battery energy = load kW x minutes / 60 / (inverter efficiency x end-of-life factor). Lithium-ion vs VRLA: weight, footprint, life, fire code (NFPA 855, IFC 1207) - hand off cell-level sizing to dc-battery-banks.
- UPS losses: kW_loss = load x (1/eta - 1); eta 94-97% double conversion, up to 98-99% in eco-mode.

### Step 4 - Rack power distribution
- Usable kW per rPDU (3-phase): P = sqrt3 x V x I_breaker x 0.8 (continuous load per NEC 210.19/210.20) x PF.
  - 208 V 3-ph 30 A: 1.732 x 208 x 24 = 8.6 kW; 60 A: 17.3 kW.
  - 415/240 V 3-ph 32 A: 1.732 x 415 x 25.6 = 18.4 kW (eliminates one transformation step).
- Dual-corded loads on A/B feeds: each feed must carry the full rack on loss of the other - load each side to <= 40% of breaker rating (50% of the 80% continuous limit).
- Busway with tap-off boxes vs. under-floor whips: flexibility vs. cost; check SCCR and selective coordination with upstream breakers.

### Step 5 - NEC Article 645 (ITE rooms)
- 645 applies only when all 645.4 conditions are met; otherwise standard Chapter 1-4 rules. The 645.4 conditions are:
  1. Disconnecting means complying with 645.10.
  2. Separate HVAC system dedicated to ITE use and separated from other areas (or listed fire/smoke dampers per the building code).
  3. Listed information technology equipment.
  4. Room occupied and accessed only by personnel needed to maintain and operate the ITE.
  5. Room separated from other occupancies by fire-resistant-rated walls, floors and ceilings with protected openings.
  6. Only electrical equipment and wiring associated with the operation of the ITE room installed in it.
- Choosing 645 is optional: it buys relaxed underfloor/cable rules in exchange for the disconnect (EPO) requirement.
- Branch circuit conductors to ITE >= 125% of the total connected load (645.5(A)).
- Disconnecting means for ITE power and dedicated HVAC (645.10): remote disconnect controls at approved locations near principal exit doors, or the alternative permitted for critical operations data systems; confirm with AHJ.
- Underfloor cabling methods (645.5(E)) and plenum rules; also NFPA 75 for IT equipment protection.

### Step 6 - Cooling load and PUE
- Heat: 1 kW = 3,412 BTU/h = 0.284 ton. Total heat = IT + UPS losses + PDU/transformer losses + lighting + people.
- Airflow (air-cooled): CFM = BTU/h / (1.08 x delta-T F); at delta-T 20 F, 1 kW needs about 158 CFM.
- PUE = total facility power / IT power. Typical: legacy 1.8-2.0; modern enterprise 1.4-1.6; hyperscale 1.1-1.2.
- Follow ASHRAE TC 9.9 thermal guidelines (5th ed., 2021), server inlet conditions:

| Class | Recommended dry bulb | Allowable dry bulb | Max dew point (allowable) |
|---|---|---|---|
| A1-A4 | 18-27 C (64.4-80.6 F), -9 C DP to 15 C DP and 70% RH (50% RH if high-pollutant) | A1 15-32 C; A2 10-35 C; A3 5-40 C; A4 5-45 C | A1 17 C; A2 21 C; A3/A4 24 C |
| H1 (high-density air-cooled) | 18-22 C (64.4-71.6 F) | 5-25 C | 17 C |
- Allowable low humidity limit for A1-A4: the higher of -12 C dew point and 8% RH. Short excursions into allowable are acceptable; design to recommended.

### Step 7 - Generator and service
- Generator kW >= (IT / UPS eta + UPS battery recharge 10-20% of UPS rating + mechanical load + lighting/misc) with step-load and harmonic considerations; rated standby vs prime vs data center continuous ratings (ISO 8528-1).
- Redundant gens (N+1) for Tier III/IV. Fuel: Uptime Tier Standard: Topology requires at least 12 h of on-site fuel at N load for every Tier, and treats the engine-generator plant as the primary power source (generator ratings with no runtime limit at N load for Tier III/IV). ANSI/TIA-942 fuel at full load: Rated-1 8 h (if a generator is provided), Rated-2 24 h, Rated-3 72 h, Rated-4 96 h. NFPA 110 Level and NEC 700/701/702/708 classification as applicable.

### Step 8 - Quick reference
| Item | Typical value |
|---|---|
| Rack footprint | 24 x 42-48 in (600 x 1,070-1,200 mm), 42-48U |
| White space planning | 25-40 ft2 (2.3-3.7 m2) per rack incl. aisles |
| UPS efficiency (double conversion) | 94-97% at 40-80% load |
| Transformer (dry-type) losses | 1.5-3% |
| Air density factor | 1.08 x CFM x delta-T(F) = BTU/h |
| Battery runtime with generator | 5-10 min (VRLA or Li-ion) |

### Step 9 - Monitoring and operations
- DCIM / EPMS: branch circuit monitoring per rPDU circuit, UPS and generator status, temperature/humidity per cold aisle (top/middle/bottom of rack inlets).
- Capacity management: track per-circuit loading against the failover threshold, not the breaker rating.
- Maintenance: IR scans annually, UPS PM per manufacturer, generator monthly load test (NFPA 110), battery monitoring.

### Step 10 - Commissioning (Level 1-5)
- L1 factory witness, L2 delivery inspection, L3 installation/start-up, L4 functional tests, L5 integrated systems test with load banks (pull utility, fail UPS modules, transfer, verify no IT impact and cooling ride-through).

### Step 11 - Uptime Tier vs TIA-942 feature summary
| Feature | Tier I / Rated-1 | Tier II / Rated-2 | Tier III / Rated-3 | Tier IV / Rated-4 |
|---|---|---|---|---|
| Capacity components | N | N+1 | N+1 | N after any failure |
| Distribution paths | 1 | 1 | 1 active + 1 alternate | 2 simultaneously active |
| Concurrently maintainable | No | No | Yes | Yes |
| Fault tolerant | No | No | No | Yes |
| Compartmentalization | No | No | No | Yes |
| Continuous cooling | No | No | No | Yes |
| On-site fuel (Uptime / TIA-942) | 12 h / 8 h | 12 h / 24 h | 12 h / 72 h | 12 h / 96 h |
- IT equipment must be dual-corded (or use point-of-use transfer switches) for Tier III/IV paths to count.

### Step 12 - Short-circuit, coordination and arc flash
- Selective coordination is mandatory for NEC 700/701/708 systems and often specified for critical UPS paths; UPS inverters deliver limited fault current (often 1.5-3 x rated for a few cycles) - check that downstream breakers trip on inverter current in bypass-failed mode, or use static bypass.
- Arc-flash study per NFPA 70E/IEEE 1584 for UPS input/output switchboards and busways; label all equipment; energy-reducing maintenance switching (NEC 240.87) for breakers 1,200 A and above.

## Checks & common mistakes
- Loading A and B rPDUs to 80% each - on failover the survivor trips.
- Calling a single-path site "Tier III" because it has N+1 UPS modules.
- Sizing UPS on nameplate (power supply) watts - actual draw is often 40-60%; measure or use vendor calculators, but size paths for growth.
- Forgetting UPS recharge and harmonic content in generator sizing.
- High-density racks placed in a room with air cooling sized by average W/ft2.
- EPO wired to drop the whole site without a cover/delay - frequent accidental shutdowns.
- Quoting 12 h fuel as 'Tier III compliant' under TIA-942 (Rated-3 calls for 72 h) - or vice versa; state which scheme is targeted.
- Designing to ASHRAE allowable limits as steady state; high-density zones need H1 or liquid cooling targets.
- Neutral and harmonics ignored on 415/240 V wye distribution with single-phase IT loads.
- Branch circuits sized at 100% of ITE load - 645.5(A) and continuous-load rules require 125%.
- No load-bank provisions (connection cabinet) for annual generator and L5 testing.

## Output template
```markdown
# Data Center Electrical Basis of Design - <Site>
**Target:** Tier/Rating ... | **IT design load:** ... kW | **Racks:** ... @ ... kW
## Load build-up (IT, growth, mechanical, losses, lighting)
## Topology & redundancy (one-line description, concurrent maintenance check)
## UPS (modules, loading normal/failover, runtime, efficiency)
## Rack power (rPDU type, circuits, A/B loading)
## Generator & fuel autonomy
## Cooling heat load, airflow, PUE estimate
## Code items (NEC 645 applicability, EPO, NFPA 75/76, NFPA 855 if Li-ion)
## Risks & open items
```

## Standards referenced
ANSI/TIA-942 (Ratings 1-4), Uptime Institute Tier Standard: Topology, ANSI/BICSI 002 (data center design), NFPA 70 Articles 645, 700/701/702, 708; NFPA 75, NFPA 76, NFPA 110, NFPA 855; ASHRAE TC 9.9 Thermal Guidelines; ASHRAE 90.4 (data center energy); ISO 8528-1; IEEE 3006 series (reliability).

## Worked example
Enterprise room: 20 racks x 8 kW = 160 kW, +25% growth = 200 kW IT design; target concurrent maintainability (Tier III-like) with 2N UPS.
- UPS: 2 x 300 kW systems; normal each carries 100 kW (33%); on failover one carries 200 kW (67%) -> OK below 80%.
- UPS loss at 96%: 200/0.96 - 200 = 8.3 kW.
- rPDU: 208 V 3-ph 30 A A/B per rack = 8.6 kW usable each; 8 kW rack splits 4 kW per side (47% of usable) and survives failover at 8 kW (93% of usable - tight); upgrade to 208 V 3-ph 50 A or 415 V 32 A for future 10 kW racks.
- Heat: (200 + 8.3 + 4 lighting/misc) x 3,412 = 724,000 BTU/h = 60 tons -> 4 x 25-ton CRAH units (N = 3 x 25 = 75 tons, +1 redundant).
- Generator: 200/0.96 + 30 kW recharge + mechanical 70 kW + 10 kW misc = 318 kW -> 2 x 400 kW (N+1); PUE estimate (200 IT + 8.3 UPS loss + 6 PDU/transformer loss + 70 mechanical + 4 lighting) / 200 = 1.44.

### Worked example 2 - Edge room, N+1 modular UPS
4 racks x 5 kW = 20 kW; modular UPS with 10 kW modules, target <= 80% loading with one module failed; 10 min runtime; inverter efficiency 0.95, end-of-life factor 0.8.
- Modules: N = ceil(20 / (0.8 x 10)) = 3; N+1 = 4 modules (40 kW frame). Normal loading 20/40 = 50%; one failed 20/30 = 67%.
- Battery energy: 20 x 10/60 / (0.95 x 0.8) = 4.4 kWh at end of life.
- Rack circuits (645.5(A) / continuous 125%): single-phase 208 V for 5 kW = 24.0 A x 1.25 = 30.05 A > 30 A -> fails by a hair; use 208 V 3-ph 20 A rPDUs (1.732 x 208 x 16 = 5.76 kW usable) on A and B, each able to carry the full 5 kW on failover.
- Cooling: 20 kW IT + 0.8 kW UPS loss = 20.8 kW x 3,412 = 71,100 BTU/h = 5.9 tons; airflow 20 x 158 = 3,160 CFM at 20 F delta-T -> 2 x 8-ton in-row units (N+1).
