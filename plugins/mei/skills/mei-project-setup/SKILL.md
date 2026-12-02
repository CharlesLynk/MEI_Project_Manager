---
name: mei-project-setup
description: Set up an MEI engineering project for several engineers working with Claude Code Projects - what the brain, the managed settings, the SharePoint workspace and the P drive each hold and how they connect, the workspace layout (work, drafts, handoffs, _mei with profile, check-out register, records, requests and activity), each engineer's own Claude Code project and its pasted instructions, local and cloud threads, the status page, and the project profile fields. Use when starting a new project, when no project workspace or profile exists, or when asked where working copies, records, requests or handoffs belong.
---
# Project setup

Runs in: local. Creating the workspace and the profile needs file access.

A skill is a set of instructions, not a permission grant or engineering authority. Every SharePoint location named here is resolved through `mei-config`.

## What is shared, and where

A team project is several personal Claude Code projects, one per engineer, that share everything except the conversation. Each engineer pastes the same project instructions; only the discipline line and the project details differ.

| Shared | What it is | Truth for | Version identity | Who changes it |
|---|---|---|---|---|
| The brain | The `mei` and `mei-library` plugins, synced to every account by the organization; the release record and the instructions template in `_Claude\release` (`mei-config`) | Rules and procedures | Git commit; RELEASE.json names the approved one | The repository maintainer; the user commits; the release publisher publishes |
| Enforcement | Organization-managed Claude Code settings, restated as the global rules in section 2 of the project instructions | What Claude may not do | The settings as an Owner pasted them | An Owner of the Claude organization |
| The workspace | One folder per engineering project in the SharePoint library, synced to each engineer's computer by OneDrive | Work in progress and project records | SharePoint version history; SHA-256 for files | Engineers, and Claude inside the workspace only |
| The P drive | `P:\Projects\<client no> - <client>\<project no> - <project>\` with the standard folder layout (`mei-file-discovery`) | Deliverables and technical documents, for everyone including staff who do not use AI | SHA-256; a human issue label once issued | People, and Claude only through `mei-p.ps1` (`mei-document-control`) |
| Nothing else | A Claude conversation, thread or project memory | Working context only. Nothing in them is a record | None | - |

Version identity and hashing are defined in `mei-document-control`.

How they connect:

| Flow | From and to | Rule |
|---|---|---|
| Skill release | GitHub to every account; release record to `_Claude\release` | The user commits and pushes; organization sync delivers the commit; the release publisher records the approved commit in RELEASE.json and publishes the stamped instructions. Nothing is installed per computer or per project |
| Start of a session | Workspace and release to the coordinator | Preflight, in a local thread (`mei-start`) |
| Reference read | P drive, workspace or `_Claude\reference` to a local thread; SharePoint to a cloud thread through the Microsoft 365 connector | Read in place, read-only. The hash that was read goes into the `DOC` record and the packet |
| Change a P drive file | P drive to `work\` and back | Mode A or Mode B through `mei-p.ps1` only (`mei-document-control`) |
| New document | `drafts\` to P | Through `mei-checkout` and `mei-publish` after the engineer accepts it |
| Change a coauthored file | SharePoint item to a draft in `drafts\` and back | The owner reconciles the draft into the canonical item |
| Records | Claude to `_mei\records` | You propose, the engineer accepts, a local thread writes as `mei-project-records` describes |
| A task | Packet to result | Packet and result report saved under `_mei\tasks`. The output is a draft at one location in the workspace |
| Another discipline | Engineer to engineer | A request file in `_mei\requests\`, or a handoff note in `handoffs\` (`mei-coordination`) |
| Firm standards and templates | `_Claude\reference` to Claude | Read in place, through the catalog in `mei-shared-resources`. Never copied into GitHub |
| End of a session | Claude to workspace | Anything decided or produced is in a record or a file. Open check-outs and Mode B sessions are reported to the engineer |

Boundaries:

- Git owns the reusable skills and the script, not client files, project paths, live records, sync folders, credentials, or conversation exports. The plugins carry no project data.
- SharePoint owns the project workspace, team coordination records and canonical collaborative files designated to it; the NAS owns NAS-native records and designated issued packages. An existing NAS shortcut is navigation, not a second original.
- The P drive is written only through `mei-p.ps1`, and issued only by the authorized human publisher.
- A thread reads the minimum a task needs. A thread started from a packet reads only the sources in its packet.

## Project workspace

One folder per project, in the library named in `mei-config`, synced to each engineer's computer.

```text
<lib>\<0000-000000 - Client - ProjectName>\
  work\              Mode A working copies and Mode B snapshots, at the same relative paths as on P
  drafts\            new documents not yet on P (review drafts, memos)
  handoffs\          YYYY-MM-DD_<discipline>_<user>_<topic>.md
  _mei\
    profile.json     project profile
    checkouts\       register: one file per open check-out or Mode B session; closed\, expired\, prev\ below it
    records\         project records, one JSON file each, in <TYPE>\ folders, and index.json
    requests\        cross-discipline requests: <to-discipline>_<id>.md
    tasks\<task id>\ packet-r<n>.md and result-r<n>.md
    activity\        one log per engineer and computer: <user>@<computer>.csv
