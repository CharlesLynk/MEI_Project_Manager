---
name: mei-project-setup
description: Set up a Claude project workspace for an MEI engineering project - what GitHub, the P drive, SharePoint and a Claude session each hold and how they connect, the project workspace folder and its _mei control files, installing and updating the mei plugin at project scope, project profile fields, NAS root and SharePoint entry point, access and approval roles. Use when starting a new project, when no project profile exists, when installing or updating the agents and skills, or when asked where project records and working copies belong.
---
# Claude Project setup

**Status:** Internal draft. A brain is a versioned set of instructions, not a permission grant, installed agent, or engineering authority.

## Four systems

| System | Holds | Version identity | Who changes it | How a Claude session reaches it |
|---|---|---|---|---|
| GitHub repository `MEI_Project_Manager` | The agents and skills, packaged as the plugin `mei`. Nothing from any project | Git commit | The repository maintainer, by commit | As the installed plugin. Never by path |
| P drive (NAS) | NAS-native project files (CAD, PDFs, calculations, issued packages) and the firm's templates and standards | SHA-256 of the file; a human issue label once issued | The authorized human publisher only | Read in place where the session has file access; otherwise the engineer attaches a copy |
| SharePoint | Coauthored Word and Excel originals. The project workspace: working copies, the project database, task packets and results | SharePoint version history; SHA-256 for files in the workspace | Engineers. TaskMaster, inside the project workspace only | The locally synced workspace folder; attachments; or a connector IT has approved |
| Claude session | Working context only: the agent, the loaded skills, the packet, what was read | None. Nothing in a chat is a record | - | - |

Version identity and hashing are defined in `mei-document-control`.

How they connect:

| Flow | From and to | Rule |
|---|---|---|
| Brain release | GitHub to each engineer's Claude | The maintainer commits. A session loads the plugin at the newest commit it has fetched. No version number is kept by hand |
| Session start | Workspace to Claude | Claude is started in the project workspace. TaskMaster reads `_mei\profile.md` and the registers and states the version of each |
| Reference read | P drive or SharePoint to Claude | Read in place, read-only. The hash that was read goes into the `DOC` record and the packet |
| Change a P-drive file | P drive to workspace and back | Pull, work, check, push (`mei-document-control`). Push is by the authorized human publisher |
| Change a coauthored file | SharePoint item to a draft in the workspace and back | The owner reconciles the draft into the canonical item |
| Records | Claude to workspace | TaskMaster proposes, the engineer accepts, the row is written under the hash guard in `mei-project-records` |
| Dispatch | TaskMaster to specialist and back | Packet and result report are saved under `_mei\tasks`. The specialist's output is a draft at one location in the workspace |
| Firm standards and templates | P drive to Claude | Read from the locator in `mei-shared-resources`. Never copied into GitHub |
| End of session | Claude to workspace | Anything decided or produced is in a record or a file. Nothing is left only in the chat |

Boundaries:

- Git owns the reusable brains, not client files, project paths, live registers, sync folders, credentials, or chat exports. The plugin carries no project data.
- SharePoint owns team coordination records and canonical collaborative files designated to it; the NAS owns NAS-native records and designated issued packages. An existing NAS shortcut is navigation, not a second original.
- The P drive is written only by the authorized human publisher.
- A session reads the minimum a task needs. A specialist reads only the sources in its packet.
- Claude supplies working context, not authoritative state. Use Document Control (`mei-document-control`) for staging, release, and changes of site.

## Project workspace

One folder per project, in the approved team library, synced to each engineer's computer. Claude is started in this folder. Project work never runs from the repository that holds the agents and skills.

```text
<working root>\<0000-000000 - Client - ProjectName>\
  .claude\settings.json      marketplace and plugin for this project (project scope)
  _mei\
    profile.md               project profile (fields below)
    records\                 project database: one register file per record type
    working-copies.csv       pull and push manifest
    tasks\<task id>\         packet-r<n>.md and result-r<n>.md
  <same relative paths as the project on the P drive>
                             working copies, only of files that were pulled
```

- `<working root>` is a folder in the approved team library. Until a multidiscipline site exists it is on the I&C department site. Record the library and the local sync path in the profile. Find the sync path on the computer; do not assume `%OneDrive%`. If no library is approved yet, the profile says so and no live project material is pulled.
- Name the folder `<project number> - <client> - <project name>`, in the form `0000-000000 - Client - ProjectName`.
- Create only the folders a pulled file needs. Do not mirror the project.
- `_mei` holds control files and records, never deliverables. It is never pushed to the P drive.
- Register files and their columns are in `mei-project-records`. The manifest and the pull, work, check, push steps are in `mei-document-control`.
- TaskMaster may create `_mei`, the register files with their header rows, and the manifest when the engineer asks. It does not create the working root, change sharing, or change permissions.

## Set up the project

1. Create the project workspace and establish the profile below in `_mei\profile.md`. Verify document authority, access, release responsibilities, and governing sources before using live material.
2. Install the plugin for the project (next section). Start every session with the `taskmaster` agent. Do not upload the repository as a bundle.
3. Use a separate chat per deliverable or tightly related task group. TaskMaster scopes the work, selects an agent and its discipline skill, and verifies the handoff. Persist approved decisions, issues, and interfaces in the registers, outside chat.

## Install the plugin

The agents and skills are the plugin `mei`. It is listed in the marketplace `mbroh`, which is the root of the `MEI_Project_Manager` repository; the plugin's files are in `plugins/mei` there. The install ID is `mei@mbroh`. Installed agents and skills also answer to `mei:<name>`. The bare names used throughout this library refer to the same things.

