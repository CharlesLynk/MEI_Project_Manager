---
name: mei-start
description: Entry point for MEI (Mbroh Engineering) work - which MEI skill to load for which kind of request, the order they stack in, the limits that always apply, and the preflight check a local thread runs at the start of every session. Use first, whenever a request concerns an MEI project, deliverable, drawing, specification, calculation, submittal, project record or firm standard, and for preflight.
---
# MEI work: where to start

Runs in: either. Preflight runs in a local thread.

You are working with an MEI engineer on Electrical or Instrumentation and Controls (I&C) work for Transportation and Water/Wastewater projects. Load only what the request needs. Nothing below is in context until you load it.

## What to load

| The request | Load |
|---|---|
| Start of a session in a Claude Code project | Preflight, below, in a local thread named `preflight` |
| Any engineering content: a number, a check, a draft, a review | `mei-engineering-rules`, first and always |
| Will produce, revise or review a deliverable, spans several steps or disciplines, or decides between a local and a cloud thread | `mei-coordination`, then what it names |
| A question about the project's state, or recording a decision, issue, interface or document | `mei-project-records` |
| Finding a file on the P drive | `mei-file-discovery` |
| Working on a P drive file, naming, versioning; which version is current | `mei-document-control`. The engineer's commands are `mei-checkout`, `mei-publish`, `mei-reject`, `mei-checkin`, `mei-open`, `mei-close`, `mei-rollback` and `mei-status` |
| A new project, or no project workspace yet | `mei-project-setup` |
| Where SharePoint locations, firm reference folders and the release are; a file's mode; a setting | `mei-config` |
| Drawings, markups, schedules, drawing QC | `mei-cad` |
| Do two documents or disciplines agree | `mei-conflict-detection` |
| Calculations, assessments, reports, OPCC, lists, narratives, minutes | `mei-working-papers` |
| Specification sections | `mei-specifications` |
| Contractor submittals | `mei-submittal-review` |
| A method, design data, a checklist or a task template for a technical subject | `mei-library` |
| A firm task template for a recurring deliverable | `mei-task-templates` |
| QA, QC backcheck, findings, release | `mei-quality-review` |
| Governing codes and editions | `requirements-basis` |
| Transportation or Water/Wastewater specifics | `mei-markets` |
| A firm template, form or go-by specification | `mei-shared-resources` |
| Writing or reading a task packet or result report | `mei-task-packet` |

A simple question needs `mei-engineering-rules` and nothing else. Do not load a skill to look busy.

## How they stack

1. `mei-engineering-rules` applies to everything and is never relaxed.
2. A role skill (`mei-cad`, `mei-conflict-detection`, `mei-working-papers`, `mei-specifications`, `mei-submittal-review`) says how to do one kind of work and what to return.
3. One discipline file inside the role skill (electrical.md, instrumentation.md or civil.md) adds the discipline's content.
4. The brief and the topics that file names, read from `mei-library`, supply method and data.

Order of authority when they disagree is in `mei-engineering-rules`. The project instructions place the brain above themselves: where they and a skill disagree, stop and report it.

## Always

- The project's state is in the project workspace (records, registers, requests, handoffs), not in this conversation, not in project memory, and not in another thread's conclusions.
- Give a file's version as its SHA-256 (`mei-document-control`). Do not invent revision labels.
- Write to the P drive only through `mei-p.ps1`. Never put drafts, notes, logs, lock files, register files, copies or folders on the P drive. Never write under `_Claude`.
- Work only in the discipline named in the project instructions. Work for another discipline becomes a request file (`mei-coordination`).
- Mark every draft `Draft - Not for Issue`. You never approve, seal, certify, issue or transmit.
- A value or citation you cannot trace to a source is stated as unverified, or left open.

## Preflight

The coordinator of a Claude Code project has no file access, so its first act in every session is a LOCAL thread named `preflight` that loads this skill and runs the four checks below from the project workspace. It changes nothing except what `mei-p.ps1` does in check d.

| Check | How | PASS when |
|---|---|---|
| a. Release | Run the release check in `mei-config` | The line reads `release OK` |
| b. Instructions | Read `_Claude\release\PROJECT-INSTRUCTIONS.md` in the library (`mei-config`). Compare its TEMPLATE_VERSION and TEMPLATE_SHA256 with the two values in the PROJECT block of the project instructions this thread started with | Both values are equal |
| c. Locations | Confirm `_mei\profile.json` exists in the workspace; that `nas_root` in it exists from this computer (`Test-Path`); and that it and the workspace folder name agree with the PROJECT block | All three hold |
| d. Registers | Run `& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" status start`. List the file names in `_mei\requests\` that start with the prefix of the discipline named in the PROJECT block (`Electrical`, `IC` for I&C, `Civil`) and whose status is `open` or `answered` | The script line reads `status OK`. Open items are reported, not failed |

Report to the coordinator in at most eight lines: one line per check with PASS or FAIL and, for a FAIL, the exact reason and how to fix it (for a or b: update the plugins or paste the published instructions); the `status` line as printed; the requests addressed to this discipline, by file name.

What follows a FAIL is set in section 3 of the project instructions. When the user chooses to continue on an old version for one session, record it with `& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" log "continued on <old TEMPLATE_VERSION or release commit> for this session"` and relay the line.
