# Architecture

How MEI's Claude setup works: each engineer runs their own Claude Code project, every project loads the same firm skills, and the projects share one SharePoint workspace per engineering project and the P drive. This page is for people. The detail of working on P drive files and several engineers on one project is in the [multi-user workflow](./MULTI-USER-WORKFLOW.md). What has not yet been run in Claude is listed in [OPEN-ITEMS.md](../OPEN-ITEMS.md).

## In short

- **Each engineer works in their own Claude Code project.** A project belongs to one person. Each engineer pastes the same [project instructions](../templates/PROJECT-INSTRUCTIONS.md) into it, editing only the project details and their discipline.
- **The project's coordinator dispatches threads.** The coordinator conversation has no files or connectors. Work that touches the P drive, the workspace or tools on the computer runs in a local thread on the engineer's computer; work whose inputs are all attached or reachable through a connector can run in a cloud thread.
- **Skills load on demand.** Claude sees a short list of skill names and descriptions, reads a skill only when the request calls for it, and opens a skill's reference files only when the skill points to them.
- **One script writes to the P drive.** `mei-p.ps1`, part of the `mei` plugin, does every copy, check-out, publish and snapshot, and prints one line. The engineer runs it through one-line commands such as `/mei-publish`.
- **Project state lives in files with a fixed schema**, in the project's workspace on SharePoint, so it outlasts any session and any person.
- **The GitHub repository is the source; `_Claude\release` records the approved release.** The organization syncs the plugins from GitHub to every account. Every session starts with a preflight check of the installed plugins and the pasted instructions against the release.
- **Rules are stated and enforced.** The global rules are written in the project instructions, and the firm intends to enforce the same rules with organization-managed Claude Code settings that users cannot change.

## Where engineers work

| | Local thread of a Claude Code project | Cloud thread of a Claude Code project | Claude desktop app, web or phone conversation |
|---|---|---|---|
| Role here | **Primary.** Project work on files: the P drive, the workspace, CAD and engineering tools | Research and drafting from attached files and connectors | Questions, and staff who do not run Claude Code (a standard Claude Project holding firm standards) |
| Runs on | The engineer's computer, through Remote Control: the desktop app (or `claude remote-control`) running and the computer awake | Anthropic's cloud, in a Linux workspace | A code sandbox |
| Files | The connected workspace folder, the P drive, `_Claude` in the synced library, installed tools | The project's Library uploads; connectors | Attachments; granted folders in the desktop app |
| Settings applied | That computer's Claude Code settings, the organization's managed settings, hooks and permission rules | The project's cloud environment | The app's own |
| Starts with | The project instructions; not the project memory files | The project instructions and project memory | The conversation |
| Plugin skills | Yes | Yes, when added in Project settings > Plugins | Yes |
| Can write the P drive | Only through `mei-p.ps1` | No | No |

The coordinator itself has no file access and no connectors. Its first act in every session is a local thread named `preflight`.

Two different sandboxes appear on other surfaces and are not the same: the desktop app's sandbox is a local virtual machine on the engineer's computer (a mapped drive is reachable by its shell only if it was mapped before the sandbox started; files stay on the computer); a cloud session's workspace is in Anthropic's cloud (files are copied there; its shell never sees the computer). MEI's project work does not depend on either: it runs in local threads, which use Windows PowerShell on the computer.

## What is shared

