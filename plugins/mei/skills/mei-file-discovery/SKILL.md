---
name: mei-file-discovery
description: Find project files on the MEI P drive - search rules by document purpose, milestone and authority, the standard project folder template (PROJECT-FOLDER-MAP.md), known numbering conflicts, variations observed in live projects, and the legacy Electrical 00-16 workspace layout. Use when asked to locate a drawing, specification, calculation, submittal or other project record, or to interpret a project folder path.
---
# File discovery

Runs in: local. Only a local thread reaches the P drive.

Use this playbook to locate project files. Use the [folder map](PROJECT-FOLDER-MAP.md) as a starting point and the document-control rules (`mei-document-control`) to verify authority. Search only within the named project and its approved NAS/SharePoint locations.

## Search in this order

1. **Start from the register and the request.** Establish the deliverable ID, market/discipline, purpose (working source, review evidence, submission, issue, or record), milestone and revision. Use the project profile's verified NAS root and SharePoint site/library/folder. Do not construct a UNC by replacing `P:` with a presumed server prefix: mapped roots may start above `Projects`, and approved UNC paths can include `Public\Projects`.
2. **List metadata before reading content.** Use explicit locators first; otherwise enumerate immediate project folders and select only the relevant semantic branches below. Compare names case-insensitively and normalize whitespace/punctuation for candidate matching only; retain the real paths. Treat a numeric prefix as a hint, not an identifier. Check a matching milestone/package subfolder before declaring an immediate folder empty.
3. **Narrow the search.** Start within two levels under the selected branch, using the sheet/tag, section number, milestone, package or submittal ID and likely extensions. If nothing fits, inspect approved sibling locations or one targeted deeper branch at a time; stop when scope or access is unclear. Never crawl the whole share, adjacent projects, or unrelated administrative folders. Skip OS metadata, temporary/lock files, `.bak`, `.log`, autosaves, and backup/archive folders for normal discovery. Do not follow reparse points or execute or auto-open `.lnk`/`.url` files.
4. **Verify the candidate, then read the minimum necessary.** A verified shortcut can point to the canonical SharePoint item; an unresolved shortcut is a lead, not a document or permission to follow it. Check the owner, register/transmittal, milestone, version and issue status. A filename, file extension, date, and folder label do not establish authority. Ask for clarification if copies disagree. Never upload, modify, or publish as part of a search.
5. **Return a short evidence list.** For each candidate give the locator, authority/status, revision or `unverified`, why it matches, and what remains missing. Record branches checked and distinguish `not found in checked scope`, `not accessible`, and `not checked`. Save verified project-specific aliases and document locators in the private project profile, not in Git.

## Candidate locations by intent

| Intent | Where to start | Where to check next |
|---|---|---|
| Current specification section | Specifications > Spec Sections; approved linked SharePoint Word document | Reference Material for templates only; milestone Deliverables or Bid Set for the issued baseline |
| Issued specification or drawing package | Respective Specifications/CAD > Deliverables > matching milestone/addendum; issue register or transmittal | Bid > Bid Set/Addendum for bid authority; Construction > Conformed Documents for final conformed records |
| Drawing edit, redline or backcheck | CAD > discipline folder for native sources; CAD > QA_QC > QA or QC for review state | CAD > Reference Materials for backgrounds; other owner-confirmed CAD subfolders for plots or project-specific runs |
| I/O list, control narrative or interface | Design > I&C Design and approved SharePoint location | Design > Programming for working schedules; Spec Sections for package tables; CAD > I&C for drawings. Separate datapoints from PLC/HMI project files. Do not open or run programming artifacts during ordinary search. |
| Calculations, technical reports, equipment data | Design > relevant discipline, Reports, or Equipment Data | Project Management > OPCC for cost opinions; standalone preliminary report branches, milestone packages and approved linked files |
| Client comments, meeting decision, or schedule | Communications > Customer Comments, Meetings, or correspondence; Project Management > Schedule | Approved SharePoint decision register; distinguish a discussed item from an accepted decision |
| Vendor review, RFI, or change record | Construction > Shop Drawings/Submittals, RFIs, Change Orders/Field Orders; search package IDs and responses | Specifications and issued drawings establish review basis; Design > Equipment Data is supplemental and not approval evidence |
| Closeout and as-recorded information | Construction > Substantial completion, manuals, training, witnessed results, or conformed records; CAD > Record drawings | Project Management > Closeout. Verify the requested as-built, record, conformed, or acceptance status independently. |

## What the authorized sample projects showed

Three water/wastewater roots were reachable. The review used read-only folder names, extensions and filename cues, initially through the immediate subfolders of each top-level branch, then deeper within selected specification deliverable, bid and construction branches. It did not open live files or resolve shortcut targets. No project identities, file titles or shortcut targets are included here.

