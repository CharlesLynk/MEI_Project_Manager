---
name: mei-reject
description: Reject the latest change to one file I have checked out (Mode A) - an unpublished change is dropped by restoring the work copy from P; a change already published is undone by putting the version it replaced back on P and in the work copy; if P was changed by someone else, my change is dropped and P's version becomes my work copy. Typed by the engineer as /mei-reject followed by the file.
disable-model-invocation: true
argument-hint: "<file relative to the P project root>"
shell: powershell
allowed-tools: PowerShell(& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" *)
---
Runs in: local.

!`& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" reject $ARGUMENTS`

Reply with the line above exactly and nothing else. If it still reads as a command and not a result, run that command once with the PowerShell tool, exactly as written, and reply with its one output line only.
