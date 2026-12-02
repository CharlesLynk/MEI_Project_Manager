---
name: mei-project-records
description: MEI project records - the project profile and the deliverable, document, requirement, decision, interface, issue, task and finding records kept as JSON files in the project workspace, their IDs, fields and schemas, how to read them through index.json and how to write them safely, the check-out register entry, plus the fields of the firm's kick-off form, meeting minutes template, OPCC workbook and filing register. Use when reading, answering from, or proposing changes to project records.
---
# Project records

Runs in: local for writing. A cloud thread may read records through the Microsoft 365 connector and never writes them.

Two things are defined here: the project records that carry a project between sessions and people, and the fields of the firm's native forms and templates. Real records live in the project workspace, never in Git.

## Project records

The coordination records that persist between sessions. They are files in the project workspace on SharePoint (`mei-project-setup`), one JSON file per record. The record types, fields and IDs stay the same if the firm later adopts a document-management system. A copy in project memory or a Claude Project's knowledge is working context, not the record. You read these records, answer from them and propose changes; a named human accepts each change.

```text
<project workspace>\_mei\
  profile.json                      the project profile; one per project
  records\<TYPE>\<record id>.json   one record per file; TYPE is DEL, DOC, REQ, DEC, INT, ISS, TSK or FND
  records\index.json                one entry per record; a cache rebuilt from the records
  checkouts\<key>.json              check-out register, written only by mei-p.ps1 (mei-document-control)
  tasks\<task id>\                  packet-r<n>.md and result-r<n>.md (mei-task-packet)
```

IDs are `<project number>-<prefix>-<nnn>`, never reused, never renumbered. A finding's ID is its task ID followed by `-F<nn>`. Use the project's own scheme if the profile defines one.

| Record | Prefix | Fields |
|---|---|---|
| Project profile | - | Identity, market, disciplines, phase, NAS root, SharePoint library and workspace, status page, approved destinations, team and roles, reviewers, document controller, the person who issues deliverables. One per project, in `profile.json` |
| Deliverable | `DEL` | Title; discipline; type (drawing set, specification section, calculation, report, I/O list, OPCC, submittal response); milestone; owner; reviewer; status; due; canonical document ID |
| Document | `DOC` | Title; authority type (SharePoint-native / NAS-native); locator; current version (SHA-256, per `mei-document-control`); issue label if issued; modified time; owner; status (working / in review / issued / superseded); related shortcut, staged copy or issued copy |
| Requirement | `REQ` | Document; edition; adopted or contractual basis; jurisdiction or owner; verified source; verified by; date; status. See requirements basis (`requirements-basis`) |
| Decision | `DEC` | Decision; basis and source; decided by; date; status (proposed / approved / superseded); affected deliverables |
| Interface | `INT` | Item (tag, signal, feeder, penetration, section); owning discipline; receiving discipline; agreed value or responsibility; source and version; status (open / agreed / changed); affected deliverables |
| Issue | `ISS` | Question or problem; raised by; date; owner; needed by; status (open / answered / closed); resolution and source |
| Task | `TSK` | Packet revision; role and discipline; deliverable; mode (local thread / cloud thread / inline / delegated / hand-off); sources and versions; outcome; reviewer; status (planned / in progress / returned / verified / superseded); brain version (the commit of the MEI plugins in use, when it can be read) |
| Finding | `FND` | Task ID; the finding fields in task packet (`mei-task-packet`); status (unverified / confirmed / rejected / resolved / closed / exception accepted, as in `mei-quality-review`); verifier; closure evidence |

Record rules:

- A record states a fact with its source and version, or it is marked `proposed`.
- Design values stay in the canonical engineering document. A record points to them; it does not become a second copy.
- Superseded records are kept and marked, not deleted.
- Contract, budget, billing and contact data are not copied into the records or into Claude context by default.

### Record files

- UTF-8 JSON, one object per file. The file name is the record ID plus `.json`.
- Every record carries `id`, `type`, the fields of its type, `created_at`, `created_by`, `updated_at`, `updated_by`, and `history`: one entry per change (`at`, `by`, `change`, `source`), newest last. Times are ISO 8601 with offset.
- Field names, types and allowed values are in the schema for the type, in this skill's `schemas` folder. Read the schema before writing a record of that type. Validate the record against it where a code tool is available.
- A value that is not known is `null`. Add no field the schema does not have.
- SharePoint's version history keeps every earlier state of each file. IDs do not change if the storage later changes.

| Schema file | Describes |
|---|---|
| `schemas/project.schema.json` | `_mei\profile.json` |
| `schemas/DEL.schema.json`, `DOC`, `REQ`, `DEC`, `INT`, `ISS`, `TSK`, `FND` | One record type each |
| `schemas/index-line.schema.json` | One entry of `records` in `_mei\records\index.json` |
| `schemas/checkout.schema.json` | One check-out register entry in `_mei\checkouts\`, written only by `mei-p.ps1` |

### Reading

1. Read `profile.json`, then `records\index.json`. It is one JSON object: `built_at` (time of the rebuild), `count` (number of record files it was built from) and `records`, an array with one entry per record: `id`, `type`, `status`, `title`, `owner`, `updated_at`. `title` is the record's summary field: the title of a deliverable or document, the document of a requirement, the decision, the interface item, the question or problem, the role and deliverable of a task, the observation of a finding.
2. Answer "what is open", "what is due" and similar from the index. Open a record file only when the task needs its fields. Never read a whole record folder into the conversation.
3. The records are the truth and the index is a cache. Rebuild it when `count` differs from the number of record files, when a record you opened disagrees with its entry, or when a sync conflict copy of it exists. To rebuild: list `records\<TYPE>\` for every type, read each record, write the object with one entry per record sorted by ID. Use a code tool where one is available. A conflict copy of `index.json` (and only of the index) may be deleted after a rebuild, because the index holds nothing the records do not.
4. The as-of time of a record is its `updated_at`. The as-of time of the index is its `built_at`.
5. A cloud thread reading through the Microsoft 365 connector finds `index.json` and the record files by name and reads them as plain text. It reports the `built_at` it read.

### Writing

Only a local thread writes records.

1. **Propose.** Draft the new or changed record and show it to the engineer as `proposed`.
2. **Write after the engineer accepts.**
   - New record: list `records\<TYPE>\` now. The next ID is the highest number there plus one. Create the file so that the write fails if a file of that name already exists (in PowerShell, `[IO.File]::Open("<path>", 'CreateNew', 'Write', 'None')`); never use a tool that overwrites. If it fails, someone else took the number: list again and take the next. Never overwrite a record file with a different record.
   - Changed record: read the file again. If its `updated_at` is later than when you first read it, show the engineer what changed and confirm the proposal still applies. Then write the whole record with the changed fields, a new `updated_at` and `updated_by`, and one more `history` entry.
   - Never delete a record file. A superseded record keeps its file and takes the status `superseded`.
3. **Leave the index.** Do not update `index.json` on every write: one shared file written by several engineers in one day produces OneDrive conflict copies. Readers rebuild it when it is stale (Reading, step 3).
4. **Sync conflict copy of a record present** (a second file with a computer's or a person's name added): stop. The engineer resolves it. Another computer can take the same number before OneDrive shows its file here, so after writing a new record, list its folder once more and report any conflict copy.
5. **No file access on this surface.** Give the engineer the complete record as JSON to save, and treat it as `proposed` until they confirm it is in the workspace.

One record per file means two engineers adding records rarely write the same file. Two engineers taking the same number, or changing the same record, at the same moment is the case step 2 and step 4 catch.

A delegated specialist and a cloud thread never write the project records.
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
