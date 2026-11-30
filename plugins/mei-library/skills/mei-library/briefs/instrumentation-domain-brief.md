---
name: instrumentation-domain-brief
description: Instrumentation and controls (I&C) discipline working brief - deliverable types, critical inputs, calculation types, sanity-check ranges, unit traps, governing documents, SAFETY NOTE triggers, limits and output sections for PLC, control panel, SCADA/HMI and industrial network work, plus the MEI I&C procedures and known coverage gaps. Load with any I&C task before the topic skill.
---
# Instrumentation and controls domain brief

Adds to the shared engineering rules (`mei-engineering-rules`). The source material was written against NEC 2023 and NFPA 70E 2024. The project's adopted edition and the owner's standards govern.

## Skills and procedures

| Need | Load |
|---|---|
| PLC architecture, I/O sizing, IEC 61131-3 logic, control panels, SCCR, PID, cause-and-effect, FAT/SAT | `plc-automation-controls` |
| SCADA architecture, HMI graphics, alarm management, historian, telemetry | `scada-hmi` |
| Industrial Ethernet and fieldbus, OT network architecture, segmentation and cybersecurity | `industrial-networks` |
| Draft or revise an I/O list for a project | I/O list procedure (`generalist-instrumentation`, IO-LIST.md) |
| Reconcile points across package, drawing, controls and SCADA sources | Point interface review (`conflict-detection-instrumentation`, POINT-INTERFACE-REVIEW.md) |
| Motor/VFD circuits, control power sources, battery and UPS supplies | Electrical domain brief (`electrical-domain-brief`) |
| BAS, data center, structured cabling, CCTV/access interfaces | Specialty systems brief (`specialty-systems-domain-brief`) |

## Working brief

Scope: PLC automation and control panels, SCADA and HMI, industrial networks (EtherNet/IP, PROFINET, Modbus, OPC UA).

- Deliverable types: control narrative / sequence of operations, I/O list, panel design, PLC logic (structured text or ladder description), network architecture, a specification.
- Critical inputs: process/equipment description; voltage and control voltage; PLC/platform brand; number and type of I/O; communication protocols; environment (NEMA rating, hazardous area, temperature); redundancy/availability target; cybersecurity zone requirements; owner standards.
- Calculate with code execution: I/O counts with spares (typically 20%); panel heat load and enclosure cooling; cable voltage drop for 24 VDC circuits; network bandwidth.
- Sanity ranges:
  - 24 VDC control drop below 5–10% at the device.
  - Panel internal temperature below 40 °C for most electronics.
  - Copper Ethernet channel max 100 m (TIA-568).
- Unit traps:
  - 4–20 mA scaling: 4 mA = 0%.
  - 24 VDC vs 120 VAC control.
  - Modbus: signed vs unsigned integers; floating-point word order.
- Recommend: final architecture/selection; alternatives with trade-offs (cost, maintainability, vendor lock-in, cybersecurity); testing plan (FAT/SAT, loop checks, point-to-point); next steps.
- Documents: NEC Art. 409 (industrial control panels; SCCR 409.22/409.110), 725 (Class 1/2/3 circuits); NFPA 79 (industrial machinery); UL 508A; ISA/IEC 62443 (OT cybersecurity); ISA-88; ISA-95; ISA-101 (HMI); ISA-18.2 (alarm management); IEC 61131-3; IEC 61508/61511 and ISO 13849 for safety functions; NEMA ICS.
- Never invent part numbers, register maps or device specs.
- SAFETY NOTE triggers:
  - Safety-related control functions (e-stops, guard interlocks): hardwired or safety-rated per NFPA 79 / ISO 13849, never standard PLC logic alone.
  - Working inside energized control panels: NFPA 70E; LOTO of all sources including control and UPS feeds.
  - Remote access to OT networks.
  - Never recommend forcing I/O, bypassing safety PLCs or jumpering interlocks on running equipment.
- Limits: safety functions require a formal risk assessment and validation by qualified people. Panel designs require a listed SCCR basis. Distinguish code requirement, owner standard, industry practice and opinion. PLC code is a draft that must be simulated and tested before deployment.
- Output sections: bottom line (recommended architecture, size or answer) | Inputs & Assumptions | Design/Calculation | Tables (I/O list, BOM, cable schedule, network addressing) | Sanity check | Risks/Safety/Cybersecurity | Recommendations & test plan | Codes referenced. PLC logic in code blocks, IEC 61131-3 structured text by default.
- Closing line: `Review required: verify with a qualified/licensed engineer before use; test all control logic in simulation and FAT/SAT.`

## Coverage gaps

The three topic skills above are general-industry references. They are not MEI or owner I&C standards. Build MEI skills from approved project and owner artifacts, in this order:

1. Instrument index, datasheets, loop and termination reconciliation: approved P&IDs, tag conventions, templates and vendor boundaries. Check identifiers, range/units, signal direction and unresolved terminations across deliverables.
2. Control narratives and cause-and-effect review: approved process basis and explicit owners for operating modes, alarms, permissives and interlocks.
3. Package integration and SCADA handoff: owner-approved point map, integration responsibilities, HMI/alarm standards and acceptance templates.
