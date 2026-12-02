---
name: mei-rollback
description: Roll back my last closed Mode B session on one file - puts the snapshot taken at open back on P, only if P still matches the state at close. Typed by the engineer as /mei-rollback followed by the file.
disable-model-invocation: true
argument-hint: "<file relative to the P project root>"
shell: powershell
allowed-tools: PowerShell(& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" *)
---
Runs in: local.

!`& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" rollback $ARGUMENTS`

Reply with the line above exactly and nothing else. If it still reads as a command and not a result, run that command once with the PowerShell tool, exactly as written, and reply with its one output line only.
