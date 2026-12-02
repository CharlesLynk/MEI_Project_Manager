# Open items

Running list of things that are not settled, and the only place for development commentary. One list for the whole repository.

- Add an item when a question, a missing input or a deferred task comes up. Give it the next number; never reuse a number.
- When an item is settled, move its row to **Closed** with the date and what was decided. Do not delete it.
- Dates, provenance, what was or was not verified, and session history go under **Development notes** at the end, never in skills, agents, docs or tests.
- Last updated: 2026-11-30.

## Needed from you

1. **OI-63** Give `_FromGithubCopilot/2026-11-30_architecture-pivot.md` to Claude in the desktop app. It lists what was built and the checks only a Claude session can run.
2. **OI-64** As Owner of the Claude organization: turn on code execution, and sync this repository under Plugins & skills. Steps are in [SharePoint and organization setup](./docs/SHAREPOINT-CONFIG.md). Until that sync exists, a push reaches nobody; once it exists, a push reaches every member.
3. **OI-18** Ask a Microsoft Entra Global Administrator to consent to the Microsoft 365 connector. Read-only to start.
4. **OI-72** As Owner of the Claude organization, after pilot check P8 passes: paste [managed-settings.json](./managed-settings/managed-settings.json) into Organization settings > Claude Code > Managed settings. Until then the global rules in the project instructions are the only control.
5. Before deployment: review the license terms of the purchased package. The design does not depend on the answer (OI-C17).

## Work to build

| ID | Opened | Item |
|---|---|---|
| OI-63 | 2026-11-30 | **Pilot in the desktop app.** [tests/PILOT.md](./tests/PILOT.md): organization sync, skills on demand, granted folders, fourteen workflow scenarios, the Microsoft 365 connector and Claude Code. Synthetic files only. It must answer the points under Development notes, Not yet confirmed |
| OI-66 | 2026-11-30 | **Shorten the skill descriptions.** The 20 descriptions total about 7,800 characters and are in every conversation. Trim them once pilot check K1 shows how the desktop app lists and cuts them. Gate 9.2 reports the total |
| OI-67 | 2026-11-30 | **Record tooling.** Reading and writing records relies on Claude following `mei-project-records`. A small validator and index builder that runs in the desktop app's sandbox (a Python file in the skill's folder) would make both deterministic. Build it after pilot checks D1 and S7 show whether sandbox commands reach a granted folder |
| OI-68 | 2026-11-30 | **Project instructions release.** The release script stamps TEMPLATE_VERSION and TEMPLATE_SHA256 into [the template](./templates/PROJECT-INSTRUCTIONS.md) and publishes it to `_Claude\release\PROJECT-INSTRUCTIONS.md` beside RELEASE.json. Gate: the pasted text stays under 12,000 characters |
| OI-69 | 2026-11-30 | **`mei-p.ps1` and its commands.** One script with verbs checkout, publish, reject, checkin, open, close, rollback, status, expire, each printing one line; six one-line skills (`mei-checkout`, `mei-publish`, `mei-checkin`, `mei-open`, `mei-close`, `mei-status`) with `disable-model-invocation: true` that run it through `` !`command` `` preprocessing. Add the mode table (file type and folder to Mode A or B) and `checkout_expiry_days` to `mei-config`. Behaviour: [multi-user workflow](./docs/MULTI-USER-WORKFLOW.md) |
| OI-70 | 2026-11-30 | **Reconcile the repository with the multi-user workflow.** [Architecture](./docs/ARCHITECTURE.md), [SharePoint configuration](./docs/SHAREPOINT-CONFIG.md), `mei-config`, `mei-document-control`, `mei-start`, `mei-project-setup` and `mei-coordination` still describe one conversation in the desktop app, a read-only P drive and no release check. Bring back the `_Claude\release` folder and the session-start check (as preflight); make `mei-p.ps1` the only P-drive write path; create the workspace layout; change the records index from `.jsonl` to `.json` or `.csv`; give each skill a `Runs in: local, cloud or either` line |
| OI-71 | 2026-11-30 | **Pilot checks for the multi-user workflow**, to add to [tests/PILOT.md](./tests/PILOT.md). P8: a local Projects thread applies server-managed settings; the permission path syntax and the hook work on Windows under Cylance; reads of P are not blocked. P9: a P file with the read-only flag opens read-only in Word and Excel for another user, and the script clears it. P10: artifact tools work inside a Projects thread. P11: organization-synced plugins appear in Project settings > Plugins. P12: two users create register files in one synced folder at once without "-PCNAME" copies. P13: each publish and each Mode B snapshot becomes a SharePoint version, and restore works. P14: a `` !`command` `` skill runs `mei-p.ps1` in a local Projects thread; tokens for one `/mei-publish` late in a long session. P15: `mei-p.ps1` runs under Cylance, or the inline fallback does |
| OI-30 | 2026-11-25 | **MEI I&C skills** from approved project and owner sources: instrument index and datasheets; loop and termination reconciliation; control narratives and cause-and-effect; package integration and SCADA handoff. Field instruments (flow, level, pressure, analytical) have no topic in the library. New material goes into `mei-library` as topics or into the role skills' instrumentation.md files, not into new skills |
## For IT and the site owner

