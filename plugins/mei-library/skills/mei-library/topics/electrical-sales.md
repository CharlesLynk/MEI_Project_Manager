---
name: electrical-sales
description: Supports technical sales of electrical products, engineering services and contracting work — account and opportunity qualification, specification selling (basis of design, or-equal, substitution requests), value/ROI justification (payback, NPV, TCO), proposals and quote follow-up, pricing and discount discipline, competitive positioning, pipeline management, and service-agreement upsell (NFPA 70B, arc-flash studies, IR, EV, solar, PF correction). Use when asked to "write a sales proposal", "qualify this opportunity", "build an ROI case", "get our product specified", "handle a price objection", "follow up on a quote", "sales pipeline review" or "pitch a maintenance contract".
---
# Electrical Sales

Task templates: [tasks/electrical-sales.md](../tasks/electrical-sales.md)

## When to use
- Electrical contractors, engineering firms, manufacturers' reps, distributors and OEMs selling to facility owners, GCs, engineers and utilities.
- Turning a technical solution into a business case the economic buyer can approve.
- Getting a product specified as basis of design (BOD) or listed as an approved equal.
- Writing proposals, cover letters, follow-ups and objection responses.
- Reviewing the pipeline and forecasting.

## Inputs to ask for (if missing)
1. What you sell: product line, service (testing, studies, maintenance), or installation contracting; differentiators with proof.
2. Customer: industry, facility type, decision-making unit (economic buyer, technical evaluator, user, specifier/engineer, purchasing, GC).
3. Customer problem and trigger event: outage, insurance finding, NFPA 70B/70E compliance, expansion, energy cost, utility rebate deadline.
4. Technical data: loads, existing equipment, energy use, failure history, quotes.
5. Commercial: budget, procurement path (hard bid, negotiated, sole source, cooperative contract), timing, competitors.
6. Pricing: cost, target margin, discount authority, payment terms.

## Method
### Step 1 — Qualify the opportunity
Use a framework such as MEDDICC or BANT; score each element 0–2:
| Element | Question |
|---|---|
| Metrics | What measurable outcome (downtime $, kWh, compliance) does the customer need? |
| Economic buyer | Who signs and have we met them? |
| Decision criteria | Technical and commercial criteria, written? |
| Decision process | Steps, approvals, dates, procurement rules |
| Identify pain | Consequence of doing nothing |
| Champion | Who sells for us internally? |
| Competition | Incumbent, alternatives, "do nothing" |
Pursue if score ≥ ~9/14 or a gap can be closed with a specific action.

### Step 2 — Discovery questions (SPIN)
- Situation: equipment age, last maintenance/testing date, study dates.
- Problem: nuisance trips, IR findings, overloaded transformers, PF penalties.
- Implication: cost of 1 hour of downtime, insurance exposure, OSHA citation risk, lost production.
- Need-payoff: "If outages were reduced by X, what is that worth?"

### Step 3 — Value case
- Simple payback = installed cost / annual savings.
- NPV = Σ (net savings_t / (1 + i)^t) − initial cost; IRR where NPV = 0.
- TCO = purchase + installation + energy + maintenance + downtime risk − residual.
- Risk value: probability of failure × consequence ($) before vs. after.
- Typical electrical value drivers: energy (LED, VFD, high-efficiency transformers per DOE 10 CFR 431), demand/PF penalties, avoided outages, compliance (NFPA 70B/70E), insurance premiums, utility rebates/tax incentives. Tax status (2026): §179D does not apply to property whose construction begins after June 30, 2026 (P.L. 119-21, "One Big Beautiful Bill Act"); clean-electricity credits (§48E) for wind/solar were also curtailed — confirm start-of-construction and placed-in-service dates with the customer's tax advisor before putting incentives in a value case.
- Present-value factors for level annual savings (uniform series, P/A):
| Years | 6% | 8% | 10% |
|---|---|---|---|
| 3 | 2.673 | 2.577 | 2.487 |
| 5 | 4.212 | 3.993 | 3.791 |
| 10 | 7.360 | 6.710 | 6.145 |
| 15 | 9.712 | 8.559 | 7.606 |
NPV = annual savings × P/A − initial cost (add escalation, maintenance, and replacement items year by year when they matter).

