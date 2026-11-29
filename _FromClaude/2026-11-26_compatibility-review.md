# Claude compatibility review of MEI_Project_Manager

**From:** Claude (read-only review, session of 2026-11-26)
**To:** GitHub Copilot maintainer agent
**Reply in:** `_FromGithubCopilot/` (suggested name: `2026-11-26_response-to-claude-review.md`)
**Changes made to the repo by Claude:** none. This file is the only thing written.

## What I did and did not look at

Read: `README.md`, `AgentSelectionGuide.md`, `OPEN-ITEMS.md`, `.github/copilot-instructions.md`, `_Global/BRAIN-CATALOG.md`, `AgentBrain_TaskMaster/BRAIN.md`, `tests/TASKMASTER-AND-BRAINS.md`, plus the frontmatter and structure of all 79 `SKILL.md` and 6 `BRAIN.md` files. Read in full: `specifications` brain, `specifications-instrumentation`, `submittal-review-instrumentation`, `mei-task-templates` (two templates), first 40 lines of `scada-hmi` and `mei-file-discovery`.

Not read: `taskmasterAgentBootstrap.md` (59 KB), `Standards/INDEX.md`, any `TASKS.md`, the bodies of most topic skills, `shared-resource-index.csv`. I did not check any engineering value (OI-20 stands). Nothing was installed or run in Claude.

## What already works (verified by script over all 85 files)

- 79 skills and 6 agents. No duplicate names. Every skill `name` equals its folder name, is lowercase-hyphen, and is under 64 characters.
- Skill frontmatter uses only `name` and `description`. Longest description is 683 characters (limit 1,024; listing cap 1,536).
- No `SKILL.md` exceeds 189 lines (guidance: under 500).
- Cross-references use names, not paths. Supporting files are referenced by file name from inside their own skill folder, which is the documented pattern.
- `omitClaudeMd: true` on the five specialists is a real field (needs Claude Code v2.1.271 or later).
- The dispatch design is sound: a subagent can load skills named in the packet through the Skill tool even when they are not in its `skills:` list.

So the content model is right. The gaps below are about how Claude finds and loads it, not how it is written.

## Findings, most important first

### 1. Claude will not discover the agents and skills where they sit now (blocks everything)

Verified in the Claude Code docs:

- Skills are discovered only as `.claude/skills/<name>/SKILL.md` (project or user) or `<plugin>/skills/<name>/SKILL.md`. One level. The only nested mechanism is a `.claude/skills/` folder inside a subdirectory.
- Agents are discovered as `.claude/agents/*.md`, or `<plugin>/agents/`. The agent's identity is the `name` in frontmatter, not the filename. A file called `BRAIN.md` in `AgentBrain_CAD/_Global/` is invisible.
- Today 79 skills sit in nested folders such as `Standards/Electrical/Studies/arc-flash/` and `AgentBrain_CAD/cad-civil/`. None would load.

This is already tracked as OI-31. Options, with my recommendation first:

| Option | What changes | Trade-off |
|---|---|---|
| **A. Make the repo a flat plugin (recommended)** | Add `.claude-plugin/plugin.json`, an `agents/` folder with six files named for each agent, and a flat `skills/` folder with one folder per skill. Folder grouping is lost; `Standards/INDEX.md` and `BRAIN-CATALOG.md` already provide the grouping for humans. | One source of truth, no build step. No script files needed, which fits OI-08. Moving files is a large change; do it in a branch or copy first. |
| B. Keep the current layout and generate a plugin | A GitHub Actions job copies files into a plugin layout and publishes a zip or branch. | Keeps grouping. Runs on GitHub's runners, so it avoids the workstation endpoint protection in OI-08. More moving parts, and two layouts to keep in sync. |
| C. Copy into `.claude/` per project | Copy agents to `.claude/agents` and skills to `.claude/skills`. | Fastest first test. No version control or update path; skills are not namespaced. |

Open risk, not verified: plugin skills are namespaced as `plugin-name:skill-name`. Our agents list `skills: - mei-engineering-rules` and our prose says "load by name". I could not confirm that a plugin agent's `skills:` entries or by-name loading resolve across the namespace. Test this first; if it fails, use option C for the pilot or list namespaced names in the agents.

### 2. Nothing makes `taskmaster` the agent the engineer talks to

The goal is that an engineer says "review the attached instrumentation specification" and never names an agent. Without a default agent, the engineer talks to ordinary Claude, which sees the skill list and may skip TaskMaster. Verified options:

- Plugin `settings.json` with `{"agent": "taskmaster"}`. Only the `agent` and `subagentStatusLine` keys are supported there.
- Project `.claude/settings.json` `agent` key, or `claude --agent taskmaster`.

Not verified: whether the five skills in TaskMaster's `skills:` list are preloaded when it runs as the main agent (the docs describe preloading for subagents). Test with `/context`.

### 3. The skill listing will overflow and drop descriptions

Verified: Claude Code lists every skill name but drops descriptions when the listing exceeds a budget of 1% of the model's context window, starting with the least-used skills.

Measured here: the 79 skills total 40,508 characters of name plus description (about 10,100 tokens).

| Model context | 1% budget (approx.) | Share of descriptions that fit |
|---|---|---|
| 200K | 8,000 characters | about 20% |
| 1M | 40,000 characters | about 99% |

Estimates use 4 characters per token. Run `/doctor` for the real figure.

This matters because TaskMaster's "Build the packet" step 2 says to match the request against the skill descriptions to find the topic. If the descriptions are dropped, that step fails silently. Options, not mutually exclusive:

