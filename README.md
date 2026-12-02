# MEI Project Manager

This repository holds the skills Claude uses for MEI engineering work, packaged as two Claude plugins: `mei` (firm rules, procedures and project records) and `mei-library` (the technical library). Engineers do not use the repository directly. The firm's Claude organization syncs the plugins to everyone, and each engineer works on a project in their own Claude Code project, whose local threads run on their computer.

To start work on a project: open your Claude Code project for it (set up once with the published project instructions pasted in), start a session, let the preflight check finish, and say what you need. Save to the P drive with the commands `/mei-checkout`, `/mei-publish`, `/mei-reject`, `/mei-checkin`, `/mei-open`, `/mei-close`, `/mei-rollback` and `/mei-status`. To set a project up, see [SharePoint and organization setup](./docs/SHAREPOINT-CONFIG.md) and [project setup](./plugins/mei/skills/mei-project-setup/SKILL.md).

| If you need to | Go here |
|---|---|
| Understand the design: each engineer's Claude Code project, shared workspace, P drive modes, one script for P drive writes, release check | [Multi-user workflow](./docs/MULTI-USER-WORKFLOW.md) and [project instructions template](./templates/PROJECT-INSTRUCTIONS.md) |
| Read the design explained: skills on demand, surfaces, project records, connectors | [Architecture](./docs/ARCHITECTURE.md) |
| Publish a release to `_Claude\release` | [Release](./docs/RELEASE.md) |
| Configure the organization-wide Claude Code rules | [Managed settings](./managed-settings/README.md) |
| Set up the Claude organization, SharePoint, an engineer or a project | [SharePoint and organization setup](./docs/SHAREPOINT-CONFIG.md) |
| See every skill and what loads with what | [Skill catalog](./docs/SKILL-CATALOG.md) |
| Look up a technical topic or a task template | [Library index](./plugins/mei-library/skills/mei-library/INDEX.md) |
| Find a firm template, form or go-by specification | [Shared resources](./plugins/mei/skills/mei-shared-resources/SKILL.md) |
| Maintain this repository (GitHub Copilot or Claude Code) | [Maintainer bootstrap](./taskmasterAgentBootstrap.md) |
| See where a migrated source file went | [Source crosswalk](./docs/REFERENCE-GUIDE.md) |
| Test the plugins on synthetic files | [Pilot procedure](./tests/PILOT.md) |
| See what is still undecided | [Open items](./OPEN-ITEMS.md) |

## What is in the plugins

- **`mei`**: 27 skills and one script. An entry skill that tells Claude which skill a request needs and runs the preflight check; the firm's engineering rules; a coordination skill for planning, threads, verifying and record keeping; five role skills for drawings, document comparison, working papers, specifications and submittal review, each with Electrical, I&C and Civil content; skills for project records, document control, finding files, project setup, QA/QC, firm task templates and firm resources; eight command skills the engineer types to work on P drive files; and `mei-p.ps1`, the one script that writes to the P drive.
- **`mei-library`**: one skill holding 50 technical topics. Each topic has a method file (formulas, tables, checks, output template, worked examples) and 20 ready-made task templates. Three briefs list the inputs, sanity-check ranges and governing documents for Electrical, I&C and adjacent specialty systems.

Claude sees only a short list of 20 skills until a request needs one; the eight command skills are typed by the engineer and not listed. It then reads that skill, and opens a topic or a discipline file only when the skill points to it.

## Getting good results

- State the code edition and jurisdiction, for example "NEC 2023 as adopted in Texas". States and cities adopt different editions and amendments.
- Start with the facts: nameplate data, one-line notes, panel schedules, meter or utility data, or the PDF or Excel file itself.
- Name the deliverable format you need: calculation report, panel schedule, one-line description, table, Word or Excel file.
- Ask for the calculation and a sanity check when the stakes are high: fault current, arc flash, grounding, conductor sizing.
- You can ask for a task by its ID from a topic's task templates, for example `feeder` or `vdrop`.
- Iterate: "re-run at 208 V", "turn this into a client report".
- Keep one conversation to one deliverable. The project's records, not the conversation, carry the project forward.

## Versions

Nobody types a version number. The skills' version is the Git commit; a push to this repository reaches every member, and the release publisher records the approved commit in `_Claude\release`, which every session's preflight checks. A project file's version is its SHA-256 hash; the labels people use (90% submittal, revision C) are still assigned by people when something is issued.

Project records and client material belong in the project's workspace on SharePoint, never in this repository.
