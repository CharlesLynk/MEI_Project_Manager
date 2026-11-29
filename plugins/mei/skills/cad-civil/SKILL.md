---
name: cad-civil
description: Civil discipline skill for the CAD brain - coordination only. Checks Electrical and I&C drawing content against approved Civil backgrounds, survey, alignment and utility information, and reports crossings, cover, access and location conflicts for the Civil lead. Sets no Civil design criteria.
---
# CAD discipline skill: Civil

Discipline skill for agent `cad`. It adds to the agent's brain and never replaces it. Requires `mei-engineering-rules` and `mei-task-packet`. Skills named below are loaded by name, together with this one.

Coordination and review only. No approved Civil design basis exists in the brains. Every Civil design question is returned as a finding for the Civil lead.

## Sources to require

- Approved survey and its datum (horizontal and vertical).
- Civil base or background at a stated revision.
- Alignment and profile, with stationing datum, for Transportation work.
- Existing and proposed utility information, with its quality stated: surveyed, record drawing, or approximate.

## Trace

| Item | Compare between |
|---|---|
| Duct bank, conduit or cable route | Electrical or I&C site plan and the Civil background: route, crossings, structures passed |
| Manhole, handhole, pull box | Electrical plan and Civil plan: location by coordinates or station and offset |
| Equipment pad, pole foundation, panel support | Electrical or I&C plan and Civil or structural plan: location and footprint |
| Penetration and sleeve | Electrical or I&C detail and structural or architectural drawing: location and element penetrated |
| Site lighting pole | Lighting plan and Civil plan: location, clear of pavement, utilities and drainage shown |
| Work limits and right-of-way | Electrical plan and Civil plan: all work shown inside limits |

## Checks

1. Both drawings use the same datum, coordinate basis and background revision. If not, the comparison is `incomparable basis`.
2. Each location is stated by coordinates, station and offset, or dimension from a surveyed feature. A location read by scaling an undimensioned sheet is reported as approximate.
3. Each crossing of an existing or proposed utility is listed with both items, the location, and the quality of the utility information.
4. Cover, separation and clearance are reported as measured values with their references only. No required value is stated unless the packet supplies the criterion and its source.
5. Maintenance access to structures and equipment is flagged where the drawings show an obstruction.

## Rules

- Do not redraw a utility, change a grade or elevation, or move a structure.
- Do not state a required cover, separation, slope or setback from general knowledge.
- Do not carry Water/Wastewater site conventions into Transportation work.
- Return each item with location, affected sheets, datum, and the Civil owner for disposition.