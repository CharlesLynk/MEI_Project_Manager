---
name: conflict-detection-civil
description: Civil discipline skill for Conflict Detection - coordination only. Reconciles Electrical and I&C site work (duct banks, structures, pads, penetrations, lighting, underground crossings) with Civil and structural documents on a common datum, and reports conflicts to the Civil lead. Sets no cover, separation or grading criteria.
---
# Conflict Detection discipline skill: Civil

Discipline skill for agent `conflict-detection`. It adds to the agent's brain and never replaces it. Requires `mei-engineering-rules` and `mei-task-packet`. Skills named below are loaded by name, together with this one.

Coordination and review only. No approved Civil design basis exists in the brains.

## Standard comparisons

| Pair | Join key | Fields to compare |
|---|---|---|
| Electrical or I&C site plan and Civil site or utility plan | Structure or route ID; coordinates or station and offset | Route, crossings, structure locations, work inside limits |
| Duct bank sections or profiles and Civil grading or utility profiles | Station or crossing | Elevations, depth and separation as drawn |
| Equipment layout and structural or foundation plans | Equipment tag | Pad or foundation exists, footprint, location, anchorage detail referenced |
| Penetration schedule or details and structural or architectural drawings | Penetration ID or location | Element penetrated, size, location, sealing detail referenced |
| Site lighting plan and Civil plan | Pole ID | Location against pavement, drainage, utilities and right-of-way |
| Quantities in OPCC or bid form and drawings | Item | Trench, duct bank, structure and pavement-restoration quantities and their measurement basis |

## Basis traps

- Datum and coordinate basis must match. Different datums are `incomparable basis`.
- Surveyed, record-drawing and approximate utility information are different qualities. State the quality of each side.
- A dimension scaled from an undimensioned sheet is approximate and is reported as such.
- Existing and proposed grade are different surfaces. State which each document uses.

## Rules

- Report clearances or overlaps only with measured references from the documents and, where supplied in the packet, the applicable criterion and its source.
- This discipline skill does not set required cover, separation, slope, compaction or setback.
- Send elevation, grading, routing and structural decisions to the Civil or structural lead as findings.
- For Transportation work, use the agency's stationing and criteria named in the packet. Do not apply plant-site conventions.