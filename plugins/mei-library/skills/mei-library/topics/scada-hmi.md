---
name: scada-hmi
description: Designs and reviews SCADA and HMI systems - architecture and redundancy, tag/point counts and polling budgets, historian storage, ISA-101 high-performance graphics, ISA-18.2 alarm rationalization and KPIs, and IEC 62443 security for supervisory layers. Use when asked to "design a SCADA system", "estimate tag count", "size a historian", "rationalize alarms", "design HMI screens", "build an alarm philosophy" or "calculate RTU polling time".
---
# SCADA & HMI

Task templates: [tasks/scada-hmi.md](../tasks/scada-hmi.md)

## When to use
- Defining a supervisory system for a plant, water/wastewater utility, pipeline, solar/BESS site or building campus.
- Estimating tag count, licensing, server sizing, historian storage and communications polling time.
- Designing HMI screen hierarchy and style guide per ISA-101 (high-performance HMI).
- Writing an alarm philosophy, rationalizing alarms, or analyzing alarm floods per ISA-18.2.
- Reviewing remote access, redundancy and cybersecurity zoning of the SCADA layer.

## Inputs to ask for (if missing)
1. Number of sites/controllers, PLC/RTU platforms and protocols (EtherNet/IP, Modbus TCP/RTU, DNP3, OPC UA, IEC 61850).
2. I/O or point list per site, or a typical site template x quantity.
3. Communications media and bandwidth (fiber, licensed/unlicensed radio, cellular, satellite) and latency.
4. Operator positions, number of operators per shift, control room layout.
5. Data retention requirement (years), sample rates, regulatory reporting (EPA, NERC CIP, FDA 21 CFR Part 11).
6. Availability target: redundant servers, hot standby, disaster recovery site.
7. Existing alarm logs (for KPIs) and existing graphics standards.

## Method
### Step 1 - Architecture
- Levels (Purdue model): L0 field devices, L1 controllers, L2 supervisory HMI/SCADA, L3 site operations/historian, L3.5 DMZ, L4 enterprise.
- Redundancy options: hot-standby SCADA server pair; redundant I/O server/drivers; dual networks; historian store-and-forward at the edge so comm outages do not lose data.
- Thin clients / web clients for viewing; engineering workstation isolated and controlled.

### Step 2 - Tag count
Typical tags per device (screening, includes status, commands, alarms, diagnostics):

| Device | Tags (typ.) |
|---|---|
| Motor FVNR | 8-12 |
| VFD on network | 15-30 |
| On/off valve | 6-8 |
| Analog transmitter | 5-8 (PV, alarm limits, quality) |
| PID loop | 10-15 |
| Power meter | 20-60 |

- Total tags = sum x 1.25 growth; check licensing tiers (many products license by tag or I/O count).

### Step 3 - Polling / communications budget
- Serial (Modbus RTU / DNP3): time per poll t = (request bytes + response bytes) x 11 bits / baud + turnaround/latency.
- Example: 9,600 baud, 125 registers (250 data bytes + 5 overhead = 255 bytes), request 8 bytes -> (263 x 11)/9600 = 0.30 s + 0.1 s turnaround = 0.40 s per poll.
- Cycle time = sum of polls for all RTUs on the channel; must meet the required update rate (e.g., 5-60 s for utility telemetry). Use report-by-exception (DNP3 unsolicited) to reduce traffic over radio/cellular.
- Ethernet: check controller connection count and requested packet interval loading.
- Modbus RTU framing facts: 11 bits per character (start + 8 data + parity + stop, or 2 stop bits with no parity); frames separated by >= 3.5 character times (fixed 1.75 ms above 19,200 baud); one read (FC03/FC04) returns at most 125 registers; response = 5 overhead bytes + 2 per register.
- Group contiguous registers in the PLC/RTU map so one poll covers them; scattered maps multiply polls.
- DNP3: use class 0 integrity poll at startup/hourly, class 1/2/3 event polls or unsolicited reporting in between; time-stamped events survive comm outages (SOE quality). Use DNP3 Secure Authentication (IEEE 1815 SAv5/SAv6) or a VPN on public/cellular media.

### Step 4 - Historian sizing
- Raw storage (no compression) = tags x samples/s x bytes/sample x seconds stored.
- Bytes/sample: 8-16 typical including timestamp and quality. Swinging-door/deadband compression gives 5:1 to 20:1 on process data (estimate, verify per product).
- Size disk with RAID and 2x headroom; plan tiering (hot 1 year, archive 7+ years) per retention policy.

