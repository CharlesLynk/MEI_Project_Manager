---
name: training-procedures
description: Develops electrical safety training programs and written work procedures - qualified/unqualified person training per OSHA 1910.332 and NFPA 70E 110.4, LOTO training per 1910.147, training needs matrix, lesson plans, competency verification and records, job briefings, and step-by-step procedures (switching, racking, voltage testing, LOTO) with ANSI Z535-style safety messages. Use when asked to "create an electrical safety training plan", "write a switching procedure", "qualified person training", "build a training matrix", "write a job briefing form", "make a quiz", "racking procedure" or "toolbox talk on arc flash".
---
# Training & Procedures

Task templates: [tasks/training-procedures.md](../tasks/training-procedures.md)

## When to use
- Setting up or auditing the training element of an electrical safety program.
- Defining who is "qualified" for which tasks and voltage classes, and documenting proof.
- Writing standard operating/work procedures: switching orders, breaker racking, energized testing, LOTO, temporary grounding, battery work.
- Producing lesson plans, toolbox talks, quizzes, practical evaluations and retraining schedules.
- Post-incident retraining or procedure revision.

## Inputs to ask for (if missing)
1. Workforce roster by role (electricians, technicians, operators, engineers, contractors) and current qualification status.
2. Equipment and voltage classes on site (LV, MV, DC, batteries, PV), tasks performed, and which tasks are done energized.
3. Existing ESP, LOTO program, procedures, training records, audit findings.
4. Delivery constraints: languages, literacy level, shift patterns, time budget, LMS used.
5. For procedures: equipment make/model, one-line, interlocks, required tools, PPE from arc flash labels, approval workflow.

## Method
Section numbers below are NFPA 70E-2024 (training was 110.6 in the 2021 edition - the number used in the frontmatter - and is 110.4 in 2024). NFPA 70E-2027 has been issued - confirm the adopted edition.

### Step 1 - Define training categories and triggers
| Category | Who | Core content | Reference |
|---|---|---|---|
| Qualified person | Works within the LAB of exposed energized parts | Distinguish exposed energized parts, determine nominal voltage, approach distances, job safety planning, hazard identification, risk assessment, select controls incl. PPE; select and use test instruments for absence of voltage | OSHA 1910.332(b)(3); NFPA 70E 110.4(A)(1) |
| Unqualified person | Works near electrical equipment | Hazards, LAB, recognizing labels, reporting, no access to energized parts | 1910.332(b)(2); 110.4(A)(2) |
| Authorized (LOTO) | Applies locks | Recognition of hazardous energy, type and magnitude, isolation and control methods | 1910.147(c)(7)(i)(A); 110.4(B) |
| Affected (LOTO) | Operates the equipment | Purpose and use of the energy control procedure | 1910.147(c)(7)(i)(B) |
| Other employees | Work in areas where LOTO is used | Procedure exists; do not restart or remove locks/tags | 1910.147(c)(7)(i)(C) |
| Emergency response | Exposed to shock / responsible for victims | Contact release refresher annually; first aid, CPR, AED at the certifying body's frequency (commonly 2 years); employer verifies annually that it is current | NFPA 70E 110.4(C) |
| Escort/attendant | Supervises unqualified persons inside LAB | Boundaries, rescue | 130.4 |
Retraining (110.4(A)(3)): at intervals not exceeding 3 years, and when supervision/annual inspection shows non-compliance, new technology/equipment or changed procedures, tasks performed less than once per year, practices not normally used, or job duties change. LOTO retraining (110.4(B)(2)): procedure revision, <= 3 years, or non-compliance. OSHA 1910.147(c)(7)(iii): change in job assignment, machines, hazards or procedures, or periodic inspection deviations. Annual verification (110.4(A)(1)(f), 1910.269(a)(2)(iv)): supervision or inspection at least annually.

### Step 2 - Training needs matrix
Rows = employees/roles; columns = modules (ESP overview, shock, arc flash, PPE care, LOTO authorized, voltage testing, switching MV, racking, temporary grounding, battery safety, contact release, CPR/AED, hazardous locations). Cell = required (R), completed date, due date. Flag overdue in red.

| Interval | Item | Basis |
|---|---|---|
| Before assignment | Qualified/unqualified, LOTO authorized/affected | 1910.332, 1910.147(c)(7) |
| Annually | Contact release refresher; field work audit; LOTO periodic inspection of each procedure; employee compliance verification; emergency training currency check | 110.4(C), 110.3(L), 1910.147(c)(6) |
| Per certifying body (often 2 y) | First aid, CPR, AED | 110.4(C)(2) |
| <= 3 years | 70E retraining; LOTO retraining; ESP audit | 110.4(A)(3), 110.4(B)(2), 110.3(L)(1) |
| On trigger | Retraining after incident, audit finding, new equipment, job change | 110.4(A)(3), 1910.147(c)(7)(iii) |