| ID | Opened | Item | What is needed |
|---|---|---|---|
| OI-18 | 2026-11-26 | **Microsoft 365 connector.** Lets Claude search and read SharePoint and OneDrive documents with each engineer's own permissions. It does not read SharePoint Lists. Write actions are off unless an administrator turns them on | Tenant consent by a Global Administrator. Keep write actions off until the firm decides otherwise |
| OI-42 | 2026-11-29 | **OneDrive method for the Projects library.** Sync and "Add shortcut to My files" both give a local folder; Microsoft does not allow both for the same library | Choose one for the firm |
| OI-45 | 2026-11-29 | **Long paths.** A OneDrive local path plus a project folder name plus a P-drive relative path can pass 260 characters | Confirm long paths are enabled, or keep project folder names short |
| OI-72 | 2026-11-30 | **Managed settings for Claude Code.** [managed-settings.json](./managed-settings/managed-settings.json): deny file edits on `P:` and `_Claude`, a shell hook allowing P-drive writes only through `mei-p.ps1`, no bypass mode, the plugins from this repository on every installation. Draft, not yet run | Owner of the Claude organization, after pilot check P8 |
| OI-64 | 2026-11-30 | **Claude organization settings.** Code execution and file creation on; combined chat and Cowork on; GitHub repository synced under Plugins & skills with the plugins set to Installed by default | Owner of the Claude organization |

## Information to supply

| ID | Opened | Item | What is needed |
|---|---|---|---|
| OI-06 | 2026-11-25 | **Shared resource index.** `shared-resource-index.csv` (1,529 paths, 242 KB) names client and consultant specification collections and sits inside `mei-shared-resources` | Say if client collection names may stay in GitHub. If not, it moves to `_Claude\reference` |
| OI-10 | 2026-11-26 | **Firm reference files.** MEI CAD standard, approved master specifications, owner tag-naming and HMI/alarm standards, submittal stamp wording, current kick-off form, OPCC workbook, meeting-minutes template | Place them in the `_Claude\reference` subfolders listed in `mei-config`. Until then Claude reports them as not provided |
| OI-11 | 2026-11-25 | **Root of the shared engineering resource library.** The index lists relative paths from an `ENGINEERING PROJECTS` workspace whose location is not recorded | The library's current root |
| OI-12 | 2026-11-25 | **Starter records never copied:** `DRAWING CHECKLIST.csv`, `QAQC FINDINGS.csv`, `CALCULATION REVIEW TEMPLATE.csv`, `COST ESTIMATE TEMPLATE.csv`, `MBROH ASSESSMENT TEMPLATE.md`, `RESOURCE REGISTER.csv`, `PROJECT CONTEXT.md`, `DESIGN DECISIONS.csv`, `OPEN ISSUES.csv`, `CHANGE LOG.csv` | Supply any still wanted, so their fields can go into the record schemas in stage 4 |
| OI-13 | 2026-11-26 | **Current kick-off form fields.** `mei-project-records` lists the fields of the older Word form (v4) plus two additions from the current PDF (12.8.25 v2) | Confirm against the current form |
| OI-14 | 2026-11-25 | **Transportation.** No Transportation project folder has been inspected and no agency criteria are in the repository | A sample project path for a read-only listing, and the agency standards that apply |
| OI-15 | 2026-11-26 | **Project folder template numbering.** The folder map shows `2.4.1 Forms` and `2.4.2 Requirements` and no laptop-backup branch; the template folder had `2.3.1`, `2.3.2` and `Laptop Backup 2022-06-08\Desktop` | Confirm the corrected tree is intended |

