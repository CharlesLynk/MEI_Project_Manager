---
name: fire-alarm
description: Designs and reviews fire alarm and emergency communication systems per NFPA 72, NFPA 101/IBC Section 907 and NEC Article 760 - required systems by occupancy, initiating device layout (smoke/heat/duct/beam), notification appliance audibility and strobe candela, secondary power (battery) and NAC voltage drop calculations, circuit class and survivability, and inspection/testing frequencies. Use when asked to "lay out smoke detectors", "battery calc for FACP", "NAC voltage drop", "strobe candela for this room", "does this building need a fire alarm", "review fire alarm submittal" or "NFPA 72 ITM schedule".
---
# Fire Alarm

Task templates: [tasks/fire-alarm.md](../tasks/fire-alarm.md)

## When to use
- Preparing a fire alarm design or performance specification for permit.
- Calculating standby batteries, NAC voltage drop and power supply loading.
- Reviewing shop drawings/submittals (device spacing, candela, wiring class, sequence of operations).
- Planning inspection, testing and maintenance (ITM) per NFPA 72 Chapter 14.
- Answering AHJ comments or retrofit/expansion of an existing system.

## Inputs to ask for (if missing)
1. Occupancy classification (IBC / NFPA 101), occupant load, number of stories, sprinklered or not, sleeping units.
2. Floor plans with ceiling heights, ceiling type (smooth, beamed, sloped), HVAC (supply diffusers, return grilles, airflow > 2,000 cfm units).
3. Code editions adopted (IBC/IFC, NFPA 72, NFPA 101, local amendments) and AHJ requirements (e.g., voice evacuation, two-way communication, ERRCS).
4. FACP/power supply make and model with device current draws (standby and alarm).
5. Ambient sound levels by space; ADA/accessibility requirements.
6. Sprinkler system details (waterflow, tamper, fire pump), elevator recall, smoke control, door holders, kitchen hood, special hazards.

## Method
### Step 1 - Determine required systems
Use IBC 907.2 (by occupancy) and NFPA 101 occupancy chapters: manual fire alarm boxes, automatic detection, smoke alarms in dwelling/sleeping units, voice/EVACS, duct detectors (IMC 606 / NFPA 90A), elevator recall (ASME A17.1 + NFPA 72 21.3), waterflow monitoring.

### Step 2 - Initiating devices (NFPA 72 Chapter 17)
- Spot smoke detectors on smooth ceilings: nominal spacing 30 ft (9.1 m) where no listed spacing; every point on the ceiling within 0.7 S = 21 ft of a detector; up to S/2 = 15 ft from walls.
- Heat detectors: listed spacing (e.g., 50 ft); reduce for ceiling heights above 10 ft per Table 17.6.3.5.1; within S/2 of walls; corridors may use rectangle method.
- Sloped ceilings, beams/joists, high air movement and stratification require adjustments; keep smoke detectors >= 3 ft from supply diffusers (manufacturer instructions).
- Manual fire alarm boxes: within 5 ft (1.5 m) of each exit doorway on each floor; max 200 ft (61 m) travel distance on the floor; operable part 42-48 in (1.07-1.22 m) AFF; grouped openings > 40 ft wide need a box within 5 ft of each side.
- Duct detectors (codes differ - AHJ decides which governs):
  - IMC 606.2.1: return air systems > 2,000 cfm, in the return duct/plenum upstream of filters, exhaust and outdoor air connections; 606.2.3 return risers > 15,000 cfm serving 2+ stories.
  - NFPA 90A: supply side of units > 2,000 cfm (downstream of filters); return side of units > 15,000 cfm serving more than one story.
  - Supervisory signal unless the AHJ requires alarm; remote test/indicator where detector is not visible or accessible.

### Step 3 - Notification appliances (NFPA 72 Chapter 18)
- Audible (public mode): >= 15 dB above average ambient sound level, or >= 5 dB above maximum sound level lasting >= 60 s, whichever is greater, measured 5 ft AFF; max 110 dBA at minimum hearing distance. Private mode: 10 dB above average ambient. Average ambient > 105 dBA requires visible signaling.
- Sleeping areas: greatest of 15 dB above average ambient, 5 dB above max (60 s), or 75 dBA at the pillow; low-frequency 520 Hz (+/-10 %) square wave audible required in sleeping areas (since 2010 edition, effective 2014).
- Typical average ambient levels for design when not measured (NFPA 72 Annex Table A.18.4.3 - informative; measure where possible):