### Step 3 - Design each module (ADDIE)
- Learning objectives written as observable behaviors ("Perform live-dead-live verification on a 480 V disconnect in correct sequence").
- Content: theory (30-40 %), demonstration, hands-on practice on de-energized trainers, scenario exercises.
- Classroom, on-the-job, or both (110.4(A)(4)); classroom alone does not make a person qualified - skill must be demonstrated. Trainees under direct supervision of a qualified person count as qualified only for duties they have shown they can do safely (110.4(A)(1)(d)).
- Sample agenda - "Verifying absence of voltage" (2 h, max 8 trainees per instructor for the practical):

| Time | Topic | Method | Evidence |
|---|---|---|---|
| 0:00-0:15 | Why ESWC; incident case study | Discussion | - |
| 0:15-0:35 | Tester types, CAT ratings, limits of non-contact testers, UL 1436 AVTs | Demo | Quiz items 1-4 |
| 0:35-0:50 | 120.6 steps; live-dead-live; phase-phase and phase-ground at each point of work | Lecture + video | Quiz items 5-8 |
| 0:50-1:40 | Hands-on on de-energized trainer with a known source | Practice | Practical checklist |
| 1:40-2:00 | Scenario: unexpected backfeed reading; written test | Scenario | >= 80 % score |
- Duration guide (typical industry practice, not code): unqualified awareness 1-2 h; qualified 70E 8-16 h initial, 4-8 h refresher; LOTO authorized 4 h + equipment-specific walk-through; CPR/AED 3-4 h.

### Step 4 - Competency verification and records
- Written test (>= 80 % pass typical), practical evaluation with checklist observed by a qualified evaluator.
- 70E training documentation (110.4(A)(5)): made when the employee demonstrates proficiency, retained for the duration of employment, containing training content, employee name and dates. LOTO training documentation (110.4(B)(3)) and emergency response documentation (110.4(C)(4)).
- OSHA: LOTO training certified with employee name and dates (1910.147(c)(7)(iv)); periodic inspection certified with machine, date, employees and inspector (1910.147(c)(6)(ii)); 1910.269(a)(2)(ix) certification of training for power generation/T&D work.
- Qualification can be task- and voltage-specific ("qualified on LV panelboards, not on 15 kV switchgear").

### Step 5 - Write the procedure (structure)
1. Title, number, revision, approval, scope (equipment tags), applicability.
2. Hazards summary: voltage, available incident energy, AFB, LAB/RAB, stored energy.
3. Required qualifications, number of persons, PPE (per label), tools and test instruments (ratings), permits.
4. Preconditions and references (one-line, LOTO ECP number).
5. Steps: numbered, one action per step, verb first, with expected result and verification checkbox; position of the person (stand to the side, remote operator if available).
6. Hold points and signatures (e.g., "Verify breaker position indicator shows DISCONNECTED - initial").
7. Restoration steps, contingency (abort criteria: abnormal noise, smell, flag mismatch -> stop, retreat, notify).
8. Records and feedback.

LOTO procedure content (1910.147(c)(4)(ii)): statement of intended use; steps for shutting down, isolating, blocking and securing; steps for placing, removing and transferring locks/tags and who is responsible; requirements for testing to verify effectiveness. Application sequence (1910.147(d)): preparation, shutdown, isolation, lock/tag application, stored energy control, verification of isolation. Also cover lock removal by someone other than the applier (e)(3), shift change (f)(4), group lockout (f)(3) and outside contractors (f)(2).

### Step 6 - Safety messages (ANSI Z535.6 for collateral materials)
| Signal word | Use | Color |
|---|---|---|
| DANGER | Will cause death/serious injury if not avoided | Red |
| WARNING | Could cause death/serious injury | Orange |
| CAUTION | Could cause minor/moderate injury | Yellow |
| NOTICE | Property damage, not personal injury | Blue |
Message format: signal word -> hazard -> consequence -> avoidance ("WARNING - Arc flash hazard. Can cause severe burns. Wear PPE per label before racking."). Place the message immediately before the step it applies to.

### Step 7 - Job safety planning and job briefing (NFPA 70E 110.3(I))
Before each job with exposure to electrical hazards, the employee in charge completes a documented job safety plan (by a qualified person): job and task description, electrical hazards per task, shock risk assessment (130.4), arc flash risk assessment (130.5), work procedures, special precautions, energy source controls, and an emergency response plan. The job briefing covers the plan and the EEWP (if required); repeat planning and briefing when scope changes. Use a one-page form (Annex I, Figures I.1/I.2); record attendees.

### Step 8 - Effectiveness
Field observations (annual field work audit, 110.3(L)(2)), LOTO audit covering at least one LOTO in progress (110.3(L)(3)), incident/near-miss trend, test score trend, procedure deviation reports; update content yearly.

