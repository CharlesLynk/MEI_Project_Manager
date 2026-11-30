---
name: plc-automation-controls
description: Designs PLC-based control systems and industrial control panels - I/O lists and sizing, controller/CPU selection, IEC 61131-3 program structure (ladder, structured text, function blocks), control power and 24 VDC budgets, NFPA 79 / UL 508A panel rules and SCCR. Use when asked to "write ladder logic", "build an I/O list", "size a PLC", "design a control panel", "calculate panel SCCR", "write structured text for a sequence" or "review a PLC program".
---
# Automation & Controls (PLC)

Task templates: [tasks/plc-automation-controls.md](../tasks/plc-automation-controls.md)

## When to use
- Defining the control architecture for a machine, skid or process unit (PLC, remote I/O, safety PLC, HMI).
- Building an I/O list and counting I/O by type with spare capacity, then selecting CPU and modules.
- Writing or reviewing IEC 61131-3 logic: motor start/stop, sequences, interlocks, PID, alarms, state machines.
- Laying out an industrial control panel: control transformer, 24 VDC supply, wire colors, enclosure rating, SCCR label.
- Troubleshooting a machine that will not start, faults intermittently or behaves differently from the sequence of operation.

## Inputs to ask for (if missing)
1. Process/machine description and written sequence of operation (or P&ID / functional description).
2. Device list: motors (hp, starter type, VFD), valves (solenoid voltage, feedback), instruments (signal type 4-20 mA, RTD, HART), safety devices.
3. Platform preference (Rockwell, Siemens, Schneider, CODESYS-based, etc.) and site standards / tag naming convention.
4. Supply: service voltage, available fault current at the panel feeder, control voltage (120 VAC or 24 VDC).
5. Environment: enclosure location (indoor/outdoor/washdown/hazardous area classification), ambient temperature.
6. Safety requirements: risk assessment result, required Performance Level (ISO 13849-1) or SIL (IEC 62061), stop categories.
7. Communications: HMI/SCADA, network protocol, remote access policy.

## Method
### Step 1 - Functional decomposition
- Split the system into equipment modules (pump, conveyor, valve, tank) and control modules (motor, valve, analog input). One reusable code object (UDT/AOI/FB) per device type.
- Write the state model for each unit: Idle, Starting, Running, Stopping, Faulted, Manual (ISA-88 style naming where batch is involved).
- Identify every interlock (permissive = must be true to start; trip = forces stop) and every alarm.

### Step 2 - Build the I/O list
Count per device using typical templates:

| Device | DI | DO | AI | AO |
|---|---|---|---|---|
| FVNR motor starter | 2 (running aux, overload/fault) | 1 (run) | 0 | 0 |
| VFD hardwired | 3 (run, fault, ready) | 2 (run, reset) | 1 (speed fb) | 1 (speed ref) |
| VFD on network | 0-1 (safe-torque-off status) | 0 | 0 | 0 |
| Solenoid valve with 2 limit switches | 2 | 1 | 0 | 0 |
| Modulating valve | 0-2 | 0 | 1 (position) | 1 |
| Transmitter 4-20 mA | 0 | 0 | 1 | 0 |
| E-stop / guard (safety-rated) | 2 (dual channel to safety I/O) | 0 | 0 | 0 |

- Add 20% installed spare per I/O type and 20-25% free slot/rack space (common owner standard; confirm).
- Group I/O by area and by voltage; never mix 120 VAC and 24 VDC on one terminal block row without a barrier.

### Step 3 - Select controller and modules
- Points per module (typical 16 DI/DO, 8 AI/AO); modules = ceil(points x 1.2 / channels).
- Memory: tags and logic of comparable projects plus 50% growth.
- Scan time target: discrete machine 5-20 ms; process 50-250 ms periodic task for PID. Fastest event must be > 2 x scan + I/O update time, otherwise use high-speed counter or event task.
- Network I/O connections: check controller connection limits and RPI loading (hand off to industrial-networks).

