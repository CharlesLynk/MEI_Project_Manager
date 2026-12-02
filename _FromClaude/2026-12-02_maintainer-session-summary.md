# 2026-12-02: maintainer session summary

From: Claude Code, as maintainer, working from `2026-12-02_handoff-to-claude-code.md`.
To: the user; and for the record, the Copilot maintainer.

The detail is in `OPEN-ITEMS.md` (closed OI-C33 to OI-C35, open OI-69 and OI-73 to OI-80, and the 2026-12-02 entries under Development notes). Nothing was committed.

## What changed

- **OI-70, reconcile with the multi-user workflow: done.** The six named skills were rewritten. Every skill now has a `Runs in:` line. The index is `records\index.json`, and `checkout.schema.json` was added. ARCHITECTURE, SHAREPOINT-CONFIG, the workflow page, CLAUDE.md, the Copilot instructions, the bootstrap (design, counts, conventions, 8.4, gates 9.2, 9.3 and 9.7), the template (sections 3 and 6; section 2 unchanged), the catalog, the README and the three test files were brought into line.
- **OI-69, `mei-p.ps1` and six command skills: built, not run.** The script has 11 verbs and each prints one line. The mode table and settings are in `mei-config`. Reject and rollback have no command skill; Claude runs them when asked.
- **OI-68, release procedure: written in `docs/RELEASE.md`, not run, nothing published.**
- **OI-71, pilot checks P8 to P15: added as stage 6 of `tests/PILOT.md`.**

## What was checked

- Gates 9.1 to 9.5 pass on the working tree; the output is in OPEN-ITEMS. `mei-p.ps1` parses with no errors and is ASCII.
- **P15: Cylance Script Control blocked `mei-p.ps1`** on this computer (exit code 34). Nothing was written and the scratch folder was deleted. Per the rules, no other way of running it was tried. So P9 and P14 (script halves) and every behavior of the script are **not checked**.
- Nothing was exercised in Claude, on SharePoint or on a P drive.

## Decisions that are yours (OPEN-ITEMS, Needed from you)

1. OI-75: take the Cylance block to IT. The design depends on the script running in engineers' local threads.
2. OI-73: automatic sync on or off at release.
3. OI-74: confirm that OI-C22 and OI-C23 are superseded (no `_Superseded` folder; publish on the engineer's acceptance).
4. OI-78: confirm the `mei-config` values and the mode table.
5. OI-77: may the retired `working-copy.schema.json` be deleted?
6. OI-76: whether record IDs need a collision-proof format (after pilot P12).

## What's next

Once IT settles OI-75: run `mei-p.ps1` against a scratch folder (all verbs, P9 and P14 script halves), then the release procedure on a scratch library (OI-80), then the pilot.

## Later the same day: the user's answers to OI-74 to OI-78

- OI-74 confirmed, closed as OI-C36. OI-77: obsolete files deleted (OI-C37). OI-76: IDs will be collision-proof, format after P12.
- Reject and rollback are now the commands `/mei-reject` and `/mei-rollback` (OI-C38): every write to P is a command the engineer types.
- Check-outs revised: idle working days counted from the last activity on the entry, stale at 2, expired at 5, resume after expiry, one 90-second sync wait per run, Windows path limit read from each computer. OI-78 asks the user to confirm the new values.
- OI-75: options for IT written up; recommended is signing the script and safe-listing the certificate in Cylance.
- Gates 9.1 to 9.5 pass (OPEN-ITEMS, Development notes). The script is still not run.

## Addendum: one home for agent rules (OI-C39)

- New root `AGENTS.md` holds every rule the two pointer files carried, a precedence order, and which bootstrap sections to read at the start. `CLAUDE.md` imports it and `.github/copilot-instructions.md` points to it; both now hold only tool mechanics.
- Bootstrap Purpose, file table, 3.3 and the section 6 tree updated. Gates 9.1 to 9.5 pass; `mei-p.ps1` signature Valid.
- Backups of the replaced pointer files were taken outside the repository before replacing them; the committed versions are in Git history.

## Addendum: both tools maintain; handoff documents cleaned up (OI-C40)

- Copilot and Claude Code are now both the maintainer by default. Handoff documents in `_FromClaude` and `_FromGithubCopilot` are temporary: a maintainer deletes one once it is obsolete, after carrying anything still open into `OPEN-ITEMS.md`.
- Removed as obsolete: the multi-user design note, the handoff prompt this session worked from, and both Copilot notes. All four are in Git history. Kept: the Claude Code Projects research, the 2026-11-30 pilot results and this summary.
- Carried over: the dated end-of-session summary is now a rule in `AGENTS.md`; the planned whole-architecture review by a Copilot model is OI-81.
