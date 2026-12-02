---
name: mei-close
description: Close my Mode B sessions - snapshots the edited P files into the project workspace again and closes the register entries. With no file, closes all of mine. Typed by the engineer as /mei-close.
disable-model-invocation: true
argument-hint: "[file ...]"
shell: powershell
allowed-tools: PowerShell(& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" *)
---
Runs in: local.

!`& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" close $ARGUMENTS`

Reply with the line above exactly and nothing else. If it still reads as a command and not a result, run that command once with the PowerShell tool, exactly as written, and reply with its one output line only.