| Shared | What it is | Truth for |
|---|---|---|
| The brain | The `mei` and `mei-library` plugins, synced to every account by the organization; RELEASE.json and the stamped instructions in `_Claude\release` | Rules and procedures |
| Enforcement | [Organization-managed settings](../managed-settings/README.md), restated word for word as the global rules in the instructions | What Claude may not do |
| The workspace | One SharePoint folder per engineering project: work copies, snapshots, records, registers, requests, handoffs | Work in progress and project records |
| The P drive | `P:\Projects\<client no> - <client>\<project no> - <project>\` with the standard folder layout | Deliverables and technical documents, for everyone including staff who do not use AI |

Nothing in a conversation, a thread or project memory is shared or kept as a record.

## Layers

Each layer costs context only when it is used.

| Layer | What it is | When it enters the conversation |
|---|---|---|
| 1. Project instructions | The pasted text: authority of the brain, global rules, preflight, thread rules, where files live, P drive commands, records, sharing | Always, in the coordinator and every thread. Under 12,000 characters |
| 2. Skill list | 20 names with descriptions. The eight command skills are hidden from Claude and typed by the engineer | Always |
| 3. A skill | Firm rules, a role procedure (CAD, specifications, submittal review, conflict detection, calculations), document control, records, coordination | When the request matches it, or a packet names it |
| 4. A reference file inside a skill | A discipline overlay (Electrical, I&C, Civil), a library topic, a task template set, a record schema | When the skill sends Claude to it |
| 5. Project data | One record, the register, one source document | When the task names it |
| 6. Tools | `mei-p.ps1`, file tools and PowerShell in a local thread, installed CAD and engineering tools, Microsoft 365 search | When called |

The discipline content for each kind of work is three reference files inside its role skill, and the 50 technical topics are files inside the one library skill. The [skill catalog](./SKILL-CATALOG.md) lists them all.

Sub-agents remain available as an option. Inside a thread, Claude can hand a long reading or checking job to a specialist defined in the plugin. Each specialist definition is a few lines that load the matching role skill, so the procedure has one home.

## Distribution and release

```text
GitHub (private)            Claude organization settings           Every engineer
MEI_Project_Manager  ---->  Plugins & skills: sync from GitHub --> desktop app, web, phone,
  marketplace "mbroh"       availability: Installed by default      Claude Code, and Claude Code
  plugin mei                                                        projects (Project settings > Plugins)
  plugin mei-library
        |
        | release publisher, after the push
        v
SharePoint _Claude\release\  RELEASE.json (commit, date, SHA-256 of every plugin file, template stamps)
                             PROJECT-INSTRUCTIONS.md (stamped with TEMPLATE_VERSION and TEMPLATE_SHA256)
```

- The plugin's version is the commit. No version number is kept by hand.
- A push reaches every member by organization sync. RELEASE.json says which commit is the approved release, so preflight can tell an engineer whose plugins or pasted instructions differ from it. The steps are in [Release](./RELEASE.md).
- `mei` holds what the firm wrote, including `mei-p.ps1`. `mei-library` holds the technical library derived from the purchased package, so it can be withheld, or uploaded by an Owner instead of synced, if its license requires.
- No copy of the skills is kept on SharePoint. `_Claude\reference` holds firm standards and forms; `_Claude\release` holds only the release record and the instructions.

## Enforcement

The project instructions carry the global rules in words, so they work today. The firm intends to put the same rules in organization-managed settings, which users and projects cannot override: the file-editing tools cannot write to `P:` or `_Claude`, a shell command that names them is blocked unless it runs `mei-p.ps1` or only reads, and nobody can start a session that skips permission checks. Instructions are guidance a model follows; managed settings block an action whatever the model decides. Until managed settings are deployed, the instructions are the only control. The draft and its limits are in [managed settings](../managed-settings/README.md).

## Retrieval

| Material | Where it is | How Claude finds the right part |
|---|---|---|
| Technical library: 50 topics, their 1,000 task templates, three domain briefs | Inside the `mei-library` plugin | The library skill's index (one row per topic: scope and keywords), then the single topic file. Exact and versioned with the plugin |
| Project documents on SharePoint | The firm's SharePoint and OneDrive | A local thread reads the synced library; a cloud thread uses the Microsoft 365 connector with the engineer's own permissions |
| Project documents on the P drive | The project folder | A local thread, from the project's document records, the folder map and the file-discovery skill. Read in place |
| Project records | `_mei\records` in the workspace | `index.json` first, then single records. The connector reads `.json` and `.csv`, not `.jsonl` |

If file search proves too weak on large projects, a search connector over a firm-run index is a later step. It is not built because it needs a server and upkeep.

## Project records

The records that carry a project between sessions and between people: deliverables, documents, requirements, decisions, interfaces, issues, tasks and findings.

```text
<SharePoint library>\<0000-000000 - Client - ProjectName>\
  work\  drafts\  handoffs\
  _mei\
    profile.json                      identity, phase, disciplines, locations, status page, roles
    records\<TYPE>\<record id>.json   one record per file
    records\index.json                one entry per record; a cache rebuilt from the records
    checkouts\                        register of check-outs and Mode B sessions, written by mei-p.ps1
    requests\                         cross-discipline requests
    tasks\<task id>\                  what was asked and what came back
    activity\                         one log per engineer and computer
