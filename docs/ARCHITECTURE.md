# Architecture

How MEI's Claude setup is meant to work: one general-purpose Claude that picks up skills, tools and project data as the task needs them. This page is for people. The skills it describes are in the repository; what has not yet been run in Claude is listed in [OPEN-ITEMS.md](../OPEN-ITEMS.md).

## In short

- **The agent is Claude itself**, in a normal conversation in the Claude desktop app. No named agent stands between the engineer and Claude, and no hand-off to sub-agents is required.
- **Skills load on demand.** Claude sees a short list of skill names and one-line descriptions, reads a skill only when the request calls for it, and opens a skill's reference files only when the skill points to them.
- **Technical reference is a library, not 50 separate skills.** One library skill holds an index; Claude reads the index, then the one topic file it needs.
- **Project data lives in files with a fixed schema**, in the project's workspace on SharePoint, so it outlasts any conversation and any person. A connector to a real database can replace the files later without changing the schema.
- **The GitHub repository is the only source.** The organization's Claude account syncs the plugin from it; every engineer gets each commit without installing anything.

## Where engineers work

| | Claude desktop app, conversation | Claude Code | Claude on the web and phone |
|---|---|---|---|
| Role here | **Primary.** Everyday engineering work | Repository maintenance; optional for power users | Questions, review, status. No local files |
| Runs commands in | A sandbox with Python and Node, not on Windows | Windows PowerShell on the computer | A cloud sandbox |
| Local folders | Folders the engineer grants, including a mapped drive letter such as `P:`. Not `\\server\share` paths | Anything the Windows account can reach | None |
| Plugin skills | Yes | Yes | Yes |
| Plugin agents and hooks | Yes, for work that runs as a Cowork task | Yes | Ignored |
| Plugin setting that names a main agent | Ignored | Honored | Ignored |
| Connectors (Microsoft 365, custom) | Yes | Yes | Yes |
| Native Word, Excel and PDF files | Read and written in the sandbox | PDF read directly. Word and Excel need a runtime the workstations do not have | Read and written in the sandbox |

Two consequences shape everything else:

1. **Only skills work everywhere.** Anything the design depends on must be a skill, or data a skill can read. Agents, hooks and Windows commands are optional extras.
2. **The desktop app cannot be made to start as one named agent.** That is why the design does not rest on a dispatcher agent.

## Layers

Each layer costs context only when it is used.

| Layer | What it is | When it enters the conversation |
|---|---|---|
| 1. Standing instructions | A few lines in the shared Claude Project for the engineering project: its number and name, where its workspace and P-drive folder are, and "use the MEI skills" | Always. Kept under a screen |
| 2. Skill list | About 20 names with one-line descriptions | Always. A few hundred words |
| 3. A skill | Firm rules, a role procedure (CAD, specifications, submittal review, conflict detection, calculations), document control, records | When the request matches it |
| 4. A reference file inside a skill | A discipline overlay (Electrical, I&C, Civil), a library topic, a task template set, a record schema | When the skill sends Claude to it |
| 5. Project data | One record, one register index, one source document | When the task names it |
| 6. Tools | File tools, the code sandbox, Microsoft 365 search, later a project-database connector | When called |

There are 20 listed skills. The discipline content for each kind of work is three reference files inside its role skill, and the 50 technical topics are files inside the one library skill. The [skill catalog](./SKILL-CATALOG.md) lists them all.

Sub-agents remain available as an option. In the desktop app and Claude Code, Claude can hand a long reading or checking job to a specialist defined in the plugin, which keeps the main conversation small. Each specialist definition is a few lines that load the matching role skill, so the procedure has one home.

## Distribution

```text
GitHub (private)            Claude organization settings          Every engineer
MEI_Project_Manager  ---->  Plugins & skills: sync from GitHub --> desktop app, web, phone,
  marketplace "mbroh"       availability: Installed by default     and Claude Code signed in
  plugin mei                (or Required)                          with the same account
  plugin mei-library
```

- A push to the default branch is a release. Nobody copies files, and engineers need no access to GitHub.
- The plugin's version is the commit. No version number is kept by hand.
- `mei` holds what the firm wrote. `mei-library` holds the technical library derived from the purchased package, so it can be withheld, or uploaded by an Owner instead of synced, if its license requires.
- No copy of the skills is kept on SharePoint. `_Claude\reference` there holds firm standards and forms.