### Step 5 - HMI design per ISA-101
- Display hierarchy: Level 1 overview (whole area, KPIs, alarm counts), Level 2 unit control, Level 3 detail/equipment, Level 4 diagnostics/faceplates.
- High-performance style: gray/neutral background, equipment in muted tones, color reserved for abnormal conditions and alarms; trends embedded with normal operating ranges shown; analog indicators with limits instead of bare numbers.
- Alarm colors used for nothing else; redundant coding (shape + text + color) for color-vision deficiency.
- Navigation: any point reachable in <= 3 clicks; consistent faceplates per device type; confirmations for commands that start/stop equipment.

### Step 6 - Alarm management per ISA-18.2
- Lifecycle: philosophy -> identification -> rationalization -> design -> implementation -> operation -> maintenance -> monitoring/assessment -> MOC -> audit.
- Rationalization per alarm: cause, consequence, operator action, time to respond, priority, setpoint, deadband, on/off delay.
- Priority from consequence severity x time to respond; typical distribution about 80% low / 15% medium / 5% high.
- Performance targets (ISA-18.2 guidance per operator console): about 150 alarms/day "very likely acceptable", about 300/day "maximum manageable"; about 6/hour average (12 max); flood = more than 10 alarms in 10 minutes, target < 1% of time in flood; top-10 most frequent alarms < 1-5% of total; stale alarms (active > 24 h) < 5.
- Fixes: deadband, delay timers, state-based suppression (equipment off), first-out, eliminate duplicate alarms from PLC and SCADA.
- Full ISA-18.2 KPI set (per operator position, >= 30 days of data):

| Metric | Very likely acceptable | Maximum manageable |
|---|---|---|
| Annunciated alarms per day | ~150 | ~300 |
| Alarms per hour (average) | ~6 | ~12 |
| Alarms per 10 min (average) | ~1 | ~2 |
| % of 10-min periods with > 10 alarms (flood) | < ~1% | - |
| Maximum alarms in a 10-min period | <= 10 | - |
| Top-10 most frequent alarms, % of total | ~1-5% max | - |
| Chattering and fleeting alarms | Zero (act on them immediately) | - |
| Stale alarms | < 5 present on any day | - |
| Priority distribution (3 priorities) | ~80% low / ~15% medium / ~5% high | - |
| Unauthorized suppression / attribute changes | Zero | - |
- Flood starts when > 10 alarms in 10 min and ends when the rate drops below 5 in 10 min (ISA-18.2 definition).

Priority matrix (example philosophy - set your own consequence classes):
| Time to respond / Consequence | Minor | Major | Severe |
|---|---|---|---|
| > 30 min | No alarm (alert/log) | Low | Low |
| 10-30 min | Low | Medium | Medium |
| 3-10 min | Medium | High | High |
| < 3 min | High | High | Redesign (consider automatic trip/SIS) |

### Step 7 - Cybersecurity (supervisory layer)
- Zones and conduits per ISA/IEC 62443-3-2; target security level SL-T per zone; DMZ between OT and IT; no direct inbound from internet.
- Remote access via jump host with MFA and session recording; vendor accounts time-limited.
- Patch and backup plan; tested restore of SCADA servers and PLC programs.
- Utilities: check NERC CIP applicability for BES assets.

### Step 8 - Server and hardware sizing
- Start from vendor sizing guides; screening: one SCADA server pair per about 50,000-100,000 tags, separate historian, separate engineering workstation, domain controller in the OT domain (not corporate).
- Virtualization: two hosts with N+1 capacity, shared or replicated storage; keep the PLC engineering software on a controlled VM image.
- Clients: per operator position 2-4 monitors (overview + working displays); large overview wall only if it shows Level 1 information.

### Step 9 - Tag naming and data model
- Use ISA-5.1-based tag names (e.g., AREA-FIT-101.PV) and consistent attribute suffixes (.PV, .SP, .OUT, .MODE, .ALM_HI).
- Build reusable templates/UDTs per device type matching PLC objects; one faceplate per template.
- Engineering units and ranges come from the instrument index; never hard-code scaling in graphics.

### Step 10 - Testing and turnover
- FAT/SAT with simulated or live I/O: every graphic object, command, alarm, trend and report.
- Failover tests: kill primary server, network path, comm driver; record switchover time and data gaps.
- Alarm response manual (per alarm: cause, consequence, action), operator training, backup/restore procedure, as-built tag database export.

