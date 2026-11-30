---
name: as-built-documentation
description: Produces and audits electrical as-built and record documentation — field redlines, record drawings, single-line diagrams, panel schedules and circuit directories, equipment and arc-flash labeling, available fault current marking, O&M/turnover packages, and BIM record models. Use when asked to "create as-builts", "update the single-line", "field verify the electrical system", "panel schedule from a field survey", "turnover/closeout documentation", "record drawing checklist", or "label audit (NEC 110.16/110.24/408.4)".
---
# As-Built Documentation

Task templates: [tasks/as-built-documentation.md](../tasks/as-built-documentation.md)

## When to use
- Closing out a project: converting field redlines into record drawings and turnover packages.
- Field-verifying an existing facility with missing or wrong drawings (before a study, renovation, or NFPA 70B EMP).
- Updating the single-line diagram (SLD) after modifications so the short-circuit/arc-flash study stays valid.
- Auditing labels, panel directories and equipment nameplates.
- Defining BIM/record model requirements for owner handover.

## Inputs to ask for (if missing)
1. Purpose: contract closeout, field survey of existing site, study data collection, EMP.
2. Available documents: design drawings (revision), redlines, submittals, change orders, RFIs, previous SLD/studies.
3. Scope: voltage levels, buildings, which systems (power, lighting, emergency, fire alarm, low voltage, grounding).
4. Owner standards: CAD/BIM format, layer/naming standard, title block, equipment tag convention, CMMS asset IDs.
5. Access constraints: outages for opening equipment, NFPA 70E PPE, escort.
6. Deliverable format: PDF, DWG/RVT, Excel panel schedules, asset list for CMMS.

## Method
### Step 1 — Distinguish document types
| Document | Who produces | Content |
|---|---|---|
| Field redlines ("as-builts") | Contractor during construction | Deviations from design marked on a dedicated set, kept current |
| Record drawings | Contractor/A-E per contract | Clean CAD/BIM incorporating redlines, RFIs, COs, addenda |
| Field-verified survey | Engineer/technician | Existing conditions measured and observed |
| BIM record model | Contractor/VDC | Model updated to installed condition (often called "LOD 500") |
State clearly which one you deliver; record drawings do not carry the design engineer's certification of installed conditions unless contracted.

### Step 2 — Redline discipline during construction
- One master redline set in the field office, updated weekly; color code (red = add, green = delete, blue = notes).
- Capture: conduit/feeder routing changes, sizes, homeruns, panel/circuit changes, device relocations, underground with dimensions from permanent references and depths, pull boxes, ground rods, concealed items before cover-up (photograph with tape measure in view).
- Reconcile monthly against RFIs and change orders.

### Step 3 — Single-line diagram content
For each node: source (utility transformer kVA, %Z, X/R, available fault current), protective devices (type, frame/trip/settings, fuse class/size), conductors (size, material, number per phase, length, conduit), transformers (kVA, voltages, %Z, connection, grounding), equipment names and tags, generators/ATS/UPS, metering, grounding and bonding notes, normal/emergency separation. Rev block with date and what changed.

### Step 4 — Field verification survey
- Trace from service to branch panels; record nameplates (photo each), breaker frames/trips/settings, fuses, cable size/insulation/length (measure or estimate route), conduit type.
- Panel schedules: circuit number, poles, breaker size, conductor size, load description (verify by switching off only when allowed, or by circuit tracer), measured current (clamp meter).
- Flag code issues found (missing directories, double-tapped breakers, open knockouts) separately — survey ≠ inspection, but report hazards.

### Step 5 — Labels and markings audit
| Requirement | Reference |
|---|---|
| Arc-flash warning label | NEC 110.16(A); NFPA 70E 130.5(H) content: nominal voltage, arc-flash boundary, and at least one of — incident energy with working distance, PPE category, minimum arc rating of clothing, or site-specific PPE |
| Service equipment ≥ 1,200 A label | NEC 110.16(B): nominal voltage, available fault current at service OCPDs, OCPD clearing time, date label applied (or a 70E-compliant label) |
| Available fault current marking at service equipment (and date) | NEC 110.24 — update when modifications change it |
| Field-applied hazard markings durability | NEC 110.21(B) |
| Circuit directory, legible, specific | NEC 408.4(A); source of supply marking 408.4(B) |
| Multiple services/sources identification | NEC 230.2(E), 225.37, 700.7 |
| Emergency system identification | NEC 700.10(A) |
| Identification of ungrounded conductors (system voltages) | NEC 210.5(C), 215.12(C) |
| Disconnecting means identified | NEC 110.22 |

