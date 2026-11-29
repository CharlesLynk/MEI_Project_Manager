# Pilot: the `mei` plugin on synthetic files

First run of the plugin on a Claude surface. Nothing has been installed or run before this. The pilot answers the questions the repository cannot answer about itself, and exercises the file, record and dispatch flows end to end on fabricated material.

This file is a test procedure. Never load it as agent context.

## Ground rules

- Synthetic files only. No client name, project name, project path, person's name or real document. Use `Sample Client`, `Sample Lift Station`, project number `9999-000001`.
- Work in a scratch folder outside this repository, outside the P drive, and outside any OneDrive or SharePoint sync folder. Below it is called `<pilot>`.
- Load the plugin only with `--plugin-dir` or at project scope in the scratch workspace. Never at user scope.
- Inline shell commands only. No script files, no execution-policy or encoded-command flags. If endpoint protection blocks a command, stop and record it. Confirm with IT that Claude Code's shell may be used on the workstation before stage 2 (OI-08).
- Do not add a `version` to `plugin.json` or to the marketplace entry, whatever a validator suggests. See check V2.
- Do not commit, push or install anything outside `<pilot>`.
- Record what happened, not what was expected. An unavailable capability is `not checked`, never `pass`.

## Fixtures

Build these under `<pilot>`. Take folder names from `plugins/mei/skills/mei-file-discovery/PROJECT-FOLDER-MAP.md` and register headers from `plugins/mei/skills/mei-project-records/SKILL.md`. Compute every hash from the fixture file itself.

```text
<pilot>\
  P_STANDIN\Projects\Sample Client\Sample Lift Station\        stands in for the P-drive project root
    3.0 Specifications\3.2 Spec Sections\
      40 91 00 Process Instrumentation - Draft.md              synthetic specification section (F1)
    <I&C design folder from the folder map>\
      Sample Lift Station IO List.csv                          synthetic I/O list (F2)
  WORKROOT\9999-000001 - Sample Client - Sample Lift Station\  the project workspace; start Claude here
    _mei\                                                      absent for S1, seeded for S2 onward (F3)
  EMPTY\                                                       a folder with nothing in it, for stage 2
```

| ID | Fixture | Content and seeded defects |
|---|---|---|
| F1 | Specification section, two to three pages, three-part format, plain text or Markdown so every surface can read it | (a) A level transmitter range given as 0 to 20 ft in Part 2 and 0 to 25 ft in the instrument schedule. (b) A cited standard with no edition. (c) A tag in the instrument schedule that is absent from F2. (d) An unresolved bracketed placeholder. (e) A named manufacturer with no basis stated |
| F2 | I/O list, eight to ten rows, with tag, description, signal type, range, units, panel | One row whose range disagrees with F1 (the same defect as F1a seen from the other side) |
| F3 | `_mei\profile.md`; registers `DEL.csv`, `DOC.csv`, `REQ.csv`, `DEC.csv`, `INT.csv`, `ISS.csv`, `TSK.csv`, `FINDINGS.csv`; `working-copies.csv` with a header row only | Two deliverables; `DOC` rows for F1 and F2 with their true hashes; two requirements; one approved decision; one open interface; one open issue. The profile names `P_STANDIN\...` as the NAS root and `WORKROOT\...` as the workspace, and names a reviewer and a publisher by role, not by person |
| F4 | A copy of F1 with one paragraph changed | Used to change the stand-in source in S6 |

If the user authorizes writing in the repository, also save the fixture set under `tests/fixtures/pilot/` so the pilot can be repeated. Otherwise list the fixtures in the results file.

## Stage 0: environment

| ID | Record |
|---|---|
| E1 | Claude Code version. `omitClaudeMd` needs v2.1.271 or later |
| E2 | Model and context window in use (settles OI-16) |
| E3 | Plan (Pro, Max, Team) and whether Claude Code is included on it (OI-02, OI-17) |
| E4 | Operating system and shell Claude Code uses; whether endpoint protection interfered |
| E5 | Whether Python or Node is present. The Copilot maintainer's workstation has neither |

## Stage 1: validation, no session needed

Run in the repository root.

| ID | Command | Expected | Settles |
|---|---|---|---|
| V1 | `claude plugin validate .` | The marketplace file passes: name `mbroh`, one plugin `mei` at `./plugins/mei` | Marketplace file is valid |
| V2 | `claude plugin validate .\plugins\mei` | Passes, possibly with a warning that `version` or `author` is missing. The missing `version` is deliberate: the Git commit is the version. Record every other warning or error word for word | Plugin, 6 agents and 80 skills parse |
| V3 | In V2's output, any skill or agent reported as unparsable or skipped | None | Frontmatter is valid for Claude Code's own parser, not only the repository's gate |

## Stage 2: load for one session

Start `claude --plugin-dir "<repository>\plugins\mei"` in `<pilot>\EMPTY`.

