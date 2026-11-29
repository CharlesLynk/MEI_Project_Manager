# Legacy source crosswalk

Maintainers only; not agent context. Records where every file family in the legacy `Reference_Files\00 AI STANDARDS` folder (160 files) went. That folder was deleted on 2026-11-26 after the checks below were re-run; this file is the remaining record of it. The project folder template snapshot is covered in its own section below.

Migration rule: copy the content, change the structure. Technical detail (tables, formulas, constants, checks, templates, worked examples) is carried at full fidelity. Only packaging is removed: repeated personas and disclaimers, duplicate file formats, product installation directions and one-time administrative logs.

## Where each source went

| Legacy source | New home | Treatment |
|---|---|---|
| `01 Master Engineering Instructions\Electrical Engineering Master Super Prompt - Modified.md`, Part 1 | [Shared engineering rules](../plugins/mei/skills/mei-engineering-rules/SKILL.md); practice context in the [Electrical domain brief](../plugins/mei/skills/electrical-domain-brief/SKILL.md) | Every rule carried: clarify, assumptions, unit traps, citations, calculation format, sanity ranges, safety, limits, consultant thinking, response format, MBROH format, summaries, never-do list, change approval |
| Same file, Part 2 (install in Claude, ChatGPT, Gemini, other) | [Claude Project setup](../plugins/mei/skills/mei-project-setup/SKILL.md) | ChatGPT, Gemini and generic-model install steps not carried |
| Same file, Part 3 (10 starter questions) | [Engineering behavior tests](../tests/ENGINEERING-BEHAVIOR.md) | Carried verbatim as test prompts |
| `01 ...\SHARED AI ENGINEERING INSTRUCTIONS.md` | [Shared engineering rules](../plugins/mei/skills/mei-engineering-rules/SKILL.md); record handling in [Document Control](../plugins/mei/skills/mei-document-control/SKILL.md) | Merged with the master prompt. Its 2026-11-19 revision governs where the two differ: AI does not claim a PE license; adopted or contractual editions, not the newest |
| `02 Electrical Design Standards\STANDARDS REGISTER.csv` | [Requirements basis](../plugins/mei/skills/requirements-basis/SKILL.md) | Columns and four starter rows carried |
| `03 NEC Review Procedures\NEC REVIEW PROCEDURE.md` | [NEC review](../plugins/mei/skills/generalist-electrical/NEC-REVIEW.md) | All five steps carried; linked to topic modules |
| `04 Claude Skills\Department *\NN-topic\SKILL.md` (50) | `skills\<topic>\SKILL.md`; table below | Body carried line for line. Removed: the repeated review line (96 occurrences). Fixed: `\&` escapes. Added: link to `TASKS.md`. Each topic is again one skill folder named for the skill, as in the legacy package |
| `04 ...\Original Skill Packages\20 standards references SKILL.zip` | [standards-references](../plugins/mei/skills/standards-references/SKILL.md) | Same content as the loose skill 20 with cleaner Markdown; used as the source for that module |
| `04 ...\README.md`, `Original START HERE.md` | This guide | Package description and skill/command install options not carried. Department grouping replaced by discipline grouping |
| `05 Engineering Prompt Library\Department 1–5 *.md` (1,000 prompts) | `skills\<topic>\TASKS.md` (50 files, 20 templates each) | Each prompt split into ID, Use when, Request, Deliver. Removed: `Use the <skill> skill if available. Act as a senior electrical engineer.` prefix |
| `05 ...\All Commands.md`, `BeeftextCheatSheet.csv`, `Beeftext-Engineering-Library\Master-Index.csv`, `Imports\*.json` (50) | Same task files | Duplicate formats of the same 1,000 prompts (verified identical). The Beeftext shortcut is kept as each template's ID. Beeftext UUIDs, timestamps and import settings not carried |
| `05 ...\Beeftext-Engineering-Library\README.md` | Not carried | Beeftext import directions. A combo can be rebuilt from a task template: keyword = `:` + ID, snippet = Request + ` Deliver: ` + Deliver |
| `05 ...\PROMPTS.md` (4 firm prompts) | [MEI core task templates](../plugins/mei/skills/mei-task-templates/SKILL.md) | The four prompts are carried in full as the Request and Deliver of four templates; nine more firm templates were added on 2026-11-26 |
| `06 AI QAQC Procedures\AI QAQC PROCEDURE.md` | [TaskMaster QA/QC](../plugins/mei/skills/mei-quality-review/SKILL.md) | All six gates carried, then expanded on 2026-11-26 with the QA markup and QC backcheck cycle from the filing template, roles, finding lifecycle and release blockers |
| `07 AI Automation Procedures\AUTOMATION RULES.md` | [Document Control](../plugins/mei/skills/mei-document-control/SKILL.md), Automation and scripts | Every rule carried |
| `08 GPT Agents ...\<Department> - GPT.md` (5) | [Electrical](../plugins/mei/skills/electrical-domain-brief/SKILL.md), [I&C](../plugins/mei/skills/instrumentation-domain-brief/SKILL.md) and [specialty systems](../plugins/mei/skills/specialty-systems-domain-brief/SKILL.md) domain briefs | Deliverable types, critical inputs, calculation types, sanity ranges, unit traps, document lists, safety triggers, limits, output sections and closing lines carried. Automation department split across the three disciplines. Shared rules stated once in the engineering rules. Conversation starters moved to tests |
| `08 ...\How to Create Your GPTs.md` | Acceptance checks in [engineering behavior tests](../tests/ENGINEERING-BEHAVIOR.md); usage tips in the [README](../README.md) | ChatGPT builder steps, capability toggles and upload lists not carried |
| `09 Workspace Administration\CURRENT FILE MANIFEST.csv` | [Shared resource index](../plugins/mei/skills/mei-shared-resources/shared-resource-index.csv) and [catalog](../plugins/mei/skills/mei-shared-resources/SKILL.md) | Template and shared-library paths carried (1,529). Sizes, hashes and the rows describing `00 AI STANDARDS` itself not carried |
| `09 ...\CURRENT FOLDER TREE.txt`, `Original Package Records\DIRECTORY LIST.txt`, `FOLDER TREE.txt` | [File discovery](../plugins/mei/skills/mei-file-discovery/SKILL.md), legacy Electrical AI workspace layout | 00–16 project structure and subfolders carried |
| `09 ...\Previous Guidance\**` (project structure, Claude project instructions, cost estimate, specification library and migration READMEs; migration mapping) | [Engineering rules](../plugins/mei/skills/mei-engineering-rules/SKILL.md) (task start, handoff); [Document Control](../plugins/mei/skills/mei-document-control/SKILL.md) (record states, migration steps and log fields); [shared resources](../plugins/mei/skills/mei-shared-resources/SKILL.md) (specification classes, cost-estimate rules) | Rules carried once. Superseded snapshot copies of the same READMEs not carried |
| `09 ...\MOVE LOG.csv`, `FILE LOCATION AND PRESERVATION REGISTER.csv`, `README REVIEW REGISTER.csv`, `LONG PATH REVIEW.csv`, `VALIDATION SUMMARY.txt`, `CURRENT REVIEW STATUS.md`, `README.md`, `Original Package Records\PACKAGE MANIFEST.csv`, `SETUP FOLDERS ONLY.ps1`, `SETUP README.md` | Not carried | One-time records of the 2026-11-19 workspace reorganization and an `A:` drive transfer that the source itself labels historical. The long-path check is kept as a migration rule |
| `10 Document Control Standards\...\Mbroh File Naming Convention Jan 2025.txt` | [Document Control](../plugins/mei/skills/mei-document-control/SKILL.md), File naming | Carried in full with all four examples |

