# System map

How the four systems fit together: this GitHub repository, the P drive, SharePoint, and a Claude session. This page is for people. The rules the agents follow are in the skills named in each section; if this page and a skill differ, the skill is right and this page needs fixing.

## The picture

```text
 GitHub repository                    P drive (NAS)                      SharePoint
 MEI_Project_Manager                  \\FS01 ... \Client\Project         team library
 ------------------                   ----------------------             ----------------------------
 plugins/mei                          project files of record            coauthored Word and Excel files
   agents (6)                         firm templates and standards       project workspace (one per project)
   skills                             issued packages                      _mei\profile.md
 version = Git commit                 version = SHA-256 of each file       _mei\records\*.csv
        |                                    |          ^                  _mei\working-copies.csv
        | install or update                  | pull     | push             _mei\tasks\...
        | (plugin mei@mbroh)                 | (copy)   | (publisher)      working copies, same relative paths
        v                                    v          |                        ^
 +----------------------------------------------------------------------------------------+
 |  Claude Code, started in the project workspace                                         |
 |    TaskMaster   reads the profile and registers, plans, builds packets, verifies       |
 |    specialists  cad, conflict-detection, generalist, specifications, submittal-review  |
 |  Nothing in the chat is a record. Everything kept is written to the workspace.         |
 +----------------------------------------------------------------------------------------+
```

## What each system holds

| System | Holds | Never holds | A version is | Changed by |
|---|---|---|---|---|
| GitHub repository | The agents and skills (the `mei` plugin), and the material for maintaining them | Client files, project paths, registers, credentials | The Git commit | The repository maintainer |
| P drive | Project files of record; issued packages; firm templates and standards | Working drafts in progress | The SHA-256 hash of the file, plus the issue label a person gives it | The authorized publisher |
| SharePoint | Coauthored Word and Excel originals; each project's workspace | A second original of a P-drive file | SharePoint's own version history, and the hash for workspace files | Engineers, and TaskMaster inside the workspace |
| Claude session | What the task needs, for as long as the chat lasts | Anything that must outlive the chat | Nothing | Nobody |

Skill: `mei-project-setup`.

## Versions without revision numbers

Nobody types a revision number.

- **A file's version is its SHA-256 hash**, written like `sha256:3fa9c1d07b2e`. Two copies with the same hash are identical. If the hash changed, the file changed.
- **The agents' and skills' version is the Git commit.** The plugin manifest carries no version field, so every commit to the repository is a new version and engineers receive it at their next session or update.
- **SharePoint keeps its own history** of every save in the workspace and of every coauthored file.
- **Labels people care about stay with people.** "90% submittal", an issue date, or revision C in a title block is assigned by the engineer or document controller when something is issued. The record of that issue pairs the label with the hash of exactly what was issued.

Skill: `mei-document-control`, Version identity.

## Working on a P-drive file

1. **Pull.** The engineer names the file. It is copied into the project workspace at the same relative path, and the hash of the original is written to the manifest as the base.
2. **Work.** Changes are made only to the copy. SharePoint keeps every save.
3. **Check.** Three hashes are compared: the base, the working copy now, and the original on the P drive now.

   | Working copy | Original on the P drive | Meaning |
   |---|---|---|
   | Unchanged | Unchanged | Nothing to push |
   | Changed | Unchanged | Ready for review and push |
   | Unchanged | Changed | Someone updated the original. Pull again |
   | Changed | Changed | Conflict. Stop. The document owner reconciles |

4. **Review.** The reviewer approves one hash. Any later save is a different hash and needs approval again.
5. **Push.** The authorized publisher copies the approved file back to the P drive, after repeating the check and securing the version being replaced. TaskMaster prepares the list and never pushes.

A coauthored Word or Excel file on SharePoint is not pulled and pushed. It stays where it is; a draft is prepared in the workspace and its owner brings the changes in.

Skill: `mei-document-control`, Working copies.

## The project database

The records that carry a project from one chat to the next (deliverables, documents, requirements, decisions, interfaces, issues, tasks, findings) are register files in the workspace's `_mei\records` folder, one per record type. TaskMaster proposes a row, the engineer accepts it, and TaskMaster writes it only if the register's hash is still what it read, so two people cannot silently overwrite each other. This is the interim form until a SharePoint List or a connector is approved.

Skill: `mei-project-records`.

## Getting the agents and skills to engineers

| Step | Who | What |
|---|---|---|
| Change | Repository maintainer | Edits `plugins/mei`, runs the gates, commits |
| Publish | Repository owner | Pushes to the private GitHub repository, or an authorized person updates a copy on a shared drive |
| Enable | Engineer, once per project | In the project workspace: add the marketplace `mbroh` and install `mei@mbroh` at project scope |
| Update | Automatic | A new session picks up the newest commit. No version number to bump |

Only `plugins/mei` is installed. The bootstrap, tests, documentation, open items and correspondence stay in the repository.

Skill: `mei-project-setup`, Install the plugin. Maintainer rules: [bootstrap](../taskmasterAgentBootstrap.md), sections 6 and 14.

## Not yet settled

The working root on SharePoint, the distribution source, the Claude plan and the pilot results are open. See [OPEN-ITEMS.md](../OPEN-ITEMS.md).
