# Agent and skill catalog

**Status:** Draft. **Version:** the Git commit of this repository. **Approval:** Pending MEI discipline and document-control owners.

Map for maintainers and engineers. Claude does not load this file: it finds agents and skills by `name` and `description`.

## Layout

The repository is a Claude plugin marketplace named `mbroh`. It lists one plugin, `mei`, whose files are in `plugins/mei`. Only that folder is installed; everything else in the repository is for maintainers and people.

| Path | What it is to Claude |
|---|---|
| `.claude-plugin/marketplace.json` | Marketplace file. Lists the plugin `mei` and where it is |
| `plugins/mei/.claude-plugin/plugin.json` | Plugin manifest. It carries no version: the Git commit is the version |
| `plugins/mei/settings.json` | Makes `taskmaster` the main agent when the plugin is enabled |
| `plugins/mei/agents/<agent>.md` | An agent definition. Frontmatter `name`, `description`, `skills` (preloaded); the body is the agent's standing instructions, its brain. The agent is known by `name` |
| `plugins/mei/skills/<skill-name>/SKILL.md` | An Agent Skill. Frontmatter `name`, `description`; the body loads when the skill is used. Other files in the folder are its supporting files. The folder name equals `name` |

Every skill folder sits directly under `plugins/mei/skills/`. The groupings below exist only in this catalog and in the [standards index](./STANDARDS-INDEX.md). Agents and skills refer to each other by name, never by path.

## Agents

| Agent | Definition | Preloaded skills |
|---|---|---|
| `taskmaster` | [agents/taskmaster.md](../plugins/mei/agents/taskmaster.md) | `mei-engineering-rules`, `mei-task-packet`, `mei-project-records`, `mei-document-control`, `mei-quality-review` |
| `cad` | [agents/cad.md](../plugins/mei/agents/cad.md) | `mei-engineering-rules`, `mei-task-packet` |
| `conflict-detection` | [agents/conflict-detection.md](../plugins/mei/agents/conflict-detection.md) | `mei-engineering-rules`, `mei-task-packet` |
| `generalist` | [agents/generalist.md](../plugins/mei/agents/generalist.md) | `mei-engineering-rules`, `mei-task-packet` |
| `specifications` | [agents/specifications.md](../plugins/mei/agents/specifications.md) | `mei-engineering-rules`, `mei-task-packet` |
| `submittal-review` | [agents/submittal-review.md](../plugins/mei/agents/submittal-review.md) | `mei-engineering-rules`, `mei-task-packet` |

`taskmaster` is the main agent of a session. The other five are specialists it dispatches with a task packet. Specialists cannot dispatch further agents.

## Discipline skills

Each adds discipline content on top of one agent's brain. Civil skills are coordination and review only.

| Agent | Electrical | Instrumentation (I&C) | Civil |
|---|---|---|---|
| `cad` | [cad-electrical](../plugins/mei/skills/cad-electrical/SKILL.md) | [cad-instrumentation](../plugins/mei/skills/cad-instrumentation/SKILL.md) | [cad-civil](../plugins/mei/skills/cad-civil/SKILL.md) |
| `conflict-detection` | [conflict-detection-electrical](../plugins/mei/skills/conflict-detection-electrical/SKILL.md) | [conflict-detection-instrumentation](../plugins/mei/skills/conflict-detection-instrumentation/SKILL.md) | [conflict-detection-civil](../plugins/mei/skills/conflict-detection-civil/SKILL.md) |
| `generalist` | [generalist-electrical](../plugins/mei/skills/generalist-electrical/SKILL.md) | [generalist-instrumentation](../plugins/mei/skills/generalist-instrumentation/SKILL.md) | [generalist-civil](../plugins/mei/skills/generalist-civil/SKILL.md) |
| `specifications` | [specifications-electrical](../plugins/mei/skills/specifications-electrical/SKILL.md) | [specifications-instrumentation](../plugins/mei/skills/specifications-instrumentation/SKILL.md) | [specifications-civil](../plugins/mei/skills/specifications-civil/SKILL.md) |
| `submittal-review` | [submittal-review-electrical](../plugins/mei/skills/submittal-review-electrical/SKILL.md) | [submittal-review-instrumentation](../plugins/mei/skills/submittal-review-instrumentation/SKILL.md) | [submittal-review-civil](../plugins/mei/skills/submittal-review-civil/SKILL.md) |

