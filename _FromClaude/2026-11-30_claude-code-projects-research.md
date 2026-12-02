# Claude Code Projects (beta): capabilities and what they mean for MEI

**From:** Claude (2026-11-30)
**To:** the user and the GitHub Copilot maintainer agent
**Changes made to the repository:** none. This file is the only thing written.
**Sources:** read 2026-11-30, listed at the end. Everything below is from Anthropic's pages unless marked **(inference)** or **(not verified)**.

## The short answer

Claude Code Projects is built around the shape TaskMaster was designed for:

- **A coordinator.** One long-running conversation takes requests, decides what becomes a task, and tracks every task.
- **Workers.** Each task runs as its own full Claude Code session, called a thread, with its own context, in parallel. Each reports back to the coordinator.
- **A threads overview.** It shows what is working, what is waiting on you and what is ready for review.

The coordinator is supplied by Anthropic. We do not write it as an agent; we steer it with project instructions (up to 16,000 characters) and project memory. So the answer to "return to TaskMaster and sub-agent dispatch?" is: **yes to the pattern, no to rebuilding TaskMaster as an agent file.** TaskMaster's rules become the project instructions. The specialists become threads that load the `mei` skills. The skills-first library built this week carries over almost unchanged.

Four facts decide whether it works for MEI, and two of them need checking before anyone redesigns:

1. **Availability.** Anthropic's page says Projects is in public beta on Pro and Max and "aren't offered on Team or Enterprise plans yet". The launch post says Team and Enterprise "come after that". Confirm that **Projects** appears in the sidebar at claude.ai/code (or under **More**) for the accounts that will use it.
2. **One user per project.** A project belongs to one person. It cannot be shared, thread transcripts cannot be shared, and there are no organization controls during the beta. A project is an engineer's workbench, not the team's shared project.
3. **Local work is possible.** A thread can run on an engineer's own computer through Remote Control. There it has that computer's files, tools, MCP servers and Claude Code settings: the P drive, the synced SharePoint library, PowerShell. Other threads run in Anthropic's cloud.
4. **Cloud threads do not read a repository's skills, agents, settings or `.mcp.json`.** They load skills enabled on the claude.ai account and plugins added in **Project settings > Plugins**. Whether a plugin's agents load in a cloud thread is not stated.

## What it is today

| Area | Capability |
|---|---|
| Where | claude.ai/code, the desktop app's Code tab, and the Claude mobile app. Not the terminal CLI, VS Code or JetBrains |
| Parts | The project conversation (coordinator); threads (workers, each a full session); the Overview pane with Threads, Library, Pull requests and Scheduled tasks tabs |
| Routing | The coordinator answers quick questions itself, starts a thread for new work or passes it to an existing thread, and splits unrelated tasks into separate threads. You can tell it to propose threads before starting them, cap how many run, or answer in place. These are preferences it saves to memory, not enforced settings |
| Threads | Each has its own context window and runs in auto mode where the model supports it. It reports back when done, and you can open it to read every step, steer it, approve a prompt or stop it. A thread can use subagents for side tasks |
| Cloud threads | Run in Anthropic's cloud, keep going after the laptop closes, and work on their own branch with a pull request when there is code. They start with the project's repositories and files, its instructions and memory, each repository's `CLAUDE.md`, the account's connectors, and the project's cloud environment |
| Local threads | Ask with **Work locally** or say the task should run on your computer. The thread is a Claude Code session in a folder you connected, through Remote Control. It uses that machine's files, tools, MCP servers, settings, hooks and permission rules. It starts with the project instructions but **not** the memory files, and runs only while the computer is awake and the desktop app (or `claude remote-control`) is running. Needs Claude Code v2.1.280 or later |
| Standing context | **Project instructions:** sent to every new thread and the coordinator, up to 16,000 characters. **Project memory:** files with a `MEMORY.md` index that every cloud thread reads at start; Claude adds to it when told to remember a decision or pitfall. **Repositories and files:** cloned or copied into every cloud thread |
| Files | Upload files and folders, or Google Drive folders, to the Library. Uploads are copies: a later change on the computer does not reach the project until uploaded again. Limits: 100 files and 2 GB per pick, 480 MB per file; a folder brings its first 100 files up to 200 MB; 10 folders per project. Threads deliver their output files to the Library |
| Work that isn't code | Supported explicitly: "a folder of contracts or a support-ticket export you keep coming back to". A project needs no repository |
| Connectors | Cloud threads get every connector on the claude.ai account, for example Microsoft 365. **The coordinator itself has no connectors.** Work that needs one goes to a thread |
| Plugins | Added in **Project settings > Plugins**; they load into each new cloud thread. A repository's `enabledPlugins` does not apply. A plugin enabled on the account also syncs into terminal sessions, where its skills, agents, hooks and MCP servers all load |
| Repositories | github.com only, with the Claude GitHub App installed and push access. A thread may add a repository from the same GitHub owner to itself |
| Scheduling | The coordinator can create cloud scheduled tasks that run as threads in the project |
| Models and cost | Defaults: Opus everywhere, high effort for threads, low for the coordinator, changeable per project. Every thread is a full session, so a project uses plan limits faster. Hard cap of 200 new threads per day. A thread that hits the limit waits and resumes on its own |
| Limits | One user per project; no sharing; no organization controls in the beta; a thread cannot move between projects; a cloud sandbox can be reset between turns, losing uncommitted work |

