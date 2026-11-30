---
name: industrial-networks
description: Designs and troubleshoots industrial communication networks - EtherNet/IP, PROFINET, Modbus TCP/RTU, RS-485 fieldbus, ring topologies (DLR, MRP, RSTP), VLAN/IP plans, bandwidth and RPI loading, fiber link budgets and ISA/IEC 62443 zones and conduits. Use when asked to "design a plant network", "build an IP addressing plan", "calculate network load", "choose a ring protocol", "fiber loss budget", "segment OT network" or "troubleshoot dropped I/O connections".
---
# Industrial Networks

Task templates: [tasks/industrial-networks.md](../tasks/industrial-networks.md)

## When to use
- Designing the control network for a new line, plant or skid package (cell/area zones, uplinks, DMZ).
- Selecting protocol, topology and redundancy for I/O and drive networks.
- Building IP, VLAN and switch port plans; calculating bandwidth/packet load per device and per uplink.
- Fiber optic or copper link budgets and media selection between buildings or in high-EMI areas.
- Troubleshooting connection timeouts, I/O faults, broadcast storms or ring breaks.

## Inputs to ask for (if missing)
1. Device inventory per area: PLCs, remote I/O, drives, HMIs, robots, cameras, servers, with protocols.
2. Required update rates (RPI / cycle time) per device class and any motion/time-synchronized axes.
3. Physical layout and distances; environment (EMI, temperature, washdown, hazardous area).
4. Redundancy requirement and acceptable recovery time.
5. Existing IT/OT boundary, firewall, address ranges, remote access policy.
6. Switch platform preference (managed, IGMP snooping, QoS, PRP/HSR support).

## Method
### Step 1 - Topology and zoning
- Purdue/ISA-95 levels: L0-L1 devices and controllers, L2 area supervisory, L3 site operations, L3.5 industrial DMZ, L4-5 enterprise.
- Create cell/area zones (one per line or process unit); conduits between zones go through a firewall or Layer-3 switch with ACLs (ISA/IEC 62443-3-2 zone & conduit method; assign target security level SL-T per zone).
- Keep high-rate I/O traffic local to the cell; never route Class 1 I/O multicast across the plant backbone.

### Step 2 - Protocol selection notes
| Protocol | Physical | Typical use | Notes |
|---|---|---|---|
| EtherNet/IP (CIP) | Ethernet | Rockwell/Omron I/O, drives | Implicit I/O by RPI; multicast or unicast connections |
| PROFINET RT/IRT | Ethernet | Siemens I/O, drives | Device names; IRT needs IRT-capable switches |
| Modbus TCP | Ethernet | Meters, packages | Polled, no native security; port 502 |
| Modbus RTU | RS-485 | Meters, small drives | 32 unit loads per segment, up to about 4,000 ft (1,200 m) at low baud |
| OPC UA | Ethernet | SCADA/MES integration | Built-in security; use for L2-L3 |
| IO-Link | 3-wire point-to-point | Smart sensors | 20 m (65 ft) max per port |

### Step 3 - Bandwidth and packet load
- Packets per second (EtherNet/IP implicit connection, bidirectional): pps = 2 / RPI(s) per connection.
- Controller/adapter load: sum pps vs device rated capacity; keep below ~70-80% of the published CPU communication capacity (check vendor tool, e.g., throughput estimator).
- Bandwidth per connection = pps x frame size x 8 bits (frame 64-1,518 bytes plus 20 bytes preamble/IFG). Uplinks: sum all flows crossing, keep below 30-50% average utilization at 100 Mb/s or 1 Gb/s.
- Multicast: enable IGMP snooping and a querier per VLAN, or configure unicast connections, to stop flooding to every port.

### Step 4 - Redundancy and recovery
| Method | Topology | Typical recovery |
|---|---|---|
| RSTP (IEEE 802.1w) | Ring or mesh | Hundreds of ms to seconds depending on size |
| DLR (EtherNet/IP) | Single ring | About 3 ms for a 50-node ring (ODVA design target; confirm vendor data) |
| MRP (IEC 62439-2) | Ring | Profiles of 500 / 200 / 30 ms worst case (up to 50 switches) and 10 ms (up to 14 switches); check which profiles the switch supports |
| PRP / HSR (IEC 62439-3) | Dual LAN / ring | Zero (bumpless) |
- Recovery time must be shorter than the I/O connection timeout or I/O will fault on ring break. EtherNet/IP in Logix: timeout = 4 x RPI, with the multiplier raised so the timeout is never below 100 ms. PROFINET: watchdog = send clock x reduction ratio x data-hold factor (default 3 cycles).

