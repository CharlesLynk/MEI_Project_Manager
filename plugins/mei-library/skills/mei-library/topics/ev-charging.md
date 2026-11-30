---
name: ev-charging
description: Plans and designs electric vehicle charging infrastructure — Level 1/2 and DC fast charging, port count and power from duty cycle, NEC 625 branch/feeder sizing, 220.57 load calculations, energy management systems (625.42), service/transformer upgrades, demand-charge impact, fleet depot charging, NEVI (23 CFR 680) requirements, connectors (J1772, CCS1, SAE J3400/NACS) and OCPP networking. Use when asked to "design EV chargers", "how many chargers do we need", "size the service for EV charging", "load management for EVSE", "fleet depot charging plan", "NEVI compliance" or "DC fast charger demand charges".
---
# EV Charging Infrastructure

Task templates: [tasks/ev-charging.md](../tasks/ev-charging.md)

## When to use
- Workplace, multifamily, retail, public corridor (NEVI) and fleet depot charging projects.
- Determining port count, charger power level and charging schedule from vehicle duty cycles.
- Electrical design: branch circuits, feeders, panels, transformers, service upgrades, EMS/ALMS.
- Utility make-ready programs, demand-charge mitigation (managed charging, BESS buffering).
- Reviewing EVSE specs, network/OCPP features, accessibility and uptime requirements.
For batteries use `battery-storage-bess`; tariffs `utility-rate-analysis`; PV carports `solar-pv`; economics `financial-feasibility`.

## Inputs to ask for (if missing)
1. Use case: workplace, multifamily, public, fleet (vehicle types, battery kWh, daily miles, dwell time, departure times).
2. Number of vehicles/parking spaces now and future (5–10 yr build-out), local EV-ready ordinances/CALGreen-type mandates.
3. Existing service: voltage, ampacity, transformer kVA, 12-month peak demand (interval data), available spare capacity.
4. Utility: rate schedule (demand $/kW, TOU, EV-specific rates), make-ready program, lead time for service upgrade.
5. Site: distances from switchgear to parking, trenching surfaces, ADA spaces, mounting (pedestal/wall), environment (NEMA 3R/4).
6. Software: networked vs. non-networked, OCPP version, payment, ISO 15118 Plug & Charge needs.
7. Funding: NEVI/Title 23 (if public), CFI grants, state rebates, utility make-ready. The federal §30C credit has expired — no credit for property placed in service after June 30, 2026.

## Method
### Step 1 — Energy need per vehicle
- Daily kWh = miles/day × kWh/mi (light-duty 0.25–0.40; vans 0.5–0.8; transit bus 1.8–2.5; class 8 tractor 1.8–2.2) ÷ charging efficiency (~0.90 AC L2, ~0.92–0.95 DC).
- Required kW per vehicle = daily kWh / available dwell hours (× 1.2 margin for SOC uncertainty).
- Cold climates: add 20–40% winter energy (cabin heat, battery conditioning) for fleet sizing.

### Step 2 — Charging level selection
| Level | Supply | Typical power | Typical use |
|---|---|---|---|
| Level 1 | 120 V, 12–16 A | 1.4–1.9 kW | Long dwell, residential, overflow |
| Level 2 | 208/240 V, 16–80 A | 3.3–19.2 kW (7.7–11.5 typical) | Workplace, multifamily, depot overnight |
| DCFC | 480 V 3φ input | 50–400 kW per dispenser | Corridor, retail, fleet opportunity charging |
| MW-scale | 1,000+ V DC | > 1 MW (MCS) | Heavy-duty trucks (emerging) |
- 208 V vs 240 V: a "7.7 kW" 32 A charger delivers 6.7 kW at 208 V.
- Vehicle onboard charger limits AC power (many light-duty EVs 7.2–11.5 kW) — a 19.2 kW port does not help those vehicles.

### Step 3 — Port count
- Workplace L2: ports ≈ EVs × (session hours needed / dwell hours) with sharing; often 1 port per 1.5–3 EVs with valet/rotation.
- Public DCFC: size by peak-hour sessions = arrivals × average session (20–40 min) / 60; queue target < 5–10%.
- Fleet: simulate schedule (vehicles × kWh needed within the available window) → ports and aggregate kW; consider staggered departures.
- Multifamily: EV-ready (circuit + receptacle) vs EV-capable (raceway + panel space) vs EVSE-installed percentages per local code; EMS lets many ports share one feeder.

