# As-Built Documentation - task templates

Method and reference data: [topics/as-built-documentation.md](../topics/as-built-documentation.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Redline procedure for the field
- ID: `redline-procedure-field`
- Use when: Setting rules at job start.
- Request: Write a field redline procedure for [PROJECT] covering master set location, update frequency, color coding, what must be captured (routing, sizes, homeruns, concealed and underground items with dimensions/depths), photos before cover-up, RFI/CO reconciliation, and foreman responsibilities.
- Deliver: one-page procedure plus a weekly redline audit checklist.

## Convert redlines to record drawings
- ID: `convert-redlines-record-drawings`
- Use when: Closeout drafting scope.
- Request: Plan the conversion of field redlines [NUMBER OF SHEETS, DESCRIPTION OF CHANGES] into record drawings for [PROJECT], CAD/BIM format [FORMAT], owner standards [STANDARDS].
- Deliver: drafting scope, QA steps, sheet list with change types, title block/rev conventions ('Record Drawing'), hours estimate, and disclaimer language.

## Update the single-line diagram
- ID: `update-single-line-diagram`
- Use when: Facility modified; SLD outdated.
- Request: Update the single-line diagram based on changes [LIST: NEW FEEDERS, TRANSFORMER SWAPS, NEW PANELS], current SLD content [DESCRIPTION], and field data [NAMEPLATES/SETTINGS].
- Deliver: list of SLD edits with data for each node (device ratings, settings, conductors, transformer %Z), revision block text, and items requiring study updates.

## Field survey plan for an existing site
- ID: `field-survey-plan-existing-site`
- Use when: No reliable drawings exist.
- Request: Plan an electrical field verification survey for [FACILITY, SIZE, VOLTAGE LEVELS, NUMBER OF PANELS/GEAR], with outage availability [WINDOWS] and 70E constraints [PPE LIMITS].
- Deliver: survey sequence, team and days estimate, data to collect per equipment type, photo naming convention, and data forms.

## Panel schedule from field data
- ID: `panel-schedule-from-field-data`
- Use when: Rebuilding a panel directory.
- Request: Create a verified panel schedule for panel [NAME, VOLTAGE, MAIN, BUS RATING, SPACES] from field data [PASTE: CIRCUIT, BREAKER, WIRE, LOAD OBSERVED, MEASURED AMPS].
- Deliver: formatted panel schedule with phase loading, total connected and measured load, NEC 408.4(A)-compliant descriptions, and flagged issues (double taps, mismatched wire/breaker).

## Label and marking audit
- ID: `label-marking-audit`
- Use when: Checking NEC/70E labels across a site.
- Request: Audit labels for equipment [LIST] against NEC 110.16, 110.21(B), 110.22, 110.24, 408.4, 700.10 and NFPA 70E 130.5(H). Field observations [PASTE].
- Deliver: audit table (equipment, requirement, found, deficiency, corrective action), a summary of the number non-compliant, and a label replacement plan.

## Available fault current label update
- ID: `available-fault-current-label-update`
- Use when: Utility changed the transformer.
- Request: Determine whether NEC 110.24 marking must be updated: old available fault current [KA, DATE], new utility data [KA, X/R], service equipment ratings [SCCR/AIC].
- Deliver: verdict, new label content, check of device interrupting ratings vs. new fault level, and a note on arc-flash label impacts.

## Turnover package index
- ID: `turnover-package-index`
- Use when: Assembling O&M and closeout.
- Request: Create a turnover package index for electrical systems on [PROJECT] including record drawings, SLD, panel schedules, submittals, O&M manuals, test reports (NETA, GFP), settings files, studies, warranties, spare parts, training records, permits.
- Deliver: indexed table of contents with responsible party, format (PDF/native), and status columns.

## CMMS equipment register
- ID: `cmms-equipment-register`
- Use when: Owner wants assets loaded into the CMMS.
- Request: Build a CMMS-ready electrical equipment register from [SURVEY DATA/SUBMITTALS] with fields: tag, type, manufacturer, model, serial, rating, voltage, location, fed from, install date, warranty end, PM template.
- Deliver: CSV-style table and a tag-naming convention proposal.

## Underground utility record
- ID: `underground-utility-record`
- Use when: Documenting buried electrical routes.
- Request: Write requirements and a template for recording underground electrical installations on [SITE]: duct bank routes, depths, offsets from permanent references, handholes/manholes, crossings, GPS coordinates, photos, warning tape.
- Deliver: field data form, drawing requirements, and QA steps before backfill.

## BIM record model requirements
- ID: `bim-record-model-reqs`
- Use when: Owner wants a BIM handover.
- Request: Write BIM record model requirements for electrical systems on [PROJECT] in [REVIT/OTHER]: elements to model, field-verified tolerance, parameters (COBie fields), naming, level of development for record ('LOD 500' usage), clash with redlines, delivery schedule.
- Deliver: specification text suitable for a BIM Execution Plan.

## Reconcile drawings vs. study model
- ID: `reconcile-drawings-vs-study-model`
- Use when: SLD, arc-flash model and field don't match.
- Request: Reconcile discrepancies between SLD [DATA], arc-flash/short-circuit model [DATA], and field labels/observations [DATA].
- Deliver: discrepancy table (item, SLD, model, field, which is correct, action), impact on study results, and a management-of-change procedure to prevent recurrence.

## Management-of-change procedure
- ID: `management-change-procedure`
- Use when: Keeping documents current after projects.
- Request: Write a management-of-change (MOC) procedure for electrical modifications at [FACILITY] linking: work request → engineering review → redline → SLD update → study check (short-circuit, coordination, arc-flash) → label updates → CMMS update → record archive.
- Deliver: procedure with roles, triggers, forms, and approval workflow.

## Record drawing QA checklist
- ID: `record-drawing-qa-checklist`
- Use when: Before accepting record drawings.
- Request: Create a QA checklist for accepting electrical record drawings on [PROJECT]: completeness vs. redlines, RFIs and COs incorporated, SLD/panel schedule consistency, tags matching labels, underground dimensions, revision block, file formats.
- Deliver: checklist with accept/reject criteria and a sampling plan for field verification.

## Photo documentation standard
- ID: `photo-documentation-standard`
- Use when: Making photos usable later.
- Request: Write a photo documentation standard for electrical construction on [PROJECT]: required shots (concealed work before cover, nameplates, gear interiors, underground), naming convention, location tagging, measuring tape in frame, storage platform [PLATFORM], retention.
- Deliver: one-page standard and a shot list by phase.

## Study data collection forms
- ID: `study-data-collection-forms`
- Use when: Gathering data for an arc-flash study.
- Request: Create data collection forms for a short-circuit/coordination/arc-flash study at [FACILITY] covering utility, transformers, cables, breakers, fuses, motors, generators, UPS.
- Deliver: forms per equipment type with required fields, 'verified/assumed' flags, and photo requirements.

## Summarize discrepancies for the client
- ID: `summarize-discrepancies-client`
- Use when: Field survey found many issues.
- Request: Write a client-facing summary of field survey discrepancies [PASTE LIST] for [FACILITY]: categorize as documentation errors, code concerns, safety hazards; prioritize; recommend actions and costs categories.
- Deliver: 1-page executive summary and an attached prioritized table.

## Circuit tracing plan
- ID: `circuit-tracing-plan`
- Use when: Unknown circuits in an occupied building.
- Request: Plan circuit identification for [NUMBER] panels in occupied [BUILDING TYPE] with restrictions [NO SHUTDOWNS/LIMITED]. Compare circuit tracer, load correlation, and scheduled de-energization.
- Deliver: method per area, crew/time estimate, coordination with occupants, and directory update process.

## O&M manual review
- ID: `o-m-manual-review`
- Use when: Checking vendor O&M submittals.
- Request: Review O&M manual submittals for [EQUIPMENT] against spec requirements [SPEC SECTION REQUIREMENTS]: installed model specificity, maintenance procedures, parts lists, settings, wiring diagrams, warranty, contacts.
- Deliver: review comments table and accept/revise-resubmit decision.

## Quick as-built status check
- ID: `quick-as-built-status-check`
- Use when: PM wants to know if as-builts are on track.
- Request: Quick status: [PERCENT] of sheets redlined, last update [DATE], concealed areas covered since then [AREAS], open RFIs/COs [NUMBER].
- Deliver: risk rating (low/medium/high), top 3 actions this week, and a one-sentence status for the OAC meeting.
