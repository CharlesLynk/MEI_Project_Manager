---
name: mei-shared-resources
description: Catalog of MEI reusable templates, forms, reference documents and specification go-by sources, with source and approval classes and a searchable file index (shared-resource-index.csv). Use when a task needs a firm template, assessment form, calculation workbook, CAD block catalog, utility standard, or a go-by specification section.
---
# Shared engineering resource library

Runs in: either. The index is in this skill's folder; the files are read from `_Claude\reference` by a local thread, or through the Microsoft 365 connector.

Catalog of the firm's reusable templates, forms, references and specification sources in the `ENGINEERING PROJECTS` shared library, as indexed on 2026-11-19. The files are not in the plugin. Firm standards used regularly are in the reference folder on SharePoint (`mei-config`), listed at the end.

- File-level index: [shared-resource-index.csv](shared-resource-index.csv), 1,529 relative paths. Search it by section number, equipment name, client or manufacturer; do not load it whole.
- Library root: not recorded. Obtain the current approved locator from the project profile or the resource owner before citing a path. The inventory proves a file existed on the inventory date, not that it is present, current or approved now.
- Placement in the library does not establish engineering approval. Source names such as Mbroh, CDM, TRA or Vendor do not establish approval or current applicability. Older references are retained, not declared superseded; age alone is not the rule.
- Record edition, source, project applicability and reviewer for anything reused. Preserve native, vendor and source-package filenames where renaming could break links.
- Stored engineer seal templates never imply approval.

## Project templates (`01 PROJECT TEMPLATES`)

| Collection | Contents |
|---|---|
| Electrical Assessment Forms | MBROH assessment forms (Word): Conduits; Generator; HVAC; Lighting System; Power Distribution Equipment (two differing versions, both retained for comparison); Transformer |
| Building Heat Rejection Form | Folder present; no files inventoried |
| Electrical Drawing Checklists | `DRAWING CHECKLIST.csv` |
| Engineering Cost Estimates | `OPCC Template.XLSX`; `Electrical Estimating & PM Spreadsheet.xlsx`; `COST ESTIMATE TEMPLATE.csv` |
| Excel Calculation Templates | `CONDUIT SIZE CALCULATOR.xlsx`; `Distr. Equip Load Calculations.xlsx`; `Electrical Sizing Spreadsheet.xlsx`; `HVAC Heat Load calculation forms.xlsx`; `Panel Schedules\PANELBOARDS.xlsx`; `CALCULATION REVIEW TEMPLATE.csv` |
| QAQC Review Templates | `QAQC FINDINGS.csv` |
| Word Report Templates | `MBROH ASSESSMENT TEMPLATE.md` |

Workbooks and forms were organized, not recalculated, tested or technically approved. Verify formulas and links in the native application before adopting one as a company template.

Cost-estimate starter rules: document scope, estimate date and class, quantity basis, and local labor and pricing sources. Calculate material and labor extensions with checked formulas. Identify tax, freight, contractor overhead/profit, escalation, contingency and allowances separately without double-counting. Do not invent prices. Record exclusions, uncertainty and reviewer.

## Shared references (`04 SHARED ENGINEERING RESOURCES`)

