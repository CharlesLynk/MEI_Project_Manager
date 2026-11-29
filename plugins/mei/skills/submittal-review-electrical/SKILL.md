---
name: submittal-review-electrical
description: Electrical discipline skill for Submittal Review - for each electrical equipment type (switchgear, switchboards, panelboards, MCCs, VFDs, transformers, generators and transfer switches, cable, luminaires, grounding, lightning protection, protective relay settings, fire alarm, test reports, O&M manuals) the design-basis values to check the submittal against, the fields to compare, and the topic skill and task template to load.
---
# Submittal Review discipline skill: Electrical

Discipline skill for agent `submittal-review`. It adds to the agent's brain and never replaces it. Requires `mei-engineering-rules` and `mei-task-packet`. Skills named below are loaded by name, together with this one.

Always load the Electrical domain brief (`electrical-domain-brief`) and `design-reports-documentation`: Step 6 holds the equipment checklist and the reference disposition wording; task `submittal-review-comments`.

## Compare for every electrical item

- Voltage, phase, wires, frequency.
- Continuous current, bus and device ratings.
- Interrupting rating, short-circuit current rating, withstand and closing ratings, against the available fault current the packet supplies.
- Enclosure type and environmental suitability against the location: indoor, outdoor, wet, corrosive, classified.
- Protection functions and options specified: trip-unit functions, ground-fault protection, arc-energy-reduction means, metering, surge protection.
- Listing and labeling of the selected assembly in its configuration.
- Footprint, weight, working space, conduit entry, cable termination provisions and lug ranges against the drawings.
- Control and monitoring interface against the I&C I/O list: signals, contacts, communication.
- Required submittal contents: drawings, bills of material, test reports, settings, O&M data, spare parts.

## By equipment

| Submittal | Design-basis values to check against | Skill | Task template IDs |
|---|---|---|---|
| Switchgear, switchboards, panelboards | One-line ratings; available fault current at each bus from the study; arc-energy-reduction method; fully rated or series rated | `low-voltage-design`; `medium-high-voltage-design` for MV | `review-switchboard-submittal` |
| Motor control centers, starters | Motor list (hp, starter type); bus and short-circuit ratings; control scheme and I/O list | `motors-drives` | none; use `submittal-review-comments` |
| Variable frequency drives | Motor data; input protection and short-circuit rating conditions; motor lead length and filters; harmonic requirements; bypass; control interface | `motors-drives`, `industrial-electrical-design` | `vfd-submittal-review` |
| Transformers | kVA, voltages, impedance used in the fault study, taps, temperature rise, efficiency, K-factor, sound level, enclosure | `indoor-substations` | `xfmr-submittal-review` |
| Generators and transfer switches | Load and step-load basis; rating at site altitude and temperature; voltage dip; transfer switch withstand and closing rating against available fault; neutral switching against the grounding scheme | `generators-ups`, `building-electrical-design` | `ats-gen-submittal-review` |
| Wire and cable | Conductor material, insulation type and temperature rating, voltage class, shielding, listing for the installation method | `cable-sizing` | `cable-submittal-review` |
| Luminaires and lighting controls | Luminaire schedule type by type; photometric file used in the design; drivers, controls, emergency provisions, listing for the location | `lighting-design` | `lighting-submittal-review` |
| Grounding materials and details | Grounding plan and details; conductor sizes; connection methods | `grounding` | `09-grounding-submittal-review` |
| Lightning protection shop drawings | Lightning protection design basis and structure geometry | `lightning-protection` | `review-lps-shop-drawing` |
| Protective device settings, coordination study submittals | The design coordination basis; device types and ratings as furnished | `protection-coordination` | `review-prot-settings-submittal` |
| Fire alarm | Specification and drawings; sequence of operation; battery calculations | `fire-alarm` | `review-fire-alarm-submittal` |
| Factory and field test reports | Specified tests and acceptance criteria | `commissioning` | `factory-witness-test-checklist`, `quick-test-acceptance-check` |
| O&M manuals | Specified contents; as-furnished equipment | `as-built-documentation` | `o-m-manual-review` |
| Submittal register | Specification sections | `construction-management` | `submittal-register` |

Load only the row for the submitted item.

## Rules

- A rating below the available fault current, or rating evidence that is missing for the selected configuration, is a finding with impact class safety.
- If the furnished transformer impedance, device type or rating differs from what the fault or coordination study assumed, report it as an interface impact: the study may need to be rerun. Do not rerun it.
- Do not approve equipment or assign device settings. Flag unresolved settings as comments.
- A series rating is accepted as evidence only with the tested combination documented for the furnished devices.
- Space and access impacts are reported with dimensions from the submittal and the drawings.
- Test acceptance values come from the specification or the standard it names, not from the skill's typical values.

## Interfaces to report

- I&C: any change in signals, contacts or communication from the I/O list.
- Structural and Civil: weights, anchorage, pad dimensions that differ from the drawings.
- Mechanical: heat rejection and ventilation requirements that differ from the design basis.