---
name: mei-task-templates
description: MEI firm task templates that TaskMaster uses to build task packets for the firm's recurring deliverables - specification section, specification review, drawing markup list, drawing set review, cross-document consistency check, I/O list, calculation and calculation review, NEC review, motor and drive review, submittal review, QC backcheck, OPCC rough-out, condition assessment and meeting minutes. Each gives the agent and skills to name, the inputs to collect, the sources to freeze, the deliverable and the acceptance checks. Use when scoping one of these tasks or when a packet cites a template ID beginning with mei-.
---
# MEI task templates

Each template is a preset for a task packet (`mei-task-packet`). TaskMaster picks one, fills the bracketed fields from the project database or registered documents, and copies its parts into the packet.

- **Route** gives the agent, the discipline skill and the usual topic skills. Replace `<discipline>` with `electrical`, `instrumentation` or `civil`.
- **Request** lists the inputs. An unknown stays bracketed and is listed under open inputs with who can supply it.
- **Freeze** lists the sources that must have a revision before dispatch.
- **Deliver** is the expected return, in the agent's output format.
- **Checks** are starting acceptance checks. Add task-specific ones.
- **Risk** is the default class. Raise it when the content touches a high-risk subject listed in the TaskMaster brain.

Topic skills carry 20 more templates each in their `TASKS.md`. Use those for a specific calculation or equipment type, and one of these for the packet around it.

## Specification section
- ID: `mei-spec-section`
- Use when: A section is to be roughed out from a master or go-by, or edited to the project for a milestone.
- Route: agent `specifications`; `specifications-<discipline>`; the topic skill for the equipment or system.
- Request: Draft or revise section [NUMBER AND TITLE] for [MILESTONE] from [STARTING TEXT AND ITS SOURCE CLASS]. Equipment and systems covered: [TAGS OR SYSTEMS]. Scope of supply: [WHO FURNISHES, INSTALLS, TERMINATES, PROGRAMS, TESTS]. For a revision, previous issue [ISSUE] and comments [COMMENT SET].
- Freeze: starting text; one-line, schedules, equipment list, I/O list and control narrative as they apply; requirements register rows; owner standards.
- Deliver: marked-up section; source/change matrix; open-items list.
- Checks: every project-specific value has a source and revision or is `[OPEN]`; no value or product carried from another project; every related section and referenced standard exists in the project; every change appears in the matrix.
- Risk: medium.

## Specification review
- ID: `mei-spec-review`
- Use when: A specification section is reviewed and commented on rather than edited: MEI's own draft before a milestone, or an owner's or client's section.
- Route: agent `specifications`; `specifications-<discipline>`; the topic skill for the equipment or system. A contractor's submittal uses `mei-submittal-review` instead.
- Request: Review section [NUMBER AND TITLE], [OUR DRAFT / OWNER OR CLIENT DOCUMENT], at [MILESTONE OR REVISION], against [DESIGN BASIS AND REQUIREMENTS]. Equipment and systems covered: [TAGS OR SYSTEMS]. Related sections to check interfaces against: [SECTIONS].
- Freeze: the section reviewed; one-line, schedules, equipment list, I/O list, P&IDs, instrument index and control narrative as they apply; requirements register rows; owner standards.
- Deliver: review comment list (findings with section and paragraph, what the section says, what the source says, proposed action); coverage line; open items. The section itself is not edited.
- Checks: the whole section was read and the coverage line says so; every project-specific value was compared with its source; every comment cites a paragraph and a source with revision; no text was changed.
- Risk: medium.

## Drawing markup list
- ID: `mei-drawing-markup`
- Use when: Design inputs must be applied to named sheets, or redlines turned into a change list.
- Route: agent `cad`; `cad-<discipline>`; the topic skill for the drawing type.
- Request: Prepare a markup list for sheets [SHEET LIST] at [MILESTONE] from [DESIGN INPUTS]. Drafting standard: [STANDARD OR "NOT PROVIDED"]. For record drawings, redline set [SET].
- Freeze: each sheet's revision or date; each design input's revision.
- Deliver: sheet-indexed markup list; list of sheet pairs affected by each tag touched; open items.
- Checks: every row has a source with revision and location; no rating, size or route inferred from a symbol or by scaling; every tag changed is traced through each sheet in scope where it appears.
- Risk: medium.

## Drawing set review
- ID: `mei-drawing-review`
- Use when: A drawing set is checked before issue.
- Route: `conflict-detection` with `conflict-detection-<discipline>` for cross-document discrepancies; `cad` with `cad-<discipline>` for drafting checks. Two packets when both are wanted.
- Request: Check [DRAWING SET / REVISION] against [SCOPE / CRITERIA]. Cross-check one-lines, schedules, schematics, plans and specifications. Flag unverified code citations and never assume an AI finding is confirmed.
- Freeze: the drawing set; each document it is checked against.
- Deliver: discrepancies with sheet/detail references; coverage summary with counts; drafting check results where requested.
- Checks: every comparison named is reported with counts or as not compared with a reason; every finding cites both sources and locations; nothing is corrected.
- Risk: medium.

