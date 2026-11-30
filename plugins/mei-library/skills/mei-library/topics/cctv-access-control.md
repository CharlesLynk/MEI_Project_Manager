---
name: cctv-access-control
description: Designs video surveillance (CCTV/IP video) and electronic access control systems - camera placement and pixel density (DORI), lens/field-of-view, bitrate and storage, PoE and network load, NDAA Section 889 compliance, door hardware and lock power, code-compliant egress (NFPA 101/IBC), UL 294 and OSDP. Use when asked to "lay out cameras", "calculate pixels per foot", "size NVR storage", "check NDAA compliance", "design access control for doors", "size lock power supplies" or "write a security systems spec".
---
# CCTV & Access Control

Task templates: [tasks/cctv-access-control.md](../tasks/cctv-access-control.md)

## When to use
- Laying out cameras for perimeter, parking, entrances, cash/high-value areas, industrial process monitoring.
- Choosing resolution, lens and mounting height to meet a viewing objective (detect, observe, recognize, identify).
- Sizing recording storage, server/NVR count, network bandwidth and PoE budget.
- Designing door access control: readers, locks, door position, request-to-exit, panels, power supplies, fire alarm release.
- Reviewing compliance: NDAA Section 889 for federal work, life-safety egress rules, UL 294 listings, cybersecurity.

## Inputs to ask for (if missing)
1. Site plan with areas, operational objective per view (what must be seen and at what level of detail), lighting conditions (lux/IR needs).
2. Retention requirement (days), recording mode (continuous, motion, schedule), frame rate.
3. Federal funding/contract status (NDAA 889), owner VMS/ACS platform, integration with intrusion/visitor management.
4. Door schedule: door type, hardware, egress direction, fire rating, occupancy type, locking need (fail-safe/fail-secure).
5. Network: available switches/PoE, VLAN policy, bandwidth to remote sites.
6. Power availability and backup time (UPS/battery) for cameras and lock power.

## Method
### Step 1 - Define the objective per camera (IEC 62676-4 DORI)
| Objective | px/m | px/ft (approx.) |
|---|---|---|
| Detect | 25 | 8 |
| Observe | 62 | 19 |
| Recognize | 125 | 38 |
| Identify | 250 | 76 |
- License plate capture typically needs >= 130-150 px/m across the plate area and short shutter (vendor guidance), plus angle < 30 degrees.

### Step 2 - Field of view and pixel density
- Scene width at distance d: W = 2 x d x tan(HFOV/2).
- Pixel density PPF = horizontal pixels / W(ft); PPM = horizontal pixels / W(m).
- Required HFOV for a target density: W_req = H_px / PPF_target; HFOV = 2 x atan(W_req / (2d)).
- Mount height 8-12 ft (2.4-3.7 m) for faces (avoid steep downward angles > 15-20 degrees); 15-25 ft for overview/parking.
- Low light: use cameras with IR range covering the distance, or add white light; check WDR for entrances with backlight.

### Step 3 - Bandwidth and storage
- Bitrate guide (H.265, 15 fps, moderate activity): 1080p about 1.5-3 Mbps; 4 MP about 2.5-5 Mbps; 4K about 6-12 Mbps. H.264 roughly 1.5-2x higher. Night scenes with noise increase bitrate.
- Storage (TB) = cameras x bitrate(Mbps) x 3,600 x hours/day x days x duty factor / 8 / 1,000,000.
- Duty factor: continuous 1.0; motion-based 0.3-0.6 depending on activity.
- Retention guidance: 30 days common for commercial; 60-90 days for casinos, cannabis and some public agencies per their regulators; check the owner policy and any state rule before sizing.
- Use the 24-hour average bitrate measured on a pilot camera (day + night) for storage, and the peak bitrate for network links.
- Add RAID overhead (RAID 6 loses 2 disks per array) and 20% free space; plan failover recorder for N+1.
- Network: sum of camera streams per switch uplink (live view + recording + secondary stream) < 50-60% of uplink capacity.

