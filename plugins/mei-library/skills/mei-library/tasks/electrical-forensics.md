# Electrical Forensics - task templates

Method and reference data: [topics/electrical-forensics.md](../topics/electrical-forensics.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Investigation plan for an electrical fire
- ID: `investigation-plan-elec-fire`
- Use when: You are assigned to investigate a fire with suspected electrical cause.
- Request: Prepare an investigation plan for a fire at [OCCUPANCY, LOCATION, DATE], suspected electrical involvement [DESCRIPTION], known data [REPORTS, PHOTOS, WITNESSES].
- Deliver: NFPA 921 scientific-method plan, data to request (utility/AMI, alarm logs, permits), scene documentation steps, evidence to collect, interested parties to notify, and a timeline.

## Arc mapping plan and plot
- ID: `arc-mapping-plan-plot`
- Use when: Using arc sites to support origin determination.
- Request: Plan an arc survey for [STRUCTURE] with panel [LOCATION, CIRCUITS]. Then analyze these arc sites: [TABLE: CIRCUIT, LOCATION, DISTANCE FROM PANEL, DESCRIPTION].
- Deliver: survey procedure, arc site table, interpretation of earliest arcs per circuit, consistency with the hypothesized origin, and limitations.

## Arc bead vs fire melting assessment
- ID: `arc-bead-vs-fire-melting`
- Use when: Interpreting conductor damage in photos or samples.
- Request: Assess conductor damage features: [DESCRIPTION OF EACH SAMPLE: LOCATION, SHAPE, DEMARCATION, SURFACE, OPPOSING CONDUCTOR, METAL].
- Deliver: classification for each (arc, fire melting, alloying, mechanical, undetermined) with reasoning, lab tests recommended (stereo, SEM/EDS, metallography), and cautions about over-interpretation.

## Evidence preservation protocol
- ID: `evidence-preservation-protocol`
- Use when: Collecting electrical evidence for possible litigation.
- Request: Write an evidence preservation and collection protocol for [ITEMS: PANEL, BREAKERS, WIRING, APPLIANCE] at [SCENE].
- Deliver: documentation-before-removal steps, packaging and labeling per ASTM E1459, chain of custody form fields, storage conditions, notification of interested parties per ASTM E860/E1188, and do-not-do list.

## Joint laboratory examination protocol
- ID: `joint-laboratory-examination-protocol`
- Use when: Multiple parties will examine evidence together.
- Request: Draft a joint examination protocol for [EVIDENCE ITEMS] with parties [LIST].
- Deliver: attendance, non-destructive steps, destructive steps with agreement stop points, imaging/CT, sectioning plan, documentation rules, sample handling, and post-exam storage.

## Failed transformer analysis
- ID: `failed-xfmr-analysis`
- Use when: A transformer failed and cause is needed.
- Request: Analyze the failure of transformer [kVA, VOLTAGES, TYPE, AGE] with data [RELAY TARGETS, DGA HISTORY, LOADING, OIL TESTS, WEATHER/SWITCHING EVENTS, TEARDOWN FINDINGS].
- Deliver: hypotheses (insulation aging, through-fault, lightning, moisture, manufacturing defect), data supporting/contradicting each, most probable cause, and recommendations for the fleet.

## Electrocution incident reconstruction
- ID: `electrocution-incident-reconstruction`
- Use when: Investigating a fatal or serious shock.
- Request: Reconstruct a shock incident: victim activity [DESCRIPTION], contact points [HANDS/FEET, OBJECTS], system [VOLTAGE, GROUNDING], measurements after the event [VALUES], injuries [MEDICAL FINDINGS], PPE [ ].
- Deliver: probable current path, voltage source on the touched object, estimated body current range (with resistance assumptions stated), IEC 60479-1 effect zone, contributing factors, and OSHA reporting check.

## Breaker operation analysis
- ID: `breaker-operation-analysis`
- Use when: Determining whether a breaker should have tripped.
- Request: Evaluate whether breaker [MAKE/MODEL/RATING] should have operated in [EVENT], given estimated fault/overload current [A] and duration [S], found condition [HANDLE POSITION, DAMAGE].
- Deliver: comparison with the time-current curve/UL 489 trip characteristics, exemplar testing plan, possible reasons for non-operation (high-impedance arc, below pickup), and conclusions with confidence level.

## High-resistance connection hypothesis test
- ID: `high-resistance-connection-hypothesis-test`
- Use when: Suspecting a loose or degraded connection as ignition source.
- Request: Test the hypothesis that a high-resistance connection at [DEVICE/TERMINAL] ignited the fire. Load [A, DUTY CYCLE], conductor [MATERIAL, SIZE], terminal type [SCREW/BACKSTAB/ALUMINUM], physical findings [DESCRIPTION].
- Deliver: power dissipation estimates for a range of resistances (P = I^2 R), heating plausibility, nearby fuel, supporting and contradicting evidence, and an NFPA 921-style conclusion.

## Review another expert's report
- ID: `review-another-experts-report`
- Use when: Critiquing an opposing or third-party electrical cause report.
- Request: Critically review this forensic report: [PASTE REPORT OR SUMMARY]. Check methodology against NFPA 921 (scientific method, hypothesis testing, negative corpus), data relied upon, arc mapping use, alternative hypotheses, evidence handling, and qualification.
- Deliver: issues table (issue, reference, impact on conclusion) and questions for deposition.

## Quick power estimate at a connection
- ID: `quick-power-est-at-connection`
- Use when: Fast check whether a connection could overheat.
- Request: Quick estimate: current [A] through a connection with suspected resistance [OHM or RANGE].
- Deliver: dissipated power, comparison to familiar heat sources (e.g. night-light, soldering iron), and a one-line plausibility statement.

## Lightning vs internal fault determination
- ID: `lightning-vs-internal-fault-determination`
- Use when: Damage could be lightning or an equipment failure.
- Request: Determine whether damage at [SITE] on [DATE/TIME] was caused by lightning or internal failure. Data [LIGHTNING DETECTION REPORT, DAMAGED ITEMS, SPD STATUS, UTILITY EVENTS, WEATHER].
- Deliver: evidence matrix for each hypothesis, physical signs to look for, conclusion with confidence, and documentation for the insurance claim.

## Lithium-ion battery fire investigation
- ID: `lithium-ion-battery-fire-investigation`
- Use when: E-bike, ESS or device battery fire.
- Request: Plan the investigation of a lithium-ion battery fire involving [PRODUCT, CHEMISTRY, CAPACITY, CHARGER], location [ ], circumstances [CHARGING/IN USE/IDLE].
- Deliver: scene safety (re-ignition, toxic gas), evidence to collect (all cells, BMS, charger), X-ray/CT and cell teardown approach, failure modes (internal short, abuse, charger fault, manufacturing defect), and recall checks.

## Utility neutral loss investigation
- ID: `utility-neutral-loss-investigation`
- Use when: Multiple appliances failed simultaneously in a building.
- Request: Investigate simultaneous appliance damage at [PREMISES] on [DATE] with service [120/240 V], damaged items [LIST WITH CIRCUIT/LEG], utility work or weather [ ], AMI voltage data [IF AVAILABLE].
- Deliver: hypotheses (open neutral, surge, lightning, utility switching), expected damage pattern for each, measurements and records to obtain, and conclusion template.

## Forensic report drafting
- ID: `forensic-report-drafting`
- Use when: Turning findings into a formal report.
- Request: Draft a forensic engineering report from these findings: [PASTE NOTES, EVIDENCE LIST, LAB RESULTS, HYPOTHESES].
- Deliver: structured report (assignment, qualifications, data, methodology, analysis, hypotheses tested and rejected, conclusions with stated certainty, limitations) in neutral technical language consistent with ASTM E620.

## Motor failure analysis
- ID: `elec-forensics-motor-failure-analysis`
- Use when: Determining why a motor burned out.
- Request: Analyze a failed motor [HP, VOLTAGE, AGE, APPLICATION, STARTER/VFD] with findings [WINDING DAMAGE PATTERN, BEARINGS, PROTECTION SETTINGS, VFD FAULT LOG, LOAD HISTORY].
- Deliver: failure mode identification (single-phasing, overload, turn-to-turn, phase-to-ground, voltage unbalance, bearing currents), root cause, contributing factors, and prevention measures.

## Data request letter
- ID: `data-request-letter`
- Use when: Requesting records from the owner, utility or manufacturer.
- Request: Write a data request letter to [RECIPIENT: UTILITY/OWNER/MANUFACTURER] for the investigation of [INCIDENT].
- Deliver: formal letter listing specific records (AMI interval data, outage/recloser logs, maintenance records, design drawings, product design/history, recalls), time window, format, and preservation request language.

## Timeline reconstruction
- ID: `timeline-reconstruction`
- Use when: Combining logs and witness data into a sequence of events.
- Request: Build an incident timeline from these sources: [ALARM PANEL LOG, SCADA/RELAY SOE, AMI DATA, 911 CALL TIMES, WITNESS STATEMENTS, VIDEO TIMESTAMPS].
- Deliver: unified timeline table with clock offset corrections, confidence per event, gaps, and what the timeline supports or rules out.

## Arc flash injury incident investigation
- ID: `arc-flash-injury-incident-investigation`
- Use when: A worker was burned by an arc flash.
- Request: Investigate an arc flash injury: task [DESCRIPTION], equipment [TYPE, VOLTAGE, LABEL DATA], PPE worn [DETAILS], physical evidence [DAMAGE], procedures/permits [STATUS].
- Deliver: event reconstruction, estimated incident energy vs PPE rating, root causes (technical and management system), NFPA 70E/OSHA gaps, and corrective actions using the hierarchy of controls.

## Explain findings to a non-technical audience
- ID: `explain-findings-non-technical-audience`
- Use when: Communicating results to an insurer, attorney or owner.
- Request: Explain these forensic conclusions to [AUDIENCE: ADJUSTER/ATTORNEY/OWNER]: [PASTE CONCLUSIONS].
- Deliver: plain-language summary (1 page), analogies for key technical points (arc mapping, high-resistance heating), what is certain vs uncertain, and anticipated questions with answers.
