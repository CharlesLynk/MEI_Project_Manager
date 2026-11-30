# Grounding - task templates

Method and reference data: [topics/grounding.md](../topics/grounding.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Design a building grounding electrode system
- ID: `grounding`
- Use when: New building service grounding.
- Request: Design the grounding electrode system for a [BUILDING TYPE] with service [A, V, SERVICE CONDUCTOR SIZE/SETS], electrodes available [WATER PIPE, BUILDING STEEL, FOOTING REBAR, RING, RODS], soil [RESISTIVITY IF KNOWN].
- Deliver: electrodes to bond per 250.50-250.53, GEC and bonding jumper sizes (250.66, 250.102(C)(1)), connection methods, detail descriptions, and testing recommendation.

## Size GEC, EGC and bonding jumpers
- ID: `size-gec-egc-bonding-jumpers`
- Use when: Quick sizing of grounding conductors.
- Request: Size grounding conductors for: service conductors [SIZE, MATERIAL, SETS], feeders [OCPD RATINGS, PHASE SIZES, UPSIZED Y/N], transformer secondary [SIZE].
- Deliver: table with GEC (250.66), main/system bonding jumpers (250.28, 250.102(C)(1)), supply-side bonding jumper, EGCs (250.122 incl. proportional upsizing and parallel raceways), with references.

## Ground a separately derived system
- ID: `ground-separately-derived-system`
- Use when: Transformer or generator SDS grounding.
- Request: Specify grounding and bonding for a separately derived system: [TRANSFORMER KVA, V / GENERATOR KW], first disconnect [LOCATION], nearby electrodes [STEEL/WATER PIPE], multiple SDS on common GEC [Y/N].
- Deliver: system bonding jumper location, supply-side bonding jumper size, GEC/tap sizes (250.30(A)(6)), electrode choice, and a step-by-step installation note.

## Interpret a Wenner soil test
- ID: `interpret-wenner-soil-test`
- Use when: You have soil resistivity readings.
- Request: Interpret these Wenner 4-pin readings: [SPACINGS FT/M AND MEASURED RESISTANCE OHMS, BOTH TRAVERSES], season [WET/DRY].
- Deliver: apparent resistivity per spacing (rho = 2 pi a R), trend interpretation, estimated two-layer model (upper rho, depth, lower rho), data quality flags, and implications for rod length vs grid design.

## Ground rod resistance estimate
- ID: `ground-rod-resistance-est`
- Use when: Predicting rod or multi-rod resistance.
- Request: Estimate ground resistance for [NUMBER] rods [LENGTH, DIAMETER], spacing [FT], soil resistivity [OHM-M], optionally with a ring [LENGTH, DEPTH].
- Deliver: single-rod Dwight calculation, multi-rod estimate with mutual resistance effect, comparison with 25-ohm (250.53(A)(2)) or owner target [OHMS], and options to reach the target.

## Substation ground grid design
- ID: `substation-ground-grid-design`
- Use when: IEEE 80 design for a new substation.
- Request: Design a substation ground grid per IEEE 80-2013: area [FT x FT], soil [TWO-LAYER MODEL OR RHO], surface layer [MATERIAL, RHO, THICKNESS], fault current 3I0 [KA], split factor [Sf], X/R [VALUE], clearing time [S], body weight [50/70 KG].
- Deliver: tolerable touch/step, conductor size, grid resistance (Sverak), GPR, mesh and step voltages for proposed spacing/rods, pass/fail, and iteration recommendations.

## Review an IEEE 80 calculation
- ID: `review-ieee-80-calculation`
- Use when: Checking a consultant's grid calc.
- Request: Review this IEEE 80 grounding calculation: [PASTE INPUTS AND RESULTS]. Check soil model, surface derating Cs, clearing time used for body vs conductor sizing, decrement factor, split factor, grid geometry factors Km/Ki/Ks, fence and gate treatment, transferred potentials.
- Deliver: findings table and a corrected summary of key results.

## Troubleshoot objectionable neutral current
- ID: `troubleshoot-objectionable-neutral-current`
- Use when: Current measured on EGCs or conduit.
- Request: Troubleshoot objectionable current on the grounding system: measurements [EGC CURRENTS, N-G VOLTAGES AT PANELS], system [SERVICE, SUBPANELS, GENERATORS, TRANSFER SWITCH POLES], symptoms [SHOCKS/NOISE/GFP TRIPS].
- Deliver: likely causes (downstream N-G bonds, 3-pole ATS with bonded generator, shared neutrals), step-by-step test procedure, and corrections per 250.24, 250.30, 250.142.

## Fall-of-potential test plan
- ID: `fall-potential-test-plan`
- Use when: Measuring an installed electrode or grid.
- Request: Write a ground resistance test plan for [ELECTRODE/GRID, SIZE/DIAGONAL] using [FALL-OF-POTENTIAL/CLAMP-ON/SIGNAL INJECTION].
- Deliver: probe distances (61.8% rule, current probe 5-10x diagonal), procedure per IEEE 81, safety precautions (disconnecting the utility neutral, GPR during faults), acceptance criteria [TARGET], and a results template.

## Data center / telecom bonding design
- ID: `data-center-telecom-bonding-design`
- Use when: Designing TMGB/TGB and mesh bonding.
- Request: Design telecom/data center grounding and bonding for [FACILITY, ROOMS, RACK COUNT] per ANSI/TIA-607-D and IEEE 1100.
- Deliver: TMGB/TGB locations and sizes, TBB sizing by length, rack bonding, mesh-BN for the white space, bonding to the electrical service, and a riser diagram description.

## HRG system design
- ID: `hrg-system-design`
- Use when: Converting to high-resistance grounding.
- Request: Design high-resistance grounding for a [V] [WYE/DELTA] system with estimated charging current [A] (or cable lengths [DATA] to estimate).
- Deliver: resistor current (>= charging current), ohm value, time rating, zig-zag/broken-delta if no neutral, alarm/pulsing fault location, NEC 250.36 conditions, insulation and arrester implications, and labeling.

## Explain grounding vs bonding to a client
- ID: `explain-grounding-vs-bonding-client`
- Use when: An owner confuses grounding and bonding.
- Request: Explain the difference between grounding and bonding, and why a low ground-rod resistance does not clear faults, for [AUDIENCE: OWNER/CONTRACTOR/IT MANAGER] in context of [ISSUE].
- Deliver: plain-language explanation with a simple diagram description, 3 common myths with corrections, and what actions actually solve their problem.

## Grounding detail specifications
- ID: `09-grounding-detail-specs`
- Use when: Writing the grounding spec section.
- Request: Write Division 26 05 26 Grounding and Bonding specification content for [PROJECT TYPE].
- Deliver: Part 1-3 outline including conductors, connectors (UL 467, IEEE 837 exothermic/compression), rods, test wells, installation requirements, field testing (fall-of-potential, continuity), acceptance values, and documentation.

## Quick grid resistance estimate
- ID: `quick-grid-resistance-est`
- Use when: Early-phase substation check.
- Request: Quick estimate of ground grid resistance for area [FT x FT], total conductor length [FT], burial depth [IN], soil rho [OHM-M].
- Deliver: Sverak result, simplified Laurent-Niemann comparison, GPR for [FAULT CURRENT A], and a one-line verdict on whether detailed touch/step analysis is critical.

## Lightning protection interface
- ID: `lightning-prot-interface`
- Use when: Coordinating NFPA 780 with electrical grounding.
- Request: Define how the lightning protection system for [BUILDING] ties to the electrical grounding electrode system: down conductors [NUMBER], ground terminals [TYPE], structure [STEEL/CONCRETE].
- Deliver: bonding requirements (NEC 250.106, NFPA 780), common grounding electrode approach, SPD coordination at service and panels, and inspection checklist.

## Pool or equipotential bonding check
- ID: `pool-or-equipotential-bonding-check`
- Use when: Verifying 680.26 bonding.
- Request: Check equipotential bonding for a [POOL/SPA/FOUNTAIN] installation: shell type [CONCRETE/VINYL/FIBERGLASS], perimeter surface [MATERIAL, WIDTH], metal parts [LIST], pumps and lighting [DATA].
- Deliver: 680.26 bonding grid requirements, conductor size (8 AWG Cu solid), connection points, water bonding, GFCI needs, and an inspection checklist.

## Grounding conductor sizing spreadsheet
- ID: `09-grounding-conductor-sizing-spreadsheet`
- Use when: Automating Table 250.66 / 250.122 lookups.
- Request: Build a spreadsheet layout for grounding conductor sizing.
- Deliver: lookup tables (250.66 GEC, 250.102(C)(1) bonding jumpers, 250.122 EGC) as CSV blocks, input columns (service size, OCPD, phase size, upsized size), formulas for proportional EGC upsizing (250.122(B)), and sample results for [3 CASES].

## Improve a high-resistance site
- ID: `improve-high-resistance-site`
- Use when: Rocky or dry soil fails resistance targets.
- Request: Recommend ways to reduce ground resistance at a site with rho [OHM-M] (layers [DATA]), current result [OHMS], target [OHMS], space available [AREA], budget [LEVEL].
- Deliver: options ranked (deep driven rods, ground ring, conductive concrete/bentonite, chemical rods, counterpoise, bonding to existing electrodes) with expected improvement, cost tier, and maintenance needs.

## Grounding submittal review
- ID: `09-grounding-submittal-review`
- Use when: Contractor submitted grounding materials.
- Request: Review this grounding submittal: [PRODUCT DATA: RODS, CONNECTORS, CONDUCTORS, EXOTHERMIC MOLDS, TEST WELLS]. Check UL 467 listing, IEEE 837 qualification for buried connections, rod material/size per 250.52, conductor size and type vs design, and compatibility.
- Deliver: compliance table and approval recommendation.

## Generator neutral and transfer switch poles
- ID: `gen-neutral-transfer-switch-poles`
- Use when: Deciding 3-pole vs 4-pole ATS.
- Request: Decide 3-pole vs 4-pole transfer switches for [SYSTEM DESCRIPTION: SERVICE GFP Y/N, GENERATOR BONDED Y/N, NUMBER OF ATSs, LOADS].
- Deliver: analysis of neutral current paths and GFP misoperation for each option, NEC 250.30/250.35/700 implications, recommendation, and required labeling (250.30(A) / 702.7 or 700.7 notes).