```

- Name the folder `<project number> - <client> - <project name>`, in the form `0000-000000 - Client - ProjectName`.
- `work\` holds only files that were checked out or opened. Do not mirror the project.
- `_mei` holds control files and records, never deliverables. It is never copied to the P drive.
- Every shared register is one file per entry, created only if absent, never a single shared table: when two people change one file at once through OneDrive, OneDrive keeps both copies instead of merging.
- `checkouts\` and `activity\` are written only by `mei-p.ps1`. Records are written only through `mei-project-records`. Never delete a file in `_mei` any other way.
- You may create `work\`, `drafts\`, `handoffs\`, `_mei` and its empty subfolders, and `profile.json`, when the engineer asks. You do not create the library, change sharing, or change permissions.

## Set up the project

1. **Workspace.** The engineer (or document control) creates the workspace folder in the library. A local thread creates the folders above and fills `_mei\profile.json` with the engineer from the fields below. Verify document authority, access, release responsibilities and governing sources before using live material. A value that is not confirmed is `null`.
2. **Each engineer's Claude Code project.** Each engineer on the team creates their own project at claude.ai/code (or the desktop app's Code tab), pastes the published instructions from `_Claude\release\PROJECT-INSTRUCTIONS.md` into Project settings > Instructions, and edits only the PROJECT block: project number and name, client number and name, their own discipline, the P drive project root and the workspace folder name. In Project settings > Plugins they add `mei` and `mei-library`.
3. **Local threads.** Each engineer connects the project workspace folder (from their synced library) as the folder for local threads. Local threads need the desktop app running, or `claude remote-control`, and the computer awake.
4. **Status page.** One engineer creates the project's status page, an artifact shared with the project team inside the organization, and records its link as `status_page` in the profile. If artifact tools are not available in a thread, the status page is `status.md` in the workspace root.
5. **First records.** Propose `REQ` records for the governing codes and editions (`requirements-basis`), `DEL` records for the deliverables due, and `DOC` records for the controlling documents as they are located.
6. **Working pattern.** Every session starts with preflight (`mei-start`). Decisions, issues and interfaces are written to the records, not left in a conversation or in project memory.

## How engineers get the skills

- The plugins `mei` and `mei-library` come from the marketplace `mbroh`, which is the firm's GitHub repository (`mei-config`). An Owner of the firm's Claude organization syncs that repository under Plugins & skills and sets both plugins to be installed for every member. Engineers install nothing and need no access to GitHub.
- Skills from the plugins appear in the desktop app, on the web and phone, and in Claude Code signed in with the same account. In a Claude Code project they are added in Project settings > Plugins so that cloud threads load them. Code execution and file creation must be on for the organization.
- The version is the Git commit. Record it as the brain version in a `TSK` record when the surface shows it; otherwise leave it `null`. Preflight compares the installed plugins with the release.
- The plugins also define five optional specialists (`cad`, `conflict-detection`, `working-papers`, `specifications`, `submittal-review`) that some surfaces offer for delegation. Nothing depends on them (`mei-coordination`).

## Claude surfaces

| Where | Files | Runs commands in | Plugins | Connectors |
|---|---|---|---|---|
| Coordinator of a Claude Code project | None | None | Steered by the project instructions | None. Work that needs files or a connector goes to a thread |
| Local thread | The engineer's computer: the connected workspace folder, the P drive, `_Claude` in the synced library, installed tools such as CAD | Windows PowerShell on that computer, under its Claude Code settings, managed settings, hooks and permission rules | The plugins on the account | The account's connectors |
| Cloud thread | Files uploaded to the project's Library, and what connectors reach | A Linux workspace in Anthropic's cloud | Those added in Project settings > Plugins | The account's connectors, such as Microsoft 365 |
| Desktop app, web or phone conversation | Attachments; granted folders in the desktop app | A code sandbox | The plugins on the account | The account's connectors |

A local thread starts with the project instructions but not the project memory files. A cloud thread starts with both. Neither starts with another thread's conversation; it starts with its packet.

On a surface without file access, give the engineer each record or draft to save, and treat it as not saved until they confirm.

Sharing:

- A Claude Code project belongs to one person and cannot be shared. Thread transcripts cannot be shared.
- Project memory is private to one user. Anything another user or a later session needs goes in the workspace.
- People see the project's state on the status page; drafts for review can go to a Docs artifact with comments; staff who do not run Claude Code ask questions in a standard Claude Project shared on the Team plan, holding firm standards, not project records.
- So the shared, approved record is always outside Claude: the project workspace and coauthored files in SharePoint, and the P drive, under `mei-document-control`. Every engineer's threads read the same records and the same skills.
- A connector is how Claude reads or writes a live system such as SharePoint instead of a synced or attached copy. A connector is used only when IT has approved it, and it starts read-only.

## Project profile

`_mei\profile.json`. Field names and types are in `mei-project-records` (`schemas/project.schema.json`).

| Field | Requirement |
|---|---|
| Project identity | Number, client, name, market, disciplines, phase, approved template release |
| NAS root | Record the actual approved project root. `P:` is a user-facing mapping; its relative path may differ from the UNC path. Use the folder map (`mei-file-discovery`, PROJECT-FOLDER-MAP.md) and discovery procedure (`mei-file-discovery`) to find candidates, not to infer the root. It must equal the P drive project root in each engineer's PROJECT block |
| SharePoint library | `library_url` from `mei-config` |
| Workspace | The project workspace folder name under the working root (`mei-config`). A local path is not recorded; it differs per computer |
| Status page | The link to the project's status page |
| Approved destinations | Actual site, library, project folder and coordination records; separate canonical originals and NAS staging. Leave unconfirmed destinations unset. |
| Access and approval | Authorized team, data scope, connector permissions, site owner, discipline owners and reviewers, document controller, the person who issues deliverables, SharePoint versioning and retention policy |
| Documents and authorities | `DOC` records: deliverable IDs, owners, authoritative locators and versions, working/issued locations, any NAS shortcut, and any owner-verified project folder aliases. See `mei-project-records`. |
| Engineering basis | `REQ`, `DEL`, `DEC`, `INT` and `ISS` records: approved requirements, design criteria, due deliverables, decisions, interfaces, issues |

Keep stable project, record and deliverable IDs independent of storage URLs. Members must have approved access independently of Claude sharing; connector access starts disabled or read-only with IT approval. If access, authority, or scope cannot be verified, stop that part of the task.
