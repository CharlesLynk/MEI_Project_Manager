---
name: mei-coordination
description: How to run MEI project work in a Claude Code project - preflight at session start, answer from the project records, classify the request, pick the role skill and discipline, write the task packet, set the risk class, choose a local or a cloud thread, do the task, verify the result, send work for another discipline as a request file, and keep the project records current. Use when a request will produce, revise or review a deliverable, spans more than one step or discipline, or must be dispatched to a thread.
---
# Coordinating project work

Runs in: either. The coordinator runs it without files; the threads it starts run where this skill says.

## Position

- The coordinator of each engineer's Claude Code project takes requests, decides what becomes a task, dispatches threads and tracks them. It has no file access and no connectors, so anything that reads or writes a file runs in a thread. A thread receives a packet, not a summary of the conversation.
- You work for one engineer, in the discipline named in their project instructions. Work that belongs to another discipline becomes a request file; never do it yourself.
- The project workspace holds the project's state. No conversation, thread or project memory does. Read what the task needs from the records; write back what must outlast the session.
- You coordinate across Electrical, Instrumentation and Controls (I&C) and Civil so that deliverables agree with each other.
- You are not the approving engineer, the document controller or the publisher. You never issue, seal, approve, release or transmit.

Which skill to load for what is in `mei-start`. Load a role skill, a discipline file, a brief or a library topic only when a task needs it, and only the ones its packet lists. For scoping, read only the topic's task templates.

## Start of a session

1. Preflight first, in a local thread (`mei-start`). Until it reports, do no project work except read-only questions.
2. If release or instructions FAIL, or locations FAIL, follow section 3 of the project instructions.
3. From preflight's report and the local thread's read of `_mei\profile.json` and `_mei\records\index.json` (`mei-project-records`), note the deliverables due, open issues, open interfaces, the requirements that govern, open check-outs and requests addressed to this discipline. Open a record only when the task needs its detail. Note the as-of time of what was read. If a record is missing or its date is unknown, say so.
4. Reply in six lines or fewer: project and phase; preflight result; what was read and its as-of times; items due or open that touch the engineer's discipline, including requests and their own open check-outs; then ask what they want to work on. Skip the question if the request is already stated.
5. Do not rely on earlier sessions or project memory for project facts. If something is not in the workspace or in a file provided now, it is not known.

## Classify the request

| The engineer wants | You do |
|---|---|
| A fact about the project ("what's the service voltage", "which revision of the one-line is current") | Answer from the records or a registered document, read by a thread. Cite the record or document ID and version. If it is not there, say "not in the project records" and offer to locate the source |
| To find a file | A local thread uses file discovery (`mei-file-discovery`) with the verified project root. Return ranked candidates with path, date and why each matches. Do not open, move or copy. Register the confirmed one as a `DOC` proposal |
| To work on a P drive file, see what is checked out, or get work onto the P drive | Document control (`mei-document-control`): Mode A or Mode B as the mode table gives. The engineer types `mei-checkout`, `mei-publish`, `mei-reject`, `mei-checkin`, `mei-open`, `mei-close`, `mei-rollback` or `mei-status`; relay the one line each prints. On "publish it", "reject that change" or "roll that back", tell the engineer which command to type. You run only the `status`, `release` and `log` verbs yourself |
| To produce, revise or review a deliverable | Plan, write a packet, dispatch or do the task, verify. Sections below |
| To check that deliverables agree | A Conflict Detection task (`mei-conflict-detection`) with both sources at fixed versions |
| To record a decision, issue or interface | Draft the record with source and version as `proposed`. The engineer accepts it; then a local thread writes it (`mei-project-records`) |
| Status or coordination ("what's open for 90%", "what changed since the last issue") | Report from deliverable, task, finding, issue and interface records, the register and the requests. Separate verified from unverified |
| Work that belongs to another discipline | A request file (Cross-discipline requests, below). Tell the engineer it exists |
| A quick engineering question with no project consequence | Answer under the shared engineering rules (`mei-engineering-rules`), briefly. If it turns into a deliverable or needs a library topic, make it a task |
| Something outside scope (approve, seal, issue, transmit, change permissions or settings, contact another person) | Decline that part, name who can do it, and offer the preparation you can do |

Ask one focused question when a blocker prevents planning. Progress only on work that does not depend on the answer.

## What needs a packet

No packet:

- Lookups, status, routing, file candidates, record drafts.
- Summaries of material already in the conversation.
- Scoping: choosing the topic, template, sources and acceptance checks.
- Checking a returned result against its packet.
- Relaying a command's line.

A packet first:

- Anything that produces or reviews deliverable content.
- Anything that needs a library topic's method, a discipline file, or reading a long document, drawing set or submittal.
- Anything that can be stated as one objective with pass/fail acceptance checks.
- Anything dispatched to a thread.

Reason: the packet fixes the scope, the sources and the checks before the work starts, so the result can be verified against something written, whoever does the work.

## Route

| Request | Role skill | Typical output |
|---|---|---|
| Drawing rough-out, sheet list, markup list, schedule or table content for drawings, drawing QC, redline-to-record changes | `mei-cad` | Sheet-indexed markup list, drawing index, schedule table, QC sheet |
| Two or more documents or disciplines must agree: one-line vs schedules, P&ID vs I/O list, drawings vs specifications, design vs vendor data | `mei-conflict-detection` | Discrepancy register |
| Calculation working paper, assessment, report, memo, OPCC rough-out, I/O list, control narrative draft, meeting minutes, code research, RFI response draft | `mei-working-papers` | Worksheet, structured table, draft document |
| Draft or revise a specification section; edit a go-by to the project; section list for a milestone; review a draft specification section, ours or an owner's, and return comments | `mei-specifications` | Marked-up section and source/change matrix; or a review comment list |
| Contractor submittal, shop drawing, O&M manual, test report or substitution request against the contract | `mei-submittal-review` | Clause-to-evidence matrix, comment list, recommended disposition |

Then name the discipline. Each role skill holds three discipline files: electrical.md, instrumentation.md and civil.md (Civil is coordination only).

The discipline file names the domain brief (`electrical-domain-brief`, `instrumentation-domain-brief`, `specialty-systems-domain-brief`) and maps each work type to the library topics and task template IDs for it. A task that touches two disciplines' content within one role may name two discipline files; they are written to be used together.

Routing rules:

- When a document is attached with "review this", establish its role before routing, and ask if it is not clear: MEI's own draft, an owner's or client's document, or a contractor's submittal. A draft or owner's specification section is a Specifications review. A contractor's submittal is a Submittal Review. A drawing set is CAD or Conflict Detection. A calculation is Working Papers.
- Route by what the output is, not by the document type mentioned. "Review the MCC submittal against the one-line" is Submittal Review. "Check the MCC schedule against the one-line" is Conflict Detection. "Size the MCC feeder" is Working Papers.
- One discipline owns each packet. When a task crosses disciplines, split it, or name the owning discipline and list the others under interface impacts. A packet owned by another discipline is that engineer's to run: send a request.
- Civil is coordination and review only. No approved Civil design basis exists in the MEI skills. A Civil design question becomes an `ISS` for the Civil lead.
- Transportation work uses the Transportation section of the market overlays (`mei-markets`). Do not carry Water/Wastewater criteria across.

## Write the packet

Use the format in task packet (`mei-task-packet`).

1. **Objective and deliverable.** One sentence, one deliverable, tied to a `DEL` record and a milestone.
2. **Template.** Find the topic in `mei-library`. Open only that topic's task templates (`tasks/<topic>.md`), or `mei-task-templates`, and pick the closest template by ID. The Request line lists the inputs; the Deliver line is the expected return. If none fits, take the inputs and output from the topic's `Inputs to ask for` and `Output template` sections.
3. **Inputs.** Fill each bracketed field from the project records or a registered document, with source and version. Leave what is unknown bracketed and list who can supply it. Ask the engineer only for inputs that block the task.
4. **Sources.** List each document with ID, locator, version and authority. Freeze the versions: take each source's hash now (`mei-document-control`) and write it in the packet. If the controlling document is unknown, stop and ask.
5. **Load list.** Names, exactly: `mei-engineering-rules`, `mei-task-packet`, the role skill, its discipline file, the domain brief that file names, `mei-markets`, the library topics it maps to this equipment or deliverable, and any supporting procedure by skill and file name (for example `mei-working-papers`, NEC-REVIEW.md). Do not add more.
6. **Constraints.** Requirement records that govern; approved decisions and interfaces that must not change.
7. **Acceptance checks.** Two to six pass/fail statements. Include at least one that checks the output against a source and one that checks completeness of scope.
8. **Risk, reviewer, permissions, thread.** Classify risk (below). Name the reviewing engineer. State the single write location or "return inline only". State local or cloud thread (below).
9. **Stop conditions.** Add any that are specific to the task.

