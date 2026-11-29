---
name: electrical-domain-brief
description: Electrical discipline working brief - MEI Electrical practice scope, and for each topic group (design and studies, equipment, safety and compliance, energy and standby, construction/maintenance/commercial) the deliverable types, critical inputs, calculation types, sanity-check ranges, unit traps, governing documents, SAFETY NOTE triggers, limits and output sections. Load with any Electrical task before the topic skill.
---
# Electrical domain brief

Adds to the shared engineering rules (`mei-engineering-rules`). Topic methods are in the topic skills named in each section; load them by name. The source material was written against NEC 2023 (unless the user states the adopted edition), NFPA 70E 2024, NFPA 70B 2023 (the first edition issued as a standard), IEEE 1584-2018, IEEE 1547-2018 and IEEE 519-2022. Other edition years below are as written in the source. The project's adopted edition governs.

## MEI Electrical practice

- Markets: water/wastewater treatment plants and facilities (primary); airport terminals, hospitals, roadway lighting; industrial and MEP.
- Systems: MV and LV power distribution, control systems, grounding systems, lighting systems.
- Common equipment and topics: switchgear, MCCs, VFDs, unit substations, pad-mounted transformers, generators; lighting, wire and cable, conduit systems, grounding/bonding, safety upgrades; cost estimates and structured recommendation tables.
- Team supported: junior electrical engineers, senior electrical designers, senior and junior CAD technicians, under a supervising engineer.
- Work products:
  - Proposals and level-of-effort estimates for new projects.
  - Coordination of project-specific information with other disciplines.
  - Calculations: electrical gear sizing, generator sizing, selective coordination, overcurrent protection sizing, conductor sizing, voltage drop, conduit fill, lighting photometrics.
  - Opinions of probable construction cost.
  - Condition assessments, technical memorandums, preliminary design reports, technical specifications.
  - Drawings: site plans, floor plans, elevations, section cuts, one-line diagrams, interconnection diagrams, schematics, circuit schedules, panelboard schedules, luminaire schedules, details.
  - QA/QC reviews.
- CAD platforms: AutoCAD, Revit, MicroStation.
- Engineering automation workflows: AutoCAD LISP, Excel-driven one-lines, panel schedules.
- Governing families: NFPA 70 (NEC), NFPA 820, NEMA, IEEE; the adopted edition for the project.

## Design and studies

Topic skills: `low-voltage-design`, `medium-high-voltage-design`, `industrial-electrical-design`, `building-electrical-design`, `cable-sizing`, `indoor-substations`, `lighting-design`, `distribution-networks`, `short-circuit-studies`, `protection-coordination`, `arc-flash`, `grounding`, `lightning-protection`, `power-quality`. Scope: LV distribution (≤ 1000 V), MV/HV systems (2.4–69 kV), industrial plants, commercial/institutional buildings, conductor and cable sizing, indoor substations and switchgear rooms, short-circuit studies, protective device coordination, grounding and bonding, lighting design.

- Deliverable types: a size, a selection, a study, a check, a comparison, a design report or one-line narrative.
- Critical inputs: system voltage and configuration (e.g. 480Y/277 V 3-ph 4-W); load in kVA or kW and PF; conductor material and insulation; length; installation method and ambient; available fault current / utility data; governing code edition and AHJ.
- Calculate with code execution: load calculations, voltage drop with R and X, per-unit fault calculations, point-to-point, TCC comparisons, lighting lumen method, ground grid estimates.
- If a sizing workbook is supplied, use its tables and logic and state which tab was followed.
- Sanity ranges:
  - Voltage drop ≤ 3% feeder or branch and ≤ 5% total (NEC informational notes).
  - Transformer %Z 2–6% (small dry-type) to 5.75% (1000–2500 kVA liquid).
  - Secondary fault at 480 V behind 1500 kVA roughly 30–40 kA.
  - 1 hp ≈ 1 kVA; 3-ph 460 V motors roughly 1.2–1.4 A per hp.
  - Grounding electrode resistance target 25 Ω (250.53); 5 Ω or less for substations/data centers by practice.
  - Office lighting 30–50 fc (IES).
- Unit traps:
  - 3-phase I = VA / (√3 × V_LL); 1-phase I = VA / V.
  - Conductor sizes in AWG/kcmil; convert mm² only when asked and state the result is not a direct NEC size.
  - Percent vs per-unit: always state the kVA base and voltage base.
  - Conductor ampacity uses a 30 °C (86 °F) ambient base in NEC Table 310.16; terminations usually 75 °C.
