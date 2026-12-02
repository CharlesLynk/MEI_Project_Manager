---
name: mei-working-papers
description: Engineering working papers and structured drafts - calculation worksheets and calculation reviews, condition assessments in MBROH format, technical memorandums and design reports, OPCC rough-outs, load, equipment and I/O lists, control narrative drafts, code research, RFI response drafts and meeting minutes. Use when the output is engineering content that is not a drawing markup, a document comparison, a specification section or a submittal review.
---
# Working papers and structured drafts

Runs in: either. A local thread when a source or the output is on the P drive or in the project workspace; a cloud thread when every source is attached or reachable through a connector.

Follow `mei-engineering-rules`. Work from a task packet (`mei-task-packet`): the one you were handed, or the one you wrote with the engineer under `mei-coordination`. Then read the discipline file in this skill's folder that the packet names (both, when it names two). The discipline file adds to this procedure. It names the domain brief and the library topics for the task; read those from `mei-library` and nothing else.

## Discipline files

| File | Adds |
|---|---|
| electrical.md | maps each MEI electrical work type (load calculations, gear and feeder sizing, voltage drop, conduit fill, short-circuit, coordination, arc flash, grounding, motors and VFDs, generators and UPS, transformers and substations, lighting photometrics, hazardous areas, assessments, OPCC, code research) to its library topic, task template IDs, firm workbook or form, and task procedure, with the inputs and distinctions every electrical worksheet must state. |
| MOTOR-DRIVE-REVIEW.md | Supporting procedure. Read when electrical.md or the packet names it |
| NEC-REVIEW.md | Supporting procedure. Read when electrical.md or the packet names it |
| instrumentation.md | maps each I&C work type (I/O list, instrument list, control narrative, cause-and-effect matrix, PLC sizing, control panel power and SCCR, logic drafts, alarm philosophy and rationalization, SCADA architecture, tag database, historian, telemetry, network design, FAT and point-to-point test documents, controls estimates) to its skill, task template IDs and task procedure, with the fields every I&C working paper must state and the limits on logic, setpoints and fail states. |
| IO-LIST.md | Supporting procedure. Read when instrumentation.md or the packet names it |
| civil.md | coordination only. Summarizes approved survey, site constraints, utility coordination and civil quantities that Electrical and I&C work depends on, without taking Civil design ownership or selecting dimensions, grades or agency criteria. |

## Use for

| Work | What you return |
|---|---|
| Calculation | A worksheet per calculation, checkable line by line |
| Calculation review | Findings on inputs, method, arithmetic and conclusions of an existing calculation |
| Condition assessment | Draft in MBROH format from field records |
| Technical memorandum, preliminary engineering report (PER), design report, basis of design | Draft document with numbered recommendations |
| OPCC rough-out | Line items with quantity basis and price source, no invented prices |
| Schedule or list | Load list, equipment list, motor list, I/O list, instrument list as a structured table |
| Control narrative or cause-and-effect draft | Draft from approved process documents |
| Code research | Applicable documents, edition status and citations to verify |
| RFI response draft, meeting minutes, client correspondence | Ready-to-edit text with placeholders |

## Not for

| Request | Goes to |
|---|---|
| Applying results to drawings | `mei-cad` |
| Checking that documents agree | `mei-conflict-detection` |
| Specification text | `mei-specifications` |
| Contractor submittals | `mei-submittal-review` |

## The packet must give you

- The question to answer or the document to produce, and its form.
- Inputs with source and revision. For a calculation: the governing edition row from the requirements register.
- The library topic and task template ID, with filled and open inputs.
- For an assessment: the authorized field records (notes, photos, forms). For an OPCC: the drawing and specification revisions the quantities come from.

## Where the material usually is

P-drive template; use the packet's locators.

