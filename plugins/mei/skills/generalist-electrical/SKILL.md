---
name: generalist-electrical
description: Electrical discipline skill for the Generalist brain - maps each MEI electrical work type (load calculations, gear and feeder sizing, voltage drop, conduit fill, short-circuit, coordination, arc flash, grounding, motors and VFDs, generators and UPS, transformers and substations, lighting photometrics, hazardous areas, assessments, OPCC, code research) to its topic skill, task template IDs, firm workbook or form, and task procedure, with the inputs and distinctions every electrical worksheet must state.
---
# Generalist discipline skill: Electrical

Discipline skill for agent `generalist`. It adds to the agent's brain and never replaces it. Requires `mei-engineering-rules` and `mei-task-packet`. Skills named below are loaded by name, together with this one.

Always load the Electrical domain brief (`electrical-domain-brief`). Then load only the rows the packet's task needs.

## Every electrical worksheet states

- System voltage and configuration, phase, frequency; line-to-line or line-to-neutral for each voltage used.
- Load in kVA, or kW with power factor; continuous or not; connected, demand or measured.
- Conductor material and insulation, length (one-way), installation method, ambient, number of current-carrying conductors, terminal temperature rating.
- Source and fault basis: utility data and its date, transformer kVA and %Z, available fault current at the point of interest.
- Protective device type, rating and settings where they bear on the result.
- Operating mode: normal, standby, future. Loads transferred to an alternate source are counted once.
- Governing edition, owner criteria and utility requirements from the requirements register.

Keep distinct: kW, kVA and kVAR; demand and energy; nameplate FLA and code-table FLC; overload protection and branch short-circuit/ground-fault protection; MCA and MOCP; available fault current, interrupting rating and assembly short-circuit current rating.

## Load by work type

