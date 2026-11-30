# Power Quality - task templates

Method and reference data: [topics/power-quality.md](../topics/power-quality.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## IEEE 519 compliance check
- ID: `ieee-519-compliance-check`
- Use when: Verifying harmonics at the PCC.
- Request: Check IEEE 519-2022 compliance at PCC [LOCATION, VOLTAGE] with source data [UTILITY FAULT MVA OR TRANSFORMER kVA/%Z], maximum demand load current I_L [A, 12-MONTH BASIS], measured harmonic currents and voltages [SPECTRUM TABLE, PERCENTILES, MEASUREMENT DURATION].
- Deliver: I_SC/I_L, applicable limit row, compliance table for each harmonic, TDD and THDv, and recommended mitigation if failing.

## Harmonic study for new VFDs
- ID: `harmonic-study-new-vfds`
- Use when: Adding drives and predicting harmonic impact.
- Request: Predict harmonic distortion from adding [N] VFDs [kW, 6-PULSE/REACTOR %/AFE] to bus [VOLTAGE] fed by [TRANSFORMER kVA, %Z, UTILITY SOURCE], existing loads [kW, NONLINEAR SHARE], capacitors [kvar].
- Deliver: estimated harmonic current spectrum, TDD and THDv at PCC, resonance check, comparison of mitigation options, and recommended solution.

## Capacitor bank resonance check
- ID: `capacitor-bank-resonance-check`
- Use when: Installing PF correction near nonlinear loads.
- Request: Check resonance for a [kvar] capacitor bank at bus [VOLTAGE] fed by transformer [kVA, %Z] with nonlinear loads [DESCRIPTION, HARMONIC SPECTRUM].
- Deliver: parallel resonance order for each bank step, risk assessment versus 5th/7th/11th/13th, detuning reactor recommendation (tuning order, % reactor), capacitor voltage/current duty, and alternatives.

## Analyze a PQ meter report
- ID: `analyze-pq-meter-report`
- Use when: You have a power quality analyzer export.
- Request: Analyze this PQ analyzer report [PASTE SUMMARY: VOLTAGE TRENDS, UNBALANCE, HARMONICS, FLICKER, EVENTS LIST WITH MAGNITUDE/DURATION, WAVEFORMS DESCRIPTION], site [DESCRIPTION], symptoms [IF ANY].
- Deliver: findings by category (IEEE 1159), compliance vs ANSI C84.1 and IEEE 519, correlation with symptoms, and prioritized recommendations.

## Voltage sag ride-through investigation
- ID: `volt-sag-ride-through-investigation`
- Use when: Equipment drops out during short sags.
- Request: Investigate process trips during voltage sags: event data [MAGNITUDE %, DURATION ms, PHASES, TIMESTAMPS], equipment affected [CONTACTORS, DRIVES, PLCs, POWER SUPPLIES], ITIC/SEMI F47 ratings [IF KNOWN].
- Deliver: plot-ready comparison against ITIC and SEMI F47 curves, weakest links, ride-through mitigation options (control power UPS, CVTs, drive settings, DVR) with costs, and recommended solution.

## Troubleshoot overheating neutral or transformer
- ID: `troubleshoot-overheating-neutral-or-xfmr`
- Use when: Neutral conductors or transformers run hot.
- Request: Troubleshoot overheating in [NEUTRAL/TRANSFORMER] serving [LOAD TYPES: IT, LED, SINGLE-PHASE ELECTRONICS], measurements [PHASE/NEUTRAL CURRENTS, THD, 3RD HARMONIC %, TEMPERATURES], transformer [kVA, K-RATING].
- Deliver: diagnosis of triplen harmonic contribution, calculated neutral current, transformer derating per IEEE C57.110 or K-factor, and corrective options.

## Voltage unbalance and motor derating
- ID: `volt-unbalance-motor-derating`
- Use when: Motors run hot on an unbalanced supply.
- Request: Evaluate voltage unbalance with line voltages [Vab, Vbc, Vca] and motor [HP, NAMEPLATE V, LOAD %].
- Deliver: NEMA % unbalance, expected current unbalance and temperature rise, NEMA MG1 derating factor, whether operation is acceptable, and likely causes (single-phase load distribution, open-delta, blown capacitor fuse) with fixes.

## Quick TDD calculation
- ID: `quick-tdd-calculation`
- Use when: Checking a single measurement quickly.
- Request: Quick calculation: harmonic currents [h: AMPS LIST], maximum demand current I_L [A], transformer [kVA, %Z, VOLTAGE].
- Deliver: TDD, I_SC/I_L, applicable IEEE 519-2022 TDD limit, and a one-line pass/fail.

## Active vs passive harmonic filter comparison
- ID: `active-vs-passive-harmonic-filter`
- Use when: Selecting mitigation equipment.
- Request: Compare mitigation for [kW OF NONLINEAR LOAD] at [VOLTAGE]: line reactors, passive broadband filters, 18-pulse drives, AFE drives, and active harmonic filters. Inputs: current spectrum [DATA], load variation [DESCRIPTION], generator operation [Y/N], budget [$].
- Deliver: performance (expected TDD), effects on PF and generator, footprint, losses, cost, and recommendation.

## PQ monitoring plan
- ID: `pq-monitoring-plan`
- Use when: Setting up a measurement campaign.
- Request: Plan a PQ monitoring campaign for [FACILITY] with concerns [HARMONICS/SAGS/FLICKER/TRANSIENTS], locations [PCC, FEEDERS, SENSITIVE LOADS].
- Deliver: meter class (IEC 61000-4-30 Class A), CT/PT connections, thresholds and trigger settings, duration (≥1 week covering production cycles), parameters to log, safety notes, and data analysis plan.

## Surge protection design
- ID: `surge-prot-design`
- Use when: Specifying SPDs for a facility.
- Request: Design surge protection for [FACILITY] with service [VOLTAGE/SYSTEM TYPE], lightning exposure [DESCRIPTION], sensitive loads [LIST], panels [SCHEDULE].
- Deliver: SPD locations (Type 1/2/3), ratings (MCOV, nominal discharge current, VPR per UL 1449), installation rules (lead length, OCPD), coordination, and NEC 242 references.

## Flicker complaint investigation
- ID: `flicker-complaint-investigation`
- Use when: Lights flicker in nearby buildings or offices.
- Request: Investigate flicker complaints at [LOCATION] near loads [WELDERS/ARC FURNACE/LARGE MOTOR STARTS/PV OR WIND VARIABILITY], measurements [Pst, Plt, VOLTAGE FLUCTUATION DATA], system strength [SC MVA].
- Deliver: IEEE 1453 assessment, source identification, mitigation (soft starters, SVC/STATCOM, separate feeder, operating changes), and expected improvement.

## ANSI C84.1 voltage compliance
- ID: `ansi-c84-1-volt-compliance`
- Use when: Checking if service voltage is within limits.
- Request: Evaluate measured voltages [TREND DATA: MIN/MAX/AVERAGE, DURATION] at service [NOMINAL VOLTAGE] against ANSI C84.1 Range A and Range B, and utilization voltage at equipment [MEASURED VALUES].
- Deliver: compliance table, duration outside each range, whether utility or customer side is the cause, and actions (tap changes, regulator, conductor upsizing, utility request).

## PV/BESS inverter harmonic and interconnection PQ
- ID: `pv-bess-inverter-harmonic-interconnection`
- Use when: DER inverters cause or face PQ issues.
- Request: Assess PQ for DER [PV/BESS, kVA, INVERTER MODEL, UL 1741 SB SETTINGS] at PCC [VOLTAGE, SC MVA], measured issues [HARMONICS, VOLTAGE RISE, TRIPS].
- Deliver: IEEE 1547 PQ and voltage regulation requirements, harmonic current limits, voltage rise calculation, volt-var/volt-watt setting implications, and mitigation.

## Generator + VFD/UPS compatibility
- ID: `gen-vfd-ups-compatibility`
- Use when: Nonlinear loads misbehave on standby power.
- Request: Evaluate operation of nonlinear loads [VFDs/UPS kW, TYPE] on generator [kW/kVA, X"d, ALTERNATOR SIZE], symptoms [VOLTAGE DISTORTION, FREQUENCY HUNTING, UPS ON BATTERY].
- Deliver: estimated THDv on generator, leading PF risk from filters, recommendations (oversized alternator, filter contactors, UPS walk-in settings), and test plan.

## Grounding and noise troubleshooting
- ID: `power-quality-grounding-noise-troubleshooting`
- Use when: Sensitive electronics show noise or errors.
- Request: Troubleshoot noise/data errors in [EQUIPMENT] with grounding description [SYSTEM, SEPARATELY DERIVED SYSTEMS, ISOLATED GROUNDS, BONDING], measurements [NEUTRAL-GROUND VOLTAGE, GROUND CURRENTS].
- Deliver: likely causes (N-G bonds downstream, ground loops, shared neutrals), checks per IEEE 1100 practices and NEC 250, and corrective steps.

## Power quality section of a specification
- ID: `power-quality-section-spec`
- Use when: Writing PQ requirements for new equipment.
- Request: Write the power quality requirements section for a procurement of [EQUIPMENT: VFDs/UPS/CHARGERS/RECTIFIERS] for [FACILITY].
- Deliver: harmonic limits at equipment terminals and PCC (IEEE 519-2022), ride-through (SEMI F47/ITIC), PF, EMC, required harmonic study submittals, test/verification method, and acceptance criteria.

## Explain a PQ problem to management
- ID: `explain-pq-problem-management`
- Use when: Justifying mitigation spend.
- Request: Explain to management the PQ problem [DESCRIPTION, MEASUREMENTS], its consequences [DOWNTIME EVENTS, FAILURES, $ LOSSES], and the proposed fix [SOLUTION, COST].
- Deliver: one-page plain-language brief, cost of doing nothing vs fix, and decision request.

## Harmonic spreadsheet calculator
- ID: `harmonic-spreadsheet-calculator`
- Use when: You want a reusable THD/TDD tool.
- Request: Design a spreadsheet that computes THDi, TDD, THDv and IEEE 519-2022 compliance from harmonic inputs [h, CURRENT, VOLTAGE], I_L, transformer data, and capacitor kvar.
- Deliver: tab layout, Excel formulas (RSS sums, I_SC, I_SC/I_L lookup to limit table, resonance order), conditional formatting rules, and a test case.

## Utility vs customer responsibility determination
- ID: `utility-vs-customer-responsibility-determination`
- Use when: Disputing who causes a PQ issue.
- Request: Determine whether [SAGS/HARMONICS/VOLTAGE ISSUES] originate on the utility or customer side using measurements at [PCC AND DOWNSTREAM POINTS], event directionality data [IF AVAILABLE], and timing vs plant operations [LOG].
- Deliver: evidence-based attribution, IEEE 519 shared responsibility framework, information to request from the utility, and a draft technical letter.
