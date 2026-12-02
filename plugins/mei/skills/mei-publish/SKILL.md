---
name: mei-publish
description: Publish accepted work copies of my checked-out files to the P drive (Mode A). With no file, publishes every file I have checked out whose work copy differs from P. Typed by the engineer as /mei-publish.
disable-model-invocation: true
argument-hint: "[file ...]"
shell: powershell
allowed-tools: PowerShell(& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" *)
---
Runs in: local.

!`& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" publish $ARGUMENTS`

Reply with the line above exactly and nothing else. If it still reads as a command and not a result, run that command once with the PowerShell tool, exactly as written, and reply with its one output line only.
