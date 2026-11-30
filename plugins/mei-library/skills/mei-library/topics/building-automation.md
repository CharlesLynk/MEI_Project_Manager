---
name: building-automation
description: Designs building automation systems (BAS/BMS) - point lists, BACnet architecture (BACnet/IP and MS/TP), controller and network sizing, sequences of operation, energy-code control requirements, 24 VAC control power, and integration with lighting, metering, fire alarm and smoke control. Use when asked to "write a BAS point list", "design a BACnet network", "write a sequence of operation", "size control transformers", "check ASHRAE 90.1 controls" or "integrate a BMS".
---
# Building Automation

Task templates: [tasks/building-automation.md](../tasks/building-automation.md)

## When to use
- Specifying a new BAS for offices, schools, hospitals, labs, campuses or data halls.
- Producing a points list, controller schedule and riser diagram for HVAC, lighting, metering and plumbing systems.
- Writing or reviewing sequences of operation (AHU, VAV, chiller plant, boiler plant, exhaust).
- Checking energy code control requirements and measurement/verification metering.
- Integrating third-party systems (VFDs, chillers, generators, meters, lighting, access control) via BACnet or Modbus.

## Inputs to ask for (if missing)
1. Building type, gross area (ft2), floors, mechanical equipment schedule (AHUs, VAVs, FCUs, pumps, chillers, boilers, exhaust fans).
2. Energy code edition adopted (ASHRAE 90.1 version or IECC), and any LEED / utility-incentive metering requirements.
3. Integration list: which equipment comes with factory controls and which protocol.
4. Head-end requirements: graphics, trending, alarming, remote access, owner IT policy.
5. Smoke control / fire alarm interface requirements (AHJ, NFPA 92, UL 864 UUKL listing if dedicated smoke control).
6. Preferred vendors or open-protocol mandate.

## Method
### Step 1 - Architecture
- Tiers: server/head-end and workstations; supervisory/network controllers (BACnet/IP); field controllers (BACnet/IP or MS/TP); sensors/actuators.
- BACnet/IP uses UDP port 47808 (0xBAC0); use BBMD or BACnet/SC across subnets; segregate on a BAS VLAN with firewall to corporate IT.
- BACnet MS/TP (RS-485): up to 32 full unit loads per segment without repeater (more with 1/2, 1/4 or 1/8 unit-load transceivers), MAC 0-127 for masters and 128-254 for slaves (255 = broadcast), about 4,000 ft (1,200 m) per segment, standard baud rates 9.6, 19.2, 38.4 and 76.8 kbps (57.6/115.2 kbps added by addendum - all devices on a trunk must support the chosen rate). Practical design limit about 32-50 controllers per trunk for response time.
- Set Max_Master to the highest MAC actually used on the trunk (default 127 makes every token pass poll empty addresses); keep MACs contiguous from low numbers.
- Assign unique Device Instance numbers per site scheme (e.g., building number x 1,000 + controller).
- Device Instance range is 0 to 4,194,302 (22-bit); plan blocks per building so campuses never collide.
- MS/TP wiring rules: daisy chain only (no stars or long stubs), 120 ohm termination at both physical ends, bias at one point (often the router), shielded twisted pair rated for RS-485 (typically 22-24 AWG, low capacitance); shield continuous and grounded at one end only.
- Size routers/supervisory controllers by trunk count and total objects (vendor limits); keep chatty COV subscriptions and trend polling off the MS/TP trunks where possible.

### Step 2 - Point list per equipment (typical)
| Equipment | DI | DO | AI | AO | Network |
|---|---|---|---|---|---|
| VAV with reheat (hot water) | 0 | 0 | 3 (space T, airflow, discharge T) | 2 (damper, valve) | - |
| AHU single duct VAV with VFD supply/return | 6-10 | 4-6 | 10-14 | 5-7 | VFD via BACnet |
| Chilled water pump on VFD | 2 | 1 | 1 | 1 | VFD |
| Exhaust fan | 1 | 1 | 0 | 0 | - |
| Chiller (integrated) | 1 | 1 | 2 | 1 | 50-150 objects via BACnet |
- Count hardware points per controller; add 10-20% spare points; check controller I/O mix (UI/UO universal points).

### Step 3 - Sequences of operation
- Use ASHRAE Guideline 36 high-performance sequences where possible (trim-and-respond static pressure and supply air temperature reset, dual-max VAV logic, economizer high-limit).
- Minimum sequence content table:

| Section | What it must state |
|---|---|
| Modes | Occupied, unoccupied, warm-up, cool-down, setback, safety shutdown |
| Setpoints | Value and adjustable range, who may change them |
| Control loops | Controlled variable, actuator, reset logic, limits |
| Alarms | Condition, delay, priority, who is notified |
| Failure positions | Fail open / closed / last on loss of power or signal |

