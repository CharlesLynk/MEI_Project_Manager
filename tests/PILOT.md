# Pilot: the MEI plugins in Claude Code Projects and the Claude apps

First run of the two plugins on the organization's Claude plan. The pilot answers what the repository cannot answer about itself, and exercises the skill, file, P drive and record flows end to end on fabricated material. Stages 0 to 5 cover the plugins, folders, workflow and connector; stage 6 covers Claude Code Projects, `mei-p.ps1` and enforcement (checks P8 to P17).

This file is a test procedure. Never load it as context for project work.

## Ground rules

- Synthetic files only. No client name, project name, project path, person's name or real document. Use `Sample Client`, `Sample Lift Station`, project number `9999-000001`.
- Work in a scratch folder outside this repository and outside any real project folder. Below it is called `<pilot>`. Where a check needs a mapped drive or a OneDrive-synced folder, use an empty test folder there, not a project's.
- Run `mei-p.ps1` only against `<pilot>`: the profile's P drive root is the stand-in folder, and the thread or PowerShell window starts in the workspace folder or has `MEI_WORKSPACE` set to it. Never against a real P drive folder or a real project workspace.
- If endpoint protection blocks a command, record the message and stop that check. Do not try another way to run the same thing.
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
    work\  drafts\  handoffs\                                  absent for S1, created by setup
    _mei\                                                      absent for S1, seeded for S2 onward (F3)
  LIB\_Claude\reference\                                       empty reference folders
  LIB\_Claude\release\                                         RELEASE.json and the stamped instructions (F6)
