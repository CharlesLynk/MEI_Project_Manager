---
name: mei-checkout
description: Check out one P drive file for editing (Mode A) - copies it to the project workspace, registers it, and makes the P file read-only to others. Typed by the engineer as /mei-checkout followed by the file.
disable-model-invocation: true
argument-hint: "<file relative to the P project root>"
shell: powershell
allowed-tools: PowerShell(& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" *)
---
Runs in: local.

!`& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" checkout $ARGUMENTS`

Reply with the line above exactly and nothing else. If it still reads as a command and not a result, run that command once with the PowerShell tool, exactly as written, and reply with its one output line only.