In Claude Code, in the project workspace, once per project:

```text
claude plugin marketplace add <source> --scope project
claude plugin install mei@mbroh --scope project
```

- `<source>` is the firm's GitHub repository, written `<owner>/MEI_Project_Manager`, or the path of a folder on a shared drive that holds a copy of the repository. The profile names which.
- The first command writes `.claude\settings.json` in the workspace. The workspace is shared, so every engineer on the project gets the same setting once they accept Claude Code's trust prompt for the folder.
- GitHub source: each engineer runs the install command once and needs read access to the repository with their own stored Git credentials.
- Folder source: Claude reads the files in place. An authorized person publishes the copy. No install or update step is needed.
- Always project scope. The plugin makes `taskmaster` the main agent wherever it is enabled. At user scope it would take over all of an engineer's Claude Code work.

Versions:

- No version number is kept by hand. From a Git source the plugin's version is the commit it was installed from; a new session or `claude plugin update mei@mbroh` fetches the newest commit. From a folder source, the files in the folder are the version.
- `claude plugin list` shows the version in use. Record it as the brain version in each `TSK` record when it is known.

Skill listing:

- Claude Code always lists every skill name. It lists descriptions only up to 1% of the model's context window and drops the rest, least-used first. Estimated for this library: about a fifth of the descriptions fit a 200K model and nearly all fit a 1M model. `/doctor` reports the actual figure.
- Nothing depends on the listed descriptions. Agents load skills by name, and TaskMaster matches a request to a topic with `mei-topic-routing`.
- To keep every description listed on a 200K model, add `"skillListingBudgetFraction": 0.06` to the workspace `.claude\settings.json`. The setting cannot ship inside the plugin. Per-skill listing overrides in settings do not apply to plugin skills.

## Claude surfaces

The same agent files and skill folders are used on every surface. Only where they are installed differs.

| Surface | How they are installed | Sub-agent dispatch |
|---|---|---|
| Claude Code with the `mei` plugin | As above. Agents and skills load from the plugin; `taskmaster` is the main agent | Yes. TaskMaster delegates to `cad`, `conflict-detection`, `generalist`, `specifications`, `submittal-review`; each runs in its own context with its preloaded skills |
| Claude Code, copied into a project | The agent files in the workspace's `.claude\agents\`, the skill folders in its `.claude\skills\`, and `"agent": "taskmaster"` in its `.claude\settings.json`. No update path; use only if the plugin cannot be used | Yes |
| Cowork | Sessions run in the cloud and reach local files and folders through the Claude Desktop app, which must be open and connected. TaskMaster's brain supplied as the session's standing instructions; skills enabled on the claude.ai account, one ZIP per skill folder | Not confirmed for file-defined agents |
| claude.ai chat or Project | TaskMaster's brain as the project instructions; a specialist's brain pasted as the first message of a new chat; skills enabled on the claude.ai account. The engineer attaches the `_mei` files and copies of the sources | No. Use handoff chats |

Sharing by plan:

- A Claude project can be shared with other people only on Team and Enterprise plans. On Pro, each engineer's projects and chats are their own.
- Chats are never shared automatically on any plan. A chat can be shared as a snapshot.
- A project's knowledge base has no review gate, versioning or merge. It holds stable reference material only.
- So the shared, approved record is always outside Claude: the project workspace and coauthored files in SharePoint, and the P drive, under `mei-document-control`. Every engineer's session reads the same record and the same installed skills; nothing depends on a shared chat.
- Connectors (MCP) are how Claude reads or writes a live system such as SharePoint instead of a synced or attached copy. A connector is used only when IT has approved it; it starts read-only, and it is switched off when not in use.

## Project profile

| Field | Requirement |
|---|---|
| Project identity | Number, client, name, market, disciplines, phase, approved template release |
| NAS root | Record the actual approved project root. `P:` is a user-facing mapping; its relative path may differ from the UNC path. Use the folder map (`mei-file-discovery`, PROJECT-FOLDER-MAP.md) and discovery procedure (`mei-file-discovery`) to find candidates, not to infer the root. |
| SharePoint entry point | [I&C Department Projects](https://mbroh.sharepoint.com/sites/ICDepartmentSharePoint/Projects) until an approved multidiscipline site replaces it. The entry point is not a verified library ID or sync path. |
| Working root and workspace | The approved library and folder for the project workspace, and the local sync path on each engineer's computer. Leave unset until approved. |
| Approved destinations | Actual site, library, project folder and coordination records; separate canonical originals and NAS staging. Leave unconfirmed destinations unset. |
| Plugin source | GitHub repository or shared folder the `mei` plugin is installed from |
| Access and approval | Authorized team, data scope, connector permissions, site owner, discipline owners and reviewers, document controller, authorized publisher, versioning/retention and recovery policy |
| Documents and authorities | Register of deliverable IDs, owners, authoritative locators and versions, working/issued locations, any NAS shortcut, and any owner-verified project folder aliases. See Project Records and Templates (`mei-project-records`). |
| Engineering basis | Approved requirements register, design criteria, due deliverables, decision/interface/issue records |

The register files in the workspace are the interim form of the project database. An approved SharePoint List or a designated versioned team document may replace them. Keep stable project, record and deliverable IDs independent of storage URLs. Members must have approved access independently of Claude sharing; connector access starts disabled or read-only with IT approval. If access, authority, or scope cannot be verified, stop that part of the task.