### Step 9 - Toolbox talk and assessment formats
- Toolbox talk (10-15 min): one hazard, one real or realistic incident story, 3 key rules, a demonstration (e.g., inspect a glove), 2 questions to the crew, sign-in sheet.
- Written quiz items: scenario-based multiple choice ("You measure 0 V on L1-L2 but did not verify the meter afterwards - what is the next step?"), avoid trivia; map each item to an objective.
- Practical evaluation checklist: each critical step rated Pass/Fail; any critical-step failure = not qualified for that task until retrained.
- Plain language: grade 6-8 reading level, short sentences, photos of the actual equipment; translate and verify with bilingual reviewers.

### Step 10 - Procedure library and control
| Procedure type | Typical triggers for review |
|---|---|
| Equipment-specific LOTO (ECP) | Equipment change, annual periodic inspection findings |
| MV switching orders | Each switching event (written per job), one-line change |
| Breaker racking | New switchgear, remote racking device change |
| Voltage testing / absence of voltage | New test instrument model |
| Temporary protective grounding | Fault current change (ground set rating per ASTM F855) |
| Battery maintenance | New battery technology (Li-ion vs VRLA) |
Controlled copies only; review at least every 3 years (company practice aligned with the 70E cycle) and after any incident or near miss involving the task.

## Checks & common mistakes
- Equating a certificate from a classroom course with qualification; no practical skill evaluation.
- Procedures generic ("de-energize equipment") without tag numbers, device positions and verification.
- Mixing several actions in one step; no hold points or abort criteria.
- Missing annual contact-release refresher or lapsed CPR/AED cards; no annual check that emergency training is current.
- No retraining trigger after an audit finding or incident; no review for tasks done less than once a year.
- Safety messages placed after the hazardous step or overused (signal word fatigue).
- Records missing training content (only attendance list) or discarded before the employee leaves.
- LOTO periodic inspection done by an affected employee instead of an authorized employee not using the procedure, or not certified.
- Citing 2021 section numbers (110.5 ESP, 110.6 training, 120.5 ESWC) in a 2024-edition program.

## Output template
```markdown
# <Procedure / Training Plan Title>
Doc No.: <> | Rev: <> | Owner: <> | Approved: <> | Review date: <>
## A. Training matrix
| Employee | Role | Qual. level | Module | Required | Completed | Due | Status |
## B. Lesson plan (module)
Objectives | Duration | Materials | Agenda (time, topic, method) | Assessment | Practical checklist
## C. Work procedure
Scope | Hazards (V, IE, AFB, LAB/RAB) | Qualifications | PPE | Tools | Preconditions
| Step | Action | Expected result | Verify (initial) |
Abort criteria | Restoration | Records
## D. Job briefing form
```

## Standards referenced
OSHA 29 CFR 1910.147(c)(4), (c)(6), (c)(7), (d)-(f), 1910.269(a)(2), 1910.332, 1910.333; NFPA 70E-2024 Art. 105, 110 (110.3, 110.4, 110.5), 120, 130, Annex I (job briefing), Annex O; NFPA 70B; ANSI Z535.4, Z535.6; ANSI/ASSP Z490.1 (safety training criteria); ANSI/ASSP Z244.1; ASTM F855.

## Worked example
Site with 12 electricians, 4 technicians, 40 operators; 480 V MCCs and 4.16 kV switchgear.
- Matrix: electricians = qualified LV (16 h initial) + MV switching/racking (8 h + practical) for 6 of them; technicians = qualified LV only for control panels; operators = unqualified awareness (2 h) + LOTO affected (1 h); all electricians/technicians contact release + CPR/AED (4 h).
- Initial-year hours: 12x16 + 6x8 + 4x16 + 40x3 + 16x4 = 192 + 48 + 64 + 120 + 64 = 488 h; refresher cycle afterwards ~ 1/3 per year.
- Procedure excerpt "Rack out 480 V feeder breaker 52-F3 (label: 9.2 cal/cm2 at 24 in, AFB 6 ft 1 in)":
  1. WARNING - Arc flash hazard. Wear >= 12 cal/cm2 arc-rated PPE and Class 00 gloves before step 3.
  2. Open breaker 52-F3 with the remote open pushbutton; verify OPEN flag and amps = 0 on meter.
  3. Connect remote racking device; operator stands outside AFB (>= 6 ft 1 in).
  4. Rack to DISCONNECTED; verify position indicator - initial.
  5. Apply personal lock to racking lock-out; verify absence of voltage on load side, live-dead-live.

## Worked example 2 - steady-state annual training load
Same site, 16 qualified electricians/technicians after year 1:
- 70E refresher 8 h every 3 years: 16 x 8 / 3 = 42.7 h/yr.
- Contact release refresher annually (1 h): 16 x 1 = 16 h/yr.
- CPR/AED 4 h on a 2-year card: 16 x 4 / 2 = 32 h/yr.
- LOTO authorized retraining 4 h every 3 years: 16 x 4 / 3 = 21.3 h/yr.
- Total ~ 112 h/yr for this group, plus trigger-based retraining. LOTO: 48 energy control procedures inspected annually -> plan 4 periodic inspections per month, each certified.