### Step 5 - Addressing plan
- One subnet / VLAN per cell; reserve blocks: .1 gateway, .2-.19 switches, .20-.49 controllers, .50-.199 devices, .200-.249 HMI/engineering.
- Document MAC, IP, device name (PROFINET), firmware, switch port. Use DHCP option 82 or BOOTP only if the site standard requires it; static is common for I/O.
- Example VLAN plan for one line:

| VLAN | Use | Subnet | Notes |
|---|---|---|---|
| 10 | Line 1 control (PLC, I/O, drives) | 10.10.10.0/24 | IGMP snooping + querier, no routing of I/O multicast |
| 20 | Line 1 HMI/engineering | 10.10.20.0/24 | Routed to VLAN 10 via ACL (CIP/44818, 2222) |
| 30 | Video/vision | 10.10.30.0/24 | QoS lower than control |
| 99 | Switch management | 10.10.99.0/24 | SNMPv3/SSH only, from management hosts |

### Step 6 - Media and cabling
- Copper: industrial Cat 5e/6 shielded, max 100 m (328 ft) channel; M12 D-coded (100 Mb) or X-coded (1/10 Gb) connectors in harsh areas; keep 12 in (300 mm) or more from power wiring, cross at 90 degrees.
- Fiber loss budget: total loss = L(km) x attenuation + connector pairs x 0.75 dB + splices x 0.3 dB (TIA-568.3-D maximum allowances). Compare with the application's maximum channel insertion loss (IEEE 802.3), or with transceiver power budget (Tx min - Rx sensitivity) minus about 3 dB margin.
- TIA-568.3-D maximum cable attenuation: multimode OM3/OM4/OM5 3.0 dB/km at 850 nm and 1.5 dB/km at 1300 nm (was 3.5 dB/km at 850 nm in 568-C.3); single-mode inside plant 1.0 dB/km, outside plant and indoor-outdoor 0.5 dB/km at 1310/1550 nm.

### Step 7 - Troubleshooting sequence
1. Physical: port LEDs, CRC/FCS error counters, duplex mismatch, cable test.
2. Topology: ring status, loop detection, spanning-tree changes.
3. Traffic: switch port utilization, multicast flooding, broadcast rate.
4. Device: connection timeouts, RPI too fast for adapter capacity, duplicate IP (ARP conflicts).
5. Capture with port mirroring and a protocol analyzer at the controller port.

### Step 8 - Switch selection checklist
- Managed, industrial-rated (temperature -40 to 158 F / -40 to 70 C where needed, DIN rail, 24 VDC redundant inputs).
- Features: IGMP snooping + querier, VLANs (802.1Q), QoS (DSCP/802.1p for CIP/PROFINET priority), port mirroring, SNMPv3, RSTP/DLR/MRP support, port security, syslog.
- Uplink ports: 1 Gb SFP for fiber; spare ports 20%.
- Power: switch on UPS-backed 24 VDC; alarm relay contact wired to PLC.

### Step 9 - Serial (RS-485) design rules
- Daisy-chain topology only; stubs as short as possible (< 1-3 ft / 0.3-1 m at higher baud).
- 120 ohm termination at both ends; bias resistors at one point; shielded twisted pair with drain bonded at one end (or per manufacturer).
- Baud vs distance: 9,600-19,200 bps to about 4,000 ft (1,200 m); higher baud reduces distance.
- Unique node addresses; one master per Modbus RTU segment.

### Step 10 - Security baseline (IEC 62443-3-3 foundational requirements)
- Asset inventory and network diagram kept current; default passwords changed; unused ports disabled.
- Firewalls between zones with allow-list rules (protocol, source, destination); no dual-homed PCs bridging IT and OT.
- Remote access through DMZ jump server with MFA; logging to central SIEM where available.

### Step 11 - Reference limits
| Item | Limit |
|---|---|
| Copper channel (100BASE-TX / 1000BASE-T) | 100 m (328 ft) incl. cords |
| 100BASE-FX over multimode (1300 nm) | 2 km |
| 1000BASE-SX | 550 m on OM2/OM3/OM4 (IEEE 802.3 reach) |
| 10GBASE-SR | 300 m OM3 (2.6 dB channel loss), 400 m OM4 (2.9 dB) |
| 10GBASE-LR | 10 km single-mode, 6.2 dB channel insertion loss |
| RS-485 segment | 32 unit loads, about 4,000 ft (1,200 m) at <= 100 kbps |
| IO-Link port cable | 20 m (65 ft) |
| PROFIBUS DP (RS-485) | 1,200 m at 93.75 kbps; 100 m at 12 Mbps; 32 stations per segment |

### Step 12 - Time synchronization
- NTP for SCADA/historian (ms accuracy); IEEE 1588 PTP (sub-microsecond) for motion, CIP Sync and substation SOE; switches must be PTP transparent/boundary clocks to hold accuracy across hops.
- One authoritative OT time source (GPS-disciplined) per site; never sync OT directly from internet NTP.