### Step 4 — NEC 625 and load calculation
| Rule | Requirement |
|---|---|
| 625.40 | Each EVSE outlet on an individual branch circuit (no other outlets) |
| 625.41 | OCPD ≥ 125% of maximum EVSE load (continuous) |
| 625.42 | Rating = max nameplate; adjustable settings or EMS (restricted access) may set the load |
| 625.22 / 625.54 | Personnel protection system (UL 2231); GFCI for receptacles serving EVs |
| 220.57 (2020/2023) | EVSE load = greater of 7,200 W or nameplate (relocated to Art. 120 in 2026 NEC) |
| 750 (2020/2023) / 130 (2026) | Energy management systems may limit load used for feeder/service calc |
| 120.7 (2026) | Listed PCS may be credited in branch/feeder/service load calcs |
- Branch conductor ampacity ≥ 125% of continuous load; check 75 °C terminations; voltage drop ≤ 3% branch, 5% total (Informational Note targets).
- Feeder/service: sum EVSE loads (or EMS limit) + existing peak demand (220.87 method using 12-month max demand × 1.25 for existing loads).
- 2026 NEC also cuts dwelling general lighting load from 3 VA/ft² to 2 VA/ft² (feeder/service), freeing capacity in some residential calcs.

### Step 5 — Managed charging / EMS
- Static: set adjustable current limits per EVSE (625.42).
- Dynamic ALMS: share a circuit/panel capacity across ports, monitor building load, curtail at peak.
- Typical diversity for workplace L2 with ALMS: design 2–4 kW/port average; for fleets, schedule-based power ceiling.
- Combine with BESS or PV to cap demand at DCFC sites.
- Fail-safe: on EMS/network loss, chargers must fall back to a safe default current that keeps the feeder within its calculated load.

### Step 6 — Utility & demand charges
- Monthly demand cost = peak kW × $/kW; DCFC at low utilization can cost $0.30–$1.00/kWh effective. Seek EV demand-charge holidays/limiters or EV-specific TOU rates.

| One 150 kW DCFC, $20/kW-month demand ($3,000/mo) | kWh/month | Demand cost per kWh sold |
|---|---|---|
| 5% utilization | 5,475 | $0.55 |
| 10% utilization | 10,950 | $0.27 |
| 20% utilization | 21,900 | $0.14 |
- Utilization = kWh / (rated kW × 730 h); early-years public DCFC often runs 5–15%.
- Utility make-ready may pay for transformer/service conductors and to-the-stub infrastructure; coordinate early (lead times for transformers/switchgear can be many months).

### Step 7 — Public / NEVI requirements (23 CFR 680)
- Corridor stations: ≥ 4 CCS1 ports, each capable of 150 kW simultaneously (≥ 600 kW station) (680.106(b),(d)); J3400 connectors may be added alongside CCS1 — confirm the current FHWA/state position.
- > 97% average annual port uptime, open payment (contactless), OCPP 2.0.1 / ISO 15118 readiness, data reporting, qualified workforce (EVITP or apprenticeship).
- Program status: FHWA's Aug 11, 2025 interim final guidance replaced prior NEVI guidance and restarted state plans; the 23 CFR 680 minimum standards remain in effect for Title 23-funded public chargers. A Buy America waiver modification for chargers was proposed Feb 2026 — check the final rule before procurement.
- Accessibility per ADA and US Access Board EV charging design recommendations (reach ranges, accessible route, space width).

### Step 8 — Equipment & listing
- UL 2594 (AC EVSE), UL 2202 (DC charging equipment), UL 2231-1/-2 (personnel protection), UL 9741 (bidirectional), ENERGY STAR for L2.
- Connectors: SAE J1772 (AC), CCS1 (DC), SAE J3400 (NACS) AC/DC — plan adapters or dual-cable dispensers.
- Bidirectional (V2G/V2B): treat as power source under 705 and IEEE 1547; utility interconnection required.

### Step 9 — Civil & layout
- Protect dispensers with bollards/wheel stops; cable reach management; lighting; drainage; snow removal.
- Conduit to future spaces (EV-ready) cheaper during initial trenching; spare capacity in switchgear.

### Step 10 — Quick reference: Level 2 power and circuits
| EVSE current (continuous) | OCPD (125%) | kW at 208 V | kW at 240 V | Min Cu conductor (75 °C) |
|---|---|---|---|---|
| 16 A | 20 A | 3.3 | 3.8 | 12 AWG |
| 24 A | 30 A | 5.0 | 5.8 | 10 AWG |
| 32 A | 40 A | 6.7 | 7.7 | 8 AWG |
| 40 A | 50 A | 8.3 | 9.6 | 8 AWG |
| 48 A | 60 A | 10.0 | 11.5 | 6 AWG |
| 80 A | 100 A | 16.6 | 19.2 | 3 AWG |
- Range added per hour ≈ kW × efficiency / (kWh/mi): 7.7 kW × 0.9 / 0.30 ≈ 23 mi/h.
- Conductor sizes assume short runs and no adjustment factors; recheck ampacity, terminals and voltage drop. NM cable is limited to the 60 °C column (40 A circuit → 8 AWG NM; 50 A circuit → 6 AWG NM).