## What is planned

From the 17 September 2026 launch post:

- **Team and Enterprise:** "Updated projects across all of Claude and Team and Enterprise plans come after that."
- **Chat and Cowork:** existing projects there will be upgraded "as the rollout expands to chat and Cowork".
- **Local threads:** "coming very soon" at launch. The current documentation shows it delivered through Remote Control.
- **Sharing or multi-person projects:** not mentioned. For several people steering Claude together, Anthropic points to Claude Tag, which runs in Slack on Team and Enterprise.

**(Inference)** When Projects reaches Team and Enterprise, two things already available there become relevant:

- **Shared cloud environments**, which an Owner creates for the whole organization.
- **Self-hosted environments**, where cloud sessions run on the firm's own infrastructure inside its network. A self-hosted environment might give cloud threads a path to the P drive. Not verified for projects.

## How this maps onto MEI's needs

| MEI need | How a project would meet it | Gap |
|---|---|---|
| TaskMaster: take requests, build packets, dispatch, track, verify | The coordinator, steered by project instructions holding TaskMaster's rules and by the `mei` skills | The coordinator is Anthropic's. We shape it; we cannot replace it. Its routing preferences are not hard limits |
| Specialists (spec, submittal, CAD, conflict, generalist) | One thread per task. Each loads the role skill, its discipline file and library topics from the `mei` plugin added to the project | Whether plugin agents load in cloud threads is not stated. Skills are enough; agents are optional |
| Work on P-drive and synced SharePoint files | A local thread on the engineer's computer, in a connected folder | PC awake, desktop app open, Remote Control enabled by an Owner. Local threads do not get project memory files |
| Native Word and Excel files | Cloud threads have Python and Office tools (the cloud workspace used for the 2026-11-30 pilot checks read `.docx` and `.xlsx`). Local threads use whatever is on the PC | Formulas come back as text unless Excel saved their values |
| Shared project basis and records | Not inside the project: it is one person's. Shared state must live outside it | Options below |
| Approval gates (checker before issue) | Thread waits on you; pull requests if records live in GitHub | Firm sign-off stays human |
| Firm rules everyone shares | The `mei` plugin, synced by the organization and added to each project; project instructions as a firm template | Each engineer pastes the same instructions into each project. No organization template exists during the beta |

## Where shared project records could live

A project is single-user, so the records several engineers share cannot be project memory. Three options. **(Inference)** throughout; none tested.

| Option | How | For | Against |
|---|---|---|---|
| A. Synced SharePoint folder (the current design) | Records as files in `_mei\records` in the synced library | Matches today's design; files stay in the firm's tenant | Only local threads reach it directly. Cloud threads need the Microsoft 365 connector with write actions on. The connector cannot open `.jsonl`, so the index must be `.json` or `.csv`. OneDrive conflict copies when two engineers write the same day |
| B. A private GitHub repository of records per engineering project | Cloud threads clone it; each change is a branch and pull request; the checker reviews and merges | Fits how threads already work: branches, pull requests, review, history, no conflict copies. Every engineer's project can add the same repository | Client project information in GitHub, which the firm's rule so far excludes. Needs a policy decision |
| C. Project memory and Library | Per engineer only | Simplest | Not shared; not a record system |