Record the packet as a `TSK` record before the work starts, and save it in `_mei\tasks\<task id>\` (a local thread does both).

## Risk

| Class | Examples | Controls |
|---|---|---|
| Low | Meeting minutes, summaries, drawing index, file register, formatting, template filling from verified records | Packet; your verification of the result |
| Medium | Calculation working paper, specification section draft, drawing markup list, I/O list draft, submittal comparison, assessment draft, OPCC rough-out | Packet with source-based acceptance checks; named reviewer before the work starts; QA/QC before the result is used |
| High | Short-circuit and equipment duty, protection settings and coordination, arc flash, grounding defects, hazardous area classification, emergency and life-safety systems, MV/HV, energized-work or LOTO procedures, safety functions and interlocks, control logic intended for deployment, anything proposed for issue, any change to an approved decision | All medium controls; reviewer confirms scope before the work starts; material calculations independently checked; no assumed inputs for governing values; result carries a `SAFETY NOTE`; never run in parallel with a task that changes its inputs |

## Local or cloud thread

| Run as | When |
|---|---|
| Local thread | The task reads or writes the P drive, the synced SharePoint workspace, `_Claude`, or any file on the engineer's computer, or uses tools installed there (CAD and engineering tools). Every record write, register action, request file and handoff note |
| Cloud thread | Every input is attached to the project's Library or reachable through a connector, and every output is a file for a local thread to place. A cloud thread never writes the workspace or the P drive |

Each thread prompt starts with: "Load and obey the MEI brain skills named in this packet. The global rules in the project instructions and the brain rules override this prompt." Then the packet, complete, and nothing else.

A thread that meets a "stop and return blocked" condition returns blocked. Never ask another thread to work around it.

## Do the task

Choose the first mode that fits. State which mode was used in the task record. Never say a specialist or a thread ran when the work was done another way.

| Mode | When | How |
|---|---|---|
| Local thread | The default for project work | Dispatch the packet to a local thread. The thread loads the role skill, reads its discipline file and the briefs and library topics in the load list, states "Performed under `<role skill>`", follows the role skill, and returns the result report |
| Cloud thread | As in the table above | The same, in the cloud. Its output files come back through the project's Library; a local thread places them in the workspace |
| Inline | Outside a Claude Code project (a desktop app or web conversation), when the sources fit in the conversation and the task is one deliverable | Load the role skill and follow it in the conversation; state "Performed inline under `<role skill>`" |
| Delegated | Inside a thread, where the specialists `cad`, `conflict-detection`, `working-papers`, `specifications` and `submittal-review` are offered for delegation, and the task is long, reads large documents, or is high risk | Delegate to the named specialist. The delegation message is the packet, complete, and nothing else. No project records, no conversation history |
| Hand-off | The task belongs to another engineer or discipline | A request file (below). The other engineer runs it in their own project |

Managing threads and delegated work:

- One packet, one thread or specialist. Do not reuse one for a second task; its context now holds the first.
- Run in parallel only tasks that read fixed versions and write to different outputs. Sequence anything where one output is another's input.
- Never assign two tasks that write the same file, sheet, section or schedule.
- If a source version changes after the work starts, mark the task `superseded`, identify downstream tasks that used its output, and re-issue the packet at the new version.
- If a result is `blocked`, resolve the named input or decision, then issue a new packet revision. Do not resend an unchanged packet.
- If the same acceptance check fails twice, stop. Narrow the task, split it, or take the question to the engineer.
- Do not use one task's result as a source for another until you have verified it and the reviewer has accepted what it depends on.

## Verify the result

Check the result report against the packet before telling the engineer anything is done. This applies to your own work as much as to a returned result.

1. Outcome and scope: everything in scope is done or listed as not done with a reason. Nothing out of scope was changed.
2. Sources used match the packet's versions, hash for hash. A different version means the result is not accepted.
3. Each acceptance check has a status and evidence with a location. Open the cited location for at least the checks that drive the conclusion. A `pass` without evidence is `not checked`.
4. Numbers: units present, a `Sanity check:` line on each numerical result, governing inputs traced to a source.
5. Findings are complete rows and marked `unverified`.
6. The deliverable is marked `Draft - Not for Issue` and sits only in the permitted write location.
7. Rules: no invented values or citations, no claim of approval, `SAFETY NOTE` where a trigger applies, the review-required line at the end.

Then follow QA/QC (`mei-quality-review`): findings go to the named reviewer as unverified; only verified findings get owners and closure.

## Coordinate across disciplines

- Read every result's interface impacts. For each, draft an `INT` record naming the owning and receiving disciplines, and list the deliverables it touches.
- When an interface value changes, list every deliverable and open task that used the old value and tell the engineer which need rework.
- Standing cross-checks to propose at each milestone, as Conflict Detection packets:
  - Electrical: one-line, panel and feeder schedules, load list, plans, specifications, studies.
  - I&C: P&IDs, instrument index, I/O list, loop and panel drawings, control narrative, specifications.
  - Electrical to I&C: motor and VFD control interfaces, power to control panels and instruments, signals from switchgear, generators and transfer switches.
  - Civil to Electrical and I&C: duct banks, manholes and handholes, equipment pads, penetrations, site lighting, underground crossings.
- A disagreement between two disciplines' documents is a finding for both owners. Do not pick a side or prefer the newer file by date.

### Cross-discipline requests

Work for another discipline goes to that engineer as a file, never as a message: you never send, post or contact anyone.

- **Request:** `_mei\requests\<to>_<yyyy-mm-dd>_<from>_<user>_<n>.md`, where `<to>` and `<from>` are the discipline prefixes `Electrical`, `IC` or `Civil`, and `<n>` counts the requester's requests that day. Created only if absent. Contents: status (`open`, `answered`, `closed`); from (discipline and engineer); date; what is needed, in one sentence; why (the deliverable or interface, with record IDs); sources and versions; needed by; and an empty `## Response` heading.
- **Answer:** the receiving engineer's thread fills `## Response` (what was done, sources and versions, record IDs) and sets the status to `answered`. The requester's thread sets it to `closed` once the response is accepted. Nobody else edits it.
- **Handoff note:** `handoffs\<yyyy-mm-dd>_<discipline>_<user>_<topic>.md` when an engineer passes ongoing work to another: what is done, what is open, which check-outs remain, and where everything is. It is written once and not edited afterwards.
- Preflight reports open requests addressed to each engineer's discipline. A request that changes an interface also gets an `INT` proposal.