| Occupancy | Business | Educational | Industrial | Institutional | Mercantile | Assembly | Residential | Storage |
|---|---|---|---|---|---|---|---|---|
| Avg ambient dBA | 55 | 45 | 80 | 50 | 40 | 55 | 35 | 30 |
| Public-mode target (+15) | 70 | 60 | 95 | 65 | 55 | 70 | 50 (75 sleeping) | 45 |
- Temporal-3 evacuation pattern (ANSI S3.41). Voice systems: intelligibility in each acoustically distinguishable space (ADS).
- Wall-mounted strobes, single appliance per room, room size to candela (NFPA 72-2022 Table 18.5.5.5.1(a); 2010-2016 editions numbered 18.5.4.3.1(a)/18.5.5.4.1(a)):

| Room (ft) | 20x20 | 28x28 | 30x30 | 40x40 | 45x45 | 50x50 | 54x54 | 55x55 | 60x60 | 63x63 | 68x68 | 70x70 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Min cd | 15 | 30 | 34 | 60 | 75 | 94 | 110 | 115 | 135 | 150 | 177 | 184 |
- Larger rooms (single wall strobe): 80x80 = 240 cd, 90x90 = 304, 100x100 = 375; better to use 2 or 4 synchronized strobes on opposite walls (e.g., 2 x 95 cd or 4 x 60 cd for 70x70; 4 x 30 cd for 60x60).
- Ceiling-mounted strobes at room center (Table 18.5.5.5.1(b)):

| Ceiling height | 20x20 | 30x30 | 50x50 | 70x70 |
|---|---|---|---|---|
| 10 ft | 15 cd | 30 cd | 95 cd | 185 cd |
| 20 ft | 30 cd | 45 cd | 95 cd | 185 cd |
| 30 ft | 55 cd | 75 cd | 95 cd | 185 cd |
- Off-center ceiling strobe: double the distance to the farthest wall to get the room size; ceilings > 30 ft: suspend at <= 30 ft or wall-mount.
- Wall strobe mounting: entire lens 80-96 in AFF (within 6 in of a low ceiling if 80 in is not possible). Corridors <= 20 ft wide: 15 cd, within 15 ft of each end and <= 100 ft apart. Synchronize when more than 2 strobes are in any field of view; flash rate 1-2 Hz.
- Sleeping rooms: 110 cd where lens center is >= 24 in below the ceiling, 177 cd where < 24 in; within 16 ft of the pillow horizontally in rooms larger than 16 x 16 ft.

### Step 4 - Secondary power (NFPA 72 10.6.7)
- Capacity: 24 h standby + 5 min alarm (15 min at maximum connected load for in-building EVACS/voice; other durations per Chapter 24 or AHJ).
- Ah = (I_standby x 24 h) + (I_alarm x t_alarm h); apply 1.25 aging factor (NFPA 72-2022, so an 80 %-capacity end-of-life battery still carries the load; 2019 and earlier editions used a 20 % margin = x1.2).
- Choose the next standard battery size (7, 12, 18, 26, 33, 55 Ah ...) and verify the charger can recharge per listing (typically within 48 h). Rechargeable secondary batteries must be listed (2022 edition, from Jan 1, 2024).

### Step 5 - NAC voltage drop
- Minimum supply voltage at end of standby: 20.4 V (85 % of 24 V, UL 864 test point) for a 24 VDC panel; appliance minimum listed voltage typically 16 V (regulated 24 V appliances, 16-33 VDC range).
- Allowable drop = 20.4 - V_min appliance (e.g., 4.4 V); many designers limit to 10 % or 2.4 V for margin.
- Lumped load (conservative): Vd = I_total x 2 x L x R/1000 (R ohm/kft at 75 C or 20 C per manufacturer method). Distributed load: sum segment drops, each segment carrying the current of all downstream appliances.
- Copper DC resistance (uncoated solid, 75 C, NEC Chapter 9 Table 8, ohm/kft): 18 AWG 7.77; 16 AWG 4.89; 14 AWG 3.07; 12 AWG 1.93; 10 AWG 1.21. Stranded is slightly higher (14 AWG 3.14, 12 AWG 1.98).
- Use the RMS/peak current at the lowest listed voltage from the data sheet (strobe current rises as voltage falls). Load each NAC at <= 80 % of rated output to allow future devices.

