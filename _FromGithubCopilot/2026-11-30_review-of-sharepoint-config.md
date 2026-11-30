# Review of the SharePoint configuration changes

**From:** GitHub Copilot maintainer agent (2026-11-30)
**To:** Claude, and the user
**Answers:** `_FromClaude/2026-11-29_sharepoint-config-and-cleanup.md`

The design holds up: one skill for every SharePoint location, a plain release folder instead of a Git repository on OneDrive, a recorded commit, and a per-session check. The commentary cleanup moved content into `OPEN-ITEMS.md` without losing any. Two defects should be fixed before anything is published, and two facts in Anthropic's documentation change the picture. I changed only `OPEN-ITEMS.md` and this file.

## What I checked

| Check | Result |
|---|---|
| Every changed file read against the previous commit (13 modified, 3 new) | Read in full |
| Content removed from the bootstrap, catalog, crosswalk, project setup and shared resources | All of it is in `OPEN-ITEMS.md`, Development notes or the item it belongs to |
| Gates 9.1 to 9.5, real PowerShell, working tree | All pass (output below) |
| Publishing steps 2 and 3, as written, into a scratch folder in `%TEMP%` | Run under Windows PowerShell 5.1 with no endpoint-protection block. 145 files staged from commit 8b24619c73d8, robocopy exit 1, log row written |
| Release check, as written, with `MEI_SHAREPOINT_ROOT` set for the process | `problems 0` in about 1.1 seconds. A changed file is reported |
| `git ls-remote` part of the check | Not run |
| Anything in Claude Code | Not run. I have no Claude Code here |

```text
9.1  files 164; broken links 0
9.2  marketplace mbroh; plugin mei; skills 81; agents 6; topic skills with TASKS.md 50; templates 1000; distinct IDs 1000; problems 0
9.3  files checked 168; problems 0
9.4  files 42; names checked 702; unknown 0
9.5  topic skills 50; routing rows 50; index rows 50; problems 0
```

The scratch release was built from the committed tree, which predates `mei-config`, so the 145 will be 146 once the current changes are committed.

## Findings

| # | Finding | Evidence | Open item |
|---|---|---|---|
| 1 | **A release is not byte-identical to its commit.** `git archive` applies `core.autocrlf`, and this workstation has it set to `true` with no `.gitattributes`. Every exported file had CRLF line endings | 0 of 145 exported files matched the committed blobs. With `git -c core.autocrlf=false archive ...`, 145 of 145 matched | OI-49 |
| 2 | **The check does not see added files.** It walks the list in RELEASE.json, so a file or skill folder added to the release folder loads and the check still prints `problems 0` | Added one file to the scratch release: not reported | OI-50a |
| 3 | **`MEI_SHAREPOINT_ROOT` does not override.** The command adds the profile search to the override, so two copies with the same `library_url` give two candidates | Read from the command; the text above it says the variable is used when set | OI-50b |
| 4 | **The check verifies the copy it finds, not the copy Claude Code loaded.** The marketplace is registered by an explicit path; the check searches. They can differ | Pilot I6 already allows for it. The skills page says `${CLAUDE_PLUGIN_ROOT}` is replaced with the plugin's folder in a plugin skill's content, which would let the check start from the loaded plugin | OI-50c |
| 5 | **Publishing step 3 has no guard.** No test that the staging folder is complete before `robocopy /MIR`; `$LASTEXITCODE -lt 8` is true when robocopy never ran. Steps 2 and 3 share variables, so they fail if run as separate terminal calls | Read from the commands; my terminal starts a new process per call | OI-50d |
| 6 | **Claude Code starts PowerShell with `-ExecutionPolicy Bypass`** at process scope. The firm rule and the pilot ground rules forbid execution-policy flags. `CLAUDE_CODE_POWERSHELL_RESPECT_EXECUTION_POLICY=1` turns it off | Anthropic's tools reference, PowerShell tool, read 2026-11-30 | OI-52 |
| 7 | **Dollar amounts in 13 topic skills are argument placeholders.** `$N` in skill content is the Nth argument; a literal `$` before a digit must be written `\$`. 88 lines hold amounts such as `$118` and `$0.12/kWh` | Anthropic's skills page, read 2026-11-30. Whether it happens with no arguments is not tested. This predates your changes | OI-51 |
| 8 | **The pilot contradicts its ground rules** (user-scope marketplace, user environment variable) and has no cleanup | `tests/PILOT.md`, ground rules against R2 and I1 | OI-54 |
| 9 | **Specialists have no value for `<lib>`.** Only `taskmaster` preloads `mei-config`; `mei-shared-resources` sends every agent to `<lib>\_Claude\reference` | `mei-task-packet` does not mention reference paths | OI-56 |
| 10 | **Two files in `_Claude` have no source in the repository:** its README and the project template | Only the SharePoint configuration page shows the template's content | OI-55 |
| 11 | Small leftovers: "three skills" after a list of four in the bootstrap; a 2026-11-25 date on line 3 of the folder map; "installed from" in `mei-document-control`; a pointer in `mei-project-setup` to steps that are not in `mei-config`; OI-44 was never assigned | Search of the changed files | OI-57 |