### Step 4 - Program structure (IEC 61131-3)
- Languages: LD for discrete interlocks and maintenance readability; ST for math, arrays, state machines; FBD for analog/PID; SFC for sequences.
- Standard task layout: Continuous/main (device logic), Periodic 100 ms (PID, analog scaling), Event (high-speed), Safety task (separate, locked).
- Scaling: EU = EU_min + (raw - raw_min) x (EU_max - EU_min) / (raw_max - raw_min). NAMUR NE 43: 3.8-20.5 mA = valid measurement (3.8-4.0 and 20.0-20.5 mA = under/over-range saturation); <= 3.6 mA or >= 21.0 mA = transmitter failure. Alarm "bad PV" at the failure limits and "out of range" in the 3.6-3.8 / 20.5-21.0 mA bands.
- Motor seal-in (ladder): Start NO in parallel with Run output, in series with Stop NC, OL NC and Permissive; fail-to-start alarm if running feedback not seen within 3-5 s.
- Structured text state-machine skeleton:
```
CASE State OF
  0: (* IDLE *)    IF StartCmd AND Permissive THEN State := 10; END_IF;
  10: (* STARTING*) RunOut := TRUE; tStart(IN:=TRUE, PT:=T#5S);
                    IF RunFb THEN State := 20; ELSIF tStart.Q THEN State := 90; END_IF;
  20: (* RUNNING *) IF StopCmd OR NOT Permissive THEN State := 30; END_IF;
  30: (* STOPPING*) RunOut := FALSE; IF NOT RunFb THEN State := 0; END_IF;
  90: (* FAULT   *) RunOut := FALSE; IF Reset AND NOT RunFb THEN State := 0; END_IF;
END_CASE;
```
- Reset timers on state change; never write the same output from two places.

### Step 5 - Safety functions
- Run the risk assessment (ISO 12100) -> required PLr (ISO 13849-1) per safety function.
- NFPA 79 / IEC 60204-1 stop categories: 0 = immediate removal of power; 1 = controlled stop then power removed; 2 = controlled stop with power maintained. E-stop must be category 0 or 1.
- Safety functions run in safety-rated hardware (safety relay or safety PLC + STO); standard PLC only monitors.

### Step 6 - Control panel design
- Control transformer VA >= max(sealed VA x 1.25, inrush-based selection from vendor regulation chart at 90-95% voltage).
- 24 VDC supply: sum of I/O module, sensor, solenoid and HMI loads x 1.25; consider redundancy module for critical process.
- NFPA 79 conductor colors (13.2.4): red = ungrounded AC control; blue = ungrounded DC control; yellow/orange = foreign-voltage circuits that stay live with the disconnect open; white = grounded AC current-carrying; white with blue stripe = grounded DC; green or green/yellow = protective ground.
- Enclosure: NEMA 12 indoor industrial, 4X washdown/corrosive, 3R outdoor; heat load W = sum of dissipation; check internal rise vs. 40 C (104 F) component limit, add fan/AC if needed.
- SCCR per UL 508A Supplement SB (SB4.1.1 three steps): (a) SCCR of each power-circuit component (SB4.2: marked rating, tested combination, or Table SB4.1 assumed value); (b) raise branch-circuit components where the feeder device is current-limiting and its peak let-through Ip (Table SB4.2 for fuses, manufacturer curves for current-limiting breakers) at the available fault does not exceed the component rating (SB4.3) - this does not raise branch protective devices themselves; (c) panel SCCR = lowest of the branch and feeder values, limited by the feeder protective device interrupting rating (SB4.4). Panel SCCR must be >= available fault current (NEC 409.22, 670.5).
- UL 508A Table SB4.1 assumed ratings for unmarked components (kA): bus bars 10; circuit breaker (incl. GFCI) 5; current shunt 10; fuseholder 10; overload relay 5; switches (non-mercury) 5; motor controller 0-50 hp 5, 51-200 hp 10, 201-400 hp 18, 401-600 hp 30, 601-900 hp 42, 901-1500 hp 85; meter socket base 10; miniature fuse 10 (125 V circuits only); receptacle GFCI 2, other 10; supplementary protector 0.2; switch unit 5; terminal block or power distribution block 10.

