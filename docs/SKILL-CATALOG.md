# Skill catalog

Map for maintainers and engineers. Claude does not load this file: it finds skills by `name` and `description`, starting from `mei-start`.

## Layout

The repository is a Claude plugin marketplace named `mbroh` with two plugins. Only the `plugins` folder reaches engineers; everything else in the repository is for maintainers and people.

| Path | What it is to Claude |
|---|---|
| `.claude-plugin/marketplace.json` | Marketplace file. Lists the plugins `mei` and `mei-library` |
| `plugins/<plugin>/.claude-plugin/plugin.json` | Plugin manifest. It carries no version: the Git commit is the version |
| `plugins/<plugin>/skills/<skill-name>/SKILL.md` | A skill. Frontmatter `name`, `description`; the body loads when the skill is used. Other files in the folder are reference files, read only when the skill points to them |
| `plugins/mei/agents/<agent>.md` | An optional specialist, on surfaces that load agents. A few lines that load a role skill |

## Skills in `mei`

Start and rules:

| Skill | Holds |
|---|---|
| [mei-start](../plugins/mei/skills/mei-start/SKILL.md) | Which skill to load for which request; how they stack; limits that always apply |
| [mei-engineering-rules](../plugins/mei/skills/mei-engineering-rules/SKILL.md) | Rules for every task; how the skills layer; MBROH assessment format |
| [mei-coordination](../plugins/mei/skills/mei-coordination/SKILL.md) | Start of a conversation, request classification, routing, writing the packet, risk, inline or delegated or hand-off, verification, cross-discipline coordination, record keeping |
| [mei-task-packet](../plugins/mei/skills/mei-task-packet/SKILL.md) | Task packet, result report, finding fields, check statuses |

Role skills. Each holds `SKILL.md` and three discipline files, `electrical.md`, `instrumentation.md` and `civil.md`:

| Skill | Work | Supporting procedures |
|---|---|---|
| [mei-cad](../plugins/mei/skills/mei-cad/SKILL.md) | Drawing rough-outs, markup lists, drawing QC, record-drawing change lists | |
| [mei-conflict-detection](../plugins/mei/skills/mei-conflict-detection/SKILL.md) | Comparing documents at fixed versions; discrepancy register | `POINT-INTERFACE-REVIEW.md` |
| [mei-working-papers](../plugins/mei/skills/mei-working-papers/SKILL.md) | Calculations and calculation reviews, assessments, reports, OPCC rough-outs, lists, narratives, code research, RFI drafts, minutes | `NEC-REVIEW.md`, `MOTOR-DRIVE-REVIEW.md`, `IO-LIST.md` |
| [mei-specifications](../plugins/mei/skills/mei-specifications/SKILL.md) | Drafting, editing, revising and reviewing specification sections | |
| [mei-submittal-review](../plugins/mei/skills/mei-submittal-review/SKILL.md) | Contractor submittals against the contract | |

Support skills:

| Skill | Holds | Other files |
|---|---|---|
| [mei-project-records](../plugins/mei/skills/mei-project-records/SKILL.md) | Project records as JSON files: types, IDs, fields, reading through the index, writing; fields of the firm's native forms | `schemas/` (11 JSON Schemas) |
| [mei-document-control](../plugins/mei/skills/mei-document-control/SKILL.md) | SharePoint and P-drive handling; version identity by SHA-256; pull, work, check, push; naming, release, migration | |
| [mei-file-discovery](../plugins/mei/skills/mei-file-discovery/SKILL.md) | Finding files on the P drive | `PROJECT-FOLDER-MAP.md` |
| [mei-project-setup](../plugins/mei/skills/mei-project-setup/SKILL.md) | What each system holds; the project workspace; the shared Claude Project and its standing instructions; project profile; surfaces | |
| [mei-config](../plugins/mei/skills/mei-config/SKILL.md) | The one place that names the SharePoint site, library and reference folders; how a conversation reaches them and the P drive | |
| [mei-quality-review](../plugins/mei/skills/mei-quality-review/SKILL.md) | QA/QC gates, QA markup and QC backcheck, finding lifecycle, what blocks release | |
| [mei-task-templates](../plugins/mei/skills/mei-task-templates/SKILL.md) | 15 firm task templates for recurring deliverables | |
| [mei-shared-resources](../plugins/mei/skills/mei-shared-resources/SKILL.md) | Firm templates, forms, go-by specifications | `shared-resource-index.csv` |
| [mei-markets](../plugins/mei/skills/mei-markets/SKILL.md) | Transportation and Water/Wastewater overlays | |
| [requirements-basis](../plugins/mei/skills/requirements-basis/SKILL.md) | Which codes, editions, owner and utility criteria govern | |

Optional specialists, in `plugins/mei/agents`: `cad`, `conflict-detection`, `working-papers`, `specifications`, `submittal-review`. Each loads `mei-engineering-rules`, `mei-task-packet` and its role skill, and works from a packet in its own context.

## The library, `mei-library`

One skill, [mei-library](../plugins/mei-library/skills/mei-library/SKILL.md).

| File | Holds |
|---|---|
| `SKILL.md` | How to use the library; the three briefs; the 50 topic names by group |
| [INDEX.md](../plugins/mei-library/skills/mei-library/INDEX.md) | One row per topic: what it covers and the requests it answers |
| `topics/<topic>.md` | Method, reference data, checks, output template, worked examples |
| `tasks/<topic>.md` | 20 task templates per topic; 1,000 in all |
| `briefs/<brief>.md` | Electrical, I&C and specialty-systems working briefs |

Groups: Electrical design; studies; equipment; safety and compliance; energy; construction and maintenance; Instrumentation and controls; Specialty systems; Practice.

## What is in context, and when

| Always | When a request matches | When a skill points to it |
|---|---|---|
| The names and descriptions of 20 skills | The body of that skill | A discipline file, a supporting procedure, a record schema, a library topic, a task-template file, a brief |

A typical deliverable task reads: `mei-start`, `mei-engineering-rules`, `mei-coordination`, `mei-task-packet`, one role skill, one discipline file, one brief, one or two library topics, and the records and sources the packet names.

## Not loaded by Claude

`docs`, `tests`, `CLAUDE.md`, `.gitignore`, `_FromClaude`, `_FromGithubCopilot`, `README.md`, `OPEN-ITEMS.md`, the Copilot maintainer bootstrap and the model selection guide. The design is in [Architecture](./ARCHITECTURE.md); setup is in [SharePoint and organization setup](./SHAREPOINT-CONFIG.md).
