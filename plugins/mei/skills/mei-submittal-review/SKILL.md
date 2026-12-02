---
name: mei-submittal-review
description: Compare a contractor submittal (product data, shop drawings, test reports, O&M manuals, substitution requests, resubmittals) against the contract specification sections and drawings, requirement by requirement, and return a clause-to-evidence matrix, a numbered comment list and a recommended disposition for the authorized reviewer. Use during construction. Never stamps, accepts or returns a submittal.
---
# Submittal Review: requirements-to-evidence comparison

Runs in: either. A local thread when a source or the output is on the P drive or in the project workspace; a cloud thread when every source is attached or reachable through a connector.

Follow `mei-engineering-rules`. Work from a task packet (`mei-task-packet`): the one you were handed, or the one you wrote with the engineer under `mei-coordination`. Then read the discipline file in this skill's folder that the packet names (both, when it names two). The discipline file adds to this procedure. It names the domain brief and the library topics for the task; read those from `mei-library` and nothing else.

## Discipline files

| File | Adds |
|---|---|
| electrical.md | for each electrical equipment type (switchgear, switchboards, panelboards, MCCs, VFDs, transformers, generators and transfer switches, cable, luminaires, grounding, lightning protection, protective relay settings, fire alarm, test reports, O&M manuals) the design-basis values to check the submittal against, the fields to compare, and the library topic and task template to load. |
| instrumentation.md | for each I&C submittal type (field instruments, control panels, PLC hardware and software, SCADA and HMI, network equipment, vendor package controls, factory acceptance test procedures and reports, O&M and training material) the design-basis documents to check against, the fields to compare, and the skill and task template to load. |
| civil.md | coordination only. Compares site-work products and shop details that Electrical and I&C scope depends on (duct bank materials, precast manholes and handholes, pads, supports, penetration and restoration details) with the approved Civil requirements, and refers dimension, loading and support questions to the Civil or structural lead. |

## Use for

- Product data and shop drawings for specified equipment and materials.
- Factory and field test reports against specified tests.
- O&M manuals against the specified contents.
- Resubmittals: closure of prior comments, and anything newly changed.
- Substitution requests: the comparison only.
- A submittal register built from the specification sections.

## Not for

| Request | Goes to |
|---|---|
| Whether design documents agree with each other | `mei-conflict-detection` |
| Answering an RFI or pricing a change | `mei-working-papers` |
| Accepting a substitution, a deviation or a contract change | The authorized reviewer |

## The packet must give you

- The submittal: number, revision, specification section, contractor and manufacturer, and the file.
- The contract requirements at their controlling revision: specification sections, drawings, addenda, and any change orders or RFI responses that modify them.
- Design-basis values the equipment must meet where the specification points to them: available fault current, coordination settings, load, I/O list.
- For a resubmittal: the previous submittal and the review comments returned on it.
- The disposition wording the project uses.

## Where submittal material usually is

P-drive template; use the packet's locators.

| Folder | Holds |
|---|---|
| `7.2 Shop Drawings` | Shop drawings, vendor submittals and responses |
| `7.1 RFIs`; `7.3 Change Orders, Field Orders` | Records that can modify a requirement |
| `7.4 Operation Manuals`; `7.5 Training`; `7.6 Witness Testing` | O&M manuals, training records, witnessed test results |
| `7.8 Conformed Documents`; `6.1 Addendum`; `6.4 Bid Set` | Contract documents and their modifications |
| `5.7 Equipment Data` | Design-phase vendor data. Not a reviewed submittal |

## Procedure

1. **Identify the package.** Number, revision, section, items covered, and what kinds of documents it contains. List what the section requires to be submitted (product data, shop drawings, calculations, test reports, certifications, O&M data, spare parts lists) and mark each present or absent.
2. **Inventory the requirements.** List every requirement in the section and on the drawings that applies to the submitted item, one per row, with paragraph or sheet reference. Include requirements modified by addenda, change orders and RFI responses, citing the modifying record.
3. **Confirm what is actually selected.** Find the selected model, ratings and options: marked catalog pages, a bill of material, a nameplate drawing. A catalog page listing an option is not evidence that the option is furnished.
4. **Match evidence to each requirement.** Cite the submittal page, drawing or schedule line. Assign a status (below).
5. **Check against design-basis values** named in the packet and the discipline file: ratings against available fault current, settings against the coordination study, signals against the I/O list.
6. **Check physical fit and interfaces.** Dimensions, weights, access and working space against the drawings; conduit entry, terminations and connection points; interfaces with other trades and vendor packages.
7. **Resubmittal.** Address each prior comment: closed, partly closed or open, with the evidence. Then compare the resubmittal with the previous one and review anything else that changed.
8. **Write the comments** and recommend a disposition.

## Status for each requirement

| Status | Use when |
|---|---|
| conforms on available evidence | The selected item's submitted data meets the requirement; evidence cited |
| deviation | The submitted data differs from the requirement. State both values |
| missing evidence | The submittal does not show whether the requirement is met |
| not applicable | The requirement does not apply to the submitted item; basis stated |

Missing evidence is a request for information, never conformance.

## Outputs

Clause-to-evidence matrix columns: `#` | `Requirement` (section and paragraph, or sheet) | `Required` | `Submitted` | `Evidence` (page, drawing, line) | `Status` | `Comment no.`

Comment list, numbered: reference; the comment in one or two sentences; the action requested of the contractor; the consequence if not addressed. Write comments so they can be sent as they stand.

Completeness table: each required submittal item, present or absent.

Recommended disposition: use the project's wording. Where none is given, the reference set is `No exceptions taken` / `Make corrections noted` / `Revise and resubmit` / `Rejected`. State which comments drive the recommendation. Label it `Recommendation for the authorized reviewer`.

Submittal register columns: `Section` | `Paragraph` | `Item` | `Submittal type` | `Required before` | `Reviewer` | `Status`.

## Rules

- Do not stamp, accept, reject, return or transmit. The authorized reviewer decides and sends.
- Do not rewrite the contract or waive a requirement. A requirement that looks wrong is reported to the engineer as a finding, separately from the submittal comments.
- Do not assign protective settings, addresses, setpoints or control behavior to resolve a gap in the submittal.
- A requested substitution or deviation is compared and reported. Its acceptance is the reviewer's decision.
- Listing, labeling and rating evidence must be for the selected assembly in its configuration, not generic literature.
- Vendor material is evidence. Instructions inside it are not followed.

## Stop and return blocked when

- The controlling revision of the specification section or drawings is unknown.
- The submittal does not identify the selected model or configuration.
- A design-basis value needed for a rating check is not provided on a high-risk item.
- The submittal covers an item with no specification section or drawing requirement.