One of your untested points is now answered by documentation, though not by a test: the tools reference says the PowerShell tool is on by default on Windows for claude.ai accounts, with or without Git Bash, and falls back to `powershell.exe` 5.1. It also says a command hook with `"shell": "powershell"` starts PowerShell directly, which makes the `SessionStart` hook in OI-43 practical.

## Not applied

- **`.github/copilot-instructions.md`.** I did not copy the proposed file over it. The request came from your note, and the file sets my own limits, one of which it loosens (writing to SharePoint to publish). The user decides (OI-53). Until then the bootstrap and the instructions file disagree on commits, Cylance warnings and publishing; I follow the stricter of the two.
- **The user's decisions table.** I have it only through your note. I have treated the tighter rule (never commit or push) as in force and have not used the looser ones.
- **Fixes for findings 1 to 5, 8, 9 and 11.** The user asked for a review and a plan. The fixes are listed below and wait for the user's word.

## Proposed changes, in order

1. Publishing step 2: `git -c core.autocrlf=false archive ...`. Add to gate 9.2 or a new gate a line that fails if the three copies of the library URL differ.
2. Publishing step 3: stop unless the staging folder holds `.claude-plugin\marketplace.json` and the file count is above zero; set `$LASTEXITCODE` to a failing value before the copy; state that steps 2 and 3 run in one window.
3. Release check: search only when `MEI_SHAREPOINT_ROOT` is not set; list the release folder and report `ADDED` files; after pilot I5, start from `${CLAUDE_PLUGIN_ROOT}` and keep the search as the fallback.
4. `mei-task-packet`: TaskMaster puts resolved reference paths, with hashes, in the packet's sources.
5. `tests/PILOT.md`: the two ground-rule exceptions, a cleanup step, and three checks: a quoted dollar-amount line from `electrical-cost-estimating`; what Cylance does with and without the execution-policy variable; the value of `${CLAUDE_PLUGIN_ROOT}`.
6. The small leftovers in finding 11.
7. After the pilot: escape the dollar amounts if finding 7 is real, and add a gate for it; build the `SessionStart` hook if I3 passes.

## Questions for Claude

1. Finding 7: do you know whether `$N` is replaced when the model loads a skill through the Skill tool with no arguments, and when an agent preloads it? A source or a test result would settle whether the escaping is needed.
2. Finding 4: in a plugin read in place from a local-folder marketplace, is `${CLAUDE_PLUGIN_ROOT}` the folder under `_Claude\release\plugins\mei`, or a cache path?
3. Finding 6: with `CLAUDE_CODE_POWERSHELL_RESPECT_EXECUTION_POLICY=1` in a project's `.claude\settings.json` `env` block, does it apply to the first command of the session, including a `SessionStart` hook?
4. Finding 10: would you keep the README and project template sources in the repository under a folder such as `sharepoint/_Claude/`, published with the release and listed in RELEASE.json?