### Step 6 — Turnover package (O&M)
Record drawings (PDF + native), SLD, panel schedules, approved submittals, O&M manuals, test reports (NETA ATS, megger, GFP 230.95(C)), as-left settings files, short-circuit/coordination/arc-flash study, warranties, spare parts list, training records, permits/inspection sign-offs, asset register for CMMS (tag, make, model, serial, rating, location, install date).

### Step 7 — QA of the record set
- Cross-check: SLD ↔ panel schedules ↔ plans ↔ study model ↔ labels in field; tags identical everywhere.
- Random field audit (e.g., 10% of panels, all switchboards) to confirm accuracy.
- Version control: issue as "Record Drawing — Rev X — Date"; archive superseded sets.

### Step 8 — Keep documents alive
NFPA 70B-2023 requires an up-to-date SLD and studies within the EMP; NFPA 70E requires arc-flash risk assessment review at least every 5 years or on modification. Define a management-of-change step: any electrical modification → redline → SLD update → study check → labels updated.

### Step 9 — Minimum data fields for study-ready records
| Equipment | Fields to capture |
|---|---|
| Utility source | Available 3φ and SLG fault current, X/R, contact name, letter date |
| Transformer | kVA (base/fan), primary/secondary V, %Z, X/R if known, connection, grounding, taps |
| Cable/feeder | Size, material (Cu/Al), insulation, sets per phase, length, conduit (steel/non-metallic) |
| Breaker | Make, model, frame, sensor/plug, trip unit type, LT/ST/I/G settings, interrupting rating |
| Fuse | Class, size, manufacturer, interrupting rating, switch rating |
| Motor | hp/kW, FLA, LRA or code letter, starter type, contribution to fault |
| Generator/UPS | kW/kVA, X"d, ratings, operating modes |
Collected data feeds IEEE 1584 arc-flash and IEEE 3002.3 short-circuit models; mark every field "verified" or "assumed".

### Step 10 — Naming, photos and file conventions
| Item | Convention (adapt to owner standard) |
|---|---|
| Equipment tag | [Bldg]-[Type]-[Voltage]-[Seq], e.g., B1-PNL-480-L2A; identical on SLD, label, CMMS, study model |
| Photo file | [Tag]_[view]_[YYYYMMDD].jpg (nameplate, interior, trip unit, label) |
| Drawing revision | Rev letter/number + date + description + "Record Drawing" stamp; no undated revisions |
| Underground | Dimensions from 2 permanent references (building corner, monument) + depth to top of duct/cable |
| GPS / survey | Survey-grade coordinates (state plane) for handholes, splices, duct bank bends where owner requires |
| Native files | DWG/RVT plus PDF; xrefs bound; layers per U.S. National CAD Standard or owner standard |

### Step 11 — Field survey safety and limits
- Opening panel covers is energized work exposure: follow 70E risk assessment, PPE per label, qualified persons only.
- Do not operate breakers to "trace" circuits in occupied/critical facilities without the owner's approval and switching plan; use a circuit tracer or clamp readings.
- Record what was not accessible (locked rooms, energized MV compartments) as "not verified" — never fill gaps from old drawings silently.

### Step 12 — Record-set acceptance review (owner/A-E side)
| Check | Accept when |
|---|---|
| Every RFI, CO, ASI and addendum affecting Div 26 is reflected | Cross-reference log shows sheet/rev for each |
| SLD matches field labels and study model | 100% of switchboards/MCCs, ≥ 10% random panels verified |
| Panel schedules list actual breaker sizes and loads | Spot-check 5 circuits per sampled panel by tracer |
| Underground dimensioned and depth-recorded | Every bend, crossing and stub-up has 2 dimensions + depth |
| Settings files and test reports attached | As-left settings match study; NETA reports signed |
| Labels (110.16, 110.24, 408.4) installed and current | Photo of each service/switchboard label in package |
| Asset register complete | Tag, make, model, serial, rating, location, fed-from, install date |
Reject partial sets; a record set is a contract deliverable tied to retainage release in most contracts.

