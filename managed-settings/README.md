# Organization-managed settings for Claude Code

`managed-settings.json` is the configuration an Owner of the Claude organization pastes into **Organization settings > Claude Code > Managed settings** (claude.ai admin console). Managed settings sit at the top of Claude Code's settings hierarchy: users and projects cannot override them, and Claude Code fetches them at sign-in and about once an hour.

They enforce the global rules that every MEI project's instructions also state in words (section 2 of [the project instructions template](../templates/PROJECT-INSTRUCTIONS.md)). The instructions tell Claude what to do; these settings stop it doing otherwise. Change the two together.

## What the file does

| Setting | Effect | Global rule |
|---|---|---|
| `permissions.deny` on `Edit` and `Write` for `P:` and `_Claude` | Claude's file-editing tools cannot write there | 1, 2 |
| `PreToolUse` hook on shell commands | Blocks a shell command that names `P:\` or `_Claude\` unless it runs `mei-p.ps1` or starts with a read-only command | 1, 2, 3 |
| `disableBypassPermissionsMode` | Users cannot start a session that skips permission checks | 7 |
| `extraKnownMarketplaces`, `enabledPlugins` | Every Claude Code installation gets the `mei` and `mei-library` plugins from this repository | — |

## Limits

- The hook is a backstop, not a sandbox. It matches text in the command, so a command that starts with a read and pipes into a write can pass it. Section 2 of the instructions still governs.
- Mode B edits made through an MCP tool (for example a CAD tool) are not shell commands or file edits, so neither rule sees them. The instructions require an open Mode B session (`/mei-open`) first. A later hook on those tools could check for an open register entry.
- Server-managed settings apply to Claude Code. Anthropic's documentation says Cowork sessions do not fetch them.

## Before deploying

The file is a draft. It has not been run. Pilot check P8 must confirm each point below on one workstation before an Owner deploys it:
- Windows path syntax in the permission rules (`//P:/**`) matches files on the mapped P drive.
- The hook command runs from the shell Claude Code uses for hooks on Windows, and Cylance allows it.
- A local Claude Code Projects thread applies server-managed settings.
- `mei-p.ps1` still runs, and reads of the P drive are not blocked.
