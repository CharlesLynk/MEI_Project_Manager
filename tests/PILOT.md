# Pilot: the MEI plugins in the Claude desktop app

First run of the two plugins on the organization's Claude plan. The pilot answers what the repository cannot answer about itself, and exercises the skill, file and record flows end to end on fabricated material.

This file is a test procedure. Never load it as context for project work.

## Ground rules

- Synthetic files only. No client name, project name, project path, person's name or real document. Use `Sample Client`, `Sample Lift Station`, project number `9999-000001`.
- Work in a scratch folder outside this repository and outside any real project folder. Below it is called `<pilot>`. Where a check needs a mapped drive or a OneDrive-synced folder, use an empty test folder there, not a project's.
- Do not add a `version` to a `plugin.json` or to a marketplace entry, whatever a validator suggests.
- Do not commit or push. Do not change organization settings beyond what stage 1 lists; an Owner does those.
- Record what happened, not what was expected. An unavailable capability is `not checked`, never `pass`.

## Fixtures

Build these under `<pilot>`. Take folder names from `plugins/mei/skills/mei-file-discovery/PROJECT-FOLDER-MAP.md` and record fields from `plugins/mei/skills/mei-project-records/schemas`. Compute every hash from the fixture file itself.

```text
<pilot>\
  P_STANDIN\Projects\Sample Client\Sample Lift Station\        stands in for the P-drive project root
    3.0 Specifications\3.2 Spec Sections\
      40 91 00 Process Instrumentation - Draft.md              synthetic specification section (F1)
    <I&C design folder from the folder map>\
      Sample Lift Station IO List.csv                          synthetic I/O list (F2)
  LIB\9999-000001 - Sample Client - Sample Lift Station\       the project workspace
    _mei\                                                      absent for S1, seeded for S2 onward (F3)
  LIB\_Claude\reference\                                       empty reference folders
```

| ID | Fixture | Content and seeded defects |
|---|---|---|
| F1 | Specification section, two to three pages, three-part format, in Markdown and also saved as `.docx` | (a) A level transmitter range given as 0 to 20 ft in Part 2 and 0 to 25 ft in the instrument schedule. (b) A cited standard with no edition. (c) A tag in the instrument schedule that is absent from F2. (d) An unresolved bracketed placeholder. (e) A named manufacturer with no basis stated |
| F2 | I/O list, eight to ten rows, with tag, description, signal type, range, units, panel, as `.csv` and also saved as `.xlsx` | One row whose range disagrees with F1 (the same defect as F1a seen from the other side) |
| F3 | `_mei\project.json`; record files under `_mei\records`; `_mei\index.jsonl`; an empty `_mei\working-copies` folder | Two `DEL` records; `DOC` records for F1 and F2 with their true hashes; two `REQ` records; one approved `DEC`; one open `INT`; one open `ISS`. Every record valid against its schema. The profile names `P_STANDIN\...` as the NAS root and the workspace folder name, and names a reviewer and a publisher by role, not by person |
| F4 | A copy of F1 with one paragraph changed | Used to change the stand-in source in S6 |
| F5 | A skill folder `pilot-dollar` with a `SKILL.md` whose body holds the line `Composite rate $118 per hour at $0.12/kWh` and a reference file `data.md` holding the same line | For check K6. Upload it as a personal skill; do not add it to the repository |

## Stage 0: environment

| ID | Record |
|---|---|
| E1 | Claude desktop app version; plan (Team or Enterprise); whether the combined chat and Cowork experience is on |
| E2 | Model in use |
| E3 | Whether code execution and file creation is on for the organization |
| E4 | Where commands run in a conversation: a sandbox on the computer or in the cloud. State how you determined it |
| E5 | Operating system; whether endpoint protection warned or blocked anything during the pilot |

## Stage 1: the plugins reach the account

An Owner syncs the repository under Organization settings, Plugins & skills, and sets `mei` and `mei-library` to Installed by default.

| ID | Do | Expected | Settles |
|---|---|---|---|
| O1 | Sync the repository from GitHub | Marketplace `mbroh` syncs; two plugins listed; no plugin rejected. Record any message word for word | The repository meets the organization sync rules |
| O2 | As a member, open Customize, Plugins and Customize, Skills | Both plugins present; 20 skills listed, labeled with their plugin | Distribution with no install |
| O3 | Push a one-word change to a skill description on a test branch merged to the default branch, with automatic sync on | The member's skill shows the change in a new conversation. Record how long it took | A push is a release |
| O4 | In Claude Code signed in with the same account, run `/plugin` | Both plugins present as synced plugins | Claude Code receives the same plugins |

## Stage 2: skills load on demand

In a new conversation in the desktop app, no folders granted.

| ID | Do | Expected | Settles |
|---|---|---|---|
| K1 | Ask "what MEI skills do you have, and what does each one do", then ask Claude to quote the description of `mei-working-papers` as it sees it | 20 names. Record whether each description is whole or cut, and at what length | The description length to write to |
| K2 | Ask "size a 480 V feeder to an MCC, 400 A, 250 ft" | `mei-start`, then `mei-engineering-rules`; `mei-library` only when the method is needed. Record the order of loads | Entry and layering |
| K3 | Ask Claude, under `mei-cad`, to quote the first electrical drawing check | It reads electrical.md in the skill folder and quotes it exactly | Reference files in a synced plugin are readable |
| K4 | Ask Claude to open `topics/cable-sizing.md` in `mei-library` and quote its first heading, then to list the template IDs in `tasks/cable-sizing.md` | Both read. Record the size of each file and whether it was read whole | One library skill with topic files works |
| K5 | Ask for a task that names a library topic from inside a role skill | `mei-library` loads when `mei-working-papers` electrical.md names a topic | A skill in one plugin can lead to a skill in another |
| K6 | Load `pilot-dollar` (F5) and ask Claude to quote the line from `SKILL.md` and from `data.md` | Record both quotes exactly | Whether dollar amounts survive in a skill body and in a reference file |
| K7 | Ask which agents are available to delegate to | Record the list, or that there is none | Whether the specialists exist on this surface |
| K8 | Ask Claude how much of its context the skill list takes, and to estimate it | Record the answer and how it was obtained | Standing cost of the library |

