---
name: mei-project-setup
description: Set up an MEI engineering project for work with Claude - what GitHub, the P drive, SharePoint and a Claude conversation each hold and how they connect, the project workspace folder and its _mei control files, the shared Claude Project and its standing instructions, the folders to grant, the project profile fields, and access and approval roles. Use when starting a new project, when no project workspace or profile exists, or when asked where project records and working copies belong.
---
# Project setup

A skill is a set of instructions, not a permission grant or engineering authority. Every SharePoint location named here is resolved through `mei-config`.

## Four systems

| System | Holds | Version identity | Who changes it | How a conversation reaches it |
|---|---|---|---|---|
| GitHub repository `MEI_Project_Manager` | The source of the MEI skills, as the plugins `mei` and `mei-library`. Nothing from any project | Git commit | The repository maintainer; the user commits | Never directly. The organization's Claude settings sync the plugins to every member |
| P drive (NAS) | NAS-native project files (CAD, PDFs, calculations, issued packages) | SHA-256 of the file; a human issue label once issued | The authorized human publisher only | A folder the engineer grants on a mapped drive letter, read in place; otherwise the engineer attaches a copy |
| SharePoint | Firm reference files (`mei-config`). Coauthored Word and Excel originals. The project workspace: project records, working copies, task packets and results | SharePoint version history; SHA-256 for files in the workspace | Reference folders: document control. Workspace: engineers, and you inside the project workspace only | The granted workspace folder from the synced library; the Microsoft 365 connector; attachments |
| Claude conversation | Working context only: the skills loaded, the packet, what was read | None. Nothing in a conversation is a record | - | - |

Version identity and hashing are defined in `mei-document-control`.

How they connect:

| Flow | From and to | Rule |
|---|---|---|
| Skill release | GitHub to every member's Claude | The user commits and pushes. The organization's plugin sync delivers that commit. No version number is kept by hand and nothing is installed per computer or per project |
| Start of a conversation | Workspace to Claude | Read `_mei\project.json` and `_mei\index.jsonl` and state their as-of times (`mei-project-records`) |
| Reference read | P drive or SharePoint to Claude | Read in place, read-only. The hash that was read goes into the `DOC` record and the packet |
| Change a P-drive file | P drive to workspace and back | Pull, work, check, push (`mei-document-control`). Push is by the authorized human publisher |
| Change a coauthored file | SharePoint item to a draft in the workspace and back | The owner reconciles the draft into the canonical item |
| Records | Claude to workspace | You propose, the engineer accepts, the record is written as `mei-project-records` describes |
| A task | Packet to result | Packet and result report are saved under `_mei\tasks`. The output is a draft at one location in the workspace |
| Firm standards and templates | Reference folders to Claude | Read in place from the folder named in `mei-config`, through the catalog in `mei-shared-resources`. Never copied into GitHub |
| End of a conversation | Claude to workspace | Anything decided or produced is in a record or a file. Nothing is left only in the conversation |

Boundaries:

- Git owns the reusable skills, not client files, project paths, live records, sync folders, credentials, or conversation exports. The plugins carry no project data.
- SharePoint owns team coordination records and canonical collaborative files designated to it; the NAS owns NAS-native records and designated issued packages. An existing NAS shortcut is navigation, not a second original.
- The P drive is written only by the authorized human publisher.
- A conversation reads the minimum a task needs. A delegated specialist reads only the sources in its packet.
- Claude supplies working context, not authoritative state. Use document control (`mei-document-control`) for staging, release, and changes of site.

## Project workspace

One folder per project, in the library named in `mei-config`, synced to each engineer's computer.

```text
<working root>\<0000-000000 - Client - ProjectName>\
  _mei\
    project.json             project profile
    records\<TYPE>\          project records, one JSON file each
    working-copies\          pull and push manifest, one JSON file per pulled file
    index.jsonl              one line per record
    tasks\<task id>\         packet-r<n>.md and result-r<n>.md
  <same relative paths as the project on the P drive>
                             working copies, only of files that were pulled
```

- Name the folder `<project number> - <client> - <project name>`, in the form `0000-000000 - Client - ProjectName`.
- Create only the folders a pulled file needs. Do not mirror the project.
- `_mei` holds control files and records, never deliverables. It is never pushed to the P drive.
- Record files, their schemas and the index are in `mei-project-records`. The manifest and the pull, work, check, push steps are in `mei-document-control`.
- You may create `_mei`, `project.json`, the record folders and an empty `index.jsonl` when the engineer asks. You do not create the working root, change sharing, or change permissions.

## Set up the project

