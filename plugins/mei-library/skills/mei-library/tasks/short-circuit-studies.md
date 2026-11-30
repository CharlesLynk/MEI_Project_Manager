# Short-Circuit Studies - task templates

Method and reference data: [topics/short-circuit-studies.md](../topics/short-circuit-studies.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Full short-circuit study
- ID: `full-short-circuit-study`
- Use when: New facility needs equipment duty evaluation.
- Request: Perform a short-circuit study for [FACILITY]: utility [MVA SC, X/R], transformers [KVA, %Z, X/R, CONNECTION], cables [FROM-TO, SIZE, LENGTH, SETS, RACEWAY], motors [HP PER BUS], generators [KVA, X''d].
- Deliver: per-unit impedance table, 3ph and SLG fault currents and X/R at each bus, equipment duty evaluation vs ratings (with X/R adjustment), overdutied items, and recommendations.

## Fault current at a single panel
- ID: `fault-current-at-single-panel`
- Use when: You need the available fault at one location.
- Request: Calculate available fault current at panel [NAME]: upstream transformer [KVA, %Z, SECONDARY V], utility [MVA OR INFINITE], feeder [SIZE, MATERIAL, SETS, LENGTH, RACEWAY], motor load upstream [HP].
- Deliver: point-to-point and impedance-method results, X/R estimate, and the value to use for 110.24 labeling and panel AIC selection.

## Check equipment ratings vs fault duty
- ID: `check-equipment-ratings-vs-fault`
- Use when: Auditing existing gear after utility change.
- Request: Evaluate equipment duty: list of equipment [DEVICE, TYPE (LVPCB/MCCB/FUSE/MV CB), RATING KA, TEST X/R] and calculated fault data [BUS, KA SYM, X/R].
- Deliver: table with adjusted duty using multiplying factors for X/R above test values, % of rating, pass/marginal/fail, and remedies for failing items.

## Review a software short-circuit report
- ID: `review-software-short-circuit-report`
- Use when: Checking an ETAP/SKM/EasyPower output.
- Request: Review this short-circuit study report: [PASTE SUMMARY TABLES, INPUT DATA, ASSUMPTIONS]. Check utility data source, transformer impedances, cable lengths, motor contribution, X/R method, operating scenarios, ANSI network selection, and duty evaluation.
- Deliver: findings table, hand-check of 2-3 buses, and recommendations for study revision.

## Quick transformer secondary fault
- ID: `quick-xfmr-secondary-fault`
- Use when: Fast fault estimate during design.
- Request: Quick estimate of bolted 3ph fault at the secondary of a [KVA] transformer, [%Z], [SECONDARY V], with primary source [MVA OR INFINITE].
- Deliver: FLA, Isc infinite bus, Isc with source impedance, typical X/R, and recommended equipment AIC tier.

## SLG vs 3ph fault comparison
- ID: `slg-vs-3ph-fault-comparison`
- Use when: Ground fault might exceed 3ph near a Delta-wye.
- Request: Calculate single-line-to-ground and 3ph faults at [BUS] fed from a [KVA] Delta-wye solidly grounded transformer [%Z, X/R], utility [MVA SC], cable [DATA] with zero-sequence impedance [DATA OR TYPICAL RATIO].
- Deliver: symmetrical component calculation, I_SLG vs I_3ph, which governs equipment duty, and implications for ground fault protection.

## Motor contribution assessment
- ID: `short-circuit-motor-contribution-assessment`
- Use when: Deciding how much motor contribution to include.
- Request: Estimate motor contribution to faults at [BUS] with motors [LIST: HP, TYPE INDUCTION/SYNCHRONOUS, VOLTAGE, VFD Y/N].
- Deliver: contribution per ANSI first-cycle and interrupting networks (impedance multipliers), lumped vs individual modeling guidance, VFD contribution treatment, and total added kA.

## 110.24 available fault labels
- ID: `110-24-available-fault-labels`
- Use when: Preparing labels for service equipment.
- Request: Prepare NEC 110.24 available fault current labels for [SERVICE EQUIPMENT LIST] using utility data [VALUES, DATE] and transformer [DATA].
- Deliver: calculated maximum available fault current per location, label text template (value, date of calculation), documentation note for the AHJ, and triggers that require re-labeling.

## Overdutied equipment remedies
- ID: `overdutied-equipment-remedies`
- Use when: Gear fails the duty check.
- Request: Recommend remedies for overdutied equipment: [EQUIPMENT, RATING, DUTY, LOCATION, AGE]. Options to evaluate: replacement, tested series ratings, current-limiting fuses, reactors, higher-Z transformer, opening tie, splitting bus.
- Deliver: options table (effect on kA, cost tier, downtime, side effects on voltage regulation/arc flash/coordination) and a recommended path.

## Explain fault current to a non-engineer
- ID: `explain-fault-current-non-engineer`
- Use when: Owner or contractor asks why gear must be replaced.
- Request: Explain to a non-engineer why [EQUIPMENT] rated [KA] is unsafe with [KA] available fault current at [LOCATION].
- Deliver: plain-language explanation (what a fault is, interrupting rating, consequences of failure), a simple analogy, the fix options with costs in relative terms, and why it matters legally (NEC 110.9/110.10).

## Per-unit impedance worksheet
- ID: `per-unit-impedance-worksheet`
- Use when: Building a hand calc for verification.
- Request: Build a per-unit impedance worksheet with base [MVA] for this system: [ELEMENTS WITH DATA].
- Deliver: CSV-ready table (element, from, to, base kV, Z base, R pu, X pu, cumulative R, cumulative X, |Z|, X/R, I3ph kA) with the formulas for each column so it can be rebuilt in Excel.

## Generator fault contribution
- ID: `gen-fault-contribution`
- Use when: Standby or prime generator changes fault levels.
- Request: Calculate fault current with generator [KVA, V, X''d, X'd, X/R] operating alone and in parallel with utility [MVA SC] at bus [NAME].
- Deliver: subtransient and transient fault currents, SLG with generator grounding [METHOD], decrement over time, effect on downstream device duty and on protective device sensitivity (min fault), and remarks for arc flash.

## Utility data request letter
- ID: `utility-data-request-letter`
- Use when: You need fault data from the utility.
- Request: Draft a request to [UTILITY] for short-circuit data for service at [ADDRESS/ACCOUNT], service voltage [V], transformer [IF KNOWN].
- Deliver: a concise letter/email requesting 3ph and SLG fault current, X/R, max and min values, transformer kVA and %Z, upstream protective device data, and planned system changes, plus why each item is needed.

## Series rating evaluation
- ID: `series-rating-evaluation`
- Use when: Considering series-rated breakers to save cost.
- Request: Evaluate using series ratings for panel [NAME] with available fault [KA], upstream device [TYPE], downstream breakers [TYPE, RATINGS].
- Deliver: NEC 240.86 requirements (tested combinations, motor contribution limit, labeling), pros/cons vs fully rated, impact on selective coordination, and recommendation.

## MV breaker duty with high X/R
- ID: `mv-breaker-duty-high-x`
- Use when: MV breaker near a generator or large transformer.
- Request: Evaluate an MV circuit breaker [KV, RATED KA, STANDARD C37.04/C37.06] at bus with symmetrical fault [KA] and X/R [VALUE], local vs remote source contribution [DATA].
- Deliver: interrupting duty with multiplying factors per IEEE C37.010, close-and-latch (momentary) duty, comparison with ratings, and conclusions.

## Short-circuit section of a study report
- ID: `short-circuit-section-study-report`
- Use when: Writing the report narrative.
- Request: Write the short-circuit section of an electrical study report for [FACILITY] using these results [SUMMARY].
- Deliver: executive summary, scope and methodology (standards, software, scenarios), data sources and assumptions, results table, equipment evaluation, recommendations, and limitations, in professional report language.

## Effect of upsizing a utility transformer
- ID: `effect-upsizing-utility-xfmr`
- Use when: Utility will install a larger transformer.
- Request: Assess the impact of the utility replacing a [OLD KVA, %Z] transformer with [NEW KVA, %Z] serving our [SERVICE V, A] service.
- Deliver: before/after fault current at the service and key downstream buses, equipment now overdutied, arc flash direction of change, relabeling needs, and an action list.

## Inverter-based resource contribution
- ID: `inverter-based-resource-contribution`
- Use when: PV or battery added to a facility.
- Request: Determine the fault contribution of [PV/BESS] inverters [KVA, QUANTITY, MANUFACTURER FAULT DATA IF ANY] connected at [BUS].
- Deliver: typical contribution range, modeling approach, impact on equipment duty at the point of connection and service, and NEC 705 implications.

## Troubleshoot a breaker that failed to interrupt
- ID: `troubleshoot-breaker-that-failed-interrupt`
- Use when: Post-incident investigation.
- Request: Investigate a breaker failure during a fault: breaker [TYPE, RATING KA, AGE, MAINTENANCE HISTORY], location [BUS], estimated fault [KA, X/R], event description [DETAILS].
- Deliver: duty vs rating check including X/R, other contributing factors (maintenance, contact wear, misapplication), data to collect, and recommendations to prevent recurrence.

## Data collection checklist
- ID: `data-collection-checklist`
- Use when: Preparing a field walk for a study.
- Request: Create a field data collection checklist for a short-circuit / coordination / arc flash study at [FACILITY TYPE].
- Deliver: checklist by equipment type (utility, transformers, switchgear, panels, MCCs, cables, motors, generators, UPS) with fields to capture, photos required, safety notes (NFPA 70E), and a CSV template for the data.
