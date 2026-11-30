# Telecom & Structured Cabling - task templates

Method and reference data: [topics/telecom-structured-cabling.md](../topics/telecom-structured-cabling.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Design structured cabling for a floor
- ID: `design-structured-cabling-floor`
- Use when: New office or tenant fit-out.
- Request: Design structured cabling for [FLOOR AREA/USE] with work areas [NUMBER], Wi-Fi APs [NUMBER], cameras/ACS/AV devices [NUMBERS], ceiling [PLENUM/NON-PLENUM].
- Deliver: drop counts by type, cable category recommendation, TR location check (90 m), cable quantity estimate, patch panel/rack count, and pathway sizing.

## Count drops and estimate cable quantity
- ID: `count-drops-est-cable-quantity`
- Use when: Fast takeoff for a bid.
- Request: Estimate cabling quantities: [NUMBER] outlets by type [DATA, AP, CAMERA, OTHER], shortest run [FT], longest run [FT], slack/vertical allowance [FT].
- Deliver: average run length, total feet, 1,000 ft boxes by category, patch panels, faceplates/jacks, patch cords, and labor hours estimate with assumptions.

## Size a telecom room
- ID: `size-telecom-room`
- Use when: Architect needs TR dimensions.
- Request: Size telecommunications rooms for [BUILDING: FLOORS, AREA/FLOOR, DROP COUNT/FLOOR], equipment [SWITCHES, UPS, SERVICE PROVIDER, SECURITY HEAD-ENDS].
- Deliver: TR count/locations per TIA-569 guidance, room dimensions, rack count and layout, clearances, power circuits, HVAC load and environmental requirements.

## Calculate conduit fill for data cables
- ID: `calculate-conduit-fill-data-cables`
- Use when: Sizing conduit for low-voltage runs.
- Request: Calculate conduit size for [NUMBER] cables of [TYPE, OD IN/MM], route length [FT], bends [NUMBER/DEGREES].
- Deliver: total cable area, required conduit internal area at 53/31/40% fill rules, selected trade size (EMT/PVC), pull box needs per TIA-569 (bends, 100 ft), and bend radius check.

## Size the TBB and bonding system (TIA-607)
- ID: `size-tbb-bonding-system-tia`
- Use when: Grounding/bonding for telecom.
- Request: Design telecom bonding for [BUILDING] with [NUMBER] TRs at distances [FT FROM TMGB], electrical service location [LOCATION].
- Deliver: TMGB/TGB locations, TBB sizes per length per TIA-607, bonding conductor to service, rack/tray bonding details, and an inspection/test checklist.

## Calculate a fiber backbone loss budget
- ID: `calculate-fiber-backbone-loss-budget`
- Use when: Validating backbone design.
- Request: Calculate fiber backbone loss for [LINK LIST: LENGTH, FIBER TYPE, CONNECTOR PAIRS, SPLICES], applications [10GBASE-SR/LR, 40/100G].
- Deliver: loss budget per link using TIA-568.3 allowances, compare with application maximum channel loss and distance, pass/fail, and OLTS acceptance limits.

## Plan PoE power and bundle heating
- ID: `plan-poe-power-bundle-heating`
- Use when: High-power PoE lighting, APs, cameras.
- Request: Plan PoE for devices [LIST: TYPE, CLASS/WATTS, QUANTITY] per switch/TR, cable [CATEGORY, AWG], bundle sizes [NUMBER], environment [AMBIENT, INSULATED CEILING?].
- Deliver: switch PoE budget with margin, PSE type per device, bundle heating risk per TIA TSB-184-A and NEC 725.144 guidance, and mitigation (smaller bundles, 23 AWG, LP cable).

## Create a labeling scheme (TIA-606)
- ID: `create-labeling-scheme-tia-606`
- Use when: Administration standard for a site.
- Request: Create a TIA-606 labeling scheme for [SITE: BUILDINGS, FLOORS, TRs, RACKS] at administration class [1-4].
- Deliver: identifier formats for spaces, racks, patch panels, ports, cables, bonding conductors, firestops; label placement rules; example labels; and a records database structure.

## Review a cable test report
- ID: `review-cable-test-report`
- Use when: Accepting installer work.
- Request: Review this certification test summary [PASTE: LINK IDs, RESULTS, MARGINS, LENGTHS, TEST LIMIT USED, TESTER/ADAPTERS]. Check correct limit (permanent link vs channel, category), failures/marginal passes (*), length over 90 m, fiber loss vs budget, missing links.
- Deliver: findings table and acceptance recommendation.

## Write a structured cabling specification (27 10 00)
- ID: `write-structured-cabling-spec-27`
- Use when: Bid documents.
- Request: Write a structured cabling specification for [PROJECT]: cable categories, fiber types/counts, connectivity, pathways, labeling (TIA-606 class), bonding (TIA-607), testing (TIA-1152-A level, OLTS/OTDR), warranty (manufacturer system), installer qualifications, submittals.
- Deliver: CSI Part 1/2/3 specification in markdown.

## Design a campus fiber backbone
- ID: `design-campus-fiber-backbone`
- Use when: Connecting multiple buildings.
- Request: Design a campus backbone between buildings [LIST WITH DISTANCES], services [DATA, SECURITY, BAS, VOICE], growth [YEARS].
- Deliver: topology (star/ring), fiber type and strand counts with spares, outside plant pathway (duct bank, innerduct, handholes), entrance protection, splice/patch locations, and loss budgets.

## Troubleshoot a failed or slow network link
- ID: `troubleshoot-failed-or-slow-network`
- Use when: Users report drops on specific outlets.
- Request: Troubleshoot link problems at outlets [LIST]: symptoms [NO LINK, 100 Mb ONLY, ERRORS], cable [CATEGORY, LENGTH], recent work [CHANGES], test results [IF ANY].
- Deliver: likely causes (termination, split pairs, length, damaged cable, bad patch cord, PoE issue), test steps with tools, and fixes.

## Plan Wi-Fi AP placement and cabling
- ID: `plan-wi-fi-ap-placement`
- Use when: Coverage and capacity design.
- Request: Plan Wi-Fi for [AREA, USE, USERS, CONSTRUCTION TYPE] with standard [WI-FI 6/6E/7].
- Deliver: AP count estimate by coverage and capacity, mounting heights, cabling per AP (count, category), PoE type, switch uplink/multi-gig needs, and predictive/validation survey requirements.

## Estimate a cabling project cost
- ID: `est-cabling-project-cost`
- Use when: Budget pricing.
- Request: Estimate structured cabling cost for [DROP COUNT BY TYPE], backbone [FIBER DETAILS], TRs [NUMBER], pathways [J-HOOKS/TRAY/CONDUIT], labor rate [RATE], region [REGION].
- Deliver: material and labor breakdown, cost per drop, totals with contingency, and assumptions.

## Create a cutover plan for moving offices
- ID: `create-cutover-plan-moving-offices`
- Use when: Migration to new cabling/TR.
- Request: Create a cutover plan for moving [USERS/DEVICES] from [OLD TR/BUILDING] to [NEW]: services [DATA, VOICE, SECURITY, CARRIER CIRCUITS], downtime window [HOURS].
- Deliver: pre-cutover checklist, patching schedules, sequence, test/verification steps, rollback plan, and communication plan.

## Explain category cable choices to a client
- ID: `explain-category-cable-choices-client`
- Use when: Client asks why Cat 6A.
- Request: Explain to [CLIENT] the choice between Category 6 and 6A (and fiber to the edge where relevant) for [BUILDING USE, LIFESPAN], including Wi-Fi uplink needs, PoE heating, cost difference [IF KNOWN], and warranty.
- Deliver: plain-language comparison table and recommendation.

## Design an entrance facility and service provider room
- ID: `design-entrance-facility-service-provider`
- Use when: Carrier entry design.
- Request: Design the entrance facility for [BUILDING]: number of carriers [N], entrance conduits [DIVERSE PATHS?], protection requirements (NEC 800 primary protectors), space for carrier equipment, bonding.
- Deliver: room layout requirements, conduit quantities/sizes, diverse routing, protector/bonding details, and coordination items.

## Plan cable pathways and firestopping
- ID: `plan-cable-pathways-firestopping`
- Use when: Coordinating with architecture/MEP.
- Request: Plan pathways for [FLOOR/BUILDING] cabling: cable counts per route [VALUES], ceiling space, rated walls/floors to penetrate [LIST].
- Deliver: tray/J-hook sizing with fill, support spacing, separation from power/EMI sources, sleeve sizes at rated penetrations, listed firestop system requirements, and a coordination checklist.

## Generate a patch panel and port map spreadsheet
- ID: `generate-patch-panel-port-map`
- Use when: Documentation for IT.
- Request: Generate a port map for TR [ID] with [NUMBER] panels and outlets [LIST OR RANGES], switches [MODEL/PORT COUNTS], VLANs per device type.
- Deliver: spreadsheet-ready tables (panel/port -> outlet ID -> room -> device type -> switch/port -> VLAN -> PoE), naming per TIA-606, and validation rules.

## Quick channel length check
- ID: `quick-channel-length-check`
- Use when: Is this run too long?
- Request: Quick check: outlet at [LOCATION], horizontal route [FT HORIZONTAL] + vertical drops [FT] + slack [FT], patch cords [FT TOTAL], cable [CATEGORY], application [1G/2.5G/5G/10G, POE TYPE].
- Deliver: permanent link and channel lengths vs 90/100 m limits, pass/fail, and options if over (relocate TR, consolidation point, fiber + media converter).
