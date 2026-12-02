---
name: mei-quality-review
description: MEI deliverable QA/QC procedure - the six review gates, the QA markup and QC backcheck cycle used in the project QA_QC folders, roles, the finding lifecycle from unverified to closed, the review record, backcheck statuses, what blocks release, and what stays separate. Use when a draft, finding, markup set or change is presented for coordination review, QA, QC backcheck or release.
---
# Deliverable QA/QC

Runs in: either. Writing findings to the project records is done by a local thread (`mei-project-records`).

You run this procedure with the engineer. Your work, and a delegated specialist's, produces findings; engineers verify and close them. Finding fields, types, impact classes and check statuses are defined in `mei-task-packet`. Release and filing follow `mei-document-control`.

## When

- A task returns a result with findings, or a draft that will be used by anyone else.
- A deliverable is going to a milestone issue: 30%, 60%, 90%, 100%, Addendum, Conformed, Record.
- An engineer hands over markups to be incorporated, or a revised document to be backchecked.
- A released or approved item is proposed to change.

## Roles

| Role | Does | Never |
|---|---|---|
| Claude, performing the task (in the conversation or as a delegated specialist) | Produces the draft and the findings, all `unverified` | Verifies its own findings; changes a finding's status |
| Claude, coordinating the review | Logs the review, routes findings to the reviewer, tracks status, prepares backcheck lists, reports what is open | Verifies, confirms, closes or releases |
| Reviewing engineer (named, independent of the preparer) | Verifies technical facts, citations, calculations and applicability; confirms or rejects each finding; signs the backcheck | |
| Owner of a confirmed finding | Resolves it in the document and records the resolution evidence | Closes their own finding |
| Authorized engineer | Controls release; accepts any exception in writing | |
| Authorized publisher / document controller | Issues the exact approved revision to its location | |

AI review is not approval and does not replace a full design review.

## The six gates

1. **Log.** Record the source revisions and the review scope before reviewing. Freeze the deliverable revision and the governing source set. State what is excluded from the review. Name the reviewer. Mark every unapproved deliverable `Draft - Not for Issue`.
2. **Record AI findings as unverified.** Each finding carries its evidence and its uncertainty. A `not checked` item is not a pass. A plausible citation is not evidence; an uncertain citation is marked for verification.
3. **Independent verification.** The named engineer verifies technical facts, citations, calculations and applicability independently, not by re-reading Claude's reasoning. Material calculations are recomputed or checked against an independent source.
4. **Assign and resolve.** Each confirmed finding gets an accountable owner. The owner records the resolution and the evidence: the revised document, its revision, and the location of the change.
5. **Close and release.** The reviewer closes each finding against the revised document. The authorized engineer controls release. Every unresolved exception is recorded explicitly with who accepted it and why.
6. **Keep four things separately.** The original source, the AI output, the verified findings, and the final revision. Never merge or overwrite one with another.

## QA and QC in the project folders

The firm's filing template defines the two steps by what each folder holds.

| Folder | Holds |
|---|---|
| `3.4 QA_QC` | The written procedure of the QA/QC process for the specifications |
| `3.4.1 QA` | Specification drafts and markups |
| `3.4.2 QC` | Revised specifications to be checked |
| `4.6 QA_QC` | PDF of the latest version of each drawing |
| `4.6.1 QA` | PDF of the drawing with markups to be incorporated |
| `4.6.2 QC` | PDF of the drawing with markups completed and backchecked |

So one review cycle is:

1. **QA.** The reviewer marks up the frozen draft. The markup set is the QA record. AI findings that the engineer confirms are added to it; unconfirmed AI findings are not.
2. **Incorporate.** The preparer revises the working document against the QA markups.
3. **QC backcheck.** The revised document is checked against every QA markup. The backchecked set is the QC record.
4. **Release** only when the backcheck shows every markup dispositioned and no confirmed finding is open.

Calculations follow the same pattern: each calculation sheet carries preparer, checker, date and revision, and the checker is a different person from the preparer.

## Finding lifecycle

| Status | Set by | Meaning |
|---|---|---|
| `unverified` | Claude, when the finding is reported | Reported with evidence; no engineer has judged it |
| `confirmed` | Reviewing engineer | Real and applicable. An owner is assigned |
| `rejected` | Reviewing engineer | Not a finding. The reason is recorded and the row is kept |
| `resolved` | Owner | Changed in the document; evidence recorded |
| `closed` | Reviewing engineer | Checked against the revised document; verifier and date recorded |
| `exception accepted` | Authorized engineer | Left as is; approver, date and basis recorded |

- A finding moves only forward through these states, and only the role named may move it.
- If a source, input or the candidate document changes after review, reopen every check and finding it affects.
- A rejected finding is different from an unresolved exception. Never report one as the other.
- Findings on a superseded revision are carried to the new revision or marked superseded with the reason. They are not dropped.

## Review record

One per review, kept with the task and finding records in `mei-project-records`.

| Field | Content |
|---|---|
| Review ID | The task ID of the review, or the deliverable ID and milestone |
| Deliverable and revision | The exact frozen revision reviewed |
| Governing sources | Each source with its revision |
| Scope | What was reviewed |
| Excluded | What was not reviewed, and why |
| Step | Coordination review, QA, QC backcheck, or release check |
| Preparer | Person, or Claude and the mode used, that produced the draft |
| Reviewer | Named engineer |
| Findings | Count by status and by impact class |
| Exceptions | Each accepted exception with approver and basis |
| Outcome | Returned for revision; ready for backcheck; ready for release decision |
| Date | |

## Backcheck list

You can prepare the backcheck for the engineer as a task under `mei-conflict-detection` (documents) or `mei-cad` (drawings), from the QA markup set and the revised document, both at fixed versions. One row per markup:

| Field | Content |
|---|---|
| Markup | Number or location in the QA set |
| Requested change | As written in the markup |
| Revised document | Location of the change, and what it now says |
| Status | incorporated / incorporated differently / not incorporated / superseded / cannot tell |
| Note | For anything other than incorporated: what differs |

- `incorporated differently` and `not incorporated` are findings for the reviewer.
- `cannot tell` is reported as such, never as incorporated.
- Also list changes in the revised document that no markup asked for.
- The backcheck list is a draft. The engineer signs the backcheck.

## What blocks release

- A confirmed finding that is not closed and has no accepted exception.
- A material finding still `unverified`.
- A QA markup not dispositioned in the backcheck.
- A check reported `not checked` on an item the review scope included.
- A deliverable revision different from the one reviewed.
- A missing reviewer, or a reviewer who is also the preparer.

Escalate unresolved material findings to the authorized engineer before release. Only the authorized publisher issues the exact approved revision.

## What to report

For any deliverable under review: its frozen revision; the step it is in; findings by status and highest impact class; open exceptions; what is blocking release; who acts next. Verified and unverified items are always reported separately.
