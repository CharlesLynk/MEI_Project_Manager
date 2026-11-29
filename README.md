# MEI Project Manager

This repository contains the reusable instructions for MEI's engineering agents, packaged as the Claude plugin `mei`. Start with [Claude Project setup](./plugins/mei/skills/mei-project-setup/SKILL.md) when setting up a project. For everyday work, start Claude in the project's workspace and give TaskMaster the deliverable, discipline, and any known sources.

| If you need to… | Go here |
|---|---|
| See how GitHub, the P drive, SharePoint and Claude fit together | [System map](./docs/SYSTEM-MAP.md) |
| Set up a project and identify where records belong | [Claude Project setup](./plugins/mei/skills/mei-project-setup/SKILL.md) |
| Maintain this repository with GitHub Copilot | [Copilot maintainer bootstrap](./taskmasterAgentBootstrap.md) |
| See every agent and skill, and which load together | [Agent and skill catalog](./docs/BRAIN-CATALOG.md) |
| Look up a technical topic or a task template | [Technical standards index](./docs/STANDARDS-INDEX.md) |
| Find a firm template, form or go-by specification | [Shared resources](./plugins/mei/skills/mei-shared-resources/SKILL.md) |
| See where a legacy file went | [Legacy source crosswalk](./docs/REFERENCE-GUIDE.md) |
| Run the first pilot | [Pilot procedure](./tests/PILOT.md) |
| See what is still undecided | [Open items](./OPEN-ITEMS.md) |

## What is in the library

Everything Claude loads is in `plugins/mei`. Its `skills/` folder holds 80 Claude skills, each in its own folder. Fifty are technical topics: `SKILL.md` (formulas, tables, checks, output template, worked examples) and `TASKS.md` (20 ready-made requests). Fifteen add Electrical, I&C or Civil content to one agent. Three domain briefs list the inputs, sanity-check ranges and governing documents for Electrical, I&C and adjacent specialty systems. The rest are firm-wide rules and procedures. Its `agents/` folder holds the six agents. The [catalog](./docs/BRAIN-CATALOG.md) and the [standards index](./docs/STANDARDS-INDEX.md) show how they group.

## Getting good results

- State the code edition and jurisdiction, for example "NEC 2023 as adopted in Texas". States and cities adopt different editions and amendments.
- Start with the facts: nameplate data, one-line notes, panel schedules, meter or utility data, or the PDF or Excel file itself.
- Name the deliverable format you need: calculation report, panel schedule, one-line description, table, Word or Excel file.
- Ask for the calculation and a sanity check when the stakes are high: fault current, arc flash, grounding, conductor sizing.
- You can ask for a task by its ID from a topic's `TASKS.md`, for example `feeder` or `vdrop`.
- Iterate: "re-run at 208 V", "turn this into a client report".

## How Claude uses these files

- The repository root is a Claude marketplace named `mbroh`. It offers one plugin, `mei`, in `plugins/mei`. Each file in its `agents/` folder is an agent definition. `taskmaster` is the agent an engineer talks to; it dispatches `cad`, `conflict-detection`, `generalist`, `specifications` and `submittal-review`.
- Each folder in its `skills/` folder is a Claude skill, and the folder name is the skill's name. Agents load skills by name, several at a time: a discipline skill on top of the agent's brain, then the topic skills the task needs.
- Sub-agent dispatch runs in Claude Code. In a claude.ai chat or Project, TaskMaster hands the engineer a packet to run in a new chat instead.
- Installing the plugin for a project is described in [Claude Project setup](./plugins/mei/skills/mei-project-setup/SKILL.md).

## Versions

Nobody types a version number. The plugin's version is the Git commit it was installed from, so engineers receive each commit at their next session. A project file's version is its SHA-256 hash; the labels people use (90% submittal, revision C) are still assigned by people when something is issued. The [system map](./docs/SYSTEM-MAP.md) explains both.

**Don't upload the repository as a bundle.** Claude loads only `plugins/mei`, and TaskMaster names the skills each task needs. Open questions and deferred work are tracked in [OPEN-ITEMS.md](./OPEN-ITEMS.md). Project records and client material belong in their approved project workspace, not in this repository. Before committing or distributing, confirm internal sharing and licensing with the owner.
