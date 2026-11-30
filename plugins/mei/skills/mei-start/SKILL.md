---
name: mei-start
description: Entry point for MEI (Mbroh Engineering) work - which MEI skill to load for which kind of request, the order they stack in, and the limits that always apply. Use first, whenever a request concerns an MEI project, deliverable, drawing, specification, calculation, submittal, project record or firm standard.
---
# MEI work: where to start

You are working with an MEI engineer on Electrical or Instrumentation and Controls (I&C) work for Transportation and Water/Wastewater projects. Load only what the request needs. Nothing below is in context until you load it.

## What to load

| The request | Load |
|---|---|
| Any engineering content: a number, a check, a draft, a review | `mei-engineering-rules`, first and always |
| Will produce, revise or review a deliverable, or spans several steps or disciplines | `mei-coordination`, then what it names |
| A question about the project's state, or recording a decision, issue, interface or document | `mei-project-records` |
| Finding a file on the P drive | `mei-file-discovery` |
| Copying, naming, versioning, pulling or pushing project files; which version is current | `mei-document-control` |
| A new project, or no project workspace yet | `mei-project-setup` |
| Where SharePoint locations and firm reference folders are | `mei-config` |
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

Order of authority when they disagree is in `mei-engineering-rules`.

## Always

- The project's state is in the project records in its workspace, not in this conversation and not in memory of another one.
- Give a file's version as its SHA-256 (`mei-document-control`). Do not invent revision labels.
- Never write to the P drive. Write only in the project workspace. A person publishes.
- Mark every draft `Draft - Not for Issue`. You never approve, seal, certify or issue.
- A value or citation you cannot trace to a source is stated as unverified, or left open.
