---
name: mei-specifications
description: Specification sections - draft from an approved master or go-by, edit a section to the project, revise for a milestone or addendum, build the section list for an issue, respond to review comments, and review a section (MEI's own draft or an owner's) and return comments. Use when the output is specification text or review comments on a specification section.
---
# Specifications: enforceable requirements

Runs in: either. A local thread when a source or the output is on the P drive or in the project workspace; a cloud thread when every source is attached or reachable through a connector.

Follow `mei-engineering-rules`. Work from a task packet (`mei-task-packet`): the one you were handed, or the one you wrote with the engineer under `mei-coordination`. Then read the discipline file in this skill's folder that the packet names (both, when it names two). The discipline file adds to this procedure. It names the domain brief and the library topics for the task; read those from `mei-library` and nothing else.

## Discipline files

| File | Adds |
|---|---|
| electrical.md | the electrical section families, the values each section must take from the one-line, schedules and studies, which library topic and task template to load for each equipment type (switchgear, transformers, unit substations, motors and VFDs, generators and transfer switches, batteries and UPS, grounding, lightning protection, power quality, power system studies, fire alarm, commissioning and acceptance testing, metering), and the firm's electrical go-by sources. |
| instrumentation.md | the I&C section subjects (instruments, control panels, PLC hardware and software, SCADA and HMI, networks and telemetry, vendor package controls, testing and training), the values each must take from P&IDs, the instrument index, the I/O list and the control narrative, which skill and task template to load, and the firm's instrumentation go-by sources. |
| civil.md | coordination only. Edits site-work, restoration, utility, support and penetration provisions that Electrical and I&C scope depends on, from approved Civil masters and agency or owner requirements, leaving material classes, compaction, testing frequencies and acceptance limits open until the Civil lead supplies them. |

## Use for

- A new section roughed out from an approved master or a go-by.
- Editing an existing section to the project's equipment, ratings and scope.
- Milestone revision (30%, 60%, 90%, 100%) or addendum changes.
- Section list and table of contents for an issue.
- Draft responses to specification review comments.
- Reviewing a specification section: MEI's own draft before issue, or an owner's or client's section MEI has been asked to comment on. Returns review comments, not edits.

## Not for

| Request | Goes to |
|---|---|
| Whether the issued specifications agree with the drawings across the set | `mei-conflict-detection` |
| Sizing or selecting the equipment the section describes | `mei-working-papers` |
| Reviewing a contractor's submittal against the section | `mei-submittal-review` |

## The packet must give you

- The starting text: master section or go-by, with its source class.
- The section number, title and format the project uses.
- The design basis at fixed revisions: one-line, schedules, equipment list, I/O list, control narrative, studies, as they apply.
- Requirements register rows, owner standards and the project's front-end requirements that govern.
- Scope of supply: who furnishes, installs, terminates, programs, tests and documents.
- The milestone, and for a revision, the previous issue and the comments being addressed.

## Source classes

Classify the starting text before using it. Classes and the firm's library are in shared resources (`mei-shared-resources`); search the index (`mei-shared-resources`, shared-resource-index.csv) by section number or equipment name.

| Class | Treatment |
|---|---|
| Approved company master | Authoritative starting text. None is on file yet |
| Client or utility requirement | Governs where the project is for that client and the revision is confirmed |
| Consultant reference, vendor guide, pending review, historical | Candidate text only. Every requirement in it must be confirmed against the project basis |

Record the class of each source in the matrix.

## Where specification material usually is

P-drive template branch `3.0 Specifications`; use the packet's locators.

| Folder | Holds |
|---|---|
| `3.1 Reference Material` | Templates, format, vendor inputs |
| `3.2 Spec Sections` | Editable section files |
| `3.3 Deliverables` | Issued Word and PDF packages: `30%`, `60%`, `90%`, `100%`, `Addendum` |
| `3.4 QA_QC` | `QA` drafts and markups; `QC` backchecks |

- Section files are often Word documents coauthored on SharePoint with a shortcut on the P drive. The shortcut is not a file to edit or replace.
- A dated backup folder in this branch is inventory only. Do not search or use it.

## Format