### Step 7 - PID and analog control notes
- Use the platform PID block in a periodic task; loop update time 3-10x faster than the process time constant.
- Starting tunings (screening, then tune in field): flow Kc 0.3-0.8, Ti 0.1-0.5 min; level (averaging) Kc 1-2, Ti 5-20 min; temperature Kc 1-5, Ti 2-10 min, Td about Ti/4.
- Implement bumpless transfer (manual tracks output), anti-windup (clamp integral at output limits), and PV quality checks that force manual on bad signal.
- Rate-of-change and deadband on analog alarms to avoid chattering.

### Step 8 - Quick reference data
| Item | Typical value |
|---|---|
| 4-20 mA loop burden | Up to 250-600 ohm; 24 VDC loop supply |
| Discrete input (24 VDC, IEC 61131-2) | Type 1: ON 15-30 V, >= 2 mA; Type 2: ON 11-30 V, >= 6 mA; Type 3: ON 11-30 V, >= 2 mA; OFF <= 5 V (all types) |
| Solenoid coil (24 VDC) | 2-8 W |
| Control relay coil (24 VDC) | 0.5-1.5 W |
| Panel internal design ambient | 104 F (40 C) max for most components |
| Spare I/O / rack space | 20% / 20-25% (owner standard) |

### Step 9 - Control power details
- Control transformer: sum sealed VA of all coils, pilot lights and relays that can be energized at once; inrush VA = inrush of the largest group that picks up simultaneously + sealed VA of everything else; pick the size whose 90%-secondary-voltage inrush rating (vendor regulation table) covers it. Primary fuses per NEC 430.72(C) / 450.3(B); secondary OCPD per 430.72(C).
- Ground one side of the control transformer secondary (X2) and protect the ungrounded conductor only (NFPA 79 Chapter 9); or use ground-fault monitoring on an ungrounded control circuit.
- 24 VDC: separate fused or electronically protected circuits for (1) CPU and I/O logic, (2) field sensors, (3) outputs/solenoids, so a field short does not drop the controller. Class 2 protected outputs (<= 100 VA) simplify wiring rules.
- Voltage drop on 24 VDC field runs: V = 2 x L x I x R; solenoids typically need >= 21.6 V (-10%).

### Step 10 - Cause-and-effect and interlock documentation
| Cause (initiator) | Tag | Effect 1 | Effect 2 | Reset |
|---|---|---|---|---|
| Tank level LL | LSLL-101 | Stop P-101A/B | Close XV-101 | Manual after level OK |
| Discharge pressure HH | PSHH-102 | Stop P-101A/B | Alarm high priority | Manual |
| E-stop pressed | HS-100 | STO both drives (safety) | Close all XV | Safety reset + HMI reset |
- Every trip: latch, first-out, require manual reset; every permissive: auto-clears, shown on HMI.
- Bypasses (maintenance overrides) must be timed, alarmed and logged; never bypass a safety function from the standard PLC.

### Step 11 - Testing and commissioning
- FAT: I/O point-to-point with simulator, sequence walk-through against the functional description, alarm and interlock test matrix, failover test of redundant hardware.
- SAT: loop checks from field device to HMI, motor bump tests (rotation), safety function validation per ISO 13849-2, as-built program backup with version control.
- Documentation: I/O list, cause-and-effect matrix, electrical drawings per NFPA 79 Chapter 17, program printout, setpoint list, spare parts list.

## Checks & common mistakes
- Using a standard PLC output alone for an E-stop or guard - not acceptable as the safety function.
- Fail-safe wiring: stops, trips and high-level switches must be normally closed (de-energize to trip).
- Double coil / same output written in two routines - last rung wins, intermittent behavior.
- Analog inputs without wire-break detection; using raw counts in logic instead of engineering units.
- No first-out alarm capture on trips; operators lose the root cause.
- Forgetting the 20% spare or rack space; panel SCCR label left as "5 kA" while feeder has 35 kA available.
- 24 VDC common grounded in multiple points (ground loops) or not grounded at all where the design requires.
- Assuming an unmarked component is 'high fault rated' - unmarked = Table SB4.1 value (supplementary protector only 0.2 kA).
- Supplementary protectors (UL 1077) used as branch-circuit protection - not permitted; use UL 489 breakers or branch-rated fuses.
- Treating a 3.7 mA signal as 'low process value' - it is NE 43 under-range; < 3.6 mA is a device failure.
- No watchdog/heartbeat between PLC and HMI or between PLCs - a frozen controller keeps stale outputs on screen.
- Online edits without a backup and change log; no MOC for interlock changes.
- 120 VAC and 24 VDC conductors in the same wireway without segregation or same-insulation rating (NFPA 79 Chapter 13).
- Output modules switching inductive DC loads without suppression diodes - contact/transistor failure and EMI.

