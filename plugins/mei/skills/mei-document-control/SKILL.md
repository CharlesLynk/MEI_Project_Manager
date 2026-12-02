---
name: mei-document-control
description: MEI document control - classify a file as SharePoint-native or NAS-native (P drive), identify a file version by its SHA-256 hash, work on P drive files through mei-p.ps1 only (Mode A copy-out with check-out, publish, reject and check-in; Mode B work in place with open, close and rollback), the check-out register, expiry, issue and release by people, the Mbroh file naming convention, record states, automation and script rules, and copy-and-verify migration. Use when a task locates, copies, names, versions, checks out, publishes, opens or migrates project files, or asks where a file should live or which version is current.
---
# Document control and project records

Runs in: local. A cloud thread may read this skill to plan work, but every step that touches the P drive or the workspace runs in a local thread.

## Classify first

Record deliverable ID, authority type, approved locator and revision, owner, and related shortcuts, work copies or issued copies. Unclear, conflicting or broken links go to the owner; never execute an unverified shortcut, repair it, or guess its target. Confirm targets through the approved interface and project profile.

- **SharePoint-native:** Coauthor the canonical item according to owner rules. Reconcile a separately authorized draft into that item explicitly. Preserve existing P-drive shortcuts; do not replace them with a file or create a competing original. Put an issued snapshot on the NAS only if separately designated.
- **NAS-native:** A file whose original is on the P drive. It is worked on only through `mei-p.ps1`, in the mode the mode table in `mei-config` gives it (Working on a P drive file, below). The work copy sits in the project workspace at the same relative path under `work\` (for example `work\3.0 Specifications\3.2 Spec Sections\...`). Do not mirror the whole project or sync the NAS itself. Reject path escapes, unexpected links and reparse points, and unsupported paths. Find the library's local path as `mei-config` describes; do not assume `%OneDrive%`. The workspace layout is in `mei-project-setup`.

## Version identity

A file's version is the SHA-256 hash of its bytes. Nobody maintains a revision counter for a working file, and a version is never written into a file name (`_v2`, `rev3`, `final`).

- Write a version as `sha256:` followed by the first 12 hexadecimal characters, lowercase, for example `sha256:3fa9c1d07b2e`. Register entries and records hold all 64 characters.
- Same hash means the same bytes. A different hash means the bytes changed. It does not prove the engineering content changed, because an Office or CAD save can rewrite metadata. Report it as changed, then compare the content.
- Wherever a skill, packet, record or report asks for the revision of a file, give this version. Add the modified time as read, and the human label when one exists.
- Human labels stay with people. The milestone (30%, 60%, 90%, 100%), the issue date, an addendum number, and the revision letter or number in a title block are assigned by the engineer or document controller when a document is issued. An issue record pairs the label with the hash of the exact bytes issued. Never invent, increment or infer a label.
- SharePoint-native item: SharePoint's version history is the version record. Give its version label and modified time. When working from a downloaded or synced copy, also give the hash of the copy that was read.
- Skills: the version is the Git commit of the plugins; the approved release is recorded in RELEASE.json (`mei-config`).

Taking a hash:

| Where | How |
|---|---|
| Local thread, file on the P drive or in the workspace | `Get-FileHash -Algorithm SHA256 -LiteralPath "<path>"` in PowerShell, or `certutil -hashfile "<path>" SHA256`. Inline command only. `mei-p.ps1` records the hashes of every file it copies |
| Cloud thread or a conversation with a code sandbox, file attached or read through a connector | `sha256sum "<path>"` on the copy. That identifies the copy, not the file on the P drive or SharePoint. Say so |
| Neither | Ask the engineer to run the command above and paste the value. Until then give the label or date and add `not hashed` |

Hashing reads the file; it does not open it in an application or change it. Hashing a cloud-only placeholder downloads it. A source with no hash, label or date is `version unknown` and cannot support a `pass`.

## Working on a P drive file

The P drive holds the deliverables and technical documents, for everyone, including people who do not use AI. Only files ready for a person go there. Its protection today is the file server's own locking: an application locks the file it has open, others get read-only, and a lock clears when its connection drops. Both modes keep that locking and add version history in SharePoint and an activity log.

Every write to the P drive goes through `mei-p.ps1`, run from the project workspace as `& "${CLAUDE_PLUGIN_ROOT}\scripts\mei-p.ps1" <verb> <arguments>`. Every verb that writes to P is a command skill the engineer types: `mei-checkout`, `mei-publish`, `mei-reject`, `mei-checkin`, `mei-open`, `mei-close`, `mei-rollback`, and `mei-status` to see what is open. Each prints one line. Relay that line and do not re-explain the procedure. Never run those verbs yourself: when the engineer asks you to check out, publish, reject, check in, open, close or roll back, tell them which command to type. You run only `status` (preflight), `release` (preflight), `log` and `expire` with the PowerShell tool, and relay the line the same way.

The mode of a file comes from the mode table in `mei-config`. Never choose it.

| | Mode A: copy-out (default) | Mode B: work in place |
|---|---|---|
| For | Stand-alone files Claude edits: .docx, .xlsx, .csv, .md, .txt, PDF markups | Files that only work at their P location or in their native tool: CAD drawings with xrefs, sheet sets, Revit, PLC and HMI projects under `5.4 Programming`, files with relative links |
| Edited by | Claude, on the work copy in SharePoint | The engineer, or Claude through CAD or engineering tools installed on the engineer's computer, on the P file |
| Lock | Read-only flag on the P file plus a register entry | The application's own lock (AutoCAD's `.dwl`), as today, plus a register entry |
| Version history | A SharePoint version of the work copy at every accepted publish | SharePoint versions of the work copy when the session opens and when it closes |
| Overwrite guard | Before publishing, the P file must match its fingerprint from check-out or the last publish | Before a rollback, the P file must match its fingerprint at close |

### Mode A: copy-out

1. **Check out** (`mei-checkout <file>`). The script refuses if the file is Mode B, already registered, read-only on P without a register entry, open in an application, too long a path for Windows or SharePoint, or if `work\<file>` already exists and differs from P. Otherwise it sets the P file read-only, creates the register entry (only if absent), copies the file to `work\<file>`, checks the two hashes match, and logs it.
2. **Edit** only the `work\` copy. Never edit the P file in Mode A. Do not rename the work copy. Intermediate saves stay in SharePoint's version history.
3. **Publish** (`mei-publish [file ...]`) only after the engineer accepts a change. With no file named, it publishes every file the engineer has checked out whose work copy differs from P. For each file the script requires the P file to still match its fingerprint, waits for OneDrive to upload the work copy, keeps the version being replaced, copies the work copy to P, checks the hash on P, sets read-only again and records the new fingerprint.
4. **Reject** (`mei-reject <file>`, typed by the engineer). If the change was not published, the work copy is restored from P. If the last publish is the one rejected and P still holds it, the version it replaced is put back on P and in the work copy. If P was changed outside the check-out (publish refuses), reject drops the unpublished change and takes P's new content as the work copy and fingerprint; this is how the engineer accepts the other change. The script waits for OneDrive before overwriting a work copy, so the rejected version stays in SharePoint's version history. Only one step back is kept; earlier versions are recovered from SharePoint version history by a person.
5. **Check in** (`mei-checkin [file ...]`) when the engineer is done: a final publish if the work copy still differs from P (typing the command is the engineer's acceptance), read-only cleared if P matches the fingerprint, the entry closed. The work copy stays in the workspace. To give up a check-out without publishing: `mei-reject`, then `mei-checkin`.

What a check-out means: one writer per P file. The read-only flag on P is a signal everyone on the share sees at once (Office opens the file read-only, another MEI check-out is refused); it does not stop reading or copying, and a person with write rights can clear it. The register entry tells MEI users who holds the file. The fingerprint check at publish is what makes it safe: a P file changed by anyone else is never overwritten. Keep check-outs short: check out, change, publish, check in.

### Mode B: work in place

1. **Open** (`mei-open <file> [xref ...]`) before any change to the P file. Name the xrefs the drawing lists; read them from the drawing through the installed CAD tool, or ask the engineer. The script refuses if the file is Mode A or already registered. Otherwise it creates the register entry, copies the file and the named xrefs to the same relative paths under `work\` and records their fingerprints. Nothing on P changes.
2. **Work** on the P file. The engineer edits it in its own application, or tells you what to change and you make the change through the CAD or engineering tools installed on this computer, exactly as directed. The application's lock protects the file. Make no Mode B edit outside an open session.
3. **Close** (`mei-close [file ...]`) when the work ends. The script keeps the opened snapshot, copies each P file over its `work\` path and records the closed fingerprints. SharePoint now holds the opened and closed states as two versions of one file.
4. **Rollback** (`mei-rollback <file>`, typed by the engineer to undo a closed session). The opened snapshot goes back to P, and to the work copy, only if every changed P file still matches its closed fingerprint and none is open in an application.

### Results to stop on

If the script reports that the file is held by someone else, that P changed since check-out or close, that a OneDrive conflict copy exists in the register, or any `ERROR`, stop and tell the engineer. Never retry around it, never edit the P file another way, never edit a register file by hand.

Before a session ends, tell the engineer which of their check-outs and Mode B sessions are still open (`mei-status`).

### The register

`_mei\checkouts\` in the project workspace, written only by `mei-p.ps1`. Its schema is in `mei-project-records` (`schemas/checkout.schema.json`).

- One file per open check-out or Mode B session, named by a 16-character key taken from the hash of the file's relative path, created only if absent. One owner per P file.
- `closed\` keeps the last closed entry of each file (needed for rollback); `expired\` keeps every expired entry; `prev\` keeps the one earlier version needed by reject and rollback.
- Each engineer's activity log is `_mei\activity\<user>@<computer>.csv`: one line per check-out, publish, reject, check-in, open, close, rollback, expiry and note. One file per person and computer, because OneDrive keeps two copies of a file changed on two computers at once instead of merging them.
- A file in `checkouts\` with a computer's name added is a OneDrive conflict copy. The script refuses that file's verbs and `mei-status` lists it. The engineers involved resolve it.

### Expiry

Locks on the network drive clear by themselves when a connection is lost; nobody overrides a live lock. The register behaves the same way:

- Idle time is counted in working days, Monday to Friday, from the entry's last activity: the owner's last verb on that entry, a save of the Mode A work copy, or a save of a Mode B file on P. A status run is not activity.
- From `checkout_stale_days` (`mei-config`) the entry is shown as stale to everyone; tell its owner to publish and check in, or reject and check in.
- At `checkout_expiry_days` the next run from anyone expires it, the owner's status run included; a run in which the owner acts on files does not expire the owner's own entries. For Mode A the script clears read-only only if the P file still matches its fingerprint, moves the entry to `expired\` and logs it. The work copy stays in SharePoint, so unpublished work is not lost. The owner is told once.
- If the owner checks the file out again and P has not changed since the expiry, the script keeps the work copy and its unpublished edits. If P has changed, it refuses; the owner compares the two and moves the work copy aside.
- A Mode B session holds no lock of its own beyond the application's. Its owner's next preflight (`mei-status start`) closes it with a snapshot; after `checkout_expiry_days` idle, anyone's next run does.
- An active check-out cannot be overridden by anyone.

### Edge cases

- **Why a file is read-only.** Nothing on P explains a Mode A read-only file, because nothing is added to P. `mei-status` and the project's status page list open check-outs.
- **Lock files.** Mode B leaves AutoCAD's `.dwl` files exactly as today. Mode A adds no lock files to P.
- **Sync wait.** A SharePoint version exists only once OneDrive has uploaded the file. So that every version put on P also exists in SharePoint's version history, the script waits for the work copy to show as synced before publishing, and before and after closing: at most `sync_wait_seconds` per run in all. A publish still pending is refused with nothing written; the engineer runs the command again. The script says so when it cannot confirm the upload.
- **Path length.** The script refuses a check-out or open whose work copy or P path is longer than Windows allows on that computer (it reads the setting and never changes it), or whose SharePoint path exceeds `sharepoint_path_limit`. For an Excel file over `excel_path_limit` it adds a note to shorten the folder names. Suggest short names and shallow folders; never suggest changing the Windows setting.
- **Script control.** If endpoint protection blocks `mei-p.ps1`, nothing can be written to P. Stop and tell the engineer; IT decides how the script is allowed. Never run its steps another way.
- **Coauthored files.** A SharePoint-native file is not checked out. The canonical item stays where it is. Work on a separately authorized draft copy in `drafts\`, recorded with the canonical item's version label, its modified time, and the hash of the copy taken. The owner reconciles the draft into the canonical item. If the canonical item's version label has changed since the copy was taken, the draft is stale: the owner reconciles before anything else.
- **New documents.** A new document is created in `drafts\`. When the engineer accepts it and names its P folder, copy it to `work\<P folder>\<file name>` and have the engineer run `mei-checkout` on that path: the script registers it as a new file. `mei-publish` then creates it on P, read-only to others until check-in. The P folder must already exist; the script creates no folders on P.

`_mei` is never copied to the P drive.

## Review, issue and release

Publishing to P puts an accepted working file where people expect it, as saving to the network drive does today. It is not an issue. Issue and release stay with people:

Verify the server-side item and revision; sync placeholders and stale local copies are not review evidence. Where relevant, verify workbook formulas, links, macros, document layout or drawing dependencies in the appropriate native tool without running unapproved embedded code. Use **Free up space**, not **Delete**, to evict a synced local file after synchronization; deletion can propagate.

Only the authorized human publisher issues the exact approved candidate. Verify the candidate, destination, baseline and recoverable prior revision; stop on drift, lock, unavailable NAS, unverifiable state or an unexpected file at a create-new target. Verify written content. Record deliverable ID, candidate, destination, old/new revisions, approval, publisher, timestamp and recovery reference. On partial failure mark not issued and hand recovery to document control. Do not change permissions, shortcuts, issue records, delete files or run unattended transfers as part of a task.

- **Approval follows the hash.** A reviewer's approval names one hash. Any later save is a different hash and needs approval again.
- **Recovery of a replaced version.** Each accepted publish is a SharePoint version of the work copy, and `prev\` holds the version the last publish replaced. SharePoint version history is the record of every published version; an issued package keeps its own recovery under the publisher's procedure.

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

`mei-p.ps1` is the one script approved for project locations. It is part of the `mei` plugin, reviewed in the repository, and tested on scratch folders before release. No other script is run against the P drive or the workspace.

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
