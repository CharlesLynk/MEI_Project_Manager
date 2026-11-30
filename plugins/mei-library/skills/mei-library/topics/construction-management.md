---
name: construction-management
description: Manages electrical construction projects from the electrical contractor or owner's side — CPM scheduling, manpower loading, submittals/RFIs, change orders and claims, earned value (CPI/SPI/EAC), productivity tracking, schedule of values and pay applications, safety (OSHA 1926 Subpart K, NFPA 70E) and closeout. Use when asked to "build a schedule", "manpower curve", "earned value report", "price a change order", "write an RFI", "delay/impact claim", "pay application", "lookahead schedule" or "project closeout".
---
# Electrical Construction Management

Task templates: [tasks/construction-management.md](../tasks/construction-management.md)

## When to use
- Planning and controlling electrical scope on a construction project (EC project manager, owner's rep, CM).
- Building or reviewing a CPM schedule and manpower loading for Div 26/27/28 work.
- Tracking cost and progress with earned value and labor productivity.
- Managing RFIs, submittals, change orders, delay notices and claims.
- Preparing schedule of values (SOV), monthly pay applications and closeout.

## Inputs to ask for (if missing)
1. Contract: prime/sub, form (AIA A201/A401, ConsensusDocs, custom), price type (lump sum, GMP, T&M, unit price), retainage, notice periods.
2. Scope and budget: estimate by cost code (labor hours, material, equipment, subs), contract value.
3. Master schedule from GC/owner; milestones (energization, permanent power, substantial completion).
4. Crew data: journeyman/apprentice mix, burdened rates, shift/overtime rules, union/prevailing wage (Davis-Bacon).
5. Progress data: % complete by cost code, hours spent, quantities installed.
6. Long-lead equipment status: switchgear, transformers, generators, lighting packages.

## Method
### Step 1 — Work breakdown and cost codes
Break scope by area/level and system: underground/slab, rough-in (conduit, boxes), feeders, branch wiring, gear setting, terminations, devices/fixtures, low voltage, testing, punch. Align cost codes with the estimate and SOV.

### Step 2 — CPM schedule
- Activities with durations = labor hours / (crew size × hours/day × productivity factor).
- Forward pass: ES, EF = ES + D. Backward pass: LF, LS = LF − D. Total float TF = LS − ES; critical path TF = 0.
- Typical electrical drivers: utility service and permanent power date, switchgear lead time (often 30–60+ weeks; verify current market), inspections (in-wall, above-ceiling), ceiling close-in, energization, Cx.
- Use 3-week lookahead schedules for field coordination; update the CPM monthly.

### Step 3 — Manpower loading
- Peak crew ≈ total hours × peak factor / (duration in weeks × 40); plot S-curve.
- Avoid stacking: crew density limits (e.g., ~250–350 ft² per worker in congested areas is a common planning assumption).
- Overtime loss: sustained 50–60 h weeks reduce productivity; account for it (NECA and MCAA publish overtime/productivity studies).

### Step 4 — Earned value (ANSI/EIA-748 concepts)
| Metric | Formula |
|---|---|
| Planned value PV | Budgeted cost of work scheduled |
| Earned value EV | % complete × budget (BAC) |
| Actual cost AC | Cost incurred |
| Cost variance CV | EV − AC |
| Schedule variance SV | EV − PV |
| CPI / SPI | EV/AC ; EV/PV |
| EAC (CPI continues) | BAC / CPI (= AC + (BAC − EV)/CPI) |
| EAC (remaining work at budget) | AC + (BAC − EV) |
| EAC (CPI×SPI) | AC + (BAC − EV)/(CPI × SPI) |
| EAC (bottom-up) | AC + new ETC estimate |
| ETC / VAC | EAC − AC ; BAC − EAC |
| TCPI (to meet BAC) | (BAC − EV)/(BAC − AC) |
| TCPI (to meet a new EAC) | (BAC − EV)/(EAC − AC) |
| % complete / % spent | EV/BAC ; AC/BAC |
Labor productivity factor PF = earned hours / actual hours (< 1.0 = losing).
Use quantity-based % complete (ft of conduit, terminations) not "gut feel".

### Step 4a — Measuring % complete (rules of credit)
| Activity | Rule of credit |
|---|---|
| Conduit, cable tray, feeders | Installed quantity / budget quantity (ft) |
| Wire pulls | 0% staged, 50% pulled, 90% terminated, 100% megger-tested |
| Gear setting | 10% received, 40% set and anchored, 70% bused/feeders landed, 90% tested, 100% energized |
| Lighting fixtures, devices | Installed count / budget count (trim-out credit after test) |
| Testing and punch | Milestone-weighted; never credit before witnessed |
Earned hours = Σ (% complete × budget hours) per cost code; reconcile to installed quantities monthly.

### Step 5 — RFIs and submittals
- RFI: one question, reference drawing/spec, proposed solution, cost/schedule impact flag, required response date.
- Submittal log by spec section (26 05 19 conductors, 26 24 13 switchboards, etc.); track review time against contract (often 10–14 days); long-lead items first.

### Step 6 — Change orders
- Write a notice within the contract period (AIA A201 Article 7 changes; Article 15 claims, typically 21 days).
- Price: labor hours (estimating units adjusted for condition) × burdened rate + material + equipment + subs + markup (OH&P per contract) + bond/insurance + time extension.
- Include impact costs where justified: loss of productivity (cumulative impact, stacking, overtime), extended general conditions; support with measured-mile analysis when possible.
- Measured mile: pick an unimpacted period/area of the same work (same crew type, same cost code); PF_unimpacted vs. PF_impacted → lost hours = actual hours_impacted − earned hours_impacted / PF_unimpacted. Exclude contractor-caused inefficiency and bid errors.
- Track: potential change order (PCO) → change order request (COR) → executed CO; never proceed on verbal direction without written authorization or a directive (CCD).

COR pricing sheet (one line per element):
| Element | Basis | Example |
|---|---|---|
| Direct labor | Hours × condition factor × burdened rate | 120 h × 1.15 × $98 |
| Material | Quotes + tax + waste | Quote #, validity date |
| Equipment | Rental rate × duration | Lift, 2 weeks |
| Subcontract | Sub quote + handling markup | Per contract % |
| Supervision / GC extension | Only if time is extended | Daily GC rate × days |
| OH&P | Contract-stated % | e.g., 10% / 5% tiers |
| Bond / insurance | Rate × change value | Per carrier |
| Time | Fragnet result, calendar days | Requested extension |

### Step 7 — Pay applications
- SOV line items mirror cost codes; bill earned % complete plus stored materials (with proof of insurance/bill of sale).
- Retainage (often 5–10%); conditional/unconditional lien waivers per state law; certified payroll on public work.

### Step 8 — Safety and quality
- OSHA 29 CFR 1926 Subpart K (electrical), 1926.417 LOTO, NFPA 70E energized work permits; daily JHAs.
- Quality: installation inspections before cover-up, torque marking, phase and labeling checks, megger testing before energization.

### Step 9 — Closeout
Punch list, as-built/record drawings, O&M manuals, warranties, training, attic stock, final inspection/CO, release of retainage, final lien waiver, lessons learned.

### Step 10 — Daily records and delay documentation
- Daily report: date, weather, crew by classification and hours by cost code, work areas, deliveries, inspections, visitors, delays/obstructions, directives received, safety observations, photos.
- Delay log: event, start/end, activities affected, cause (owner/GC/EC/excusable), notice sent (date), linked RFI/CO.
- Schedule impact: fragnet inserted into the current update (time impact analysis per AACE RP 29R-03 / 52R-06 concepts); concurrent delays identified.
- Monthly: reconcile manpower logs with payroll; reconcile installed quantities with billed % complete.

### Step 11 — Lookahead and coordination meeting
| Week | Area | Activity | Crew | Constraints (RFI, material, inspection, other trades) | Ready? |
|---|---|---|---|---|---|
- Release work only when constraints are cleared (pull-planning / Last Planner concept); track percent plan complete (PPC) weekly; target ≥ 80%.
- Coordinate with mechanical/plumbing for above-ceiling sequencing; in-wall and above-ceiling inspections are hard hold points.

## Checks & common mistakes
- Schedule with no logic ties (open ends) or constraints masking the critical path.
- % complete from cost spent rather than quantities installed.
- Late or missing change notices — rights waived under the contract.
- Pricing change orders at "normal" productivity when the work is out of sequence.
- Ignoring switchgear/transformer lead times until after award.
- Overbilling (front-loading) creates cash flow risk and credibility issues; underbilling hides losses.
- Not tracking owner-caused delays daily (dated photos, daily reports, manpower logs).
- Energizing without NETA testing and without the AHJ inspection.
- Using EAC = BAC/CPI on a job where the overrun was a one-time event (use AC + (BAC − EV) and explain).
- SPI trending to 1.0 at the end of every job regardless of delay — use the CPM, not SPI, for late projects.
- Retainage and stored-material billing rules ignored (insurance, bonded storage, title transfer).
- Measured-mile periods chosen with different work or crews, so the comparison does not survive a claim review.

## Output template
```markdown
# Project Status Report — [Project] — Period ending [__]
**Contract value:** $[__] | **Approved COs:** $[__] | **Pending COs:** $[__]
## 1. Schedule
| Milestone | Baseline | Forecast | Variance (days) | Critical? |
## 2. Earned value (by cost code)
| Code | BAC | PV | EV | AC | CPI | SPI | EAC | VAC |
## 3. Labor productivity
| Code | Budget hrs | Earned hrs | Actual hrs | PF | Trend |
## 4. Manpower (actual vs plan, 6-week forecast)
## 5. RFIs / submittals (open, overdue, critical)
## 6. Change log (PCO/COR/CO)
| No. | Description | Status | $ | Days |
## 7. Safety (incidents, near misses, audits)
## 8. Risks & actions
```

## Standards referenced
AIA A201-2017 (Art. 7 changes, Art. 9 payments, Art. 15 claims), AIA A401-2017, ConsensusDocs 750, CSI MasterFormat Divisions 26/27/28, ANSI/EIA-748 (EVMS), PMI PMBOK Guide, AACE RP 29R-03 (forensic schedule analysis), OSHA 29 CFR 1926 Subpart K, NFPA 70E-2024, NFPA 70 (NEC), NECA 1 (Standard for Good Workmanship in Electrical Construction).

## Worked example
Electrical subcontract, BAC $2,400,000 (labor 18,000 h). Month 6 of 12:
- PV = $1,300,000; EV (quantity-based 50%) = $1,200,000; AC = $1,360,000.
- CV = −$160,000; SV = −$100,000; CPI = 1.20/1.36 = 0.882; SPI = 1.20/1.30 = 0.923.
- EAC = 2,400,000/0.882 = AC + (BAC − EV)/CPI = 1,360,000 + 1,200,000 × 1.36/1.20 = $2,720,000 → VAC = −$320,000. (Rounding CPI to 0.88 first gives $2,727,000 — compute from unrounded values.) TCPI = 1,200,000/1,040,000 = 1.15 (unlikely to recover without change orders).
- EAC (CPI×SPI) = 1,360,000 + 1,200,000/(0.882 × 0.923) = $2,833,000 — the pessimistic bound.
- Labor: earned 8,600 h, actual 9,900 h → PF = 0.87. Root cause: ceiling grid installed ahead of electrical rough-in in Levels 3–4 (out-of-sequence, GC-directed).
- Action: notice of delay/disruption issued within 21 days; measured-mile: Level 2 PF 1.02 vs. Levels 3–4 PF 0.74 → impact 1,150 h × $98 = $112,700 + markup → submitted COR #14.

### Worked example 2 — activity duration, float and peak crew
Feeder pull and termination for a 2,000 A switchboard: 640 budget hours, crew of 4, 8 h/day, planned productivity factor 0.9.
- Duration = 640 / (4 × 8 × 0.9) = 22.2 → 23 working days.
- Logic: gear set (ES day 10, D 5) → feeders (D 23) → test (D 3) → energize. Forward pass: feeders ES 15, EF 38; test ES 38, EF 41. Energization milestone LF = 45 → test LS 42, feeders LF 42, LS 19 → TF = 19 − 15 = 4 days.
- Overall electrical: 18,000 h over 40 weeks with peak factor 1.5 → peak crew ≈ 18,000 × 1.5 / (40 × 40) = 16.9 → plan 17 electricians at peak; check area density on the busiest floor before committing.
