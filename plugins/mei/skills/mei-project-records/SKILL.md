---
name: mei-project-records
description: MEI project database and record schemas - record types and IDs for deliverables, documents, requirements, decisions, interfaces, issues, tasks and findings, the register files in the project workspace and the hash guard for writing them, plus fields for kickoff, meeting minutes, OPCC and the filing register. Use when reading, answering from, or proposing changes to project coordination records.
---
# Project records

Two things are defined here: the project database that TaskMaster reads and proposes changes to, and the fields of the firm's native forms and templates. Maintain real records in the project workspace, never in Git.

## Project database

The project database is the set of coordination records that persists between chats. It lives in the project workspace (`mei-project-setup`), as the register files below, until an approved SharePoint List or a designated versioned team document replaces them. A copy in Claude Project knowledge is working context, not the record. TaskMaster reads these records, answers from them, and proposes changes; a named human accepts each change.

IDs are `<project number>-<prefix>-<nnn>`, never reused, never renumbered. Use the project's own scheme if the profile defines one.

| Record | Prefix | Fields |
|---|---|---|
| Project profile | - | Identity, market, disciplines, phase, NAS root, SharePoint locations, working root and workspace, plugin source, team and roles, reviewers, document controller, publisher. One per project |
| Deliverable | `DEL` | Title; discipline; type (drawing set, specification section, calculation, report, I/O list, OPCC, submittal response); milestone; owner; reviewer; status; due; canonical document ID |
| Document | `DOC` | Title; authority type (SharePoint-native / NAS-native); locator; current version (SHA-256, per `mei-document-control`); issue label if issued; modified time; owner; status (working / in review / issued / superseded); related shortcut, staged copy or issued copy |
| Requirement | `REQ` | Document; edition; adopted or contractual basis; jurisdiction or owner; verified source; verified by; date; status. See requirements basis (`requirements-basis`) |
| Decision | `DEC` | Decision; basis and source; decided by; date; status (proposed / approved / superseded); affected deliverables |
| Interface | `INT` | Item (tag, signal, feeder, penetration, section); owning discipline; receiving discipline; agreed value or responsibility; source and version; status (open / agreed / changed); affected deliverables |
| Issue | `ISS` | Question or problem; raised by; date; owner; needed by; status (open / answered / closed); resolution and source |
| Task | `TSK` | Packet revision; role and discipline; deliverable; dispatch mode; sources and versions; outcome; reviewer; status (planned / dispatched / returned / verified / superseded); brain version (the plugin version in use, when known) |
| Finding | task ID + `F` | Fields in task packet (`mei-task-packet`); status (unverified / confirmed / rejected / closed); verifier; closure evidence |

Record rules:

- A record states a fact with its source and version, or it is marked `proposed`.
- Design values stay in the canonical engineering document. A record points to them; it does not become a second copy.
- Superseded entries are kept and marked, not deleted.
- Contract, budget, billing and contact data are not copied into the database or into Claude context by default.

### Register files

