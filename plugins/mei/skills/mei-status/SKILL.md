---
name: mei-status
description: Show open check-outs and Mode B sessions for everyone on this project, my expired check-outs and any OneDrive conflict copies in the register. Typed by the engineer as /mei-status.
disable-model-invocation: true
argument-hint: "[start]"
shell: powershell
allowed-tools: PowerShell(& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" *)
---
Runs in: local.

!`& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" status $ARGUMENTS`

Reply with the line above exactly and nothing else. If it still reads as a command and not a result, run that command once with the PowerShell tool, exactly as written, and reply with its one output line only.
