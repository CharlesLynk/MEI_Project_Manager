# SharePoint and Claude organization setup

What an Owner, the site owner, the release publisher and each engineer set up once so the MEI skills work. This page is for people. The values Claude and `mei-p.ps1` use are in the skill [mei-config](../plugins/mei/skills/mei-config/SKILL.md); if this page and that skill differ, the skill is right. How the pieces work together is in the [multi-user workflow](./MULTI-USER-WORKFLOW.md).

## Where things are

| Item | Value |
|---|---|
| Site | I&C Department SharePoint, `https://mbroh.sharepoint.com/sites/ICDepartmentSharePoint` |
| Library | Projects ([All Documents](https://mbroh.sharepoint.com/sites/ICDepartmentSharePoint/Projects/Forms/AllItems.aspx)) |
| Firm reference files | `_Claude\reference`, at the root of the library |
| Release record and project instructions | `_Claude\release`, at the root of the library |
| Project workspaces | One folder per project at the root of the library |
| Skills and `mei-p.ps1` | The GitHub repository `MEI_Project_Manager`, synced to every member by the Claude organization |

```text
Projects  (library root)
├── _Claude\
│   ├── reference\                             firm files Claude reads; read-only to engineers
│   │   ├── cad\                               MEI CAD standard: layers, title block, sheet numbering, symbol legend
│   │   ├── specifications\                    approved company master specifications only
│   │   ├── owners\<Owner>\                    per owner: tag-naming conventions, HMI and alarm standards
│   │   ├── submittals\                        stamp and disposition wording
│   │   ├── forms\                             kickoff form, OPCC workbook, meeting-minutes template
│   │   └── starter-records\                   starter checklists and registers
│   └── release\                               written only by the release publisher; read-only to everyone else
│       ├── RELEASE.json                       approved commit, date, SHA-256 of every plugin file, template stamps
│       └── PROJECT-INSTRUCTIONS.md            the instructions engineers paste, stamped
├── 0000-000000 - Client - ProjectName\        a project workspace
│   ├── work\                                  Mode A working copies and Mode B snapshots, same relative paths as P
│   ├── drafts\                                new documents not yet on P
│   ├── handoffs\                              notes passing work between engineers
│   └── _mei\                                  profile, check-out register, records, requests, task packets, activity logs
└── ...
```

No copy of the skills is kept on SharePoint. The Git repository itself is never placed there.

## Claude organization, once, by an Owner

1. **Plan.** Team or Enterprise, with Claude Code Projects available to the engineers who will use it.
2. **Capabilities.** In organization settings, turn on code execution and file creation. Skills do not run without it.
3. **Plugins.** In organization settings, Plugins & skills: Add, Sync from GitHub, choose the `MEI_Project_Manager` repository (install the Claude GitHub App on it when asked), and set the default access to Installed by default. Both plugins, `mei` and `mei-library`, then appear for every member. Decide how sync and release line up ([Release](./RELEASE.md), Timing): with Sync automatically on, a push reaches everyone at once and preflight fails for everyone until the release publisher publishes that commit.
4. **Remote Control.** Allow Remote Control for the organization, so a Claude Code project can run local threads on an engineer's computer. Require trusted devices blocks local threads; leave it off unless the firm decides otherwise.
5. **Microsoft 365 connector.** In organization settings, Connectors: add Microsoft 365. A Microsoft Entra Global Administrator grants consent for the tenant. Leave write actions off. Each member then connects their own account.
6. **Managed settings.** After pilot check P8 passes, paste [managed-settings.json](../managed-settings/managed-settings.json) into Organization settings > Claude Code > Managed settings ([managed settings](../managed-settings/README.md)).
7. **If the library's license does not allow GitHub hosting.** Remove `mei-library` from the repository and upload it as a plugin zip in Plugins & skills instead. Nothing else changes.

## SharePoint, once, by the site owner

| Folder | Engineers | Release publisher | Document control |
|---|---|---|---|
| `_Claude\reference` and everything in it | Read | Read | Edit |
| `_Claude\release` | Read | Edit | Read |
| Project workspaces | Edit, for the project team | - | Edit |

Break inheritance on `_Claude` and on `_Claude\release` to set this. Choose one OneDrive method for the library, Sync or "Add shortcut to My files", and use it everywhere; Microsoft does not allow both for the same library. Keep version history on for the library: every accepted publish and every Mode B snapshot is a version of a file in `work\`.

## Release publisher, at every release

After the user pushes a commit that passes the repository gates: build RELEASE.json for that commit, stamp the project instructions, and write both to `_Claude\release`. The steps are in [Release](./RELEASE.md).

## Each engineer, once

1. Sign in to Claude (the desktop app and claude.ai/code) with the organization account. The MEI skills are already there.
2. Sync the Projects library with OneDrive.
3. Connect Microsoft 365 under Customize, Connectors.
4. Map the P drive to a drive letter if it is not already, and confirm the P drive root recorded for each project opens from this computer.
5. Keep the desktop app running (or `claude remote-control`) when working, so the project can run local threads.

## Each project, once

1. Create the workspace folder in the library, named `0000-000000 - Client - ProjectName`.
2. In a local thread, ask Claude to set up the project. It creates `work\`, `drafts\`, `handoffs\` and `_mei` with its subfolders, and fills `_mei\profile.json` with you (`mei-project-setup`).
3. Create the project's status page, an artifact shared with the project team inside the organization, and record its link in the profile.

## Each engineer on a project, once

1. Create your own Claude Code project for the engineering project.
2. Paste the text between the BEGIN and END lines of `_Claude\release\PROJECT-INSTRUCTIONS.md` into Project settings > Instructions. Edit only the PROJECT block: project and client numbers and names, your discipline, the P drive project root, the workspace folder name. Do not edit anything else; preflight compares your copy with the published one.
3. In Project settings > Plugins, add `mei` and `mei-library`.
4. Connect your synced copy of the project workspace folder as the folder for local threads.
5. Start a session. The coordinator runs preflight first and reports what, if anything, needs updating.

When a release changes the instructions, preflight tells each engineer, and each pastes the new published text again with their own PROJECT block.

## Moving to another SharePoint site or library

1. In the repository, change the Settings table in `mei-config` and the table at the top of this page. Commit, push and release.
2. Create `_Claude\reference` and `_Claude\release` in the new library with the same permissions and copy their contents across.
3. Move the project workspaces. Record IDs do not change; update `sharepoint_library_url` in each `profile.json`.
4. Each engineer syncs the new library, connects the moved workspace folder for local threads, and updates the workspace folder in their PROJECT block if its name changed. The release publisher republishes the instructions if the Brain location line of the template changed.
