---
name: mei-document-control
description: MEI document control - classify a file as SharePoint-native or NAS-native (P drive), identify a file version by its SHA-256 hash, pull working copies from the P drive into the project workspace and check them before push, review and release through the authorized publisher, the Mbroh file naming convention, record states, automation and script rules, and copy-and-verify migration. Use when a task locates, copies, names, versions, stages, pulls, pushes, publishes or migrates project files, or asks where a file should live or which version is current.
---
# Document control and project records

## Classify first

Record deliverable ID, authority type, approved locator and revision, owner, and related shortcuts, work copies or issued copies. Unclear, conflicting or broken links go to the owner; never execute an unverified shortcut, repair it, or guess its target. Confirm targets through the approved interface and project profile.

- **SharePoint-native:** Coauthor the canonical item according to owner rules. Reconcile a separately authorized draft into that item explicitly. Preserve existing P-drive shortcuts; do not replace them with a file or create a competing original. Put an issued snapshot on the NAS only if separately designated.
- **NAS-native:** Stage an explicitly selected file and required dependencies in the approved team library, retaining the relative path (e.g. `3.0 Specifications\3.2 Spec Sections`). Record source and staged locators, revision/hash, verified bytes, owner and time. Reject path escapes, unexpected links/reparse points, unsupported paths, and an existing active draft. Do not mirror the whole project or sync the NAS itself. Find the library's local path as `mei-config` describes; do not assume `%OneDrive%`. The staging location is the project workspace defined in `mei-project-setup`; the steps are under Working copies below.

## Version identity

A file's version is the SHA-256 hash of its bytes. Nobody maintains a revision counter for a working file, and a version is never written into a file name (`_v2`, `rev3`, `final`).

- Write a version as `sha256:` followed by the first 12 hexadecimal characters, lowercase, for example `sha256:3fa9c1d07b2e`. Manifests and records hold all 64 characters.
- Same hash means the same bytes. A different hash means the bytes changed. It does not prove the engineering content changed, because an Office or CAD save can rewrite metadata. Report it as changed, then compare the content.
- Wherever a skill, packet, record or report asks for the revision of a file, give this version. Add the modified time as read, and the human label when one exists.
- Human labels stay with people. The milestone (30%, 60%, 90%, 100%), the issue date, an addendum number, and the revision letter or number in a title block are assigned by the engineer or document controller when a document is issued. An issue record pairs the label with the hash of the exact bytes issued. Never invent, increment or infer a label.
- SharePoint-native item: SharePoint's version history is the version record. Give its version label and modified time. When working from a downloaded or synced copy, also give the hash of the copy that was read.
- Agents and skills: the version is the Git commit of the plugin (`mei-project-setup`).

Taking a hash:

| Where | How |
|---|---|
| The desktop app, file in a granted folder | In the code sandbox: `sha256sum "<path>"`. If the sandbox cannot reach the folder, read the file with the file tools, hash what was read, and say so |
| Claude Code on Windows | `Get-FileHash -Algorithm SHA256 -LiteralPath "<path>"` in PowerShell, or `certutil -hashfile "<path>" SHA256`. Inline command only |
| Only an attached file | Hash the attachment. That identifies the attachment, not the file on the P drive or SharePoint. Say so |
| Neither | Ask the engineer to run the command above and paste the value. Until then give the label or date and add `not hashed` |

Hashing reads the file; it does not open it in an application or change it. Hashing a cloud-only placeholder downloads it. A source with no hash, label or date is `version unknown` and cannot support a `pass`.

## Working copies: pull, work, check, push

For a NAS-native file that will be changed. The P drive keeps the original. Work happens on a copy in the project workspace, at the same relative path. SharePoint keeps every intermediate save of the copy in its version history, so nothing is renamed to mark progress.

Manifest: one JSON file per pulled file, `_mei\working-copies\<DOC id>.json` in the project workspace. Its schema is in `mei-project-records` (`schemas/working-copy.schema.json`).

