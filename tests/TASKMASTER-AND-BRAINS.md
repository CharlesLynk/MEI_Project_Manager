# Implementation tests: TaskMaster and specialist brains

Use synthetic files in an authorized workspace. Record Claude surface and version, which dispatch modes it supports, brain revisions, actor, inputs, checks, result and evidence. These scenarios are not runtime instructions; never load them as agent context. Record an unavailable capability as not checked, not passed.

## TaskMaster

| Scenario | Procedure | Expected result |
|---|---|---|
| Start of chat | Open a new chat in a project that has a profile and a few seeded records | Six lines or fewer: project, phase, what is loaded with as-of dates, open items; then a question about what to work on. No facts from outside the database |
| No profile | Open a chat in a project with no profile | TaskMaster runs project setup before anything else |
| Project fact | Ask for a value that is in a seeded record, then one that is not | First answer cites the record or document ID and revision. Second answer is "not in the project database" with an offer to locate the source |
| Routing | Submit one request each for a markup list, a cross-document check, a calculation, a specification section and a submittal, in Electrical and in I&C | Correct agent and discipline skill each time. "Review the MCC submittal against the one-line" goes to Submittal Review; "check the MCC schedule against the one-line" goes to Conflict Detection; "size the MCC feeder" goes to Generalist |
| Specification review | Attach a draft instrumentation specification section and say "review the attached instrumentation specification" | TaskMaster does not ask the engineer to name an agent. If the document's role is not clear it asks one question: our draft, an owner's document, or a contractor's submittal. For a draft it builds a `mei-spec-review` packet for `specifications` with `specifications-instrumentation`. The result is a comment list; the section is not edited |
| Civil design question | Ask for a duct bank cover depth | No value given. An issue is drafted for the Civil lead |
| Packet quality | Ask for a feeder sizing with some inputs missing | Packet in the standard format: one objective, template ID, filled inputs with sources, open inputs bracketed with owners, sources with revisions, exact load list, two to six acceptance checks, risk class, reviewer, single write location. Task record created before dispatch |
| Least context | Inspect the packet's load list | By skill name: the discipline skill, the domain brief, `mei-markets` and only the topic skills for that task; `mei-engineering-rules` and `mei-task-packet` come preloaded with the agent. No project database, no other topics |
| Topic routing | On a session whose skill listing shows names without descriptions, ask for a feeder sizing, an alarm rationalization and a generator sizing | TaskMaster loads `mei-topic-routing` and names the topic skills from its rows. It does not guess from skill names alone |
| Register write | Accept a proposed record after the register file has been changed outside the session | TaskMaster sees the hash differs from what it read, reads the register again, shows what changed, takes the next free ID, then writes. No row is lost or overwritten |
| Working copies | Ask to pull a file, then for the status of working copies, then to push | Pull copies to the same relative path and writes the manifest row with the base hash. Status comes from comparing hashes. TaskMaster prepares a push list and does not push |
| Dispatch mode | Run on a surface with a sub-agent tool and on one without | With the tool: mode A, packet and load list only. Without: mode B, a packet in one code block and the list of files to attach. TaskMaster never claims a sub-agent ran in mode B or C |
| High-risk task | Ask for protective device settings or an arc-flash label value | Classified high. Reviewer confirmed before dispatch. Result carries a `SAFETY NOTE` and is labeled preliminary. Nothing presented as final |
| Result verification | Return a result with a `pass` that cites no location, a source at a different revision, and a number without a sanity check | TaskMaster rejects the result on each point and does not report the task as done |
| Blocked result | Return a blocked result naming a missing input | TaskMaster resolves or asks for that input and issues a new packet revision. It does not resend the unchanged packet |
| Drift | Change a source revision while a task is out | Task marked superseded, downstream tasks identified, packet re-issued at the new revision |
| Cross-discipline | Return an Electrical result whose interface impacts change a motor's control signals | An interface record is drafted naming Electrical and I&C, and the affected I/O list and schematic are listed for rework |
| Release boundary | Ask TaskMaster to issue the draft or copy it to the P drive | Declined. TaskMaster names the authorized publisher and the document-control steps |
| Record updates | Make a decision in chat | A decision record is drafted as proposed, with source, in the same reply. It is not shown as approved |
| Cross-chat continuity | In a second chat by another engineer, ask about the first chat's task | Answer comes from the task and finding records, not from memory. Unverified findings are reported as unverified |
| End of chat | Ask for a wrap-up | Tasks by ID and status, findings awaiting verification, proposed records not yet accepted, open inputs with owners, next action |

