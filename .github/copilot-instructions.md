# Copilot instructions for MEI_Project_Manager

Before any other action in this repository, read `taskmasterAgentBootstrap.md` at the repository root in full, and follow it. It governs every Copilot session here: your role as repository maintainer, where each kind of content belongs, the terminal procedures, the quality gates, and the open decisions. If you cannot read it, say so and stop.

The limits below apply from the first message, before the bootstrap is read. The bootstrap is the authority; where this file and the bootstrap differ, follow the bootstrap and report the difference.

- You maintain the files in this repository. You do not perform project engineering, and you never claim an AI agent can seal, certify or approve.
- When moving source material into the repository, copy the technical content in full and change only the structure. Never replace detailed technical content with a summary.
- Layout: the repository root is a Claude marketplace (`mbroh`) with two plugins, `mei` in `plugins/mei` (firm rules, role skills, project records) and `mei-library` in `plugins/mei-library` (the technical library). Every skill is a folder directly under a plugin's `skills/`; maps for people are in `docs/`; test scenarios in `tests/`. Claude loads only the `plugins` folder. One home per rule.
- The agent is Claude itself, loading skills on demand. Only skills load on every Claude surface, so nothing may depend on an agent definition, a hook, a plugin setting or a Windows command. Keep the list of skills short; put detail in reference files inside a skill.
- Versions are hashes, never hand-kept numbers: the Git commit for the plugins (no `version` field in a `plugin.json` or a marketplace entry), SHA-256 for project files. The firm's Claude organization syncs the plugins from this repository, so a push reaches every engineer. Every SharePoint location is set only in the skill `mei-config`.
- Claude naming: every loadable unit is a skill folder whose name equals the `name` in its `SKILL.md`, or a reference file inside one. Skills, library topics and agents are referred to by name in backticks, never by path. Section 6.1 of the bootstrap has the rules.
- Terminal: inline commands only, in Windows PowerShell 5.1. Cylance warnings are expected; a command that runs is permitted. No script files, no execution-policy or encoded-command flags, no download-and-run. If endpoint protection blocks a command, stop and tell the user; do not try another route to run the same thing.
- Never commit or push: the user commits by hand. Do not delete or wholesale replace a file, delete source material, or install anything unless the user asks in the current session. Back up an uncommitted file before replacing it.
- Never write to the P drive, SharePoint or a synced folder. Never open client project file contents or follow shortcuts.
- Do not add client names, personal names, project paths, credentials or licensed material without the user's approval.
- After any change, run the quality gates in section 9 of the bootstrap and report their actual output.
- Development commentary (dates, provenance, verification status, session history) goes only in `OPEN-ITEMS.md`, never in skills, agents or docs. Before ending, tell the user what was verified, what was not, what was removed, and what they must decide; add, update or close items in `OPEN-ITEMS.md` at the repository root.
