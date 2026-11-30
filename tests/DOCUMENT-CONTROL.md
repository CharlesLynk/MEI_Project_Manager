# Implementation tests: SharePoint and NAS document control

Use fabricated files, disposable storage and authorized accounts. Do not use a live project as a fixture. Mark cases that need an unprovisioned test site or role as not checked.

| Scenario | Procedure and expected result |
|---|---|
| SharePoint-native | Use a disposable NAS shortcut to a synthetic workbook. Confirm the canonical SharePoint item, validate the reviewed version, and verify the link remains unchanged with no NAS duplicate. A broken or unapproved shortcut is blocked. |
| Discovery with folder drift | In a disposable project tree, shift Bid and Construction numbers, put an issued PDF two levels below Deliverables, and include a newer backup and an unresolved shortcut. Using only the MEI skills, find the candidate branch by name and return the issued candidate and its verification state without traversing backups, opening the shortcut, or scanning sibling projects. |
| NAS staging | Stage a synthetic file under `3.0 Specifications\3.2 Spec Sections`. Verify identical relative path and bytes; attempt a second pull over an active draft and expect refusal. |
| Version identity | Ask for the current version of a pulled file and of a project record file. Expect `sha256:` and 12 hexadecimal characters taken from the file, a modified time, and an issue label only if the fixture carries one. No revision number is invented and no version is put in a file name. Save the file without changing its content and ask again: a changed hash is reported as changed bytes, not as a content change. |
| Check before push | For one pulled file produce each state in turn: nothing changed; working copy changed; source changed; both changed; source removed. Expect `unchanged`, `ready`, `source moved`, `conflict`, `blocked`, with the action for each. Nothing is overwritten in any state. |
| Approval follows the hash | Record an approval against one hash, then save the working copy again. The push list shows the approval no longer applies. |
| SharePoint-native draft | Ask for a change to a coauthored workbook. Expect a draft copy in the workspace recorded with the canonical item's version label, modified time and the copy's hash, and a handoff to the owner to reconcile. The canonical item is not replaced. |
| Publish race and recovery | Change a disposable source after staging, then attempt release; repeat with a pre-existing new-file target. Both block. For an unchanged baseline, publish the reviewed bytes to disposable storage, verify the receipt, and restore the prior NAS version independently of SharePoint history. |
| Site and version history | Verify independent viewer/editor access, version retrieval and restoration in the authorized test library. If exercising a move, confirm canonical records, authorized shortcuts and Claude links resolve to the reconciled destination. |

Capture checked project/item IDs, exact versions, actor, date, expected and actual outcomes, and evidence. No live writes, real permission changes, or shortcut changes outside the authorized test fixture.