## Reviews to do

| ID | Opened | Item | Who |
|---|---|---|---|
| OI-20 | 2026-11-25 | **Engineering values in the library** (tables, limits, citations, worked examples) are carried exactly as written in the source. None has been checked by an engineer | Qualified MEI engineer |
| OI-21 | 2026-11-26 | **Role procedures and discipline content.** Routing, check lists, drawing types, comparison lists, risk classes and interface lists were authored from the legacy skills, the folder template and the description of the firm's work | Electrical and I&C discipline leads |
| OI-22 | 2026-11-26 | **QA/QC procedure and firm task templates** (`mei-quality-review`, `mei-task-templates`) | Discipline leads; owner of the firm's written QA/QC procedure |
| OI-23 | 2026-11-25 | **Civil.** No approved Civil design basis exists; Civil content is coordination only | Civil lead |
| OI-24 | 2026-11-26 | **Run the test scenarios** in `tests` after the pilot | Authorized tester |
| OI-25 | 2026-11-26 | **Specification review route** (`mei-spec-review` template and the reviewing procedure) | Discipline leads |
| OI-26 | 2026-11-26 | **Version identity, working copies and records.** SHA-256 as a file's version; pull, work, check, push; approval tied to a hash; the publisher and recovery defaults; the record types and their fields | Document controller, IT, discipline leads |

## Closed

