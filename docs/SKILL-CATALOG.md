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
| `plugins/mei/scripts/mei-p.ps1` | The one script that writes to the P drive. Run by the command skills, or by Claude with the PowerShell tool in a local thread. Prints one line |

## Skills in `mei`

Start and rules:

| Skill | Holds |
|---|---|
| [mei-start](../plugins/mei/skills/mei-start/SKILL.md) | Which skill to load for which request; how they stack; limits that always apply; preflight at the start of every session |
| [mei-engineering-rules](../plugins/mei/skills/mei-engineering-rules/SKILL.md) | Rules for every task; how the skills layer; MBROH assessment format |
| [mei-coordination](../plugins/mei/skills/mei-coordination/SKILL.md) | Coordinator and threads, start of a session, request classification, routing, writing the packet, risk, local or cloud thread, inline or delegated or hand-off, verification, cross-discipline requests, record keeping |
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
| [mei-project-records](../plugins/mei/skills/mei-project-records/SKILL.md) | Project records as JSON files: types, IDs, fields, reading through `index.json`, writing; fields of the firm's native forms | `schemas/` (12 JSON Schemas, including the check-out register entry) |
| [mei-document-control](../plugins/mei/skills/mei-document-control/SKILL.md) | SharePoint and P-drive handling; version identity by SHA-256; Mode A copy-out and Mode B work in place through `mei-p.ps1`; the register and expiry; naming, issue and release, migration | |
| [mei-file-discovery](../plugins/mei/skills/mei-file-discovery/SKILL.md) | Finding files on the P drive | `PROJECT-FOLDER-MAP.md` |
| [mei-project-setup](../plugins/mei/skills/mei-project-setup/SKILL.md) | What each system holds; the project workspace; each engineer's Claude Code project; the shared Claude Project for chat users; project profile; surfaces | |
| [mei-config](../plugins/mei/skills/mei-config/SKILL.md) | The one place that names the SharePoint site, library, reference and release folders; the settings and mode table `mei-p.ps1` reads; the release check; how each surface reaches the library and the P drive | |
| [mei-quality-review](../plugins/mei/skills/mei-quality-review/SKILL.md) | QA/QC gates, QA markup and QC backcheck, finding lifecycle, what blocks release | |
| [mei-task-templates](../plugins/mei/skills/mei-task-templates/SKILL.md) | 15 firm task templates for recurring deliverables | |
| [mei-shared-resources](../plugins/mei/skills/mei-shared-resources/SKILL.md) | Firm templates, forms, go-by specifications | `shared-resource-index.csv` |
| [mei-markets](../plugins/mei/skills/mei-markets/SKILL.md) | Transportation and Water/Wastewater overlays | |
| [requirements-basis](../plugins/mei/skills/requirements-basis/SKILL.md) | Which codes, editions, owner and utility criteria govern | |

Command skills. Typed by the engineer in a local thread; hidden from Claude (`disable-model-invocation: true`), so they cost nothing in the skill list. Each is one line that runs `mei-p.ps1` and returns its one output line:

| Command | What the script does |
|---|---|
| [/mei-checkout](../plugins/mei/skills/mei-checkout/SKILL.md) `<file>` | Mode A: copy the P file to `work\`, register it, make the P file read-only. Registers a new file already placed in `work\` |
| [/mei-publish](../plugins/mei/skills/mei-publish/SKILL.md) `[file ...]` | Mode A: put accepted work copies on P after the fingerprint check. With no file, every checked-out file whose work copy differs |
| [/mei-reject](../plugins/mei/skills/mei-reject/SKILL.md) `<file>` | Mode A: drop an unpublished change (work copy restored from P), or undo the last publish (the replaced version back on P and in the work copy) |
| [/mei-checkin](../plugins/mei/skills/mei-checkin/SKILL.md) `[file ...]` | Mode A: final publish if needed, clear read-only, end the check-out |
| [/mei-open](../plugins/mei/skills/mei-open/SKILL.md) `<file> [xref ...]` | Mode B: snapshot the P file and its xrefs into `work\` and register the session |
| [/mei-close](../plugins/mei/skills/mei-close/SKILL.md) `[file ...]` | Mode B: snapshot again and end the session |
| [/mei-rollback](../plugins/mei/skills/mei-rollback/SKILL.md) `<file>` | Mode B: put the snapshot taken at open back on P, only if P still matches the state at close |
| [/mei-status](../plugins/mei/skills/mei-status/SKILL.md) `[start]` | List open check-outs and sessions, mine and others'; my expired entries; conflict copies. `start` (preflight) also closes my Mode B sessions left open |

Every verb that writes to P is one of these commands; Claude cannot start them. The script's other verbs, `status` and `release` (preflight), `log` and `expire`, have no command and are run by Claude ([multi-user workflow](./MULTI-USER-WORKFLOW.md)).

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
| The names and descriptions of 20 skills (the eight command skills are not listed) | The body of that skill | A discipline file, a supporting procedure, a record schema, a library topic, a task-template file, a brief |

A typical deliverable task reads: `mei-start`, `mei-engineering-rules`, `mei-coordination`, `mei-task-packet`, one role skill, one discipline file, one brief, one or two library topics, and the records and sources the packet names.

## Not loaded by Claude

`docs`, `tests`, `templates`, `managed-settings`, `AGENTS.md`, `CLAUDE.md`, `.gitignore`, `_FromClaude`, `_FromGithubCopilot`, `README.md`, `OPEN-ITEMS.md`, the maintainer bootstrap and the model selection guide. The engineer pastes the [project instructions](../templates/PROJECT-INSTRUCTIONS.md) into their Claude Code project, so Claude reads that text there, not from the repository. The design is in the [multi-user workflow](./MULTI-USER-WORKFLOW.md) and [Architecture](./ARCHITECTURE.md); setup is in [SharePoint and organization setup](./SHAREPOINT-CONFIG.md); releases in [Release](./RELEASE.md).
