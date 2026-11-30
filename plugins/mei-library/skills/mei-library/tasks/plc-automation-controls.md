# Automation & Controls (PLC) - task templates

Method and reference data: [topics/plc-automation-controls.md](../topics/plc-automation-controls.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Build an I/O list from a process description
- ID: `build-i-o-list-from`
- Use when: Starting controls design for a new machine or skid.
- Request: From this process description [DESCRIPTION / P&ID SUMMARY] and equipment list [MOTORS, VALVES, INSTRUMENTS WITH SIGNAL TYPES], build a complete I/O list. Use tag convention [TAG STANDARD], platform [PLC FAMILY], 20% installed spare.
- Deliver: an I/O table (tag, description, signal type, range/EU, module, slot/channel, alarm limits, fail state), an I/O count summary by type with spares, and the module bill of materials.

## Write motor control ladder logic
- ID: `write-motor-control-ladder-logic`
- Use when: You need reusable start/stop logic for motors.
- Request: Write IEC 61131-3 ladder logic for [NUMBER] motors with [FVNR / VFD] starters: start/stop from [HMI / HARDWIRED PB / BOTH], permissives [LIST], trips [LIST], running feedback with fail-to-start timer [SECONDS], hand-off-auto mode.
- Deliver: rung-by-rung ladder in text form (contacts, coils, timers) with comments, a reusable add-on instruction/function block interface (inputs, outputs, parameters), and a test checklist for each rung.

## Write a structured text state machine
- ID: `write-structured-text-state-machine`
- Use when: Coding a batch or sequential operation.
- Request: Write IEC 61131-3 structured text for this sequence: [STEPS WITH CONDITIONS AND TIMES], equipment [LIST], abort/hold conditions [LIST], platform [PLC FAMILY]. Use a CASE-based state machine with numbered states, step timers, timeouts that go to a fault state, and a single place where each output is written.
- Deliver: the complete ST code with comments, a state transition table, and a list of HMI tags to expose.

## Convert a relay ladder drawing to PLC logic
- ID: `convert-relay-ladder-drawing-plc`
- Use when: Retrofitting an old relay panel.
- Request: Convert this relay logic [DESCRIBE RUNGS OR PASTE RELAY SCHEMATIC TEXT: CONTACTS, COILS, TIMERS] into PLC logic for [PLC FAMILY]. Keep safety functions in hardwired/safety-rated circuits.
- Deliver: mapping table (relay/contact -> PLC tag and I/O), converted ladder rungs, list of functions that must stay hardwired per NFPA 79, and a cutover test plan.

## Size a PLC and select modules
- ID: `size-plc-select-modules`
- Use when: Choosing controller and hardware for a quotation.
- Request: Size a PLC system for I/O counts [DI, DO, AI, AO, SPECIAL], [NUMBER] network devices (drives, remote I/O) on [PROTOCOL], scan requirement [MS], [REDUNDANCY NEEDED Y/N], platform options [VENDORS].
- Deliver: CPU selection with memory/connection margin, module count per type with 20% spare, rack/remote drop layout, power supply loading, and a comparison table of two platform options with pros/cons.

## Design a control panel 24 VDC and transformer budget
- ID: `design-control-panel-24-vdc`
- Use when: Laying out control power for a panel.
- Request: Calculate control power for a panel with loads [LIST: PLC CPU, MODULES, HMI, SOLENOIDS, RELAYS, SENSORS WITH CURRENT/W], AC control devices [LIST WITH SEALED AND INRUSH VA], supply [VOLTAGE].
- Deliver: 24 VDC budget table with 125% sizing and supply selection, control transformer VA selection (sealed and inrush check), fusing for primary/secondary per NFPA 79, and a short wiring color note per NFPA 79.

## Calculate panel SCCR per UL 508A
- ID: `calculate-panel-sccr-per-ul`
- Use when: Labeling an industrial control panel.
- Request: Determine the SCCR of an industrial control panel per UL 508A Supplement SB. Available fault current [KA] at [VOLTAGE]. Power components: [LIST EACH: DEVICE, RATING, SCCR, REQUIRED UPSTREAM PROTECTION]. Feeder protective device [TYPE/RATING].
- Deliver: component SCCR table, identification of the limiting component, any increase available via current-limiting feeder method (SB4.3), final panel SCCR, compliance vs. available fault current (NEC 409.22/670.5), and options to raise SCCR.

## Review a PLC program for quality and risk
- ID: `review-plc-program-quality-risk`
- Use when: Auditing code before FAT or after a contractor handover.
- Request: Review this PLC code [PASTE LADDER/ST EXPORT OR DESCRIBE ROUTINES]. Check: duplicate output writes, unused tags, missing fault handling, analog wire-break detection, timer resets, hard-coded values, first-out logic, comments, safety functions implemented in standard logic.
- Deliver: findings table (location, issue, severity, recommended fix) and a prioritized refactoring plan.

## Troubleshoot a machine that will not start
- ID: `troubleshoot-machine-that-will-not`
- Use when: Production is down and the cause is unclear.
- Request: Troubleshoot: machine [DESCRIPTION] will not start. Symptoms [HMI MESSAGES, LIGHTS, WHAT HAPPENS], recent changes [CHANGES], relevant logic [PASTE START PERMISSIVE RUNGS OR DESCRIBE].
- Deliver: a step-by-step diagnostic tree (what to check in the logic/online, which I/O to verify with a meter, safety circuit status), most likely causes ranked, and safe-work cautions (LOTO, NFPA 70E).

## Write a sequence of operation / functional description
- ID: `write-sequence-operation-functional-description`
- Use when: Documenting control philosophy for client approval.
- Request: Write a functional description for [SYSTEM] with equipment [LIST], operating modes [AUTO/MANUAL/MAINTENANCE], startup and shutdown sequences [OUTLINE], interlocks [LIST], alarms [LIST].
- Deliver: a structured document (overview, modes, step-by-step sequences, interlock/cause-and-effect matrix, alarm list with priorities, failure responses) suitable for client sign-off.

## Build a cause-and-effect matrix
- ID: `build-cause-effect-matrix`
- Use when: Defining interlocks and trips clearly.
- Request: Build a cause-and-effect matrix for [SYSTEM]: causes [LIST OF SENSORS/CONDITIONS WITH SETPOINTS], effects [LIST OF EQUIPMENT ACTIONS]. Mark trip vs. permissive vs. alarm, latching vs. auto-reset, and which items are safety-rated.
- Deliver: the matrix as a markdown table, plus notes on bypass/override rules and testing frequency.

## Generate PID loop configuration and tuning start values
- ID: `generate-pid-loop-configuration-tuning`
- Use when: Commissioning analog loops.
- Request: Configure PID loops: [LIST LOOPS: PV TYPE, RANGE, FINAL ELEMENT, PROCESS RESPONSE IF KNOWN]. Platform [PLC FAMILY].
- Deliver: per loop the PID block configuration (action direct/reverse, scaling, output limits, anti-windup, update rate), starting tuning values with the method used (lambda or rule of thumb), bumpless transfer logic, and a field tuning procedure.

## Specify safety functions to ISO 13849-1
- ID: `specify-safety-functions-iso-13849`
- Use when: Converting a risk assessment into safety design.
- Request: From this risk assessment summary [HAZARDS, SEVERITY, FREQUENCY, POSSIBILITY OF AVOIDANCE], determine PLr for each safety function using ISO 13849-1, and propose architecture (category, devices, safety relay/safety PLC, STO) with NFPA 79 stop categories.
- Deliver: safety function table (function, PLr, category, devices, diagnostics, stop category), block diagram description, and validation test list per ISO 13849-2.

## Create an alarm and HMI tag export for the PLC
- ID: `create-alarm-hmi-tag-export`
- Use when: Preparing PLC data for the HMI team.
- Request: From this I/O list and device list [PASTE], generate the PLC-side tag structure for HMI integration: UDT/AOI members per device type (status, commands, alarms, setpoints), alarm list with priority and message text, and naming per [STANDARD].
- Deliver: CSV-style tables ready to import (tag, data type, description, alarm class, message) and naming rules.

## Prepare a FAT procedure for a PLC panel
- ID: `prepare-fat-procedure-plc-panel`
- Use when: Before shipping a panel to site.
- Request: Write a Factory Acceptance Test procedure for panel [PANEL ID] with I/O [COUNTS], sequences [LIST], HMI [YES/NO], safety functions [LIST].
- Deliver: test steps with expected results and pass/fail columns covering visual/wiring inspection, insulation and power-up, I/O point-to-point, logic/sequence tests, alarms, network/failover, safety validation, and a punch-list template.

## Estimate a controls project
- ID: `est-controls-project`
- Use when: Pricing PLC engineering and hardware.
- Request: Estimate a PLC controls project: I/O count [COUNTS], devices [LIST], HMI screens [NUMBER], panels [NUMBER/SIZE], safety [SCOPE], site commissioning [DAYS], labor rates [RATES].
- Deliver: hardware BOM budget by category, engineering hours by task (design, programming, HMI, FAT, SAT, documentation) using hours-per-I/O benchmarks with stated assumptions, total cost range, and key risks/contingency.

## Write a PLC hardware specification
- ID: `write-plc-hardware-spec`
- Use when: Requisition for a system integrator or vendor.
- Request: Write a PLC/control panel specification section for [PROJECT]: platform requirements [ACCEPTABLE VENDORS], enclosure [NEMA TYPE], environment [AMBIENT, AREA CLASS], SCCR [KA], spare requirements, documentation, testing, training.
- Deliver: a CSI-style specification (Part 1 General, Part 2 Products, Part 3 Execution) in markdown.

## Explain the control system to a client
- ID: `explain-control-system-client`
- Use when: Non-technical stakeholder needs to approve the design.
- Request: Explain the proposed control system for [FACILITY/MACHINE] to [AUDIENCE: OWNER/OPERATIONS/FINANCE]: architecture [SUMMARY], key safety features, how operators will use it, what spare capacity means, maintenance needs.
- Deliver: a one-page plain-English summary with a simple text diagram, 5 key benefits, risks if not done, and answers to likely questions.

## Generate an analog scaling and alarm block
- ID: `generate-analog-scaling-alarm-block`
- Use when: Standardizing analog input handling.
- Request: Write an IEC 61131-3 function block in structured text for analog input processing on [PLC FAMILY]: raw counts [RAW MIN/MAX], EU range [MIN/MAX], 4-20 mA wire-break detection (NAMUR NE 43 limits), filtering [TIME CONSTANT], HH/H/L/LL alarms with deadband and delay, simulation mode.
- Deliver: the FB code with comments, an interface table, and unit test cases.

## Plan a PLC migration
- ID: `plan-plc-migration`
- Use when: Replacing an obsolete PLC platform.
- Request: Plan a migration from [OLD PLC PLATFORM] to [NEW PLATFORM] for a system with [I/O COUNT], [NETWORKS], [HMI], allowed downtime [HOURS/SHUTDOWN WINDOWS].
- Deliver: migration strategy options (I/O swing-arm conversion, hot cutover, phased), code conversion approach and risks, cutover plan with rollback, testing steps, and a schedule outline.
