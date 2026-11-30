---
name: building-electrical-design
description: Designs electrical systems for commercial, institutional and multifamily buildings - service sizing, NEC load calculations, emergency/legally required/optional standby (700/701/702), generators and ATS, EV charging, PV interconnection, receptacle and GFCI/AFCI rules, energy code controls and coordination with architecture/MEP. Use when asked to "size the building service", "do a dwelling or multifamily load calc", "design emergency power", "size a generator and ATS", "add EV chargers", "check GFCI requirements" or "prepare a building electrical narrative".
---
# Building Electrical Design

Task templates: [tasks/building-electrical-design.md](../tasks/building-electrical-design.md)

## When to use
- Schematic design through construction documents for offices, schools, retail, healthcare, multifamily, hospitality.
- Service and distribution sizing with NEC Article 220 (Article 120 in NEC 2026) calculations.
- Emergency, legally required and optional standby systems; generator and transfer switch sizing.
- EV supply equipment, PV and battery storage interconnection on building services.
- Energy code compliance for lighting/receptacle controls and metering.

## Inputs to ask for (if missing)
1. Building type, occupancy classification, floor area per use, number of stories, dwelling units count and size.
2. Adopted codes: NEC edition, IBC/IFC, NFPA 101, NFPA 99 (healthcare), energy code (IECC or ASHRAE 90.1 edition).
3. Mechanical equipment schedule (RTUs, chillers, pumps, elevators with nameplate data).
4. Utility service options (voltage, transformer ownership, metering type), available fault current.
5. Life-safety loads: egress lighting, fire alarm, fire pump, smoke control, elevators; owner standby loads.
6. EV charging targets (number of ports, kW per port, load management allowed?).
7. Architectural constraints: electrical room locations, shaft space, roof equipment.

## Method
### Step 1 - Service load calculation
- Non-dwelling standard method (Art. 220 Parts III-IV): general lighting Table 220.12 (or energy-code LPD per 220.12(B)), receptacles 220.14(I) with 220.44 demand, HVAC larger of heating or cooling (220.60), motors 125% largest (220.50), kitchen 220.56, elevators 620.13/620.14.
- Table 220.12 (2020/2023) unit loads already include the 125% continuous factor: office 1.3, retail 1.9, school 1.5, hospital 1.6, warehouse 1.2 VA/ft2. Do not add 1.25 again; the 220.12(B) energy-code route does require the 125%.
- Office/bank where receptacles unknown: larger of 180 VA/yoke or 1 VA/ft2 (220.14(K)).
- Dwelling units: standard method or optional calculation 220.82; multifamily optional 220.84 with demand factors by number of units (Table 220.84).
- Existing building additions: 220.87 (12 months of demand data x 125%).
- EVSE: 100% of nameplate (220.57: larger of 7,200 W or nameplate); EV energy management system may limit load (625.42, 750.30).

Key demand factors:

| Item | Rule |
|---|---|
| Non-dwelling receptacles (220.44) | First 10 kVA 100%, remainder 50% |
| Commercial kitchen (Table 220.56) | 1-2 units 100%; 3 90%; 4 80%; 5 70%; 6+ 65% (not below 2 largest) |
| Dwelling optional (220.82) | First 10 kVA 100%, remainder of general load 40%, plus HVAC per 220.82(C) |
| Multifamily optional (Table 220.84) | 3-5 units 45%; 6-7 44%; 8-10 43%; 11 42%; 12-13 41%; 14-15 40%; 16-17 39%; 18-20 38%; 21 37%; 22-23 36%; 24-25 35%; 26-27 34%; 28-30 33%; 31 32%; 32-33 31%; 34-36 30%; 37-38 29%; 39-42 28%; 43-45 27%; 46-50 26%; 51-55 25%; 56-61 24%; 62+ 23% |
| Elevators (Table 620.14) | 1 car 1.00; 2 0.95; 3 0.90; 4 0.85; 5 0.82; 6 0.79; 7 0.77; 8 0.75; 9 0.73; 10+ 0.72 |

### Step 2 - Service and distribution
- Service conductors and OCPD per 230.42 / 230.90; GFPE for >= 1000 A solidly grounded wye > 150 V to ground (230.95).
- Surge protection: SPD required for dwelling services (230.67) and for emergency systems (700.8); recommended at main switchboards.
- Emergency disconnects for one- and two-family dwellings outdoors (230.85, NEC 2020+).
- Meter centers for multifamily; tenant metering per energy code.
- Typical design density (sanity): office 8-12 W/ft2 total building demand; schools 6-10; retail 8-14; hospitals 15-25 VA/ft2 demand.

