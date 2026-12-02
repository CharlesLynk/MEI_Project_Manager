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
- The release publisher stamps TEMPLATE_VERSION and TEMPLATE_SHA256 (the hash of the fixed text) into the published copy, including the PROJECT block users copy, with inline commands written down in [Release](./RELEASE.md). TEMPLATE_VERSION changes only when the fixed text changes.
- The coordinator of a Claude Code project has no file access, so its first act each session is a local `preflight` thread (`mei-start`). Preflight compares the two stamps in the user's instructions with the published copy, runs the release check (`mei-p.ps1 release`), confirms the P drive and workspace are reachable, runs `mei-p.ps1 status start`, and reports open check-outs and requests addressed to the user's discipline.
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
3. **Publish** (`/mei-publish`) when the engineer accepts a change: fingerprint check, wait for OneDrive to show the work copy synced, check no one has the P file open, keep the P file it replaces in `_mei\checkouts\prev\`, copy to P, record the new fingerprint. Intermediate saves stay in SharePoint.
4. **Reject** (`/mei-reject <file>`): if the work copy holds an unpublished change, restore it from P. If the change was already published and P still holds it, put the version kept in `prev\` back on P and in the work copy. If P was changed outside the check-out, the engineer's unpublished change is dropped and the work copy and fingerprint take P's new content, so the engineer can carry on or check in. Before a work copy is overwritten the script waits for OneDrive to upload it, so the rejected version stays in SharePoint's version history.
5. **Check in** (`/mei-checkin`): final publish if needed, clear read-only, move the register entry to `_mei\checkouts\closed\`. To give up a check-out without publishing, `/mei-reject` then `/mei-checkin`.

### What a check-out means
A Mode A check-out says "I am changing this file; until I check it in, nobody else changes it". It gives one writer per P file while everyone else keeps reading the last published version on P.

| | What it does | What it does not do |
|---|---|---|
| The P file | Read-only flag set at once, seen by everyone on the share: Word and Excel open it read-only; another MEI check-out of it is refused | Stop anyone reading or copying it. Change NAS permissions. Stop a person with write rights clearing the flag in Explorer and saving; that is caught at publish, below |
| The register entry | Records owner, computer, time and the P file's fingerprint; listed by `/mei-status`, preflight and the status page for every MEI user once OneDrive has synced it | Exist for people who do not use MEI; for them the read-only flag is the only sign |
| The work copy | Holds the owner's edits in SharePoint, with a version at every save | Reach P before the owner publishes |
| Publish | Copies the work copy to P only if P still matches the fingerprint, so a change made on P by anyone else is never overwritten | Merge two people's changes; a refused publish is resolved by people |

The read-only flag is a signal, not a lock the server enforces; the fingerprint check at publish is what makes the check-out safe. A check-out costs the owner nothing to keep, but it blocks every other MEI user from changing that file, so it should be short: check out, change, publish, check in.

### Mode B: work in place
1. **Open** (`/mei-open <file>`): copy the P file, and the xrefs it lists, to the same relative path under `work\`; write the register entry with fingerprints. Nothing on P changes.
2. **Work** on P: the engineer edits in the native tool, or tells Claude what to change and Claude does it through the installed tool. The application's lock protects the file.
3. **Close** (`/mei-close`): keep the opened snapshot in `_mei\checkouts\prev\`, then copy the P file over the same `work\` path and record its closed fingerprint. SharePoint now holds the opened and closed states as two versions of one file. The entry moves to `_mei\checkouts\closed\`.
4. **Rollback** (`/mei-rollback <file>`): copy the opened snapshot from `prev\` back to P, only if every changed file on P still matches its closed fingerprint.

### One script, cheap commands
`mei-p.ps1` holds all the logic, with one verb per action: `checkout`, `publish`, `reject`, `checkin`, `open`, `close`, `rollback`, `status`, `expire`, `log` (a note, such as a version override) and `release` (the release check). It finds files from the register, checks fingerprints, copies, sets and clears read-only, logs to the user's own file in `_mei\activity\`, and prints one line: `<verb> OK|REFUSED|FAIL|ERROR: <text>`.

Eight commands, `/mei-checkout`, `/mei-publish`, `/mei-reject`, `/mei-checkin`, `/mei-open`, `/mei-close`, `/mei-rollback` and `/mei-status`, are one-line skills with `disable-model-invocation: true`. Each runs the script through Claude Code's `` !`command` `` preprocessing, so the script runs before the model sees anything and the model only relays the result. Without an argument, `/mei-publish` publishes every file the user has checked out in the project whose workspace copy differs from P. If preprocessing does not run in a Projects thread, the same skill tells the model to run the command once with the PowerShell tool and reply with its one output line. Every verb that writes to P is one of these commands, typed by the engineer: the command is the engineer's decision, and Claude cannot start it (`disable-model-invocation`). Undoing a change is a write to P like any other, so reject and rollback are commands too. `status` (preflight), `release` (preflight), `log` and `expire` have no command; Claude runs them with the PowerShell tool and relays the line the same way. `status` and `expire` change nothing on P except clearing the read-only flag of an expired check-out whose P file is unchanged.

### Stale check-outs
Locks on the network drive clear by themselves when a connection is lost; nobody overrides a live lock. The register behaves the same way:
- **Idle time** is counted in working days (Monday to Friday) from the entry's last activity: the owner's last verb on that entry, a save of the Mode A work copy, or a save of a Mode B file on P. Running status, or any other command on other files, is not activity on this one.
- **Stale** after `checkout_stale_days` (2): every engineer's `/mei-status` and preflight show the entry as stale with its owner and idle days, and the owner is told to publish and check in, or reject and check in.
- **Expired** after `checkout_expiry_days` (5, one working week), by the next `mei-p.ps1` run from anyone, the owner's preflight included. For Mode A the script clears read-only only if the P file still matches its fingerprint, moves the entry to `_mei\checkouts\expired\`, and logs it. The `work\` copy stays in SharePoint, so unpublished work is not lost; the owner is told once. A run in which the owner acts on files does not expire the owner's own entries, so a check-out never expires in the middle of its owner's command.
- **Resume.** If the owner checks the file out again and the P file has not changed since the expiry, the script keeps the work copy with its unpublished edits and registers a new check-out. If P has changed, the check-out is refused until the owner compares the two and moves the work copy aside.
- **Mode B.** A session holds no lock of its own beyond the application's. Its owner's next preflight closes it (`mei-p.ps1 status start`, which takes the closing snapshot). After `checkout_expiry_days` idle, the next run from anyone closes it the same way and records it as expired.
- An active check-out cannot be overridden by anyone, as on the network drive. Expiry is safe because it never changes a P file's content, keeps the work copy, and the fingerprint check stops a later publish from overwriting anything that changed in between.

### Edge cases
- **Why a file is read-only.** Nothing on P can explain a Mode A read-only file without adding a file there. The status page lists open check-outs.
- **Lock files.** Mode B leaves AutoCAD's `.dwl` files exactly as today. Mode A adds no lock files to P.
- **Sync wait.** The work copy lives in the OneDrive-synced library, and SharePoint makes a version only when OneDrive has uploaded the file. Before publishing, the script waits until OneDrive shows the work copy as synced, so the exact bytes going onto P already exist as a SharePoint version: every published version can be recovered and audited (P keeps no history of its own), a rejected version really is in version history, and other engineers and cloud threads reading SharePoint see what is on P. Without the wait, a computer that went offline straight after publishing would leave a version on P that exists nowhere else. One run waits at most `sync_wait_seconds` (90) in all, checking every 3 seconds; usually it is a few seconds. If the upload is still pending, publish is refused with nothing written: run the command again. Close waits the same way but closes anyway and reports "upload pending". Where OneDrive's state cannot be read, the script goes ahead and says "sync not confirmed".
- **Path length.** The script refuses a check-out or open whose work copy or P path is longer than Windows allows on that computer (259 characters, or 32,767 where IT has turned on long paths; the script reads the setting and never changes it), or whose SharePoint path would exceed SharePoint's 400 (`sharepoint_path_limit`). For Excel files over 218 characters (`excel_path_limit`) it adds a note, because Excel cannot open them. The work copy's path is the workspace path plus `work\` plus the P relative path, so it is usually longer than the P path: keep P folder trees shallow and names short. Turning on long paths does not lift the limit for people: File Explorer and Office still cannot open such files, and computers without the setting cannot use them.
- **File in use.** Before publishing or rolling back, the script refuses if the P file is open in an application (an Office `~$` owner file, an AutoCAD `.dwl`, or a file it cannot open exclusively).
- **Script control.** Cylance has blocked `powershell -File`. If endpoint protection blocks `mei-p.ps1`, the command stops and the engineer tells IT; nothing on P is written another way. Whether and how the script is allowed (for example by signing it) is IT's decision, tested in pilot check P15. Loading the script's text and running it inline to get past a block is not done: it would be working around endpoint protection. The options for IT, with the recommended one (sign the script and safe-list the signing certificate), are in OPEN-ITEMS, OI-75.
- **Conflict copies.** If OneDrive has made a "-PCNAME" copy of a register entry, `/mei-status` reports it for a person to resolve.

## Workspace layout

```
<lib>\1234-98765 - Client - Example Project\
  work\              Mode A working copies and Mode B snapshots, mirroring P's relative paths
  drafts\            new documents not yet on P (review drafts, memos)
  handoffs\          YYYY-MM-DD_<discipline>_<user>_<topic>.md
  _mei\
    profile.json     project number and name, client, P root, status page link, disciplines
    checkouts\       register: one file per open check-out or Mode B session, <key>.json, written only by mei-p.ps1
      closed\        the last closed entry of each file (rollback reads it)
      expired\       every expired entry
      prev\          the one earlier version reject and rollback need
    records\         mei-project-records files, with index.json
    requests\        cross-discipline requests: <to>_<yyyy-mm-dd>_<from>_<user>_<n>.md, <to> and <from> one of Electrical, IC, Civil
    tasks\           one folder per task: what was asked and what came back
    activity\        <user>@<computer>.csv, one per engineer and computer: one line per checkout, publish, reject, checkin, open, close, rollback, expiry, note and version override
```

A new deliverable is created in `drafts\`. When the engineer accepts it and names its P folder, it is copied to `work\<P folder>\<file name>` and checked out there with `/mei-checkout`, which registers it as a new file; `/mei-publish` then creates it on P. The P folder must already exist; the script creates no folders on P.

## Several engineers on one project

- **Discipline.** Each engineer's instructions name one discipline. Work for another discipline becomes a request file; that engineer's preflight reports it.
- **One owner per file.** One register entry per P file. Preflight shows everyone's open entries.
- **Concurrent writes.** When two people change one file at the same time through OneDrive, OneDrive keeps both as a "-PCNAME" copy instead of merging. So every shared register is one file per entry, created only if absent, never a single shared table.
- **Status page.** Rebuilt from `_mei` by any engineer's thread. If artifact tools are not available in Projects threads, it is a markdown file in the workspace.