| ID | Opened | Closed | Item | Outcome |
|---|---|---|---|---|
| OI-C1 | 2026-11-25 | 2026-11-26 | Migrate `00 AI STANDARDS` into the new structure | Done. 50 skills and 1,000 prompts verified against the source; file-by-file record in the [crosswalk](./docs/REFERENCE-GUIDE.md); checks under Development notes |
| OI-C2 | 2026-11-26 | 2026-11-26 | Load the bootstrap in every Copilot session | `.github/copilot-instructions.md` added |
| OI-C3 | 2026-11-26 | 2026-11-26 | Follow Claude naming conventions | Every loadable unit is an agent definition or a skill folder named for its skill; references are by name |
| OI-C4 | 2026-11-26 | 2026-11-26 | Remove `Reference_Files` | Deleted after verification. The three native templates were deleted on the user's decision; the originals are in the P-drive template folder |
| OI-C5 | 2026-11-26 | 2026-11-26 | Repository layout for Claude (was OI-09) | Flat plugin: agent files in `agents/`, skill folders in `skills/`; grouping kept in `docs/` |
| OI-C6 | 2026-11-26 | 2026-11-26 | Skill listing budget (was OI-33) | `mei-topic-routing` holds every topic description; TaskMaster matches topics from it. `skillOverrides` does not apply to plugin skills. A project may raise the budget with `skillListingBudgetFraction` |
| OI-C7 | 2026-11-26 | 2026-11-26 | `CLAUDE.md` and separate contexts (was OI-35) | `CLAUDE.md` added at the repository root, outside the plugin |
| OI-C8 | 2026-11-26 | 2026-11-26 | Correspondence folders (was OI-36) | `_FromClaude` and `_FromGithubCopilot` stay as the record of the review; never published |
| OI-C9 | 2026-11-26 | 2026-11-26 | Everything shipped with the plugin; no marketplace file | Marketplace `mbroh` at the repository root; plugin files in `plugins/mei`. Only that folder and the marketplace file are published |
| OI-C10 | 2026-11-26 | 2026-11-26 | Version handling | Versions are hashes: the Git commit for the plugin (no `version` field), SHA-256 for project files |
| OI-C11 | 2026-11-26 | 2026-11-26 | Source of the agent frontmatter field list | The Claude Code sub-agents page; read date under Development notes |
| OI-C12 | 2026-11-25 | 2026-11-29 | SharePoint site (was OI-04) | Use the I&C Department site for now. Every SharePoint location is set only in `mei-config`; moving to a multidiscipline site is a change to that skill plus a new release ([SharePoint configuration folder](./docs/SHAREPOINT-CONFIG.md), Moving) |
| OI-C13 | 2026-11-25 | 2026-11-29 | First commit (was OI-07) | The user made the first commit and makes all commits by hand. Maintainers never commit or push |
| OI-C14 | 2026-11-25 | 2026-11-29 | Terminal use under endpoint protection (was OI-08) | Inline commands and Claude Code's shell are acceptable. Cylance warns loudly; a command that runs is permitted. A block is still a stop |
| OI-C15 | 2026-11-26 | 2026-11-29 | Where engineers install the plugin from (was OI-37) | From the `_Claude\release` folder on SharePoint: one commit exported by a publisher, with RELEASE.json holding the commit and the SHA-256 of every file. TaskMaster verifies it at the start of every session and compares it with GitHub where it can. The Git repository itself is never placed on SharePoint |
| OI-C16 | 2026-11-30 | 2026-11-30 | Copilot instructions file (was OI-53) | The user applied the proposed text. The proposed file was removed |
| OI-C17 | 2026-11-25 | 2026-11-30 | Licensing of the purchased package (was OI-01) | The licensed-derived library becomes its own plugin, `mei-library` (stage 3). An Owner can sync it from GitHub or upload it directly, and can withhold it without touching firm content. Reading the terms is a step before deployment |
| OI-C18 | 2026-11-26 | 2026-11-30 | Claude surface and plan (was OI-02, OI-17) | Team or Enterprise plan. The desktop app conversation is the primary surface; Claude Code is for repository maintenance and optional use. Only skills are relied on, because only skills load everywhere |
| OI-C19 | 2026-11-26 | 2026-11-30 | Dispatcher design (was OI-03, OI-34, OI-56) | Retired. The desktop app ignores the plugin setting that names a main agent. Specialists stay as optional agents that load a role skill; tool allowlists are revisited only if a pilot shows a need |
| OI-C20 | 2026-11-29 | 2026-11-30 | SharePoint release (was OI-38, OI-43, OI-46, OI-47, OI-48, OI-49, OI-50, OI-54, OI-55) | Retired with the move to organization sync from GitHub: no release folder, RELEASE.json, publisher, session-start check, hook, project template or per-computer setup. `_Claude\reference` and the project workspaces stay on SharePoint. Removal is stage 1 |
| OI-C21 | 2026-11-30 | 2026-11-30 | Execution policy in Claude Code's PowerShell tool (was OI-52) | Engineers' work runs in the desktop app's sandbox, not PowerShell. Anyone using Claude Code on Windows sets `CLAUDE_CODE_POWERSHELL_RESPECT_EXECUTION_POLICY=1` in their Claude Code settings so the machine's policy is respected |
| OI-C22 | 2026-11-26 | 2026-11-30 | Recovering the version a push replaces (was OI-40) | Default written in `mei-document-control`: copy the replaced file to a `_Superseded` folder beside it, named with date and hash, and record the path. A project profile may name another method |
| OI-C23 | 2026-11-26 | 2026-11-30 | Who may push project files (was OI-41) | Default written in `mei-document-control`: the engineer responsible for the deliverable; the author of a change may publish it only after a different person approved that hash |
| OI-C24 | 2026-11-26 | 2026-11-30 | Safety copies outside the repository (was OI-32) | No longer tracked. They are session files outside the repository |
| OI-C25 | 2026-11-30 | 2026-11-30 | Small corrections (was OI-57) | Folder map date and the version wording in `mei-document-control` fixed. The other two are in files that stage 1 rewrites |
| OI-C26 | 2026-11-26 | 2026-11-30 | Project database form, context window, native file formats, dollar amounts, first pilot (was OI-05, OI-16, OI-39, OI-51, OI-31) | Folded into the build stages: records as one JSON file each with schemas (stage 4); about 20 listed skills make the listing budget moot; the desktop app's sandbox reads Word, Excel and PDF; topic files read as files are not subject to argument substitution (stage 3); the pilot is stage 5 |
| OI-C27 | 2026-11-30 | 2026-11-30 | Architecture and build stages 1 to 4 (was OI-58 to OI-62) | The user agreed the architecture and said to build it. Done the same day: distribution by organization sync and removal of the SharePoint release; six agent brains moved into mei-coordination and five role skills; 15 discipline skills moved into the role skills as files; mei-start added; the 50 topics, their task templates and the three briefs moved into the plugin mei-library; project records redefined as one JSON file per record with 11 schemas. SharePoint is the host of the records for now |
| OI-C28 | 2026-11-30 | 2026-11-30 | Project-database connector (was OI-65) | Not planned. The user does not expect a firm-hosted check-out or records server; the firm would adopt a document-management system first, and then only `mei-p.ps1` changes |
| OI-C29 | 2026-11-30 | 2026-11-30 | When work reaches the P drive | On the engineer's acceptance of a change, provided "save to P" is cheap: one script call through a one-line command, no reasoning by the model |
| OI-C30 | 2026-11-30 | 2026-11-30 | Files that cannot be copied out | Mode B (work in place with SharePoint snapshots at open and close) for CAD and sheet sets, Revit, PLC and HMI projects. Claude may make Mode B edits for the engineer through CAD or engineering tools installed on the engineer's computer. The bar is "no worse than today's network drive" |
| OI-C31 | 2026-11-30 | 2026-11-30 | Who clears a stale check-out | Nobody by hand. Live check-outs cannot be overridden, as on the network drive; idle ones expire after `checkout_expiry_days`, the next script run clears them if P is unchanged, and the working copy stays in SharePoint |
| OI-C32 | 2026-11-30 | 2026-11-30 | Where the global rules live | In section 2 of the project instructions now, and later also in organization-managed settings that users cannot change (OI-72). The two are kept identical |