### Step 3 - Life safety and standby (700/701/702, 517, 695)
| System | NEC | Transfer time | Examples |
|---|---|---|---|
| Emergency | 700 | <= 10 s | Egress lighting, exit signs, fire alarm, (some) fire pumps |
| Legally required standby | 701 | <= 60 s | Smoke control, sewage, some elevators |
| Optional standby | 702 | No limit | Data, refrigeration, business continuity |
| Healthcare essential | 517 / NFPA 99 | Life safety & critical branch 10 s | Hospitals |
- Separate ATS per category; emergency wiring separated from other wiring (700.10); selective coordination required (700.32, 701.32, 620.62, 517.31(G)).
- Egress lighting: initial average >= 1 fc, minimum 0.1 fc, max/min 40:1 at floor along egress path; 90 min, may decline to 0.6 fc avg / 0.06 fc min at end (NFPA 101 7.9.2).
- Fire pump: supply arranged so fire pump OCPD carries locked-rotor current indefinitely (695.4(B)(2)); voltage at the controller line terminals not more than 15% below normal during start, and at the motor terminals not more than 5% below rated while running at 115% of FLC (695.7).

### Step 4 - Generator sizing
- Sum running kW of connected loads per step; check largest motor starting kVA (skVA) vs generator skVA at allowed dip (typically 15-35% transient voltage dip per NFPA 110 / manufacturer).
- Nonlinear loads (UPS, VFD): oversize alternator 1.5-2x or use manufacturer software (e.g. sizing tools).
- NFPA 110 Level 1 / Level 2, Type 10, Class (fuel hours); load bank or 30% minimum load for diesel exercise.
- Fuel: diesel tank hours (Class 2/24/48/96), natural gas reliability per AHJ for emergency (700.12).
- Step loading: life safety in the first step (10 s), then legally required, then optional; largest motor started with the most running load already on.
- Altitude/temperature derating per manufacturer (often ~3-4% per 1,000 ft above ~1,000-3,000 ft and per 10 F above ~77-104 F).

### Step 5 - Branch circuit requirements
- GFCI: 210.8 (A) dwellings / (B) other than dwellings - bathrooms, kitchens, rooftops, outdoors, within 6 ft of sinks, etc.; NEC 2023 210.8(B) covers receptacles 125-250 V up to 50 A single-phase and up to 100 A three-phase.
- AFCI: 210.12 dwelling unit 120 V 15/20 A circuits in most rooms; dormitories, hotel guest rooms.
- Receptacle placement: 210.52 dwellings; 210.63 service receptacle for HVAC within 25 ft (2023 also covers other equipment).
- Tamper-resistant receptacles 406.12.

### Step 6 - Energy code coordination
- Lighting power density allowances and controls (occupancy sensors, daylight zones, automatic shutoff) - ASHRAE 90.1 Section 9 / IECC C405.
- Automatic receptacle control (50% of 125 V 15/20 A receptacles in private offices, conference rooms, print/copy rooms, break rooms, classrooms) - 90.1 8.4.2 / IECC C405.11.
- Electrical energy monitoring for buildings >= 25,000 ft2 (90.1 8.4.3) - separate HVAC, lighting, plug loads.
- Transformer efficiency DOE 10 CFR 431.

### Step 7 - Coordination checklist
- Electrical room sizes: working space 110.26, dedicated equipment space 110.26(E) (6 ft above equipment), no foreign piping.
- Fire-rated rooms for emergency equipment (700.10(D) in certain occupancies) and generator rooms (NFPA 110 2-h for Level 1).
- Shafts, roof equipment disconnects (440.14 within sight), elevator machine room disconnects (620.51).

### Step 8 - Quick reference for early design
| Item | Rule of thumb |
|---|---|
| Main electrical room (up to 2000 A, 480 V) | ~ 200-300 ft2 |
| Electrical closet per floor (panels + 1 dry-type) | ~ 60-100 ft2, stacked vertically |
| Generator room (500 kW diesel, indoor) | ~ 600-800 ft2 incl. clearances, radiator airflow path |
| Dry-type transformer step-down | 1 per 2-3 floors or per 20,000-30,000 ft2 |
| Spare capacity | 25% on panels/feeders, 20% spare breakers/spaces |
| Multifamily unit (all-electric, 900 ft2) | ~125 A typical (confirm with 220.82/220.84 calc) |

### Step 9 - EV, PV and storage on the building service
| Item | Rule |
|---|---|
| EVSE branch circuit | Individual branch circuit, 125% of continuous load (625.40, 625.41); GFCI for receptacle-connected EVSE (625.54) |
| EV load management | Load may be limited to the EMS setpoint (625.42 / 750.30); setpoint must be locked against field change |
| Typical EVSE sizes | Level 2: 7.2-11.5 kW (30-48 A at 240 V) per port; DC fast: 50-350 kW, usually 480 V 3ph |
| PV load-side connection | Busbar 120% rule: inverter OCPD x 1.25 + main OCPD <= 1.2 x busbar rating, PV breaker at the opposite end (705.12(B)(3)) |
| PV supply-side connection | 705.11: conductors >= 6 AWG Cu, OCPD close to the tap (10 ft in NEC 2020; check edition for outdoor allowances) |
| ESS | Article 706 disconnects and labeling; count discharge as a source in fault and coordination studies |
- Example 120% check: 200 A busbar, 200 A main -> max PV breaker = (240 - 200) = 40 A -> inverter output <= 32 A continuous (40 / 1.25).
- Utility interconnection (IEEE 1547-2018 inverters) and anti-islanding are coordinated with the utility, not only the AHJ.

