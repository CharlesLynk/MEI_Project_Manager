# Distribution Networks (Utility Overhead & Underground) - task templates

Method and reference data: [topics/distribution-networks.md](../topics/distribution-networks.md). Replace each `[BRACKETED FIELD]` with verified project data; leave unknowns bracketed and report them as open items.

## Design a feeder extension
- ID: `design-feeder-extension`
- Use when: Serving new load on an overhead feeder.
- Request: Design an overhead three-phase feeder extension on [SYSTEM kV/CONFIG] for load [KW, PF, GROWTH], length [MI], route [TERRAIN/CROSSINGS], conductor options [LIST], NESC loading district [DISTRICT].
- Deliver: conductor selection (ampacity, VD, losses), voltage drop table to the end, protection device selection, NESC checks to perform, and a BOM summary.

## Primary voltage drop study
- ID: `primary-volt-drop-study`
- Use when: Customers at feeder end report low voltage.
- Request: Calculate voltage drop along feeder [SECTIONS: LENGTH, CONDUCTOR R/X OHMS PER MI, LOAD KW/KVAR PER SECTION] at [kV]. Use %VD = (PR + QX)/(10 kV^2) per section, cumulative.
- Deliver: node-by-node table, comparison to ANSI C84.1 Range A after transformer/secondary allowances [VALUES], and fixes (regulator, capacitors, reconductor, phase balancing) with estimated effect.

## Size a pad-mount for a subdivision
- ID: `size-pad-mount-subdivision`
- Use when: URD transformer sizing.
- Request: Size pad-mount transformers for subdivision [NUMBER OF LOTS, HOME SIZE, HEATING TYPE, EV ASSUMPTION], secondary configuration [HOMES PER TRANSFORMER], diversity data [UTILITY TABLE OR ASSUMPTIONS]. Use IEEE C57.91 loading considerations.
- Deliver: diversified kVA per transformer, selected size, peak loading %, secondary voltage drop to farthest service, and loop-feed layout notes.

## NESC clearance check
- ID: `nesc-clearance-check`
- Use when: Verifying a span over a road.
- Request: Check NESC (IEEE C2-[EDITION]) clearances for span [LENGTH] over [ROAD/DRIVEWAY/RAIL/WATER] with conductor [TYPE], voltage [kV], attachment heights [FT], sag data at governing condition [DATA OR ASK]. Identify the governing rule (232, 233, 234) and condition.
- Deliver: required vs. design clearance table, pass/fail, and fixes; state that table values must be confirmed in the adopted edition.

## Pole loading review
- ID: `pole-loading-review`
- Use when: New attachment on an existing pole.
- Request: Review pole loading for [POLE CLASS/HEIGHT/SPECIES, AGE], existing attachments [LIST], new attachment [DESCRIPTION], loading district and extreme wind [DATA], grade of construction [B/C].
- Deliver: list of loads to model, method (NESC Rules 250/253/261 with software), results to verify, and remediation options (guying, pole replacement, rearrangement).

## Fuse coordination on a lateral
- ID: `dist-networks-fuse-coord-on-lateral`
- Use when: Selecting lateral and transformer fuses.
- Request: Coordinate fuses on lateral [DESCRIPTION] with upstream recloser [MODEL/CURVES] and transformer fuses [KVA LIST], fault currents [3PH/SLG AT EACH POINT]. Apply 75% rule for fuse-to-fuse and fuse-saving logic.
- Deliver: device table (fuse type/size), coordination margins at max/min fault, inrush/cold load check, and a TCC description.

## Recloser settings
- ID: `recloser-settings`
- Use when: New recloser on a feeder.
- Request: Recommend recloser settings for [MODEL] at [LOCATION] on [kV] feeder: load [A], fault currents [MAX/MIN 3PH, SLG], downstream fuses [LARGEST], upstream relay [SETTINGS].
- Deliver: phase and ground pickup, fast/slow curves, shot sequence, reset time, coordination checks, and a settings sheet.

## Capacitor placement
- ID: `capacitor-placement`
- Use when: Improving feeder voltage and losses.
- Request: Determine capacitor placement for feeder [LENGTH, LOAD PROFILE KW/KVAR, CONDUCTOR], minimum load [KVAR]. Apply the 2/3 rule as first estimate, check light-load overvoltage, and choose fixed vs. switched.
- Deliver: bank sizes and locations, voltage profile before/after (peak and light load), loss reduction estimate, and control settings.

## Regulator and LDC settings
- ID: `regulator-ldc-settings`
- Use when: Setting a step-voltage regulator.
- Request: Calculate step-voltage regulator settings at [LOCATION] on [kV] feeder: load center location [MI], line R/X [OHMS], PT ratio [RATIO], CT primary [A], desired voltage at load center [V ON 120 BASE].
- Deliver: set voltage, bandwidth, time delay, LDC R and X in volts, and a check at peak and light load.