### Step 13 - Commissioning checklist
- Verify every port speed/duplex and VLAN against the plan; save switch configs to the project archive.
- Pull a ring cable under load and record recovery time and any I/O faults; repeat at each ring segment.
- Baseline per-port utilization, multicast group table and error counters at handover for later comparison.

## Checks & common mistakes
- Unmanaged switches on EtherNet/IP multicast networks -> I/O flooding to HMIs and cameras.
- Flat plant network (one /16) with IT and OT mixed; no firewall between zones.
- Ring recovery slower than I/O timeout -> line trips on every ring break.
- RS-485 without termination at both ends, or star wired, or shield grounded at both ends causing ground loops.
- Cameras or historians on the same VLAN as drives.
- No spare fiber strands; budget computed without connector/splice losses.
- RPI set faster than the process needs (e.g., 2 ms for a temperature module) - wastes adapter capacity.
- Using 3.5 dB/km at 850 nm when verifying a link at 1300 nm (or vice versa) - attenuation is wavelength-specific.
- Ring timeout analysis done with 4 x RPI only, ignoring the 100 ms Logix minimum (or the actual multiplier in the project).
- Mixing ring protocols (RSTP plus DLR or MRP) on the same physical ring without vendor guidance.
- PLCs reachable from corporate network without a DMZ; engineering laptops plugged directly into cell switches with Wi-Fi active.
- Duplicate IP addresses from replaced devices with factory default settings (192.168.1.x).

## Output template
```markdown
# Industrial Network Design - <Plant/Line>
## Zone & conduit diagram summary (levels, firewalls, DMZ, SL-T per zone)
## Device inventory
| Zone | Device | Protocol | RPI/cycle | Connections | pps |
## Load check
| Device/uplink | Load | Capacity | % used | Status |
## Redundancy (method, recovery time vs I/O timeout)
## VLAN / IP plan
| VLAN | Zone | Subnet | Gateway | Range use |
## Media & link budgets
## Troubleshooting / commissioning tests
## Open items
```

## Standards referenced
ISA/IEC 62443-2-1, -3-2, -3-3; ISA-95 / IEC 62264; IEEE 802.1D/802.1w/802.1Q; IEC 61158 / IEC 61784 (fieldbus profiles, PROFINET); ODVA EtherNet/IP specification; IEC 62439-2/-3 (MRP, PRP/HSR); TIA-1005 (industrial premises cabling); TIA-568.2/568.3; TIA/EIA-485.

## Worked example
Packaging line: 1 PLC, 12 remote I/O adapters at RPI 10 ms, 8 drives at 20 ms, 2 HMIs, 1 vision camera.
- pps: adapters 12 x 2/0.010 = 2,400; drives 8 x 2/0.020 = 800; HMI/messaging about 300 -> total 3,500 pps. If the controller comm module is rated 10,000 pps for I/O -> 35% loaded, OK.
- Bandwidth: 3,500 pps x (100 + 20 bytes) x 8 = 3.4 Mb/s on a 100 Mb/s port = 3.4% -> OK.
- Redundancy: DLR ring of 21 nodes, recovery about 3 ms vs. I/O timeout max(4 x 10 ms, 100 ms) = 100 ms -> ring break will not fault I/O (an RSTP ring with several-hundred-ms convergence would).
- Camera streams 25 Mb/s -> place on its own VLAN; conduit to L3 through Layer-3 switch ACL.
- Fiber to the MCC room 450 m OM4 for 100BASE-FX (1300 nm): 0.45 x 1.5 = 0.68 dB + 2 connector pairs x 0.75 = 1.5 dB -> 2.2 dB, + 3 dB margin = 5.2 dB vs. 100BASE-FX power budget about 11 dB -> OK. If upgraded to 1000BASE-SX (850 nm): 0.45 x 3.0 + 1.5 = 2.85 dB, within the 550 m reach -> OK.

### Worked example 2 - Modbus RTU meter trunk
24 power meters on one RS-485 trunk at 19,200 baud, 8E1; each meter polled twice per cycle (40 registers each); meter turnaround 20 ms.
- Frame: request 8 bytes + response 5 + 80 = 85 bytes -> 93 bytes x 11 bits / 19,200 = 53.3 ms; inter-frame gaps 2 x 3.5 x 11 / 19,200 = 4.0 ms; + 20 ms turnaround = 77 ms per poll.
- Cycle: 24 meters x 2 polls x 77 ms = 3.7 s -> OK for 15-min energy data and 5 s demand display; 50% retry allowance -> 5.6 s.
- Loading: 24 meters + master = 25 unit loads <= 32 -> OK without repeater; terminate 120 ohm at both ends, bias at master only.
- If a 1 s update were required, split into 4 trunks or move to Modbus TCP gateways.