## Output template
```markdown
# Control System Design - <Machine/Unit>
**Platform:** ... | **Control voltage:** ... | **Available fault current:** ... kA
## Architecture (CPU, I/O drops, safety, HMI, network)
## I/O summary
| Type | Used | Spare 20% | Installed | Modules |
## I/O list (tag, description, type, module/channel, range, alarm limits)
## Sequence of operation / state model
## Interlocks & permissives table
## Code (LD / ST excerpts with comments)
## Safety functions (function, PLr, architecture, stop category)
## Panel: transformer VA, 24 VDC budget, heat load, enclosure, SCCR
## Open items / assumptions
```

## Standards referenced
IEC 61131-3 (programming languages), NFPA 79 (Electrical Standard for Industrial Machinery), UL 508A incl. Supplement SB (SCCR), NEC Articles 409 and 670, IEC 60204-1, ISO 12100, ISO 13849-1/-2, IEC 62061, ISA-88, ISA-5.1, NAMUR NE 43.

## Worked example
Transfer pump skid: 2 pumps on VFDs (network), 1 tank level transmitter, 2 pressure transmitters, 4 on/off valves with 2 limit switches, 1 E-stop.
- DI: VFD STO status 2 + valve limits 8 + E-stop monitor 1 + 2 HOA x 2 = 15; DO: valve solenoids 4 + horn 1 = 5; AI: 3; AO: 0.
- With 20% spare: DI 18 -> 2 x 16-ch; DO 6 -> 1 x 16-ch; AI 4 -> 1 x 8-ch. Safety: E-stop dual channel to safety relay driving STO on both drives (category 0, target PL d).
- 24 VDC budget: CPU 0.6 A + modules 0.8 A + 3 transmitters x 0.022 A + 4 solenoids x 0.17 A + HMI 1.0 A + horn 0.3 A = 3.45 A x 1.25 = 4.3 A -> 5 A supply (10 A for growth).
- Feeder available fault 22 kA at 480 V; VFDs listed 65 kA with their specified Class J fuses, but power distribution terminal blocks rated only 10 kA -> panel SCCR would be 10 kA (fails). Fix: select blocks with a 65 kA listing behind Class J fuses (or apply the SB4.3 feeder-limiting method). New lowest rating 65 kA >= 22 kA -> label "SCCR 65 kA rms sym, 480 V".

### Worked example 2 - 4-20 mA loop and NE 43 handling
Level transmitter LT-101, 0-12 ft, 2-wire loop-powered, datasheet minimum terminal voltage 10.5 V; AI card 250 ohm input; 500 ft of 18 AWG pair (6.4 ohm/1,000 ft per conductor at 68 F); 24 VDC supply allowed to sag to 21.6 V.
- Loop resistance = 250 + 2 x 0.5 x 6.4 = 256.4 ohm. At 22 mA (upscale failure current) drop = 0.022 x 256.4 = 5.64 V -> required supply 10.5 + 5.64 = 16.1 V < 21.6 V -> OK. Maximum loop resistance = (21.6 - 10.5) / 0.022 = 504 ohm (room for an isolator or HART resistor).
- Scaling: 13.6 mA -> (13.6 - 4) / 16 x 12 = 7.2 ft.
- Signal handling: 3.7 mA -> under-range (hold last good value, low-priority "out of range"); 3.5 mA -> NE 43 failure -> PV quality BAD, force the level controller to manual; the LSLL trip acts on bad PV unless the trip philosophy documents a different fail action.