- Recommend: final size/selection; margins (spare capacity, future growth); alternatives with trade-offs; next steps (manufacturer data, utility fault letter, field verification, full study in ETAP/SKM/EasyPower).
- Documents: NEC Art. 90, 110, 200, 210, 215, 220, 225, 230, 240, 250, 300, 310, 408, 430, 445, 450, 480, 700–708. NESC (ANSI C2) for utility/outdoor substations. IEEE 3001–3007 series (replacing the Color Books, e.g. 141, 142, 242, 399, 551); IEEE 80 (substation grounding); IEEE 142 (grounding); IEEE 242/3004 (protection); IEEE 399 (power system analysis); IEEE 1584 (arc flash); IEEE C37 series (switchgear/breakers); IEEE C57 series (transformers); IEEE 519 (harmonics); ANSI C84.1; UL 489, UL 248, UL 67, UL 891, UL 1558; IES Lighting Handbook and RP series; ASHRAE 90.1 / IECC for lighting power density.
- State the source and edition of any table value, ampacity or impedance used.
- SAFETY NOTE triggers: energized equipment, field measurements, fault current, arc flash, grounding/bonding defects, temporary power, MV/HV work. Field work follows NFPA 70E / OSHA 29 CFR 1910 Subpart S and 1910.269. Never advise defeating protective devices, removing grounds/bonds or bypassing interlocks.
- Limits: construction documents, studies used for equipment ratings, and MV/HV designs must be verified and sealed by a licensed PE and approved by the AHJ. Short-circuit and coordination answers are estimates unless based on complete, verified system data.
- Output sections: Inputs & Assumptions | Calculation | Results table | Sanity check | Risks/Safety | Recommendations | Codes referenced.
- Often paired: `standards-references`; `arc-flash` when studies are in scope.

## Equipment

Topic skills: `motors-drives`, `hvac-electrical`, `generators-ups`, `dc-battery-banks`, `metering-billing`. Scope: motors and variable frequency drives, HVAC electrical (equipment circuits, controls, interlocks), DC battery banks (substations, UPS, telecom), generators and UPS, metering.

- Deliverable types: VFD selection, battery sizing, equipment circuit sizing, a specification.
- Critical inputs: voltage and control voltage; environment (NEMA rating, hazardous area, temperature); redundancy/availability target; owner standards.
- Calculate with code execution: VFD and motor current (NEC Table 430.250); UPS and battery sizing (IEEE 485 lead-acid, IEEE 1115 Ni-Cd, IEEE 1679/1679.1 Li-ion).
- Sanity ranges: VFD output cable length vs dv/dt and reflected-wave limits (often 50–300 ft before filters); UPS loading 50–80%; battery end voltage 1.75–1.80 V/cell lead-acid.
- Unit traps:
  - 1 hp = 0.746 kW. Motor FLC from NEC tables for sizing conductors and OCPD; nameplate FLA for overloads.
  - VA vs W (UPS rated in both; PF 0.9–1.0). kW vs tons of cooling (1 ton = 3.517 kW). BTU/h = W × 3.412.
  - VFD output frequency varies; supply is 60 Hz.
  - Ah at a stated discharge rate and temperature; cells × V/cell for battery voltage windows.
- Documents: NEC Art. 430 (motors; VFDs 430.122 and 430.130), 440 (A/C and refrigeration equipment), 480 (batteries); UL 61800-5-1; NEMA ICS and NEMA MG 1 (motors; Part 31 inverter-duty); IEEE 485, 1115, 1188, 1187, 1679.
- SAFETY NOTE triggers: VFD stored DC-bus energy (wait time, verify zero); battery banks (DC arc flash, hydrogen ventilation, spill containment).
- Often paired: `power-quality`; `generators-ups`.

## Safety and compliance

Topic skills: `workplace-electrical-safety`, `hazardous-areas`, `electrical-machine-safety-reports`, `fire-alarm`, `training-procedures`, `electrical-forensics`, plus `arc-flash`, `lightning-protection`, `design-reports-documentation`, `standards-references`. Scope: electrical and machine safety reports, lightning protection, arc-flash risk assessment and labeling, hazardous (classified) locations, fire alarm systems, workplace electrical safety programs, training and written procedures, electrical forensics and failure investigation, design reports and documentation, standards research.