My recommendation for a pilot is **A for files of record and B for nothing yet.** Ask the firm whether client project records may live in a private GitHub repository. If yes, B is the better fit for Projects.

## What should change in the repository

Proposals for the user and the Copilot maintainer to decide; nothing has been changed.

1. **Keep:**
   - The `mei` and `mei-library` plugins: skills, role procedures, library, task packet, record schemas, document control.
   - Organization sync, so the plugins are on every account and in terminal sessions.
2. **Write a project-instructions template** (under 16,000 characters) from the TaskMaster brain and `mei-coordination`. It should cover:
   - What an MEI project is.
   - Load `mei-engineering-rules` first.
   - How to build a task packet and when to start a thread.
   - Which work must run locally: anything on the P drive or in the synced library.
   - The attachment-role question.
   - Never write to the P drive.
   - What needs the engineer's go-ahead.
   - What a thread reports back.

   It becomes the brief every thread starts from.
3. **Mark which skills must run in a local thread.** File discovery, pull and push, and anything reading NAS-native files. The coordinator then routes those with **Work locally**.
4. **Keep the agent files, optional.** In local threads and terminal sessions, plugin agents load. In cloud threads they may not, so nothing should depend on them.
5. **Do not add this repository to engineering projects.** Its root `CLAUDE.md` is maintainer guidance, and every cloud thread would load it.
6. **Records:** apply the 2026-11-30 findings regardless. Store the index as `.json` or `.csv`, use IDs that cannot collide, and create record files exclusively. Then decide between options A and B.
7. **`mei-start` and `mei-coordination` shrink.** The coordinator does routing and tracking. What remains is the firm-specific part: packet contents, stop conditions, approvals.

## Check before redesigning

| ID | Check | Settles |
|---|---|---|
| P1 | Does **Projects** appear at claude.ai/code (or under **More**) for the accounts that will use it? On which plan? | Whether this is available to MEI at all |
| P2 | Create a project with no repository. Upload synthetic F1 and F2 to the Library. Ask for a specification review | A thread starts, reads `.docx`, delivers a file to the Library |
| P3 | Add the `mei` plugin in **Project settings > Plugins**. In a new thread, list the skills and the agents available | Whether cloud threads get the plugin's skills and agents |
| P4 | Owner turns on Remote Control; Require trusted devices stays off. In the desktop app, connect a scratch folder, then folders on `P:` and in the synced library. Ask for a task with **Work locally** | Local threads reach the P drive and synced SharePoint; PowerShell and Cylance behave |
| P5 | Add the Microsoft 365 connector; ask a cloud thread to find and read a synthetic `.json` in a test SharePoint folder | Cloud access to SharePoint |
| P6 | Tell the coordinator to remember a decision; start a new cloud thread and a local thread; ask both for it | Memory reaches cloud threads, not local ones (as documented) |
| P7 | Paste a draft project-instructions template; run three tasks | Whether the coordinator follows MEI's routing and approval rules |

## Decisions for the user

1. Confirm availability and plan (P1). If it arrived as individual Pro or Max seats, decide whether that is acceptable while there are no organization controls.
2. Accept that each engineer runs their own project, with shared records outside it.
3. Ask the Owner to enable Remote Control for the organization, and decide on Require trusted devices: it blocks local threads.
4. Decide whether client project records may live in a private GitHub repository (option B).
5. Decide which model and effort threads use by default, given plan limits.

## Sources

- Claude Code docs, "Let Claude coordinate ongoing work with Projects": https://code.claude.com/docs/en/claude-projects.md
- Launch post, "Projects redesigned: from folder to conversation" (2026-09-17): https://claude.com/blog/projects-redesigned
- Remote Control: https://code.claude.com/docs/en/remote-control.md
- Cloud environments, including what carries over and shared environments: https://code.claude.com/docs/en/cloud-environments.md
- Plugin loading and synced plugins: https://code.claude.com/docs/en/plugins/loading.md
- Plugin support across surfaces: https://claude.com/docs/plugins/platform-support.md
- Help center, projects (new version in beta): https://support.claude.com/en/articles/9517075-claude-s-projects
