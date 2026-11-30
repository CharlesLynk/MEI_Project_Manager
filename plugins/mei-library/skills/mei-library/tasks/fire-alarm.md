# Fire Alarm - task templates

Method and reference data: [topics/fire-alarm.md](../topics/fire-alarm.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Fire alarm design narrative
- ID: `fire-alarm-design-narrative`
- Use when: Starting fire alarm design for permit.
- Request: Write a fire alarm design narrative for [BUILDING: OCCUPANCY, STORIES, AREA, SPRINKLERED, SLEEPING UNITS] under [IBC/IFC YEAR, NFPA 72 YEAR, NFPA 101 YEAR, LOCAL AMENDMENTS].
- Deliver: required system features with code citations, detection strategy, notification strategy (horn/strobe vs voice), monitoring, interfaces (elevators, HVAC, doors, sprinkler), and survivability requirements.

## Battery calculation
- ID: `battery-calculation`
- Use when: Sizing FACP or NAC power supply batteries.
- Request: Calculate standby batteries for [PANEL/POWER SUPPLY MODEL] with devices [TABLE: DEVICE, QTY, STANDBY mA, ALARM mA], standby duration [24 H/60 H], alarm duration [5/15 MIN].
- Deliver: battery calc table, total Ah, 1.25 safety factor per NFPA 72-2022 (state if the edition requires 20 %), selected battery size and charger capacity check.

## NAC voltage drop
- ID: `nac-volt-drop`
- Use when: Verifying notification circuit wiring.
- Request: Calculate voltage drop for NAC [ID]: appliances [LIST WITH CURRENT AND DISTANCE FROM PANEL], wire [AWG, SOLID/STRANDED], supply minimum [20.4 V], appliance minimum [16 V or listed].
- Deliver: lumped and distributed load calculations, end-of-line voltage, pass/fail, and the cheapest fix if failing (upsizing wire, splitting circuit, adding booster).

## Smoke detector layout
- ID: `smoke-detector-layout`
- Use when: Placing spot smoke detectors in a space.
- Request: Lay out spot smoke detectors in [SPACE: DIMENSIONS, CEILING HEIGHT, CEILING TYPE SMOOTH/BEAMED/SLOPED, HVAC DIFFUSERS].
- Deliver: spacing basis (30 ft nominal, 0.7S rule, S/2 to walls), adjustments for beams/slope/airflow, detector count and grid coordinates, and code references from NFPA 72 Chapter 17.

## Strobe candela selection
- ID: `strobe-candela-selection`
- Use when: Selecting visible appliances for rooms and corridors.
- Request: Select strobe candela and quantities for these spaces: [LIST: ROOM NAME, DIMENSIONS, CEILING HEIGHT, WALL/CEILING MOUNT, SLEEPING Y/N].
- Deliver: table with room size row used from NFPA 72 Table 18.5.5.4.1(a) or (b), candela, quantity, mounting height, synchronization note, and corridor spacing where applicable.

## Audibility analysis
- ID: `audibility-analysis`
- Use when: Checking audible notification in noisy or sleeping spaces.
- Request: Evaluate audible notification for [SPACES WITH AVERAGE AMBIENT dBA AND MAX dBA LASTING 60 S], appliance [MODEL, dBA AT 10 FT], distances [FT], doors/walls [STC OR LOSS].
- Deliver: required level per space (15 dB over average or 5 dB over max, 75 dBA at pillow for sleeping), predicted level (inverse square, -6 dB per doubling), pass/fail, and design changes.

## Review fire alarm submittal
- ID: `review-fire-alarm-submittal`
- Use when: Contractor shop drawings arrived for review.
- Request: Review this fire alarm submittal: [PASTE DEVICE LIST, RISER, CALCS, SEQUENCE]. Check listings/compatibility, device spacing, candela, audibility, battery and voltage drop calculations, pathway class, survivability, cable types (NEC 760), sequence of operations vs design.
- Deliver: review comments table and final stamp recommendation.

## Sequence of operations matrix
- ID: `sequence-operations-matrix`
- Use when: Defining inputs/outputs for the FACP program.
- Request: Create a sequence of operations matrix for [BUILDING] with inputs [SMOKE, HEAT, DUCT, WATERFLOW, TAMPER, PULL, FIRE PUMP, ELEVATOR LOBBY/MACHINE ROOM/HOISTWAY] and outputs [GENERAL ALARM, VOICE ZONES, ELEVATOR RECALL, SHUNT TRIP, AHU SHUTDOWN, DOOR RELEASE, DAMPERS, SUPERVISING STATION].
- Deliver: matrix table with X marks and notes, plus a narrative of each sequence.

## ITM schedule
- ID: `itm-schedule`
- Use when: Setting up inspection, testing and maintenance.
- Request: Build an NFPA 72 Chapter 14 ITM schedule for [SYSTEM DESCRIPTION: PANEL, DEVICE TYPES AND COUNTS, VOICE, MONITORING], edition [NFPA 72 YEAR].
- Deliver: table (component, inspection frequency, test frequency, method, record), annual calendar by month, and documentation requirements; flag items to verify in the adopted edition.

## Troubleshoot ground faults and troubles
- ID: `troubleshoot-ground-faults-troubles`
- Use when: Panel shows ground fault or intermittent trouble.
- Request: Troubleshoot [TROUBLE TYPE: GROUND FAULT, OPEN NAC, SLC COMMUNICATION LOSS] on [PANEL MODEL], circuit [ID], history [WHEN IT STARTED, WEATHER, RECENT WORK].
- Deliver: systematic isolation procedure (half-splitting), measurements to take and expected values, likely causes (moisture in outdoor devices, nicked cable, T-taps on Class A), and impairment notification steps per NFPA 72/IFC.

## Does this building need a fire alarm?
- ID: `does-this-building-need-fire`
- Use when: A quick code determination is needed.
- Request: Quick determination: [OCCUPANCY GROUP], occupant load [NUMBER], stories [NUMBER], sprinklered [Y/N], code [IBC YEAR].
- Deliver: whether a manual and/or automatic fire alarm system is required per IBC 907.2 (cite the subsection), exceptions that may apply, and smoke alarm requirements.

## Duct detector requirements
- ID: `duct-detector-reqs`
- Use when: Coordinating HVAC smoke detection.
- Request: Determine duct smoke detector requirements for air handlers [LIST: CFM, AREAS SERVED, FLOORS SERVED] under [IMC YEAR / NFPA 90A].
- Deliver: which units need detectors (supply/return), location rules, airflow velocity check against listing, signal type (supervisory vs alarm), remote test stations, and HVAC shutdown interface.

## Voice evacuation and intelligibility
- ID: `voice-evacuation-intelligibility`
- Use when: Designing an EVACS or mass notification system.
- Request: Design voice evacuation for [BUILDING] with spaces [LIST WITH AMBIENT NOISE, CEILING HEIGHT, REVERB CHARACTER].
- Deliver: speaker layout rules, wattage taps, amplifier sizing (+20 % spare), ADS identification, intelligibility target (STIPA guidance), survivability level, message content draft, and 15-minute alarm battery basis.

## Fire alarm retrofit/expansion
- ID: `fire-alarm-retrofit-expansion`
- Use when: Adding devices to an existing system.
- Request: Plan an expansion of the existing [PANEL MODEL] system for [NEW AREA], adding [DEVICES]. Existing capacity [SLC ADDRESSES USED/AVAILABLE, NAC LOADING, BATTERY].
- Deliver: capacity check, need for new power supplies/NAC extenders, compatibility check, battery recalc, programming changes, testing scope (reacceptance test per NFPA 72), and permit documents.

## Explain fire alarm system to building owner
- ID: `explain-fire-alarm-system-building`
- Use when: The owner needs to understand obligations.
- Request: Explain to the owner of [BUILDING] how their fire alarm system works and what they must do: system [DESCRIPTION], monitoring [METHOD].
- Deliver: plain-language overview, owner responsibilities (ITM, records, impairments, false alarm handling, changes), annual cost categories, and a one-page checklist.

## Wiring and cable type selection
- ID: `wiring-cable-type-selection`
- Use when: Choosing fire alarm cable and pathways.
- Request: Select cable types and pathways for [SLC, NAC, SPEAKER, POWER] circuits in [SPACES: PLENUM, RISER, GENERAL, OUTDOOR, UNDERGROUND], survivability level [0/1/2/3].
- Deliver: table with NEC 760 cable type (FPL/FPLR/FPLP, CI cable), pathway class (A/B/X), raceway needs, separation from other circuits, and support requirements.

## False alarm reduction plan
- ID: `false-alarm-reduction-plan`
- Use when: A building has repeated nuisance alarms.
- Request: Reduce nuisance alarms at [BUILDING]: alarm history [PASTE: DATE, DEVICE, CAUSE IF KNOWN], device types and ages [ ].
- Deliver: root-cause analysis by device/location, corrective actions (detector type change, relocation, sensitivity/verification settings per listing, cleaning), ITM changes and a 90-day follow-up plan.

## Elevator recall and shunt trip interface
- ID: `elevator-recall-shunt-trip-interface`
- Use when: Coordinating elevator fire service features.
- Request: Design the elevator interface for [NUMBER] elevators, machine room [Y/N], sprinklers in hoistway/machine room [Y/N], shunt trip required [Y/N].
- Deliver: required detectors (lobby, machine room, hoistway), Phase I primary/alternate recall logic, flashing hat signal, heat detector placement relative to sprinkler, shunt trip power monitoring, references to NFPA 72 21.3/21.4 and ASME A17.1.

## Fire alarm specification section
- ID: `fire-alarm-spec-section`
- Use when: Writing CSI 28 31 00 / 28 46 00 for bid.
- Request: Write specification section [28 31 00 or 28 46 00] Fire Detection and Alarm for [PROJECT], system type [ADDRESSABLE/VOICE], monitoring [METHOD], acceptable manufacturers [LIST].
- Deliver: Part 1 (references, submittals, qualifications NICET level, warranty), Part 2 (products and performance), Part 3 (installation, programming, testing, training, closeout documents).

## Acceptance test plan
- ID: `acceptance-test-plan`
- Use when: Preparing for AHJ acceptance testing.
- Request: Prepare an acceptance test plan for [SYSTEM] at [BUILDING] with devices [COUNTS] and interfaces [LIST].
- Deliver: pre-test checklist, 100 % device test procedure, audibility/visibility measurements, battery and secondary power test, interface tests, record of completion (NFPA 72 Chapter 7) contents, and AHJ witness sequence.