## Cross-document consistency check
- ID: `mei-consistency-check`
- Use when: Two or more deliverables or disciplines must agree, usually before a milestone.
- Route: agent `conflict-detection`; `conflict-detection-<discipline>` (both `-electrical` and `-instrumentation` for an Electrical-to-I&C check).
- Request: Compare [DOCUMENT A] with [DOCUMENT B] (and [OTHERS]) for [TAGS, SHEETS, SECTIONS OR "ALL ITEMS IN COMMON"]. Join key: [KEY OR "BY TAG"]. Alias list: [LIST OR "NONE"]. Operating mode: [MODE].
- Freeze: every document compared, with its authority (controlling or reference).
- Deliver: discrepancy register; coverage summary.
- Checks: both directions checked (A missing from B, B missing from A); each row classified as discrepancy, missing information, incomparable basis or possible conflict; near matches listed separately, not merged; no document changed.
- Risk: medium.

## I/O list
- ID: `mei-io-list`
- Use when: An I/O list is drafted for a system or package, or revised to new P&IDs.
- Route: agent `generalist`; `generalist-instrumentation` with its IO-LIST.md; `instrumentation-domain-brief`; `plc-automation-controls`.
- Request: Build or update the I/O list for [SYSTEM OR PACKAGE BOUNDARY] in [TARGET FORMAT] using tag convention [CONVENTION]. Signal direction is relative to [ENDPOINT]. For a revision, existing list [LIST / REVISION].
- Freeze: P&IDs; instrument index; vendor package signal schedules; control narrative; motor list where motors are controlled.
- Deliver: I/O list; source coverage; change log by stable ID for a revision; open interface findings.
- Checks: every row traces to a source and revision; no address, terminal, alarm limit or fail state assigned without a source; spares kept separate from active points; nothing deleted or renumbered silently.
- Risk: medium.

## Calculation
- ID: `mei-calculation`
- Use when: A calculation working paper is needed and a topic skill covers the method.
- Route: agent `generalist`; `generalist-<discipline>`; the domain brief; the topic skill, with the matching template ID from its `TASKS.md`.
- Request: Prepare [CALCULATION] for [EQUIPMENT OR CIRCUIT TAGS] using topic template [ID]. Inputs: [FILLED AND OPEN INPUTS]. Governing edition: [REQUIREMENTS REGISTER ROW]. Firm workbook, if one applies: [WORKBOOK].
- Freeze: every input document; the requirements register row.
- Deliver: worksheet per calculation in the topic skill's output template; assumptions; open inputs.
- Checks: each step shows given, formula with source, substitution with units and result; each numerical result has a `Sanity check:` line; each governing input traces to a source; the topic skill's common-mistakes list was run and reported.
- Risk: medium; high for short-circuit, coordination, arc flash, grounding and classified areas.

## Calculation review
- ID: `mei-calc-review`
- Use when: An existing calculation is checked before it is relied on.
- Route: agent `generalist`; `generalist-<discipline>`; the matching topic skill.
- Request: Review [FILE / REVISION] against [VERIFIED CRITERIA]. Identify missing inputs before calculating. Independently verify formulas, units, assumptions, equipment selections and source values. Do not alter the source file.
- Freeze: the calculation file; the criteria; the documents its inputs come from.
- Deliver: traceable findings with severity (impact class), source location, resolution and reviewer status.
- Checks: inputs compared with their sources; arithmetic independently recomputed; selections compared with results; the source file unchanged.
- Risk: medium; high where the calculation sets a rating, a setting or a label.

## NEC review
- ID: `mei-nec-review`
- Use when: A frozen drawing or calculation set gets an electrical code review.
- Route: agent `generalist`; `generalist-electrical` with its NEC-REVIEW.md; `electrical-domain-brief`; `standards-references` and only the topic skills for the areas in scope.
- Request: Review [DRAWING / CALCULATION SET AND REVISION] for [AREAS IN SCOPE] under [ADOPTED EDITION AND AMENDMENTS], AHJ [AHJ], utility and owner criteria [CRITERIA]. Operating modes: [MODES].
- Freeze: the set reviewed; the requirements register rows; the area classification document where classified areas are in scope.
- Deliver: coverage row for each category (checked, not applicable with basis, not checked with reason); findings with verified section, paraphrased requirement, evidence and location, consequence, recommended resolution and owner.
- Checks: every category has a coverage status; every citation is verified or marked `citation unverified`; no compliance claim beyond the scope reviewed.
- Risk: high.