- Core branches were recognizable, but one project inserted a report branch before Bid and Construction, shifting their top-level numbers while retaining older child numbering. Extra CAD, communications, design and administrative branches also occurred. Some roots held loose PDFs, Office files or images. Check names and the immediate root when the expected branch does not fit.
- Working specification sections contained Word files, PDFs, Excel schedules and occasional shortcuts. Two sampled milestone trees contained files only after looking deeper; one held more than 400 entries, mostly PDF and Word. Search the named issue or package before scanning contents.
- CAD discipline folders contained DWGs alongside backups, logs and plots; one bounded branch scan surfaced over 500 `.bak` files. QA/QC and extra drawing branches contained many PDFs; variants included sheet-set/model files. Filter noise before ranking candidates and verify CAD dependencies separately.
- Design folders held calculation workbooks, PDFs, design reports, vendor documents and links. I/O-related names appeared in both design and specification areas. Shortcuts were observed in contract, schedule, specification, CAD reference and design/report areas; their destinations and authority were not verified.
- Some sampled bid branches yielded no files within the bounded sweep, and one construction shop-drawing branch held PDF and Word records. Neither observation establishes where another project's bid, RFI or submittal records live.

These are Water/Wastewater observations, not a validated Transportation filing pattern.

## Legacy Electrical AI workspace layout

An earlier Electrical workspace (`ENGINEERING PROJECTS`: `00 AI STANDARDS`, `01 PROJECT TEMPLATES`, `02 ACTIVE PROJECTS`, `03 COMPLETED PROJECTS`, `04 SHARED ENGINEERING RESOURCES`) used a numbered 00–16 project structure. It is not the P-drive template. Use this table only to interpret a folder or reference that follows it; file new work per the [folder map](PROJECT-FOLDER-MAP.md). Shared-library contents: shared resources (`mei-shared-resources`).

| Folder | Record purpose | Subfolders |
|---|---|---|
| 00 AI Project Instructions | AI instructions, project context, decision/issue/change registers | Approved Context; Superseded Context |
| 01 Project Information | Scope, proposal, schedule, contacts, meetings, utility coordination | Budget and Schedule; Contacts and Responsibilities; Meetings; Permits and Utility Coordination; Scope and Proposal |
| 02 Basis of Design and Reports | Basis of design, assessments, memorandums, design reports, OPCC | Basis of Design; Condition Assessments; Design Reports; Preliminary Design Reports; Technical Memorandums; OPCC (01 Working Estimates, 02 Quantity Takeoffs, 03 Quotes and Pricing Support, 04 Review and Comments, 05 Issued Estimates) |
| 03 Electrical Drawings | Working drawings and model references; CAD/model dependencies retained | CAD; Details and Sections; Lighting and Grounding; One Lines and Risers; PDF Working; Revit and Model References; Schematics and Interconnections; Site and Floor Plans |
| 04 Electrical Calculations | Calculations and supporting study files | Arc Flash; Conductors OCPD and Voltage Drop; Conduit Fill; Energy and Life Cycle Cost; Grounding; Lighting Photometrics; Loads and Demand; Motors and VFDs; Short Circuit and Coordination; Transformers and Generators; UPS and Batteries |
| 05 Specifications | Working specifications and review/reference sections | Reference Sections; Review; Working |
| 06 Vendor and Manufacturer Data | Vendor product information and quotes; reviewed construction submissions go in 10 | Cable Conduit and Grounding; Generators and ATS; Lighting; MCCs and VFDs; Switchgear and Switchboards; Transformers; Vendor Quotes |
| 07 Existing Conditions and References | Existing-condition evidence, received originals, surveys, record drawings | Existing Studies; Field Notes; Received Source Files; Record Drawings; Site Photos; Surveys |
| 08 AI QAQC Reviews | AI review inputs, unverified findings, engineer verification evidence | AI Findings Unverified; Closed Findings; Engineer Verification; Review Inputs |
| 09 Engineering Comments and Markups | Human comments, markups and response closure | Client; Interdisciplinary; Internal; Responses and Closeout |
| 10 Submittals and Deliverables | Formal submissions, issued sets, construction submittals, RFIs, testing, transmittals | Construction Submittals; Design Submissions; Issued Documents; Record Documents; RFIs; Testing and Commissioning; Transmittals |
| 11 Correspondence and Coordination | Correspondence and interdisciplinary coordination | Civil; Client; Controls SCADA; Mechanical and Process; Meeting Records; Structural; Utility |
| 12 Electrical Schedules and Lists | Equipment, panel, circuit, cable, conduit, luminaire and motor schedules | Circuit and Cable Schedules; Conduit Schedules; Load and Equipment Lists; Luminaire Schedules; Motor and VFD Schedules; Panelboard Schedules |
| 13 Fire Pump and Special Systems | Fire pump, fire alarm, emergency power, other special systems | Emergency and Standby Power; Fire Alarm; Fire Pump; Hazardous Locations; Security and Communications |
| 14 Instrumentation and Controls | Instrumentation, controls, SCADA, networks, control panels | Control Narratives; Control Panel Drawings; Instrument Data; IO Lists; Loop and Interconnection Diagrams; Network Architecture; PLC and SCADA |
| 15 Client Standards and GoBys | Client standards, approved examples, approved deviations | Approved GoBys; Client Standards; Deviations and Approvals |
| 16 AI Working Files | Separate engineer AI work areas, unapproved drafts and scripts | Draft Outputs; Engineer 01; Engineer 02; Review Ready; Scripts Not Approved |

In that layout project-level registers lived in 00, issue-specific evidence in its discipline folder with a link from the register, and transmittal and revision information stayed with issued packages. No folder name implied technical approval, restricted access or a verified code requirement.