### Step 4 - PoE and power
- Per camera class: fixed 4-13 W (802.3af), PTZ/heater 25-60 W (802.3at/bt). Switch budget = sum x 1.1-1.2.
- Backup: UPS on PoE switches and recorders; runtime per owner policy (e.g., 30-60 min) or generator.
- Distance limit 100 m (328 ft) on copper; use fiber + media converters/PoE extenders beyond.

### Step 5 - NDAA Section 889 and supply chain
- Section 889 of the FY2019 NDAA prohibits federal agencies from procuring, and contractors from using, covered telecommunications and video surveillance equipment produced by Hikvision, Dahua, Hytera, Huawei and ZTE (including subsidiaries/affiliates and OEM-relabeled products). FCC rules also restrict new equipment authorizations for these makers.
- Require written NDAA 889 compliance statements covering cameras, recorders and chipsets/SoCs where the owner policy demands; verify OEM relationships.
- Cybersecurity: change default passwords, disable unused services (UPnP, P2P cloud), VLAN isolation, firmware management, ONVIF profiles (S, G, T) for interoperability.

### Step 6 - Access control door design
- Typical door: reader (entry), electrified lock or strike, door position switch (DPS), request-to-exit (REX) device, controller/interface module, power supply.
- Reader protocol: prefer OSDP with Secure Channel (SIA OSDP, IEC 60839-11-5) over Wiegand (unencrypted, easily cloned/sniffed).
- Lock types: electric strike (fail-secure common for stairs/latching), electrified mortise/exit-device trim, electromagnetic lock (fail-safe only, strict code conditions).
- Lock current (typical, verify cut sheet): maglock 600 lb about 0.5 A at 12 V / 0.25 A at 24 V; strike 0.2-0.45 A at 24 V; electrified exit device latch retraction inrush up to 16 A at 24 V (needs dedicated power controller).

| Hardware | Fail mode | Typical use | Code notes |
|---|---|---|---|
| Electric strike | Fail-secure (usual) | Offices, stair doors with latching exit hardware | Free egress via mechanical lever/panic; fire-door listed strike on rated doors |
| Electrified mortise / exit-device trim | Fail-secure or fail-safe | Most doors, including fire doors | Lever always free from egress side |
| Electric latch retraction exit device | Fail-secure | Push-to-open, ADA openers | Inrush to 16 A; dedicated power controller |
| Electromagnetic lock | Fail-safe only | Glass/storefront where no other option | Sensor/door-hardware release, FA release, AHJ approval |
| Delayed-egress lock | Fail-safe on FA/power loss | Retail, healthcare | Signage, 15/30 s, sprinklered or detection |

- Power supply sizing: sum of continuous loads x 1.25; battery standby per owner/AHJ (e.g., 4 h) - Ah = total A x hours / 0.8.

### Step 7 - Life-safety egress rules (high level; confirm with adopted code and AHJ)
- Free egress must be maintained: mechanical egress from the inside without special knowledge (NFPA 101 7.2.1.5; IBC 1010.2).
- Sensor-released electrically locked egress doors (maglocks): require motion sensor release, manual release device with timed (30 s) unlock, release on loss of power and on fire alarm/sprinkler activation (NFPA 101 7.2.1.6.2; IBC 2021 1010.2.12 sensor release). Door-hardware release (lever/panic bar directly cuts lock power, unlocks on power loss, UL 294 listed) is the simpler path: NFPA 101 7.2.1.5 provisions / IBC 2021 1010.2.11.
- Delayed-egress locks: 15 s delay (30 s where the AHJ approves), irreversible release process started by a force of not more than 15 lbf held for not more than 3 s, only in permitted occupancies with sprinkler or detection (NFPA 101 7.2.1.6.1; IBC 2021 1010.2.13, renumbered 1010.2.12 in IBC 2024).
- Fire-rated doors must remain positive-latching; use fail-secure electrified hardware listed for fire doors.
- Access control equipment listed to UL 294; intrusion to UL 681/1076 where specified.

