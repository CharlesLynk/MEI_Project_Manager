# Industrial Networks - task templates

Method and reference data: [topics/industrial-networks.md](../topics/industrial-networks.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Design a plant control network
- ID: `design-plant-control-network`
- Use when: New plant or line network design.
- Request: Design the industrial network for [PLANT/LINE] with areas [LIST], devices per area [PLCs, I/O, DRIVES, HMIs, CAMERAS, SERVERS], protocols [ETHERNET/IP, PROFINET, MODBUS TCP], distances [LAYOUT], redundancy need [REQUIREMENT].
- Deliver: topology (Purdue levels, cell/area zones, DMZ), switch list per area, redundancy method, VLAN/IP plan, and media selection.

## Calculate EtherNet/IP connection and packet load
- ID: `calculate-ethernet-ip-connection-packet`
- Use when: Checking controller and adapter capacity.
- Request: Calculate network load for an EtherNet/IP system: controller [MODEL/CAPACITY PPS], connections [LIST: DEVICE, RPI, CONNECTION TYPE, SIZE BYTES].
- Deliver: packets per second per device and total, % of controller/adapter capacity, bandwidth per link, multicast vs unicast notes, and RPI changes needed to stay below 70-80% loading.

## Create an IP and VLAN addressing plan
- ID: `create-ip-vlan-addressing-plan`
- Use when: Organizing addresses before commissioning.
- Request: Create an IP/VLAN plan for [SITE] with zones [LIST], device counts per zone [COUNTS], existing corporate ranges to avoid [RANGES], growth [PERCENT].
- Deliver: VLAN table (ID, name, subnet, gateway, purpose), address allocation blocks per device type, naming convention, and a device address register template.

## Choose a ring redundancy protocol
- ID: `choose-ring-redundancy-protocol`
- Use when: Selecting DLR, MRP, RSTP or PRP.
- Request: Choose a redundancy method for [APPLICATION] with [NUMBER] nodes, protocol [ETHERNET/IP/PROFINET/MIXED], I/O connection timeout [MS OR RPI x MULTIPLIER], equipment constraints [SWITCHES/DEVICES].
- Deliver: comparison table (RSTP, DLR, MRP, PRP/HSR) with recovery time, cost, complexity, compatibility; recommendation; and verification test plan.

## Calculate a fiber optic loss budget
- ID: `calculate-fiber-optic-loss-budget`
- Use when: Linking buildings or MCC rooms.
- Request: Calculate the fiber loss budget for a link of [LENGTH] using [OM3/OM4/OS2] at [WAVELENGTH], [NUMBER] connector pairs, [NUMBER] splices, transceiver [TX POWER MIN, RX SENSITIVITY OR BUDGET].
- Deliver: loss calculation table per TIA-568.3 allowances, margin vs. transceiver budget, pass/fail, and acceptance test limits for OLTS.

## Troubleshoot intermittent I/O connection faults
- ID: `troubleshoot-intermittent-i-o-connection`
- Use when: Line trips with connection timeout faults.
- Request: Troubleshoot intermittent I/O faults: symptoms [FAULT CODES, FREQUENCY, AFFECTED DEVICES], topology [DESCRIPTION], switches [MANAGED/UNMANAGED, FEATURES], recent changes [CHANGES], counters available [CRC ERRORS, PORT STATS].
- Deliver: ranked causes (physical layer, duplex mismatch, multicast flooding, RPI overload, ring reconfiguration, duplicate IP, EMI), diagnostic steps and tools, and fixes.

## Design an RS-485 Modbus RTU network
- ID: `design-rs-485-modbus-rtu`
- Use when: Connecting meters or small drives serially.
- Request: Design a Modbus RTU RS-485 network for [NUMBER] devices [DEVICE TYPES] over [ROUTE LENGTH], baud [BAUD], master [DEVICE].
- Deliver: daisy-chain layout, termination and bias locations, cable spec and shield grounding, addressing table, expected poll cycle time, and commissioning checklist.

## Segment OT from IT (IEC 62443 zones/conduits)
- ID: `segment-ot-from-it-iec`
- Use when: Security assessment or new segmentation.
- Request: Segment this OT network [DESCRIBE CURRENT FLAT NETWORK, ASSETS, IT CONNECTIONS, VENDOR ACCESS] per ISA/IEC 62443-3-2.
- Deliver: proposed zones with target SL-T, conduits and permitted flows (source, destination, protocol/port), firewall/DMZ placement, migration steps with minimal downtime, and residual risk list.

## Select industrial Ethernet switches
- ID: `select-industrial-ethernet-switches`
- Use when: Writing a switch requirement.
- Request: Select industrial switches for [AREA/APPLICATION]: port counts [COPPER/FIBER], environment [TEMPERATURE, VIBRATION, HAZARDOUS AREA], protocols [ETHERNET/IP/PROFINET], redundancy [DLR/MRP/RSTP], PoE needs [W], management features required.
- Deliver: requirement table, configuration baseline (IGMP snooping/querier, VLANs, QoS, SNMPv3, port security), and spare philosophy.

## Write a network configuration baseline
- ID: `write-network-configuration-baseline`
- Use when: Standardizing switch configuration.
- Request: Write a configuration baseline for managed industrial switches on [PLATFORM] in [ZONE TYPE]: management VLAN, IGMP snooping + querier, QoS for [PROTOCOL], STP/ring settings, port security, unused port shutdown, logging, NTP, SNMPv3, backups.
- Deliver: checklist with recommended settings and rationale, plus a verification test list.

## Plan PROFINET device naming and topology
- ID: `plan-profinet-device-naming-topology`
- Use when: Commissioning a Siemens-based line.
- Request: Plan a PROFINET network for [NUMBER] devices [LIST] with RT or IRT [REQUIREMENT], update times [MS], topology [LINE/RING/STAR], MRP need [Y/N].
- Deliver: device name list, IP plan, topology/neighbor table for automatic device replacement, update time and watchdog settings, switch requirements, and diagnostic approach.

## Estimate network bill of materials
- ID: `est-network-bill-materials`
- Use when: Budget for a network build.
- Request: Estimate a network BOM for [AREAS/DEVICE COUNT]: switches, fiber/copper cable lengths [ROUTES], patch panels, enclosures, media converters, firewalls, spares 20%.
- Deliver: itemized BOM table with quantities and budget unit costs (state assumptions), labor hours, and total range.

## Review a network drawing
- ID: `review-network-drawing`
- Use when: Checking an integrator design.
- Request: Review this network design [DESCRIBE OR PASTE DIAGRAM DETAILS: SWITCHES, LINKS, VLANs, IP, FIREWALLS]. Check: single points of failure, redundancy vs. I/O timeout, multicast handling, segmentation, addressing conflicts, cable lengths/media, documentation completeness.
- Deliver: findings table (issue, risk, recommendation) and a priority list.

## Explain the network design to plant management
- ID: `explain-network-design-plant-management`
- Use when: Justifying segmentation and redundancy cost.
- Request: Explain the proposed industrial network upgrade for [PLANT] to [AUDIENCE]: current problems [LIST], proposed changes (segmentation, redundancy, monitoring), cost [VALUE], downtime impact.
- Deliver: plain-language one-pager with business risks avoided, simple before/after text diagram, and phased implementation summary.

## Create a network commissioning checklist
- ID: `create-network-commissioning-checklist`
- Use when: Before handing over a new network.
- Request: Create a commissioning checklist for an industrial network with [SWITCH COUNT], [RING TYPE], [FIREWALLS], [FIBER LINKS].
- Deliver: tests for cable certification, port configuration, VLAN/routing, ring break and recovery time measurement, IGMP behavior, firewall rule verification, backup of configurations, and documentation handover, with pass criteria.

## Size uplink bandwidth for video and data
- ID: `size-uplink-bandwidth-video-data`
- Use when: Mixing cameras, historians and control traffic.
- Request: Size uplinks for [AREA] carrying control traffic [PPS/MBPS], cameras [NUMBER x MBPS], historian/OPC UA [MBPS], other [MBPS].
- Deliver: per-uplink utilization at 100 Mb/1 Gb/10 Gb, recommended speed, QoS priority scheme, and VLAN separation recommendations.

## Design wireless for mobile equipment / AGVs
- ID: `design-wireless-mobile-equipment-agvs`
- Use when: Industrial Wi-Fi or private LTE/5G.
- Request: Design wireless connectivity for [APPLICATION: AGVs, HANDHELDS, CRANES] in [AREA SIZE/ENVIRONMENT] with latency [MS] and roaming needs. Options [INDUSTRIAL WI-FI, PRIVATE LTE/5G].
- Deliver: technology comparison, AP/radio count estimate method, roaming and QoS design, security (WPA3-Enterprise/segmentation), and site survey requirements.

## Plan an OPC UA integration layer
- ID: `plan-opc-ua-integration-layer`
- Use when: Connecting PLCs to MES/cloud.
- Request: Plan an OPC UA integration between [PLCs/SYSTEMS] and [MES/HISTORIAN/CLOUD]. Data points [COUNT], update rates, security policy.
- Deliver: architecture (servers/gateways, DMZ placement), namespace/information model approach, security mode and certificate management, performance estimate, and test plan.

## Generate a device address register spreadsheet
- ID: `generate-device-address-register-spreadsheet`
- Use when: Keeping as-built network records.
- Request: Generate a device register for [SITE] from these devices [PASTE LIST].
- Deliver: a spreadsheet-ready table (zone, VLAN, device name, type, vendor/model, firmware, IP, MAC, switch, port, location, protocol, RPI/update time, owner) with formulas or validation rules for duplicate IP detection described in text.

## Investigate a broadcast storm or network loop
- ID: `investigate-broadcast-storm-or-network`
- Use when: Network suddenly saturated.
- Request: Investigate a network outage: symptoms [ALL DEVICES DROPPED, HIGH CPU ON SWITCHES, LEDs], topology [DESCRIPTION], recent work [CHANGES], STP/ring configuration [SETTINGS].
- Deliver: likely causes (loop, misconfigured ring, unmanaged switch bridging), immediate containment steps, root-cause checks, and preventive configuration (BPDU guard, loop detection, storm control).