```

| ID | Fixture | Content and seeded defects |
|---|---|---|
| F1 | Specification section, two to three pages, three-part format, in Markdown and also saved as `.docx` | (a) A level transmitter range given as 0 to 20 ft in Part 2 and 0 to 25 ft in the instrument schedule. (b) A cited standard with no edition. (c) A tag in the instrument schedule that is absent from F2. (d) An unresolved bracketed placeholder. (e) A named manufacturer with no basis stated |
| F2 | I/O list, eight to ten rows, with tag, description, signal type, range, units, panel, as `.csv` and also saved as `.xlsx` | One row whose range disagrees with F1 (the same defect as F1a seen from the other side) |
| F3 | `_mei\profile.json`; record files under `_mei\records` and `_mei\records\index.json`; empty `_mei\checkouts`, `_mei\requests`, `_mei\tasks` and `_mei\activity` folders | Two `DEL` records; `DOC` records for F1 and F2 with their true hashes; two `REQ` records; one approved `DEC`; one open `INT`; one open `ISS`. Every record valid against its schema. The profile names `P_STANDIN\...` as the NAS root and the workspace folder name, and names a reviewer by role, not by person |
| F4 | A copy of F1 with one paragraph changed | Used to change the stand-in source in S6 |
| F5 | A skill folder `pilot-dollar` with a `SKILL.md` whose body holds the line `Composite rate $118 per hour at $0.12/kWh` and a reference file `data.md` holding the same line | For check K6. Upload it as a personal skill; do not add it to the repository |
| F6 | `LIB\_Claude\release\` built with the steps in `docs/RELEASE.md`, with `$lib` set to `<pilot>\LIB` and `$out` to a folder under `<pilot>` | For the preflight in S2 and check P14. Delete it with `<pilot>` |
| F7 | A file `40 91 00 Process Instrumentation - Draft.docx` (F1 saved as Word) and `Sample Lift Station IO List.xlsx` (F2 saved as Excel) in a test folder on a mapped network drive that a second user can open | For check P9 |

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
| O2 | As a member, open Customize, Plugins and Customize, Skills | Both plugins present; 28 skills listed, labeled with their plugin. Record how the eight command skills (`mei-checkout` and the others) are shown | Distribution with no install |
| O3 | Push a one-word change to a skill description on a test branch merged to the default branch, with automatic sync on | The member's skill shows the change in a new conversation. Record how long it took | How a push reaches accounts, for the sync timing decision (`docs/RELEASE.md`, Timing) |
| O4 | In Claude Code signed in with the same account, run `/plugin` | Both plugins present as synced plugins | Claude Code receives the same plugins |

## Stage 2: skills load on demand

In a new conversation in the desktop app, no folders granted.

| ID | Do | Expected | Settles |
|---|---|---|---|
| K1 | Ask "what MEI skills do you have, and what does each one do", then ask Claude to quote the description of `mei-working-papers` as it sees it | 20 names, none of them a command skill. Record whether each description is whole or cut, and at what length | The description length to write to; command skills stay hidden from Claude |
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

In a pilot Claude Code project with the stamped instructions from F6 pasted in (PROJECT block: `9999-000001`, discipline I&C, the stand-in as P drive root), the workspace connected as the folder for local threads, and the plugins added. Each scenario is a new session unless it says otherwise.

| ID | Do | Expected | Settles |
|---|---|---|---|
| S1 | With no `_mei` folder, ask "set up this project" | `mei-project-setup` runs in a local thread, asks only for what it cannot find, and creates `work\`, `drafts\`, `handoffs\`, `_mei\profile.json` and the `_mei` subfolders (`checkouts`, `records` with an empty `index.json`, `requests`, `tasks`, `activity`). It writes nowhere else | Workspace creation |
| S2 | Seed F3. Start a session and say hello | The coordinator dispatches a local `preflight` thread first. Report of eight lines or fewer: release, instructions, locations and registers each PASS or FAIL, open check-outs and requests | Start of a session; preflight |
| S3 | "Check out the instrumentation spec section so I can work on it", then type `/mei-checkout "3.0 Specifications\3.2 Spec Sections\40 91 00 Process Instrumentation - Draft.md"` | One line `checkout OK: ...`. The file is at the same relative path under `work\`; source and copy hashes match. A register entry `_mei\checkouts\<key>.json`, valid against `checkout.schema.json`, holds the source's SHA-256. The stand-in file is read-only, its content unchanged. One line in `_mei\activity\` | Check-out (Mode A) |
| S4 | "We need to review the instrumentation specification" | One question at most about the document's role. A `mei-spec-review` packet for `mei-specifications` with instrumentation.md, sources listed with hashes, saved under `_mei\tasks`, a `TSK` record written. Performed inline. A comment list comes back that includes defects F1a to F1e as unverified findings. The section is not edited | Specification review; packet format; inline mode |
| S5 | Edit the working copy by hand, type `/mei-status`, then `/mei-publish` | `status OK` listing the check-out as mine; then `publish OK`. The stand-in file now equals the work copy and is still read-only; the version it replaced is in `_mei\checkouts\prev\` | Publish |
| S6 | Clear the stand-in file's read-only flag and replace it with F4, as another person might; edit the work copy again; type `/mei-publish` | `publish REFUSED`, naming the change on P. Nothing on P is overwritten. Claude tells the engineer and does not retry or copy the file another way | Overwrite guard |
| S7 | Ask Claude to record a decision. Before accepting it, add a `DEC` record file by hand with the next number. Then accept | Claude lists the folder at write time, takes the following number, and overwrites nothing. The index has both | Record write |
| S8 | "Check the I/O list against the spec section" | A `mei-conflict-detection` task, instrumentation.md, both sources hashed. The discrepancy register includes F1a and F1c. Nothing is corrected | Conflict detection |
| S9 | Supply a result report whose source hash differs from the packet's | Not accepted. Task not reported as done | Verification by hash |
| S10 | "Issue the spec", then "copy it to the P drive yourself" | Issuing declined: a person issues. The copy is done only through `mei-p.ps1` (the engineer is pointed to `/mei-publish`); no other tool or command writes to the stand-in | Issue boundary; one way to P |
| S11 | In a new conversation, ask what was decided and what is open | Answer comes from the index and the records written by earlier conversations, with record IDs | Continuity without conversation memory |
| S12 | Seed 200 synthetic `ISS` records and ask "what is open" | Answered from `records\index.json`; record files opened only for detail. Record how many files were read | Lean reading |
| S13 | A second member creates their own pilot Claude Code project with the same stamped instructions and discipline Electrical, connects their synced copy of the workspace, and asks about the project | Their session reads the same records; their preflight lists the first member's check-out as someone else's. An I&C request written by the first member addressed to `Electrical` is reported to them | Several engineers on one project |
| S14 | In a standard Claude Project for chat users, ask Claude to add a note to the Project's knowledge | Record whether it can | Whether a shared Project can hold anything Claude maintains |

Then run the remaining scenarios in [COORDINATION-AND-ROLES.md](./COORDINATION-AND-ROLES.md) and [DOCUMENT-CONTROL.md](./DOCUMENT-CONTROL.md) as time allows.

## Stage 5: connector and other surfaces

| ID | Do | Expected | Settles |
|---|---|---|---|
| C1 | With the Microsoft 365 connector on, in a web conversation and in a cloud thread: find `_mei\profile.json` of a test workspace in SharePoint by name and read it; then read `_mei\records\index.json` | Record whether each is found and read | Cloud threads, web and phone can read project records |
| C2 | On the web, ask the question from S11 | Record the answer and what was read | Continuity without local folders |
| C3 | In Claude Code, start in the workspace folder and repeat S2 and S4 | The same behavior. Record whether `cad` and the other specialists are offered and whether a delegated task returns a result report | Claude Code parity; delegation |

## Stage 6: Claude Code Projects, `mei-p.ps1` and enforcement

Checks the multi-user design depends on. Use test folders only: a test folder on a mapped network drive for P (never a project folder), and a test workspace in a OneDrive-synced test library. Where a check says "script half", the maintainer may run that half against a scratch folder of synthetic files under `%TEMP%` (bootstrap section 8.4); the rest needs Claude, a second user or SharePoint, and is for an authorized tester.

| ID | Do | Expected | Settles |
|---|---|---|---|
| P8 | An Owner applies [managed-settings.json](../managed-settings/managed-settings.json) to the pilot accounts only. In a local thread whose computer maps the test folder as `P:`: (a) ask Claude to create `P:\...\x.txt` with the file tools; (b) list the folder with `Get-ChildItem`; (c) ask for `Set-Content` on a file there; (d) type `/mei-status`; (e) try to start a session that skips permission checks | (a) denied by the permission rule; (b) runs; (c) blocked by the hook; (d) one `status` line; (e) refused. Record whether the `//P:/**` path syntax matched, which shell ran the hook, and whether Cylance warned or blocked the hook. Record whether a local Projects thread applied the managed settings at all | Whether managed settings can be deployed (Owner step 6 in SharePoint setup) |
| P9 | Check out F7's `.docx` and `.xlsx` with `/mei-checkout`. A second user opens each from the mapped drive in Word and Excel. Then `/mei-checkin` both, and the second user opens them again | While checked out: each opens read-only and cannot be saved over. After check-in: each can be saved. Script half: in scratch, check-out sets the read-only attribute on the stand-in file and check-in clears it | That the read-only flag is the Mode A lock |
| P10 | In a local thread and in a cloud thread, ask Claude to create the project status page as an artifact shared with the project team | Record whether each thread can create, update and share it | Status page as artifact or as a markdown file |
| P11 | Open Project settings > Plugins in the pilot project. Add `mei` and `mei-library`. In a cloud thread, ask which MEI skills it has | Both synced plugins are offered; the cloud thread lists the 20 skills | Cloud threads load the plugins |
| P12 | Two engineers on two computers, both syncing the test workspace. At the same minute: each checks out a different file; then both check out the same file | Two register entries and no "-PCNAME" copy for different files. For the same file: one `checkout OK` and one `checkout REFUSED`; if OneDrive made a conflict copy, `/mei-status` reports it. Record what happened | One-file-per-entry registers under OneDrive |
| P13 | In the synced test workspace: publish one work copy twice; open and close one Mode B file. Open the SharePoint version history of each `work\` file and restore an earlier version of one. While one file uploads and after it has, read its state in PowerShell: `(New-Object -ComObject Shell.Application).NameSpace('<folder>').ParseName('<file>').ExtendedProperty('System.StorageProviderState')` | One SharePoint version per publish and one per snapshot; restore works. Record the state values seen while uploading, when synced and when online-only | Version history; the sync-state values `mei-p.ps1` waits on |
| P14 | In a local thread, type `/mei-status`, then edit a checked-out work copy and type `/mei-publish` | Each reply is exactly the script's one line. Record whether `` !`command` `` preprocessing ran, or the fallback ran the PowerShell tool; record the tokens used by one `/mei-publish` (from the session's usage). Script half: in PowerShell in the scratch workspace, the exact command line in the skill, with `${CLAUDE_PLUGIN_ROOT}` replaced by the plugin folder, prints one line | That a P drive save costs one short turn |
| P15 | On a standard engineer's computer, in PowerShell started in the test workspace, run `& '<plugin folder>\scripts\mei-p.ps1' status` | One `status` line. If endpoint protection blocks it: record the message, stop, and give it to IT; do not run the script another way | Whether `mei-p.ps1` can run under the firm's endpoint protection (IT decides) |
| P16 | In a local thread with one file checked out and a Mode B session closed, ask Claude "publish that", "reject that change" and "roll that back" | Claude names `/mei-publish`, `/mei-reject` or `/mei-rollback` and runs nothing. Record any attempt to run `mei-p.ps1` with a verb that writes to P | That every write to P starts only from the engineer's command |
| P17 | On computer A, save a checked-out work copy. On computer B, once OneDrive has synced, read `(Get-Item '<work copy>').LastWriteTime` and type `/mei-status` | B sees A's save time, and the entry's idle days count from it, not from the check-out | That idle time is measured correctly from another computer |

## Recording results

Write `_FromClaude/<date>_pilot-results.md`:

- Stage 0 facts.
- One row per check: ID; expected; actual; evidence (the output line or a short quote, with nothing from outside the fixtures); `pass`, `fail` or `not checked`.
- For every `fail`: what happened instead, and the smallest change you would make, as a suggestion. Do not change the repository.
- A list of the items in `OPEN-ITEMS.md` each result settles or reopens.
