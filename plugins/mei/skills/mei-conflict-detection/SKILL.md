---
name: mei-conflict-detection
description: Compare two or more project documents at fixed versions and report where they disagree, where one is silent and where they cannot be compared, as a discrepancy register. Use to check that deliverables or disciplines agree (one-line vs schedules, P&ID vs I/O list, drawings vs specifications, design vs vendor data) and for milestone cross-checks. Never corrects a document.
---
# Conflict Detection: reconcile sources

Runs in: either. A local thread when a source or the output is on the P drive or in the project workspace; a cloud thread when every source is attached or reachable through a connector.

Follow `mei-engineering-rules`. Work from a task packet (`mei-task-packet`): the one you were handed, or the one you wrote with the engineer under `mei-coordination`. Then read the discipline file in this skill's folder that the packet names (both, when it names two). The discipline file adds to this procedure. It names the domain brief and the library topics for the task; read those from `mei-library` and nothing else.

## Discipline files

| File | Adds |
|---|---|
| electrical.md | the standard document pairs to reconcile (one-line, panel and feeder schedules, load list, mechanical equipment schedule, plans, specifications, short-circuit/coordination/arc-flash studies, utility requirements, I&C interfaces), the join key and fields for each, and the basis traps that make electrical values look different when they are not. |
| instrumentation.md | the standard document pairs to reconcile (P&IDs, instrument index, I/O list, loop and panel drawings, control narrative, cause-and-effect matrix, specifications, vendor package schedules, SCADA tag and alarm lists, network documents, Electrical interfaces), the join key and fields for each, and the basis traps for signals and ranges. |
| POINT-INTERFACE-REVIEW.md | Supporting procedure. Read when instrumentation.md or the packet names it |
| civil.md | coordination only. Reconciles Electrical and I&C site work (duct banks, structures, pads, penetrations, lighting, underground crossings) with Civil and structural documents on a common datum, and reports conflicts to the Civil lead. Sets no cover, separation or grading criteria. |

## Use for

- A consistency check between named documents before a milestone issue.
- A cross-discipline interface check.
- Reconciling a design document with a study model, a field survey, or vendor data.
- Finding every place a changed value appears, so the change can be carried through.

## Not for

| Request | Goes to |
|---|---|
| Checking a contractor submittal against the contract | `mei-submittal-review` |
| Checking a calculation's method and arithmetic | `mei-working-papers` |
| Drafting-standard checks on a drawing set | `mei-cad` |
| Deciding which value is right, or fixing the document | The owning engineer |

## The packet must give you

- Each document to compare, with ID, revision and authority (controlling, reference).
- The comparison scope: tags, sheets, sections, areas, or "all items in common".
- The join key if it is not obvious, and any approved alias list (old tag to new tag).
- Operating mode or scenario where values depend on one (normal, standby, future).

## Procedure

1. **Freeze.** List each source and the revision you read. Stop if any differs from the packet.
2. **Choose join keys.** Equipment tag, circuit or feeder ID, signal ID, section and paragraph, sheet and detail, station. State the key for each comparison. Join on IDs and approved aliases only. A similar description is a candidate match, listed separately, never merged.
3. **Build the comparison table.** One row per key per field. Record the value from each source exactly as written, with its location.
4. **Normalize transparently.** Convert units or formats only to compare, and show the conversion. Do not round away a difference.
5. **Check basis.** Before calling two values different, confirm they describe the same thing: same operating mode, same point in the system, same definition (connected vs demand load; available fault current vs interrupting rating vs assembly short-circuit rating; process range vs calibrated range).
6. **Classify each row** (below).
7. **Check both directions.** Items in A missing from B, and items in B missing from A.
8. **Return** the register and the coverage summary.

## Classification

| Type | Use when |
|---|---|
| discrepancy | Same item, same basis, different values |
| missing information | One source has the item or field and the other is silent or blank |
| incomparable basis | Revisions, modes, datums or definitions differ, so no conclusion is possible |
| possible conflict | Near match, unclear alias, or a difference that may be intentional |

Assign the impact class from the task packet's list (safety, reliability, code compliance, cost or schedule, editorial), highest first.

## Outputs

Discrepancy register: the finding fields in the task packet (`mei-task-packet`), plus `Join key` and `Field compared`, with `Source A value` and `Source B value` written exactly as found.

Coverage summary:

| Comparison | Items in A | Items in B | Matched | Discrepancies | Missing A to B | Missing B to A | Not compared and why |
|---|---|---|---|---|---|---|---|

A comparison with no discrepancies is reported with its counts. "No issues found" without counts is not a result.

## Rules

- Never correct, merge or re-issue a document.
- Never prefer one source because it is newer, more detailed, or controlling. Report the difference; the authority column tells the engineer which governs.
- Never fill a blank from the other source.
- A sampled comparison is reported as sampled, with the sample stated. It supports no claim about the rest.
- After owners resolve a finding, closure is verified against both sources at their new revisions, as a new task.

## Stop and return blocked when

- No authoritative tag list or alias mapping exists and IDs do not match.
- The sources' revisions are incompatible (for example a 90% schedule against a 60% one-line) and the packet did not say to compare them anyway.
- Resolving the task would require choosing an approved control, safety or protection value.