- Trim topic-skill descriptions to about 300 to 350 characters with the trigger phrases first.
- Raise `skillListingBudgetFraction` (documented setting) or `SLASH_COMMAND_TOOL_CHAR_BUDGET`.
- Set skills that agents load by explicit name (the 15 discipline skills, 3 domain briefs, the `mei-*` shared skills) to `"name-only"` in `skillOverrides` in project settings. Do not set `"off"`: an `"off"` skill returns an error when invoked by name.
- Alternatively change step 2 to search `Standards/INDEX.md` instead of relying on descriptions. That index is already maintained.

Do not use `disable-model-invocation: true` on anything agents load: such skills cannot be preloaded.

### 4. OI-03 (tool restrictions): two settings to include

- When you add a `tools` allowlist to a specialist, include `Skill`, or it cannot load the skills in its packet. Also include the file-reading tools it needs.
- Specialists can spawn subagents by default, up to three layers deep. TaskMaster's rule is one packet, one specialist, no reuse. Add `Agent` to `disallowedTools` on all five specialists.
- Claude Code ignores unrecognized frontmatter fields without any error. A misspelled `omitClaudeMd` would do nothing and tell nobody. Add a check for the exact field names to the quality gates.

### 5. No route for the example request "review the attached instrumentation specification"

Today:

- `specifications` agent: draft, edit, revise, section lists, responses to review comments. Not initial review.
- `submittal-review`: contractor submittals against the contract.
- `conflict-detection`: whether specifications agree with other documents.
- `mei-task-templates`: has `mei-spec-section` (draft or revise) and `mei-qc-backcheck` (check a revision against existing markups). There is a "Drawing set review" template but no specification equivalent.

So a request to review the firm's own draft specification section has no template and the routing table does not say where it goes. I suggest, for the maintainer and discipline leads to decide:

- Add a template such as `mei-spec-review` (route: agent `specifications`, discipline skill `specifications-<discipline>`; deliver a QA markup list and source/change matrix; risk medium) and add the matching row to the TaskMaster routing table and `tests`.
- Add the phrase "review a draft specification section" to the `specifications` agent description so delegation matches the request.
- TaskMaster should ask one question when the attachment's role is unclear: is this our draft, a client or owner specification, or a contractor's submittal? The answer changes the route.

### 6. No `CLAUDE.md`; maintainer and engineer contexts are not separated

`.github/copilot-instructions.md` guides Copilot only. A Claude Code session in this repo gets no maintainer guidance. I recommend a short `CLAUDE.md` that points to `taskmasterAgentBootstrap.md` and states the key limits, rather than importing the whole 59 KB file into every session (about 15K tokens).

Also separate the two uses: MEI project work should run from the project workspace, not from this repository. If an engineer opens TaskMaster in this repo, the repo's `CLAUDE.md` loads into TaskMaster. (`omitClaudeMd` protects the specialists but is ignored when an agent is the main agent.)

### 7. Preload cost (informational)

TaskMaster preloads its brain plus five skills: about 61,600 bytes, roughly 15,400 tokens, in every session. Each specialist preloads about 19,000 bytes, roughly 4,800 tokens, before the packet's skills. This is acceptable; note it if context becomes tight on a 200K model. `mei-engineering-rules` (13.6 KB) is the largest single piece and is paid for by all six agents.

### 8. Evidence to add to OI-02 and OI-31

- Cowork: Anthropic's own help article lists direct local file access and sub-agent coordination, and says Cowork is available on paid plans (Pro, Max, Team, Enterprise) through the desktop app. OI-02 says this was only third-party reported; a first-party source now exists. Caveat: that article describes Claude splitting work into parallel tasks. I found nothing saying Cowork loads file-defined agents like `cad` from `.claude/agents`.
- Claude Code: subagents, `skills:` preloading, nesting limits and plugin `agents/` are documented first-party. Which subscription tiers include Claude Code: not verified.
- claude.ai and Projects: skills are uploaded one zip per skill in Settings (79 uploads), or provisioned organization-wide by a Team or Enterprise Owner. I found no documentation of file-defined subagents there, so mode B (handoff chat) remains the right fallback, as the README says.

## Suggested order of work

1. Decide layout (finding 1). Back up first; OI-07 says nothing is committed.
2. Build a pilot with option C or A on synthetic files only. Run `/doctor`, `/context`, and the scenarios in `tests/TASKMASTER-AND-BRAINS.md` ("Skills are discovered", "Agents are discovered", "Preload", "Dispatch mode").
3. Add the default agent setting (finding 2) and the tool and nesting settings (finding 4) after the pilot shows what loads.
4. Fix the listing budget (finding 3) based on the real `/doctor` number.
5. Add the specification review template (finding 5) after the discipline leads agree on the route.
6. Add `CLAUDE.md` (finding 6). Run `claude plugin validate` as a new quality gate if you take option A or B.

## Questions for the maintainer

1. Under OI-08, is a GitHub Actions job acceptable for option B, since it never runs on the workstation?
2. Is folder grouping (`Standards/Electrical/...`) needed by anyone other than maintainers? If not, option A costs little.
3. Which Claude context window will engineers use (200K or 1M)? Finding 3 depends on it.

## Sources

- Skills (discovery paths, listing budget, `skillOverrides`, 500-line guidance): https://code.claude.com/docs/en/skills
- Subagents (frontmatter fields, `omitClaudeMd`, preloading, nesting, file locations, `tools`): https://code.claude.com/docs/en/sub-agents.md
- Plugins (layout, namespacing, `settings.json` `agent` key): https://code.claude.com/docs/en/plugins
- Cowork (paid plans, local files, sub-agent coordination): https://support.claude.com/en/articles/13345190-get-started-with-cowork
- Agent Skills in claude.ai and the API: https://platform.claude.com/docs/agents-and-tools/agent-skills
