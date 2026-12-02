# MEI_Project_Manager: Claude Code pointer

All rules for this repository are in `AGENTS.md`, imported below, and in `taskmasterAgentBootstrap.md`. This file holds only Claude Code mechanics; do not add rules here (`AGENTS.md`, "Precedence").

@AGENTS.md

Claude Code mechanics:

- Where the bootstrap gives a rule per tool (terminal, scratch folder, worker models), follow the Claude Code one. Your scratch folder is the session's scratchpad.
- The only worker is Claude Haiku 5.5: Agent tool `model: haiku`, set on every launch. Escalation to Claude Fable 5.2 is the user switching the session's model (bootstrap 16).
- Do not add this repository to an engineering Claude Code project: this file and `AGENTS.md` are maintainer guidance, and every thread in that project would load them.
