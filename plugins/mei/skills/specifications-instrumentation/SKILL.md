---
name: specifications-instrumentation
description: I&C discipline skill for the Specifications brain - the I&C section subjects (instruments, control panels, PLC hardware and software, SCADA and HMI, networks and telemetry, vendor package controls, testing and training), the values each must take from P&IDs, the instrument index, the I/O list and the control narrative, which skill and task template to load, and the firm's instrumentation go-by sources.
---
# Specifications discipline skill: Instrumentation and controls

Discipline skill for agent `specifications`. It adds to the agent's brain and never replaces it. Requires `mei-engineering-rules` and `mei-task-packet`. Skills named below are loaded by name, together with this one.

Always load the I&C domain brief (`instrumentation-domain-brief`).

## Values to take from the design basis

Set each from the named document, with revision, or write `[OPEN]`.

| Value in the section | From |
|---|---|
| Instrument types, service, process range and units, materials, process connection | Instrument index, datasheets, P&IDs |
| Signal type, power, communication protocol | I/O list, control narrative, owner standard |
| Enclosure type and area classification suitability | Area classification document, site criteria |
| PLC and HMI platform, software, licensing | Owner standard or the engineer's recorded decision |
| I/O counts, spare capacity, panel list | I/O list |
| Network media, topology, redundancy | Network architecture drawing |
| Vendor package boundary and signal exchange | Package signal schedule, P&IDs |
| Alarm and HMI practice | Owner standard, alarm philosophy if one is approved |
| Factory and site testing, training, documentation | Governing requirement or recorded decision |

## Load by section

| Section subject | Skill | Task template IDs |
|---|---|---|
| PLC hardware, control panels, panel SCCR and wiring practice | `plc-automation-controls` | `write-plc-hardware-spec` |
| Safety functions | plc-automation-controls, Step 5 | `specify-safety-functions-iso-13849` |
| SCADA system, HMI, historian, alarm management | `scada-hmi` | `specify-scada-system-tender`, `write-hmi-style-guide`, `write-alarm-philosophy` |
| Telemetry, radio or cellular | scada-hmi | `design-utility-telemetry-radio-cellular` |
| Control network, switches, fiber, segmentation | `industrial-networks` | `select-industrial-ethernet-switches`, `write-network-configuration-baseline` |
| Factory acceptance and site testing requirements | plc-automation-controls, Step 11 | `prepare-fat-procedure-plc-panel` |
| Building automation, structured cabling, video and access control | Specialty systems brief (`specialty-systems-domain-brief`) and its skills | `write-bas-spec-section-23`, `write-structured-cabling-spec-27`, `write-video-surveillance-spec-28`, `write-access-control-spec-28` |

Field instrument sections (flow, level, pressure, analytical) have no topic skill yet. Draft them from the go-by and the project's instrument index and datasheets, and mark every performance value that the datasheet does not supply as `[OPEN]`.

## Firm go-by sources

In the shared resource index (`mei-shared-resources`, shared-resource-index.csv): Mbroh Source Collection, Instrumentation (the largest instrumentation collection, class pending review); Legacy Specifications, Instrumentation Specs; Additional Instrumentation; GAI Instrumentation (consultant reference); client collections. Legacy instrumentation sections are numbered 13xxx and 17xxx; search by those numbers and by instrument type.

## Rules

- Specify deliverables, verification records and owner review points only where a governing source or recorded decision supports them.
- Distinguish factory acceptance from site acceptance, and point-to-point verification from functional testing. State who performs and who witnesses each.
- State for every vendor package: which signals are hardwired and which networked, who supplies the panel, who programs, and who integrates into SCADA.
- Leave protocol choices, fail states, setpoints, alarm limits and process performance requirements for the responsible engineer unless the basis records them.
- Do not write a cybersecurity requirement that names a control the owner has not adopted. List it as open with the owner standard that should decide it.

## Interfaces to report

- Electrical: panel power sources, UPS, grounding and surge protection for instruments and panels, motor and drive control interfaces, conduit and cable scope split.
- Process and mechanical: package scope, instrument taps and connections, operating descriptions.
- Programming and integration: software scope the section assumes.