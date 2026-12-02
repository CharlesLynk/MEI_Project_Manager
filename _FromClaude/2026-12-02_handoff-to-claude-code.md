# Handoff prompt for Claude Code

Paste the text below as the first message of a Claude Code session started in the repository root.

---

You are taking over as maintainer of this repository from GitHub Copilot until it is nearly complete; then the user will have a Copilot model review the whole architecture. You have my permission to change any file in the repository except those in `_FromGithubCopilot/`, which is read-only history.

**Read first, in this order**
1. `CLAUDE.md` and `taskmasterAgentBootstrap.md` (the maintainer bootstrap; it applies to you, including the gates in section 9).
2. `docs/MULTI-USER-WORKFLOW.md`: the current target design. Where it conflicts with `docs/ARCHITECTURE.md`, `docs/SHAREPOINT-CONFIG.md`, `CLAUDE.md` or any skill, MULTI-USER-WORKFLOW wins; those files are out of date.
3. `templates/PROJECT-INSTRUCTIONS.md` and `managed-settings/README.md`.
4. `OPEN-ITEMS.md`, especially OI-68 to OI-72 and closed items OI-C28 to OI-C32, which record my decisions.
5. `_FromClaude/2026-11-30_multi-user-design.md` (why), `_FromClaude/2026-11-30_claude-code-projects-research.md` (what Claude Code Projects can and can't do, with sources), `_FromClaude/2026-11-30_pilot-results.md` (checks already run).
6. Skim `_FromGithubCopilot/2026-11-30_architecture-pivot.md` for what Copilot built last.

**Known conflicts in `CLAUDE.md`** (fix them as part of OI-70): it says to read ARCHITECTURE.md for the design, that nothing may depend on a hook or a Windows command, and that there are no script files. The new design deliberately uses one PowerShell script (`mei-p.ps1`), managed-settings hooks, and local Claude Code Projects threads. Keep the other limits: inline shell commands only in your own session, the user commits by hand, never write to the P drive or SharePoint, synthetic files only for pilots, no client names, personal names, credentials or licensed material.

**Work, in this order**
1. OI-70: reconcile the repository with MULTI-USER-WORKFLOW. Rewrite ARCHITECTURE.md (or merge it into MULTI-USER-WORKFLOW), SHAREPOINT-CONFIG.md, CLAUDE.md, the bootstrap where it describes the design, and the skills `mei-config`, `mei-document-control`, `mei-start` (preflight), `mei-project-setup` (workspace layout), `mei-coordination` (coordinator and local and cloud threads) and `mei-project-records` (index in .json or .csv, not .jsonl). Add a `Runs in: local, cloud or either` line to each skill.
2. OI-69: write `plugins/mei/.../mei-p.ps1` and the six one-line command skills, plus the mode table and `checkout_expiry_days` in `mei-config`. Every verb prints one line. Test it only against a scratch folder of synthetic files outside the repository that stands in for P and SharePoint.
3. OI-68: release stamping of TEMPLATE_VERSION and TEMPLATE_SHA256 and publishing to `_Claude\release`. Write the procedure; don't publish anything.
4. OI-71: add pilot checks P8 to P15 to `tests/PILOT.md`. Run the ones that need only this PC and a scratch folder (P9, P15, and the script half of P14) and record results.
5. Run the bootstrap gates after each step. Development commentary goes only in OPEN-ITEMS.md under Development notes.

**Rules for the work**
- Copy technical content in full when moving it; never summarize engineering content.
- Keep `templates/PROJECT-INSTRUCTIONS.md` section 2 and `managed-settings/` identical in meaning.
- Saving to P must stay cheap: all logic in the script, the model only relays one line.
- Ask me before deleting a file, changing a decision recorded in OI-C28 to C32, or anything you can't undo.
- At the end of each work session, write a short dated summary in `_FromClaude/` saying what changed, what was checked, and what's next.
