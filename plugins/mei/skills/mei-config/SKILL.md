---
name: mei-config
description: MEI environment settings - the SharePoint site and library, the project workspaces, the _Claude reference and release folders, the release check run at session start, the mode table that assigns each P drive file to Mode A (copy-out) or Mode B (work in place), the check-out stale and expiry days and the other settings mei-p.ps1 reads, and how local and cloud threads reach each location. Use whenever a location, a setting, a file's mode or the release check is needed, or when the SharePoint location changes.
---
# MEI configuration

Runs in: either. The release check and anything that reads a folder run in a local thread.

This is the only file in the MEI plugins that names a SharePoint site, library or folder, and the only home of the settings and mode table that `mei-p.ps1` reads. Every other skill refers to locations by the keys below. To move to another site or library, change Settings here; nothing else changes. Record and deliverable IDs never change with a move.

## Settings

`mei-p.ps1` reads this table at every run. Keep the key column lowercase and one value per row.

| Key | Value |
|---|---|
| site_url | https://mbroh.sharepoint.com/sites/ICDepartmentSharePoint |
| library_name | Projects |
| library_url | https://mbroh.sharepoint.com/sites/ICDepartmentSharePoint/Projects |
| reference_folder | `_Claude\reference`, at the library root |
| release_folder | `_Claude\release`, at the library root |
| working_root | The library root. Each project workspace is a folder directly in it |
| repository | https://github.com/CharlesLynk/MEI_Project_Manager.git |
| marketplace | mbroh |
| plugins | mei, mei-library |
| script | `scripts\mei-p.ps1` in the `mei` plugin. Run it as `& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" <verb> <arguments>` from the project workspace |
| checkout_stale_days | 2 |
| checkout_expiry_days | 5 |
| sync_wait_seconds | 90 |
| sharepoint_path_limit | 400 |
| excel_path_limit | 218 |
| default_mode | A |

- Days are working days, Monday to Friday, counted from the date of the entry's last activity. Activity is the owner's last `mei-p.ps1` verb on that entry, a save of the Mode A work copy, or a save of a Mode B file on P. A run that only reports status is not activity.
- `checkout_stale_days`: from this many idle working days, `mei-status` and preflight mark the entry stale for everyone, with its owner and idle days, and tell the owner to publish and check in, or reject and check in.
- `checkout_expiry_days`: an entry idle this many working days is expired by the next `mei-p.ps1` run from anyone, its owner's status run included; a run in which the owner acts on files does not expire the owner's own entries. Expiry never changes a P file's content and keeps the work copy (`mei-document-control`, Expiry).
- `sync_wait_seconds`: the longest one run of the script waits, across all its files, for OneDrive to upload a work copy before it publishes, or before and after it closes. Publishing is refused, with nothing written, if the upload is still pending; run the command again. `0` turns the wait off.
- `sharepoint_path_limit`: SharePoint's limit on a decoded path, from `library_url` to the end of the file name. A check-out or open whose work copy would exceed it is refused.
- `excel_path_limit`: Excel cannot open a file whose full path is longer than this. The script still checks out such a file but adds a note to shorten the folder names.
- Windows path limit: not a setting. The script reads what Windows allows on the computer it runs on (259 characters, or 32,767 where Windows long paths are turned on) and refuses a check-out or open whose work copy or P path would exceed it. It never changes the Windows setting; that is IT's (`mei-document-control`, Edge cases).
- `default_mode`: the mode of a file that matches no row of the mode table.

`<lib>` below is the library root as this computer sees it: the parent of the project workspace folder.

## Reference folders

