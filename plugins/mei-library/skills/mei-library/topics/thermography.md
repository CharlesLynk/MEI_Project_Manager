---
name: thermography
description: Plans, performs and reports infrared (IR) thermographic surveys of electrical distribution equipment — load requirements, emissivity/reflection control, delta-T severity per NETA MTS Table 100.18, load correction, safety under NFPA 70E, and prioritized repair reports per ASTM E1934 and NFPA 70B-2023. Use when asked to "plan an IR survey", "classify a hot spot", "interpret a thermal image", "delta-T severity", "write a thermography report", "IR windows" or "annual infrared inspection".
---
# Thermography (Electrical IR Surveys)

Task templates: [tasks/thermography.md](../tasks/thermography.md)

## When to use
- Planning the annual IR survey now required by NFPA 70B-2023 for electrical equipment.
- Classifying anomalies from thermal images and assigning repair priority.
- Writing or reviewing a thermography report for a facility or insurer.
- Specifying IR windows/viewing panes to reduce arc-flash exposure.
- Verifying repairs (post-repair rescan) and trending repeat anomalies.

## Inputs to ask for (if missing)
1. Equipment list/route: switchgear, MCCs, panelboards, transformers, bus duct, disconnects, VFDs, utility/overhead connections.
2. Load at time of scan (A per phase) and rated/normal load; can the scan be done at ≥ 40% of nominal load?
3. Camera: resolution, NETD, lens/IFOV, calibration date; thermographer qualification (Level I/II/III per ASNT SNT-TC-1A or ISO 18436-7).
4. Access: covers removable? IR windows installed? Arc-flash incident energy and PPE category at each point (NFPA 70E).
5. Ambient temperature, wind (outdoor), solar loading, target surface type (bare copper, painted, insulated, taped).
6. Customer's severity criteria (NETA, insurer, own standard) and report format.

## Method
### Step 1 — Plan the survey
- Route by single-line diagram; scan from source to loads.
- Schedule at normal load; NFPA 70B-2023 7.4.5 permits not less than 40% of nominal circuit loading where normal loading is not feasible, and 7.4.6 requires the loading to be documented and retained. Note: heat rise scales roughly with I², so a 40% load produces ~16% of full-load I²R heating — low-load scans miss defects.
- Two-person team: qualified electrical person opens covers (70E energized-work rules, ESWP if required); thermographer images.

### Step 2 — Control measurement errors
| Error source | Control |
|---|---|
| Emissivity (bare copper/aluminum ε ≈ 0.05–0.3) | Measure on high-ε surfaces (insulation, oxidized lugs, tape, painted parts) or use ΔT between similar components |
| Reflections | Change viewing angle; reflections move, real heat does not |
| Spot size | Target ≥ 3x3 pixels; check measurement IFOV vs. distance |
| Windows/viewing panes | Apply window transmission factor; clean crystal; calibrate per window |
| Outdoor wind | Severity understated; note wind speed, apply caution factor |
| Solar loading | Scan overhead/outdoor at night or overcast where possible |
| Distance/atmosphere | Enter distance, humidity, reflected apparent temperature (ASTM E1862) in the camera |

Typical emissivity guide (8–14 µm; verify on site with tape or a reference spot, ASTM E1933):
| Surface | ε (approx.) | Usable for absolute T? |
|---|---|---|
| Polished/new copper, aluminum, tin-plated bus | 0.03–0.10 | No — use ΔT or apply high-ε tape |
| Heavily oxidized copper | 0.6–0.8 | With caution |
| Painted enclosure/bus (non-metallic paint) | 0.90–0.95 | Yes |
| Cable insulation (PVC, XLPE jacket), electrical tape | 0.90–0.95 | Yes |
| Porcelain insulator (glazed) | 0.90–0.92 | Yes |
| Galvanized steel (new) | 0.2–0.3 | No |

Spatial resolution check: spot size ≈ distance × IFOV. Example: 1.36 mrad IFOV at 3 m → 4.1 mm per pixel → a 3×3-pixel measurement needs a target ≥ ~12 mm; a 6 mm fuse clip at 3 m is under-resolved (reads low) — move closer or use a telephoto lens.

### Step 3 — Measure and classify (NETA MTS Table 100.18)
Two comparison methods:
- ΔT similar: component vs. similar component under similar load (e.g., phase B lug vs. phases A and C).
- ΔT ambient: component vs. ambient air temperature.