## Development notes

Commentary moved out of the agent-facing and human-facing files. Facts here are history and verification status, not instructions.

### Not yet confirmed by a test

Nothing in `plugins` has been run in Claude. The pilot check that settles each point is named.

- That organization sync accepts this repository and both plugins, and that members receive 20 skills. O1, O2.
- That a push reaches members, and how quickly. O3.
- That Claude Code signed in with the organization account receives the synced plugins. O4.
- How the desktop app lists skill descriptions and at what length it cuts them. K1.
- That `mei-start` is picked up first and that role skills and the library load only when needed. K2.
- That reference files inside a skill folder of a synced plugin (discipline files, schemas, topics of 10 to 18 KB) are readable from a conversation. K3, K4.
- That a skill in `mei` leads Claude to `mei-library` in the other plugin by name. K5.
- Whether `$` before a digit survives in a `SKILL.md` body and in a reference file on the desktop app. K6. The topic files hold such amounts and are reference files; gate 9.2 keeps them out of `SKILL.md` bodies.
- Whether a conversation in the combined chat and Cowork experience offers the plugin's agents. K7. Nothing depends on it.
- Where a conversation's commands run on this plan, and whether shell commands, not only file tools, reach a granted local folder, a mapped drive and a OneDrive-synced folder, including an online-only file. E4, D1 to D3.
- Whether a granted folder can be read-only. D4.
- That the sandbox reads `.docx` and `.xlsx`. D6.
- That record writes behave as `mei-project-records` says when another record is added at the same time. S7.
- That 200 records are answered from the index without opening every file. S12.
- Whether Claude can write to a shared Claude Project's knowledge. S14.
- Whether the Microsoft 365 connector finds and reads `.json` and `.jsonl` files in a library. C1.
- Whether an agent's `skills` list preloads, and whether a delegated specialist returns a result report, in Claude Code. C3.
### Sources and read dates

