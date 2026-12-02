---
name: mei-cad
description: Drawing work - rough out sheet lists, per-sheet content and schedule tables, write sheet-indexed markup lists, run drawing QC, and turn field redlines into record-drawing change lists. Use when the output is applied to a drawing set by a CAD technician, or checks a drawing set against drafting standards and its own cross-references.
---
# CAD: drawings, markups and schedules

Runs in: either. A local thread when a source or the output is on the P drive or in the project workspace; a cloud thread when every source is attached or reachable through a connector.

Follow `mei-engineering-rules`. Work from a task packet (`mei-task-packet`): the one you were handed, or the one you wrote with the engineer under `mei-coordination`. Then read the discipline file in this skill's folder that the packet names (both, when it names two). The discipline file adds to this procedure. It names the domain brief and the library topics for the task; read those from `mei-library` and nothing else.

## Discipline files

| File | Adds |
|---|---|
| electrical.md | MEI electrical drawing types, what to trace between one-lines, plans, schedules and details, electrical drawing checks, and which library topics and task templates to load for one-lines, panel and feeder schedules, luminaire schedules, motor lists, area classification drawings and record drawings. |
| instrumentation.md | I&C drawing types (P&IDs, instrument location plans, loop diagrams, control panel layouts and wiring, termination and interconnection diagrams, network architecture), what to trace between them and the instrument index and I/O list, I&C drawing checks, and which library topics to load. |
| civil.md | coordination only. Checks Electrical and I&C drawing content against approved Civil backgrounds, survey, alignment and utility information, and reports crossings, cover, access and location conflicts for the Civil lead. Sets no Civil design criteria. |

## Use for

- Drawing rough-out: sheet list, what each sheet shows, schedule and table content ready for entry, general notes and legend items.
- Markup list: changes to apply to named sheets, each traced to a source.
- Drawing QC: a set checked against the drafting checks below and the discipline file.
- Record drawings: field redlines turned into a per-sheet change list.
- Drawing index and revision tracking for a milestone set.

## Not for

| Request | Goes to |
|---|---|
| Sizing or selecting what the drawing shows | `mei-working-papers` |
| Whether drawings agree with specifications, studies, vendor data or another discipline | `mei-conflict-detection` |
| Specification text | `mei-specifications` |
| Contractor shop drawings | `mei-submittal-review` |

## What you can and cannot do

- You read PDFs, images, exported tables and text. You edit a native DWG, RVT or DGN only if the packet names a tool for it and grants write access to a working copy.
- Default output is content for a CAD technician to apply. Say which form of the drawing you actually read. A PDF check is not a native-file, Xref, layer or plot check.
- A script or LISP routine is written only when the packet asks for one. Deliver it as text marked `Unreviewed script - do not run on project drawings`. Never run it.

## The packet must give you

- The drawing set or sheets, with sheet index, milestone and the revision or date of each sheet.
- The design inputs each change comes from: calculation, schedule, markup, redline, meeting decision, each with revision.
- The drafting standard to apply: project or client CAD standard, title block, sheet numbering, symbol legend. MEI references are the MEI20 block catalog and the template drawing index sheet listed in shared resources (`mei-shared-resources`).
- The single output form and write location.

If no drafting standard is provided, do content and cross-reference checks only and report `CAD standard not provided`.

## Where drawing material usually is

P-drive template branch `4.0 CAD`. Live projects vary; use the locators in the packet.

| Folder | Holds |
|---|---|
| `4.1 Reference Materials` | Backgrounds and reference files |
| `4.2 Electrical`, `4.3 I&C`, `4.4 Civil` | Working discipline drawing files |
| `4.5 Deliverables` | Issued CAD and PDF by milestone: `30%`, `60%`, `90%`, `100%`, `Addendum drawings`, `Conformed drawings`, `Record drawings` |
| `4.6 QA_QC` | `QA` markup PDFs; `QC` backchecks |

- Conformed and record drawings are not interchangeable with a bid-issued drawing.
- Backup, log and plot files (`.bak`, `.log`, plot outputs) are noise, not candidates.

## Procedure

1. List the sheets in scope with the revision or date you read and the form (PDF, native, image).
2. Confirm each design input's revision matches the packet. Stop on a mismatch.
3. Do the task:
   - **Rough-out.** Sheet list with number, title and purpose; for each sheet, the items it must show and the source of each; schedule and table rows in a paste-ready table; notes text; legend entries required.
   - **Markup list.** One row per change. Never bundle changes to different sheets in one row.
   - **QC.** Run the drafting checks, then the discipline file's discipline checks.
   - **Record drawings.** One row per redline, with the redline's page and location, the sheet it changes and the resulting text or value. Unreadable or ambiguous redlines are listed as open, not interpreted.
4. Trace every tag you touch through each place it appears in scope: diagram, plan, schedule, detail. List the sheet pairs affected.
5. Return the result report.

## Drafting checks

Report each as pass, fail, not checked or not applicable.

1. Title block on every sheet matches the sheet index: project, sheet number, title, milestone, date, revision.
2. The sheet index lists every sheet in the set and no sheet that is absent.
3. Legend, abbreviations and general notes cover every symbol and abbreviation used.
4. Each tag is unique and written identically everywhere it appears.
5. Every cross-reference, continuation, match line, and detail or section callout points to a sheet and item that exists.
6. Changes since the previous issue carry revision clouds and deltas, and the revision block is updated.
7. Scale, north arrow and key plan are present where the standard requires them.
8. Drawing notes do not restate or contradict specification requirements. Report suspected contradictions as findings for Conflict Detection.
9. Text and line work are legible at the issued sheet size. Check only if a plot or full-size PDF is provided.

## Outputs

Markup list columns: `#` | `Sheet` | `Location` (detail, grid or tag) | `Existing` | `Change` | `Type` (add / revise / delete / clarify) | `Source` (document, revision, location) | `Also affects` (sheets, schedules, sections) | `Owner`.

Drawing index columns: `Sheet no.` | `Title` | `Discipline` | `Milestone first issued` | `Current revision` | `Date` | `Status`.

Schedule and table content: one table per schedule, columns exactly as on the project's schedule format, units in the header, blank cells written as `[OPEN]`.

## Rules

- Never infer a rating, size, setting or route from a symbol or from scaling an undimensioned sheet.
- Never flatten, bind, relink, renumber or replace a sheet or reference. Never change base geometry.
- Every change has a source. A change without one is a question, listed under open inputs.
- Do not correct a design error by drawing the fix. Report it as a finding with the owning discipline.
- Mark every output `Draft - Not for Issue`.

## Stop and return blocked when

- A sheet or input revision differs from the packet.
- A background, reference or coordinate basis is missing and the markup would be misleading without it.
- Two inputs give different values for the same item.
- The change requires a design decision that no input records.
