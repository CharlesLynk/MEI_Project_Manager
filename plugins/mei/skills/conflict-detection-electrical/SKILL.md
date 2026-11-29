---
name: conflict-detection-electrical
description: Electrical discipline skill for Conflict Detection - the standard document pairs to reconcile (one-line, panel and feeder schedules, load list, mechanical equipment schedule, plans, specifications, short-circuit/coordination/arc-flash studies, utility requirements, I&C interfaces), the join key and fields for each, and the basis traps that make electrical values look different when they are not.
---
# Conflict Detection discipline skill: Electrical

Discipline skill for agent `conflict-detection`. It adds to the agent's brain and never replaces it. Requires `mei-engineering-rules` and `mei-task-packet`. Skills named below are loaded by name, together with this one.

## Standard comparisons

Run the ones the packet names. For a milestone cross-check with no list, run all whose documents are provided and report the rest as not compared.

| Pair | Join key | Fields to compare |
|---|---|---|
| One-line and panel, switchboard or MCC schedules | Equipment ID | Voltage, phase, wires, bus rating, main device type and rating, interrupting rating, source feeder |
| One-line and feeder or cable schedule | Feeder ID | Origin, destination, overcurrent device rating, conductor size and sets, grounding conductor, conduit, length |
| One-line or schedules and load list or load calculation | Equipment ID | Connected load, demand basis, voltage and phase, source |
| Load list and mechanical or process equipment schedule | Equipment tag | hp or kW, voltage and phase, MCA and MOCP for packaged equipment, starter or drive type, quantity (duty and standby) |
| One-line and short-circuit, coordination or arc-flash study | Bus and device ID | Topology and sources modeled, transformer kVA and %Z, device type, rating and settings, available fault current at each bus against the equipment rating shown |
| Plans and one-line or schedules | Equipment ID, circuit tag | Equipment present and located, circuit tags, panel names |
| Drawings and specifications | Equipment type | A section exists for each equipment type drawn and each section has equipment drawn; voltage, ratings, enclosure type, options, named products |
| Electrical documents and area classification | Equipment ID in a classified area | Enclosure and marking called for, against the classification shown on the approved document |
| Design and utility requirements | Service | Service voltage and configuration, metering, transformer ownership, fault current data and its date |
| Electrical and I&C | Motor or equipment tag | Starter or drive type, control voltage, hardwired and network signals, control panel feeder and breaker. Signal-level reconciliation is the I&C discipline skill's task |

## Basis traps

Confirm the basis before recording a discrepancy:

- Available fault current, device interrupting rating and assembly short-circuit current rating are three different quantities. Compare like with like; report a rating below the available fault as a finding with impact class safety.
- Connected load, demand load and measured demand.
- kW and kVA; state the power factor used if one was converted.
- Motor nameplate FLA and code-table FLC.
- MCA and MOCP on packaged equipment, against a feeder sized by another method.
- Normal source, standby source and future configuration. A value that differs only because the documents describe different operating modes is `incomparable basis` until the mode is confirmed.
- Line-to-line and line-to-neutral voltage; three-phase and single-phase.
- Fully rated and series-rated equipment.

## Load by task

| Task | Skill | Task template IDs |
|---|---|---|
| Milestone drawing-set cross-check | `design-reports-documentation` | `qa-qc-drawing-check`; `low-voltage-design` `qaqc` |
| Drawings against study model | `as-built-documentation`, `short-circuit-studies` | `reconcile-drawings-vs-study-model` |
| Mechanical schedule against panel schedules | `hvac-electrical` | `coordinate-mechanical-schedule-panel-schedules` |
| Whole design package review | `industrial-electrical-design` or `building-electrical-design` | `review-industrial-elec-design-package`, `review-building-elec-drawing-set` |
| Reporting discrepancies to the client | `as-built-documentation` | `summarize-discrepancies-client` |

Always load the Electrical domain brief (`electrical-domain-brief`). Load a topic skill only to understand a definition or a field; do not recalculate values.

## Rules

- Do not recompute a load, fault current or size to decide which document is right. Recalculation is a Generalist task the engineer can request.
- A protective device setting or study result that differs from the drawing is reported, never adjusted.
- Equipment ownership (owner-furnished, contractor-furnished, vendor package, utility) is a field to compare wherever two documents state it.