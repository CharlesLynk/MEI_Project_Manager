---
name: electrical-cost-estimating
description: Prepares electrical construction cost estimates and bids — quantity takeoff by CSI Division 26/27/28, labor units (NECA MLU approach) with condition factors, composite crew rates, material pricing and escalation, quotes for gear/fixtures, general conditions, overhead, profit, contingency and estimate class (AACE). Use when asked to "estimate this electrical job", "takeoff", "labor units", "bid recap", "price per square foot", "budget for a service upgrade", "check my bid", or "markup vs margin".
---
# Electrical Cost Estimating

Task templates: [tasks/electrical-cost-estimating.md](../tasks/electrical-cost-estimating.md)

## When to use
- Bidding electrical work (hard bid, negotiated, design-assist, GMP).
- Producing conceptual/budget estimates ($/ft², $/kVA, $/fixture) for owners and designers.
- Reviewing an estimate for missing scope, unrealistic labor or wrong markup.
- Pricing service upgrades, tenant fit-outs, EV charging, solar BOS, industrial installations.

## Inputs to ask for (if missing)
1. Drawings/specs revision and date; addenda; bid form and alternates/unit prices.
2. Project type, size (ft², kVA), occupancy, location (labor market, wage determination), union/open shop, prevailing wage.
3. Conditions: new vs. renovation, occupied building, working height, shifts, phasing, site access.
4. Labor rates: base wage + fringe + payroll taxes + insurance → burdened rate; crew mix.
5. Material pricing source (distributor quotes, price service), copper/aluminum basis date, quote validity.
6. Excluded/assigned scope: low voltage, fire alarm, utility fees, trenching, concrete pads, permits, temporary power.
7. Estimate purpose and class (AACE 56R-08 for building construction).

## Method
### Step 1 — Classify the estimate (AACE five-class system)
| Class | Design maturity (% of complete definition) | Typical method | Accuracy, building (AACE 56R-08, rev. 2020) | Accuracy, process (AACE 18R-97) |
|---|---|---|---|---|
| 5 | 0–2% | $/ft², $/kVA parametric | L −20% to −30%; H +30% to +50% | L −20% to −50%; H +30% to +100% |
| 4 | 1–15% | Assemblies, system $/unit | L −10% to −20%; H +20% to +30% | L −15% to −30%; H +20% to +50% |
| 3 | 10–40% | Semi-detailed takeoff | L −5% to −15%; H +10% to +20% | L −10% to −20%; H +10% to +30% |
| 2 | 30–75% | Detailed takeoff (bid/tender) | L −5% to −10%; H +5% to +15% | L −5% to −15%; H +5% to +20% |
| 1 | 65–100% | Detailed takeoff, firm quotes | L −3% to −5%; H +3% to +10% | L −3% to −10%; H +3% to +15% |
Ranges are ~80% confidence intervals after appropriate contingency (56R-08 Table 1). Use 56R-08 for buildings/general construction and 18R-97 for process/industrial plants. State class and range on every estimate.

### Step 2 — Quantity takeoff (organize by MasterFormat)
- 26 05 xx common work: conduit (by type/size, ft), fittings, boxes, supports, conductors (by size, ft — include makeup/slack ~5–10%), grounding.
- 26 2x distribution: switchboards, panelboards, transformers, disconnects (each) — usually quoted packages.
- 26 5x lighting: fixtures by type (each), controls.
- 26 27 26 wiring devices; 26 32 13 generators; 26 36 xx ATS; Div 27 communications; Div 28 fire alarm/security.
- Count from drawings with color coding; keep a takeoff log by sheet; check one-line vs. panel schedules vs. plans.

### Step 3 — Labor units
- Labor hours = Σ (quantity × labor unit). Use NECA Manual of Labor Units (Normal / Difficult / Very Difficult columns) or company historical units; units are per item or per 100 ft.
- Condition adjustments (multiply): working height above ~12 ft, congested/occupied space, renovation demo, small job, weather, overtime, distance from storage. Typical combined factors 1.05–1.40; document each.
- Add non-installation labor: layout, material handling, supervision (if not in the rate), testing/labeling, punch, as-builts — often 8–15% of direct labor.

