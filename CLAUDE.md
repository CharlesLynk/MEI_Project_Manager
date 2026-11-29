# Claude instructions for MEI_Project_Manager

This repository is the source of the `mei` plugin: the agents and skills MEI engineers load in Claude. It is not a project workspace. Do not perform project engineering here, and do not start a project session from this folder.

When you work in this repository as a maintainer or reviewer:

1. Read `taskmasterAgentBootstrap.md` in full and follow it. It is written for a GitHub Copilot maintainer and applies to you the same way. Sections 8 and 16 describe Copilot's terminal and worker models; your own shell is under the same limits as section 8.
2. Read `OPEN-ITEMS.md`. It is the single running list of open decisions, missing information, reviews and deferred work.
3. For a pilot, follow `tests/PILOT.md`.

Limits that apply from the first message:

- Unless the user asks you to change the repository, write only in `_FromClaude/`, as a new dated file. The Copilot maintainer replies in `_FromGithubCopilot/`. Do not edit the other side's files.
- Copy technical content in full when moving it. Never replace detailed technical content with a summary.
- The plugin is `plugins/mei`. Agents are files in `plugins/mei/agents/`; each skill is a folder in `plugins/mei/skills/` whose name equals the `name` in its `SKILL.md`. Agents and skills refer to each other by name, never by path.
- Shell: inline commands only. No script files, no execution-policy or encoded-command flags, no download-and-run. If endpoint protection blocks a command, stop and tell the user.
- Do not delete or replace a file, commit, push or install anything unless the user asks in the current session.
- Never write to the P drive or SharePoint. Never open client project files or follow shortcuts. Pilots use synthetic files in a scratch folder outside this repository.
- Do not add client names, personal names, project paths, credentials or licensed material.
- You cannot seal, certify or approve engineering work, and neither can any agent defined here.