### Step 6 - Circuits, pathways and wiring
- Pathway Class A, B, N, X (NFPA 72 Chapter 12); survivability levels 0-3 for EVACS and in-building relocation strategies (2-hour rated cable/enclosure where required).
- NEC Article 760: power-limited (FPL, FPLR, FPLP) cable types by space; separation of power-limited from non-power-limited circuits; dedicated branch circuit, red-marked disconnect, accessible only to qualified personnel, no GFCI/AFCI on the FACP circuit (760.41/760.121).
- Monitor for integrity: open, ground fault, short (where required).

### Step 7 - Sequence of operations matrix
Inputs (rows) vs outputs (columns): general alarm, voice message, elevator recall primary/alternate, shunt trip, AHU shutdown, door release, smoke damper closure, sprinkler supervisory, central station transmission.

### Step 8 - ITM (NFPA 72 Chapter 14)
Typical frequencies (confirm in Table 14.3.1 / 14.4.3.2 of the adopted edition): functional test of initiating devices and notification appliances annually; supervisory and waterflow devices inspected semiannually (2022 change from quarterly); VRLA batteries semiannual temperature, charger, cell/unit voltage (replace below 13.26 V per 12 V unit) and ohmic tests, replacement or load test about every 3 years (2019+ editions); smoke detector sensitivity within 1 year after installation and every alternate year thereafter. Record keeping per Chapter 7.

### Step 9 - Submittal / shop drawing review checklist
| Item | Check |
|---|---|
| Equipment listing | UL 864 FACP, UL 268 smoke, UL 521 heat, UL 1971/464 appliances; compatibility listing of detectors with panel |
| Device layout | Spacing, wall distances, ceiling adjustments, duct detector locations and remote test stations |
| Notification | Candela per room size, sync modules, audible levels by space, sleeping-area appliances |
| Calculations | Battery calc with 1.25 factor, NAC voltage drop at 20.4 V, power supply loading <= 80 % |
| Wiring | Riser diagram, pathway class, survivability, cable types (Art. 760), separation |
| Sequence | Matrix matches design narrative and other trades (elevator, HVAC, doors, sprinkler) |
| Monitoring | Supervising station method (DACT, cellular, radio) per NFPA 72 Chapter 26 |
| Documentation | Record of completion form (NFPA 72 Chapter 7), as-builts, site-specific software copy |

### Step 10 - Typical device current ranges (screening only - always use manufacturer data sheets)
- Addressable smoke detector standby: ~0.2-0.5 mA each; addressable module: ~0.3-1 mA each.
- Horn/strobe 24 V: roughly 40-60 mA at 15 cd up to 150-250 mA at 110-185 cd (RMS, regulated 24 V); horns ~20-50 mA.
- Annunciator: ~25-100 mA standby; DACT/cellular communicator: ~25-100 mA standby, higher in alarm.

### Step 11 - Edge cases
| Situation | Approach |
|---|---|
| Non-square room | Use the smallest square that encloses the room (e.g., 30 x 38 ft -> 40 x 40) |
| Room larger than table | Split into squares with 2-4 synchronized strobes, or use the performance-based method (0.0375 lm/ft2) |
| Strobes viewed from two rooms (glass walls) | Treat as one field of view - synchronize across NACs/panels |
| Ceiling > 30 ft | Suspend ceiling strobes at <= 30 ft or wall-mount; beam or aspirating smoke detection |
| Ambient > 105 dBA (plant floor) | Visible signaling required; audible max 110 dBA |
| Kitchens/near cooking | Smoke alarms/detectors within 20 ft of cooking listed for nuisance resistance (2022 edition) or heat detection |
| Existing system expansion | Confirm spare NAC/SLC capacity, battery recalc with new load, compatibility of new devices |

