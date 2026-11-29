---
name: conflict-detection-instrumentation
description: I&C discipline skill for Conflict Detection - the standard document pairs to reconcile (P&IDs, instrument index, I/O list, loop and panel drawings, control narrative, cause-and-effect matrix, specifications, vendor package schedules, SCADA tag and alarm lists, network documents, Electrical interfaces), the join key and fields for each, and the basis traps for signals and ranges.
---
# Conflict Detection discipline skill: Instrumentation and controls

Discipline skill for agent `conflict-detection`. It adds to the agent's brain and never replaces it. Requires `mei-engineering-rules` and `mei-task-packet`. Skills named below are loaded by name, together with this one.

For a point-by-point reconciliation of an approved I/O list against package schedules, loop or termination drawings, narratives or SCADA exports, follow [point and package interface review](POINT-INTERFACE-REVIEW.md). This discipline skill covers the wider set of I&C comparisons.

## Standard comparisons

| Pair | Join key | Fields to compare |
|---|---|---|
| P&IDs and instrument index | Instrument tag | Tag exists in both; service description; line or equipment number; instrument type |
| Instrument index and instrument datasheets or specification | Instrument tag | Type, process range and units, calibrated range, signal, power, materials, enclosure and area classification |
| P&IDs or instrument index and I/O list | Tag and signal ID | Each signal exists in both; signal type; direction relative to the named endpoint; destination panel or controller |
| I/O list and loop, termination or panel drawings | Signal ID | Panel, rack, slot and channel where assigned; terminal designations; cable ID; signal type |
| I/O list and control narrative | Tag and signal ID | Every signal the narrative uses exists in the list; every control or alarm point in the list is described; operating modes named the same way |
| Control narrative and cause-and-effect matrix | Initiating tag | Each trip, permissive and interlock appears in both; action; reset method |
| I/O list or narrative and alarm list or SCADA tag list | Tag | Alarm exists in both; limit and units; priority; tag name |
| Contract I/O list and vendor package signal schedule | Tag and signal ID | Signals offered against signals required; type; hardwired or network; who terminates |
| Network architecture and device or address register | Device name | Device present in both; network or VLAN; media; redundancy shown |
| Drawings and specifications | Device or system type | A section exists for each system drawn; protocol, signal and power requirements; deliverables and testing named |
| I&C and Electrical | Motor or equipment tag | Signals per starter or drive against the Electrical control schematic; control voltage; control panel power source |

## Basis traps

- Physical I/O, network (communicated) signals and derived or calculated points are different kinds. A signal that is hardwired in one document and networked in another is a discrepancy, not a match.
- Signal direction is meaningful only relative to a named endpoint. State the endpoint each document uses before comparing.
- Process range, calibrated transmitter range and displayed engineering range can legitimately differ. Compare each with its own counterpart.
- Units: confirm both sides use the same unit and reference (gauge or absolute pressure; level in length or percent).
- Spare I/O is not an active point. Do not match a spare to a missing signal.
- A tag changed between revisions is matched only through an approved alias list.
- Normally open or normally closed, and energize-to-trip or de-energize-to-trip, are compared only where both documents state them.

## Load by task

| Task | Skill | Task template IDs |
|---|---|---|
| I/O, narrative, cause-and-effect, alarm definitions and formats | `plc-automation-controls` | `build-cause-effect-matrix`, `review-plc-program-quality-risk` |
| Tag database, alarm list, point-to-point test coverage | `scada-hmi` | `generate-tag-database-template`, `rationalize-alarm-list`, `build-point-point-scada-test` |
| Network documents | `industrial-networks` | `review-network-drawing` |

Always load the I&C domain brief (`instrumentation-domain-brief`).

## Rules

- Where an alarm, permissive, interlock or failure response appears in one source only, record the difference and refer it to the process and I&C owners. Do not infer the intended behavior.
- Do not select logic, setpoints, fail states or addresses to close a gap.
- Flag duplicated IDs, orphaned points and conflicting process assumptions. Do not renumber or merge.
- Nothing in this task touches a live control system.