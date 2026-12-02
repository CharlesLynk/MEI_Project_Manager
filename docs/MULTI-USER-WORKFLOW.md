# Multi-user workflow

How several engineers work on one MEI engineering project with Claude Code Projects, when each Claude Code project belongs to one person. This page describes the target design; what is built and what is still to test is in [Open items](../OPEN-ITEMS.md).

## The model

A team project is N personal Claude Code projects that share everything except the conversation. Each engineer creates their own project and pastes the same [project instructions](../templates/PROJECT-INSTRUCTIONS.md); only the discipline line and the project details differ. The projects share four things:

| Shared | What it is | Truth for |
|---|---|---|
| The brain | The `mei` and `mei-library` plugins, synced to every account by the organization; the release copy and the instruction template on SharePoint in `_Claude\release` | Rules and procedures |
| Enforcement | Organization-managed Claude Code settings ([managed-settings](../managed-settings/README.md)), restated word for word as the global rules in the instructions | What Claude may not do |
| The workspace | One SharePoint folder per engineering project: working copies, snapshots, records, registers, requests, handoffs | Work in progress and project records |
| The P drive | `P:\Projects\<client no> - <client>\<project no> - <project>\` with the standard folder layout | Deliverables and technical documents, for everyone including staff who do not use AI |

```
                 GitHub repository (brain source)
                        │ release
        ┌───────────────┼──────────────────────┐
        ▼               ▼                      ▼
 Org plugin sync   SharePoint _Claude\release  Managed settings
 (to every account) (RELEASE.json,              (permission rules and
                     PROJECT-INSTRUCTIONS.md)   hooks on every PC)
        │               │                      │
        └──────► Engineer A's project ◄────────┘   Engineer B's, C's ... (same instructions)
                   │ local threads
                   ▼
   SharePoint workspace  1234-98765 - Client - Example Project\
                   │ mei-p.ps1 only (Mode A publish, Mode B open/close)
                   ▼
   P:\Projects\1234 - Client\98765 - Example Project\