| Priority | ΔT similar components | ΔT over ambient | Recommended action |
|---|---|---|---|
| 4 | 1–3 °C | 1–10 °C | Possible deficiency; warrants investigation |
| 3 | 4–15 °C | 11–20 °C | Probable deficiency; repair as time permits |
| 2 | — | 21–40 °C | Monitor until corrective measures can be accomplished |
| 1 | > 15 °C | > 40 °C | Major discrepancy; repair immediately |

Use equipment-specific limits (manufacturer, IEEE C37.20.x temperature rise, insulation class) when available; the NETA table is the default when they are not.

### Step 4 — Normalize for load (estimate)
- ΔT_corrected ≈ ΔT_measured × (I_rated / I_measured)^n, with n ≈ 2 (I²R); some practitioners use n = 1.6–2.0 to account for convection.
- Use correction for prioritization only; do not report it as measured. Do not extrapolate from very low load (< ~30%) — rescan instead.

### Step 5 — Diagnose pattern
| Pattern | Likely cause |
|---|---|
| Hot spot at connection, decays along conductor | Loose/corroded connection, undertorqued lug |
| Whole conductor/phase warm | Overload, unbalance, undersized conductor |
| One phase of breaker warm internally | Internal contact/stab problem |
| Neutral hot | Triplen harmonics, unbalance, shared neutral |
| Fuse clip hot | Weak clip tension, oxidized ferrule |
| Transformer cooling fins uneven | Blocked radiator, low oil, valve closed |
| Enclosure surface warm | Eddy currents (single-conductor through steel), internal heat |
Check phase currents: a hot phase with the highest current may be load-driven, not a defect.

### Step 6 — Report each anomaly
For every finding: ID, location (equipment / compartment / phase), IR + visible image, Tmax, reference temperature, ΔT method, load (A and % rated), ambient, emissivity used, priority, probable cause, recommended action.

### Step 7 — Repair, verify, trend
- Repair under electrically safe work condition (de-energize, LOTO); inspect for damage, clean, replace hardware, torque per manufacturer/NETA Table 100.12.
- Rescan after repair at similar load; close the work order only after verified ΔT reduction.
- Trend repeat anomalies year-over-year; move recurring assets to a worse 70B condition rating.

### Step 8 — IR windows and continuous monitoring
- Install IR windows on frequently scanned, high incident-energy gear to scan without opening covers; confirm window rating (arc-resistant, environmental) and that all connections are in view.
- Consider wireless temperature sensors on MV joints, bus and breaker stabs for critical gear.

### Step 9 — Program scheduling
| Situation | Suggested frequency |
|---|---|
| All electrical equipment, Condition 1 or 2 (NFPA 70B-2023 Table 9.2.2) | At least every 12 months |
| Condition 3 equipment (Table 9.2.2) | Every 6 months (mandatory under 70B) |
| Critical gear with recurring anomalies | Every 6 months or continuous monitoring |
| After repair of a Priority 1/2 anomaly | Rescan at similar load before closing the WO |
| New installation | Baseline scan after ~30 days of normal load (post-Cx) |
| Seasonal peak loads (HVAC, harvest, holiday retail) | Schedule during peak season |
Feed findings into the CMMS and the electrical-maintenance condition ratings.

### Step 10 — Special targets and edge cases
| Target | What to watch |
|---|---|
| Fuses | Compare body-to-body and clip-to-clip; a cool fuse in a warm set may be open (single-phasing) |
| Breakers (molded case) | Line and load lugs, case surface above contacts; internal heating shows as uneven case temperature |
| VFDs | Heat sinks and DC bus capacitors run warm by design — compare with drive's thermal rating and identical drives |
| Bus duct / plug-in units | Scan joints along the run; joint stacks heat if bolts relaxed |
| Oil-filled transformers | Top oil vs. gauge, radiator fin pattern, bushing connectors; cold radiator = closed valve |
| MV cable terminations | Stress cone/termination body; small ΔT (2–3 °C) on MV insulation can be significant — combine with ultrasound/PD |
| Neutrals and grounding | Hot neutral or EGC current indicates harmonics or objectionable current; measure amps |
| Capacitor banks | Compare cans; a cool can may have a blown fuse; a hot can is failing |