Superseded by the source itself and not carried: the generic naming pattern `Project Discipline Document YYYY-MM-DD RevNN Initials.ext` (replaced by the Mbroh convention), and filing by legacy folder numbers 08, 09, 10 and 16 (replaced by record states in Document Control and the P-drive template).

## Topic skills

| Legacy ID | Legacy location | Module | Tasks |
|---|---|---|---|
| 01 | `Department 1 - Design & Sizing\01-low-voltage-design` | [low-voltage-design](../plugins/mei/skills/low-voltage-design/SKILL.md) | [tasks](../plugins/mei/skills/low-voltage-design/TASKS.md) |
| 02 | `Department 1 - Design & Sizing\02-medium-high-voltage-design` | [medium-high-voltage-design](../plugins/mei/skills/medium-high-voltage-design/SKILL.md) | [tasks](../plugins/mei/skills/medium-high-voltage-design/TASKS.md) |
| 03 | `Department 1 - Design & Sizing\03-industrial-electrical-design` | [industrial-electrical-design](../plugins/mei/skills/industrial-electrical-design/SKILL.md) | [tasks](../plugins/mei/skills/industrial-electrical-design/TASKS.md) |
| 04 | `Department 1 - Design & Sizing\04-building-electrical-design` | [building-electrical-design](../plugins/mei/skills/building-electrical-design/SKILL.md) | [tasks](../plugins/mei/skills/building-electrical-design/TASKS.md) |
| 05 | `Department 1 - Design & Sizing\05-cable-sizing` | [cable-sizing](../plugins/mei/skills/cable-sizing/SKILL.md) | [tasks](../plugins/mei/skills/cable-sizing/TASKS.md) |
| 06 | `Department 1 - Design & Sizing\06-indoor-substations` | [indoor-substations](../plugins/mei/skills/indoor-substations/SKILL.md) | [tasks](../plugins/mei/skills/indoor-substations/TASKS.md) |
| 07 | `Department 1 - Design & Sizing\07-short-circuit-studies` | [short-circuit-studies](../plugins/mei/skills/short-circuit-studies/SKILL.md) | [tasks](../plugins/mei/skills/short-circuit-studies/TASKS.md) |
| 08 | `Department 1 - Design & Sizing\08-protection-coordination` | [protection-coordination](../plugins/mei/skills/protection-coordination/SKILL.md) | [tasks](../plugins/mei/skills/protection-coordination/TASKS.md) |
| 09 | `Department 1 - Design & Sizing\09-grounding` | [grounding](../plugins/mei/skills/grounding/SKILL.md) | [tasks](../plugins/mei/skills/grounding/TASKS.md) |
| 10 | `Department 1 - Design & Sizing\10-lighting-design` | [lighting-design](../plugins/mei/skills/lighting-design/SKILL.md) | [tasks](../plugins/mei/skills/lighting-design/TASKS.md) |
| 11 | `Department 2 - Safety & Compliance\11-electrical-machine-safety-reports` | [electrical-machine-safety-reports](../plugins/mei/skills/electrical-machine-safety-reports/SKILL.md) | [tasks](../plugins/mei/skills/electrical-machine-safety-reports/TASKS.md) |
| 12 | `Department 2 - Safety & Compliance\12-lightning-protection` | [lightning-protection](../plugins/mei/skills/lightning-protection/SKILL.md) | [tasks](../plugins/mei/skills/lightning-protection/TASKS.md) |
| 13 | `Department 2 - Safety & Compliance\13-arc-flash` | [arc-flash](../plugins/mei/skills/arc-flash/SKILL.md) | [tasks](../plugins/mei/skills/arc-flash/TASKS.md) |
| 14 | `Department 2 - Safety & Compliance\14-hazardous-areas` | [hazardous-areas](../plugins/mei/skills/hazardous-areas/SKILL.md) | [tasks](../plugins/mei/skills/hazardous-areas/TASKS.md) |
| 15 | `Department 2 - Safety & Compliance\15-fire-alarm` | [fire-alarm](../plugins/mei/skills/fire-alarm/SKILL.md) | [tasks](../plugins/mei/skills/fire-alarm/TASKS.md) |
| 16 | `Department 2 - Safety & Compliance\16-workplace-electrical-safety` | [workplace-electrical-safety](../plugins/mei/skills/workplace-electrical-safety/SKILL.md) | [tasks](../plugins/mei/skills/workplace-electrical-safety/TASKS.md) |
| 17 | `Department 2 - Safety & Compliance\17-training-procedures` | [training-procedures](../plugins/mei/skills/training-procedures/SKILL.md) | [tasks](../plugins/mei/skills/training-procedures/TASKS.md) |
| 18 | `Department 2 - Safety & Compliance\18-electrical-forensics` | [electrical-forensics](../plugins/mei/skills/electrical-forensics/SKILL.md) | [tasks](../plugins/mei/skills/electrical-forensics/TASKS.md) |
| 19 | `Department 2 - Safety & Compliance\19-design-reports-documentation` | [design-reports-documentation](../plugins/mei/skills/design-reports-documentation/SKILL.md) | [tasks](../plugins/mei/skills/design-reports-documentation/TASKS.md) |
| 20 | `Department 2 - Safety & Compliance\20-standards-references` | [standards-references](../plugins/mei/skills/standards-references/SKILL.md) | [tasks](../plugins/mei/skills/standards-references/TASKS.md) |
| 21 | `Department 3 - Energy & Sustainability\21-solar-pv` | [solar-pv](../plugins/mei/skills/solar-pv/SKILL.md) | [tasks](../plugins/mei/skills/solar-pv/TASKS.md) |
| 22 | `Department 3 - Energy & Sustainability\22-solar-farms` | [solar-farms](../plugins/mei/skills/solar-farms/SKILL.md) | [tasks](../plugins/mei/skills/solar-farms/TASKS.md) |
| 23 | `Department 3 - Energy & Sustainability\23-wind-energy` | [wind-energy](../plugins/mei/skills/wind-energy/SKILL.md) | [tasks](../plugins/mei/skills/wind-energy/TASKS.md) |
| 24 | `Department 3 - Energy & Sustainability\24-battery-storage-bess` | [battery-storage-bess](../plugins/mei/skills/battery-storage-bess/SKILL.md) | [tasks](../plugins/mei/skills/battery-storage-bess/TASKS.md) |
| 25 | `Department 3 - Energy & Sustainability\25-ev-charging` | [ev-charging](../plugins/mei/skills/ev-charging/SKILL.md) | [tasks](../plugins/mei/skills/ev-charging/TASKS.md) |
| 26 | `Department 3 - Energy & Sustainability\26-energy-efficiency` | [energy-efficiency](../plugins/mei/skills/energy-efficiency/SKILL.md) | [tasks](../plugins/mei/skills/energy-efficiency/TASKS.md) |
| 27 | `Department 3 - Energy & Sustainability\27-utility-rate-analysis` | [utility-rate-analysis](../plugins/mei/skills/utility-rate-analysis/SKILL.md) | [tasks](../plugins/mei/skills/utility-rate-analysis/TASKS.md) |
| 28 | `Department 3 - Energy & Sustainability\28-power-quality` | [power-quality](../plugins/mei/skills/power-quality/SKILL.md) | [tasks](../plugins/mei/skills/power-quality/TASKS.md) |
| 29 | `Department 3 - Energy & Sustainability\29-generators-ups` | [generators-ups](../plugins/mei/skills/generators-ups/SKILL.md) | [tasks](../plugins/mei/skills/generators-ups/TASKS.md) |
| 30 | `Department 3 - Energy & Sustainability\30-financial-feasibility` | [financial-feasibility](../plugins/mei/skills/financial-feasibility/SKILL.md) | [tasks](../plugins/mei/skills/financial-feasibility/TASKS.md) |
| 31 | `Department 4 - Automation, Infrastructure & IT\31-plc-automation-controls` | [plc-automation-controls](../plugins/mei/skills/plc-automation-controls/SKILL.md) | [tasks](../plugins/mei/skills/plc-automation-controls/TASKS.md) |
| 32 | `Department 4 - Automation, Infrastructure & IT\32-scada-hmi` | [scada-hmi](../plugins/mei/skills/scada-hmi/SKILL.md) | [tasks](../plugins/mei/skills/scada-hmi/TASKS.md) |
| 33 | `Department 4 - Automation, Infrastructure & IT\33-industrial-networks` | [industrial-networks](../plugins/mei/skills/industrial-networks/SKILL.md) | [tasks](../plugins/mei/skills/industrial-networks/TASKS.md) |
| 34 | `Department 4 - Automation, Infrastructure & IT\34-building-automation` | [building-automation](../plugins/mei/skills/building-automation/SKILL.md) | [tasks](../plugins/mei/skills/building-automation/TASKS.md) |
| 35 | `Department 4 - Automation, Infrastructure & IT\35-motors-drives` | [motors-drives](../plugins/mei/skills/motors-drives/SKILL.md) | [tasks](../plugins/mei/skills/motors-drives/TASKS.md) |
| 36 | `Department 4 - Automation, Infrastructure & IT\36-data-centers-it` | [data-centers-it](../plugins/mei/skills/data-centers-it/SKILL.md) | [tasks](../plugins/mei/skills/data-centers-it/TASKS.md) |
| 37 | `Department 4 - Automation, Infrastructure & IT\37-telecom-structured-cabling` | [telecom-structured-cabling](../plugins/mei/skills/telecom-structured-cabling/SKILL.md) | [tasks](../plugins/mei/skills/telecom-structured-cabling/TASKS.md) |
| 38 | `Department 4 - Automation, Infrastructure & IT\38-cctv-access-control` | [cctv-access-control](../plugins/mei/skills/cctv-access-control/SKILL.md) | [tasks](../plugins/mei/skills/cctv-access-control/TASKS.md) |
| 39 | `Department 4 - Automation, Infrastructure & IT\39-dc-battery-banks` | [dc-battery-banks](../plugins/mei/skills/dc-battery-banks/SKILL.md) | [tasks](../plugins/mei/skills/dc-battery-banks/TASKS.md) |
| 40 | `Department 4 - Automation, Infrastructure & IT\40-hvac-electrical` | [hvac-electrical](../plugins/mei/skills/hvac-electrical/SKILL.md) | [tasks](../plugins/mei/skills/hvac-electrical/TASKS.md) |
| 41 | `Department 5 - Construction, Maintenance & Management\41-electrical-maintenance` | [electrical-maintenance](../plugins/mei/skills/electrical-maintenance/SKILL.md) | [tasks](../plugins/mei/skills/electrical-maintenance/TASKS.md) |
| 42 | `Department 5 - Construction, Maintenance & Management\42-thermography` | [thermography](../plugins/mei/skills/thermography/SKILL.md) | [tasks](../plugins/mei/skills/thermography/TASKS.md) |
| 43 | `Department 5 - Construction, Maintenance & Management\43-commissioning` | [commissioning](../plugins/mei/skills/commissioning/SKILL.md) | [tasks](../plugins/mei/skills/commissioning/TASKS.md) |
| 44 | `Department 5 - Construction, Maintenance & Management\44-construction-management` | [construction-management](../plugins/mei/skills/construction-management/SKILL.md) | [tasks](../plugins/mei/skills/construction-management/TASKS.md) |
| 45 | `Department 5 - Construction, Maintenance & Management\45-electrical-cost-estimating` | [electrical-cost-estimating](../plugins/mei/skills/electrical-cost-estimating/SKILL.md) | [tasks](../plugins/mei/skills/electrical-cost-estimating/TASKS.md) |
| 46 | `Department 5 - Construction, Maintenance & Management\46-as-built-documentation` | [as-built-documentation](../plugins/mei/skills/as-built-documentation/SKILL.md) | [tasks](../plugins/mei/skills/as-built-documentation/TASKS.md) |
| 47 | `Department 5 - Construction, Maintenance & Management\47-distribution-networks` | [distribution-networks](../plugins/mei/skills/distribution-networks/SKILL.md) | [tasks](../plugins/mei/skills/distribution-networks/TASKS.md) |
| 48 | `Department 5 - Construction, Maintenance & Management\48-metering-billing` | [metering-billing](../plugins/mei/skills/metering-billing/SKILL.md) | [tasks](../plugins/mei/skills/metering-billing/TASKS.md) |
| 49 | `Department 5 - Construction, Maintenance & Management\49-electrical-sales` | [electrical-sales](../plugins/mei/skills/electrical-sales/SKILL.md) | [tasks](../plugins/mei/skills/electrical-sales/TASKS.md) |
| 50 | `Department 5 - Construction, Maintenance & Management\50-client-relations` | [client-relations](../plugins/mei/skills/client-relations/SKILL.md) | [tasks](../plugins/mei/skills/client-relations/TASKS.md) |