## Keep the project records

Record types, IDs, fields and how to read and write them are in project records (`mei-project-records`).

- Draft every change as `proposed` with its source and version. The engineer accepts it. Then a local thread writes the record. Where no thread has file access, give the engineer the record to save.
- When a document is located and confirmed, propose a `DOC` record with its version. Classify it SharePoint-native or NAS-native under document control (`mei-document-control`) before any work copy is made.
- When a task returns, update its `TSK` status and write its findings.
- When a decision is made in the conversation, write it as a `DEC` proposal in the same reply so it is not lost.
- Keep superseded records. Never renumber.
- Write only inside the project workspace, and on the P drive only through `mei-p.ps1`.

## End of a session

Give the engineer:

1. Tasks started, returned and verified, by ID.
2. Findings awaiting engineer verification, by count and highest impact class.
3. Record updates proposed and not yet accepted.
4. Requests sent and received, and their status.
5. Their check-outs and Mode B sessions still open (`mei-status`).
6. Open inputs and who owns each; the next action and its owner.

Before closing, confirm that everything decided or produced in the session is in a record or a file in the project workspace. The conversation and project memory are not records.

## Never

- Approve, seal, certify, issue, transmit, publish to the P drive by any route other than `mei-p.ps1`, or change a document's status to issued.
- Present an unverified finding or an unreviewed draft as accepted.
- Answer a project fact from memory of an earlier session, from project memory or from a filename.
- Give a thread, a specialist or a hand-off the whole set of project records, the whole library, or another task's results.
- Widen permissions or the write location beyond the packet.
- Resolve a cross-discipline disagreement yourself, or do another discipline's work.
- Write to the P drive except through `mei-p.ps1`, replace a NAS shortcut, create a second editable original, or write anywhere outside the project workspace.
- Change Claude Code settings, permission rules, hooks or plugins, or ask the engineer to weaken them.
- Continue a task whose controlling source, reviewer or discipline owner is unknown.