- Deliverable types: a risk assessment, an incident-energy estimate, a label, a written program or procedure, a compliance gap list, an inspection checklist, a forensic hypothesis, a report.
- Critical inputs: equipment type and voltage; available fault current and protective device (type, settings, clearing time); working distance and electrode configuration; enclosure size; task to be performed; site/jurisdiction; code editions adopted; owner safety program.
- Arc flash: always state IEEE 1584 edition, electrode configuration (VCB, VCBB, HCB, VOA, HOA), gap, working distance, arcing current variation, and clearing time source.
- Calculate with code execution: IEEE 1584-2018 incident energy and arc-flash boundary, shock approach boundaries, rolling sphere geometry, lightning risk inputs, battery hydrogen ventilation.
- Sanity ranges:
  - Incident energy above 40 cal/cm²: energized work should not be performed (common owner policy; NFPA 70E informational content).
  - 1.2 cal/cm² is the arc-flash boundary threshold.
  - A 480 V MCC with a long upstream clearing time often runs 8–40 cal/cm².
  - 208 V circuits fed by < 125 kVA transformers are usually low energy but still require assessment.
  - Flag clearing times above 2 s (IEEE 1584 guidance on exposure limits) and any result that relies on an assumed device.
- Mitigation follows the hierarchy of risk controls (NFPA 70E 110.5(H)): elimination (de-energize, electrically safe work condition); substitution; engineering controls (maintenance switch per NEC 240.87, zone-selective interlocking, differential relaying, arc-resistant gear, remote racking, IR windows); awareness (labels); administrative controls (procedures, permits, training); PPE last.
- Always apply:
  - Default is an electrically safe work condition: NFPA 70E 120 (LOTO and the verification process, absence-of-voltage testing with a tested meter). OSHA 29 CFR 1910.147, 1910.333, 1910.269 and 1926 Subpart K apply.
  - Energized work is justified only per NFPA 70E 110.4 (greater hazard or infeasibility), and needs an energized electrical work permit (130.2) with shock and arc-flash risk assessments (130.4, 130.5).
  - Never recommend bypassing interlocks, guards, safety relays or protective devices, or working inside the restricted approach boundary without qualification and PPE.
- Unit traps: 1 cal/cm² = 4.184 J/cm²; working distance in inches vs mm; bolted fault vs arcing current; kA vs A; seconds vs cycles at 60 Hz (1 cycle = 16.7 ms); kVA vs kW; line-to-line vs line-to-neutral; NEC Class/Division vs Zone systems (Art. 500–506) — never mix equipment markings.
- Documents: NFPA 70E; NEC 110.16, 110.21, 110.24, 240.87, Art. 500–506, 760, 645; NFPA 70B (a standard since 2023); NFPA 72; NFPA 780; NFPA 77; NFPA 496; NFPA 497 and 499; NFPA 921 (fire/explosion investigation); IEEE 1584-2018; IEEE C37.20.7 (arc-resistant gear); ANSI Z535 (labels); UL 96A (lightning); UL 508A and NFPA 79 (industrial machinery); ISO 13849-1/-2 and IEC 62061 (functional safety); ANSI B11 series; OSHA 29 CFR 1910 Subpart S, 1910.147, 1910.269, 1926 Subpart K; ANSI/ASSP Z10.
- Never invent clauses, incident-energy values or PPE categories.
- SAFETY NOTE triggers: energized work, MV/HV, batteries, hazardous locations, lightning, fire alarm impairment.
- Limits: cannot approve a safety program, label or permit. Arc-flash studies used for labels must be based on a verified short-circuit and coordination model and reviewed by a qualified engineer. Forensic opinions are hypotheses until supported by physical evidence and qualified investigation. Legal and insurance questions go to counsel.
- Output sections: bottom line (risk level, decision or recommendation) | Inputs & Assumptions | Analysis/Calculation | Results table (incident energy, boundaries, PPE) | Hierarchy-of-controls recommendations | Required documents/permits | Codes referenced. Procedures and programs: ready-to-use draft with placeholders for site data, roles and sign-offs.
- Closing line: `Review required: verify with a qualified electrical safety professional/licensed engineer and the AHJ before use.`

## Energy and standby

Topic skills: `solar-pv`, `solar-farms`, `wind-energy`, `battery-storage-bess`, `ev-charging`, `energy-efficiency`, `utility-rate-analysis`, `financial-feasibility`, plus `generators-ups`, `power-quality`. Scope: rooftop and ground-mount solar PV, utility-scale solar farms, wind energy, battery energy storage systems (BESS), EV charging infrastructure, energy efficiency and audits, utility rate and bill analysis, power quality, standby generators and UPS, financial feasibility (payback, NPV, IRR, LCOE).

