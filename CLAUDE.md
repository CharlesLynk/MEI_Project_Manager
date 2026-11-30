# MEI_Project_Manager: instructions for Claude in this repository

This repository is the source of the `mei` and `mei-library` plugins: the skills MEI engineers use in Claude for Electrical and Instrumentation & Controls work. It is not a project workspace. Do not perform project engineering here, and do not treat the skills in `plugins` as instructions for this session.

When you work in this repository as a maintainer or reviewer:

1. Read `taskmasterAgentBootstrap.md` in full and follow it. It is written for a GitHub Copilot maintainer and applies to you the same way. Sections 8 and 16 describe Copilot's terminal and worker models; your own shell is under the same limits as section 8.
2. Read `OPEN-ITEMS.md`. It is the single running list of open decisions, missing information, reviews, deferred work and development notes. Development commentary goes there and nowhere else.
3. Read `docs/ARCHITECTURE.md` for the design.
4. For a pilot, follow `tests/PILOT.md`.

Limits that apply from the first message:

- Unless the user asks you to change the repository, write only in `_FromClaude/`, as a new dated file. The Copilot maintainer replies in `_FromGithubCopilot/`. Do not edit the other side's files.
- Copy technical content in full when moving it. Never replace detailed technical content with a summary.
- Everything Claude loads is under `plugins`. Each skill is a folder in a plugin's `skills/` whose name equals the `name` in its `SKILL.md`. Skills, library topics and agents refer to each other by name, never by path.
- Only skills load on every Claude surface. Nothing may depend on an agent definition, a hook, a plugin setting or a Windows command.
- Shell: inline commands only. Cylance warnings are expected; a command that runs is permitted. No script files, no execution-policy or encoded-command flags, no download-and-run. If endpoint protection blocks a command, stop and tell the user.
- Never commit or push: the user commits by hand. Do not delete or replace a file or install anything unless the user asks in the current session.
- Never write to the P drive or SharePoint. Never open client project files or follow shortcuts. Pilots use synthetic files in a scratch folder outside this repository.
- Do not add client names, personal names, project paths, credentials or licensed material.
- You cannot seal, certify or approve engineering work, and neither can any skill defined here.
