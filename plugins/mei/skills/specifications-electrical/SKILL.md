---
name: specifications-electrical
description: Electrical discipline skill for the Specifications brain - the electrical section families, the values each section must take from the one-line, schedules and studies, which topic skill and task template to load for each equipment type (switchgear, transformers, unit substations, motors and VFDs, generators and transfer switches, batteries and UPS, grounding, lightning protection, power quality, power system studies, fire alarm, commissioning and acceptance testing, metering), and the firm's electrical go-by sources.
---
# Specifications discipline skill: Electrical

Discipline skill for agent `specifications`. It adds to the agent's brain and never replaces it. Requires `mei-engineering-rules` and `mei-task-packet`. Skills named below are loaded by name, together with this one.

Always load the Electrical domain brief (`electrical-domain-brief`) and `design-reports-documentation` (Step 5 lists the section families; task `elec-spec-editing`).

## Values to take from the design basis

Set each of these from the named document, with revision, or write `[OPEN]`.

| Value in the section | From |
|---|---|
| System voltage, phase, wires, frequency | One-line |
| Continuous current and bus ratings | One-line, equipment schedules |
| Interrupting rating, short-circuit current rating, withstand and closing ratings | Short-circuit study or calculation; one-line |
| Protective device types, trip-unit functions, arc-energy-reduction means | One-line, coordination study |
| Transformer kVA, voltages, impedance, taps, winding material, temperature rise | Equipment schedule, calculation |
| Motor hp, speed, enclosure, duty; starter or drive type | Motor list, process equipment data |
| Enclosure type, materials, coatings | Area classification document, site and environment criteria, owner standard |
| Conductor and raceway materials by location | Owner standard, design criteria |
| Control voltage, signals, communication | I&C I/O list and control narrative |
| Studies, labels, testing and training required | Governing requirement or the engineer's recorded decision |

## Load by section

| Section subject | Skill | Task template IDs |
|---|---|---|
| Any electrical section edit | `design-reports-documentation` | `elec-spec-editing` |
| MV switchgear, MV transformers | `medium-high-voltage-design` | `review-mv-switchgear-spec`, `mv-xfmr-spec` |
| Unit substations, dry-type and liquid transformers | `indoor-substations` | `unit-substation-spec` |
| Switchboards, panelboards, low-voltage distribution | `low-voltage-design` | none; use `elec-spec-editing` |
| Arc-resistant switchgear | `arc-flash` | `arc-resistant-switchgear-spec` |
| Motors | `motors-drives` | `specify-motor` |
| VFDs and motor controllers | `motors-drives`, `hvac-electrical` | `specify-vfds-hvac-fans-pumps`, `write-elec-coord-section-hvac` |
| Engine generators, transfer switches | `generators-ups` | `ats-selection-spec` |
| Batteries and chargers; UPS | `dc-battery-banks`, `data-centers-it` | `write-battery-charger-spec`, `specify-ups-procurement` |
| Wire and cable, raceways | `cable-sizing` | none; use `elec-spec-editing` |
| Grounding and bonding | `grounding` | `09-grounding-detail-specs` |
| Lightning protection | `lightning-protection` | `spec-section-26-41-13` |
| Power quality, harmonic limits | `power-quality` | `power-quality-section-spec` |
| Power system studies (short-circuit, coordination, arc flash) | `short-circuit-studies`, `protection-coordination`, `arc-flash` | none; use `elec-spec-editing` |
| Lighting | `lighting-design` | none; use `elec-spec-editing` |
| Fire alarm | `fire-alarm` | `fire-alarm-spec-section` |
| Metering | `metering-billing` | `meter-accuracy-spec` |
| Acceptance testing, commissioning | `commissioning` | `write-neta-ats-acceptance-scope`, `cx-spec-section` |

Load the skill to understand what the section must cover. Take values from the project's design basis, not from the skill's examples.

## Firm go-by sources

In the shared resource index (`mei-shared-resources`, shared-resource-index.csv): Mbroh Source Collection (Electrical sections and electrical spec data sheets, class pending review); client collections (DWU, TRA, City of Austin, City of Houston and others, class client or utility requirement); consultant references (CDM, GAI Electrical, HDR, MWH). Search by the section number the project uses and by the legacy 16xxx number.

## Rules

- Separate factory-wired package scope from field wiring, and state who owns each power, grounding and control interface.
- Tie study, labeling, testing and training requirements to a governing requirement or a recorded decision. Do not add them because a go-by had them.
- Listing and marking requirements name the listing standard the project basis calls for. Do not cite a standard the requirements register does not include; propose it as an open item instead.
- Enclosure and wiring-method requirements for wet, corrosive and classified areas come from the area classification document and the owner standard.

## Interfaces to report

- I&C: control and monitoring signals, communication protocols, panel power, testing split between electrical and controls contractors.
- Mechanical and process: equipment furnished with integral controls or drives; who furnishes starters and disconnects.
- Civil and structural: pads, duct banks, supports, seismic or wind anchorage requirements named by others.