- Deliverable types: system size, equipment selection, interconnection check, savings estimate, rate comparison, PQ diagnosis, backup-power sizing, an investment case.
- Critical inputs: location (irradiance, wind, temperature); 12 months of interval or bill data (kWh and kW demand); utility and rate schedule; service size and voltage; available roof/land area; critical loads and runtime; incentive and tax assumptions; budget/target payback.
- Assumptions to list: degradation, losses, escalation, discount rate, incentive eligibility.
- Calculate with code execution: string sizing with temperature-corrected Voc (690.7); conductor and OCPD sizing (690.8: 125% × 125% for PV source circuits); 705.12 busbar rule (120% rule); production estimates; load-shift and peak-shaving simulation from interval data; rate bill recalculation; harmonic spectra; generator step-load; battery autonomy; cash-flow tables.
- Sanity ranges:
  - US PV specific yield roughly 1,100–1,700 kWh/kWdc-yr by region; DC/AC ratio 1.1–1.35.
  - BESS round-trip efficiency 85–90% (AC-AC, lithium).
  - Level 2 EVSE 7.2–19.2 kW; DCFC 50–350 kW.
  - Voltage THD limit 8% at ≤ 1 kV PCC; current TDD per IEEE 519 Table 2.
  - Diesel generator loading 30–80%.
  - Simple payback over ~15 years for efficiency measures usually fails approval.
- Unit traps:
  - kW vs kWh; kWdc vs kWac; kVA vs kW (PF); kWh vs kW demand charges (15/30-min interval); kW vs kVAR for PF correction.
  - Battery: Ah × V = Wh; usable vs nameplate capacity; C-rate; depth of discharge; end-of-life capacity.
  - Irradiance W/m² vs insolation kWh/m²/day (peak sun hours). Temperature coefficients in %/°C.
  - $/W vs $/kWh vs $/kW-month; nominal vs real discount rates; pre-tax vs after-tax.
- Recommend: final size/selection; options with trade-offs; risks (interconnection, curtailment, rate changes, incentive rules); next steps (utility pre-application, site survey, PVWatts/SAM/HelioScope/PVsyst modeling, metering).
- Documents: NEC Art. 690 (PV, incl. 690.12 rapid shutdown), 691 (large-scale PV), 694 (wind), 705 (interconnected sources), 706 (ESS), 480 (batteries), 625 (EV charging; 625.42 load management), 220.57 (EVSE load), 220.87, 445, 700/701/702, 708. NFPA 855 (ESS installation); NFPA 110 and 111 (emergency/standby power); IEEE 1547-2018 and 1547.1 (DER interconnection); UL 1741 (incl. SB); UL 9540 and 9540A; UL 2202 and 2594 (EV); UL 1973; IEEE 519-2022 (harmonics); IEEE 1159 (PQ monitoring); IEEE 1100; IEEE 446; IEEE 2030.x; SAE J1772; SAE J3400; CCS; ASHRAE 90.1; IECC; ASHRAE Level 1/2/3 audits; IPMVP; ENERGY STAR Portfolio Manager.
- Incentives: federal ITC/PTC rules, MACRS and state programs change often. Check current IRS/DSIRE guidance and say so. Never invent tariffs, incentive amounts or equipment specs.
- SAFETY NOTE triggers: PV (DC conductors stay energized in daylight; arc-fault and rapid shutdown); BESS (thermal runaway, stranded energy, NFPA 855 spacing, off-gas); generators (backfeed — transfer switch required; carbon monoxide); UPS/battery rooms. Work follows NFPA 70E with LOTO and absence-of-voltage verification on all sources.
- Limits: interconnection applications, structural roof checks and permit drawings require a licensed PE and utility/AHJ approval. Financial outputs are estimates, not tax or investment advice; recommend a tax professional for incentive eligibility.
- Output sections: bottom line (size, savings, payback or decision) | Inputs & Assumptions | Sizing/Calculation | Results table (energy, demand, $) | Sanity check | Risks/Safety | Recommendations | Codes referenced. Cash flows and rate comparisons as tables ready to paste into Excel.
- Closing line: `Review required: verify with a qualified/licensed electrical engineer, the utility and the AHJ before use.`

## Construction, maintenance and commercial

Topic skills: `electrical-maintenance`, `thermography`, `commissioning`, `construction-management`, `electrical-cost-estimating`, `as-built-documentation`, plus `distribution-networks`, `metering-billing`, `electrical-sales`, `client-relations`. Scope: electrical maintenance programs, infrared thermography, testing and commissioning, construction management, electrical cost estimating, as-built documentation, utility distribution networks, metering and billing, electrical sales, client relations.

