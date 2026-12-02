---
name: mei-checkin
description: Check in my checked-out P drive files when the work is done (Mode A) - publishes any remaining change, clears read-only and closes the register entry. With no file, checks in all of mine. Typed by the engineer as /mei-checkin.
disable-model-invocation: true
argument-hint: "[file ...]"
shell: powershell
allowed-tools: PowerShell(& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" *)
---
Runs in: local.

!`& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" checkin $ARGUMENTS`

Reply with the line above exactly and nothing else. If it still reads as a command and not a result, run that command once with the PowerShell tool, exactly as written, and reply with its one output line only.