Supporting procedures inside discipline skills:

| Trigger | Skill | File |
|---|---|---|
| Electrical code review of a frozen drawing or calculation set | `generalist-electrical` | [NEC-REVIEW.md](../plugins/mei/skills/generalist-electrical/NEC-REVIEW.md) |
| Draft or review an LV motor, starter or VFD circuit or package | `generalist-electrical` | [MOTOR-DRIVE-REVIEW.md](../plugins/mei/skills/generalist-electrical/MOTOR-DRIVE-REVIEW.md) |
| Draft or revise an I/O list | `generalist-instrumentation` | [IO-LIST.md](../plugins/mei/skills/generalist-instrumentation/IO-LIST.md) |
| Reconcile points across package, drawing, controls and SCADA sources | `conflict-detection-instrumentation` | [POINT-INTERFACE-REVIEW.md](../plugins/mei/skills/conflict-detection-instrumentation/POINT-INTERFACE-REVIEW.md) |

## Shared skills

| Skill | Subject | Supporting files |
|---|---|---|
| [mei-engineering-rules](../plugins/mei/skills/mei-engineering-rules/SKILL.md) | Rules for every agent; how brains and skills layer | |
| [mei-task-packet](../plugins/mei/skills/mei-task-packet/SKILL.md) | Packet, result report, finding fields | |
| [mei-quality-review](../plugins/mei/skills/mei-quality-review/SKILL.md) | Deliverable QA/QC: gates, QA markup and QC backcheck, finding lifecycle | |
| [mei-task-templates](../plugins/mei/skills/mei-task-templates/SKILL.md) | Firm task templates for building packets | |
| [mei-project-records](../plugins/mei/skills/mei-project-records/SKILL.md) | Project database record types and IDs; register files and the hash guard for writing them; fields of the firm's native forms | |
| [mei-document-control](../plugins/mei/skills/mei-document-control/SKILL.md) | SharePoint and P-drive handling; version identity by SHA-256; pull, work, check, push of working copies; naming, release, migration | |
| [mei-file-discovery](../plugins/mei/skills/mei-file-discovery/SKILL.md) | Finding files on the P drive | `PROJECT-FOLDER-MAP.md` |
| [mei-project-setup](../plugins/mei/skills/mei-project-setup/SKILL.md) | What GitHub, the P drive, SharePoint and a Claude session each hold; the project workspace; installing the plugin; project profile; Claude surfaces; sharing by plan | |
| [mei-shared-resources](../plugins/mei/skills/mei-shared-resources/SKILL.md) | Firm templates, forms, go-by specifications | `shared-resource-index.csv` |
| [mei-markets](../plugins/mei/skills/mei-markets/SKILL.md) | Transportation and Water/Wastewater overlays | |
| [mei-topic-routing](../plugins/mei/skills/mei-topic-routing/SKILL.md) | One row per topic skill with its full description, for TaskMaster to match a request to a topic. Generated from the topic skills; gate 9.5 keeps it in step | |

## Technical skills

[Standards index](./STANDARDS-INDEX.md): three domain briefs, `requirements-basis`, and 50 topic skills, each with a `TASKS.md` of 20 task templates.

## Skills in use on one task

Example: a 480 V feeder sizing worksheet for a wastewater plant.

| Layer | In use |
|---|---|
| Agent | `generalist` |
| Preloaded | `mei-engineering-rules`, `mei-task-packet` |
| Discipline skill | `generalist-electrical` |
| Domain brief | `electrical-domain-brief` |
| Market | `mei-markets` |
| Topic skills | `low-voltage-design`, `cable-sizing` |

Layering and precedence are defined once, in `mei-engineering-rules`.

## Not agent content

`docs`, `tests`, `CLAUDE.md`, `_FromClaude`, `_FromGithubCopilot`, `README.md`, `OPEN-ITEMS.md`, the Copilot maintainer bootstrap and the model selection guide are for people and maintainers. Claude loads only `plugins/mei`. How the repository, the P drive, SharePoint and Claude connect is drawn in the [system map](./SYSTEM-MAP.md).
