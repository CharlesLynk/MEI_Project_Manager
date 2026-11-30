# Standards & References - task templates

Method and reference data: [topics/standards-references.md](../topics/standards-references.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Applicable codes list for a project
- ID: `applicable-codes-list-project`
- Use when: Starting a project and listing governing documents.
- Request: Build the list of applicable electrical codes and standards for [PROJECT TYPE] in [CITY, STATE], permit date [DATE], owner [PRIVATE/PUBLIC/FEDERAL], special systems [LIST].
- Deliver: table (document, edition, sections relevant, status law/adopted/voluntary/contract, adoption source) and items to confirm with the AHJ.

## Which code governs this?
- ID: `which-code-governs-this`
- Use when: Unsure whether NEC, NESC or OSHA applies.
- Request: Which documents govern [INSTALLATION/ACTIVITY DESCRIPTION] owned by [UTILITY/CUSTOMER] at [LOCATION]?
- Deliver: scope boundary analysis (NEC 90.2, NESC scope, OSHA 1910 Subpart S vs 1910.269), the governing document for design, installation, maintenance and safe work, and grey areas.

## Code question with exact citation
- ID: `code-question-exact-citation`
- Use when: Answering a specific technical code question.
- Request: Answer this code question: [QUESTION], jurisdiction [STATE/CITY], edition [NEC YEAR or "find adopted"], occupancy [TYPE], voltage [V].
- Deliver: direct answer, exact section citations (with exceptions and definitions that matter), practical compliance options, and any point requiring AHJ interpretation. Do not reproduce copyrighted tables verbatim.

## Edition change impact
- ID: `edition-change-impact`
- Use when: A new edition is adopted and you need the impact.
- Request: Summarize the changes from [DOCUMENT OLD EDITION] to [NEW EDITION] relevant to [SCOPE: DESIGN/SAFETY PROGRAM/MAINTENANCE] at [COMPANY TYPE].
- Deliver: change table (section, change summary, impact area, action, owner), effective date considerations, and items to verify in the official text.

## Standards register
- ID: `standards-register`
- Use when: Creating a company-wide controlled list of standards.
- Request: Build a standards register for [COMPANY] covering [DISCIPLINES/SITES].
- Deliver: register columns (ID, title, edition, status, adopted by, scope, owner, next review, access), a starter list of 25-40 documents relevant to electrical design and safety, and the annual review procedure.

## Is NFPA 70E mandatory?
- ID: `is-nfpa-70e-mandatory`
- Use when: Management questions the legal status of 70E.
- Request: Explain the legal status of NFPA 70E for [EMPLOYER TYPE] in [STATE].
- Deliver: relationship to OSHA 1910 Subpart S and the General Duty Clause, how OSHA uses 70E in citations, state-plan considerations, contractual/insurance drivers, and a one-paragraph recommendation for management (no legal advice).

## NEC adoption check by state
- ID: `nec-adoption-check-by-state`
- Use when: Working across multiple jurisdictions.
- Request: For projects in [LIST OF STATES/CITIES], explain how to determine the NEC edition in force and local amendments.
- Deliver: a research procedure (state agency, NFPA adoption map, local ordinances), a table template to fill (jurisdiction, edition, effective date, amendments, source link), and known pitfalls (local vs state adoption, skipped editions). Mark any value you are not certain about as "verify".

## Cross-reference map for a topic
- ID: `cross-reference-map-topic`
- Use when: One topic spans several documents.
- Request: Map all codes and standards relevant to [TOPIC, e.g. battery energy storage, EV charging, data center grounding].
- Deliver: table (document, section, what it governs: design/installation/listing/safety/maintenance), how they interact, and the order in which a designer should consult them.

## Correct a citation list
- ID: `correct-citation-list`
- Use when: A report has sloppy or outdated references.
- Request: Review and correct this reference list: [PASTE CITATIONS].
- Deliver: corrected citations with document number, title, edition and section format, flags for superseded/withdrawn documents (e.g. IEEE color books -> 3000 series), and missing references implied by the text.

## Explain a code section to a non-engineer
- ID: `explain-code-section-non-engineer`
- Use when: An owner, buyer or manager needs to understand a requirement.
- Request: Explain [CODE SECTION, e.g. NEC 110.26 working space] to [AUDIENCE].
- Deliver: plain-language explanation of what it requires and why (safety reason), a practical example at their facility type, common violations, and what it costs to comply vs not.

## Quick standard lookup
- ID: `quick-standard-lookup`
- Use when: You need to know which document covers a topic.
- Request: Quick lookup: which US code/standard covers [TOPIC]?
- Deliver: primary document with section/article, one supporting document, and its legal status in one line each.

## IEC to US equivalents
- ID: `iec-us-equivalents`
- Use when: Converting a European/international design basis.
- Request: Map these IEC/EN standards used in [PROJECT] to US equivalents: [LIST].
- Deliver: equivalence table (IEC, US counterpart, degree of equivalence, key differences e.g. voltage levels, listing requirements), and items requiring NRTL listing or field evaluation in the US.

## Conflicting requirements resolution
- ID: `conflicting-reqs-resolution`
- Use when: Two documents seem to disagree.
- Request: Resolve this apparent conflict: [DOCUMENT A REQUIREMENT] vs [DOCUMENT B REQUIREMENT] for [APPLICATION] in [JURISDICTION].
- Deliver: analysis of hierarchy and scope, which governs and why, whether both can be satisfied, and a draft interpretation request to the AHJ if needed.

## Listing and certification requirements
- ID: `listing-certification-reqs`
- Use when: Equipment lacks a familiar UL mark.
- Request: Determine listing requirements for [EQUIPMENT] imported with [CE/IEC CERTIFICATIONS] for installation in [JURISDICTION].
- Deliver: NEC 110.2/110.3 approval basis, applicable UL product standard, NRTL options, field evaluation route (UL 2702/NFPA 790/791 style), and documentation for the AHJ.

## Standards training brief
- ID: `standards-training-brief`
- Use when: Teaching junior engineers how codes fit together.
- Request: Create a 45-minute training brief for junior engineers on the US electrical codes and standards landscape.
- Deliver: outline with hierarchy diagram description, key documents and roles, how to read NEC structure (90.3), mandatory vs informational text, citation format, 5 practice questions with answers.

## Owner/insurer standard overlay
- ID: `owner-insurer-standard-overlay`
- Use when: Client standards add requirements beyond code.
- Request: Compare owner/insurer requirements [PASTE CLIENT STANDARD OR FM DATA SHEET ITEMS] with code minimums for [SYSTEM].
- Deliver: table (topic, code minimum, owner requirement, delta, cost impact), and items to confirm with the owner.

## Maintenance standard applicability
- ID: `maint-standard-applicability`
- Use when: Building a maintenance program basis.
- Request: Explain how NFPA 70B (2023 standard), NETA MTS and manufacturer instructions combine for maintenance of [EQUIPMENT LIST] at [FACILITY].
- Deliver: requirement source per activity, EMP (electrical maintenance program) elements, condition-based interval adjustments, documentation, and link to NFPA 70E normal operating condition.

## Safety signage standards check
- ID: `safety-signage-standards-check`
- Use when: Reviewing signs and labels for compliance.
- Request: Review these signs/labels [DESCRIPTIONS OR TEXT] against ANSI Z535.1-.6, NEC 110.16/110.21/110.24, NFPA 70E 130.5(H) and OSHA 1910.145.
- Deliver: compliance table (label, issue, reference, corrected format/text) and a facility label standard template.

## Standards gap analysis for a new market
- ID: `standards-gap-analysis-new-market`
- Use when: A company expands into a new product or service line.
- Request: Our company does [CURRENT WORK] and is expanding into [NEW WORK, e.g. solar + storage, medium voltage, healthcare].
- Deliver: list of new codes/standards to acquire and learn, licensing/certification needs, training plan, and top 10 requirements that commonly surprise newcomers.

## Reference sheet for a design discipline
- ID: `reference-sheet-design-discipline`
- Use when: You want a one-page desk reference.
- Request: Create a one-page desk reference for [DISCIPLINE/TOPIC, e.g. commercial power distribution design] listing key code sections, standards, typical design values to verify, and common pitfalls.
- Deliver: compact table format, editions noted, and a "verify in adopted edition" flag on every numeric value.
