---
name: standards-references
description: Identifies, maps and explains the US electrical codes, standards and regulations that apply to a project or question - NEC (NFPA 70) and state adoption, NFPA 70E/70B/72/780/79/110, NESC, OSHA 1910/1926, IEEE, UL/ANSI/NEMA, ANSI C84.1, ANSI Z535 - including edition control, hierarchy (law vs consensus standard vs guide), cross-references between documents, how to cite correctly, and code change tracking. Use when asked "which code applies", "what standard covers ...", "NEC vs NESC", "is NFPA 70E mandatory", "which edition is adopted in [state]", "build a standards register", "what changed in the 2023 NEC" or "cite the right section".
---
# Standards & References

Task templates: [tasks/standards-references.md](../tasks/standards-references.md)

## When to use
- Starting a project and building the applicable codes and standards list (with editions).
- Answering "which document governs this?" questions, including utility vs premises boundary.
- Creating a standards register for a company, with owners and review dates.
- Explaining the legal status of a document (enforceable regulation, adopted code, voluntary consensus standard, recommended practice).
- Tracking edition changes and assessing impact on designs, procedures and training.

## Inputs to ask for (if missing)
1. Jurisdiction (state, county, city), facility type (commercial, industrial, healthcare, utility, federal), and ownership (utility-owned vs customer-owned).
2. Scope of work (design, installation, maintenance, safe work practices, product listing).
3. Contract documents and owner/insurer standards (FM Global, corporate engineering standards).
4. Date of permit application (determines edition in force) and any local amendments.
5. Specific technical question to map (e.g., "grounding of a 4.16 kV system", "battery room ventilation").

## Method
### Step 1 - Establish the hierarchy
| Level | Examples | Status |
|---|---|---|
| Federal regulation | OSHA 29 CFR 1910 (general industry), 1926 (construction), 1910.269 (power generation/T&D); DOE, MSHA | Law; enforceable |
| State/local adopted code | NEC (NFPA 70), IBC/IFC, NFPA 101, NFPA 72 as adopted with amendments | Law in that jurisdiction |
| Utility/PUC rules | NESC (IEEE C2, ANSI-approved) adopted by state commissions, utility service requirements | Law/tariff for utilities |
| Consensus standards referenced by OSHA/codes | NFPA 70E (OSHA uses as evidence of recognized hazards and feasible abatement - General Duty Clause and 1910.335 context), NFPA 70B, UL, ANSI, NEMA | Voluntary unless adopted/referenced or contractual |
| Recommended practices / guides | IEEE 1584, IEEE 3000 series, IEEE 80, NFPA 921 | Engineering basis; "recognized and generally accepted good engineering practice" |
| Owner/insurer | FM Global data sheets, corporate specs | Contractual |

### Step 2 - Scope boundary checks
- NEC 90.2: covers premises wiring (public and private, including customer-owned substations); excludes installations under exclusive control of an electric utility for generation, transmission, distribution (those fall under NESC).
- NESC: utility supply and communication lines, substations, utilization equipment under utility control.
- NFPA 70E: safe work practices for employees on premises wiring (not installation requirements); utility T&D work -> OSHA 1910.269 and NESC Part 4.
- OSHA 1910 Subpart S design requirements (1910.302-.308) apply to installations; 1910.331-.335 safe work practices.

### Step 3 - Topic-to-document map (premises, US)
| Topic | Primary | Supporting |
|---|---|---|
| Installation wiring | NEC | UL listings, NEMA, IEEE 3001.x |
| Safe work practices, arc flash | NFPA 70E, OSHA 1910.331-.335 | IEEE 1584, NFPA 70E Annexes |
| Maintenance | NFPA 70B (standard since 2023 edition) | NETA MTS/ATS, manufacturer |
| Fire alarm | NFPA 72 | IBC/IFC 907, NFPA 101, UL 864 |
| Lightning | NFPA 780 | UL 96A, IEC 62305 |
| Industrial machinery | NFPA 79, NEC 670 | UL 508A, ANSI B11, ISO 13849 |
| Hazardous locations | NEC 500-506 | NFPA 497/499, API RP 500/505, IEC 60079 |
| Emergency/standby power | NEC 700/701/702, NFPA 110, NFPA 111 | NFPA 99 (healthcare) |
| Grounding | NEC 250 | IEEE 3003.x (replaces withdrawn IEEE 142), IEEE 80, IEEE 81 |
| Power quality / voltage | ANSI C84.1 | IEEE 519, IEEE 1159, IEEE 1100 |
| Short circuit / protection | IEEE 3002.3, 3004.x, C37 series | NEC 110.9/110.10, 240 |
| Energy | IECC, ASHRAE 90.1 | Title 24 (CA) |
| Signs/labels | ANSI Z535.1-.6 | NEC 110.16, 110.21, 110.24; NFPA 70E 130.5(H) |
| Fire investigation | NFPA 921, NFPA 1033 | ASTM E860/E1188 |
| Lockout/tagout | OSHA 1910.147 (non-electrical energy), 1910.333(b) (electrical) | NFPA 70E Art. 120, ANSI/ASSP Z244.1 |
| Construction sites | OSHA 1926 Subpart K (1926.400-.449) | NEC 590 (temporary power) |