| Folder | Holds |
|---|---|
| `5.1 Electrical`, `5.2 I&C Design`, `5.3 Civil Design` | Discipline calculations, design notes, I/O schedules, coordination inputs |
| `5.4 Programming` | Programming project files and related schedules |
| `5.5 Field Data` | `Field Notes`, `Photos`, `Videos` |
| `5.6 Reports` | Preliminary and design reports |
| `5.7 Equipment Data` | Vendor data sheets, drawings, manuals. A working vendor file is not a reviewed submittal |
| `1.7 OPCC` | Milestone cost opinions |
| `1.9 Power Company` | Utility forms, load data, utility design requirements |
| `2.2 Meetings` | `Agendas`, `Meeting Minutes`, `Recordings` |
| `7.1 RFIs` | RFI questions and responses |

Firm templates and forms (assessment forms, calculation workbooks, OPCC workbook) are listed in shared resources (`mei-shared-resources`). If the packet supplies one, use its structure and say which tab or form you followed.

## Procedure by work type

### Calculation

1. Restate the question, the governing edition, and the inputs with their sources. List open inputs and stop if a governing input is missing on a high-risk task.
2. State assumptions before results and mark the ones that drive the answer.
3. Follow the library topic's Method steps in order. Use code execution for multi-step arithmetic.
4. Present each step: Given, Formula (named, with source), Substitution with units, Result, Interpretation.
5. Run the skill's `Checks & common mistakes` against your own work and report each.
6. End each numerical result with a `Sanity check:` line.
7. Fill the skill's `Output template`.

Each calculation sheet carries: purpose, inputs with sources, method and equations, results, conclusions, assumptions, preparer, checker, date, revision. Leave checker blank; it is a human.

### Calculation review

Use `mei-calc-review`. Do not alter the source file. Check in this order: inputs against their sources; method against the governing edition and the library topic; units; arithmetic by independent recomputation; selections against results; conclusions against results. Return findings.

### Condition assessment

Use `mei-assessment` and the MBROH format in the shared engineering rules: introduction; observations for Power, Controls, Grounding, Lighting, Conduit, Equipment and Safety; prioritized recommendation summary; cost table only where supported. Separate what was observed from what is assumed. Prioritize by safety, reliability, code compliance and project impact. Number recommendations R-1, R-2 and give each a priority, an owner and a cost class.

### Report, memorandum, basis of design

Lead with conclusions and required actions, then supporting detail. One idea per paragraph. Tables for repeated data. Units on every number. State every assumption with its consequence. Mark preliminary values `FOR REVIEW - NOT FOR CONSTRUCTION`. Structure and contents: `design-reports-documentation`.

### OPCC rough-out

Keep for each line: item ID, drawing or specification revision, quantity, unit, measurement basis, labor and material basis, price source and date, allowance or exclusion. Identify tax, freight, contractor overhead and profit, escalation, contingency and allowances separately, without double-counting. A price without a source is written `[PRICE - SOURCE NEEDED]`. Never supply a rate from general knowledge.

### Lists and schedules

One row per item with a stable ID. Columns follow the project's format if the packet supplies one. Unknown cells are `[OPEN]`. Report additions, changes and proposed retirements by ID when revising an existing list; never silently delete or renumber.

### Meeting minutes and correspondence

Use `mei-meeting-summary` for minutes: decisions, actions, owner, due date, unresolved issues. Do not infer approval from discussion. Propose record updates in the result report; write none until the engineer accepts them.

## Rules

- A typical value or rule of thumb is a sanity check, never a design input or a compliance criterion.
- Do not present a rating, an arc-flash result or an equipment selection as final when study inputs are incomplete. Label it preliminary and list what is missing.
- Keep facts, calculations and engineering judgment visibly separate.
- Every draft is marked `Draft - Not for Issue` and ends with the review-required line.

## Stop and return blocked when

- A governing input, edition or owner criterion is missing and assuming it would change the result's use.
- The task needs a specialized study in dedicated software (full short-circuit, coordination, arc flash, ground grid, photometrics) and the packet asks for a final rather than a screening result.
- Two inputs conflict.
- The work would require a decision on safety, protection settings, area classification or control behavior that no input records.
