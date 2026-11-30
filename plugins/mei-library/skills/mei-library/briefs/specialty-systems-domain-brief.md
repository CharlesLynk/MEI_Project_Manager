---
name: specialty-systems-domain-brief
description: Working brief for systems adjacent to MEI's Electrical and I&C disciplines - building automation (BAS/BACnet), data centers and IT power, telecom and structured cabling, CCTV and access control. Deliverable types, critical inputs, calculation types, sanity-check ranges, unit traps and governing documents. Load when a task touches one of these interfaces.
---
# Specialty systems domain brief

Adds to the shared engineering rules (`mei-engineering-rules`). These are interface topics for MEI, not treatment-plant control standards. The source material was written against NEC 2023.

Topic skills: `building-automation`, `data-centers-it`, `telecom-structured-cabling`, `cctv-access-control`.

- Deliverable types: rack/UPS power design, cabling design, security-system layout, network architecture, a specification.
- Critical inputs: voltage; communication protocols; environment; redundancy/availability target (e.g. Uptime Tier); cybersecurity zone requirements; owner standards.
- Calculate with code execution: UPS and battery sizing (IEEE 485 lead-acid, IEEE 1115 Ni-Cd, IEEE 1679/1679.1 Li-ion); data center kW per rack and PUE; network bandwidth; camera storage (bitrate × days).
- Sanity ranges:
  - UPS loading 50–80%.
  - Rack densities 5–15 kW typical; 30 kW+ needs liquid cooling or containment.
  - Copper Ethernet channel max 100 m (TIA-568).
- Unit traps: VA vs W (UPS rated in both; PF 0.9–1.0); kW vs tons of cooling (1 ton = 3.517 kW); BTU/h = W × 3.412.
- Documents: NEC Art. 645 (IT equipment), 708 (COPS), 725 (Class 1/2/3 circuits), 760, 770, 800–840 (communications); NFPA 75 and 76; ANSI/TIA-568, 569, 606, 607 and 942 (data centers); BICSI TDMM; Uptime Institute Tier Standard; ASHRAE TC 9.9 thermal guidelines; ASHRAE 135 (BACnet); UL 294 (access control); UL 2050; NFPA 731; NDAA Section 889 camera restrictions.
- Often paired: `generators-ups`, `power-quality`, `dc-battery-banks`, `industrial-networks`.