### Step 11 - Historian and trend configuration
| Signal type | Typical scan / storage | Compression deadband (start point) |
|---|---|---|
| Flow, pressure (fast loops) | 1 s scan | 0.25-0.5% of span |
| Level, temperature | 5-10 s scan | 0.5-1% of span |
| Energy totalizers, meters | 15 min interval (no compression) | Store as-is |
| Discrete status/alarms | On change (event) | None |
| Analyzer, lab values | On change | None |
- Exception (device) deadband should be about half of the compression deadband; never compress regulatory or custody-transfer data beyond what the regulation allows.
- Timestamp at the source (PLC/RTU) when sequence of events matters; synchronize all clocks to NTP (ms-level) or PTP/IRIG-B (substations, SOE < 1 ms).

### Step 12 - Remote and mobile access rules
- Read-only web/mobile views from L3.5 replicated data; no control from personal devices unless the philosophy explicitly allows it with MFA and audit.
- Vendor remote sessions: on-request enablement, time-boxed, recorded, through the DMZ jump host.

## Checks & common mistakes
- Screens built as P&ID replicas full of bright colors and animation - alarms get lost.
- Alarming every analog limit by default "because it is free" -> alarm floods.
- Historian sampling every tag at 1 s with no deadband -> storage blow-up; or too coarse, losing transients.
- Polling cycle not calculated for radio links; data stale beyond what operators assume.
- Single SCADA server, no tested backup, domain-joined to corporate IT.
- Time sync missing (NTP/PTP) - sequence-of-events unreliable.
- Alarm KPIs computed per plant instead of per operator console - hides overloaded positions.
- High priority used for > 5% of alarms; operators stop trusting priority.
- Modbus maps polled register-by-register; cycle time grows tenfold.
- Shelving without time limit or audit trail; alarms silently shelved for months.
- Same color used for alarm and running status (red = running in legacy power plants) - conflicts with ISA-101 style.
- Historian on the same server as the SCADA I/O drivers; heavy queries degrade control-room response.

## Output template
```markdown
# SCADA / HMI Design Basis - <Facility>
## Architecture (levels, servers, redundancy, network zones)
## Tag count
| Area | Devices | Tags | Growth 25% | Total |
## Communications budget
| Channel | Media/baud | RTUs | Poll time | Cycle time | Required |
## Historian sizing (tags, rate, compression, retention, storage)
## HMI hierarchy & style guide summary (ISA-101)
## Alarm philosophy summary & KPI targets (ISA-18.2)
## Security (zones/conduits, remote access, backups)
## Open items
```

## Standards referenced
ANSI/ISA-101.01 (HMI), ANSI/ISA-18.2 / IEC 62682 (alarm management), ISA/IEC 62443 series, ISA-5.1, IEEE 1815 (DNP3), IEC 61850, OPC UA (IEC 62541), NERC CIP, FDA 21 CFR Part 11 (where applicable), EEMUA 191 (alarm guidance).

## Worked example
Water utility: 30 lift stations over licensed radio at 9,600 baud, each ~120 registers; required update 60 s.
- Poll time per station (Step 3): about 0.40 s; with 2 polls per station (status + analog) = 0.8 s; 30 stations = 24 s cycle -> meets 60 s; add 50% retries margin = 36 s, still OK.
- Tags: 30 stations x (2 pumps x 25 + wet well level 6 + flow 6 + power meter 20 + site 20) = 30 x 102 = 3,060 x 1.25 = 3,825 -> 5,000-tag license tier.
- Historian: 3,825 tags at 1 sample/10 s x 12 bytes = 4.6 kB/s -> 145 GB/year raw; with 10:1 compression about 15 GB/year; 10-year retention 150 GB -> 500 GB RAID-1 volume.
- Alarm check from last month log: 410 alarms/day per operator (above 300 maximum manageable); top-10 alarms = 62% of total -> rationalize the top-10 first (deadbands on wet-well level, delay on comm-fail).

### Worked example 2 - Alarm KPI audit of a process console
30-day log, one console: 7,200 annunciated alarms; 1,800 high, 2,400 medium, 3,000 low; 52 of the 4,320 ten-minute periods had > 10 alarms.
- Rate: 7,200 / 30 = 240/day (between ~150 acceptable and ~300 maximum manageable); 240 / 24 = 10/hour average (above ~6, below ~12).
- Flood: 52 / 4,320 = 1.2% of periods -> exceeds the < 1% target; examine the 52 events for common initiators (pump trips, power dips) and add state-based suppression.
- Priority: 1,800 / 7,200 = 25% high vs ~5% target -> re-rationalize priorities with the consequence x time-to-respond matrix.
- Target after rationalization: < 150/day, high <= 5%, flood periods < 1%.