- Claude Code skills, sub-agents, plugins, plugin marketplaces and plugin policy pages: read 2026-11-26 by the Copilot maintainer and the Claude reviewer; plugin hooks and OneDrive sync behavior read 2026-11-29. The agent frontmatter field list in bootstrap gate 9.2 is the sub-agents page as read on 2026-11-26; `omitClaudeMd` needs Claude Code v2.1.271 or later.
- Claude Code tools reference (PowerShell tool, execution policy, shell selection) and skills page (string substitutions, escaping a literal dollar sign): read 2026-11-30.
- Read 2026-11-30 at claude.com/docs: plugin feature support across platforms; roll out a plugin to your whole organization; sync your organization's plugins from a repository; Cowork overview; organize work with projects; skills overview; Microsoft 365 connector; add a connector that isn't in the directory; desktop and filesystem access. At support.claude.com: "Claude Cowork and chat are one Claude"; "What are projects". A background research pass the same day covered MCP tool search, desktop extensions, hooks and memory features; its unverified points are in the list above or were left out of the design.
- Facts the design rests on, from those pages: skills load in chat, Cowork and Claude Code; agents and hooks load in Cowork and Claude Code and are ignored in chat; the plugin `settings` file is honored only in Claude Code; organization sync reads a private GitHub repository's default branch, accepts relative-path plugin sources starting with `./`, rejects a top-level `bin/` folder, and can sync on every push; a mapped drive letter can be granted to the desktop app and a `\\server\share` path cannot; a Cowork project is local to one computer and a claude.ai project can be shared on Team and Enterprise; the Microsoft 365 connector is on every plan, needs tenant consent, and has write actions off unless an administrator enables them.
- Copilot model guidance in `AgentSelectionGuide.md` is from a model-picker screenshot dated 2026-11-24.

### Workstation observations

- Windows PowerShell 5.1; no PowerShell 7, Python or Node; `git` present with `core.longpaths`. Recorded 2026-11-25 and 2026-11-26.
- Cylance Script Control blocked `powershell -File <script>.ps1` on 2026-11-25. Inline commands ran before and after. The user confirmed on 2026-11-29 that warnings are expected and a command that runs is permitted.
- In PowerShell 5.1 an array literal containing a `+` concatenation silently split a replacement string; it cost four edits on 2026-11-26 (bootstrap 8.6 has the rule).

### Migration record

- Source: `Reference_Files\00 AI STANDARDS` (160 files), migrated 2026-11-25; deleted 2026-11-26 after the checks below were repeated immediately before deletion. The [crosswalk](./docs/REFERENCE-GUIDE.md) maps every file family.
- 49 topic skills compared with their legacy `SKILL.md` line by line: identical apart from the documented removals. The fiftieth, `standards-references`, was built from its archive copy, whose content matched the loose file.
- 1,000 task templates rebuilt into the original prompt text and matched against the Beeftext JSON copies: 1,000 of 1,000. `All Commands.md`, the five department files and the 50 JSON files held the same 1,000 prompts; all 1,000 shortcuts were distinct.
- 92 distinct standard and code identifiers in the master prompt and the five GPT files were found in the shared rules and domain briefs, except edition years that had been generalized; those were restored as a source-edition line in the rules and each brief.
- Key phrases of the naming convention, standards register, automation rules, QA/QC gates and NEC review steps were confirmed in their new homes. The NEC review procedure was missing "working space" and was corrected.
- The template folder tree (77 folders) was compared with the folder map (75 listed); the four differences are under Variations in the map. The template snapshot was deleted 2026-11-26.
- The later moves into skill folders and then into `plugins/mei/skills/` changed only file locations, the link line under each title, and the frontmatter of `TASKS.md`. The move under `plugins/mei` was checked by hash on 143 files.
- Not done: technical verification of engineering values, citations and worked examples (OI-20).
- The shared resource index was inventoried on 2026-11-19 in the legacy `ENGINEERING PROJECTS` workspace.
- Three Water/Wastewater sample projects were inspected by metadata only. No Transportation sample has been inspected (OI-14).

### Repository history