- Each sequence must define: operating modes (occupied, unoccupied, warm-up, setback), setpoints with adjustable ranges, alarms, failure positions (fail open/closed/last), safeties (freezestat, high static, smoke) hardwired independent of software.

### Step 4 - Energy code checks (ASHRAE 90.1, Section 6.4.3 / 6.5)
- Zone thermostatic control and deadband (at least 5 F / 3 C between heating and cooling where both are provided).
- Off-hour controls: automatic shutdown, setback, optimum start; isolation by zone groups.
- Supply air temperature reset and static pressure reset (VAV with DDC to the zone).
- Economizer requirements and fault detection (climate-zone dependent).
- Demand control ventilation thresholds for high-occupancy spaces; variable-speed fan/pump requirements by hp.
- Confirm thresholds against the adopted edition; they change between versions.

### Step 5 - Control power (24 VAC)
- Transformer VA = sum (controller VA + actuator VA running, use actuator sizing VA for AC) x 1.2.
- NEC Class 2 limits (Chapter 9 Table 11(A)): 24 VAC inherently/non-inherently limited source maximum 100 VA; split into multiple Class 2 transformers rather than exceeding.
- Wire drop: V_drop = 2 x L x I x R per ft; keep actuators above their minimum voltage (often 19.2 VAC, -20%).
- Conductor resistance (NEC Chapter 9 Table 8, uncoated copper, stranded, 75 C): 18 AWG 7.95; 16 AWG 4.99; 14 AWG 3.14; 12 AWG 1.98 ohm/1,000 ft (solid 7.77 / 4.89 / 3.07 / 1.93).
- Keep transformer secondaries ungrounded or grounded consistently per manufacturer - mixing a grounded-secondary controller and a floating actuator on one transformer, or reversing 24 VAC polarity between devices, damages half-wave rectified inputs.
- Transformers fed from dedicated or equipment circuits per specification; label source panel and circuit.

### Step 6 - Integration
- Request PICS (Protocol Implementation Conformance Statement) and BTL listing from each vendor; confirm required BIBBs (read/write property, COV, alarms, trends, schedules).
- Map each integrated object: name, object type/instance, units, read/write, COV increment.
- Fire alarm interfaces: smoke detector shutdown and smoke damper control usually hardwired from fire alarm relays; dedicated smoke control requires UL 864 UUKL-listed equipment and firefighter's smoke control panel where the code requires it.

### Step 7 - Commissioning
- Point-to-point checkout (each point verified end to end), functional performance tests per sequence, trend review 2-4 weeks, training and O&M per ASHRAE Guideline 0 / Standard 202 process.

### Step 8 - Sensors and devices quick reference
| Item | Typical spec |
|---|---|
| Space temperature sensor | 10k thermistor or 1k Pt RTD, +/-0.5 F accuracy |
| Duct static pressure | 0-2 in w.c. or 0-5 in w.c., 4-20 mA / 0-10 V |
| Airflow station | +/-5% accuracy, straight-run per manufacturer |
| CO2 for DCV | 0-2,000 ppm, +/-75 ppm, self-calibrating |
| Damper/valve actuator | 24 VAC, 0-10 V or 2-10 V control, spring return where fail-safe required |
| Current switch (fan/pump proof) | Adjustable, split-core; VFD-rated where after a drive |

### Step 9 - Metering and M&V
- Electrical submeters on HVAC, lighting, plug loads and tenant separation per 90.1 Section 8.4.3 (threshold by building size/edition); BTU meters on chilled/hot water where required.
- Meters on BACnet/IP or Modbus TCP; trend 15-minute interval data, retain at least 36 months (check edition).

### Step 10 - Cybersecurity and IT coordination
- BAS on its own VLAN/VRF; firewall between BAS and corporate; no direct internet exposure of controllers.
- BACnet/SC (secure connect, TLS) for new installations where supported; unique accounts, MFA for remote access.
- Patch/backup plan for head-end; controller database backups at turnover.

### Step 11 - BACnet objects and naming
| Object type | Typical use |
|---|---|
| Analog Input / Output / Value (AI, AO, AV) | Sensors, actuator commands, setpoints |
| Binary Input / Output / Value (BI, BO, BV) | Status, start/stop, modes |
| Multi-state Input / Value (MSI, MSV) | Operating modes, fan speed stages |
| Schedule, Calendar | Occupancy schedules, holidays |
| Trend Log | Local trend buffers (size and interval per point) |
| Notification Class, Event Enrollment | Alarm routing and priority |
- Command priority array (1-16): 1 manual life safety, 2 automatic life safety, 5 critical equipment control, 8 manual operator, 16 default/schedule. Life-safety writes at 1-2 must not be overridden by operator commands.
- Object name convention: Building_Floor_System_Equipment_Point (e.g., B12_F3_AHU2_SAT); unique site-wide.