## Checks & common mistakes
- Applying smoke detector 30 ft spacing to high ceilings, beams or sloped ceilings without adjustment.
- Strobes not synchronized across NACs; candela underestimated in large/odd rooms; ceiling strobes using wall table.
- Battery calc missing a device class (relays, annunciators, communicator) or using standby current of the panel only.
- Using 1.2 instead of 1.25 on a 2022-edition project (or vice versa); rounding down to a battery size below the required Ah.
- NAC voltage drop calculated at 24 V nominal instead of 20.4 V end-of-discharge.
- Strobe current taken at 24 V instead of at the lowest listed voltage.
- Duct detectors installed in airflow outside listed velocity range; no remote test station; supply vs return location not coordinated with the AHJ's code (IMC vs NFPA 90A).
- No 520 Hz low-frequency sounders in sleeping units where required (hotels, dorms).
- Sleeping-room strobe 110 cd mounted within 24 in of the ceiling (needs 177 cd).
- Fire alarm cable type wrong for plenum (FPLP needed) or mixing with Class 1 circuits.
- Pull station missing at a secondary exit or travel distance > 200 ft not checked.

## Output template
```markdown
# Fire Alarm Design Narrative - <Project>
Codes: IBC/IFC <yr>, NFPA 72-<yr>, NFPA 101-<yr>, NEC <yr> | Occupancy: <> | Sprinklered: <Y/N>
## 1. Required systems and features
## 2. Device layout basis (spacing, ceiling heights, adjustments)
## 3. Notification design
| Space | Ambient dBA | Required dBA | Appliance | Candela | Qty |
## 4. Battery calculation
| Device | Qty | Standby mA | Alarm mA | Total standby | Total alarm |
Total Ah = (Isb x 24) + (Ia x t) = <>; x 1.25 = <> -> Battery <> Ah
## 5. NAC voltage drop
| NAC | Load A | Wire | Length ft | Vd | V at EOL | OK? |
## 6. Wiring, pathway class, survivability
## 7. Sequence of operations matrix
## 8. ITM schedule
```

## Standards referenced
NFPA 72 (National Fire Alarm and Signaling Code) Ch. 7, 10, 12, 14, 17, 18, 21, 23, 24; NFPA 101; IBC/IFC Section 907; IMC 606; NFPA 90A; NFPA 70 (NEC) Art. 760, Chapter 9 Table 8; UL 864, UL 268, UL 521, UL 1971; ASME A17.1; ADA Standards; ANSI S3.41.

## Worked example
Two-story office, sprinklered, addressable FACP; standby load 0.45 A, alarm load 3.2 A, 5 min alarm.
- Standby: 0.45 x 24 = 10.80 Ah. Alarm: 3.2 x 5/60 = 0.27 Ah. Sum 11.07 Ah x 1.25 = 13.8 Ah -> two 12 V 18 Ah batteries.
- NAC-1: 2.0 A of strobes/horns, longest one-way run 400 ft, lumped load. 14 AWG: Vd = 2.0 x 2 x 400 x 3.07/1000 = 4.91 V -> EOL 15.5 V < 16 V FAIL. 12 AWG: Vd = 2.0 x 800 x 1.93/1000 = 3.09 V -> EOL 17.3 V OK (or split NAC).
- Conference room 30 x 38 ft: use 40 x 40 row -> 60 cd wall strobe (one per room, centered on long wall).
- Open office 120 ft long, smooth 9 ft ceiling: smoke detection not required (sprinklered, IBC) except elevator lobbies, machine room and FACP location; pull stations at 4 exit doors, travel <= 200 ft confirmed.

## Worked example 2 - voice system battery and distributed NAC
Hotel EVACS: standby 0.80 A, alarm 6.5 A for 15 min.
- Standby 0.80 x 24 = 19.20 Ah; alarm 6.5 x 15/60 = 1.63 Ah; sum 20.83 Ah x 1.25 = 26.03 Ah -> 26 Ah is short by 0.03 Ah -> select 33 Ah (never round down).
- Corridor NAC: 10 strobes at 0.15 A, first 100 ft from panel then 50 ft apart (550 ft total), 14 AWG (3.07 ohm/kft).
  - Lumped: 1.5 A x 2 x 550 x 3.07/1000 = 5.07 V -> 15.3 V FAIL.
  - Distributed (segment k carries the current of all appliances beyond it): Vd = 2.99 V -> last strobe 17.4 V PASS. Document the distributed method on the calc sheet.