| Path | Holds | Who writes |
|---|---|---|
| `<lib>\_Claude\reference\cad\` | MEI CAD standard: layers, title block, sheet numbering, symbol legend | Document controller |
| `<lib>\_Claude\reference\specifications\` | Approved company master specifications only | Document controller, after reviewer approval |
| `<lib>\_Claude\reference\owners\<owner>\` | One folder per owner: tag-naming conventions, HMI and alarm standards | Document controller |
| `<lib>\_Claude\reference\submittals\` | Submittal review stamp and disposition wording | Document controller |
| `<lib>\_Claude\reference\forms\` | Current kickoff form, OPCC workbook, meeting-minutes template | Document controller |
| `<lib>\_Claude\reference\starter-records\` | Starter checklists and registers | Document controller |

Everything under `_Claude` is read-only to you. Never write, rename or delete there. What each reference folder is used for is in `mei-shared-resources`.

## Release folder

| Path | Holds | Who writes |
|---|---|---|
| `<lib>\_Claude\release\RELEASE.json` | The released commit, its date, the SHA-256 of every file in the two plugins, and the stamps of the project instructions | The release publisher |
| `<lib>\_Claude\release\PROJECT-INSTRUCTIONS.md` | The project instructions every engineer pastes into their Claude Code project, stamped with TEMPLATE_VERSION and TEMPLATE_SHA256 | The release publisher |

The plugins themselves reach every account by organization sync from the repository; the release folder records which commit is the approved release.

## Release check

Step a of preflight (`mei-start`). Run in a local thread, from the project workspace:

```text
& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" release
```

It prints one line:

- `release OK: commit <12 characters> released <date>; <n> plugin files match; TEMPLATE_VERSION <v>, TEMPLATE_SHA256 sha256:<12>` is PASS.
- `release FAIL: ...` names the count of changed, missing and extra plugin files, the first of each, and any problem with the published instructions. It is FAIL.
- `release ERROR: ...` (no workspace, no release file) is FAIL, with the line as the reason.

What it compares: every file of the installed `mei` and `mei-library` plugins with the SHA-256 recorded for it in RELEASE.json, text files with CRLF read as LF; and the published PROJECT-INSTRUCTIONS.md with its own TEMPLATE_SHA256 and with RELEASE.json. The released commit is compared with the commit of the installed plugin only where Claude Code shows the installed commit; otherwise report "commit not compared". Comparing the instructions the user pasted with the published copy is step b of preflight, done by reading, not by the script.

## Mode table

How a P drive file is worked on (`mei-document-control`). `mei-p.ps1` reads this table: rows are checked top to bottom and the first match wins. A folder row matches that folder name anywhere in the path below the project root; an extension row matches the end of the file name. A file that matches no row takes `default_mode`. You never choose or override a file's mode. If a file should not be in the mode the table gives it, stop and ask the user to have the maintainer add a row.

| Match | Kind | Mode | Why |
|---|---|---|---|
| `5.4 Programming\` | folder | B | PLC and HMI projects work only at their location and in their own tools |
| `.dwg`, `.dxf` | extension | B | AutoCAD drawings: xrefs, images, sheet sets and plot settings resolve from the P location |
| `.dst` | extension | B | AutoCAD sheet sets |
| `.rvt`, `.rfa`, `.rte` | extension | B | Revit models, families and templates |
| `.acd`, `.mer`, `.apa` | extension | B | PLC and HMI project files kept outside the programming folder |
| `.docx`, `.xlsx`, `.csv`, `.md`, `.txt`, `.pdf` | extension | A | Stand-alone files Claude edits on the work copy |

## Reaching the library

| Where the work runs | How |
|---|---|
| Local thread of a Claude Code project | A Claude Code session on the engineer's computer, in a folder the engineer connected: the project workspace in the OneDrive-synced library. `<lib>` is its parent. Do not assume it is under `%OneDrive%` |
| Cloud thread | Through the Microsoft 365 connector, by `library_url`. Read only unless the firm has turned on write actions. A cloud thread never writes the workspace; it returns files for a local thread to place |
| The coordinator of a Claude Code project | No file access and no connectors. It dispatches a thread |
| Claude desktop app, web or phone conversation | The Microsoft 365 connector for reading, or files the engineer attaches |

A synced file that is online-only downloads when it is read. If a read fails, ask the engineer to let OneDrive finish, or to set the folder to "Always keep on this device". If a folder you need is not reachable, ask for that folder; never ask for the whole library or the user's profile folder.

## Reaching the P drive

- Only a local thread reaches it, at `nas_root` in the project profile (`mei-project-records`). Never derive the root from another form of the path; a mapped `P:` root and a `\\server\share` root are recorded as verified.
- Reading is allowed. Writing is only through `mei-p.ps1` (`mei-document-control`). No other tool, command or script creates, changes, renames, moves or deletes anything on the P drive.

## Where other skills get their locations

| Need | Location |
|---|---|
| Firm standards and templates (`mei-shared-resources`) | `<lib>\_Claude\reference\...` as in the table above |
| The release and the published project instructions (`mei-start`, preflight) | `<lib>\_Claude\release\` |
| A project workspace (`mei-project-setup`) | `<lib>\<0000-000000 - Client - ProjectName>\` |
| SharePoint entry point for people | `library_url` |