### Step 12 - Energy code control checklist (verify against the adopted 90.1/IECC edition)
- Deadband >= 5 F (90.1 6.4.3.1.2); setback/shutdown (6.4.3.3); optimum start for large systems; zone isolation by floor or area.
- VAV: static pressure reset (6.5.3.2.3) and SAT reset (6.5.3.5); DDC to the zone required for reset by zone demand.
- Economizer fault detection and diagnostics for qualifying air-cooled units (6.4.3.12 in recent editions).
- Ventilation: DCV in high-density spaces; occupancy-sensor ventilation reset in recent editions.
- Metering: electrical monitoring per 8.4.3 (buildings over 25,000 ft2 in the editions that require it), 15-minute data retained 36 months.

## Checks & common mistakes
- Freeze/high-static safeties in software only - must be hardwired to stop the fan.
- MS/TP trunks overloaded (too many devices, wrong baud mixing, missing termination/bias, shield bonded at both ends).
- Duplicate Device Instances across buildings -> devices disappear from the network.
- Sequences copied from another job with wrong setpoints; no failure positions defined.
- Class 2 transformers above 100 VA, or one transformer shared across floors with large voltage drop.
- Trends not configured at handover; no meters for M&V.
- Universal inputs configured for the wrong sensor type (10k type 2 vs type 3 thermistor curves) - readings off by several degrees.
- Airflow proof by current switch set below belt-loss current - fan shows 'on' with a broken belt.
- Graphics without setpoint/override indication - hidden manual overrides waste energy for years.
- No trend storage plan; controllers overwrite local trend buffers within days.
- Network controllers powered from non-UPS circuits - BAS goes dark on every utility blip.
- Max_Master left at 127 on short trunks - slow token rotation and sluggish response.
- Operator overrides written at priority 8 never released - schedules (priority 16) stop working silently.
- Mixed baud rates or auto-baud devices on one trunk failing to lock after power loss.

## Output template
```markdown
# BAS Design Summary - <Building>
## Architecture & riser (head-end, network controllers, trunks)
| Trunk | Protocol/baud | Devices | Length | Termination |
## Points list summary
| Equipment | Qty | DI | DO | AI | AO | Network objects | Controller |
## Sequences of operation (by system)
## Energy code compliance checklist (90.1 edition ...)
## Control power (transformer, VA, circuits)
## Integration map (vendor, protocol, PICS/BTL, objects)
## Commissioning plan
```

## Standards referenced
ANSI/ASHRAE 135 (BACnet) and ISO 16484-5, ASHRAE Guideline 36, ANSI/ASHRAE/IES 90.1 (Sections 6.4.3, 6.5, 8.4.3 metering), IECC, ASHRAE Guideline 0 / Standard 202 (commissioning), NEC Articles 725 and Chapter 9 Table 11(A), NFPA 72, NFPA 92, UL 864 (UUKL), TIA/EIA-485.

## Worked example
Three-story office, 60,000 ft2: 2 VAV AHUs (VFD supply + return), 120 VAV boxes with HW reheat, 2 HW pumps, 2 boilers, 6 exhaust fans.
- Hardware points: VAV 120 x 5 = 600; AHU 2 x 30 = 60; pumps 2 x 5 = 10; exhaust 6 x 2 = 12; boiler plant 15 -> 697 + 15% spare = about 800 points.
- MS/TP: 120 VAV controllers on 4 trunks of 30 (one per floor wing) at 76.8 kbps; AHU, plant controllers on BACnet/IP.
- 24 VAC per floor: 40 VAVs x (controller 5 VA + damper 3 VA + valve 4 VA) = 480 VA x 1.2 = 576 VA -> more than 100 VA, so split: 5 VAVs x 12 VA x 1.2 = 72 VA per 75 VA Class 2 transformer -> 8 transformers per floor.
- Code: Guideline 36 static pressure reset (trim and respond) and SAT reset; DCV in conference rooms; 5 F deadband; optimal start.

### Worked example 2 - 24 VAC drop to an AHU actuator cluster
AHU controller 15 VA + 4 actuators x 10 VA = 55 VA at 24 VAC -> I = 55 / 24 = 2.29 A; transformer in the electrical room 150 ft away.
- 18 AWG stranded (7.95 ohm/kft): V_drop = 2 x 150 x 2.29 x 0.00795 = 5.47 V -> 18.5 VAC at the AHU < 19.2 VAC minimum -> fails.
- 14 AWG stranded (3.14 ohm/kft): 2 x 150 x 2.29 x 0.00314 = 2.16 V -> 21.8 VAC -> OK (better: mount the 75 VA transformer at the AHU and run 120 VAC to it).
- 55 VA x 1.2 = 66 VA <= 100 VA -> one Class 2 transformer.
