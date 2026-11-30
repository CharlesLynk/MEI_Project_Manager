# SharePoint and Claude organization setup

What an Owner, the site owner and each engineer set up once so the MEI skills work. This page is for people. The values Claude uses are in the skill [mei-config](../plugins/mei/skills/mei-config/SKILL.md); if this page and that skill differ, the skill is right.

## Where things are

| Item | Value |
|---|---|
| Site | I&C Department SharePoint, `https://mbroh.sharepoint.com/sites/ICDepartmentSharePoint` |
| Library | Projects ([All Documents](https://mbroh.sharepoint.com/sites/ICDepartmentSharePoint/Projects/Forms/AllItems.aspx)) |
| Firm reference files | `_Claude\reference`, at the root of the library |
| Project workspaces | One folder per project at the root of the library |
| Skills | The GitHub repository `MEI_Project_Manager`, synced to every member by the Claude organization |

```text
Projects  (library root)
├── _Claude\
│   └── reference\                             firm files Claude reads; read-only to engineers
│       ├── cad\                               MEI CAD standard: layers, title block, sheet numbering, symbol legend
│       ├── specifications\                    approved company master specifications only
│       ├── owners\<Owner>\                    per owner: tag-naming conventions, HMI and alarm standards
│       ├── submittals\                        stamp and disposition wording
│       ├── forms\                             kickoff form, OPCC workbook, meeting-minutes template
│       └── starter-records\                   starter checklists and registers
├── 0000-000000 - Client - ProjectName\        a project workspace
│   ├── _mei\                                  project profile, records, index, working-copy manifest, task packets
│   └── ...                                    working copies at the same relative paths as the P drive
└── ...
```

No copy of the skills is kept on SharePoint. The Git repository itself is never placed there.

## Claude organization, once, by an Owner

1. **Plan.** Team or Enterprise.
2. **Capabilities.** In organization settings, turn on code execution and file creation. Skills do not run without it. Turn on the combined chat and Cowork experience if it is offered.
3. **Plugins.** In organization settings, Plugins & skills: Add, Sync from GitHub, choose the `MEI_Project_Manager` repository (install the Claude GitHub App on it when asked), leave Sync automatically on, and set the default access to Installed by default. Both plugins, `mei` and `mei-library`, then appear for every member. A push to the repository's default branch updates everyone.
4. **Microsoft 365 connector.** In organization settings, Connectors: add Microsoft 365. A Microsoft Entra Global Administrator grants consent for the tenant. Leave write actions off. Each member then connects their own account.
5. **If the library's license does not allow GitHub hosting.** Remove `mei-library` from the repository and upload it as a plugin zip in Plugins & skills instead. Nothing else changes.

## SharePoint, once, by the site owner

| Folder | Engineers | Document control |
|---|---|---|
| `_Claude\reference` and everything in it | Read | Edit |
| Project workspaces | Edit, for the project team | Edit |

Break inheritance on `_Claude` to set this. Choose one OneDrive method for the library, Sync or "Add shortcut to My files", and use it everywhere; Microsoft does not allow both for the same library.

## Each engineer, once

1. Sign in to the Claude desktop app with the organization account. The MEI skills are already there under Customize, Skills.
2. Sync the Projects library with OneDrive.
3. Connect Microsoft 365 under Customize, Connectors.
4. Map the P drive to a drive letter if it is not already. The desktop app cannot be given a `\\server\share` path.

## Each project, once

1. Create the workspace folder in the library, named `0000-000000 - Client - ProjectName`.
2. Create a Claude Project for it, share it with the project team, and paste the standing instructions from [project setup](../plugins/mei/skills/mei-project-setup/SKILL.md).
3. In a conversation in that Project, grant the workspace folder and the project's folder on the P drive, and ask Claude to set up the project. It creates `_mei` and fills the project profile with you.

Each engineer on the project grants the same two folders in their own app.

## Moving to another SharePoint site or library

1. In the repository, change the Settings table in `mei-config` and the table at the top of this page. Commit and push.
2. Create `_Claude\reference` in the new library with the same permissions and copy its contents across.
3. Move the project workspaces. Record IDs do not change; update `sharepoint_library_url` in each `project.json` and the folder named in each Claude Project's standing instructions.
4. Each engineer syncs the new library and grants the moved workspace folder.