Example condition-factor build-up (document the reason for each):
| Condition | Factor | Reason |
|---|---|---|
| Working height 12–20 ft (lifts) | 1.10 | Lift moves, material hoisting |
| Occupied building, after-hours access | 1.10 | Restricted hours, daily cleanup |
| Renovation with demo and tracing | 1.15 | Existing circuits traced before removal |
| Small job (< 500 h) | 1.05 | Mobilization share |
Factors multiply: 1.10 × 1.10 = 1.21 (not 1.20); avoid stacking factors that already sit inside the "Difficult" column.

### Step 4 — Labor cost
- Burdened rate = (base wage + fringe) × (1 + payroll taxes and insurance %) ; composite crew rate = Σ(rate × count)/Σ count (e.g., 1 foreman + 4 JW + 2 apprentices).
- Escalate for wage agreements falling inside the job duration.
- Composite example: foreman $118 × 1 + journeyman $96 × 4 + apprentice $62 × 2 = $626 / 7 = $89.4/h; check the mix matches the crew density and the apprentice ratio allowed by the agreement.

### Step 5 — Material
- Price from current distributor quotes; apply copper/aluminum price clause or escalation allowance (copper wire pricing is volatile; quote validity often 24–72 h).
- Waste/scrap: conduit 3–5%, wire 5–10%; small materials (fittings, connectors, tape) as % of material or itemized.
- Sales tax per state; freight for gear.

### Step 6 — Quotes and subcontracts
- Gear, lighting, generator, fire alarm: compare ≥ 2 quotes on a leveled bid sheet (scope inclusions/exclusions, lead time, startup, spares).
- Add handling markup on subs (often 5–10%) and their bonds.

### Step 7 — Indirects and general conditions
Project management, supervision, trucks, small tools (often 2–5% of labor), lifts/equipment rental, temporary power, permits and inspections, testing agency (NETA), engineering for design-build, bonds (~0.5–3% depending on size and credit), insurance, cleanup, storage.

### Step 8 — Overhead, profit, contingency
- Overhead (company G&A) as % of cost or per labor hour.
- Margin vs. markup: price = cost / (1 − margin); markup = margin / (1 − margin). 10% margin = 11.1% markup.

| Target margin | Equivalent markup on cost |
|---|---|
| 5% | 5.26% |
| 8% | 8.70% |
| 10% | 11.11% |
| 15% | 17.65% |
| 20% | 25.00% |
- Contingency by risk, not habit: design completeness, renovation unknowns, escalation; disclose or carry internally per contract.

### Step 9 — Bid recap and sanity checks
- $/ft² by building type, labor hours/ft², material:labor ratio (often ~40:60 to 60:40 depending on gear content), $/fixture, $/device, crew size vs. schedule.
- Compare with historical jobs; RSMeans-style parametric data for Class 4–5 checks.

### Step 10 — Bid qualifications
List inclusions, exclusions, assumptions, alternates, unit prices, validity, escalation clause, lead times, and clarifications in the proposal (hand-off to electrical-sales for the cover letter).

### Step 11 — Scope-gap checklist (often missed)
| Area | Items |
|---|---|
| Service | Utility fees, CT cabinet, meter base, primary conductors, transformer pad, grounding grid |
| Temporary | Temp power and lighting, generator rental and fuel, relocation of temp |
| Site | Trenching, backfill, concrete encasement, handholes, site lighting bases, core drilling |
| Code/AHJ | Permits, inspections, seismic bracing, firestopping, fire-rated assemblies |
| Testing | NETA ATS, megger records, GFP test (230.95(C)), coordination/arc-flash study, labeling |
| Systems | Mechanical equipment connections, control wiring by whom, fire alarm interfaces, BMS, EV chargers |
| Closeout | As-builts, O&M, training, attic stock, warranty labor |
Confirm each line is included, excluded or by others in the bid qualifications.

### Step 12 — Bid-day checklist
- All addenda acknowledged on the bid form; alternates and unit prices filled in.
- Late quotes plugged with documented allowances, not blanks; scope of each plug written down.
- Bond, insurance and licensing requirements met; prevailing wage determination attached if public.
- Final recap reviewed by a second estimator: hours, $/ft², material:labor ratio, markup vs. margin.
- Price, validity, escalation clause and exclusions identical on bid form, proposal letter and recap.

