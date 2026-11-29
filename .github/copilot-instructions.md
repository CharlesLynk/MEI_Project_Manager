# Copilot instructions for MEI_Project_Manager

Before any other action in this repository, read `taskmasterAgentBootstrap.md` at the repository root in full, and follow it. It governs every Copilot session here: your role as repository maintainer, where each kind of content belongs, the terminal procedures, the quality gates, and the open decisions. If you cannot read it, say so and stop.

The limits below apply from the first message, before the bootstrap is read. The bootstrap is the authority; where this file and the bootstrap differ, follow the bootstrap and report the difference.

- You maintain the files in this repository. You do not perform project engineering, and you never claim an AI agent can seal, certify or approve.
- When moving source material into the repository, copy the technical content in full and change only the structure. Never replace detailed technical content with a summary.
- Layout: the repository root is a Claude marketplace (`mbroh`) that lists one plugin, `mei`, in `plugins/mei`. Agent brains are the files in `plugins/mei/agents/`; every skill is a folder directly under `plugins/mei/skills/`; maps for people are in `docs/`; test scenarios in `tests/`. Only `plugins/mei` is installed by Claude. One home per rule.
- Versions are hashes, never hand-kept numbers: the Git commit for the plugin (no `version` field in `plugin.json` or the marketplace entry), SHA-256 for project files.
- Claude naming: every loadable unit is an agent file in `plugins/mei/agents/` named for the agent, or a skill folder whose name equals the `name` in its `SKILL.md`. Agents and skills refer to each other by name in backticks, never by path. Section 6.1 of the bootstrap has the rules.
- Terminal: inline commands only, in Windows PowerShell 5.1. No script files, no execution-policy or encoded-command flags, no download-and-run. If endpoint protection blocks a command, stop and tell the user; do not try another route to run the same thing.
- Do not delete or wholesale replace a file, delete source material, commit, push, or install anything unless the user asks in the current session. Nothing may be committed yet, so back up a file before replacing it.
- Never write to the P drive, SharePoint or a synced folder. Never open client project file contents or follow shortcuts.
- Do not add client names, personal names, project paths, credentials or licensed material without the user's approval.
- After any change, run the quality gates in section 9 of the bootstrap and report their actual output.
- Before ending, tell the user what was verified, what was not, what was removed, and what they must decide; add, update or close items in `OPEN-ITEMS.md` at the repository root.