### Step 4 — Specification selling
- Engage the consulting engineer early: CEU/lunch-and-learn, product data, CAD/BIM objects, guide specs in CSI 3-part format.
- Goal: named as BOD or listed manufacturer; otherwise prepare a substitution request per Division 01 (01 25 00): comparison table proving equal or better performance, listing (UL), dimensions, lead time, cost impact.
- Watch for "or equal" vs. "no substitutions" language and prior-approval deadlines (often 10 days before bid).

### Step 5 — Proposal and pricing
- Structure: executive summary (customer problem → solution → outcome → investment), scope, deliverables, schedule, price, terms, assumptions/exclusions, references.
- Options: good/better/best tiers; price anchoring with the full solution first.
- Margin discipline: price = cost / (1 − margin); define walk-away price before negotiation; trade concessions (term, scope, payment) instead of giving discounts.
- Hand-off to electrical-cost-estimating for the cost basis; to client-relations after award.

### Step 6 — Objection handling
| Objection | Approach |
|---|---|
| "Too expensive" | Reframe to TCO/risk; unbundle; phase the work; compare like-for-like scope |
| "We use another vendor" | Ask what they would improve; offer a pilot or second-source role |
| "Not in budget" | Fit to next budget cycle; financing/leasing/ESPC; rebates |
| "Engineer specified X" | Substitution request with equality proof; value engineering |
| "We'll do it in-house" | Qualified-person and 70E/70B burden, test equipment, NETA certification |

### Step 7 — Follow-up and pipeline
- Follow up within 48 h of proposal with a clarification meeting; mutual action plan with dates.
- Pipeline stages with probability: Lead 10% → Qualified 25% → Proposal 50% → Negotiation 75% → Won/Lost.
- Weighted forecast = Σ value × probability; coverage ≥ 3× quota is a common target.
- Track win rate, average deal size, cycle time; run win/loss reviews.

- Example forecast: 4 proposals × $250k at 50% + 2 negotiations × $400k at 75% + 6 qualified × $120k at 25% = $500k + $600k + $180k = $1.28M weighted.

### Step 8 — Recurring revenue
Convert projects into service agreements: annual IR scan, NFPA 70B EMP and Condition-based maintenance, 5-year arc-flash study updates, generator/UPS PM, power quality monitoring.

### Step 9 — Outreach and follow-up cadence
| Day | Touch | Content |
|---|---|---|
| 0 | Proposal sent | Executive summary + one-page value case |
| 2 | Call | Walk through scope, confirm decision process and date |
| 7 | Email | Answer open questions; add a relevant case study/reference |
| 14 | Call/meeting | Address objections; propose mutual action plan |
| 30 | Email | Quote validity reminder; material/lead-time changes |
| Lost | Call | Win/loss interview; stay on bidders list |
Keep each email under ~150 words, one clear ask, and log every touch in the CRM.

### Step 10 — One-page value case (CFO format)
| Line | Content |
|---|---|
| Problem | One sentence, in dollars or risk (e.g., "$26k/yr PF penalty; switchgear 38 years old, no test record") |
| Solution | Scope in one sentence; standards met (NFPA 70B, NEC) |
| Investment | Installed price, options, financing |
| Return | Annual savings, payback, NPV at the customer's hurdle rate, IRR |
| Risk reduction | Probability × consequence before/after, with the customer's own numbers |
| Proof | Two references of similar size, measurement plan (IPMVP option) |
| Decision needed | Approval, date, who signs |

## Checks & common mistakes
- Selling features ("90 kAIC", "arc-resistant") without translating to business outcomes.
- Discounting before qualifying the buyer and the decision process.
- No contact with the economic buyer — proposals die in purchasing.
- Savings claims without baseline data or measurement plan (use ASHRAE Guideline 14/IPMVP).
- Overpromising lead times or code compliance you cannot guarantee.
- Missing the substitution deadline in Division 01.
- Inconsistent prices between proposal, quote and contract documents.
- Ethics: no misleading claims (FTC Act Section 5), respect public procurement rules and gift limits.
- Including expired or uncertain tax incentives (e.g., §179D after its 2026 sunset) in the headline ROI.
- Using a discount rate lower than the customer's hurdle rate — the CFO will recalculate and discount everything else you say.
- Weighted pipeline built on stale stages (no activity in 60+ days still at 50%).
- Offering a discount without a trade (term, volume, payment, reference) — it resets the price anchor permanently.