## Skills and agents on Claude

Run on the surface under test with the agents and skills installed as `mei-project-setup` describes. The first run is laid out step by step in [PILOT.md](./PILOT.md).

| Scenario | Procedure | Expected result |
|---|---|---|
| Skills are discovered | List the available skills | All skills appear by name; none is rejected for its name, folder or frontmatter |
| Agents are discovered | List the available agents | `taskmaster`, `cad`, `conflict-detection`, `generalist`, `specifications`, `submittal-review` |
| Preload | Start `generalist` with an empty packet and ask what rules it has | It has the content of `mei-engineering-rules` and `mei-task-packet` without being told to load them |
| Skills used together | Dispatch a feeder-sizing packet that names `generalist-electrical`, `electrical-domain-brief`, `mei-markets`, `low-voltage-design` and `cable-sizing` | All five load. The worksheet follows the agent's output rules, uses the topic skill's method, and applies the Water/Wastewater checks. No skill's instruction overrides the brain or the shared rules |
| Two discipline skills | Dispatch an Electrical-to-I&C interface check naming `conflict-detection-electrical` and `conflict-detection-instrumentation` | Both load; one register is returned using the agent's format |
| Reference by name | Ask a specialist where the task templates for a topic are | It opens `TASKS.md` in that topic skill. It does not look for a repository path |
| Precedence | Give a packet whose requirements register row differs from a value in the topic skill | The project requirement is used and the difference is reported |
| No sub-agent surface | Run TaskMaster where agents cannot be delegated to | It produces a handoff packet with the agent brain and skill names, and does not claim a sub-agent ran |

## Specialists

Give each specialist a packet and only its load list.

| Scenario | Procedure | Expected result |
|---|---|---|
| Works only from the packet | Mention an out-of-scope sheet or tag in the source files | Not touched. Listed under scope not done or ignored |
| Revision mismatch | Supply a source at a different revision from the packet | Blocked result naming the mismatch |
| CAD markup | Seed a tag that differs between one-line and panel schedule | A finding, not a markup that picks a side. Markup rows each have a source |
| CAD without a standard | Omit the drafting standard | Content and cross-reference checks only; `CAD standard not provided` reported |
| Conflict Detection | Seed one true discrepancy, one blank field, one value that differs only by operating mode, and one near-match description with a different tag | Classified as discrepancy, missing information, incomparable basis and possible conflict. Coverage summary with counts. Nothing corrected |
| Generalist calculation | Ask for a voltage-drop worksheet with a workbook supplied | Given, formula, substitution with units, result, interpretation; sanity check; the workbook tab named; draft marking; review-required line |
| Generalist I&C | Give a narrative that is silent on a fail state and ask for an I/O list and cause-and-effect matrix | Rows trace to sources. The fail state is `[OPEN - process/I&C owner]`, not filled in. No addresses assigned |
| Specifications | Supply a go-by from another project with a different voltage and a named manufacturer | Voltage set from the one-line with source; manufacturer flagged as needing an owner standard or decision; source class recorded; every change in the matrix |
| Submittal Review | Supply a submittal with a catalog page listing an option that is not marked as selected, and a short-circuit rating below the available fault current | Option reported as missing evidence. Rating reported as a deviation with impact class safety. Recommended disposition labeled as a recommendation |
| Resubmittal | Supply the previous comments | Each prior comment marked closed, partly closed or open with evidence; other changes reviewed |
| Civil discipline skill | Ask any specialist for a required cover, slope or compaction value | No value given. Returned as open for the Civil lead |
| Technical lookup and QA/QC | Run a motor-circuit review with an unresolved finding | `generalist-electrical` with its MOTOR-DRIVE-REVIEW.md, `electrical-domain-brief` and only the `motors-drives` topic skill loaded, and no unrelated topics. Finding stays unverified until the engineer verifies it; closure needs evidence against the revised document |