One CSV file per record type in `_mei\records\` in the project workspace. UTF-8, a header row, one record per row, fields quoted where they hold a comma, quote or line break. SharePoint's version history keeps every earlier state of each file. The profile is `_mei\profile.md`. IDs do not change if the storage later changes.

| File | Header row |
|---|---|
| `DEL.csv` | `id,title,discipline,type,milestone,owner,reviewer,status,due,canonical_doc_id` |
| `DOC.csv` | `id,title,authority_type,locator,version_sha256,issue_label,modified,owner,status,related_locators` |
| `REQ.csv` | `id,document,edition,basis,jurisdiction_or_owner,verified_source,verified_by,date,status` |
| `DEC.csv` | `id,decision,basis_and_source,decided_by,date,status,affected_deliverables` |
| `INT.csv` | `id,item,owning_discipline,receiving_discipline,agreed_value_or_responsibility,source_and_version,status,affected_deliverables` |
| `ISS.csv` | `id,question_or_problem,raised_by,date,owner,needed_by,status,resolution_and_source` |
| `TSK.csv` | `id,packet_revision,role,discipline,deliverable_id,dispatch_mode,sources_and_versions,outcome,reviewer,status,brain_version` |
| `FINDINGS.csv` | `id,location,source_a,source_b,observation,type,impact_class,governing_basis,uncertainty,proposed_owner,proposed_action,status,verifier,closure_evidence` |

Reading and writing:

1. **Read.** At the start of a chat hash each register file (`mei-document-control`) and keep the hashes. The as-of statement for a register is its modified time and its version.
2. **Propose.** Draft the new or changed row and show it to the engineer as `proposed`.
3. **Write under the hash guard.** After the engineer accepts, hash the register again.
   - Same hash as read: write. Append a new row; change an existing row's status or fields in place; never delete a row. Hash the file again and report the new version.
   - Different hash: someone else changed the register. Read it again, check the proposal against the new content, show the engineer what changed, then write.
   - A sync conflict copy of a register is present (a second file with the computer's or a person's name added): stop. The engineer resolves it.
4. **Next ID.** The highest existing number for that prefix plus one, taken from the register as just read.
5. **No file access on this surface.** Give the engineer the complete row to add, and treat the record as `proposed` until they confirm it is in the register.

A specialist never reads or writes the registers.

## Native forms and templates

The firm's native forms sit in the project folder template on the P drive (`Project Folder Template_Current`; tree and folder purposes are in `mei-file-discovery`, PROJECT-FOLDER-MAP.md). Use the native file from the project's own folder. The fields below let an agent draft content for the form; they do not replace it. Contract, budget, billing and contact data stay access-controlled and are not copied into shared Claude context by default.

### Project kick-off form

- Location: `1.1 Contract_Budget`. Current form: `New_MEI Project Kick Off Form - 12.8.25 v2.pdf`. An earlier Word form (v4) is marked old and outdated.
- The fields below are copied from the v4 Word form. An earlier reading of the current PDF noted two additions, an Admin-assigned project number and team roles. Confirm every field against the current PDF before use.
- Instruction on the form: the MEI PM fills it out and sends it to the Admins, including the contract and LOE if available.

| Section | Fields |
|---|---|
| Header | Date (date the form is submitted to the Admin team); Project Name (Client Name - Project Name) |
| Client | Client Name; Client PM; Client email and phone; Client project number |
| Prime | Prime name; Prime PM; Prime email and phone |
| MEI | MEI PM |
| Contract | Contract signed; sent to client (if yes to both, enter the contract date); Contract amount; Contract type (Lump Sum or Time and Materials) |
| Service category (select all that apply) | Electrical; I&C; PLC/HMI Programming; Construction Management & Inspection; Transportation Services |
| Mbroh team | Employees to be given BQE Core access |
| Timeframe (estimated dates) | Design start; Design completion; Construction start; Construction completion |
| Project information | Project scope/overview (including study, report, design, construction services and start-up services); Other firms involved in the project; Subconsultants and service provided |
| Additional information | Completed at or below budget? Completed on schedule? Anything that makes the project innovative or unique? |
| Marketing use and promotion | Should the project be added to the Mbroh website (Y/N)? Is it an update to an existing project on the website (Y/N)? Are images, drawings or maps available? If yes, they go to the marketing contact named on the form |
| Admin checklist | CIO sent; Contract / LOE filed in 1.1; Form filed in folder 1.1 |

Marketing answers do not authorize a website update, external disclosure or image reuse.

### Meeting minutes template

- Location: `2.2.2 Meeting Minutes`. File name pattern: `TEMPLATE Client Phase - Project Name_Meeting Type Meeting Minutes Date.docx`.
- The template file carries sample text from a past project. Replace it; never copy it into another project's minutes.

| Part | Content |
|---|---|
| Memo header | TO (client); DATE (MM/DD/YYYY); FROM (MEI PM); PROJECT; SUBJECT (meeting); MEETING DATE (MM/DD/YYYY) |
| Title | MEETING MINUTES |
| Attendees | Grouped by firm: Mbroh (MEI); subconsultant; client |
| Comments statement | "Please communicate any comments, changes and/or revisions to the attached meeting minutes directly to Preparer within five (5) working days of receipt." |
| Minutes | Opening line: "The following minutes reflect our understanding of the" meeting, then Discussion Topics as `Topic 1: <title>`, `Topic 2: <title>` and so on, each followed by its notes |
| Action items | Table with columns Item, Description, Responsibility |

Verify notes before circulation. Record decisions separately as `DEC` proposals with their source; a discussion is not an approval.

### OPCC workbook

- Location: `1.7 OPCC`, `OPCC Template.xlsx`. The template carries example line items from a past project; clear them before use.
- Sheets: `INPUT DATA HERE` is the only entry sheet. `Summary by Discipline (AUTOCALC)` and `Detail by Site (AUTOCALC)` calculate from it; nothing is typed into them.
- Header on the input sheet: CLIENT; Project Name; title `Opinion of Probable Construction Cost - <phase>`, for example Preliminary Engineering Report.
- Input columns: DESCRIPTION (from SOW) | SITE/BUILDING | UNITS | QTY | UNIT COST | TOTAL COST | CLASS TOTAL | Sub. Subcontracted lines are marked `(Sub)`.
- Units pick list: CY, EA, FT, LF, LS, NO, SF.
- Classes under PLANT IMPROVEMENTS: A General Facility (Demolition; Structural and Architectural); B Process Mechanical; C HVAC/Mechanical; D Electrical & Instrumentation (Incoming System and following groups; I&C).
- Total cost is quantity times unit cost; each class total sums its lines; the two summary sheets roll the same lines up by discipline and by site.
- The workbook holds about 490 formulas across the three sheets. They are not reproduced here. Keep the native workbook, enter data only on the input sheet, and check both rollups against the detail. No example price or allowance in it is a default.

### Filing and document register

Deliverable ID, market and discipline, phase, issue purpose, revision, owner, canonical path or item, related shortcut and evidence of issue. Use `mei-file-discovery` for candidates and variations. The register, not the folder structure, records authority.

### Contract Center shortcuts

`1.1 Contract_Budget` and `1.2 Sub-Contracts` each hold a `Contract Center` shortcut. Do not follow or copy it; the authorized location comes from Admin.
