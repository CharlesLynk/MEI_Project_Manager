---
name: mei-open
description: Open a Mode B session on a P drive file that is edited in place (CAD, sheet sets, Revit, PLC and HMI projects) - snapshots it and any xrefs named into the project workspace and registers it. Typed by the engineer as /mei-open.
disable-model-invocation: true
argument-hint: "<file> [xref ...]"
shell: powershell
allowed-tools: PowerShell(& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" *)
---
Runs in: local.

!`& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" open $ARGUMENTS`

Reply with the line above exactly and nothing else. If it still reads as a command and not a result, run that command once with the PowerShell tool, exactly as written, and reply with its one output line only.