IEEE 3000 "dot" series (successor to the color books):
| Series | Subject | Replaces content of |
|---|---|---|
| 3001.x | Design of industrial and commercial power systems | 141 Red, 241 Gray |
| 3002.x | Power systems analysis (load flow, short circuit, motor starting) | 399 Brown |
| 3003.x | Grounding | 142 Green |
| 3004.x | Protection and coordination | 242 Buff |
| 3005.x | Emergency and standby power | 446 Orange |
| 3006.x | Reliability | 493 Gold |
| 3007.x | Operations, maintenance and safety | 902 Yellow |

### Step 4 - Edition control
- Determine the edition adopted at permit date (NFPA maintains an NEC adoption map; states adopt on different cycles, some with amendments or skip editions).
- Current editions at the time of writing (confirm on the publisher's site before citing):
| Document | Recent editions | Current | Next (expected) |
|---|---|---|---|
| NFPA 70 (NEC) | 2020, 2023 | 2026 (most states still enforce 2020 or 2023) | 2029 |
| NFPA 70E | 2021, 2024 | 2027 (issued April 2026) | 2030 |
| NFPA 70B | 2019 (recommended practice), 2023 (first as a standard) | 2026 | 2029 |
| NFPA 72 | 2019, 2022 | 2025 | 2028 |
| NFPA 780 | 2020, 2023 | 2026 | 2029 |
| NFPA 110 | 2019, 2022 | 2025 | 2028 |
| NFPA 921 | 2021 | 2024 | 2027 |
| NESC (IEEE C2) | 2017 | 2023 | 2028 (cycle moved to 5 years) |
- OSHA incorporates by reference specific editions (often older); a newer consensus edition may be used to demonstrate equal or greater protection.
- Record: document, edition, section, adoption source, amendment notes.

### Step 5 - Citation rules
- Cite as "NEC 2023, 110.26(A)(1)" or "NFPA 70E-2024, 130.5(H)"; use Table/Figure numbers exactly.
- Distinguish mandatory text ("shall") from permissive ("shall be permitted") and informational notes/annexes (not enforceable).
- Do not paste copyrighted tables in deliverables; reference them and summarize the requirement. Free read-only access exists for many NFPA codes on nfpa.org; OSHA text is public domain (ecfr.gov).
- When code and standard conflict: the adopted law governs; note the conflict and request AHJ interpretation (NEC 90.4 gives AHJ interpretation authority).
- Section numbers move between editions (e.g., NEC 2026 relocated Article 220 load calculations to Article 120); always pair a citation with its edition.

### Step 6 - Change impact assessment
For a new edition: list changed sections relevant to the scope -> classify impact (design, procedure, training, labeling, equipment) -> effective date for the project -> action owner.
| Edition | Example changes to screen |
|---|---|
| NEC 2023 | 110.16(B) detailed arc flash label (with date applied) now for service and feeder-supplied equipment rated 1000 A or more (2020: service equipment 1200 A or more); new Articles 235, 245, 305, 315 gather over-1000 V requirements |
| NEC 2026 | Article 220 -> Article 120; Article 235 deleted and redistributed to 245 and 265-270; Chapter 8 no longer stands alone |
| NFPA 70E-2024 | 130.5(H) label must be durable for the environment; Table 130.5(C) column renamed "Operating Condition" tied to normal operating condition (110.4(D)) |
| NFPA 70E-2027 | Additional person required for justified energized work under a permit; Chapter 3 reorganized (DC, batteries, capacitors - per published change summaries) - re-map internal procedure references |
| NFPA 70B-2026 | Continuous thermal monitoring may satisfy IR thermography; new transfer switch chapter |

### Step 7 - Standards register
Columns: ID, title, edition, status (current/superseded), adopted by, applicable sites/scope, owner, next review, access (subscription/library), notes. Review annually and on new edition release.

### Step 8 - Workflow for answering a code question
1. Restate the question with jurisdiction, edition, occupancy, voltage and ownership.
2. Identify the governing document(s) and scope article (e.g., NEC Chapters 1-4 apply generally, modified by Chapters 5-7; in NEC 2023 and earlier, Chapter 8 stands alone except where referenced - NEC 90.3; NEC 2026 removed that independence).
3. Find the specific section; read definitions (NEC Art. 100) - many disputes are definition disputes.
4. Check exceptions, informational notes and cross-references; check local amendments.
5. Answer: requirement, citation, practical compliance option(s), and any judgment call needing AHJ concurrence.

### Step 9 - Frequently confused pairs
| Pair | Distinction |
|---|---|
| Listed vs labeled vs approved | Listed = in a certifier's list; labeled = mark attached; approved = acceptable to the AHJ |
| Grounded vs grounding conductor | Grounded = neutral/system conductor; equipment grounding conductor = fault return path |
| Qualified person (NEC/70E) vs licensed electrician | Qualification is task-specific skills and safety training, not a license |
| NFPA 70E PPE category vs arc rating | Category is a table-based PPE set; arc rating is the cal/cm2 value of clothing |
| IEEE 1584 vs NFPA 70E | 1584 calculates; 70E prescribes work practices and PPE |
| NFPA 72 vs IBC 907 | IBC/NFPA 101 say WHEN a system is required; NFPA 72 says HOW to install it |
| NRTL listing vs UL | OSHA recognizes several NRTLs (UL, CSA, Intertek/ETL, TUV, etc.); a UL standard can be certified by another NRTL |
| Service point vs service equipment | Service point = utility/premises boundary (NESC on the supply side); service equipment = customer disconnect (NEC) |

## Checks & common mistakes
- Citing the latest edition when the jurisdiction enforces an older one (or vice versa).
- Treating informational notes or annexes as mandatory.
- Applying NEC to utility-owned facilities or NESC to customer-owned premises wiring.
- Assuming NFPA 70E is "not enforceable" - OSHA cites 1910.335 / General Duty Clause using 70E as evidence.
- Quoting IEEE color books as current (replaced by the IEEE 3000 series; color books withdrawn but still referenced).
- Using IEC values (e.g., 230/400 V, IEC 60364) on US projects without a code path.
- Training staff on a new NFPA 70E edition but leaving company procedures citing old section numbers.
- Assuming federal facilities follow the local adoption - agencies (e.g., UFC, GSA P100) set their own editions.
- Paraphrasing a table value from memory - always verify against the adopted document.

## Output template
```markdown
# Applicable Codes & Standards - <Project / Question>
Jurisdiction: <> | Permit date: <> | Facility: <> | Prepared: <>
## 1. Governing hierarchy and scope boundary (NEC vs NESC vs OSHA)
## 2. Codes & standards list
| Document | Edition | Section(s) relevant | Status (law/adopted/voluntary/contract) | Source of adoption | Notes |
## 3. Answer to the specific question (with exact citations)
## 4. Conflicts / interpretation requests to AHJ
## 5. Edition-change impacts and actions
| Change | Section | Impact area | Action | Owner | Due |
```

## Standards referenced
NFPA 70 (NEC), NFPA 70E, NFPA 70B, NFPA 72, NFPA 79, NFPA 99, NFPA 101, NFPA 110, NFPA 497, NFPA 499, NFPA 780, NFPA 921; IEEE C2 (NESC); OSHA 29 CFR 1910 Subpart S, 1910.147, 1910.269, 1926 Subpart K; IEEE 3000 series, IEEE 80, 519, 1584-2018; ANSI C84.1; ANSI Z535; UL 508A, UL 864, UL 96A; IBC/IFC, IECC, ASHRAE 90.1; NETA ATS/MTS.

## Worked example
Question: "Customer-owned 13.2 kV substation at a Texas manufacturing plant - which documents govern design, maintenance and safe work?"
- Ownership = customer -> NEC applies to installation (NEC 90.2 covers customer-owned substations), including Art. 225, 230, 240, 250, 450, 490 and 110 Part III (over 1000 V); in NEC 2023 also Art. 235, 245, 305, 315.
- Edition: check Texas statewide adoption for the permit date and the city's local amendments; record both.
- Safe work: OSHA 1910 Subpart S + current NFPA 70E (2027; note if the company ESP is still on 2024); if plant electricians also work on utility-like overhead lines, OSHA 1910.269 practices may be applied per 1910.269 scope notes.
- Maintenance: NFPA 70B-2026 (electrical maintenance program, condition assessment), NETA MTS intervals.
- Protection/arc flash studies: IEEE 3002.x / 3004.x and IEEE 1584-2018; labels per NFPA 70E 130.5(H) and NEC 110.16.
- Utility interface (service point, metering, protection settings): utility tariff/service rules and NESC on the utility side of the point of delivery.
- Deliverable: standards register with 18 entries, two AHJ interpretation requests (grounding grid touch/step criteria via IEEE 80; fence grounding).

### Second example - edition gap on a multi-state program
Owner runs identical 2,000 A switchboard rollouts in three states: A on NEC 2020, B on NEC 2023, C on NEC 2026.
- Arc flash labeling: state A requires the 110.16(B) detailed label only on service equipment >= 1200 A; states B and C also on feeder-supplied equipment >= 1000 A -> adopt the stricter rule program-wide (one label spec).
- Load calc citations: "220.87" in A/B becomes Article 120 in C -> keep a cross-reference column in the register.
- Safe work: one company ESP on NFPA 70E-2027 for all sites (70E is not tied to building-code adoption).
- Output: register flags 3 section-number deltas and 1 requirement delta; action owner and due date for each.
