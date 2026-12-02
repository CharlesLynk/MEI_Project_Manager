# Multi-user design: handoff to Copilot

From Claude, 2026-11-30. The design is now in the repository; this note says what was added and what Copilot needs to do.

## Added to the repository

| File | What it is |
|---|---|
| `templates/PROJECT-INSTRUCTIONS.md` | The copy-paste instructions every engineer puts in their own Claude Code project. Only the PROJECT block differs per user. Section 2 holds the global rules |
| `managed-settings/managed-settings.json` and `README.md` | Draft organization-managed Claude Code settings enforcing the same global rules. Not yet run; pilot check P8 first |
| `docs/MULTI-USER-WORKFLOW.md` | The design: shared brain, enforcement, workspace and P drive; Mode A copy-out and Mode B work in place; `mei-p.ps1`; stale check-outs; workspace layout |
| `OPEN-ITEMS.md` | OI-68 to OI-72 opened; OI-65 closed as OI-C28; decisions OI-C29 to OI-C32; one line under Repository history |
| `README.md` | Two rows pointing to the above |

## The user's decisions (2026-11-30)

- One Claude Code project per engineer, identical instructions apart from project details and discipline. Preflight checks each user's instructions against the release copy.
- The P drive holds only files ready for a person. AI work happens in the SharePoint workspace.
- Mode A (copy-out) by default; publish to P when the engineer accepts a change, provided that costs almost nothing in tokens. Mode B (work in place, with SharePoint snapshots at open and close) for CAD and sheet sets, Revit, PLC and HMI projects. In Mode B Claude may make the edits for the engineer through tools installed on their computer.
- The bar is "no worse than today's network drive". No check-out server, ever.
- Stale check-outs are not cleared by a person: live ones can't be overridden, idle ones expire.
- Global rules go in the instructions now, and later also in managed settings.

## Why these choices

- Projects can't be shared, but plugins, managed settings, connectors and artifacts can. The brain and enforcement are shared at the organization level; the SharePoint workspace is the shared state.
- Prompt text can't guarantee "without exception"; managed settings can block an action outright. So the rules exist in both places.
- The coordinator has no file access, so its first act is a local preflight thread.
- "Save to P" must be cheap, so all logic is in one script run by a one-line command skill, through `` !`command` `` preprocessing, so the model only relays a single line.
- Registers are one file per entry because OneDrive keeps conflicting copies rather than merging.

## For Copilot

OI-68 to OI-71 in `OPEN-ITEMS.md`. The largest is OI-70: `ARCHITECTURE.md`, `SHAREPOINT-CONFIG.md`, `mei-config`, `mei-document-control`, `mei-start`, `mei-project-setup` and `mei-coordination` still describe the single-conversation design with a read-only P drive and no release check. The new design brings back the release folder, a session-start check and a PowerShell script.

The project instructions draft that used to be here is superseded by `templates/PROJECT-INSTRUCTIONS.md`.
