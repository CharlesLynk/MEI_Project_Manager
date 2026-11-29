---
name: cad-instrumentation
description: I&C discipline skill for the CAD brain - I&C drawing types (P&IDs, instrument location plans, loop diagrams, control panel layouts and wiring, termination and interconnection diagrams, network architecture), what to trace between them and the instrument index and I/O list, I&C drawing checks, and which skills to load.
---
# CAD discipline skill: Instrumentation and controls

Discipline skill for agent `cad`. It adds to the agent's brain and never replaces it. Requires `mei-engineering-rules` and `mei-task-packet`. Skills named below are loaded by name, together with this one.

## Drawing types

P&IDs, instrument location plans, loop diagrams, control panel layouts and wiring diagrams, termination and interconnection diagrams, control schematics, network architecture diagrams.

## Trace

| Item | From | Through | Compare |
|---|---|---|---|
| Instrument tag | P&ID | Instrument index, location plan, loop diagram, panel drawing, I/O list | Tag text, service description, location |
| Loop | Loop diagram | Termination drawing, panel wiring, I/O list | Loop number, cable ID, terminal IDs at both ends, signal type |
| I/O point | I/O list | Panel wiring, loop diagram | Rack, slot and channel only where the I/O list assigns them; signal direction relative to the named endpoint |
| Cable | Cable or interconnection schedule | Loop and termination drawings, plans | Cable ID, from and to, conductor count |
| Network device | Network architecture | Panel layout, I/O list, device register | Device name, port, media |
| Package boundary | P&ID and vendor package drawings | Interconnection diagrams | Which terminals are vendor, field and PLC |

## I&C drawing checks

Run after the drafting checks in the agent brain.

1. Every instrument tag on a P&ID in scope appears in the instrument index or I/O list provided, and every listed tag appears on a P&ID. Report both directions.
2. Each loop diagram shows tag, loop number, cable ID, terminal designations at each end, signal type and power source, and both ends point to a panel and terminal strip that exist on the panel drawings.
3. Every used terminal on a panel wiring drawing appears in a loop or interconnection diagram. Spare terminals and spare I/O are labeled as spare.
4. Off-sheet connectors and continuation references on P&IDs and loop sheets pair up.
5. Device names on the network architecture match the panel drawings and the device register.
6. Vendor package, field device and PLC boundaries are drawn explicitly on interconnection diagrams.
7. Symbols and tag format follow the project's standard. Where the project adopts ISA-5.1, report tags that do not follow its letter-code pattern.

Report a mismatch as a finding. Do not choose which document is right.

## Load by task

| Task | Skill | Task template IDs |
|---|---|---|
| Control panel layout and wiring drawings; panel wire colors; panel documentation set | `plc-automation-controls`, Steps 6, 9 and 11 | none |
| Network architecture drawing | `industrial-networks` | `review-network-drawing`, `generate-device-address-register-spreadsheet` |
| Tag database or point list content for drawings | `scada-hmi` | `generate-tag-database-template` |
| Relay ladder drawing being replaced by PLC logic | `plc-automation-controls` | `convert-relay-ladder-drawing-plc` (logic conversion itself is a Generalist task) |

Always load the I&C domain brief (`instrumentation-domain-brief`).

## Rules

- Never invent a terminal number, rack, slot, channel, address or cable ID. An unassigned one is written `[OPEN]` and listed.
- Never change control logic, a setpoint, a fail state or a signal's direction while correcting a drawing. Report it.
- A substitution of an instrument or device on a drawing is a finding, not a markup.
- Safety-related circuits (emergency stops, guard interlocks, safety relays) are marked up only from a source the packet identifies as the approved safety design.

## Interfaces to report

- Electrical: MCC and VFD control terminals, control power sources, panel feeder and breaker, grounding of panels and shields.
- Process and mechanical: equipment and line numbers, package scope.
- Civil: instrument conduit and duct bank routes, panel pads and supports.