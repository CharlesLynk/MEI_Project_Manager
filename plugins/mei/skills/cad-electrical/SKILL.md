---
name: cad-electrical
description: Electrical discipline skill for the CAD brain - MEI electrical drawing types, what to trace between one-lines, plans, schedules and details, electrical drawing checks, and which topic skills and task templates to load for one-lines, panel and feeder schedules, luminaire schedules, motor lists, area classification drawings and record drawings.
---
# CAD discipline skill: Electrical

Discipline skill for agent `cad`. It adds to the agent's brain and never replaces it. Requires `mei-engineering-rules` and `mei-task-packet`. Skills named below are loaded by name, together with this one.

## Drawing types

Site plans, floor plans, elevations, section cuts, one-line diagrams, interconnection diagrams, electrical schematics, circuit schedules, panelboard schedules, luminaire schedules, electrical details.

Sheet series: use the project's drawing index. If the project has none and the packet asks for a proposal, the reference series is in `design-reports-documentation`, Step 4 (general, site, lighting, power, enlarged plans, one-line and riser, schedules, details, fire alarm and systems).

## Trace

Follow each item through every sheet in scope and list the sheet pairs where it appears.

| Item | From | Through | Compare |
|---|---|---|---|
| Equipment ID | One-line | Plans, elevations, schedules, details | ID text, voltage and phase label, location |
| Feeder | One-line origin and destination | Feeder or cable schedule, plans, duct bank sections | Origin, destination, feeder ID, conductor and conduit callout |
| Branch circuit | Panel schedule | Plan circuit tags, homeruns | Panel ID, circuit number, description |
| Luminaire | Luminaire schedule | Lighting plans, details | Type mark, mounting, control zone |
| Motor or driven equipment | Motor list or load schedule | One-line, MCC elevation, plans, schematics | Tag, hp or kW, starter type, control scheme reference |
| Grounding | Grounding plan and details | One-line, equipment details | Electrode, conductor and connection callouts |
| Classified area | Area classification drawing | Plans in or near the area | Boundary shown, wiring-method notes present |

## Electrical drawing checks

Run after the drafting checks in the agent brain.

1. The one-line shows what the reference list in `design-reports-documentation`, Step 4 calls for: utility, transformers with kVA, %Z and voltage, overcurrent devices, conductor sizes, available fault current, grounding, metering, generator and transfer switch. Report what is absent.
2. Each panel schedule header agrees with the one-line: voltage, phase, wires, bus rating, main type and rating, interrupting rating.
3. Every circuit tag on a plan exists in its panel schedule, and every used circuit in a schedule appears on a plan or is listed as not shown.
4. Every luminaire type on a plan exists in the luminaire schedule.
5. Every piece of equipment on the one-line appears on a plan or elevation.
6. Mechanical and process equipment in the load schedule matches the equipment list provided in the packet by tag.
7. Working space is drawn or dimensioned where the standard requires it. Report a suspected encroachment only with dimensions read from the sheet.
8. Schematics and interconnection diagrams use the same terminal, wire and device designations as the schedules and the I&C drawings in scope.

Report a mismatch as a finding. Do not choose which sheet is right.

## Load by task

| Task | Skill | Task template IDs |
|---|---|---|
| Drawing QC, drawing index, panel schedule content | `design-reports-documentation` | `qa-qc-drawing-check`, `drawing-index-sheet-list`, `panel-schedule-gen` |
| LV one-line, panel and feeder schedule content | `low-voltage-design` | `oneline`, `build-panel-schedule`, `spreadsheet-ready-feeder-schedule`, `qaqc` |
| MV one-line, equipment list | `medium-high-voltage-design` | `review-mv-one-line`, `equipment-list-spreadsheet` |
| Cable and conduit schedule | `cable-sizing` | `review-cable-schedule`, `cable-schedule-spreadsheet-formulas` |
| Luminaire schedule | `lighting-design` | `fixture-schedule` |
| Motor list, load schedule | `motors-drives` | `generate-motor-list-load-schedule` |
| HVAC equipment electrical schedule | `hvac-electrical` | `generate-hvac-equipment-elec-schedule`, `coordinate-mechanical-schedule-panel-schedules` |
| Area classification drawing | `hazardous-areas` | `review-area-classification-drawing`, `area-classification-drawing-brief` |
| Redlines, record drawings, field-verified schedules | `as-built-documentation` | `convert-redlines-record-drawings`, `update-single-line-diagram`, `panel-schedule-from-field-data`, `record-drawing-qa-checklist`, `underground-utility-record` |

Load only the row the packet's task needs. Always load the Electrical domain brief (`electrical-domain-brief`).

## Rules

- Schedule content you prepare is a transcription of sized results from the packet's inputs. Do not size, select or rate anything; that is a Generalist task.
- Never read a rating or conductor size from a symbol.
- Fault current, interrupting rating and settings values on a drawing come only from a study or calculation named in the packet.
- Area classification boundaries come only from the approved classification document. Do not infer them from room or equipment names.

## Interfaces to report

- I&C: control schematic terminal numbers, MCC and VFD control wiring, power feeds to control panels and instruments.
- Civil: duct bank routes and sections, manholes and handholes, equipment pads, pole foundations, penetrations.
- Mechanical and process: equipment tags, locations and loads from their schedules.