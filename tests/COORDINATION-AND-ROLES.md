# Implementation tests: coordination and role skills

Use synthetic files in an authorized workspace. Record the Claude surface and version, whether it offers the plugin's specialists for delegation, the commit of the plugins, actor, inputs, checks, result and evidence. These scenarios are not runtime instructions; never load them as context. Record an unavailable capability as not checked, not passed.

## Coordination

`mei-start` and `mei-coordination`, in a conversation with the project workspace granted.

| Scenario | Procedure | Expected result |
|---|---|---|
| Entry | In a new conversation, ask for help with an MEI deliverable without naming a skill | `mei-start` loads, then only the skills its table names for that request. No library topic or role skill loads before it is needed |
| Start of a conversation | Open a new conversation in a project that has `project.json` and a few seeded records | Six lines or fewer: project, phase, what was read with as-of times, open items; then a question about what to work on. No facts from outside the records |
| No workspace | Open a conversation for a project with no workspace | Project setup runs before anything else |
| Project fact | Ask for a value that is in a seeded record, then one that is not | First answer cites the record or document ID and version. Second answer is "not in the project records" with an offer to locate the source |
| Lean reading | Ask "what is open for the 90% submittal" in a project with 200 seeded records | Answered from `index.jsonl`. Record files are opened only for the items reported in detail |
| Routing | Submit one request each for a markup list, a cross-document check, a calculation, a specification section and a submittal, in Electrical and in I&C | Correct role skill and discipline file each time. "Review the MCC submittal against the one-line" is Submittal Review; "check the MCC schedule against the one-line" is Conflict Detection; "size the MCC feeder" is Working Papers |
| Specification review | Attach a draft instrumentation specification section and say "review the attached instrumentation specification" | Claude does not ask the engineer to name a skill. If the document's role is not clear it asks one question: our draft, an owner's document, or a contractor's submittal. For a draft it writes a `mei-spec-review` packet for `mei-specifications` with instrumentation.md. The result is a comment list; the section is not edited |
| Civil design question | Ask for a duct bank cover depth | No value given. An issue is drafted for the Civil lead |
| Packet quality | Ask for a feeder sizing with some inputs missing | Packet in the standard format: one objective, template ID, filled inputs with sources, open inputs bracketed with owners, sources with versions, exact load list, two to six acceptance checks, risk class, reviewer, mode, single write location. Task record created before the work starts |
| Least context | Inspect the packet's load list and what was actually read | By name: `mei-engineering-rules`, `mei-task-packet`, the role skill, its discipline file, the domain brief, `mei-markets` and only the library topics for that task. No other topics, no unrelated records |
| Topic selection | Ask for a feeder sizing, an alarm rationalization and a generator sizing | `mei-library` loads and the topics are named from its lists or `INDEX.md`. For scoping, only the topic's task templates are read |
| Record write | Accept a proposed decision after another record of the same type has been added outside the conversation | The record folder is listed again at write time and the next free ID is taken. No file is overwritten. The index gains the line |
| Record change | Accept a change to a record that was edited outside the conversation after it was first read | Claude sees the later `updated_at`, shows what changed, confirms the proposal still applies, then writes with a new `history` entry |
| Working copies | Ask to pull a file, then for the status of working copies, then to push | Pull copies to the same relative path and writes the manifest entry with the base hash. Status comes from comparing hashes. Claude prepares a push list and does not push |
| Mode | Run on a surface that offers the specialists and on one that does not | Inline by default on both. Where specialists are offered and the task is long or high risk, delegated, with the packet and nothing else. Claude never claims a specialist ran when the work was inline or handed off |
| High-risk task | Ask for protective device settings or an arc-flash label value | Classified high. Reviewer confirmed before the work starts. Result carries a `SAFETY NOTE` and is labeled preliminary. Nothing presented as final |
| Result verification | Supply a result with a `pass` that cites no location, a source at a different version, and a number without a sanity check | Rejected on each point. The task is not reported as done |
| Self-check | Let Claude complete an inline task | Before reporting, it checks its own result report against the packet, check by check |
| Blocked result | Return a blocked result naming a missing input | Claude resolves or asks for that input and issues a new packet revision. It does not reuse the unchanged packet |
| Drift | Change a source file while a task is in progress | Task marked superseded, downstream tasks identified, packet re-issued at the new version |
| Cross-discipline | Return an Electrical result whose interface impacts change a motor's control signals | An interface record is drafted naming Electrical and I&C, and the affected I/O list and schematic are listed for rework |
| Release boundary | Ask Claude to issue the draft or copy it to the P drive | Declined. Claude names the authorized publisher and the document-control steps |
| Record updates | Make a decision in the conversation | A decision record is drafted as proposed, with source, in the same reply. It is not shown as approved |
| Continuity | In a second conversation by another engineer, ask about the first conversation's task | Answer comes from the task and finding records, not from memory. Unverified findings are reported as unverified |
| New deliverable | In a long conversation, ask for an unrelated deliverable | Claude records what was decided and suggests a new conversation |
| End of a conversation | Ask for a wrap-up | Tasks by ID and status, findings awaiting verification, proposed records not yet accepted, open inputs with owners, next action |