## Motor and drive review
- ID: `mei-motor-drive-review`
- Use when: An LV motor, starter or VFD circuit or package is drafted or reviewed.
- Route: agent `generalist`; `generalist-electrical` with its MOTOR-DRIVE-REVIEW.md; `electrical-domain-brief`; `motors-drives`; `hvac-electrical` for packaged equipment.
- Request: Review [EQUIPMENT TAGS] on [ONE-LINE AND SCHEDULE REVISIONS]. Motor data: [NAMEPLATE AND DUTY]. Supply and fault basis: [BASIS]. Selected starter or drive: [DATA]. Operating modes: [MODES].
- Freeze: one-line; motor list or schedule; selected equipment data; requirements register rows.
- Deliver: one row per check with tag, source and revision, governing basis, observed value or gap, status and owner action.
- Checks: nameplate current, code-table current and drive ratings kept separate; overload and branch protection checked separately; control interface listed for I&C; no setting changed.
- Risk: medium; high where protection settings are involved.

## Submittal review
- ID: `mei-submittal-review`
- Use when: A contractor submittal, shop drawing, test report or O&M manual is compared with the contract.
- Route: agent `submittal-review`; `submittal-review-<discipline>`; the topic skill for the equipment.
- Request: Review submittal [NUMBER / REVISION] for section [SECTION], items [ITEMS], from [CONTRACTOR / MANUFACTURER]. Design-basis values: [AVAILABLE FAULT CURRENT, SETTINGS, LOAD, I/O LIST AS THEY APPLY]. Disposition wording: [PROJECT WORDING]. For a resubmittal, previous comments [COMMENT SET].
- Freeze: the submittal; specification sections, drawings, addenda, change orders and RFI responses at their controlling revision.
- Deliver: clause-to-evidence matrix; numbered comment list; completeness table; recommended disposition labeled as a recommendation.
- Checks: every applicable requirement has a row and a status; evidence cites a submittal page or drawing; selected model and options confirmed, not assumed from catalog pages; ratings compared with the design-basis values supplied.
- Risk: medium; high where equipment ratings or protection are reviewed.

## QC backcheck
- ID: `mei-qc-backcheck`
- Use when: A revised document is checked against the QA markups, as `mei-quality-review` describes.
- Route: agent `conflict-detection` with `conflict-detection-<discipline>` for specifications and other documents; agent `cad` with `cad-<discipline>` for drawings.
- Request: Backcheck [REVISED DOCUMENT / REVISION] against QA markup set [SET / DATE].
- Freeze: the QA markup set; the revised document.
- Deliver: backcheck list, one row per markup, with status incorporated, incorporated differently, not incorporated, superseded or cannot tell; list of changes no markup asked for.
- Checks: every markup has a row; `cannot tell` never reported as incorporated; nothing corrected.
- Risk: low.

## OPCC rough-out
- ID: `mei-opcc`
- Use when: A cost opinion is roughed out for a milestone.
- Route: agent `generalist`; `generalist-electrical`; `electrical-cost-estimating`; `mei-project-records` for the OPCC workbook structure.
- Request: Rough out the OPCC for [SCOPE] at [MILESTONE] from [DRAWING AND SPECIFICATION REVISIONS]. Price sources: [QUOTES, HISTORICAL DATA AND THEIR DATES]. Workbook: [OPCC WORKBOOK OR "TABLE ONLY"].
- Freeze: drawings and specifications the quantities come from; each price source.
- Deliver: line items by class and site with description, units, quantity, measurement basis, unit cost and price source; allowances and exclusions listed separately; open prices marked `[PRICE - SOURCE NEEDED]`.
- Checks: every quantity cites a sheet and revision; every unit cost cites a source and date or is marked open; markups, escalation and contingency shown separately; no price from general knowledge.
- Risk: medium.

## MBROH assessment
- ID: `mei-assessment`
- Use when: A condition assessment is drafted from field records.
- Route: agent `generalist`; `generalist-electrical`; `electrical-domain-brief`; the firm assessment form for the equipment type, from `mei-shared-resources`.
- Request: Using [AUTHORIZED FIELD RECORDS], draft an assessment. Separate observations from assumptions and include discipline coordination. Use [UNKNOWN] for missing data.
- Freeze: field notes, photos and forms; any existing studies or record drawings relied on.
- Deliver: introduction; observations for Power, Controls, Grounding, Lighting, Conduit, Equipment and Safety; prioritized recommendations; a cost table only where supported.
- Checks: every observation traces to a field record; recommendations numbered and prioritized by safety, reliability, code compliance and project impact; wastewater environment risks addressed; no cost without a source.
- Risk: medium.

## Meeting summary
- ID: `mei-meeting-summary`
- Use when: Minutes are drafted from notes, a transcript or a recording summary.
- Route: agent `generalist`; `mei-project-records` for the meeting minutes template. Low risk; TaskMaster may perform it inline.
- Request: Summarize [RECORD] for meeting [SUBJECT] on [DATE]. Do not infer approval from discussion.
- Freeze: the record summarized.
- Deliver: minutes in the firm template's parts (memo header, attendees by firm, discussion topics, action items); decisions, actions, owner, due date and unresolved issues; proposed updates to project registers for human review.
- Checks: every decision and action traces to the record; nothing recorded as approved that was only discussed; no text carried from another project's minutes.
- Risk: low.
