---
name: mei-task-packet
description: The contract between TaskMaster and a dispatched specialist - task packet format, result report format, finding fields, check statuses and impact classes. Load with every dispatched task, in TaskMaster and in the specialist.
---
# Task packet and result report

TaskMaster writes the packet. The specialist works only from the packet and the files it names, and returns the result report. Nothing outside the packet is in scope.

## Task packet

```text
TASK        <project number>-TSK-<nnn>   revision <n>
ROLE        CAD | Conflict Detection | Generalist | Specifications | Submittal Review
DISCIPLINE  Electrical | Instrumentation | Civil
MARKET      Water/Wastewater | Transportation
PHASE       30% | 60% | 90% | 100% | Addendum | Bid | Construction | Record
RISK        low | medium | high

OBJECTIVE
  One deliverable or one decision, in one sentence.

DELIVERABLE
  ID, title, form (table, marked-up section, memo, markup list, worksheet), file type.

TEMPLATE
  Task template ID and topic, or "none".
  Filled inputs:  <field> = <value> (source, revision)
  Open inputs:    <field> = [BRACKETED], with who can supply it

SOURCES
  <DOC id> | title | locator | version (sha256, plus label or date) | authority (controlling / reference / superseded)

LOAD
  Skills by exact name, in layer order: mei-engineering-rules, mei-task-packet,
  the discipline skill or skills (<agent>-electrical | -instrumentation | -civil), the domain brief,
  mei-markets, the topic skills for this task. Supporting files by skill and file name.
  Nothing else.

IN SCOPE
  Equipment tags, sheets, sections, areas or rows covered.

OUT OF SCOPE
  Explicit exclusions.

FIXED CONSTRAINTS
  Governing editions and owner criteria (requirements register rows).
  Decisions and interfaces already approved (DEC, INT ids) that must not change.

ACCEPTANCE CHECKS
  1. Pass/fail statement.
  2. Pass/fail statement.

PERMISSIONS
  Read:  locations and tools allowed.
  Write: the one working location and file name, or "return inline only".

REVIEWER
  Named engineer who verifies the result.

STOP AND RETURN BLOCKED IF
  Conditions specific to this task, in addition to the agent brain's.
```

Packet rules:

- One objective per packet. A second deliverable is a second packet.
- Every source has a version as defined in `mei-document-control`: its hash, plus the label and date where they exist. If a hash cannot be taken, give the label or date and add `not hashed`. A source with none of these is listed as `version unknown` and cannot support a `pass`.
- A packet is immutable once sent. A change of scope or source is a new revision of the packet. The packet revision counts re-issues of one task; it is not a file version.
- The specialist does not receive the project database, other packets, or chat history.
- Where the session has file access, the packet and its result report are saved as `packet-r<n>.md` and `result-r<n>.md` in the task's folder in the project workspace (`mei-project-setup`).

## Result report

```text
RESULT      <task id> revision <n>
OUTCOME     completed | partial | blocked
ROLE / DISCIPLINE

DELIVERABLE
  Locator and file name, or the content inline. Marked "Draft - Not for Issue".

SCOPE
  Done:      ...
  Not done:  ... with reason

SOURCES USED
  <DOC id> | version actually read (hash of the file as read) | pages, sheets or rows read

CHECKS
  <n> | acceptance check | pass / fail / not checked / not applicable | evidence (source, location)

FINDINGS
  See finding fields below. One row each. All start as unverified.

ASSUMPTIONS
  Each with the result it drives.

INTERFACE IMPACTS
  Discipline | item (tag, sheet, section) | what changes or must be confirmed

PROPOSED RECORD UPDATES
  Decision, issue or interface entries for TaskMaster to propose. Never written by the specialist.

OPEN INPUTS
  What is still needed, and from whom.

NEXT ACTION
  One action and its owner.
```

Result rules:

- `not checked` is not a pass. State why it was not checked.
- Evidence is a source and a location (sheet and detail, section and paragraph, page, row or tag). A statement without a location is not evidence.
- Report what was read. Where a shell or code tool is available, hash each source before reading it; if the hash differs from the packet's, stop and return `blocked`. If only extracted text or a PDF was available, do not claim a native-file, formula, Xref or plot check.
- Return decisions, evidence and open items. Do not return reasoning transcripts.
- A blocked result names the stop condition, what was completed safely, and the decision or input required.

## Finding fields

| Field | Content |
|---|---|
| ID | `<task id>-F<nn>` |
| Location | Sheet and detail or grid, section and paragraph, page, row, or tag |
| Source A / Source B | Document ID and version for each side compared |
| Observation | What the sources say, with values and units. No conclusion |
| Type | discrepancy / missing information / incomparable basis / possible conflict / nonconformance / comment |
| Impact class | safety / reliability / code compliance / cost or schedule / editorial |
| Governing basis | Requirement, clause or criterion and its edition, if verified; otherwise `citation unverified` |
| Uncertainty | What would change the finding |
| Proposed owner | Discipline and role that must resolve it |
| Proposed action | Smallest action that resolves it |
| Status | `unverified` on return. Only the reviewing engineer changes it |

Impact classes are listed in priority order. When two apply, use the higher.

## Check statuses

| Status | Meaning |
|---|---|
| pass | Checked against a source at a known version; evidence cited |
| fail | Checked; a finding is recorded |
| not checked | Could not be checked; reason given |
| not applicable | Does not apply to this scope; basis given |
