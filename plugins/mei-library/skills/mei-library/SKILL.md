---
name: mei-library
description: MEI technical library - method, reference data, checks, output templates, worked examples and task templates for 50 electrical, I&C, specialty-system and practice topics, plus three discipline briefs. Use when a task needs a calculation method, design data, a review checklist or a task template for a technical subject.
---
# Technical library

Runs in: either.

Reference material. Nothing here is in context until you open a file. Open one file at a time and only what the task needs.

| File | Holds | Read when |
|---|---|---|
| `topics/<topic>.md` | One subject: when to use, inputs to ask for, method steps, reference data, checks and common mistakes, output template, worked examples | You are doing a task that needs that method or data |
| `tasks/<topic>.md` | The subject's 20 task templates: ID, use when, request with input fields, deliverables | You are scoping a task or writing its packet |
| `briefs/<brief>.md` | Discipline working brief: deliverable types, inputs to obtain, calculation types, sanity-check ranges, unit traps, governing documents, safety triggers | Before the first topic on any task in that discipline |
| INDEX.md | One row per topic: its full scope and the requests it answers | The topic names below do not settle which topic applies |

Topics and briefs are named in backticks throughout the MEI skills, for example `cable-sizing`. The name is the file name: `topics/cable-sizing.md`, `tasks/cable-sizing.md`, `briefs/electrical-domain-brief.md`.

## Using the library

1. Pick the topic by name from the lists below. If two could apply or none is obvious, read that group's section of INDEX.md.
2. To scope a task, open only `tasks/<topic>.md` and choose a template by ID. Do not read the topic's method unless you are performing the task.
3. Name the fewest topics that cover the task. Several can apply to one task (a feeder: `low-voltage-design` and `cable-sizing`); the discipline file of the role skill in use says which go together.
4. If no topic matches, say so and work from the discipline file and domain brief alone. Do not stretch a topic to fit.
5. Read the discipline's brief before its first topic.

Limits:

- Values and citations reflect the edition named in each topic. The project's adopted edition, owner criteria and utility rules govern.
- No topic sets Civil design criteria or Transportation agency requirements.
- A topic's method and data govern over a brief, and a brief over general knowledge. Project requirements govern over both (`mei-engineering-rules`).

## Briefs

| Brief | Read for |
|---|---|
| `electrical-domain-brief` | Any Electrical task |
| `instrumentation-domain-brief` | Any I&C task |
| `specialty-systems-domain-brief` | BAS, data center, structured cabling, CCTV and access interfaces |

## Topics
### Electrical: design

| Topic | Subject |
|---|---|
| `building-electrical-design` | Building Electrical Design |
| `cable-sizing` | Cable Sizing |
| `distribution-networks` | Distribution Networks (Utility Overhead & Underground) |
| `indoor-substations` | Indoor Substations |
| `industrial-electrical-design` | Industrial Electrical Design |
| `lighting-design` | Lighting Design |
| `low-voltage-design` | Low-Voltage Design |
| `medium-high-voltage-design` | Medium/High-Voltage Design |

### Electrical: studies

| Topic | Subject |
|---|---|
| `arc-flash` | Arc Flash |
| `grounding` | Grounding |
| `lightning-protection` | Lightning Protection |
| `power-quality` | Power Quality |
| `protection-coordination` | Protection Coordination |
| `short-circuit-studies` | Short-Circuit Studies |

### Electrical: equipment

| Topic | Subject |
|---|---|
| `dc-battery-banks` | DC Battery Banks |
| `generators-ups` | Generators & UPS (Standby and Emergency Power) |
| `hvac-electrical` | HVAC Electrical |
| `metering-billing` | Metering & Billing |
| `motors-drives` | Motors & Drives |

### Electrical: safety and compliance

| Topic | Subject |
|---|---|
| `electrical-forensics` | Electrical Forensics |
| `electrical-machine-safety-reports` | Electrical & Machine Safety Reports |
| `fire-alarm` | Fire Alarm |
| `hazardous-areas` | Hazardous Areas (Classified Locations) |
| `training-procedures` | Training & Procedures |
| `workplace-electrical-safety` | Workplace Electrical Safety |

### Electrical: energy

| Topic | Subject |
|---|---|
| `battery-storage-bess` | Battery Energy Storage Systems (BESS) |
| `energy-efficiency` | Energy Efficiency (Electrical End Uses) |
| `ev-charging` | EV Charging Infrastructure |
| `financial-feasibility` | Financial Feasibility of Energy Projects |
| `solar-farms` | Solar Farms (Utility-Scale PV) |
| `solar-pv` | Solar PV (Residential & Commercial) |
| `utility-rate-analysis` | Utility Rate Analysis |
| `wind-energy` | Wind Energy |

### Electrical: construction and maintenance

| Topic | Subject |
|---|---|
| `as-built-documentation` | As-Built Documentation |
| `commissioning` | Electrical Commissioning |
| `construction-management` | Electrical Construction Management |
| `electrical-cost-estimating` | Electrical Cost Estimating |
| `electrical-maintenance` | Electrical Maintenance |
| `thermography` | Thermography (Electrical IR Surveys) |

### Instrumentation and controls

| Topic | Subject |
|---|---|
| `industrial-networks` | Industrial Networks |
| `plc-automation-controls` | Automation & Controls (PLC) |
| `scada-hmi` | SCADA & HMI |

### Specialty systems

| Topic | Subject |
|---|---|
| `building-automation` | Building Automation |
| `cctv-access-control` | CCTV & Access Control |
| `data-centers-it` | Data Centers & IT |
| `telecom-structured-cabling` | Telecom & Structured Cabling |

### Practice

| Topic | Subject |
|---|---|
| `client-relations` | Client Relations |
| `design-reports-documentation` | Design Reports & Documentation |
| `electrical-sales` | Electrical Sales |
| `standards-references` | Standards & References |