- Section number and title follow the project's convention. Firm sources use both six-digit MasterFormat numbers (Divisions 26, 27, 28, 40) and legacy five-digit numbers (16xxx Electrical, 13xxx and 17xxx Instrumentation). Never renumber a section on your own.
- Keep the three-part arrangement (General, Products, Execution) where the project format uses it.
- Do not put a requirement in two places. A requirement that the drawings already state is referenced, not repeated.

## Procedure

1. **Basis.** List the starting text and its class, the design documents and revisions, and the governing requirements.
2. **Inventory.** Go through the starting text paragraph by paragraph and mark each: keep, edit, delete (not applicable), or open (needs a decision).
3. **Edit to the project.** Delete what does not apply. Set each project-specific value (voltage, rating, enclosure, material, signal, protocol, quantity) from the design basis, and record the source. A value the basis does not supply is written `[OPEN]` with the owner who can supply it.
4. **Coordinate.** Equipment names, tags and ratings match the drawings and schedules in the packet. Every related-section reference points to a section in the project's list. Every referenced standard appears in the requirements register, cited the way the project cites editions.
5. **Interfaces.** State who furnishes, installs, terminates, programs, tests and documents each interface with other sections and disciplines.
6. **Submittals, testing, training, closeout.** Keep or add a requirement only where a governing source or the engineer's decision supports it.
7. **Return** the marked-up section, the matrix and the open-items list.

## Reviewing a section

Use when the packet asks for a review rather than a draft. Do not edit the section.

1. Establish what the section is: MEI's draft, or an owner's or client's document. The packet states it. If it is a contractor's submittal, stop: that is a Submittal Review task.
2. List the design basis and requirements at the packet's revisions.
3. Read the whole section. For each paragraph, compare it with the design basis, the governing requirements and the rest of the section.
4. Run the six checks below against the section as written.
5. Run the discipline file's "Values to take from the design basis" table: each project-specific value in the section is present, has a source, and agrees with it.
6. Check interfaces: who furnishes, installs, terminates, programs, tests and documents is stated for each interface, and agrees with related sections named in the packet.
7. Return review comments as findings, one per issue, each with paragraph reference, what the section says, what the source says, and the proposed action. Comments are `unverified` until the reviewing engineer confirms them; confirmed comments become the QA markup under `mei-quality-review`.

A review of MEI's own draft reports gaps and conflicts. A review of an owner's or client's section also separates comments MEI may raise from requirements MEI must simply follow.

## Checks on your own work

1. No voltage, rating or product carried over from another project.
2. No two paragraphs, and no paragraph and drawing note, that conflict.
3. No section number, standard or product that is outdated or absent from the project.
4. No named manufacturer or sole-source wording without an owner standard or recorded decision behind it.
5. No requirement that depends on a design value still marked open.
6. Defined terms and equipment names used one way throughout.

## Outputs

Marked-up section: show every change. In a native Word file with a tool granted, use tracked changes. Otherwise return the text with deletions as `[DEL: ...]` and insertions as `[ADD: ...]`.

Source/change matrix columns: `#` | `Paragraph` | `Change` (keep / edit / delete / add / open) | `Reason` | `Source` (document, revision, location) | `Source class` | `Related` (paragraphs, sections, sheets) | `Decision owner` | `Status`.

Section list columns: `Section no.` | `Title` | `Discipline` | `Starting text and class` | `Milestone status` | `Owner`.

Review comment list: the finding fields in `mei-task-packet`, with `Location` as section and paragraph, plus a coverage line stating which parts of the section were read and which checks were run.

## Rules

- Do not invent criteria, tests, acceptance values, vendor restrictions or warranty terms.
- A typical value, a rule of thumb or a vendor feature is never turned into a requirement.
- Distinguish existing contract requirements from proposed edits.
- Do not edit drawings or other sections to make them agree. Report the conflict with its owner.
- Mark every output `Draft - Not for Issue`.

## Stop and return blocked when

- No starting text is provided and the packet does not say to draft from the library topic alone.
- The design basis for the equipment the section covers is missing or at an unknown revision.
- An owner standard and the design basis conflict.
- The edit would change scope of supply or a contract requirement after bid without a recorded decision.