```

## Rules and enforcement

The project instructions carry the global rules in words, so they work today. The firm intends to put the same rules in organization-managed settings, which users and projects cannot override. Instructions are guidance a model follows; managed settings block an action whatever the model decides. Until managed settings are deployed, the instructions are the only control.

## Keeping instructions identical

- The template is version-controlled in `templates/PROJECT-INSTRUCTIONS.md` and published to `_Claude\release\PROJECT-INSTRUCTIONS.md`.
- The release script stamps TEMPLATE_VERSION and TEMPLATE_SHA256 (the hash of the fixed text) into the published copy, including the PROJECT block users copy.
- The coordinator of a Claude Code project has no file access, so its first act each session is a local `preflight` thread. Preflight compares the two stamps in the user's instructions with the published copy, runs the release check, confirms the P drive and workspace are reachable, and reports open check-outs and requests.
- On a mismatch, no project work happens until the user updates, unless they continue on the old version for that session; that choice is logged.
- The check catches a stale copy. It cannot catch someone editing the fixed text while keeping the stamps; managed settings cover the rules that matter most.

## What else is shared, and how

| Layer | Through | Use for | Not for |
|---|---|---|---|
| Retrieval | Microsoft 365 connector (each engineer signs in; reads Word, Excel, PowerPoint, PDF, .txt, .md, .csv, .json, not .jsonl) and the `mei-library` plugin | Cloud threads and chat users finding firm and project documents | Writing records |
| Status | One artifact per engineering project, shared with the project team inside the organization | Open check-outs, open requests, recent publishes, for anyone to see | Records or deliverables |
| Review | Docs artifacts with comments | A checker comments on a draft before it goes to P | The issued document |
| Chat users | A standard Claude Project shared on the Team plan, holding firm standards | Questions from staff who never run Claude Code | Project work |
| Memory | Per-user project memory | Personal preferences | Anything another user needs; that goes in the workspace |

No check-out server or other firm-hosted service is planned. If the firm adopts a document-management system (SharePoint check-out, ProjectWise, Autodesk Construction Cloud, Vault), only the inside of `mei-p.ps1` changes.

## Working on P drive files

**Bar.** Today the P drive relies on the file server's basic locking: an application locks the file it has open, others get read-only, locks clear on their own when a connection drops, and there is no check-out, version history or audit trail. Both modes below keep that locking and add version history and an activity log.

Each file type and folder is assigned a mode in the mode table in `mei-config`. Claude never chooses the mode.

| | Mode A: copy-out (default) | Mode B: work in place |
|---|---|---|
| For | Stand-alone files Claude edits: .docx, .xlsx, .csv, .md, .txt, PDF markups | Files that only work at their P location or in their native tool: CAD drawings with xrefs, sheet sets, Revit, PLC and HMI projects under `5.4 Programming`, files with relative links |
| Edited by | Claude, on the SharePoint copy | The engineer, or Claude through CAD or engineering tools installed on the engineer's computer, on the P file |
| Lock | Read-only flag on the P file plus a register entry | The application's own lock (AutoCAD's `.dwl`), as today, plus a register entry |
| Version history | A SharePoint version at every accepted publish | SharePoint snapshots when the session opens and when it closes |
| Overwrite guard | Before publishing, the P file must match its fingerprint from check-out | Before a rollback, the P file must match its fingerprint at close |

### Mode A: copy-out
1. **Check out** (`/mei-checkout <file>`): copy the P file to the same relative path under `work\`, write the register entry, set the P file read-only.
2. **Edit** only the `work\` copy.
3. **Publish** (`/mei-publish`) when the engineer accepts a change: fingerprint check, copy to P, record the new fingerprint. Intermediate saves stay in SharePoint.
4. **Reject:** restore the `work\` copy from SharePoint version history; republish only if P holds the rejected version.
5. **Check in** (`/mei-checkin`): final publish if needed, clear read-only, remove the register entry.

### Mode B: work in place
1. **Open** (`/mei-open <file>`): copy the P file, and the xrefs it lists, to the same relative path under `work\`; write the register entry with fingerprints. Nothing on P changes.
2. **Work** on P: the engineer edits in the native tool, or tells Claude what to change and Claude does it through the installed tool. The application's lock protects the file.
3. **Close** (`/mei-close`): copy the P file over the same `work\` path. SharePoint now holds the opened and closed states as two versions of one file.
4. **Rollback:** copy the opened snapshot back to P, only if P still matches the closed fingerprint.

### One script, cheap commands
`mei-p.ps1` holds all the logic, with one verb per action: `checkout`, `publish`, `reject`, `checkin`, `open`, `close`, `rollback`, `status`, `expire`. It finds files from the register, checks fingerprints, copies, sets and clears read-only, logs to `_mei\activity.csv`, and prints one line.

Each command (`/mei-publish` and the others) is a one-line skill with `disable-model-invocation: true`. The skill runs the script through Claude Code's `` !`command` `` preprocessing, so the script runs before the model sees anything and the model only relays the result. Without an argument, `/mei-publish` publishes every file the user has checked out in the project whose workspace copy differs from P. If preprocessing is not available in Projects threads, the fallback skill says only "run this command and report its output line".

### Stale check-outs
Locks on the network drive clear by themselves when a connection is lost; nobody overrides a live lock. The register behaves the same way:
- A Mode B session holds no lock of its own beyond the application's. Its register entry expires when its owner next runs preflight, or after `checkout_expiry_days`.
- A Mode A check-out with no publish and no session by its owner for `checkout_expiry_days` (in `mei-config`) is expired by the next `mei-p.ps1` run from anyone. The script clears read-only only if the P file still matches its fingerprint, moves the entry to `_mei\checkouts\expired\`, and logs it. The `work\` copy stays in SharePoint, so unpublished work is not lost, and the owner is told at their next preflight.
- A live check-out cannot be overridden by anyone, as on the network drive.

### Edge cases
- **Why a file is read-only.** Nothing on P can explain a Mode A read-only file without adding a file there. The status page lists open check-outs.
- **Lock files.** Mode B leaves AutoCAD's `.dwl` files exactly as today. Mode A adds no lock files to P.
- **Sync timing.** SharePoint versions exist only once OneDrive has uploaded. The script waits for the file to show as synced before publishing or closing.
- **Path length.** SharePoint paths are limited to 400 characters; the script refuses a check-out that would exceed it.
- **Script control.** Cylance has blocked `powershell -File`. If it blocks `mei-p.ps1`, the commands load the script's text and run it inline instead.

## Workspace layout

```
<lib>\1234-98765 - Client - Example Project\
  work\              Mode A working copies and Mode B snapshots, mirroring P's relative paths
  drafts\            new documents not yet on P (review drafts, memos)
  handoffs\          YYYY-MM-DD_<discipline>_<user>_<topic>.md
  _mei\
    profile.json     project number and name, client, P root, status page link, disciplines
    checkouts\       register: one file per open check-out or Mode B session; expired\ below it
    records\         mei-project-records files (index in .json or .csv)
    requests\        cross-discipline requests: <to-discipline>_<id>.md
    activity.csv     one line per checkout, publish, checkin, open, close, rollback, expiry, version override
```

A new deliverable is created in `drafts\` and goes to its P folder only through `/mei-publish` after the engineer accepts it.

## Several engineers on one project

- **Discipline.** Each engineer's instructions name one discipline. Work for another discipline becomes a request file; that engineer's preflight reports it.
- **One owner per file.** One register entry per P file. Preflight shows everyone's open entries.
- **Concurrent writes.** When two people change one file at the same time through OneDrive, OneDrive keeps both as a "-PCNAME" copy instead of merging. So every shared register is one file per entry, created only if absent, never a single shared table.
- **Status page.** Rebuilt from `_mei` by any engineer's thread. If artifact tools are not available in Projects threads, it is a markdown file in the workspace.
