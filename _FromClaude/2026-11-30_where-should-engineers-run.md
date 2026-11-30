# Where should engineers run the general-purpose agent?

Nov 30, 2026 · @Chase

## Which implementation answered

The session that wrote this assessment is closest to a Cowork cloud session, running inside a Project and linked to the desktop app. Its tools are built on the Claude Code harness, but it isn't Claude Code running on the PC. It couldn't see which mode names appear on screen.

| Check | Result |
| --- | --- |
| Where the shell runs | A Linux cloud workspace with Python 3.13 and Node 22. No PowerShell was found. |
| Link to the PC | It responds and reports 64-bit Windows. |
| Files on the PC | No folders were connected. File-transfer tools were available, but no shell on the PC. |
| Project | "Test Project" was accessible and had no docs or files. |
| Plugins | None were listed on the claude.ai account, and there was no sign of "our plugin". This list wouldn't show a plugin installed only in Claude Code on the PC. |

## Is the writer wrong?

Partly. The Claude Code description is broadly right, the Cowork one is incomplete, and the Chat/Projects one is too absolute or outdated. The statement under review:

> Claude Code runs on the Windows host (reaches the P drive and synced SharePoint folder directly, uses PowerShell, loads our plugin and hooks). Cowork runs in a sandbox with Python/Node and reaches only folders you grant it. Chat/Projects has no local file access and takes skills only as uploads.

### 1. Claude Code: mostly right, for local sessions

- It also runs in the cloud, so say "local Claude Code."
- PowerShell isn't necessarily the only shell. Git for Windows is optional and provides the Git Bash that the Bash tool needs. Without it, Claude Code uses PowerShell ([setup docs](https://code.claude.com/docs/en/setup)). Test which shell the hooks use.
- Access to P: and SharePoint should depend on Windows permissions, whether the drive is mapped, and whether files are downloaded. Neither location was tested.

### 2. Cowork: right as far as it goes, but leaves out important points

- On Pro, Max and Ultra, new sessions run in the cloud. Team and Enterprise settings can differ.
- It reaches only connected folders, through the desktop app, while it's open. It fetches copies of the files it needs, which may matter for data rules ([Cowork support article](https://support.claude.com/en/articles/15520349-use-claude-cowork-on-web-desktop-and-mobile)).
- [Plugin skills and hooks load in Cowork](https://claude.com/docs/plugins/platform-support), but that table describes desktop tasks. **Loading doesn't mean Windows hooks will work.** By inference, a hook needing PowerShell, P: or Windows paths could fail in a Linux sandbox. This wasn't tested.
- A plugin with a top-level `bin/` folder [can't be installed in Chat or Cowork](https://claude.com/docs/plugins/platform-support).
- Don't assume P: is unreachable or fully usable. [Documentation for third-party deployments](https://claude.com/docs/third-party/claude-desktop/local-access) says users can attach a mapped drive. A [user bug report](https://github.com/anthropics/claude-code/issues/98459) says that in a cloud session, file tools worked but the shell couldn't access the drive.
- Another [user report](https://github.com/anthropics/claude-code/issues/105954) says business OneDrive and SharePoint folders couldn't be granted remotely and had to be added by hand. Neither bug was checked for a fix.

### 3. Chat/Projects: the biggest problem

- **Skills aren't upload-only.** Organizations can [provision them](https://support.claude.com/en/articles/13119606-provision-and-manage-skills-for-your-organization), and those appear in Chat, Cowork and terminal Claude Code (for users signed in with a Claude account). Team and Enterprise owners can also [sync plugins from a private GitHub or GitLab repository](https://support.claude.com/en/articles/13837433-manage-plugins-for-your-organization).
- **Local access isn't impossible in desktop Chat.** [Desktop extensions](https://support.claude.com/en/articles/11725091-when-to-use-desktop-and-web-connectors) can reach local files. This doesn't extend to web or mobile. Chat also [ignores plugin hooks and local servers bundled in plugins](https://claude.com/docs/plugins/platform-support).
- **Chat and Cowork are merging.** In the new experience, there's no Cowork selector. It's still rolling out to some plans, and Team and Enterprise need it turned on. [Projects work in every conversation](https://support.claude.com/en/articles/16761823-claude-cowork-and-chat-are-one-claude), so a Project alone doesn't show where work runs. The assessing session was in a Project and could request access to local folders.

## Where should engineers run it?

If P: access, native PowerShell and the team's Windows hooks are **requirements**, standardize on **local Claude Code**, including for general-purpose work. Cowork may suit tasks that don't depend on Windows execution.

### Suggested replacement text

> Local Claude Code runs on the Windows host with PowerShell and/or Git Bash. Cowork may run in a cloud sandbox, reaching local files through the open desktop app; it loads plugin skills and hooks, but our Windows-dependent hooks need testing. Chat and Cowork are merging in some accounts, and Projects don't determine where work runs. Skills can be distributed centrally. Local access and plugin support vary by app and setup.

### Tests before deciding

Run these on a typical engineer's PC in both Claude Code and Cowork:

- [ ] Read and write a test file on P:, using both file tools and a script.
- [ ] Do the same in the synced SharePoint folder, including an online-only file.
- [ ] Install the plugin and confirm each hook runs. If a hook is meant to block something, confirm it does, including when the hook itself fails.

### Limits of this assessment

It covers documentation and one session. The team's plan, admin settings and plugin weren't checked.