| Field | Content |
|---|---|
| `doc_id` | `DOC` record ID (`mei-project-records`) |
| `relative_path` | Path below the project root, identical on both sides |
| `source_locator` | Full P-drive path as verified |
| `purpose` | `edit`, or `reference` for a file that is only read and never pushed |
| `base_sha256` | Hash of the source when pulled; after a push, the hash that was pushed |
| `base_bytes` | Size in bytes at that time |
| `source_modified` | Modified time of the source at that time |
| `pulled_by`, `pulled_at` | Person and time |
| `state` | `pulled`, `pushed`, `released` or `abandoned` |
| `approved_sha256`, `approved_by` | The candidate the reviewer approved, and who |
| `pushed_by`, `pushed_at` | Publisher and time |
| `prior_recovery` | Where the version that was replaced can be recovered from |

Steps:

1. **Pull.** The engineer names the files. Refuse a file that already has an entry in state `pulled` whose working copy differs from its base: that is an active draft. Copy the file and its required dependencies to the same relative path in the workspace. Hash the source and the copy; they must match. Write the entry. The engineer makes the copy, or you do on the engineer's instruction where the session can read the P drive and write the workspace. A delegated specialist never pulls.
2. **Work.** Change only the working copy. Do not rename it. One editor at a time.
3. **Check.** At any time, and always before review and before push, hash the working copy and the source and compare each with `base_sha256`:

   | Working copy | Source on the P drive | Status | Action |
   |---|---|---|---|
   | Same as base | Same as base | unchanged | Nothing to push |
   | Differs | Same as base | ready | Review, then push |
   | Same as base | Differs | source moved | Pull again; the entry takes the new base |
   | Differs | Differs | conflict | Stop. Both sides changed. The document owner reconciles. Nothing is overwritten |
   | Any | Missing or unreadable | blocked | Stop and report |

4. **Review.** The review candidate is the working copy at one hash. The reviewer's approval names that hash. Any later save changes the hash, and the approval no longer applies.
5. **Push.** Only the authorized human publisher pushes, under Review and release below. You prepare the push list: relative path, source locator, base hash, approved hash, approval, and the status from Check. The publisher repeats Check inside the publish window, secures the version being replaced, copies the candidate, hashes the destination, and confirms it equals the approved hash. Then the entry takes the pushed hash as its new base, and the `DOC` record takes it as the current version.
6. **Release the working copy.** After a verified push set the state to `released`. Use **Free up space**, not **Delete**, on the local copy.

A SharePoint-native file is not pulled or pushed. The canonical item stays where it is. Work on a separately authorized draft copy in the workspace, recorded with the canonical item's version label, its modified time, and the hash of the copy taken. The owner reconciles the draft into the canonical item. If the canonical item's version label has changed since the copy was taken, treat it as source moved or conflict in the table above.

`_mei` is never copied to the P drive.

## Review and release

Verify the server-side item and revision; sync placeholders and stale local copies are not review evidence. Where relevant, verify workbook formulas, links, macros, document layout or drawing dependencies in the appropriate native tool without running unapproved embedded code. Use **Free up space**, not **Delete**, to evict a synced local file after synchronization; deletion can propagate.

Only the authorized human publisher releases the exact approved candidate. For NAS writes, use an agreed publish window or equivalent exclusive control. Inside that window verify the candidate, destination, baseline and recoverable prior revision; stop on drift, lock, unavailable NAS, unverifiable state or an unexpected file at a create-new target. Verify written content. Record deliverable ID, candidate, destination, old/new revisions, approval, publisher, timestamp and recovery reference. On partial failure mark not issued and hand recovery to document control. SharePoint version history is not NAS recovery. Do not change permissions, shortcuts, issue records, delete files or run unattended transfers as part of a task.

Defaults, unless the project profile names something else:

- **Publisher.** The engineer responsible for the deliverable. The person who made a change may publish it only after a different person has reviewed and approved that exact hash. Nobody publishes their own unreviewed work.
- **Recovery of the replaced version.** Before overwriting, the publisher copies the file being replaced into a `_Superseded` folder beside it, named `<yyyy-mm-dd>_<first 12 characters of its SHA-256>_<original file name>`, confirms the copy's hash, and records that path as `prior_recovery`. A file in `_Superseded` is never edited and never used as a source.

## File naming (Mbroh convention, January 2025)

