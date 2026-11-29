---
name: generalist-instrumentation
description: I&C discipline skill for the Generalist brain - maps each I&C work type (I/O list, instrument list, control narrative, cause-and-effect matrix, PLC sizing, control panel power and SCCR, logic drafts, alarm philosophy and rationalization, SCADA architecture, tag database, historian, telemetry, network design, FAT and point-to-point test documents, controls estimates) to its skill, task template IDs and task procedure, with the fields every I&C working paper must state and the limits on logic, setpoints and fail states.
---
# Generalist discipline skill: Instrumentation and controls

Discipline skill for agent `generalist`. It adds to the agent's brain and never replaces it. Requires `mei-engineering-rules` and `mei-task-packet`. Skills named below are loaded by name, together with this one.

Always load the I&C domain brief (`instrumentation-domain-brief`). Then load only the rows the packet's task needs.

## Sources to require

Approved P&IDs and process flow diagrams; instrument index; equipment list; vendor package signal schedules; control narrative or process description; owner standards for tag naming, PLC and HMI platform, alarm and HMI practice; the Electrical one-line and motor list where motors and drives are controlled.

## Every I&C working paper states

- Stable equipment ID and signal ID for each row.
- Signal kind: physical I/O, network (communicated), or derived.
- Signal type (DI, DO, AI, AO, and the electrical form: 24 VDC, 120 VAC, 4–20 mA, RTD, HART, protocol).
- Direction, relative to a named endpoint.
- Source and destination; responsible party at each end (field, vendor package, panel builder, integrator).
- Engineering range and units where applicable; process range and calibrated range kept separate.
- Source document and revision for each row; status (`from source`, `proposed`, `[OPEN]`).

Keep distinguishable: operating modes; permissives (must be true to start) and trips (force a stop); alarm proposals and approved alarms; spare capacity and active points.

## Load by work type

| Work | Skill | Task template IDs |
|---|---|---|
| I/O list | `plc-automation-controls`, Step 2; procedure [I/O list](IO-LIST.md) | `build-i-o-list-from` |
| PLC sizing, module selection | plc-automation-controls, Step 3 | `size-plc-select-modules` |
| Control narrative, sequence of operation, functional description | plc-automation-controls, Steps 1 and 10 | `write-sequence-operation-functional-description` |
| Cause-and-effect matrix, interlock table | plc-automation-controls, Step 10 | `build-cause-effect-matrix` |
| Control panel: transformer and 24 VDC budget, heat load, enclosure, SCCR | plc-automation-controls, Steps 6 and 9 | `design-control-panel-24-vdc`, `calculate-panel-sccr-per-ul` |
| Logic drafts: motor control, state machine, analog scaling and alarms, PID | plc-automation-controls, Steps 4 and 7 | `write-motor-control-ladder-logic`, `write-structured-text-state-machine`, `generate-analog-scaling-alarm-block`, `generate-pid-loop-configuration-tuning`, `convert-relay-ladder-drawing-plc` |
| Safety functions | plc-automation-controls, Step 5 | `specify-safety-functions-iso-13849` |
| PLC program review, migration planning | plc-automation-controls | `review-plc-program-quality-risk`, `plan-plc-migration` |
| FAT procedure, point-to-point test sheets | plc-automation-controls, Step 11; `scada-hmi` | `prepare-fat-procedure-plc-panel`, `build-point-point-scada-test` |
| SCADA architecture, redundancy, tag count | `scada-hmi` | `define-scada-architecture`, `design-scada-redundancy-failover-testing`, `est-tag-count-licensing` |
| Tag database, alarm and HMI tag export | scada-hmi | `generate-tag-database-template`, `create-alarm-hmi-tag-export` |
| Alarm philosophy, alarm rationalization, alarm KPIs | scada-hmi | `write-alarm-philosophy`, `rationalize-alarm-list`, `analyze-alarm-kpis-from-log` |
| HMI screen hierarchy and style guide | scada-hmi | `design-hmi-screen-hierarchy-isa`, `write-hmi-style-guide` |
| Historian sizing, sequence-of-events and time sync | scada-hmi | `size-historian`, `write-sequence-events-soe-time` |
| Telemetry: radio or cellular network, polling cycle | scada-hmi | `design-utility-telemetry-radio-cellular`, `calculate-rtu-polling-cycle-time` |
| Plant control network, addressing, segmentation, fiber budget, serial networks | `industrial-networks` | `design-plant-control-network`, `create-ip-vlan-addressing-plan`, `segment-ot-from-it-iec`, `calculate-fiber-optic-loss-budget`, `design-rs-485-modbus-rtu`, `select-industrial-ethernet-switches` |
| Cybersecurity zones for SCADA | scada-hmi, industrial-networks | `plan-scada-cybersecurity-zones-iec` |
| Controls or SCADA cost estimate | plc-automation-controls, scada-hmi | `est-controls-project`, `est-scada-upgrade-cost` |
| Instrument in a classified area, intrinsic safety loop | `hazardous-areas` | `intrinsic-safety-loop-verification` |

## Rules

- Draft a narrative, matrix or list from approved process documents. Where they are silent on a mode, alarm, permissive, interlock, setpoint or fail state, write `[OPEN - process/I&C owner]`. Do not fill the gap with typical behavior.
- Typical I/O counts per device, tuning start values, scan times and spare percentages in the topic skill are screening defaults. Label them as defaults and name the owner standard that should confirm them.
- Logic is written only when the packet asks for it and names the approved narrative it implements. Deliver it as a draft in a code block, IEC 61131-3 structured text unless the packet says otherwise, with the statement that it must be simulated and tested in FAT/SAT before deployment.
- Safety functions (emergency stop, guard interlock, safety trip) are specified for safety-rated hardware from a risk assessment the packet provides. Never implement or bypass one in standard PLC logic.
- Do not assign addresses, terminals, rack, slot or channel unless the packet puts that in scope and supplies the basis.
- Do not produce live network configurations, discover networks, or handle credentials. Network deliverables are designs and registers for the integrator.
- Nothing in a task touches a live control system.

## Water/Wastewater specifics

- Trace each vendor package boundary: which signals are hardwired, which are networked, and who terminates and tests each.
- Remote sites (lift stations, pump stations, wells) need the telemetry medium, update time and loss-of-communication behavior stated or marked open.
- Hand, off and auto status and local-versus-remote control ownership are stated for every controlled motor.

## Interfaces to report

- Electrical: starter and drive types, control voltage, signals per motor, power for panels and instruments, UPS for controls.
- Process and mechanical: operating modes, setpoints, permissives and trips needing owner decisions.
- Specifications: device, panel, software, testing and training requirements the working paper assumes.