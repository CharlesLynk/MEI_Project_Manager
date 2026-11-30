# Electrical Cost Estimating - task templates

Method and reference data: [topics/electrical-cost-estimating.md](../topics/electrical-cost-estimating.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Detailed bid estimate
- ID: `detailed-bid-est`
- Use when: Bidding a full set of drawings.
- Request: Prepare a detailed electrical estimate for [PROJECT TYPE, FT2, SERVICE SIZE] from takeoff [PASTE QUANTITIES BY ITEM], labor units [COMPANY UNITS OR NECA COLUMN], conditions [NEW/RENOVATION/OCCUPIED/HEIGHT], composite rate [USD/H], material pricing [SOURCE], quotes [GEAR/LIGHTING/SUBS].
- Deliver: estimate summary by system (hours, labor, material, quotes, indirects), markups (overhead, profit as margin), bid total, sanity checks ($/ft2, hrs/ft2), and qualifications.

## Conceptual budget ($/ft2)
- ID: `conceptual-budget-ft2`
- Use when: Owner needs a number before design.
- Request: Prepare a Class 5/4 conceptual electrical budget for [BUILDING TYPE, FT2, LOCATION, SPECIAL SYSTEMS: generator, UPS, EV, solar]. Use parametric $/ft2 ranges and system allowances, adjusted for location and market.
- Deliver: budget table by system with low/likely/high, AACE class and accuracy range, key assumptions and exclusions.

## Takeoff checklist from drawings
- ID: `takeoff-checklist-from-drawings`
- Use when: Making sure nothing is missed.
- Request: Create a takeoff checklist for electrical drawings [SHEET LIST] and specs [SECTIONS]: devices, fixtures, branch conduit/wire, feeders (with vertical drops and routing allowances), gear, grounding, site work, low voltage, fire alarm, testing, labeling.
- Deliver: checklist by MasterFormat section with units of measure and a cross-check list (one-line vs. panel schedules vs. plans).

## Feeder estimate
- ID: `elec-cost-feeder-est`
- Use when: Pricing feeders from a one-line.
- Request: Estimate feeders from this one-line/feeder schedule [PASTE: FROM, TO, SETS, CONDUCTOR SIZE, CONDUIT SIZE, LENGTH]. Add routing allowance [%], wire makeup [%], terminations, pulling setup. Use labor units [UNITS OR ASSUMPTIONS] and pricing [CU PRICE BASIS].
- Deliver: feeder-by-feeder table (conduit ft, wire ft, hours, material $, labor $) and totals.

## Apply condition factors
- ID: `apply-condition-factors`
- Use when: Renovation in an occupied building.
- Request: Adjust base labor hours [HOURS BY SYSTEM] for conditions: [WORKING HEIGHT, OCCUPIED SPACE, AFTER-HOURS WORK, DEMOLITION, CONGESTION, SMALL JOB, WEATHER].
- Deliver: factor table with justification for each, combined factor per system, adjusted hours, and a sensitivity range (low/high).

## Composite crew rate
- ID: `composite-crew-rate`
- Use when: Building labor rates for a bid.
- Request: Calculate a burdened composite crew rate for crew [FOREMAN/JW/APPRENTICE COUNTS] with base wages [USD/H], fringes [USD/H], payroll taxes [%], workers comp [%], general liability [%], and wage increases during job [DATES/%].
- Deliver: burdened rate per classification, composite rate, and escalated rate by year.

## Level vendor quotes
- ID: `level-vendor-quotes`
- Use when: Comparing switchgear or lighting packages.
- Request: Level these quotes for [PACKAGE] [PASTE VENDOR QUOTES: PRICE, INCLUSIONS, EXCLUSIONS, LEAD TIME, FREIGHT, STARTUP, VALIDITY]. Normalize scope to the specification [KEY REQUIREMENTS].
- Deliver: leveling table with adjustments, normalized totals, risks, and recommendation.

## Review an estimate for errors
- ID: `review-est-errors`
- Use when: Second set of eyes before bid day.
- Request: Review this electrical estimate [PASTE SUMMARY AND KEY LINES] for [PROJECT]. Check scope gaps vs. drawings/specs [NOTES], labor unit realism, condition factors, material pricing date, markups (margin vs. markup), indirects, bonds/insurance, and ratios vs. history [HISTORICAL $/FT2].
- Deliver: findings table (item, issue, $ impact), corrected total, and go/no-go comments.

## Change order estimate
- ID: `change-order-est`
- Use when: Pricing a revision on an active job.
- Request: Estimate change order [DESCRIPTION/BULLETIN] with added/deleted quantities [LIST], current job productivity [FACTOR], rates [USD/H], material [PRICES], markups per contract [%], and impacts (rework, demo, out-of-sequence).
- Deliver: add/deduct breakdown, net price, time impact, and backup for the GC reviewer.

## Unit prices for the bid form
- ID: `unit-prices-bid-form`
- Use when: Bid form asks for unit prices.
- Request: Develop unit prices for [ITEMS: e.g., add/deduct duplex receptacle, 2x4 fixture, 100 ft 3/4 in EMT with 3#12] under [CONDITIONS]. Include labor, material, small material, overhead and profit.
- Deliver: unit price table with build-up per item and notes on when the unit price does not apply.

## Service upgrade budget
- ID: `service-upgrade-budget`
- Use when: Customer wants a bigger service.
- Request: Estimate a service upgrade from [EXISTING A/V] to [NEW A/V] for [BUILDING TYPE], including utility coordination, new gear [TYPE], service conductors [LENGTH], grounding, temporary power, shutdown work, permits, and utility fees [IF KNOWN].
- Deliver: estimate with ranges, timeline (including gear lead time), exclusions, and owner decisions needed.

## EV charging installation estimate
- ID: `ev-charging-installation-est`
- Use when: Pricing Level 2 / DCFC chargers.
- Request: Estimate installation of [QUANTITY] [LEVEL 2/DCFC] chargers at [SITE TYPE] with service capacity [A/V], distance to parking [FT], trenching [Y/N, LENGTH], load management option [Y/N].
- Deliver: estimate by component (gear, feeders, trenching, pads, chargers, commissioning), NEC Article 625 notes, utility upgrade risk, and price per port.

## Material escalation analysis
- ID: `material-escalation-analysis`
- Use when: Copper prices moving during bid validity.
- Request: Assess copper/aluminum escalation risk for estimate with wire/cable material [USD], copper basis [USD/LB AND DATE], bid validity [DAYS], project duration [MONTHS], buy-out timing [DATE].
- Deliver: exposure at +/- [X]% price moves, recommended escalation clause language, and allowance or hedge strategy.

## Bid qualifications letter
- ID: `bid-qualifications-letter`
- Use when: Defining what is in and out of the price.
- Request: Write bid qualifications for electrical bid [PROJECT] with inclusions [LIST], exclusions [LIST], assumptions [LIST], alternates [LIST], unit prices [LIST], validity [DAYS], lead times [ITEMS].
- Deliver: numbered qualification list in contractual language and a short cover note.

## Estimate vs. actual post-mortem
- ID: `est-vs-actual-post-mortem`
- Use when: Learning from a finished job.
- Request: Compare estimate vs. actual for completed job [PROJECT] using [ESTIMATED HOURS/MATERIAL BY CODE] and [ACTUALS BY CODE], plus change orders [LIST].
- Deliver: variance table by code, root causes, revised company labor units recommendations, and lessons-learned list for future bids.

## Alternates pricing
- ID: `alternates-pricing`
- Use when: Bid includes multiple alternates.
- Request: Price bid alternates [LIST: e.g., upgrade lighting controls, add generator, LED site lighting] relative to base bid [BASE SCOPE].
- Deliver: add/deduct for each alternate with build-up, interactions between alternates, and recommendations on which to highlight to the owner.

## Design-build estimate with engineering
- ID: `design-build-est-engineering`
- Use when: Pricing a design-build electrical package.
- Request: Prepare a design-build electrical price for [PROJECT] at [DESIGN MATURITY %] including engineering hours [DISCIPLINE/HOURS], permitting, design contingency [%], construction estimate from [SCHEMATIC DATA].
- Deliver: GMP-style breakdown (design, construction, contingency, fee), assumptions, and design decisions that would move the price most.

## Owner's estimate review
- ID: `owners-est-review`
- Use when: Owner received an electrical bid that looks high.
- Request: Acting for the owner, review contractor bid [USD AND BREAKDOWN] for [PROJECT] against an independent check ([FT2], scope [SUMMARY], market [LOCATION]).
- Deliver: comparison table, items appearing high or missing, questions to send the bidder, and negotiation targets.

## Lighting retrofit estimate
- ID: `lighting-retrofit-est`
- Use when: Pricing an LED retrofit.
- Request: Estimate an LED retrofit of [FIXTURE COUNTS BY TYPE] with options [RETROFIT KIT vs. NEW FIXTURE], controls [YES/NO], working height [FT], after-hours [Y/N], disposal of lamps/ballasts.
- Deliver: installed cost per option, labor hours, disposal costs, and energy savings inputs needed for a payback.

## Quick hours check
- ID: `quick-hours-check`
- Use when: Sanity check of one line item.
- Request: Quick check: [QUANTITY] of [ITEM] under [CONDITIONS]; my estimate shows [HOURS].
- Deliver: reasonable hour range with stated assumptions, whether mine is high/low/OK, and the main factor that could change it.