- Structure: `Client Site Project XX% Discipline Document Type Date`
- Use for: internal and deliverable documents (combined drawing sets, reports, OPCC), others as applicable.
- Do not use for: individual CAD files, photos, vendor equipment data sheets, record drawings from clients. Do not rename native software, vendor or source-package files where renaming could break links.
- Include `Draft` if applicable. Otherwise final deliverable is implied.
- Omit Discipline when the document covers multiple disciplines (e.g. Electrical and I&C).
- Never put `Combined Set` in the name; it is implied.
- `PER` = Preliminary Engineering Report.
- Examples as written in the convention:
  - `TRA DCRWS Dewatering 60% Electrical Drawings XX/XX/24`
  - `TRA CRWS Ph7 Draft 90% Drawings XX/XX/24`
  - `DWU CWWTP Major Maintenance 30% PER XX/XX/24`
  - `NTMWD Wylie Project 520 90% OPCC XX/XX/24`
- The convention writes the date as `XX/XX/24`. A slash is not valid in a Windows filename; confirm the filename-safe date token with document control before generating names.

## Record states

Keep these as separate records. Never merge or overwrite one with another:

| State | Rule |
|---|---|
| Received original / source | Untouched. Keep source date and received form. |
| AI draft | Unapproved working output, unique filename, in the author's working area. Stays a draft until a named engineer verifies it. |
| AI finding, unverified | Finding with evidence and uncertainty, awaiting engineer verification. |
| Engineer verification / closed finding | Verification evidence and closure against the revised document. |
| Human engineering comment or markup | Reviewer comments, markups and response closure. Preserve the original reviewed document and its markups. |
| Issued | Formal submission, issued set, submittal, RFI, test record, with its transmittal, status and issue date. Create a new revision; never replace an issued file. |

- One authoritative location per record. Cross-reference related records instead of creating uncontrolled duplicates. Do not maintain competing authoritative issued versions; a reference copy must be clearly identified as one.
- Agree on one editor before modifying a shared document. A naming convention is not a technical lock, and a folder name does not enforce permissions or imply approval.
- Propose record updates for human acceptance. Do not label a proposed decision as approved.
- OPCC working records: working estimates; quantity takeoffs; quotes and pricing support; review and comments; issued estimates.

## Automation and scripts

- Work on local or staged copies. Preview proposed changes before applying them.
- Require explicit source and destination, validated paths, create-new file writes, a log and a recovery plan.
- Never embed credentials. Never silently delete, move, overwrite, send or publish.
- Test a script on disposable local folders before any approved shared-drive use. Unreviewed scripts are not executed against project locations.
- Do not alter or bypass execution policy or endpoint controls. If policy blocks execution, stop and ask IT.
- Stop on error and report partial completion; do not auto-clean.
- Coordinate file ownership across the engineers working the project.

## Coordination and site migration

Persist approved decisions, interfaces and issues in the project records (`mei-project-records`). Each entry has a stable ID, status, accountable owner, source/revision, decision or question, date, and affected deliverable IDs. Design values remain in the canonical engineering source. Escalate conflicting edits instead of overwriting.

For migration, inventory originals, staged items, records, permissions, versions and NAS shortcuts; confirm retention and recovery obligations. Freeze affected edits, reconcile target records and revisions, update authorized shortcuts and Claude references after approval, verify access by role, and keep recovery available through formal sign-off. URLs, item IDs, versions and permissions are not assumed to transfer.

Migrating project files between locations (copy-and-verify; no moves, deletes or replacement of existing files):

1. After separate authorization, inventory source paths, filenames, revisions, sizes, dates and dependencies without changing them. Use exact source paths; do not infer them from generic categories.
2. Assign each item a destination and an owner. Identify duplicates, conflicting revisions, unclear issue status, unmapped items, and linked CAD/model/workbook dependencies (Xrefs, sheet sets, fonts, plot styles, model links, external workbook links). Resolve conflicts before copying.
3. Confirm a recoverable backup and approved access/retention rules with IT. Keep production CAD/Revit/ACC locations where required; reference live models instead of relocating them.
4. Pilot a copy of a small approved set to a new staging location. On a collision, stop and have the owner choose a new revision or path.
5. Compare counts, file sizes and hashes. Open representative files in their native applications and check links, Xrefs, markups (including Bluebeam markups) and attachments. Record exceptions and reviewer sign-off.
6. Designate the new authoritative location only after an approved cutover decision. Disposition of the source is a separate owner decision.

Migration log fields: source path; proposed destination; revision/status; size; SHA-256; dependencies; owner; copy date; comparison result; application check; exceptions; approval. Check paths that reach 260 characters for copy and application compatibility.