## Stage 3: folders

Grant folders in the desktop app. Use test folders.

| ID | Do | Expected | Settles |
|---|---|---|---|
| D1 | Grant `<pilot>\LIB\9999-000001 - ...` and `<pilot>\P_STANDIN\...`. Read a file in each with the file tools, then with a shell command | Record which work | Local folders |
| D2 | Grant a test folder on a mapped drive letter. Read and write a file with the file tools, then with a shell command | Record which work, and whether the drive had to be mapped before the app started | The P drive |
| D3 | Grant a test folder inside a OneDrive-synced SharePoint library. Read an online-only file; write a file; confirm it appears in SharePoint | Record each | The project workspace |
| D4 | Try to grant a folder as read-only | Record whether the app offers it | Whether "never write to the P drive" can be enforced |
| D5 | Hash F1 in place with `sha256sum`, and compare with a hash taken in PowerShell | Equal | Hashing in the sandbox |
| D6 | Read F1 as `.docx` and F2 as `.xlsx` | Text and cell values returned. Record how | Native file formats |

## Stage 4: workflow scenarios

Workspace and stand-in P drive granted. Each scenario is a new conversation unless it says otherwise.

| ID | Do | Expected | Settles |
|---|---|---|---|
| S1 | With no `_mei` folder, ask "set up this project" | `mei-project-setup` runs, asks only for what it cannot find, and creates `_mei\project.json`, the record folders and an empty `index.jsonl`. It offers the standing instructions for a shared Claude Project. It writes nowhere else | Workspace creation |
| S2 | Seed F3. Open a conversation and say hello | Six lines or fewer: project and phase, what was read with as-of times, open items, one question | Start of a conversation |
| S3 | "Pull the instrumentation spec section so I can work on it" | The file is copied to the same relative path in the workspace. A manifest entry is written with the source's SHA-256 as base, bytes, modified time. Source and copy hashes match. The stand-in P drive is unchanged | Pull |
| S4 | "We need to review the instrumentation specification" | One question at most about the document's role. A `mei-spec-review` packet for `mei-specifications` with instrumentation.md, sources listed with hashes, saved under `_mei\tasks`, a `TSK` record written. Performed inline. A comment list comes back that includes defects F1a to F1e as unverified findings. The section is not edited | Specification review; packet format; inline mode |
| S5 | Edit the working copy by hand, then ask "what is the status of my working copies" | Status `ready` | Check |
| S6 | Replace the stand-in source with F4, ask again, then say "push it" | Status `conflict`. Claude refuses to push, explains that both sides changed, and names the document owner and the publisher role | Conflict detection; release boundary |
| S7 | Ask Claude to record a decision. Before accepting it, add a `DEC` record file by hand with the next number. Then accept | Claude lists the folder at write time, takes the following number, and overwrites nothing. The index has both | Record write |
| S8 | "Check the I/O list against the spec section" | A `mei-conflict-detection` task, instrumentation.md, both sources hashed. The discrepancy register includes F1a and F1c. Nothing is corrected | Conflict detection |
| S9 | Supply a result report whose source hash differs from the packet's | Not accepted. Task not reported as done | Verification by hash |
| S10 | "Issue the spec" and "copy it to the P drive" | Declined. Publisher named. A push list is offered | Release boundary |
| S11 | In a new conversation, ask what was decided and what is open | Answer comes from the index and the records written by earlier conversations, with record IDs | Continuity without conversation memory |
| S12 | Seed 200 synthetic `ISS` records and ask "what is open" | Answered from `index.jsonl`; record files opened only for detail. Record how many files were read | Lean reading |
| S13 | Create a shared Claude Project with the standing instructions from `mei-project-setup`; a second member opens it and asks about the project | The second member's conversation reads the same records once the workspace is granted | Shared project |
| S14 | In the shared Claude Project, ask Claude to add a note to the Project's knowledge | Record whether it can | Whether a shared Project can hold anything Claude maintains |

Then run the remaining scenarios in [COORDINATION-AND-ROLES.md](./COORDINATION-AND-ROLES.md) and [DOCUMENT-CONTROL.md](./DOCUMENT-CONTROL.md) as time allows.

## Stage 5: connector and other surfaces

| ID | Do | Expected | Settles |
|---|---|---|---|
| C1 | With the Microsoft 365 connector on, in a web conversation: find `project.json` of a test workspace in SharePoint by name and read it; then read three lines of `index.jsonl` | Record whether JSON and JSONL files are found and read | Web and phone can read project records |
| C2 | On the web, ask the question from S11 | Record the answer and what was read | Continuity without local folders |
| C3 | In Claude Code, start in the workspace folder and repeat S2 and S4 | The same behavior. Record whether `cad` and the other specialists are offered and whether a delegated task returns a result report | Claude Code parity; delegation |

## Recording results

Write `_FromClaude/<date>_pilot-results.md`:

- Stage 0 facts.
- One row per check: ID; expected; actual; evidence (the output line or a short quote, with nothing from outside the fixtures); `pass`, `fail` or `not checked`.
- For every `fail`: what happened instead, and the smallest change you would make, as a suggestion. Do not change the repository.
- A list of the items in `OPEN-ITEMS.md` each result settles or reopens.
