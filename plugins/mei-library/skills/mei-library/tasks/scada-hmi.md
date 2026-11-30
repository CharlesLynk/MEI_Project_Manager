# SCADA & HMI - task templates

Method and reference data: [topics/scada-hmi.md](../topics/scada-hmi.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Define a SCADA architecture
- ID: `define-scada-architecture`
- Use when: Starting a supervisory system design.
- Request: Define the SCADA architecture for [FACILITY/UTILITY] with [NUMBER] sites, controllers [PLATFORMS/PROTOCOLS], comm media [FIBER/RADIO/CELLULAR], operators [NUMBER/SHIFT], availability target [REQUIREMENT].
- Deliver: Purdue-level architecture description, server/client list with redundancy, network zones and DMZ, historian placement, remote access approach, and a risks/assumptions list.

## Estimate tag count and licensing
- ID: `est-tag-count-licensing`
- Use when: Budgeting SCADA software.
- Request: Estimate SCADA tag count for [DEVICE INVENTORY: MOTORS, VFDs, VALVES, TRANSMITTERS, PID LOOPS, METERS, SITES]. Use per-device tag templates and 25% growth.
- Deliver: tag count table by area and device type, total with growth, recommended license tier, and notes on alarms/historized tag subsets.

## Calculate RTU polling cycle time
- ID: `calculate-rtu-polling-cycle-time`
- Use when: Checking if telemetry meets update requirements.
- Request: Calculate the polling cycle for a [PROTOCOL: MODBUS RTU/DNP3] channel at [BAUD] over [MEDIA] with [NUMBER] RTUs, each with [REGISTERS/POINTS] per poll and [NUMBER] polls, turnaround/latency [MS], required update [SECONDS].
- Deliver: time per poll calculation, cycle time with retry margin, pass/fail vs. requirement, and options to improve (report by exception, higher baud, splitting channels).

## Size a historian
- ID: `size-historian`
- Use when: Planning storage and retention.
- Request: Size a process historian: [TAG COUNT] tags, sample rates by class [LIST], bytes/sample [VALUE OR ASSUME], compression assumption, retention [YEARS], redundancy [Y/N].
- Deliver: raw and compressed storage per year, total for retention, disk/RAID recommendation with headroom, and tiering/archival suggestions.

## Design an HMI screen hierarchy (ISA-101)
- ID: `design-hmi-screen-hierarchy-isa`
- Use when: Planning graphics before building them.
- Request: Design the HMI display hierarchy per ISA-101 for [PROCESS/PLANT] with units [LIST], operator tasks [LIST].
- Deliver: Level 1-4 display list with purpose and key content for each, navigation scheme (max clicks), faceplate list per device type, and a style guide summary (background, color use reserved for abnormal states, fonts, trend usage).

## Write an HMI style guide
- ID: `write-hmi-style-guide`
- Use when: Standardizing graphics across integrators.
- Request: Write an HMI style guide for [ORGANIZATION/PROJECT] following ISA-101 high-performance principles. Include: color palette with meanings, equipment states, alarm indication (color + shape + text), analog indicators with ranges, trends, typography, layout grid, faceplates, command confirmation rules, and accessibility for color-vision deficiency.
- Deliver: the style guide as a structured markdown document with tables.

## Write an alarm philosophy
- ID: `write-alarm-philosophy`
- Use when: Establishing alarm management per ISA-18.2.
- Request: Write an alarm philosophy document for [FACILITY] per ISA-18.2: purpose, definitions, roles, alarm design principles, priority matrix (consequence x time to respond), allowed alarm types, suppression/shelving rules, KPIs and targets, MOC and audit.
- Deliver: complete philosophy in markdown with a priority determination table and KPI table.

## Rationalize an alarm list
- ID: `rationalize-alarm-list`
- Use when: Cutting nuisance alarms.
- Request: Rationalize these alarms [PASTE ALARM LIST: TAG, TYPE, SETPOINT, PRIORITY, FREQUENCY]. For each, document cause, consequence, operator action, time to respond, and decide keep/modify/delete, priority, setpoint, deadband and delay.
- Deliver: rationalization table, summary of reductions, and the resulting priority distribution vs. the 80/15/5 guideline.

## Analyze alarm KPIs from a log
- ID: `analyze-alarm-kpis-from-log`
- Use when: Benchmarking alarm performance.
- Request: Analyze this alarm log [PASTE OR SUMMARIZE: TIMESTAMP, TAG, PRIORITY] for [PERIOD], [NUMBER] operator consoles. Compute: alarms per day and per 10 minutes, percent time in flood (>10/10 min), top-10 bad actors and their share, chattering/fleeting alarms, stale alarms, priority distribution.
- Deliver: KPI table vs. ISA-18.2 targets, bad-actor list with fixes, and an action plan.

## Troubleshoot stale or frozen SCADA data
- ID: `troubleshoot-stale-or-frozen-scada`
- Use when: Operators see values not updating.
- Request: Troubleshoot stale data in SCADA: symptoms [WHICH POINTS/SITES, WHEN], architecture [SERVERS, DRIVERS, COMM MEDIA, PROTOCOL], recent changes [CHANGES], diagnostics available [COMM STATS, LOGS].
- Deliver: ranked causes (comm path, driver config, polling overload, quality flags, time sync, redundancy switchover), checks for each, and corrective actions.

## Design SCADA redundancy and failover testing
- ID: `design-scada-redundancy-failover-testing`
- Use when: Ensuring high availability.
- Request: Design redundancy for SCADA system [PRODUCT/ARCHITECTURE]: servers, I/O drivers, networks, historian, power. Availability need [REQUIREMENT].
- Deliver: redundancy design, single points of failure list, failover test procedure with expected switchover times and data gap acceptance criteria, and maintenance procedures.

## Plan SCADA cybersecurity zones (IEC 62443)
- ID: `plan-scada-cybersecurity-zones-iec`
- Use when: Securing the supervisory layer.
- Request: Create a zones-and-conduits model per ISA/IEC 62443-3-2 for SCADA [ARCHITECTURE SUMMARY], connections to IT/vendors [LIST], regulatory context [NERC CIP/TSA/NONE].
- Deliver: zone list with assets and target SL-T, conduit list with allowed protocols, firewall rule principles, remote access design, backup/patch plan, and top-10 risk-reduction actions.

## Build a point-to-point SCADA test sheet
- ID: `build-point-point-scada-test`
- Use when: Preparing SAT for telemetry.
- Request: Build a SCADA point-to-point test sheet for [SITE/RTU] with points [PASTE POINT LIST: TAG, TYPE, ADDRESS, RANGE, ALARMS].
- Deliver: a test table with columns (tag, field action, expected PLC value, expected SCADA display, alarm/event, historian check, pass/fail, initials), plus pre-test prerequisites and sign-off block.

## Generate a tag database template
- ID: `generate-tag-database-template`
- Use when: Bulk-creating tags for import.
- Request: Generate a tag database for SCADA product [PRODUCT] from this device list [PASTE: DEVICE, TYPE, PLC ADDRESS BASE]. Use template per device type with suffixes [.PV, .SP, .CMD, .STS, ALARMS].
- Deliver: CSV-formatted table (tag name, description, data type, address, EU, range, alarm limits, historize Y/N, deadband) and naming rules used.

## Specify a SCADA system for tender
- ID: `specify-scada-system-tender`
- Use when: Writing a procurement specification.
- Request: Write a SCADA specification for [PROJECT]: scope [SITES/I/O], functional requirements (graphics, alarms, trends, reports, historian), performance (update times, failover time), redundancy, cybersecurity (IEC 62443 level), integration protocols, testing (FAT/SAT), training, documentation, warranty.
- Deliver: a CSI-style specification in markdown with a compliance matrix for bidders.

## Design a utility telemetry radio/cellular network
- ID: `design-utility-telemetry-radio-cellular`
- Use when: Linking remote lift stations or wells.
- Request: Design telemetry for [NUMBER] remote sites spread over [AREA/DISTANCES]: options [LICENSED RADIO/UNLICENSED/CELLULAR/FIBER], data needs [POINTS, UPDATE RATE], protocol [DNP3/MODBUS], security requirements.
- Deliver: media comparison table (cost, reliability, bandwidth, latency, security), recommended design, polling/exception strategy, and path/coverage study items to verify.

## Create operator KPI dashboard requirements
- ID: `create-operator-kpi-dashboard-reqs`
- Use when: Defining Level 1 overview content.
- Request: Define a Level 1 overview display for [PROCESS] used by [ROLE]. Key objectives [PRODUCTION, QUALITY, ENERGY, SAFETY].
- Deliver: list of KPIs with calculation, units, normal ranges and data sources; layout sketch in text; which alarms/counts appear; and refresh rates.

## Estimate a SCADA upgrade cost
- ID: `est-scada-upgrade-cost`
- Use when: Budgeting a modernization.
- Request: Estimate a SCADA upgrade from [EXISTING SYSTEM] to [TARGET] for [TAG COUNT], [SCREENS], [SITES], [SERVERS/CLIENTS], including cybersecurity and historian migration. Rates [RATES].
- Deliver: cost breakdown (software licenses, hardware/virtualization, graphics conversion hours per screen, testing, training, contingency), schedule outline, and migration risks.

## Explain SCADA alarm changes to operators
- ID: `explain-scada-alarm-changes-operators`
- Use when: Change management for rationalization.
- Request: Write an operator briefing explaining the alarm rationalization results for [UNIT]: alarms removed [NUMBER], priorities changed, new shelving rules, response manual.
- Deliver: a 1-2 page plain-language briefing, a before/after summary table, and a short FAQ for operators.

## Write a sequence-of-events (SOE) and time sync design
- ID: `write-sequence-events-soe-time`
- Use when: Diagnosing trips needs accurate timestamps.
- Request: Design time synchronization and SOE capture for [SYSTEM: PLCs, RTUs, RELAYS, SCADA]. Required resolution [MS]. Options [NTP, PTP IEEE 1588, IRIG-B, GPS CLOCK].
- Deliver: time source architecture, protocol per device class, expected accuracy, SOE configuration notes, and a verification test.