## Underground duct bank design
- ID: `underground-duct-bank-design`
- Use when: Commercial UG service or feeder.
- Request: Design an underground duct bank for [NUMBER OF CIRCUITS, kV, CABLE SIZES] along [ROUTE LENGTH, CROSSINGS] with soil [THERMAL RESISTIVITY], depth [IN].
- Deliver: duct configuration, burial depth vs. NESC Rule 352/utility standard, ampacity considerations (IEEE 835/Neher-McGrath inputs), separation from other utilities, manhole/handhole spacing for pulling, and a cross-section description.

## Reliability indices calculation
- ID: `reliability-indices-calculation`
- Use when: Annual SAIFI/SAIDI reporting.
- Request: Compute IEEE 1366 indices from outage data [PASTE: EVENT, CUSTOMERS INTERRUPTED, DURATION MIN], customers served [N], daily SAIDI history for MED threshold [DATA OR STATE IF NOT AVAILABLE].
- Deliver: SAIFI, SAIDI, CAIDI, MAIFI if data available, with and without major event days (2.5 beta method), and top contributing causes.

## Worst-performing feeder plan
- ID: `worst-performing-feeder-plan`
- Use when: Regulator requires improvement plan.
- Request: Create an improvement plan for worst-performing feeder [ID] with outage causes [DATA BY CAUSE], customers [N], length [MI], current indices [VALUES].
- Deliver: ranked measures (tree trimming, animal guards, sectionalizing, reclosers, FLISR, undergrounding) with estimated customer-minutes saved, cost, and $/CMI.

## Line extension cost estimate
- ID: `line-extension-cost-est`
- Use when: Customer requests service.
- Request: Estimate a line extension for [CUSTOMER TYPE, LOAD] requiring [OVERHEAD/UNDERGROUND, LENGTH, PHASES], poles/transformers [COUNTS], terrain [DESCRIPTION].
- Deliver: material and labor estimate by unit (pole, span, transformer, trench ft), customer contribution in aid of construction calculation per [TARIFF RULE IF GIVEN], and timeline.

## Pole inspection program
- ID: `pole-inspection-program`
- Use when: Setting up a wood pole program.
- Request: Design a wood pole inspection and treatment program for [NUMBER] poles, age distribution [DATA], species [TYPE], climate [DESCRIPTION], state rules [IF ANY].
- Deliver: inspection method (visual, sound-and-bore, resistance drilling), cycle, remaining strength criteria vs. NESC grade, reject/restore decisions, and annual budget.

## Conversion study (e.g., 4 kV to 12.47 kV)
- ID: `conversion-study-e-g-4`
- Use when: Upgrading an old voltage class.
- Request: Plan a voltage conversion of [AREA/FEEDERS] from [OLD kV] to [NEW kV]: equipment to replace (transformers, insulators, arresters, cutouts), clearances, phasing, step-down transformers for interim, outages.
- Deliver: phased plan, equipment list, cost categories, and reliability/loss benefits.

## Storm hardening options
- ID: `storm-hardening-options`
- Use when: Improving resilience against wind/ice.
- Request: Evaluate storm hardening for [FEEDER/AREA] exposed to [HAZARD: wind/ice/wildfire], current construction [DESCRIPTION]. Compare stronger poles/guying, spacer cable, covered conductor, selective undergrounding, vegetation management, sectionalizing.
- Deliver: option matrix with cost, effectiveness, and NESC Rule 250C/D considerations.

## Transformer load management with AMI
- ID: `xfmr-load-management-ami`
- Use when: Finding overloaded service transformers.
- Request: Analyze AMI data [PASTE: TRANSFORMER ID, CONNECTED METERS, HOURLY KW] to identify overloaded distribution transformers. Use IEEE C57.91 concepts (peak vs. duration, ambient).
- Deliver: ranked overload list with peak % and hours above nameplate, replacement priorities, and EV/heat-pump growth risk notes.

## Arrester application
- ID: `arrester-application`
- Use when: Selecting surge arresters.
- Request: Select surge arresters for [EQUIPMENT: transformers, cable risers, switches] on [kV] system grounding [EFFECTIVELY GROUNDED/UNGROUNDED]. Apply IEEE C62.22: MCOV selection, lead length minimization, riser pole placement.
- Deliver: arrester ratings, placement guidance, and protective margin check description.

## Joint-use attachment review
- ID: `joint-use-attachment-review`
- Use when: Telecom wants to attach to utility poles.
- Request: Review a joint-use attachment application [DESCRIPTION: PROVIDER, HEIGHTS, CABLE SIZE, POLE LIST] against NESC Rules 235/238/239 (supply/communication separation, climbing space), pole loading, and utility standards.
- Deliver: checklist per pole, make-ready work required, and response letter outline.

## Quick VD estimate
- ID: `quick-vd-est`
- Use when: Field engineer needs a rough number.
- Request: Quick estimate: [KW] at [PF] at [MI] on [kV] three-phase, conductor R [OHM/MI], X [OHM/MI], load [LUMPED/UNIFORM].
- Deliver: %VD with formula steps and a one-line verdict.