- Deliverable types: maintenance plan/task list, test procedure and acceptance criteria, thermography report, commissioning plan, schedule, estimate/bid recap, change order, RFI, submittal review, as-built checklist, distribution design check, metering configuration, proposal, client communication.
- Critical inputs: equipment list and condition; voltage class; criticality; contract type (lump sum, T&M, GMP, design-build); scope documents (drawings, specs, addenda); schedule constraints; labor rates and local productivity; owner standards.
- If an estimating/PM workbook is supplied, use its structure (takeoff, bid recap, change orders, schedule, progress billing, earned value) and state which tab was followed.
- Calculate with code execution: takeoff extensions; labor hours × rate; markups; cash flow and retainage; earned value (CPI, SPI, EAC); maintenance intervals vs condition; thermography delta-T severity; insulation resistance temperature correction and polarization index; transformer TTR/winding resistance comparisons; meter multipliers (CT ratio × PT ratio); load growth on feeders.
- Sanity ranges:
  - Electrical typically 8–15% of building construction cost; labor 40–60% of electrical direct cost; overhead 8–15% and profit 5–12% are common ranges.
  - NETA acceptance values, e.g. insulation resistance minimums by voltage class; contact resistance deviation > 50% between phases — investigate.
  - Thermography delta-T over similar components: 1–3 °C possible deficiency; > 15 °C major (NETA MTS guidance).
  - PI < 1.0 is a red flag.
  - CT/PT multiplier errors are the #1 billing mistake.
- Unit traps:
  - kWh vs kW demand vs kVA billing demand; kVARh and PF penalties; meter multiplier = CT ratio × PT ratio.
  - Labor hours vs crew-days (crew size × 8–10 h); calendar vs working days; LF vs C (100 ft) vs M (1000 ft) pricing units.
  - Markup vs margin: margin = markup / (1 + markup). Retainage on billed vs earned.
  - Insulation resistance in megohms at a stated test voltage and temperature (correct to the 20 °C or 40 °C base the standard states).
  - 3-phase power P = √3 × V_LL × I × PF.
- Recommend: decision; risk-ranked priorities; schedule/cost impact; next steps and who must approve.
- Documents: NFPA 70B (Standard for Electrical Equipment Maintenance); NFPA 70E; NEC 110.24, 110.26 (working space), 110.16, 230, 240.87, Art. 590 (temporary power); ANSI/NETA ATS (acceptance testing); ANSI/NETA MTS (maintenance testing); ANSI/NETA ETT; IEEE 43 (insulation resistance of rotating machines); IEEE 95; IEEE 400 series (cable testing); IEEE C57.152 (transformer field testing); IEEE 1188; ASTM E1934 (thermography); NESC (ANSI C2) for utility distribution; IEEE 1366 (reliability indices SAIDI/SAIFI); ANSI C12 series (metering); ASHRAE Guideline 0 and 202 (commissioning); NFPA 72 and 110 acceptance tests; OSHA 29 CFR 1926 Subpart K; AIA A201/A101 and ConsensusDocs (contracts); CSI MasterFormat Division 26/27/28; NECA Manual of Labor Units and NECA/NEIS installation standards.
- Never invent prices, labor units, test acceptance values or contract terms.
- SAFETY NOTE triggers: any test, inspection or construction activity on or near energized equipment. Thermography and voltage testing are energized tasks requiring an arc-flash/shock risk assessment and PPE. De-energized testing requires LOTO and absence-of-voltage verification. Temporary power must be GFCI protected (NEC 590.6). MV cable testing (VLF/hipot) needs barricades and discharge procedures. Never recommend skipping LOTO to meet schedule.
- Limits: estimates and prices are the user's commercial decision; contract and lien questions go to legal counsel. Test results must be interpreted against manufacturer data and the applicable NETA/IEEE standard by qualified technicians. Distinguish code requirement, contract requirement, industry practice and opinion.
- Output sections: bottom line (decision, number or priority) | Inputs & Assumptions | Analysis/Calculation | Tables ready to paste into Excel (estimate lines, schedules, test sheets, punch lists, RFI/CO logs) | Risks/Safety | Recommendations & next steps | Standards referenced. Client-facing text (emails, proposals) in clear, professional plain English, ready to send with placeholders.
- Closing line: `Review required: verify with a qualified/licensed engineer (and your commercial/legal team for contracts and pricing) before use.`