### Step 8 - Access control panel and credential sizing
- Controllers: count doors per controller (often 2-8 per board), plus inputs/outputs for alarm points (door forced, held open, tamper).
- Credentials: prefer high-frequency secure credentials (DESFire EV2/EV3, SEOS, mobile) over 125 kHz proximity (easily cloned).
- Database: cardholders, access levels, schedules; integrate with HR/ID for onboarding/offboarding.
- Cabling per door (typical): reader 6-8 conductor shielded 22 AWG (or Cat 6 for OSDP/PoE), lock 18 AWG 2-conductor (size for voltage drop), DPS 22 AWG 2-c, REX 22 AWG 4-c.

- Credential/technology comparison: 125 kHz prox (cloneable, avoid for new work); MIFARE Classic (broken crypto, avoid); DESFire EV2/EV3, SEOS, iCLASS SE (secure, AES); mobile BLE/NFC credentials; PIV/PIV-I/CAC for federal (FIPS 201, PACS per GSA APL).

### Step 9 - Lock power voltage drop
- V_drop = 2 x L(ft) x I x R(ohm/ft); 18 AWG Cu about 6.4 ohm/1,000 ft at 68 F (7.95 ohm/1,000 ft stranded at 75 C per NEC Chapter 9 Table 8 - use it for hot spaces). 16 AWG 4.0 / 14 AWG 2.5 ohm/1,000 ft at 68 F. Keep lock voltage within manufacturer tolerance (often +/-10%).
- Example: 0.5 A at 24 V over 250 ft of 18 AWG: 2 x 250 x 0.5 x 0.0064 = 1.6 V (6.7%) -> OK; at 12 V it would be 13% -> use 24 V or larger wire.

### Step 10 - Commissioning and acceptance
- Cameras: verify PPF on site with a test target or chart, day and night; check time sync (NTP), retention actually achieved after 7 days, failover recording.
- Doors: test each scenario (valid/invalid card, forced, held, REX, power loss, fire alarm release) and document with the AHJ where egress locking is used.

### Step 11 - Lens and sensor quick reference
| Lens (1/2.8 in sensor, typical) | HFOV | Width at 30 ft | PPF at 1080p (1,920 px) | PPF at 4 MP (2,688 px) |
|---|---|---|---|---|
| 2.8 mm | ~100 deg | 71.5 ft | 27 | 38 |
| 4 mm | ~80 deg | 50.3 ft | 38 | 53 |
| 6 mm | ~55 deg | 31.2 ft | 62 | 86 |
| 12 mm | ~28 deg | 15.0 ft | 128 | 179 |
- HFOV values vary by sensor size and maker - use the datasheet HFOV in the formula, not the focal length.
- Vertical check for faces: camera tilt <= 15-20 deg; horizontal pixels on a face (about 0.5 ft wide) = PPF x 0.5 -> 76 PPF gives about 38 px across the face.

### Step 12 - Network design for video
- Separate camera VLAN, no default gateway to the internet; recorder/VMS on a server VLAN; clients view through the VMS (not direct to cameras).
- Multicast for many simultaneous live viewers (IGMP snooping + querier); unicast is fine for recording.
- Uplinks: sum of recording streams + live view + substreams <= 50-60% of link capacity; 10 Gb uplinks for recorders above about 400 Mbps ingest.

## Checks & common mistakes
- Specifying "4 MP cameras everywhere" without checking pixel density at the target distance.
- Faces backlit at glass entrances; cameras mounted too high to identify.
- Storage computed at daytime bitrate only (night noise can double it).
- Maglocks on egress doors without code-required releases - life-safety violation.
- Fire alarm release not wired; fail-secure hardware on doors required to unlock on alarm (or vice versa on stair doors).
- Non-NDAA OEM cameras sold under a different brand on federally funded jobs.
- Wiegand readers on high-security doors; panels on the corporate VLAN with default credentials.
- Lock power supplies without fire-alarm release input or without battery supervision.
- REX motion sensor that unlocks a fail-secure door but no manual egress hardware.
- Retention promised (e.g., 30 days) but not verified after go-live with real bitrates.
- Camera time not synced; footage inadmissible or hard to correlate with access events.
- Lock wiring sized at 68 F resistance in hot attics or long outdoor gate runs; marginal strikes fail to retract.
- Delayed-egress or sensor-release doors installed without AHJ acceptance test documentation.
- PTZ heaters and IR illuminators not counted in the PoE budget (winter startup draws class maximum).
- Uplink sized for recording only; simultaneous live viewing during an incident saturates the link.