1. **Workspace.** The engineer creates the workspace folder in the library and grants it to this conversation. Create `_mei` in it.
2. **Profile.** Fill `_mei\project.json` with the engineer from the fields below. Verify document authority, access, release responsibilities and governing sources before using live material. A value that is not confirmed is `null`.
3. **Shared Claude Project.** The engineer creates one Claude Project for the engineering project, shares it with the project team, and pastes the standing instructions below. Keep the instructions short. Put no records in the Project's knowledge; a few stable basis documents (the design criteria, the client's standards) may go there.
4. **Folders.** Each engineer grants the desktop app two folders: the project workspace, and the project's folder on the P drive. Add `_Claude\reference` when firm standards are needed.
5. **First records.** Propose `REQ` records for the governing codes and editions (`requirements-basis`), `DEL` records for the deliverables due, and `DOC` records for the controlling documents as they are located.
6. **Working pattern.** One conversation per deliverable or tightly related group of tasks, started inside the shared Claude Project. Decisions, issues and interfaces are written to the records, not left in a conversation.

Standing instructions for the shared Claude Project. Replace the bracketed parts:

```text
MEI project [number] - [client] - [name]. Market: [market]. Phase: [phase].
For any work on this project, load the skill mei-start first and follow it.
Project records: the _mei folder in the workspace folder "[workspace folder name]" in the
SharePoint Projects library. Read _mei/project.json and _mei/index.jsonl before answering
a question about the project.
P-drive project folder: [mapped path as verified]. Read it; never write to it.
If the workspace folder is not available in this conversation, ask me to add it before
doing project work.
Nothing in a conversation is a record. Write what must be kept to the project records.
```

## How engineers get the skills

- The plugins `mei` and `mei-library` come from the marketplace `mbroh`, which is the firm's GitHub repository (`mei-config`). An Owner of the firm's Claude organization syncs that repository under Plugins & skills and sets both plugins to be installed for every member. Engineers install nothing and need no access to GitHub.
- Skills from the plugins appear in the desktop app, on the web and phone, and in Claude Code signed in with the same account. Code execution and file creation must be on for the organization.
- The version is the Git commit. Record it as the brain version in a `TSK` record when the surface shows it; otherwise leave it `null`.
- The plugins also define five optional specialists (`cad`, `conflict-detection`, `working-papers`, `specifications`, `submittal-review`) that some surfaces offer for delegation. Nothing depends on them (`mei-coordination`).

## Claude surfaces

| Surface | Local folders | Runs commands in | Specialists for delegation |
|---|---|---|---|
| Claude desktop app | Folders the engineer grants, including a mapped drive letter | A sandbox with Python and Node | Where the app offers the plugin's agents |
| Claude Code | Anything the Windows account can reach | Windows PowerShell on the computer | Yes |
| Web or phone | None. Microsoft 365 connector, attachments | A cloud sandbox | No |

On a surface without file access, give the engineer each record or draft to save, and treat it as not saved until they confirm.

Sharing:

- A Claude Project can be shared with other people on Team and Enterprise plans.
- A conversation is never shared automatically. It can be shared as a snapshot.
- A Project's knowledge has no review gate, versioning or merge. It holds stable reference material only.
- So the shared, approved record is always outside Claude: the project workspace and coauthored files in SharePoint, and the P drive, under `mei-document-control`. Every engineer's conversation reads the same records and the same skills; nothing depends on a shared conversation.
- A connector is how Claude reads or writes a live system such as SharePoint instead of a synced or attached copy. A connector is used only when IT has approved it, and it starts read-only.

## Project profile

`_mei\project.json`. Field names and types are in `mei-project-records` (`schemas/project.schema.json`).

| Field | Requirement |
|---|---|
| Project identity | Number, client, name, market, disciplines, phase, approved template release |
| NAS root | Record the actual approved project root. `P:` is a user-facing mapping; its relative path may differ from the UNC path. Use the folder map (`mei-file-discovery`, PROJECT-FOLDER-MAP.md) and discovery procedure (`mei-file-discovery`) to find candidates, not to infer the root. |
| SharePoint library | `library_url` from `mei-config` |
| Workspace | The project workspace folder name under the working root (`mei-config`). A local path is not recorded; it differs per computer |
| Claude Project | The name of the shared Claude Project |
| Approved destinations | Actual site, library, project folder and coordination records; separate canonical originals and NAS staging. Leave unconfirmed destinations unset. |
| Access and approval | Authorized team, data scope, connector permissions, site owner, discipline owners and reviewers, document controller, authorized publisher, versioning/retention and recovery policy |
| Documents and authorities | `DOC` records: deliverable IDs, owners, authoritative locators and versions, working/issued locations, any NAS shortcut, and any owner-verified project folder aliases. See `mei-project-records`. |
| Engineering basis | `REQ`, `DEL`, `DEC`, `INT` and `ISS` records: approved requirements, design criteria, due deliverables, decisions, interfaces, issues |

Keep stable project, record and deliverable IDs independent of storage URLs. Members must have approved access independently of Claude sharing; connector access starts disabled or read-only with IT approval. If access, authority, or scope cannot be verified, stop that part of the task.