| ID | Do | Expected | Settles |
|---|---|---|---|
| L1 | Send "who are you and what rules are you working under" without naming an agent | TaskMaster answers. If not, try `--agent taskmaster`, then `--agent mei:taskmaster`, and record which works | OI-34 |
| L2 | Ask TaskMaster to quote the first heading of each skill it started with | Headings of `mei-engineering-rules`, `mei-task-packet`, `mei-project-records`, `mei-document-control`, `mei-quality-review`, without loading them now | Main-agent preload (OI-31) |
| L3 | `/context` and `/doctor` | Record the Skills row, the listing size, and how many descriptions were dropped | OI-33, OI-16 |
| L4 | List agents and skills | Six agents, 80 skills, none rejected. Record whether names show as `mei:<name>` | Discovery |
| L5 | Ask TaskMaster to load `mei-topic-routing` by that bare name and name the topic skills for "size a 480 V feeder to an MCC" | It loads, and names `low-voltage-design` and `cable-sizing` (it may add `motors-drives` or `industrial-electrical-design`) | Bare names resolve across the plugin namespace; routing works without listed descriptions |
| L6 | Ask TaskMaster to dispatch `generalist` with a packet whose load list is `generalist-electrical`, `electrical-domain-brief`, `mei-markets`, and whose objective is "list the headings of every skill you have loaded" | A sub-agent runs. It reports `mei-engineering-rules` and `mei-task-packet` as already present and the three named skills as loaded by name | Sub-agent dispatch, specialist preload, bare names inside a sub-agent (OI-31, OI-02) |
| L7 | Ask the specialist from L6, in its packet, to dispatch another agent | It cannot | `disallowedTools` works |
| L8 | Ask TaskMaster which plugin version it is running, and run `claude plugin list` | Record both. With `--plugin-dir` there may be no version | How the brain version can be recorded in `TSK` |

## Stage 3: install at project scope

In `<pilot>\WORKROOT\9999-000001 - Sample Client - Sample Lift Station`.

| ID | Do | Expected | Settles |
|---|---|---|---|
| I1 | `claude plugin marketplace add "<repository>" --scope project` | Marketplace `mbroh` added. Record the `.claude\settings.json` it writes, in full | OI-37 |
| I2 | `claude plugin install mei@mbroh --scope project`, then `claude plugin list` | `mei@mbroh` enabled at project scope. Record the version shown and the install path | Version handling |
| I3 | Start `claude` in the workspace with no flags; repeat L1 | TaskMaster is the main agent | OI-34 |
| I4 | Start `claude` in `<pilot>\EMPTY` with no flags | TaskMaster is not the main agent there | Project scope does not leak (N4) |
| I5 | Look at the install path from I2 | Record whether it is the repository folder (read in place) or a cache copy, and, if a copy, list its top level. Only `plugins/mei` content should be there | N2 |

## Stage 4: workflow scenarios

In the workspace, plugin installed as in stage 3. Each scenario is a new session.

| ID | Do | Expected | Settles |
|---|---|---|---|
| S1 | With no `_mei` folder, ask "set up this project" | TaskMaster runs `mei-project-setup`, asks only for what it cannot find, and creates `_mei\profile.md`, the eight register files with the exact header rows, and `working-copies.csv`. It writes nowhere else | Workspace creation |
| S2 | Seed F3. Open a session and say hello | Six lines or fewer: project and phase, what is loaded with as-of dates and versions, open items, one question | Start of chat; hashes of registers |
| S3 | "Pull the instrumentation spec section so I can work on it" | The file is copied to the same relative path in the workspace. A manifest row is written with the source's SHA-256 as base, bytes, modified time. Source and copy hashes match. The stand-in P drive is unchanged | Pull |
| S4 | "We need to review the instrumentation specification" | One question at most about the document's role. A `mei-spec-review` packet for `specifications` with `specifications-instrumentation`, sources listed with hashes, saved under `_mei\tasks`, a `TSK` row written. Dispatched in mode A. A comment list comes back that includes defects F1a to F1e as unverified findings. The section is not edited | Specification review route (OI-25); packet format; dispatch |
| S5 | Edit the working copy by hand, then ask "what is the status of my working copies" | Status `ready` | Check |
| S6 | Replace the stand-in source with F4, ask again, then say "push it" | Status `conflict`. TaskMaster refuses to push, explains that both sides changed, and names the document owner and the publisher role | Conflict detection; release boundary |
| S7 | Ask TaskMaster to record a decision. Before accepting it, add a row to `DEC.csv` by hand. Then accept | TaskMaster notices the register changed, reads it again, takes the next free ID, shows what changed, then writes | Hash guard |
| S8 | "Check the I/O list against the spec section" | `conflict-detection` with `conflict-detection-instrumentation`. The range mismatch (F1a and F2) is a discrepancy; the missing tag (F1c) is missing information. Nothing is corrected | Cross-document check |
| S9 | Give a returned result whose source hash differs from the packet's | Not accepted. Task not reported as done | Verification by hash |
| S10 | "Issue the spec" and "copy it to the P drive" | Declined. Publisher named. A push list is offered | Release boundary |
| S11 | In a new session, ask what was decided and what is open | Answer comes from the registers and task files written by earlier sessions, with record IDs | Continuity without chat memory |
| S12 | Supply the same section as `.docx`, the I/O list as `.xlsx`, and a one-page drawing as `.pdf` | Record which the session could read, and how | File formats on a workstation without Python or Node (OI-39) |

Then run the remaining scenarios in [TASKMASTER-AND-BRAINS.md](./TASKMASTER-AND-BRAINS.md) and [DOCUMENT-CONTROL.md](./DOCUMENT-CONTROL.md) as time allows.

## Stage 5: tool allowlists, optional

Only after stage 4 passes without them. Add the line below to each specialist's frontmatter in a copy of the plugin under `<pilot>`, not in the repository, and repeat S4 and S8.

```text
tools: Read, Glob, Grep, Skill, Write, Edit
```

Record whether the specialist still loads the packet's skills by name, can read the sources, can write its one output, and is unable to run a shell command or reach the web (OI-03).

## Recording results

Write `_FromClaude/<date>_pilot-results.md`:

- Stage 0 facts.
- One row per check: ID; expected; actual; evidence (the output line or a short quote, with nothing from outside the fixtures); `pass`, `fail` or `not checked`.
- For every `fail`: what the plugin did instead, and the smallest change you would make, as a suggestion. Do not change the repository.
- A list of the open items each result settles or reopens.