## Checks & common mistakes
- Missing addenda or alternates; drawing scale errors on takeoff.
- Feeder lengths measured straight-line without vertical drops and routing (add 10–20% or route properly).
- Applying Normal units to renovation/occupied work.
- Forgetting testing, labeling (NEC 110.16/110.24), seismic bracing, firestopping, temporary power, commissioning support.
- Copper price from last month; quote validity shorter than bid validity.
- Markup applied as margin (underpricing).
- Crew size and duration incompatible with the GC's schedule.
- Excluding utility company charges without stating it.
- Quoting an accuracy range from 18R-97 (process) on a building estimate, or omitting the class entirely.
- Labor units from one source mixed with condition factors calibrated for another.
- Gear quotes accepted without checking included startup, testing, freight, offloading and rigging.
- Feeder wire priced per foot of conduit instead of per conductor (× conductors × sets).
- Escalation ignored on long-lead gear priced at bid but released 9–12 months later.

## Output template
```markdown
# Electrical Estimate — [Project] — [Bid date] — Class [__]
**Documents:** [Dwgs/specs rev, addenda] | **Location:** [__] | **Labor basis:** [union/open/prevailing]
## 1. Summary
| Category | Labor hrs | Labor $ | Material $ | Equip $ | Subs/Quotes $ | Total $ |
## 2. Takeoff by division/system (quantities & units)
## 3. Labor units & condition factors applied
## 4. Quotes (leveled)
| Package | Vendor A | Vendor B | Selected | Notes |
## 5. Indirects / general conditions
## 6. Overhead, profit, bond, contingency
## 7. Sanity checks ($/ft², hrs/ft², ratios vs history)
## 8. Inclusions / exclusions / assumptions / alternates
```

## Standards referenced
AACE International RP 56R-08 (building and general construction estimate classes) and 18R-97, CSI MasterFormat Divisions 26, 27, 28, NECA Manual of Labor Units (MLU) methodology, NECA 1, RSMeans Electrical Cost Data (parametric checks), NFPA 70 (NEC), Davis-Bacon Act (29 CFR Part 5) for prevailing wage.

## Worked example
Tenant fit-out, 20,000 ft² office, 480/277 V, Class 2 estimate. (Labor units below are example company units, not NECA values.)
- Labor: 3/4 in EMT branch 9,500 ft × 5.0 h/100 ft = 475 h; #12 THHN 32,000 ft × 0.65 h/100 ft = 208 h; 2x4 LED troffers 260 × 0.9 h = 234 h; devices 340 × 0.4 h = 136 h; panels/transformer set and terminations 90 h; fire alarm devices (sub) excluded. Direct 1,143 h × 1.15 (occupied building, 2nd floor height OK) = 1,314 h; + 12% non-installation = 1,472 h.
- Composite rate $92/h → labor $135,400.
- Material: $118,000 + 5% waste/small material $5,900 + 8% tax $9,900 = $133,800. Lighting fixtures quote $64,000. FA sub $38,000 + 5% = $39,900.
- Indirects: lift rental, tools, permits, PM: $21,500. Direct + indirect = $394,600.
- Overhead 10% → $434,100; profit 8% margin → 434,100/0.92 = $471,800.
- Sanity: $23.6/ft², 0.074 h/ft² — within company history for office fit-out ($20–28/ft²). Bid $472,000; valid 30 days; copper escalation clause; utility fees excluded.
- Accuracy statement (Class 2, 56R-08): −5% to −10% / +5% to +15% → expected cost range roughly $425,000–$543,000 at the high-end bounds; carry contingency per risk register.

### Worked example 2 — Class 5 budget for a service upgrade
Owner asks for a budget: replace a 1,200 A, 480Y/277 V service with 3,000 A (switchboard, new utility transformer pad and CT cabinet, 120 ft of feeders), occupied plant, no drawings.
- Parametric from company history (example values, not published data): comparable 2,000–4,000 A service replacements $210–$290 per ampere installed (incl. gear, feeders, shutdown premium) → 3,000 A × $250 = $750,000 point value.
- Adders not in the historical set: utility CIAC (owner-paid, excluded), temporary generator for 2 shutdown nights $18,000 → $768,000.
- Class 5 range (56R-08): −20% to −30% / +30% to +50% → state "$538,000–$1,152,000; point $768,000" and list the assumptions (gear lead time, utility fees, structural pad).
- Recommend funding a 15% design to reach Class 4 before the capital request.