## Output template
```markdown
# Sales Opportunity Plan & Proposal — [Customer] — [Opportunity]
**Owner:** [__] | **Stage:** [__] | **Value:** $[__] | **Close date:** [__] | **Probability:** [__%]
## 1. Qualification (MEDDICC scorecard)
## 2. Customer situation & pain (quantified)
## 3. Solution & differentiators (with proof)
## 4. Value case
| Item | Year 0 | Year 1 | ... | Year N |
Payback: [__] | NPV @ [i%]: $[__] | IRR: [__%]
## 5. Options & pricing (good/better/best)
## 6. Competitive positioning
## 7. Objections & responses
## 8. Mutual action plan (next steps, owners, dates)
> Technical claims and savings must be reviewed by a qualified engineer before sending.
```

## Standards referenced
NFPA 70B-2023 and NFPA 70E-2024 (compliance-driven services), NFPA 70 (NEC), CSI MasterFormat 01 25 00 (Substitution Procedures) and SectionFormat (3-part specs), AIA A201-2017 §3.4.2 (substitutions), DOE 10 CFR Part 431 (distribution transformer and motor efficiency), ASHRAE Guideline 14 and IPMVP (savings verification), UL listing requirements (NEC 110.2/110.3), FTC Act Section 5 (advertising claims).

## Worked example
Contractor selling a 500 kvar automatic PF correction bank plus a 3-year NFPA 70B maintenance agreement to a plant paying ~$26,000/yr PF penalty (from a metering-billing analysis).
- Capacitor bank installed: $30,000; maintenance agreement $14,000/yr (IR scan, 70B Condition assessment, 1/3 of gear tested per year).
- Savings: PF penalty $26,000/yr; avoided outage risk — plant estimates $40,000/h downtime; P(failure) of switchgear in poor condition reduced from ~8%/yr to ~2%/yr (customer's risk assumption) × 6 h outage → (0.08 − 0.02) × 6 × 40,000 = $14,400/yr risk value.
- Payback capacitor bank = 30,000 / 26,000 = 1.15 yr. NPV (5 yr, 8%) of capacitor only = 26,000 × 3.993 − 30,000 = $73,800.
- Offer: Good (bank only $30,000), Better (bank + 1-yr IR/70B assessment $38,500), Best (bank + 3-yr agreement, 5% discount on agreement in exchange for 3-yr term).
- Next steps: meet plant manager (economic buyer) with CFO-ready one-page value case; utility rebate check; decision target end of quarter.

### Worked example 2 — LED high-bay retrofit, IRR and sensitivity
Warehouse: replace 220 × 458 W metal-halide fixtures (system watts) with 160 W LED high-bays; 6,000 h/yr; blended $0.11/kWh; demand $12/kW-month; installed $66,000; utility rebate $11,000.
- Energy: 220 × (458 − 160) W = 65.6 kW → 65.6 × 6,000 = 393,400 kWh/yr × $0.11 = $43,300/yr.
- Demand: 65.6 kW × $12 × 12 = $9,400/yr (assumes fixtures run at the billing peak). Total ≈ $52,700/yr; avoided relamping ~$3,000/yr.
- Net cost $55,000 → simple payback = 55,000 / 55,700 ≈ 1.0 yr; NPV (10 yr, 8%) = 55,700 × 6.710 − 55,000 ≈ $318,700. IRR ≈ 101% (solve Σ 55,700/(1+r)^t = 55,000, t = 1…10) — at IRRs this high, payback and NPV communicate better than IRR.
- Sensitivity: if only 4,000 h/yr and no demand savings → $28,900 + $3,000 = $31,900/yr → payback 1.7 yr — still attractive; lead with the conservative case.
- Verify with IPMVP Option A (key parameter: measured fixture watts, stipulated hours) per ASHRAE Guideline 14 concepts.

> Technical claims and savings must be reviewed by a qualified engineer before sending.