## Output template
```markdown
# Security Systems Design - <Site>
## Camera schedule
| Cam | Location | Objective (DORI) | Distance | Resolution | HFOV | PPF | Mount ht | Lighting |
## Recording & storage (bitrate, fps, mode, retention, TB raw/usable, recorders)
## Network & PoE (per switch load, uplink, UPS)
## NDAA 889 / cybersecurity statement
## Door schedule
| Door | Reader | Lock (FS/FSe) | DPS | REX | FA release | Code notes |
## Power supplies & battery standby
## Testing / acceptance (image quality, failover, door release on alarm)
```

## Standards referenced
IEC 62676-4 (video surveillance application guidelines, DORI), UL 2802 (camera image quality), ONVIF Profiles S/G/T, FY2019 NDAA Section 889 and FAR 52.204-25, FCC equipment authorization rules (covered list), UL 294 (access control), SIA OSDP / IEC 60839-11-5, NFPA 101 Section 7.2.1, IBC Section 1010, NFPA 72 (fire alarm interface), NFPA 80 (fire doors), NEC Article 725/722, IEEE 802.3af/at/bt.

## Worked example
Plant entrance gate: identify drivers at 30 ft; 4 MP camera (2,688 px horizontal).
- With 2.8 mm lens (HFOV 100 degrees): W = 2 x 30 x tan50 = 71.5 ft -> 38 PPF -> recognize only.
- Required W for identify (76 PPF): 2,688/76 = 35.4 ft -> HFOV = 2 x atan(35.4/60) = 61 degrees; better use a 32-degree varifocal setting: W = 17.2 ft -> 156 PPF (identify with margin, narrow lane only).
- Storage, 40 cameras x 4 Mbps x 24 h x 30 days, motion duty 0.5: 40 x 4 x 3,600 x 24 x 30 x 0.5 / 8 / 1e6 = 25.9 TB -> with 20% free space, 25.9/0.8 = 32.4 TB usable -> one recorder with 8 x 6 TB in RAID 6 (6 data disks = 36 TB usable) plus one failover recorder (N+1).
- Doors: 12 doors with 24 V strikes at 0.3 A + readers 0.12 A each = 12 x 0.42 = 5.0 A x 1.25 = 6.3 A -> 8 A supply; 4 h standby: 5.0 x 4 / 0.8 = 25 Ah -> 2 x 12 V 26 Ah in series.

### Worked example 2 - Parking lot switch, PoE and UPS
24 cameras on one PoE switch: 20 fixed 4 MP (8 W each, 802.3af) and 4 PTZ with heaters (45 W each, 802.3bt Class 5); each camera 4 Mbps main + 1.5 Mbps substream; switch own load 60 W; 30 min UPS runtime.
- PoE: 20 x 8 + 4 x 45 = 340 W x 1.2 = 408 W -> switch with >= 480 W PoE budget (check per-port Class 5 support).
- Uplink: 24 x 5.5 = 132 Mbps = 13% of a 1 Gb uplink -> OK, even with live viewing doubling the main streams.
- UPS: (340 + 60) W x 0.5 h / 0.9 inverter efficiency = 222 Wh usable -> select a UPS with >= 222 Wh at end of battery life (about 280 Wh nameplate at 0.8 aging).
- Distance: farthest PTZ 380 ft (116 m) > 100 m -> fiber to an outdoor PoE switch/extender at the pole.