### Step 11 — Indicative installed cost (US, 2025; quotes govern)
| Item | Typical installed cost | Notes |
|---|---|---|
| L2 commercial port (networked) | ~$6,000–15,000 per port | Trenching and panel capacity dominate |
| DCFC 150 kW | ~$90,000–170,000 per port | Excludes utility service/transformer upgrades |
| DCFC 350 kW | ~$150,000–250,000+ per port | Higher with MV service |
| Network/software | ~$300–800 per port-yr | Plus payment processing |

## Checks & common mistakes
- Using 240 V ratings for 208 V sites (13% less power).
- Forgetting 125% continuous factor for OCPD and conductors; or applying 220.57 7,200 W minimum incorrectly.
- Assuming EMS without a listed/restricted-access system acceptable to the AHJ.
- Not checking existing peak demand from interval data before adding EV load.
- DCFC economics ignoring demand charges and low early utilization.
- No conduit/space provisions for future ports; transformer lead time not in schedule.
- Ignoring ADA, uptime/network requirements tied to grant funding.
- Budgeting the §30C credit for projects placed in service after June 30, 2026.
- Sizing ports above the vehicles' onboard-charger limit.
- Treating DCFC session time as linear — charging tapers above ~80% SOC, so 10–80% sessions are the planning basis.

## Output template
```markdown
# EV Charging Plan — <Site>
**Use case:** __ | **Vehicles:** __ | **Service:** __ V / __ A | **Utility rate:** __ | **Funding:** __
## 1. Charging need (kWh/day, dwell, kW per vehicle)
## 2. Port count and charger types (now / future)
## 3. Electrical design
| Circuit | EVSE | Load (kW) | Current (A) | 125% | OCPD | Wire | Vd % |
## 4. Feeder/service & transformer (220.87 existing + EV, EMS limit)
## 5. Managed charging strategy and demand impact ($/month)
## 6. Compliance (NEC 625, NEVI/ADA if applicable, listings)
## 7. Cost estimate & incentives
## 8. Phasing, lead times, open items
```

## Standards referenced
NEC Articles 625, 220 (120 in 2026), 210, 215, 230, 240, 750 (130 in 2026), 705; 23 CFR Part 680 (NEVI minimum standards); SAE J1772, SAE J3400, SAE J2894; CCS (SAE J1772 combo); OCPP 1.6J/2.0.1; ISO 15118; UL 2594, UL 2202, UL 2231, UL 9741; IEEE 1547-2018; ADA Standards and US Access Board EV charging guidance; ENERGY STAR EVSE specification; IRC §30C as amended by P.L. 119-21.

## Worked example
Office site, 480Y/277 V, 1,200 A service, existing 12-month peak 520 kW. Add 20 L2 ports (32 A at 208 V via step-down transformer) + 2 DCFC (150 kW out, ~160 kVA input each). Demand rate $20/kW-month.
- L2 per 220.57: 20 × 7.2 kW = 144 kW (nameplate 6.66 kW < 7.2). Each branch: 32 A × 1.25 = 40 A breaker, 8 AWG Cu (50 A at 75 °C).
- L2 transformer: 144 kVA × 1.25 = 180 kVA → 225 kVA 480–208Y/120 V.
- Unmanaged new load = 144 + 320 = 464 kVA → I = 464,000/(√3 × 480) = 558 A; × 1.25 = 698 A → 800 A feeder.
- Service check: existing 520 kW × 1.25 (220.87) = 650 kW → 782 A; + 698 A = 1,480 A > 1,200 A ✗.
- With EMS capping EV load at 300 kVA: 361 A × 1.25 = 451 A → 500 A feeder; service 782 + 451 = 1,233 A > 1,200 A ✗ — cap at 270 kVA (325 A × 1.25 = 406 A) → 1,188 A ✓, or upgrade service; document EMS per 625.42/750 (130 in 2026).
- Demand impact (unmanaged DCFC 300 kW coincident): $6,000/month; at 14,000 kWh/month DCFC sales that adds ~$0.43/kWh. Managed to 150 kW total DC: $3,000/month.

## Worked example 2 — overnight fleet depot
20 delivery vans, 80 mi/day, 0.6 kWh/mi, charging window 11 pm–7 am (8 h, off-peak), 208 V 3φ panel.
- Energy per van = 80 × 0.6 / 0.9 = 53.3 kWh/day; fleet = 1,067 kWh/day → average 133 kW over 8 h.
- 32 A ports (6.66 kW) give 133 kW only with zero margin ✗ → 40 A ports (8.3 kW, 50 A breaker, 8 AWG Cu) with EMS fleet cap 150 kW (12% margin for late arrivals/winter).
- Feeder at EMS cap: 150,000/(√3 × 208) = 416 A × 1.25 = 520 A → 600 A feeder (verify against service per 220.87).
- Unmanaged: 20 × 8.3 = 166 kW; managed off-peak peak 150 kW — demand charge is set by the EMS cap only if all charging stays in the window; daytime top-ups must be blocked or separately metered.
- Monthly energy ≈ 1,067 × 22 days ≈ 23,500 kWh → price on the EV/TOU rate in `utility-rate-analysis`.