## Checks & common mistakes
- Issuing design drawings stamped "As-Built" with no field input.
- Underground routes without dimensions or depths — useless for future excavation.
- Panel directories reading "lights", "spare", "receptacles" (not specific per 408.4(A)).
- SLD tags not matching equipment labels or the arc-flash study model.
- Fault current label (110.24) not updated after a utility transformer change.
- Breaker settings recorded from the study, not observed as-left in the field.
- No photos of concealed work; redlines updated only at end of job.
- O&M manuals with every option in the catalog instead of the installed model.
- Record set issued without a revision/date block, so field crews cannot tell which SLD is current.
- Photos stored on personal phones instead of the project record, linked to drawing grid/location.
- Arc-flash labels missing the required content (no working distance with incident energy) or 110.16(B) labels without the date.
- "Spare" breakers that are actually feeding loads; "space" positions filled without updating the directory.
- Equipment tags changed in the field after the study model was built, breaking traceability.
- Field-verified data mixed with assumed data without a flag — the study then treats guesses as facts.

## Output template
```markdown
# Electrical Record Documentation Package — [Facility/Project] — Rev [__]
**Type:** [Redlines / Record drawings / Field-verified survey] | **Date:** [__] | **Prepared by:** [__]
## 1. Document index
| Dwg/Doc No. | Title | Rev | Date | Status |
## 2. Single-line diagram summary & change log
## 3. Equipment register (CMMS-ready)
| Tag | Type | Make/Model | Rating | Location | Fed from | Install date |
## 4. Panel schedules (verified)
## 5. Label & marking audit
| Equipment | 110.16/70E | 110.24 | 408.4 | Other | Deficiency |
## 6. Test reports & settings (as-left)
## 7. Open items / discrepancies found
## 8. Management-of-change procedure
```

## Standards referenced
NFPA 70 (NEC) 110.16(A)/(B), 110.21(B), 110.22, 110.24, 210.5(C), 215.12(C), 225.37, 230.2(E), 230.95(C), 408.4, 700.7, 700.10; NFPA 70E-2024 Article 130.5; NFPA 70B-2023 (EMP documentation, single-line diagram); IEEE 315 / ANSI Y32.2 (graphic symbols); IEEE 3002.3 and IEEE 1584-2018 (study data); U.S. National CAD Standard; AIA E203/G202 (BIM protocols); BIMForum LOD Specification; CSI MasterFormat 01 78 39 (Project Record Documents), 01 78 23 (O&M Data).

## Worked example
Field survey of a 1990s plant prior to an arc-flash study: 2,000 A, 480 V service; 14 panels; drawings last updated 2004.
- Survey 2 days, 2-person team: 1 switchboard, 3 MCCs, 14 panels, 2 dry-type transformers; 420 breaker records; 186 photos.
- Findings: SLD showed 75 kVA T-2; nameplate 112.5 kVA, 5.4 %Z (impacts downstream fault current); feeder to MCC-2 is 3 × 500 kcmil Al, not Cu as drawn; MCC-3 added in 2012 — not on any drawing.
- Utility letter: 42 kA available at service vs. 30 kA on the 110.24 label (dated 2004) → label update required, AIC check of main device triggered.
- Panel directories: 9 of 14 non-compliant with 408.4(A) (generic or blank); 7 double-tapped breakers listed as deficiencies.
- Deliverables: updated SLD Rev 5, 14 verified panel schedules (Excel), CMMS equipment register (38 assets), label audit, discrepancy list handed to arc-flash study team.

### Worked example 2 — underground redline to record drawing
New 600 A, 480 V feeder in a 4-way PVC duct bank, 310 ft, from switchgear to a parking-structure panel.
- Field redline: route shifted 6 ft north between stations 1+20 and 2+05 to avoid a storm drain; top of duct bank measured at 30 in below finished grade (photos with tape at 3 points); one added pull box at 1+60.
- Record drawing: plotted route with dimensions from building column line C/4 and the parking curb; depths at every 50 ft and at bends; pull box tag PB-07 added; conduit 4 × 4 in PVC Sch 40, 2 spare ducts noted; warning tape 12 in above duct.
- SLD: feeder length changed from 285 ft (design) to 310 ft → updated in the short-circuit/arc-flash model; voltage drop recheck 1.6% × 310/285 = 1.74%, still within design criterion.
- Turnover: redline scan, record PDF/DWG Rev R1, photo log (18 photos), pull and megger reports, and CMMS entries for PB-07 and the feeder.