### Step 11 — Thermographer qualifications and documentation (70B 7.4.3)
- Level I collects data under supervision; Level II interprets and classifies; Level III sets procedures and criteria.
- 70B 7.4.3: document the temperature difference between the area of concern and the reference area; record load characteristics (7.4.6).
- Keep radiometric images (not screenshots) so ΔT can be re-measured during trending or disputes.

## Checks & common mistakes
- Using absolute temperature on bare metal with default ε = 0.95 — wildly low readings.
- Scanning through closed covers or glass (standard glass is opaque to LWIR).
- Ignoring load: a 5 °C ΔT at 20% load can be a Priority 1 at full load.
- No visible-light image or poor location description — technician can't find the defect.
- Labeling unbalanced load as a "bad connection".
- Exposing the thermographer to arc flash without 70E risk assessment and PPE.
- Reporting the corrected ΔT as measured; not stating which ΔT method was used.
- Not rescanning after repair; same anomaly appears next year.
- Target smaller than the camera's measurement spot — reading averages in cooler background and understates ΔT.
- Classifying VFD heat sinks, resistor banks or transformer cores as anomalies without design-temperature context.
- Skipping Condition 3 assets at the 6-month interval required by NFPA 70B Table 9.2.2.
- Opening MV compartments for IR without arc-flash analysis — use IR windows, ultrasound or online PD instead.
- Treating a cool phase as "good" — it may be an open fuse or a failed conductor.

## Output template
```markdown
# Infrared Thermographic Survey — [Facility] — [Date]
**Thermographer:** [Name, Level] | **Camera:** [model, cal date] | **Criteria:** NETA MTS Table 100.18
## 1. Summary
| Priority | Count | Assets |
## 2. Survey conditions (ambient, wind, load basis)
## 3. Equipment surveyed (no anomaly)
## 4. Anomalies
| ID | Location / phase | Tmax | Ref | ΔT (method) | Load A / % | Priority | Probable cause | Action |
## 5. Images (IR + visible per anomaly)
## 6. Recommendations & repair verification plan
## 7. Limitations (not surveyed, covers not removed, low load)
```

## Standards referenced
NFPA 70B-2023 (7.4.3 ΔT documentation, 7.4.5 ≥ 40% load provision, 7.4.6 load documentation, Table 9.2.2 IR intervals 12/12/6 months), ANSI/NETA MTS-2023 Section 9 and Table 100.18, ANSI/NETA ATS-2021, ASTM E1934 (Standard Guide for Examining Electrical and Mechanical Equipment with Infrared Thermography), ASTM E1862/E1933 (reflected temperature, emissivity), NFPA 70E-2024 Article 130, ASNT SNT-TC-1A, ISO 18436-7, IEEE C37.20.1/.2 (temperature rise limits).

## Worked example
480 V MCC, bucket feeding a 75 hp pump, rated 96 A; scanned at 58 A (60%). Ambient 30 °C.
- Phase A line lug (taped, ε 0.95): 71 °C; phases B and C: 44 °C and 45 °C.
- ΔT similar = 71 − 45 = 26 °C → > 15 °C → Priority 1 (repair immediately).
- ΔT ambient = 71 − 30 = 41 °C → > 40 °C → also Priority 1.
- Load-normalized estimate: 26 × (96/58)² = 26 × 2.74 ≈ 71 °C at full load — confirms severity.
- Phase currents 58/57/58 A → not load-driven. Probable cause: loose/oxidized lug connection.
- Action: de-energize bucket, inspect lug and conductor for annealing, replace lug if discolored, torque to manufacturer value, rescan at similar load; target ΔT similar ≤ 3 °C.

### Worked example 2 — low-load scan, outdoor disconnect
600 A fused disconnect, rated 600 A, scanned at 210 A (35% — below the 70B 40% floor), outdoor, wind 3 m/s, ambient 18 °C.
- Phase C fuse clip (oxidized, ε 0.7 entered): 31 °C; phases A/B clips 24 °C, 25 °C → ΔT similar = 31 − 25 = 6 °C → Priority 3 as measured.
- Load-normalized estimate: 6 × (600/210)² = 6 × 8.16 ≈ 49 °C → would be Priority 1 at full load; wind further understates.
- Because the scan is below 40% load and outdoor wind is present: report as measured Priority 3, flag "load below 70B 7.4.5 minimum — severity likely understated", and schedule a rescan at ≥ 40% load (≥ 240 A) within 30 days or a de-energized clip inspection at the next outage.
- Do not upgrade the reported priority on the extrapolated value alone; let the rescan or inspection decide.