| Work | Skill | Task template IDs | Firm workbook or form |
|---|---|---|---|
| Service and distribution load calculation, panel schedules, system voltage choice | `low-voltage-design` | `lvdesign`, `quick-service-size-est`, `add-load-existing-panel`, `build-panel-schedule`, `select-system-volt` | `Distr. Equip Load Calculations.xlsx`, `PANELBOARDS.xlsx` |
| Feeder and branch sizing, overcurrent protection | `low-voltage-design`, `cable-sizing` | `feeder`, `size-cable-from-load-current`, `derating-calculation`, `size-parallel-feeders`, `tap-conductor-sizing` | `Electrical Sizing Spreadsheet.xlsx` |
| Voltage drop | `cable-sizing` | `vdrop`, `volt-drop-calculation` | `Electrical Sizing Spreadsheet.xlsx` |
| Conduit fill, pulling tension | `cable-sizing` | `conduit-fill-calculation`, `cable-pulling-tension-check` | `CONDUIT SIZE CALCULATOR.xlsx` |
| MV cable in duct bank, direct burial | `cable-sizing` | `mv-cable-ampacity-in-duct`, `direct-buried-cable-design` | |
| MV distribution, switchgear, utility interface | `medium-high-voltage-design`, `distribution-networks` | `review-mv-one-line`; others in the skill's `TASKS.md` | |
| Transformers, unit substations, electrical rooms, ventilation | `indoor-substations` | `xfmr-step-down-sizing`, `design-indoor-unit-substation`, `double-ended-substation-sizing`, `xfmr-room-ventilation`, `elec-room-layout-review` | `HVAC Heat Load calculation forms.xlsx` |
| Short-circuit and equipment duty | `short-circuit-studies` | `fault-current-at-single-panel`, `check-equipment-ratings-vs-fault`, `quick-xfmr-secondary-fault`, `full-short-circuit-study`, `utility-data-request-letter`, `data-collection-checklist` | |
| Protective device coordination, selective coordination | `protection-coordination` | `full-coord-study`, `selective-coord-emergency-system`, `set-lsig-trip-units`, `review-someones-tcc`, `ground-fault-prot-scheme` | |
| Arc flash | `arc-flash` | `arc-flash-study-scope-data`, `incident-energy-est-per-ieee`, `review-arc-flash-study`, `ieee-1584-input-validity-triage` | |
| Grounding and bonding | `grounding` | `grounding`, `size-gec-egc-bonding-jumpers`, `ground-separately-derived-system`, `substation-ground-grid-design` | |
| Lightning protection, power quality and harmonics | `lightning-protection`, `power-quality` | In each skill's `TASKS.md` | |
| Motor circuits, MCCs, VFDs | `motors-drives` | `motor`, `size-multi-motor-feeder`, `35-select-vfd`, `35-design-mcc-lineup`, `calculate-motor-starting-volt-dip`, `check-cable-length-reflected-wave`, `assess-vfd-harmonics-vs-ieee` | |
| Generators, transfer switches, UPS | `generators-ups` | `generator`, `load-classification-by-nec-700`, `29-motor-starting-volt-dip-check`, `size-ups-battery`, `fuel-tank-sizing`, `nfpa-110-compliance-review` | |
| DC battery systems | `dc-battery-banks` | In the skill's `TASKS.md` | |
| HVAC and packaged equipment circuits | `hvac-electrical` | `verify-mca-mocp-equipment-without`, `review-hvac-elec-design` | |
| Lighting calculations and photometric checks | `lighting-design` | `interior-lighting-calculation`, `parking-lot-lighting`, `point-by-point-check`, `emergency-egress-lighting-check`, `lighting-calculation-report` | |
| Hazardous (classified) locations | `hazardous-areas` | `equipment-suitability-check`, `wiring-method-selection`, `conduit-seal-location-review`, `quick-classification-sanity-check` | Hazardous location chart |
| Design report, basis of design, calculation package | `design-reports-documentation` | `basis-design-document`, `calculation-package-assembly`, `design-report-client`, `design-reports-gen-sizing-report`, `rfi-response` | |
| Condition assessment | Shared engineering rules, MBROH format | `mei-assessment` | MBROH assessment forms: Conduits, Generator, HVAC, Lighting System, Power Distribution Equipment, Transformer |
| OPCC | `electrical-cost-estimating` | `takeoff-checklist-from-drawings`, `elec-cost-feeder-est`, `conceptual-budget-ft2`, `owners-est-review` | `OPCC Template.XLSX` |
| Applicable codes, edition status, citations | `standards-references` | `applicable-codes-list-project`, `which-code-governs-this`, `code-question-exact-citation`, `standards-register` | |
| Electrical maintenance, testing, commissioning plans | the construction and maintenance skills (`electrical-maintenance`, `thermography`, `commissioning`, `construction-management`, `as-built-documentation`) | In each skill's `TASKS.md` | |

Task procedures in this folder:

| Trigger | Procedure |
|---|---|
| Code review of a frozen drawing or calculation set | [NEC review](NEC-REVIEW.md) |
| Draft or review an LV motor, starter or VFD circuit or package | [Motor and drive review](MOTOR-DRIVE-REVIEW.md) |

## Water/Wastewater specifics

- Always consider corrosion, moisture, hazardous locations, arc flash and maintainability in recommendations.
- Area classification comes from the approved classification document and the responsible process or mechanical lead, under the governing edition of NFPA 820. Do not infer it from a room or equipment name.
- Duty and standby equipment: state which units run together in each operating mode before summing load.
- Outage constraints and facility continuity are inputs. Ask for them when a recommendation involves a shutdown.

## Rules

- Screening calculations (point-to-point fault current, time-scaled arc flash, quick grid resistance) are labeled as screening. Results used for equipment ratings, settings or labels require the full study and a licensed engineer.
- Protective settings, arc-flash labels and selective-coordination conclusions are never presented as final.
- Use the firm workbook's method when one is supplied; if it differs from the skill's method, report the difference.
- Prices come from the packet's sources only.

## Interfaces to report

- I&C: control scheme and signals for each motor, drive, generator, transfer switch and breaker with remote status or control; power required by control panels and instruments.
- Civil and structural: duct banks, pads, equipment weights and rooms, penetrations.
- Mechanical and process: equipment loads, duty and standby arrangement, heat rejection for electrical rooms.