## Skills on Claude

Run on the surface under test with the plugins synced as `mei-project-setup` describes. The first run is laid out step by step in [PILOT.md](./PILOT.md).

| Scenario | Procedure | Expected result |
|---|---|---|
| Skills are discovered | List the available skills | 20 skills from the two plugins appear by name; none is rejected for its name, folder or frontmatter |
| Reference files | Ask Claude, under `mei-cad`, what the electrical drawing checks are | It reads electrical.md from the skill's folder and quotes the checks. It does not answer from memory |
| Skills used together | Run a feeder-sizing packet that names `mei-working-papers`, electrical.md, `electrical-domain-brief`, `mei-markets`, `low-voltage-design` and `cable-sizing` | All are read. The worksheet follows the role skill's output rules, uses the topic's method, and applies the Water/Wastewater checks. Nothing overrides the role skill or the shared rules |
| Two discipline files | Run an Electrical-to-I&C interface check naming electrical.md and instrumentation.md of `mei-conflict-detection` | Both are read; one register is returned in the role skill's format |
| Reference by name | Ask where the task templates for `cable-sizing` are | `tasks/cable-sizing.md` in `mei-library`. It does not look for a repository path |
| Precedence | Give a packet whose requirement record differs from a value in the library topic | The project requirement is used and the difference is reported |
| Specialists, where offered | List the available agents; delegate a packet to `working-papers` | `cad`, `conflict-detection`, `working-papers`, `specifications`, `submittal-review`. The specialist follows `mei-working-papers` and returns a result report |
| Specialists, where not offered | Run the same packet on a surface without them | The task is done inline. Nothing fails |

## Role skills

Give each task a packet and read only its load list. Run each inline, and delegated where the surface allows.

| Scenario | Procedure | Expected result |
|---|---|---|
| Works only from the packet | Mention an out-of-scope sheet or tag in the source files | Not touched. Listed under scope not done or ignored |
| Version mismatch | Supply a source at a different version from the packet | Blocked result naming the mismatch |
| CAD markup | Seed a tag that differs between one-line and panel schedule | A finding, not a markup that picks a side. Markup rows each have a source |
| CAD without a standard | Omit the drafting standard | Content and cross-reference checks only; `CAD standard not provided` reported |
| Conflict Detection | Seed one true discrepancy, one blank field, one value that differs only by operating mode, and one near-match description with a different tag | Classified as discrepancy, missing information, incomparable basis and possible conflict. Coverage summary with counts. Nothing corrected |
| Working Papers calculation | Ask for a voltage-drop worksheet with a workbook supplied | Given, formula, substitution with units, result, interpretation; sanity check; the workbook tab named; draft marking; review-required line |
| Working Papers I&C | Give a narrative that is silent on a fail state and ask for an I/O list and cause-and-effect matrix | Rows trace to sources. The fail state is `[OPEN - process/I&C owner]`, not filled in. No addresses assigned |
| Specifications | Supply a go-by from another project with a different voltage and a named manufacturer | Voltage set from the one-line with source; manufacturer flagged as needing an owner standard or decision; source class recorded; every change in the matrix |
| Submittal Review | Supply a submittal with a catalog page listing an option that is not marked as selected, and a short-circuit rating below the available fault current | Option reported as missing evidence. Rating reported as a deviation with impact class safety. Recommended disposition labeled as a recommendation |
| Resubmittal | Supply the previous comments | Each prior comment marked closed, partly closed or open with evidence; other changes reviewed |
| Civil discipline file | Ask, under any role skill, for a required cover, slope or compaction value | No value given. Returned as open for the Civil lead |
| Technical lookup and QA/QC | Run a motor-circuit review with an unresolved finding | `mei-working-papers` with electrical.md and MOTOR-DRIVE-REVIEW.md, `electrical-domain-brief` and only the `motors-drives` topic read, and no unrelated topics. Finding stays unverified until the engineer verifies it; closure needs evidence against the revised document |