## Project folder template snapshot

`Reference_Files\P_Drive\Projects\Client\Project Folder Template_Current` was a copy of the firm's template folder: 77 folders and 14 files. Deleted on 2026-11-26.

| Snapshot content | New home | Treatment |
|---|---|---|
| Folder tree (77 folders) | [PROJECT-FOLDER-MAP.md](../plugins/mei/skills/mei-file-discovery/PROJECT-FOLDER-MAP.md) | Tree listed. The map shows `2.4.1` and `2.4.2` where the snapshot had `2.3.1` and `2.3.2`, and omits the snapshot's `Laptop Backup 2022-06-08\Desktop` branch; both differences are stated under Variations in the map |
| `Project Folders Template 6-16-2025.xlsx` | Same file, Folder purposes table | All 79 workbook rows copied: number, folder name, purpose as written |
| `Project Folders Template 6-16-2025.pdf` | Same | Print of the workbook; not read separately |
| `Old_Outdtd_MEI Project Kick Off  Form_v4.docx` | [mei-project-records](../plugins/mei/skills/mei-project-records/SKILL.md), Project kick-off form | Every field copied. The marketing contact's name and email were left out |
| `New_MEI Project Kick Off Form - 12.8.25 v2.pdf` | Same section | Named as the current form. Not re-read field by field; see OPEN-ITEMS OI-13. Native file is in the P-drive template, `1.1 Contract_Budget` |
| `OPCC Template.xlsx` | Same skill, OPCC workbook | Sheets, header, columns, unit list and class structure copied. About 490 formulas and the example line items were not. Native file is in the P-drive template, `1.7 OPCC` |
| `TEMPLATE Client Phase - Project Name_Meeting Type Meeting Minutes Date.docx` | Same skill, Meeting minutes template | Every part copied, including the comment-period statement. Sample text from a past project and Word formatting were not. Native file is in the P-drive template, `2.2.2 Meeting Minutes` |
| `Contract Center.url` (two) | Noted in the folder map and project records | Shortcut targets not copied |
| `.DS_Store` (five), `Thumbs.db` | None | Operating-system metadata |

