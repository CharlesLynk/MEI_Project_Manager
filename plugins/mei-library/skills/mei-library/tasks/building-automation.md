# Building Automation - task templates

Method and reference data: [topics/building-automation.md](../topics/building-automation.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Write a BAS points list
- ID: `write-bas-points-list`
- Use when: Preparing controls drawings for an HVAC design.
- Request: Write a BAS points list for equipment [MECHANICAL SCHEDULE: AHUs, VAVs, PUMPS, CHILLERS, BOILERS, FANS] with control types [VFD, VALVES, DAMPERS].
- Deliver: points list per equipment (point name, type DI/DO/AI/AO/network, sensor/device, range, alarm, trend), totals per controller with 15% spare, and integration objects for packaged equipment.

## Write a sequence of operation for an AHU
- ID: `write-sequence-operation-ahu`
- Use when: Specifying control for a VAV air handler.
- Request: Write a sequence of operation for a [SINGLE-DUCT VAV / CONSTANT VOLUME / DOAS] AHU with [ECONOMIZER, VFD SUPPLY/RETURN, CHW/HW COILS, HUMIDIFIER], climate [ZONE], code [ASHRAE 90.1 EDITION], based on ASHRAE Guideline 36 where applicable.
- Deliver: modes, setpoints with adjustable ranges, resets (static pressure, SAT), economizer, safeties (hardwired), alarms, failure positions.

## Design a BACnet network architecture
- ID: `design-bacnet-network-architecture`
- Use when: Laying out BACnet/IP and MS/TP.
- Request: Design the BACnet architecture for [BUILDING: AREA, FLOORS] with [NUMBER] field controllers, [NUMBER] network controllers, integrations [LIST].
- Deliver: riser description, trunk layout (MS/TP device counts, baud, length, termination), BACnet/IP subnets with BBMD or BACnet/SC, device instance numbering scheme, and IT/firewall requirements.

## Size 24 VAC control transformers
- ID: `size-24-vac-control-xfmrs`
- Use when: Powering VAV controllers and actuators.
- Request: Size 24 VAC control power for [NUMBER] controllers and actuators [LIST WITH VA EACH], grouped by [FLOOR/ZONE], cable run lengths [FEET], wire gauge [AWG].
- Deliver: transformer count and VA per transformer (Class 2, <= 100 VA), voltage drop check at the farthest device, branch circuit sources, and a labeling scheme.

## Check ASHRAE 90.1 control compliance
- ID: `check-ashrae-90-1-control`
- Use when: Code review of a mechanical/controls design.
- Request: Check controls compliance with ASHRAE 90.1 [EDITION] for [BUILDING TYPE, CLIMATE ZONE]: systems [DESCRIPTION], sequences [SUMMARY]. Review off-hour controls, setback, deadband, economizer and FDD, SAT/static resets, DCV, VFD requirements, metering.
- Deliver: compliance checklist (requirement, section, status, fix).

## Integrate a packaged chiller via BACnet
- ID: `integrate-packaged-chiller-via-bacnet`
- Use when: Third-party equipment integration.
- Request: Plan the integration of [EQUIPMENT: CHILLER/BOILER/VFD/GENERATOR] [MAKE/MODEL] via [BACNET IP/MS/TP/MODBUS].
- Deliver: required objects list (object type, instance, description, units, R/W, COV), PICS/BTL items to verify, hardwired backup points (enable, status, alarm), alarm mapping and a test procedure.

## Troubleshoot an MS/TP trunk
- ID: `troubleshoot-ms-tp-trunk`
- Use when: Controllers going offline intermittently.
- Request: Troubleshoot an MS/TP trunk with [NUMBER] devices, baud [BAUD], length [FEET], symptoms [OFFLINE DEVICES, TOKEN ERRORS], wiring [CABLE TYPE, SHIELD GROUNDING, TERMINATION].
- Deliver: ranked causes (duplicate MAC, baud mismatch, missing termination/bias, too many devices, max master setting, wiring polarity, ground loops), diagnostic steps and fixes.

## Write BAS specification Section 23 09 00
- ID: `write-bas-spec-section-23`
- Use when: Producing a controls specification.
- Request: Write a BAS specification (CSI 23 09 00 / 25 00 00 style) for [PROJECT]: open protocol requirements, BTL listing, head-end features, graphics, trending/alarming, cybersecurity, metering, submittals, testing, training, warranty.
- Deliver: Part 1/2/3 specification in markdown with a submittal checklist.

## Create a point-to-point checkout form
- ID: `create-point-point-checkout-form`
- Use when: Commissioning BAS points.
- Request: Create a point-to-point checkout form for [EQUIPMENT TYPE] with points [LIST].
- Deliver: table with columns (point, device, expected value, field verification method, BAS reading, calibration offset, pass/fail, notes) and sign-off section; include sensor calibration tolerances.

## Write functional performance tests
- ID: `write-functional-performance-tests`
- Use when: Verifying sequences during commissioning.
- Request: Write functional performance tests for the sequences of [SYSTEM: AHU/VAV/CHW PLANT/HW PLANT].
- Deliver: test procedures per mode (initial conditions, steps, expected response, acceptance criteria), trend requirements to support tests, and an issue log template.

## Estimate BAS cost
- ID: `est-bas-cost`
- Use when: Budgeting a controls package.
- Request: Estimate BAS cost for [BUILDING AREA/TYPE] with [POINT COUNT OR EQUIPMENT LIST], integrations [LIST], graphics [SCOPE], cost basis [REGION].
- Deliver: cost per point and total (materials, labor, engineering, programming, commissioning), comparison to typical $/ft2 ranges with assumptions, and alternates.

## Design energy metering and M&V
- ID: `design-energy-metering-m-v`
- Use when: Meeting code metering or LEED.
- Request: Design energy metering for [BUILDING] per [90.1 8.4.3/LEED/UTILITY PROGRAM]: end-use categories, tenants, central plant BTU meters.
- Deliver: meter schedule (location, type, CT size, protocol), data collection/trend plan, dashboard KPIs, and M&V approach.

## Plan BAS integration with fire alarm and smoke control
- ID: `plan-bas-integration-fire-alarm`
- Use when: Life-safety interfaces.
- Request: Define interfaces between BAS and fire alarm/smoke control for [BUILDING]: duct detectors, smoke dampers, stair pressurization, smoke exhaust per [NFPA 92/LOCAL CODE].
- Deliver: interface matrix (initiating device, FA action, BAS/HVAC response, hardwired vs. network, listing required UL 864 UUKL), and test procedure notes.

## Troubleshoot a VAV zone comfort complaint
- ID: `troubleshoot-vav-zone-comfort-complaint`
- Use when: Too hot/cold or noisy space.
- Request: Troubleshoot a comfort complaint in zone [ZONE] served by [VAV TYPE]: trends [SPACE TEMP, SETPOINT, AIRFLOW, DAMPER, VALVE, DISCHARGE TEMP], AHU conditions [SAT, STATIC].
- Deliver: diagnosis steps, likely causes (airflow calibration, stuck damper/valve, sensor location, AHU reset, sequence error), and corrective actions.

## Write an AHU sequence in pseudo-code
- ID: `write-ahu-sequence-in-pseudo`
- Use when: Handing logic to a programmer.
- Request: Convert this narrative sequence [PASTE SEQUENCE] into structured pseudo-code for BAS programming: modes, PID loops (with action and limits), reset logic (trim and respond with parameters), alarms and delays.
- Deliver: pseudo-code blocks per function and a parameter table with default values.

## Plan a BAS cybersecurity hardening
- ID: `plan-bas-cybersecurity-hardening`
- Use when: IT requires BAS security review.
- Request: Plan BAS cybersecurity for [SYSTEM/VENDOR] with remote access needs [VENDOR/OWNER], network [CURRENT CONFIGURATION].
- Deliver: segmentation design, BACnet/SC or VPN approach, account and password policy, patching/backup procedures, device hardening checklist, and an IT/OT responsibility matrix.

## Create a BAS graphics package outline
- ID: `create-bas-graphics-package-outline`
- Use when: Defining what operators see.
- Request: Outline the BAS graphics package for [BUILDING/SYSTEMS]: navigation (campus/building/floor/system), floor plans with zone temps, equipment graphics, plant graphics, alarm summary, schedules, trends, energy dashboard.
- Deliver: list of graphics with content, required points per graphic, and style rules (color use, units).

## Explain BAS upgrade benefits to an owner
- ID: `explain-bas-upgrade-benefits-owner`
- Use when: Pitching retro-commissioning or controls upgrade.
- Request: Explain to [OWNER/FACILITY MANAGER] the benefits of upgrading BAS at [BUILDING] from [EXISTING] to [PROPOSED]: energy savings estimate [IF KNOWN], comfort, maintenance, cybersecurity, open protocol.
- Deliver: plain-language summary, savings estimate method with assumptions, payback range, and risks of doing nothing.

## Review a contractor controls submittal
- ID: `review-contractor-controls-submittal`
- Use when: Checking shop drawings.
- Request: Review this controls submittal [PASTE: POINTS LIST, RISER, SEQUENCES, DEVICES, PICS]. Check against spec [KEY REQUIREMENTS] and drawings: missing points, wrong sensor types, unsupported BIBBs, power sources, wiring, sequence deviations.
- Deliver: review comments table (item, comment, action required) and overall disposition.

## Create a trend logging plan
- ID: `create-trend-logging-plan`
- Use when: Supporting commissioning and fault detection.
- Request: Create a trend plan for [SYSTEMS] supporting commissioning and fault detection: points to trend, intervals (COV vs. time), retention, storage estimate.
- Deliver: trend table by system, storage estimate, and a list of automated fault detection rules (e.g., simultaneous heating/cooling, economizer faults).
