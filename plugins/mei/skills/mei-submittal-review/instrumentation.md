# Submittal review: Instrumentation and controls

Discipline file of `mei-submittal-review`. It adds to SKILL.md and never replaces it. Topics, task template IDs and briefs named below are in `mei-library`.

Always load the I&C domain brief (`instrumentation-domain-brief`).

## Compare for every I&C item

- Project tag on every submitted device, matching the instrument index and I/O list.
- Selected model and options, range and units, accuracy where specified, materials, process connection.
- Power, signal type and communication protocol against the I/O list and the specification.
- Enclosure type and suitability for the location and its classification.
- Panel terminals, I/O assignment and spare capacity against the I/O list and panel requirements.
- Required submittal contents: datasheets, panel drawings, bills of material, software and licensing lists, calculations, test procedures, O&M data, training outline.

## By submittal

| Submittal | Design-basis documents to check against | Library topic | Task template IDs |
|---|---|---|---|
| Field instruments | Instrument index, datasheets, P&IDs, specification section | I&C domain brief (`instrumentation-domain-brief`); no library topic yet | none |
| Control panels: layout, wiring, bill of material | I/O list, panel requirements in the specification, available fault current at the panel feeder, control power source | `plc-automation-controls`, Steps 6 and 9 | `calculate-panel-sccr-per-ul`, `design-control-panel-24-vdc` |
| PLC hardware and I/O | I/O list counts by type with specified spare; platform named in the owner standard | plc-automation-controls, Steps 2 and 3 | `size-plc-select-modules` |
| PLC program or logic documentation | Approved control narrative and cause-and-effect matrix | plc-automation-controls | `review-plc-program-quality-risk` |
| SCADA, HMI, historian | Specification; owner HMI and alarm standards; tag and alarm lists | `scada-hmi` | `est-tag-count-licensing`, `rationalize-alarm-list` |
| Network equipment and drawings | Network architecture drawing; specification | `industrial-networks` | `review-network-drawing` |
| Vendor package controls | Contract I/O list and package signal schedule; P&IDs | Procedure point and package interface review (`mei-conflict-detection`, POINT-INTERFACE-REVIEW.md) | none |
| Factory acceptance test procedure or report | Specified tests; I/O list; control narrative | plc-automation-controls, Step 11; scada-hmi | `prepare-fat-procedure-plc-panel`, `build-point-point-scada-test` |
| Building automation controls | Specification; points list | `building-automation` | `review-contractor-controls-submittal` |

Load only the row for the submitted item.

## Rules

- Map every vendor selection to a project tag. An untagged device, or a tag with no device, is a comment.
- Compare packaged signals with the contract I/O list signal by signal. List signals offered but not required, required but not offered, and offered in a different form (hardwired or networked).
- List alarms, interlocks and acceptance deliverables the submittal does not confirm.
- A control panel's marked short-circuit current rating below the available fault current at its feeder is a finding with impact class safety.
- Safety-related devices and circuits are checked against the approved safety design named in the packet, not against general practice.
- Missing vendor data is a request for evidence. It is never permission to change the control design, an address, a setpoint or a fail state.
- Submitted logic is reviewed against the approved narrative. Differences are comments; do not rewrite the logic.

## Interfaces to report

- Electrical: panel feeder size and protection, control power, motor and drive control wiring that differs from the Electrical schematics.
- Process and mechanical: package scope or operating behavior that differs from the P&IDs or narrative.
- Programming and integration: tags, addresses or protocols that affect the SCADA configuration.