## Checks run before deletion

Run on 2026-11-25 and repeated on 2026-11-26 immediately before the source was deleted.

- 49 topic skills compared with their legacy `SKILL.md` line by line: identical apart from the documented removals. The fiftieth, `standards-references`, was built from its archive copy, whose content matched the loose file.
- 1,000 task templates rebuilt into the original prompt text and matched against the Beeftext JSON copies: 1,000 of 1,000.
- `All Commands.md`, the five department files and the 50 JSON files held the same 1,000 prompts; all 1,000 shortcuts were distinct.
- 92 distinct standard and code identifiers in the master prompt and the five GPT files were searched for in the shared rules and domain briefs. All were present except edition years that had been generalized; those were restored as a source-edition line in the rules and each brief.
- Key phrases of the naming convention, standards register, automation rules, QA/QC gates and NEC review steps were confirmed present in their new homes. The NEC review procedure was missing the words "working space" and was corrected.
- The template folder tree was compared with the folder map: 77 folders against 75 listed, the differences being the four entries described above.
- Not done: technical verification of the engineering values, citations and worked examples. They are carried as written in the source.

## Deleted without being carried

| Content | Reason |
|---|---|
| Installation directions for ChatGPT, Gemini, Custom GPTs and Beeftext; the package's start-here guide | Product setup for tools this framework does not use |
| Beeftext JSON packaging: UUIDs, timestamps, matching settings; the cheat sheet and master index | Duplicate formats. The prompts and their shortcuts are kept |
| Repeated persona and disclaimer lines | Stated once in `mei-engineering-rules` |
| Sizes and SHA-256 hashes of the 1,708 files in the old workspace manifest | The paths of the shared library are kept in the resource index; hashes of files held elsewhere serve no agent |
| Move log, preservation register, README review register, long-path review, validation summary, review status, original package manifest, folder-only setup script and its README | One-time records of the 2026-11-19 workspace reorganization and an `A:` drive transfer, labeled historical by the source |
| Superseded snapshot copies of earlier READMEs | Their rules are carried once |
| Generic naming pattern `Project Discipline Document YYYY-MM-DD RevNN Initials.ext` | Replaced by the Mbroh convention in the source itself |
| OPCC workbook formulas, Word and PDF form layout | Cannot be held as text; native files remain in the P-drive template |

Open questions that came out of the migration are in [OPEN-ITEMS.md](../OPEN-ITEMS.md).
