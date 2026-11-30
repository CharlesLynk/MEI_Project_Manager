---
name: mei-config
description: MEI environment settings - the SharePoint site and library, the working root for project workspaces, the _Claude reference folders for firm standards and forms, the GitHub repository the plugins come from, and how a session reaches each location and the P drive. Use whenever a path to a project workspace or a firm reference file is needed, or when the SharePoint location changes.
---
# MEI configuration

This is the only file in the MEI plugins that names a SharePoint site, library or folder. Every other skill refers to locations by the keys below. To move to another site or library, change Settings here; nothing else changes. Record and deliverable IDs never change with a move.

## Settings

| Key | Value |
|---|---|
| site_url | https://mbroh.sharepoint.com/sites/ICDepartmentSharePoint |
| library_name | Projects |
| library_url | https://mbroh.sharepoint.com/sites/ICDepartmentSharePoint/Projects |
| reference_folder | `_Claude\reference`, at the library root |
| working_root | The library root. Each project workspace is a folder directly in it |
| repository | https://github.com/CharlesLynk/MEI_Project_Manager.git |
| marketplace | mbroh |
| plugins | mei, mei-library |

`<lib>` below is the library root as this session sees it.

## Reference folders

| Path | Holds | Who writes |
|---|---|---|
| `<lib>\_Claude\reference\cad\` | MEI CAD standard: layers, title block, sheet numbering, symbol legend | Document controller |
| `<lib>\_Claude\reference\specifications\` | Approved company master specifications only | Document controller, after reviewer approval |
| `<lib>\_Claude\reference\owners\<owner>\` | One folder per owner: tag-naming conventions, HMI and alarm standards | Document controller |
| `<lib>\_Claude\reference\submittals\` | Submittal review stamp and disposition wording | Document controller |
| `<lib>\_Claude\reference\forms\` | Current kickoff form, OPCC workbook, meeting-minutes template | Document controller |
| `<lib>\_Claude\reference\starter-records\` | Starter checklists and registers | Document controller |

Everything under `_Claude` is read-only to you. Never write, rename or delete there. What each folder is used for is in `mei-shared-resources`.

## Reaching the library

| Surface | How |
|---|---|
| Claude desktop app | The engineer grants the project's workspace folder from the locally synced library, and `_Claude\reference` when firm standards are needed. `<lib>` is the parent of the granted workspace folder. Do not assume it is under `%OneDrive%`. If a folder you need is not granted, ask for that folder; never ask for the whole library or the user's profile folder |
| Claude Code | Started in the project workspace folder in the synced library. `<lib>` is its parent |
| Web or phone | Through the Microsoft 365 connector, by `library_url`. Read-only unless the firm has turned on write actions |
| None of these | The engineer attaches the files |

A synced file that is online-only downloads when it is read. If a read fails, ask the engineer to let OneDrive finish, or to set the folder to "Always keep on this device".

## Reaching the P drive

- The engineer grants the project's folder on a mapped drive letter. A `\\server\share` path cannot be granted in the desktop app.
- The project's root is `nas_root` in the project profile (`mei-project-records`). Never derive it from another form of the path.
- Read only. Never write to it (`mei-document-control`).

## Where other skills get their locations

| Need | Location |
|---|---|
| Firm standards and templates (`mei-shared-resources`) | `<lib>\_Claude\reference\...` as in the table above |
| A project workspace (`mei-project-setup`) | `<lib>\<0000-000000 - Client - ProjectName>\` |
| SharePoint entry point for people | `library_url` |