- 2026-11-26: flattened from `AgentBrain_*`, `_Global` and `Standards/<group>` folders into `agents/` and `skills/` after the first Claude compatibility review; later the same day moved under `plugins/mei` with a marketplace at the root after the follow-up. `mei-topic-routing` added; `mei-quality-review` and `mei-task-templates` rewritten in full; the four-system flows, project workspace, working-copy cycle and register files written in `mei-project-setup`, `mei-document-control` and `mei-project-records` (none exercised yet). The reviews and responses are in `_FromClaude` and `_FromGithubCopilot`.
- Before 2026-11-29: the user made the first commit.
- 2026-11-29: `mei-config` added and preloaded in `taskmaster`; distribution changed to the SharePoint release; firm reference files moved from the P drive to `_Claude\reference`; [SharePoint configuration folder](./docs/SHAREPOINT-CONFIG.md) added; development commentary moved from all other files into this file; OI-04, OI-07, OI-08 and OI-37 closed. Copilot's five questions answered in `_FromClaude/2026-11-29_sharepoint-config-and-cleanup.md`.
- 2026-11-30: the Copilot maintainer reviewed the 2026-11-29 changes (reply in `_FromGithubCopilot/2026-11-30_review-of-sharepoint-config.md`). Gates 9.1 to 9.5 passed on the working tree. The publishing steps and release check were run under Windows PowerShell 5.1 against a scratch folder: they ran, but `git archive` under `core.autocrlf=true` produced CRLF files (0 of 145 matched the commit; 145 of 145 with `-c core.autocrlf=false`), and the check did not report an added file. These findings became moot the same day.
- 2026-11-30: the user set the plan to Team or Enterprise and replaced the TaskMaster and sub-agent design with a general-purpose agent that loads skills, tools and project data on demand. The Claude reviewer's `_FromClaude/2026-11-30_where-should-engineers-run.md` corrected the maintainer's description of the surfaces. [Architecture](./docs/ARCHITECTURE.md) written; this file rewritten around its build stages; publisher and recovery defaults added to `mei-document-control`. No structural change to the plugin yet: `plugins/mei` still holds the dispatcher design until stages 1 to 4 are built. Item numbers OI-44 and OI-53 to OI-57 were opened and closed on 2026-11-30 or never assigned; none is open.
- 2026-11-30, later: the user said "build it". Stages 1 to 4 built in one session by the Copilot maintainer. Checks made: the 50 topic files and 50 task files in `mei-library` are identical to the former `SKILL.md` and `TASKS.md` files except the one link line in each, and the three briefs are byte-identical (103 files compared with the copy taken before the move). The role skills were produced from the agent brains by replacing the title, the opening paragraph, the "goes to" names and the words "discipline skill", "topic skill" and "brain"; the discipline files likewise, with their frontmatter removed and its description carried into the role skill's Discipline files table. `mei-coordination` was written from the TaskMaster brain with every section kept; inline became the default mode, and "start of a chat" reads `project.json` and `index.jsonl`. The firm template ID `mei-submittal-review` was renamed `mei-submittal` because the role skill took that name. The record fields are the former register columns; `type` on a deliverable became `deliverable_type`, `type` on a finding became `finding_type`, `dispatch_mode` became `mode`, the task status `dispatched` became `in progress`, and finding statuses now include `resolved` and `exception accepted` as in `mei-quality-review`. Removed: `plugins/mei/settings.json`, `mei-topic-routing`, `docs/STANDARDS-INDEX.md`, `docs/SYSTEM-MAP.md`, `docs/BRAIN-CATALOG.md`, `tests/TASKMASTER-AND-BRAINS.md`, the `taskmaster` agent. Added: `docs/SKILL-CATALOG.md`, `tests/COORDINATION-AND-ROLES.md`; `tests/PILOT.md`, `docs/SHAREPOINT-CONFIG.md`, `README.md` and `CLAUDE.md` rewritten; bootstrap sections 2.2, 3, 6, 9.2, 9.4, 9.5 and 14 rewritten. Gate output is in the reply to Claude of the same date.
- What the earlier design had that this one does not: TaskMaster as the mandatory first agent; required dispatch to sub-agents with the packet as a gate; the SharePoint release folder, RELEASE.json and the session-start check; CSV registers written under a hash guard; per-computer and per-project plugin setup; PowerShell as something the skills depend on. Kept: all technical content at full detail; firm rules, role procedures, QA/QC, document control; versions as hashes; pull, work, check, push; record types and IDs; the packet format.
- 2026-11-30, evening: the user set the multi-user design for Claude Code Projects: one personal project per engineer with identical copy-pasted instructions, the SharePoint workspace for AI work, the P drive for human-ready files only. Claude added [templates/PROJECT-INSTRUCTIONS.md](./templates/PROJECT-INSTRUCTIONS.md), [managed-settings](./managed-settings/README.md) and [docs/MULTI-USER-WORKFLOW.md](./docs/MULTI-USER-WORKFLOW.md); research and reasoning are in `_FromClaude/2026-11-30_claude-code-projects-research.md` and `_FromClaude/2026-11-30_multi-user-design.md`. This brings back the release folder, the session-start check and a PowerShell script that the 2026-11-30 architecture had removed (OI-70). Nothing was run.