```

- One record per file, and one register entry per file. Two engineers adding records rarely write the same file, so OneDrive has nothing to merge. The index is rebuilt when stale, not rewritten on every record.
- Every record type has a JSON Schema in the plugin. Claude reads it before writing a record and validates the record where it can run code.
- Only a local thread writes records, and only after the engineer accepts them. A cloud thread reads them through the connector.
- A record that names a file carries that file's SHA-256.
- No firm-hosted records server or check-out server is planned. If the firm adopts a document-management system, only the inside of `mei-p.ps1` changes.

## Versions without revision numbers

Nobody types a revision number.

- **A file's version is its SHA-256 hash**, written like `sha256:3fa9c1d07b2e`. Two copies with the same hash are identical. If the hash changed, the file changed.
- **The skills' version is the Git commit.** The plugin manifests carry no version field. RELEASE.json records the approved commit.
- **SharePoint keeps its own history** of every save in the workspace: every accepted publish of a work copy and both snapshots of a Mode B session are versions there.
- **Labels people care about stay with people.** "90% submittal", an issue date, or revision C in a title block is assigned by the engineer or document controller when something is issued. The record of that issue pairs the label with the hash of exactly what was issued.

Skill: `mei-document-control`, Version identity.

## Working on a P drive file

Each file type and folder has a mode in the mode table in `mei-config`; Claude never chooses it.

- **Mode A, copy-out (the default):** for stand-alone files Claude edits. `/mei-checkout` copies the file to `work\` in the workspace and makes the P file read-only to others; Claude edits the copy; `/mei-publish` puts each change the engineer accepts back on P, after checking P has not changed; `/mei-checkin` ends it.
- **Mode B, work in place:** for CAD with xrefs, sheet sets, Revit, PLC and HMI projects. `/mei-open` snapshots the file into `work\`; the engineer, or Claude through the CAD or engineering tools on the computer, edits the P file with the application's own lock, as today; `/mei-close` snapshots it again.
- An idle check-out is shown as stale after `checkout_stale_days` and expires after `checkout_expiry_days` working days, keeping the work copy; an active one cannot be overridden by anyone. `/mei-reject` and `/mei-rollback` undo a change. Issue and release stay with people.

Full description: [multi-user workflow](./MULTI-USER-WORKFLOW.md). Skill: `mei-document-control`.

## Tools

| When | Tool | Used for |
|---|---|---|
| Now | `mei-p.ps1` and its command skills | Every write to the P drive; the register; the release check |
| Now | File tools and Windows PowerShell in a local thread | Reading sources, hashing, writing drafts, records and requests in the workspace |
| Now | CAD and engineering tools installed on the engineer's computer | Mode B edits the engineer directs |
| Now | Microsoft 365 connector, read-only | Finding and reading SharePoint and OneDrive documents from cloud threads and conversations |
| Now | Artifacts | The project status page; Docs artifacts with comments for review drafts |
| Later | Organization-managed settings | Enforcing the global rules (after pilot check P8) |
| Later, optional | A small record validator and index builder | Making record writes and index rebuilds deterministic |

Rules that do not change: Claude writes to the P drive only through `mei-p.ps1`; a person issues; an approval names one hash; nothing in a conversation is a record.

## Setup, once

The Owner's, the site owner's, the release publisher's and each engineer's steps are in [SharePoint and organization setup](./SHAREPOINT-CONFIG.md). In short: a Team or Enterprise plan with code execution on and Claude Code Projects available; the GitHub repository synced under Plugins & skills; Remote Control allowed for local threads; the Microsoft 365 connector added read-only; managed settings after pilot check P8; `_Claude\reference` and `_Claude\release` on SharePoint; one workspace folder per engineering project; each engineer's own Claude Code project with the published instructions pasted in.
