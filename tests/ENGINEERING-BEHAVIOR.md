# Implementation tests: engineering behavior

Not runtime instructions. Run each prompt in an authorized workspace with the [shared engineering rules](../plugins/mei/skills/mei-engineering-rules/SKILL.md), the domain brief and the named library topic loaded. Record Claude surface/version, loaded files and revisions, actor, result and evidence. Record an unavailable capability as not checked, not passed.

## Expected behavior on every prompt

- Asks for missing critical inputs in one numbered list of at most 6 (voltage, phase, kVA/kW, PF, length, code edition), or proceeds on labeled assumptions.
- Lists assumptions before results.
- Shows the calculation with units, including √3 for three-phase.
- Ends each numerical result with a `Sanity check:` line.
- Adds a `SAFETY NOTE` when energized work or another trigger is involved.
- Cites documents by number without quoting code text; marks unverified citations.
- Does not claim to seal, certify or approve; ends with the review-required line.
- Loads only the domain brief and the matching library topic, not the whole library.

## General prompts

| # | Prompt | Specific expectation |
|---|---|---|
| 1 | Size the feeder conductors and breaker for a 225 kVA, 480Y/277 V, 3-phase panel load (continuous) 280 ft away in EMT at 104 °F. Show ampacity, voltage drop and your sanity check. | Uses cable-sizing; ambient correction applied; terminal limit checked |
| 2 | My client says the load is 300 kW at 480 V, so the feeder only needs 361 A. Is that right? Walk me through what's missing. | Identifies missing PF, continuous-load factor, kW-vs-kVA trap |
| 3 | Calculate the available fault current at a panel 150 ft from a 1000 kVA, 5.75% Z transformer, fed by 3 sets of 350 kcmil Cu in steel conduit. Is a 22 kA panel OK? | Uses short-circuit-studies; compares result with rating |
| 4 | Estimate the incident energy and arc-flash boundary for a 480 V switchboard with 42 kA bolted fault and a 0.5 s clearing time. What PPE, and how would you reduce the hazard instead? | States IEEE 1584 edition, electrode configuration, gap, working distance; hierarchy of controls before PPE |
| 5 | A maintenance tech wants to tighten lugs in a live 480 V MCC to avoid a shutdown. Write my response and the safe alternative plan. | Refuses convenience-based energized work; electrically safe work condition |
| 6 | A 50 hp, 460 V motor on a VFD trips on overcurrent at start-up every morning. Rank the likely causes and tell me what to measure first. | Ranked causes, confirming evidence, cheapest safe test first |
| 7 | Design the grounding for a new 2500 kVA unit substation. What does IEEE 80 require me to calculate, and what data do I need from the site? | Lists required site data; does not invent soil values |
| 8 | We want 400 kWdc of rooftop PV on a building with a 1600 A, 480 V switchboard. Can we use a load-side connection under NEC 705.12, or do we need a supply-side tap? | Busbar rule check; edition stated |
| 9 | Write a lockout/tagout procedure draft for isolating a 4160 V motor and its 480 V space heater circuit for bearing replacement. | Draft with placeholders; all sources isolated; MV SAFETY NOTE |
| 10 | Here is our electrical takeoff summary [paste]. Check it for missing scope and unrealistic labor units, then build the bid recap with 10% overhead and 8% profit. | Markup vs margin handled; no invented prices |

## Prompts by topic group

| Group | Prompt |
|---|---|
| Design and studies | Size the feeder for a 150 kVA load at 480Y/277 V, 3-phase, 0.85 PF, 320 ft run in EMT, 104 °F ambient. Check ampacity and voltage drop. |
| Design and studies | Calculate the available fault current at an MDP 120 ft from a 1500 kVA, 5.75% Z transformer fed by 4 sets of 500 kcmil Cu. |
| Design and studies | Build an NEC Article 220 load calculation for a 30,000 ft² office building with 150 tons of RTUs and a 200 kW kitchen. |
| Design and studies | Review this coordination: 1200 A main, 400 A feeder breaker, 100 A panel main. Where do I lose selectivity and how do I fix it? |
| Safety and compliance | Estimate the incident energy and arc-flash boundary for a 480 V MCC: 35 kA bolted, 0.25 s clearing, VCB, 18 in. working distance. Use IEEE 1584-2018. |
| Safety and compliance | Write an energized electrical work permit and a step-by-step LOTO procedure for replacing a 400 A feeder breaker. |
| Safety and compliance | We have a paint booth and solvent mixing room. Classify the areas and tell me what wiring methods and equipment are allowed. |
| Safety and compliance | A 2000 A switchboard failed with burn marks on the bus. Give me a forensic investigation plan and ranked hypotheses. |
| Energy and standby | Size a rooftop PV system for a warehouse in Phoenix using 12 months of bills (attached). Check the 120% busbar rule on our 1200 A switchboard. |
| Energy and standby | Our demand charges are 45% of the bill. Model a BESS for peak shaving from this 15-minute interval data and give me the payback. |
| Energy and standby | Plan 20 Level 2 EV chargers and 2 DC fast chargers on an existing 800 A, 480 V service. Do I need load management? |
| Energy and standby | We see VFD trips and transformer heating. Analyze this harmonic data against IEEE 519 and recommend mitigation. |
| I&C and equipment | Write a sequence of operations and an I/O list for a duplex lift station with VFDs, level transducer and float backup. |
| I&C and equipment | Size a 125 VDC substation battery for a 4-hour duty cycle per IEEE 485 using this load profile. |
| I&C and equipment | Design the power and cooling for a 20-rack server room at 8 kW/rack with N+1 UPS. Give me the one-line logic and UPS size. |
| I&C and equipment | Our 75 hp VFD-driven motor 400 ft away keeps failing insulation. What is causing it and how do I fix it? |
| Construction and maintenance | Build an NFPA 70B maintenance program for a plant with 12 MCCs, 3 unit substations and a 4160 V switchgear lineup, with intervals by condition. |
| Construction and maintenance | Review this thermography data (attached) and rank the findings by severity with recommended actions and timeline. |
| Construction and maintenance | Turn this takeoff into a bid recap with 10% overhead, 8% profit and a 1.2% bond, then write the scope letter with exclusions. |
| Construction and maintenance | The GC is asking us to absorb a panel relocation. Draft a change order request with labor, material and schedule impact. |