| Collection | Files | Contents |
|---|---|---|
| CAD Standards | 4 | Electrical Blocks: MEI20 block catalog (two page sizes), template sheet drawing index |
| Codes and Standards | 16 | NEC/NFPA 70 (incl. 2017 code and handbook), NFPA 820 (2016, 2020), NEMA MG 1-2016, NEMA VE 2-2018, NESC 2017, IEEE 3003.1-2019, IEEE 141, API 12F, IES RP-8-22 and lighting standards, hazardous location chart, motor control seminar |
| Utility Company Standards | 25 | Electric utility guidelines: CenterPoint (service standards, primary service, harmonics, customer emergency generation and secondary load transfer), ONCOR (service guidelines 2010/2014/2021, underground distribution, manhole and duct), Denton Municipal Electric, RUS bulletins 1724E/1726C/1728F, lineman's field manual |
| Controls and Cybersecurity References | 10 | AWWA cybersecurity guidance 2019, NCCIC/ICS-CERT defense in depth, NIST SP 800-37r2, 800-82r2, 800-160 v1/v2, PCII procedures manual, reference standards list, firm cybersecurity technical memo |
| Electrical Equipment References | 2 | Eaton power system design basics; MCC layout |
| Engineering Manuals | 3 | Allen-Bradley manual; Kearney fuse sizing chart; Schneider motor protection selection table (redmarked) |
| Engineering Reference Projects | 1 | Imported design report: electrical design, main distribution |
| Manufacturer Cut Sheets | 26 | Eaton B-Line cable tray catalog; Allen-Bradley SMC-50 soft starter package; S&C Vista underground distribution switchgear |
| Training and Presentations | 13 | Eaton seminars (NEC 2023, metering, switchgear modernization, arc flash solutions, harmonics, energy transition, ethics); fire alarm systems training; inspector exam prep; Rockwell water/wastewater digital trends |
| Company Collateral | 12 | Brochure; Dallas, Houston and OKC letterhead; service pages (all, construction management and inspection, cybersecurity, electrical engineering, I&C, oil and gas, SCADA, transportation) |
| Master Specifications | 1,394 | See below |
| Client Standards; Electrical Assessment Documents; Electrical Specifications; Engineering Utilities; Panelboards; Standard Details | 0 | Folders present; no files inventoried |

Codes and standards files are editions the firm holds, not editions adopted for any project. Use the project requirements register (`requirements-basis`).

## Master specifications: source and approval classes

| Class | Files | Rule |
|---|---|---|
| Approved Company Masters | 0 | Intentionally empty. Place a section here only after reviewer approval. |
| Client and Utility Requirements | 497 | Owner-specific collections: City of Austin master specs and details (126), DWU (262), TRA (100), City of Houston (7), City of Fort Worth (1), NTMWD (1). Verify project applicability and revision. |
| Consultant Reference Specifications | 265 | CDM (80), GAI Electrical (72), GAI Instrumentation (14), HDR masters (35), MWH (64). Preserve source identity and internal package structure. |
| Vendor Guide Specifications | 26 | Manufacturer starting material, not project-ready sections. |
| Pending Review | 600 | Mbroh Source Collection (265: Instrumentation 174, Electrical 47, electrical spec data sheets 40), Legacy Specifications (254), MS Source Package (50), Division 1 (21), Additional Instrumentation (5), unclassified (4), revision records (1). None approved or superseded. |
| Historical and Superseded | 0 | Intentionally empty pending an owner decision. |
| MasterFormat and Section Indexes | 5 | CSI numbering and 1995-to-2012 conversion references; retain their editions. |

Formats are mostly Word (`.doc` 764, `.docx` 297), PDF (336), plus `.rtf`, `.wpd`, `.dwg` and spreadsheets. Check relative links before using a relocated source collection.

Using a library section as a go-by: record its class and source in the specification source/change matrix, treat its values as candidate text, and reconcile every requirement with the project basis. See `mei-specifications`.

## Firm standards in the reference folder

Locations are folders under `<lib>\_Claude\reference\` as defined in `mei-config`. Read in place, read-only. If the folder is empty or the file is not there, report it as not provided and continue only with what the packet supplies.

| Standard | Used by | Folder |
|---|---|---|
| MEI CAD standard: layers, title block, sheet numbering, symbol legend | `mei-cad`, all disciplines | `reference\cad` |
| Approved company master specifications | `mei-specifications` | `reference\specifications` |
| Owner tag-naming conventions | `mei-working-papers` (instrumentation.md), `mei-cad` (instrumentation.md), `mei-conflict-detection` (instrumentation.md) | `reference\owners\<owner>` |
| Owner HMI and alarm standards | `mei-working-papers` (instrumentation.md), `mei-specifications` (instrumentation.md) | `reference\owners\<owner>` |
| Submittal review stamp and disposition wording | `mei-submittal-review` | `reference\submittals` |
| Current approved kickoff form, OPCC workbook and meeting-minutes template | `mei-working-papers`, `mei-coordination` | `reference\forms` |
| Starter checklists and registers (drawing checklist, calculation review, cost estimate) | All | `reference\starter-records`. If empty, use the record types in `mei-project-records` |
