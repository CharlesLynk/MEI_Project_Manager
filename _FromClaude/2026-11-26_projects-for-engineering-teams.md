# Using Claude Projects, MCP, and Agent Skills on an Engineering Project

*Based on Anthropic documentation as of November 26, 2026. Items marked **(recommendation)** are suggestions, not statements from the docs. Feature availability varies by plan, so confirm in your admin settings.*

---

## 1. Shared projects for an engineering team

A project is a self-contained workspace with its own chat histories and knowledge base. You can upload documents, text, code, or other files that Claude uses as background for chats within that project, and set custom instructions per project. On paid plans, Claude switches to retrieval (RAG) mode when knowledge nears the context limit, expanding capacity by up to 10x. That helps with large spec and submittal sets.

Sharing is limited to Team and Enterprise plans:

- Share with the whole organization or with specific people (sharing with a group requires Enterprise and is in beta).
- **Can use:** view contents, knowledge, and instructions, and chat in the project, but not edit.
- **Can edit:** modify instructions and knowledge, manage members, and contribute.

Example: discipline leads get edit access; reviewers and field staff get use access.

---

## 2. Are agents created and destroyed, or is chat history shared?

Claude Projects do not have persistent "agents." Each chat is a conversation that starts fresh with the project's knowledge and instructions loaded in. The persistent, shared layer is the project's **knowledge and instructions**, not the chats.

- Chats within a project are **not shared by default**.
- A person can share a chat as a **snapshot** of everything sent so far; later messages stay private.
- Team members each run their own chats against the same shared context.

**Caveat:** Anthropic is rolling out a new version of projects in beta. In it, a project is one conversation, and Claude splits the work into parallel cloud threads that each start with the project's files, repositories, instructions, and memory. It is currently limited to select Pro and Max Claude Code users, with chat, Cowork, Team, and Enterprise to follow. Check what your plan shows, since this may change the persistence model.

---

## 3. Working separately and pushing finalized work to a shared record

Projects alone do not provide a pull-request-style workflow. A project knowledge base has no review gate, versioning, or merge logic.

**(recommendation)** Keep a system of record outside Claude and let Claude read from and write to it:

- Individuals draft in their own chats (spec sections, submittal review comments, schedule updates).
- Finalized output is committed to your repo, SharePoint, or Drive, through a connector or by the user.
- The project knowledge holds only stable reference material: standards, templates, the current spec index.

Your existing GitHub repo with PR review is a good fit for the approved-record role.

---

## 4. What MCPs are and how to use them

The **Model Context Protocol (MCP)** is an open standard for connecting AI assistants to the systems where data lives: content repositories, business tools, and development environments. In Claude's products these appear as **connectors**.

- Anthropic provides prebuilt integrations for Google Drive, Gmail, Google Calendar, GitHub, Slack, and Microsoft 365.
- You can also connect remote MCP servers or build your own.

Connectors let Claude work with live data instead of pasted copies. Tools can read data, create, modify, or delete it, and take actions on your behalf.

**Engineering uses (recommendation):**

- Pull the current spec or drawing index from GitHub, SharePoint, or Drive.
- Write review comments or issues back to the system of record.
- Put a custom MCP server in front of your submittal register, RFI log, or schedule tool so Claude can query status and flag overdue items.

**Setup notes:**

- On Team and Enterprise plans, an Owner adds a custom connector by its remote server URL (Admin settings > Connectors); members then connect with their own accounts.
- Connectors can be enabled or disabled per conversation.
- Monitor write actions, and turn off connectors you are not using, since each one adds tools to the model's context.

---

## 5. Your "brain" markdown library: use Agent Skills

Your library maps almost directly onto **Agent Skills**. A skill is a folder with a `SKILL.md` file containing guidance for the agent. Claude uses skills automatically when they are relevant to the request. That gives you the behavior you want: the user says "we need to review the attached instrumentation specification," and Claude loads the matching skill without the user specifying behavior.

### How loading works

Only relevant skill content occupies the context window. Claude reads `SKILL.md` when the skill is triggered, then reads bundled files as needed. A skill can bundle extra reference files, templates, and scripts.

Every `SKILL.md` needs YAML frontmatter with a `name` and a `description`. **The description is how Claude decides whether to load the skill.** Write it to match how engineers phrase requests, for example:

```markdown
---
name: specification-review-instrumentation
description: Use when reviewing a specification for instrumentation or controls (instrument lists, loop sheets, datasheets, I/O). Applies the firm's review checklist and comment format.
---
```

Keep descriptions distinct across skills so Claude does not pick the wrong one.

### Recommended repo structure

```
skills/
├── specification-review-instrumentation/
│   ├── SKILL.md            # behavior + workflow only
│   ├── checklist.md        # detailed review checklist
│   └── comment-template.md
├── submittal-review-mechanical/
│   └── SKILL.md
└── ...
```

- One folder per task type, lowercase with hyphens (avoid backslash paths).
- Keep `SKILL.md` focused on behavior and workflow; move long checklists, standards excerpts, and templates into bundled files that it references.
- Split any "brain" file that covers several tasks so each skill has one clear trigger.

### Getting skills to your users

Skills follow the open Agent Skills standard, and each surface is managed separately:

| Surface | How skills are deployed |
|---|---|
| **claude.ai** | Upload as zip files in Settings (Pro, Max, Team, Enterprise with code execution enabled). Team/Enterprise Owners can also deploy skills organization-wide. |
| **API** | Upload via the `/v1/skills` endpoints; shared across the workspace. |
| **Claude Code** | Place in `.claude/skills/`. Commit to a repository to share with everyone who works there, or distribute via a plugin or managed settings to a whole team. |

The Claude Code route fits a GitHub-based library best, because the repo stays the source of truth with normal PR review.

**(recommendation)** If your engineers mostly use claude.ai, keep the repo as the source of truth and add a small CI step that packages and uploads the skills, or have an Owner provision them. Confirm the current org-deployment options in your admin settings.

**Security note:** Skills that others share with you are not reviewed by Anthropic, and their instructions and scripts run in your conversations. Read a skill's files before turning it on. Your internal PR review process covers this for your own repo.

---

## Putting it together

| Layer | Role |
|---|---|
| **Skills** | Define how Claude behaves for each task type |
| **Connectors (MCP)** | Give Claude access to live specs, drawings, schedules, and registers |
| **Shared projects** | Hold stable project context and instructions |
| **Your repo / document system** | Remain the approved record |

---

## Sources

- Projects overview: https://support.claude.com/en/articles/9517075-what-are-projects.md
- Project visibility and sharing: https://support.claude.com/en/articles/9519189
- New projects beta: https://support.claude.com/en/articles/9517075-claude-s-projects
- Agent Skills overview: https://platform.claude.com/docs/agents-and-tools/agent-skills
- Skills in claude.ai: https://claude.com/docs/skills
- Skills in Claude Code: https://code.claude.com/docs/en/skills
- Connectors overview: https://claude.com/docs/connectors/overview.md
- Custom remote MCP connectors: https://claude.com/docs/connectors/custom/remote-mcp.md
- Model Context Protocol announcement: https://www.anthropic.com/news/model-context-protocol