### Step 10 - Deliverables by phase
- SD: load estimate, service size request to utility, room sizes, emergency strategy narrative.
- DD: one-line, riser, panel locations, generator/ATS sizing, lighting concept, code analysis.
- CD: panel schedules, feeder schedule, plans (power, lighting, systems), details, Division 26 specifications, studies (SC, coordination, arc flash).

## Checks & common mistakes
- Applying 1.25 on top of Table 220.12 unit loads (2020+ values already include it) - oversized services.
- Using Table 220.12 values when the energy code (and 220.12(B)) would justify lower demand - oversized services.
- Mixing emergency and normal circuits in the same raceway/panel.
- No selective coordination study for 700/701 systems.
- Generator sized on running kW only - large elevator/fire pump starting kVA ignored.
- EVSE counted at reduced demand without a listed energy management system.
- GFCI omitted on 240 V kitchen/rooftop receptacles under NEC 2023.
- Egress lighting powered from the unit equipment without testing provisions (700.3, NFPA 101 monthly/annual tests).
- Table 220.84 used for a building without electric cooking or heating in every unit, or with fewer than 3 units (220.84(A) conditions).
- PV backfed breaker added to a panel without the 705.12 busbar check, or placed next to the main instead of at the opposite end.
- Generator and PV/ESS fault contribution left out of the service equipment SCCR check.
- Elevator feeders sized on running current only - 620.13 requires duty-rated current and Table 620.14 demand for multiple cars.

## Output template
```markdown
# Building Electrical Basis of Design - <Project>
**Codes:** NEC <ed>, IBC <ed>, NFPA 101 <ed>, Energy code <ed> | **Area:** <ft2> | **Occupancy:** ...
## Service load calculation
| Load category | Connected kVA | Demand factor | Demand kVA | Reference |
## Service & distribution summary
## Emergency / standby systems
| Branch | Loads | ATS | Transfer time | Coordination |
## Generator sizing
| Step | Loads | kW | skVA | Dip % |
## EV / PV / storage
## Energy code compliance (lighting, receptacle control, metering)
## Assumptions / open items
```

## Standards referenced
NFPA 70 Articles 210, 215, 220 (120 in 2026), 230, 517, 620, 625, 690, 695, 700, 701, 702, 705, 706, 750; NFPA 101; NFPA 110; NFPA 99; IBC; ASHRAE/IES 90.1; IECC; UL 1008 (ATS); UL 2202 / UL 2594 (EVSE).

## Worked example
Three-story office, 60,000 ft2, 480Y/277 V, LED lighting 0.6 W/ft2 actual, receptacles unknown.
- Lighting: Table 220.12 office 1.3 VA/ft2 x 60,000 = 78 kVA (125% already included in the unit load).
- Receptacles: 1 VA/ft2 = 60 kVA -> 10 + 0.5 x 50 = 35 kVA.
- HVAC: 3 x 60-ton RTUs, 480 V, MCA 120 A each -> 3 x 120 x 1.732 x 480 / 1000 = 299 kVA (MCA already carries 25% of the largest compressor).
- Elevators 2 x 40 hp (52 A) -> 2 x 52 x 0.831 = 86 kVA (Table 620.14 would allow 0.95 for 2 cars; kept at 100%); misc. 40 kVA.
- Total ~ 539 kVA -> 539,000 / (1.732 x 480) = 648 A -> 800 A service (GFPE not required < 1000 A); 20-25% growth gives ~ 780-810 A -> 800 A is tight, consider 1000 A with GFPE.

### Worked example 2 - Dwelling optional calculation (220.82)
2,000 ft2 single-family, 120/240 V: range 12 kW, dryer 5 kW, water heater 4.5 kW, dishwasher 1.2 kW, disposal 0.9 kW, 5 kVA AC, gas heat.
- General loads: 3 x 2,000 = 6,000 + 2 small-appliance + 1 laundry x 1,500 = 4,500 + appliances 23,600 = 34,100 VA.
- Demand: 10,000 + 0.40 x 24,100 = 19,640 VA; plus AC at 100% = 24,640 VA.
- Service current = 24,640 / 240 = 103 A -> 125 A minimum; 150-200 A recommended for EV/heat-pump readiness.
