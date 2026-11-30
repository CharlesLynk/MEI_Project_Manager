# CCTV & Access Control - task templates

Method and reference data: [topics/cctv-access-control.md](../topics/cctv-access-control.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Lay out cameras for a site
- ID: `lay-out-cameras-site`
- Use when: New surveillance design.
- Request: Lay out cameras for [SITE: AREAS, ENTRANCES, PERIMETER, PARKING] with objectives per area [DETECT/OBSERVE/RECOGNIZE/IDENTIFY], lighting [CONDITIONS], mounting options [POLES/WALLS, HEIGHTS].
- Deliver: camera schedule (location, objective, distance, resolution, lens/HFOV, PPF/PPM, mount height, IR/WDR), and coverage notes.

## Calculate pixel density for a camera view
- ID: `calculate-pixel-density-camera-view`
- Use when: Checking if a camera meets an objective.
- Request: Calculate pixel density for a [RESOLUTION, HORIZONTAL PX] camera with HFOV [DEGREES] at target distance [FT].
- Deliver: scene width, PPF and PPM, achieved DORI level (IEC 62676-4), and the HFOV/lens needed to reach [TARGET OBJECTIVE].

## Size video storage and recorders
- ID: `size-video-storage-recorders`
- Use when: Retention requirements.
- Request: Size storage for [NUMBER] cameras by group [RESOLUTION, FPS, CODEC, ACTIVITY LEVEL], recording [CONTINUOUS/MOTION %], retention [DAYS], redundancy [RAID LEVEL, FAILOVER].
- Deliver: bitrate assumptions, TB per group and total, usable vs raw storage with RAID and free space, recorder/server count, and network throughput.

## Check NDAA Section 889 compliance
- ID: `check-ndaa-section-889-compliance`
- Use when: Federally funded or federal contractor project.
- Request: Check NDAA Section 889 compliance for this equipment list [PASTE: MANUFACTURER, MODEL, TYPE].
- Deliver: compliance status per item (flag covered manufacturers and known OEM relationships to verify), required vendor certifications/attestations, and procurement language for the spec.

## Design access control for a door schedule
- ID: `design-access-control-door-schedule`
- Use when: Electronic access for a building.
- Request: Design access control for doors [PASTE DOOR SCHEDULE: DOOR, TYPE, FIRE RATING, EGRESS SIDE, OCCUPANCY, SECURITY LEVEL].
- Deliver: per-door hardware set (reader, lock type fail-safe/fail-secure, DPS, REX, power transfer), controller allocation, cable types per door, fire alarm release needs, and code notes (NFPA 101/IBC).

## Size lock power supplies and batteries
- ID: `size-lock-power-supplies-batteries`
- Use when: Powering locks and readers.
- Request: Size power supplies for [NUMBER] doors with locks [TYPE, VOLTAGE, CURRENT], readers [CURRENT], other devices [LIST], standby time [HOURS], wire runs [FT, AWG].
- Deliver: load table, supply rating with 125% margin, battery Ah, voltage-drop check per door, and fire alarm release wiring notes.

## Review egress compliance of electrified doors
- ID: `review-egress-compliance-electrified-doors`
- Use when: Life-safety check before AHJ inspection.
- Request: Review these electrified egress doors [LIST: DOOR, LOCK TYPE, RELEASE DEVICES, FA RELEASE, OCCUPANCY, SPRINKLERED?] against NFPA 101 Section 7.2.1 and IBC Section 1010 (edition [EDITION]).
- Deliver: findings per door (compliant/issue, required corrections such as sensor release, manual release, power-loss unlock, delayed egress conditions), and AHJ questions.

## Calculate PoE and network load for cameras
- ID: `calculate-poe-network-load-cameras`
- Use when: Switch and uplink sizing.
- Request: Calculate PoE and bandwidth for cameras [LIST: TYPE, POE CLASS/W, BITRATE] per switch [GROUPS], uplink [SPEED], recording location [LOCAL/CENTRAL].
- Deliver: PoE budget per switch with margin, stream bandwidth (recording + live + secondary), uplink utilization, UPS runtime estimate, and VLAN/QoS recommendations.

## Write a video surveillance specification (28 23 00)
- ID: `write-video-surveillance-spec-28`
- Use when: Bid documents for VMS and cameras.
- Request: Write a video surveillance specification for [PROJECT]: VMS features, camera performance (resolution, WDR, IR, analytics), ONVIF profiles, NDAA 889 compliance, cybersecurity hardening, storage/retention, network, installation, testing and acceptance.
- Deliver: CSI Part 1/2/3 spec in markdown with a compliance matrix.

## Write an access control specification (28 13 00)
- ID: `write-access-control-spec-28`
- Use when: Bid documents for ACS.
- Request: Write an access control specification for [PROJECT]: system architecture, UL 294 listing, OSDP Secure Channel readers, credential technology, controllers, lock power, fire alarm interface, integrations (video, HR, visitor), cybersecurity, testing.
- Deliver: CSI Part 1/2/3 spec in markdown.

## Troubleshoot a door that will not unlock
- ID: `troubleshoot-door-that-will-not`
- Use when: Field issue with access control.
- Request: Troubleshoot a door [DOOR ID] with [LOCK TYPE, VOLTAGE], reader [TYPE/PROTOCOL], controller [MODEL]: symptom [ACCESS GRANTED BUT NO UNLOCK / READER OFFLINE / DOOR FORCED ALARMS], measurements [VOLTAGES IF ANY].
- Deliver: diagnostic sequence (credential/schedule, controller output, power supply, wiring voltage drop, lock mechanics, DPS/REX), likely causes, and fixes.

## Troubleshoot poor night video
- ID: `troubleshoot-poor-night-video`
- Use when: Images noisy or unusable at night.
- Request: Troubleshoot night image quality for cameras [MODELS, LOCATIONS]: symptoms [NOISE, BLUR, IR GLARE, BITRATE SPIKES], lighting [LUX/IR], settings [SHUTTER, GAIN, WDR, CODEC].
- Deliver: likely causes, setting changes (shutter for motion, gain limits, IR intensity), lighting additions, and storage impact.

## Plan license plate recognition
- ID: `plan-license-plate-recognition`
- Use when: LPR at a gate.
- Request: Plan an LPR camera for [LANE WIDTH, VEHICLE SPEED, DISTANCE, ANGLE], day/night, plate types [STATE/REGION].
- Deliver: required pixel density across the plate, HFOV/lens, mounting height and angle limits, shutter speed, IR illumination, and validation test method.

## Estimate security system cost
- ID: `est-security-system-cost`
- Use when: Budgeting CCTV + access control.
- Request: Estimate cost for [NUMBER] cameras by type, [NUMBER] access-controlled doors, storage [TB], VMS/ACS licenses, cabling [DROPS], labor rates [RATES].
- Deliver: itemized material/labor estimate, per-camera and per-door costs, totals with contingency, and annual software/maintenance costs.

## Harden cameras and NVRs (cybersecurity)
- ID: `harden-cameras-nvrs-cybersecurity`
- Use when: IT security review.
- Request: Create a cybersecurity hardening checklist for [VMS/CAMERA BRANDS] on [NETWORK DESCRIPTION]: credentials, firmware, services (UPnP, P2P), encryption, 802.1X, VLANs, logging, remote access, NTP.
- Deliver: checklist with verification steps and a responsibility matrix (integrator/IT/owner).

## Create a camera commissioning and acceptance test
- ID: `create-camera-commissioning-acceptance-test`
- Use when: Proving performance at handover.
- Request: Create acceptance tests for [NUMBER] cameras and VMS: per-camera view verification against objective (PPF), day/night tests, recording and retention verification, failover recording, time sync, analytics, user permissions, export.
- Deliver: test sheet template with pass criteria and sign-off.

## Create an access control acceptance test
- ID: `create-access-control-acceptance-test`
- Use when: Testing each door scenario.
- Request: Create an acceptance test for [NUMBER] doors: valid/invalid credential, schedules, forced door, held open, REX, power loss behavior, fire alarm release, battery standby, alarm reporting to VMS/monitoring.
- Deliver: per-door test matrix with expected results and AHJ witness items.

## Explain fail-safe vs fail-secure to a client
- ID: `explain-fail-safe-vs-fail`
- Use when: Client asks why maglocks were rejected.
- Request: Explain to [CLIENT] fail-safe vs fail-secure locking for [DOOR TYPES], code limitations on electromagnetic locks, fire door latching, and cost/security tradeoffs.
- Deliver: plain-language explanation with a decision table and the recommended hardware per door type.

## Generate a camera schedule spreadsheet
- ID: `generate-camera-schedule-spreadsheet`
- Use when: Documentation for installers.
- Request: Generate a camera schedule for [CAMERAS LIST WITH LOCATIONS AND OBJECTIVES].
- Deliver: spreadsheet-ready table (camera ID, location, objective, model, resolution, lens/HFOV, distance, PPF formula, mount type/height, PoE class, switch/port, IP, VLAN, recording profile, retention), with formulas described for PPF and storage.

## Design integration of video with access control
- ID: `design-integration-video-access-control`
- Use when: Unified security operations.
- Request: Design integration between ACS [PLATFORM] and VMS [PLATFORM]: event-linked video, door-camera associations, alarm workflows, visitor management, intrusion.
- Deliver: integration matrix (event, action, camera, operator response), required licenses/APIs, and testing steps.