## Retrieval

Three bodies of material, each found a different way. None needs a search service the firm would have to run.

| Material | Where it is | How Claude finds the right part |
|---|---|---|
| Technical library: 50 topics, their 1,000 task templates, three domain briefs | Inside the `mei-library` plugin | The library skill's index (one row per topic: scope and keywords), then the single topic file. Exact and versioned with the plugin |
| Project documents on SharePoint | The firm's SharePoint and OneDrive | The Microsoft 365 connector searches with the engineer's own permissions |
| Project documents on the P drive | The project folder, granted to the session as a mapped drive | The project's document register names what matters and where; the folder map and file-discovery skill cover the rest. Read in place, never written |
| Project basis: profile, design criteria, client standards | Knowledge files of the shared Claude Project | Claude's built-in project retrieval |

If file search proves too weak on large projects, a search connector over a firm-run index is the next step. It is not built first because it needs a server and upkeep.

## Project database

The records that carry a project between conversations and between people: deliverables, documents, requirements, decisions, interfaces, issues, tasks and findings.

**Now: files in the project workspace.**

```text
<SharePoint library>\<0000-000000 - Client - ProjectName>\
  _mei\
    project.json                      identity, phase, disciplines, locations, roles
    records\<TYPE>\<record id>.json   one record per file
    working-copies\<DOC id>.json      one entry per file pulled from the P drive
    index.jsonl                       one line per record; a cache that can be rebuilt from the records
    tasks\<task id>\                  what was asked and what came back
  ...                            working copies of P-drive files, same relative paths
```

- One record per file. Two engineers adding records never write the same file, so OneDrive has nothing to merge.
- Every record type has a JSON Schema in the plugin. Claude reads it before writing a record and validates the record where it can run code.
- Claude reads the index to answer "what is open" and opens only the records the task needs.
- A record that names a file carries that file's SHA-256, as now.
- The session reaches the workspace as a granted folder. From the web or phone it can read it through the Microsoft 365 connector.

**Later: a project-database connector.** The same schemas become the tools of a small MCP server the firm hosts (`record_find`, `record_get`, `record_create`, `record_update`), backed by SharePoint Lists or a SQL database in the firm's Microsoft tenant, with each engineer signing in as themselves. An Owner adds it once for the organization and it works on every surface. Build it when one of these is true: record conflicts appear in practice, questions span several projects, or engineers need to write records from the web or phone.

A shared Claude Project is not the database. It holds the standing instructions and a few basis documents; it is not a place Claude can reliably write structured records to.

## Versions without revision numbers

Nobody types a revision number.

- **A file's version is its SHA-256 hash**, written like `sha256:3fa9c1d07b2e`. Two copies with the same hash are identical. If the hash changed, the file changed.
- **The skills' version is the Git commit.** The plugin manifests carry no version field. A push reaches every member through the organization's plugin sync.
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
5. **Push.** The authorized publisher copies the approved file back to the P drive, after repeating the check and securing the version being replaced. Claude prepares the list and never pushes.

A coauthored Word or Excel file on SharePoint is not pulled and pushed. It stays where it is; a draft is prepared in the workspace and its owner brings the changes in.

Skill: `mei-document-control`, Working copies.

## Tools
| When | Tool | Used for |
|---|---|---|
| Now | File tools on granted folders | Reading sources, writing drafts and records |
| Now | Code sandbox (desktop app) | Hashing, reading Word, Excel and PDF, validating records, rebuilding the index |
| Now | Microsoft 365 connector, read-only | Finding and reading SharePoint and OneDrive documents, mail and Teams threads |
| Later | Microsoft 365 write actions | Only if the firm decides Claude may save to SharePoint without a synced folder |
| Later | Project-database connector | Records, as above |
| Later, optional | A desktop extension for local work | A P-drive index, DWG text extraction, anything that must run on the workstation |

Rules that do not change: Claude never writes to the P drive; a person publishes; an approval names one hash; nothing in a conversation is a record.

## Setup, once

The Owner's, the site owner's and each engineer's steps are in [SharePoint and organization setup](./SHAREPOINT-CONFIG.md). In short: a Team or Enterprise plan with code execution on; the GitHub repository synced under Plugins & skills; the Microsoft 365 connector added read-only; one workspace folder and one shared Claude Project per engineering project; each engineer grants the desktop app the workspace and the project's folder on the mapped P drive.
