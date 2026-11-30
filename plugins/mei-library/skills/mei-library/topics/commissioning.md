---
name: commissioning
description: Plans and executes electrical commissioning (Cx) for buildings, data centers and industrial plants — OPR/BOD review, Cx plan, Level 1–5 testing, NETA ATS acceptance testing, pre-functional checklists, functional performance tests (FPT), integrated systems tests (IST), generator/ATS/UPS testing per NFPA 110, issues log and Cx report. Use when asked to "write a Cx plan", "acceptance testing scope", "functional test script", "integrated systems test", "generator load bank test", "commissioning issues log" or "turnover package".
---
# Electrical Commissioning

Task templates: [tasks/commissioning.md](../tasks/commissioning.md)

## When to use
- Writing a commissioning plan or electrical Cx specification (Div 01 91 00 / 26 08 00).
- Defining acceptance testing (NETA ATS) scope for new or modified distribution.
- Writing pre-functional checklists, FPT scripts, or IST/"pull-the-plug" scenarios.
- Running emergency/standby power tests (generator, ATS, UPS, paralleling gear).
- Managing the issues log and producing the final Cx report and systems manual.

## Inputs to ask for (if missing)
1. Project type and delivery method (design-bid-build, design-build, CMAR); Cx authority (CxA) contract scope.
2. Owner's Project Requirements (OPR) and Basis of Design (BOD); reliability tier/redundancy (N, N+1, 2N).
3. Single-line diagram, sequences of operation (ATS, generator paralleling, UPS, BMS/EPMS), protective device study.
4. Equipment list with submittals approved; factory witness test (FWT) requirements.
5. Code drivers: NEC Article 700/701/702/708, NFPA 110 level (1 or 2), NFPA 99 (healthcare), LEED Cx credits.
6. Schedule: energization date, substantial completion, occupancy; load bank availability.

## Method
### Step 1 — Cx process by phase (ASHRAE Guideline 0 / Standard 202)
| Phase | Key deliverables |
|---|---|
| Pre-design | OPR, Cx plan (initial), Cx scope and budget |
| Design | BOD review, design reviews (typically at 50%/95% CD), Cx specs, test requirements in Div 26 |
| Construction | Submittal review for Cx, checklists, NETA ATS, FPT, IST, issues log, training |
| Occupancy & operations | Seasonal/deferred tests, warranty review (~10 months), final Cx report, systems manual |

### Step 2 — Define test levels
| Level | Name | Electrical content |
|---|---|---|
| L1 | Factory witness test | Switchgear, UPS, generator, paralleling gear at factory |
| L2 | Delivery / receipt | Damage, nameplate vs. submittal, storage conditions |
| L3 | Installation / pre-functional | Installation checklists, torque, labels, NETA ATS component tests |
| L4 | Start-up / functional | Equipment-level FPT per sequence (ATS transfer, UPS modes, gen start) |
| L5 | Integrated systems test | Utility failure, generator failure, UPS on battery, BMS/EPMS alarms, all together |

### Step 3 — Acceptance testing (ANSI/NETA ATS-2021, Section 7.x)
- Per device: visual/mechanical inspection, electrical tests, acceptance values (Table 100.x).
- Core list: switchgear and bus (IR, contact resistance, dielectric withstand), breakers (primary injection of trip units with final settings), relays (settings from study, trip check), transformers (TTR, IR, winding resistance, PF on MV), MV cable (withstand/VLF, tan delta or PD), grounding (fall-of-potential), GFP per NEC 230.95(C) — performance test at first installation, documented and available to AHJ.
- Settings must come from the approved coordination/arc-flash study; record as-left.

### Step 4 — Pre-functional checklists
Each item verifiable yes/no with evidence: labeled, torqued (marked), grounded/bonded, phasing and rotation verified, clearances (NEC 110.26), arc-flash labels (110.16), available fault current marking (110.24), circuit directories (408.4), spares installed, firestopping complete.

### Step 5 — Functional performance tests
FPT script format: prerequisite, initial state, step, action, expected response, actual, pass/fail, initials. Test every mode in the sequence of operations, including failure modes and alarms.

Typical ATS FPT points (NEC 700/701, NFPA 110):
- Normal source failure → generator start signal → generator at rated V/Hz → transfer. NEC 700.12 / NFPA 110 Level 1 Type 10: emergency loads restored within 10 s.
- Retransfer time delay (NFPA 110 acceptance forms use a 5-minute minimum setting), engine cool-down (≥ 5 min typical), in-phase or closed-transition operation, bypass-isolation, load shed/priority.

FPT script excerpt (ATS-LS, utility failure):
| Step | Action | Expected response | Actual | P/F |
|---|---|---|---|---|
| 1 | Verify ATS in AUTO, normal source available, gen in AUTO | Normal-available light, no alarms | | |
| 2 | Open upstream normal breaker (record t = 0) | Engine start signal ≤ set time delay (typ. 1–3 s) | | |
| 3 | Observe gen V/Hz | Gen reaches ATS emergency-source pickup (typ. 90% V, 95% Hz) before transfer | | |
| 4 | Observe transfer | Load on emergency ≤ 10 s from t = 0 (NEC 700.12, NFPA 110 Type 10) | | |
| 5 | Check EPMS/BMS and annunciator (NEC 700.6 signals) | "On emergency" and "gen running" alarms received | | |
| 6 | Restore normal | Retransfer after set delay; cool-down timer runs | | |

### Step 6 — Generator and load bank testing (NFPA 110 Chapter 7/8)
- Acceptance (NFPA 110 7.13.4): cold-start simulated utility failure with the EPSS load (7.13.4.1), a 2-hour full-load test at 100% of nameplate kW less site derating — building load supplemented by load bank (7.13.4.3), the cycle-crank test per manufacturer method (7.13.4.4), and safety indications/shutdown tests (7.13.4.5).
- Record oil pressure, coolant temperature and battery charge rate at 5-min intervals for the first 15 min, then every 15 min; also kW, kVA, V, A, Hz per phase and exhaust temperature.
- Voltage/frequency dip and recovery on block load steps; compare with manufacturer transient response data.

### Step 7 — Integrated systems test (IST)
- Scenarios: utility outage, generator fail-to-start, ATS failure (bypass), UPS input loss/battery discharge to end-of-autonomy, breaker trip on critical feeder, EPMS/BMS alarm verification, recovery to normal.
- Use load banks to simulate IT/process load; monitor with power quality analyzers.

| IST scenario | Initiating action | Success criteria |
|---|---|---|
| Utility loss | Open utility main / MV switch | All emergency branches ≤ 10 s; UPS rides through on battery, no IT drop |
| Generator fail-to-start | Disable one gen start circuit | Load-shed priorities execute; alarm to EPMS/BMS; remaining gens carry priority loads |
| Gen trip on load | Simulate overspeed/low oil on one unit | Load shed, bus stable within mfr transient limits, alarms |
| UPS module failure | Trip one UPS module (N+1) | Redundant modules carry load; no transfer to bypass |
| Battery end of autonomy | Run on battery to low-voltage alarm | Alarms at set points; controlled transfer per sequence |
| Return to normal | Restore utility | Retransfer after delay, gens cool down, all alarms clear |
- Pre-IST readiness review: all L3/L4 complete, open issues not impacting IST, MOP/SOP approved, safety plan.

### Step 8 — Issues log and closeout
| ID | System | Description | Severity (H/M/L) | Responsible | Date opened | Resolution | Verified by | Closed |
- Final Cx report: summary, test results, open issues with plan, deferred tests, lessons learned.
- Turnover: O&M manuals, as-builts, test reports, settings files, spare parts, training records (video), warranties, systems manual.

### Step 9 — UPS, battery and EPMS functional tests
| System | Tests |
|---|---|
| UPS | Mode transfers (normal → battery → bypass → maintenance bypass → return), no-break verification with power quality recorder, efficiency at 25/50/75/100% load, alarms to EPMS/BMS |
| Batteries (VRLA/VLA/Li-ion) | Discharge/capacity test at rated runtime (IEEE 1188 VRLA, IEEE 450 VLA), ohmic baseline per cell, monitoring calibration |
| Paralleling switchgear | Sync, load share (kW/kvar), load add/shed priorities, bus-fail and gen-fail scenarios |
| EPMS/BMS | Point-to-point verification of every analog/status point, alarm thresholds, trend logging, time sync |
| Lighting controls | Occupancy/daylight functional tests per energy code (e.g., ASHRAE 90.1 Section 9.4.3) |

### Step 10 — Acceptance testing matrix (examples, NETA ATS)
| Equipment | Key tests | Typical acceptance basis |
|---|---|---|
| LV switchboard / panelboard | IR at 1,000 VDC, bus contact resistance, torque audit | Table 100.1 (≥ 100 MΩ, 600 V class); ±50% of lowest similar value |
| LV power breaker | IR, contact resistance, primary injection LT/ST/I/GF with final settings | Mfr TCC band; study settings |
| Dry/liquid transformer | IR + PI, TTR, winding resistance, PF/tan δ (MV) | PI ≥ 2.0; TTR ≤ 0.5%; winding R ≤ 1% vs factory |
| MV cable | IR, VLF withstand, tan δ or PD | IEEE 400.2 / 400.3 values for cable class |
| Grounding electrode system | Fall-of-potential | Design value; NETA ≤ 5 Ω large commercial/industrial |
| GFP system | Pickup, timing, interlocks, neutral sensor polarity | NEC 230.95(C) performance test, written record |
| Protective relays | Settings, pickup, timing, trip circuit, targets | Coordination study |

### Step 11 — Cx documentation set
Cx plan, OPR/BOD review comments, submittal review log, checklists, NETA reports, FPT/IST scripts (signed), issues log, training records, systems manual, final Cx report, and post-occupancy (~10-month) warranty review report.

## Checks & common mistakes
- Testing breakers with factory default settings instead of study settings.
- No baseline NETA ATS data → maintenance trending impossible later (hand-off to electrical-maintenance).
- IST performed before L4 is complete → test becomes troubleshooting, delays turnover.
- Load bank test at less than the specified load, or no exhaust temperature/kW logging.
- Forgetting GFP performance test record (NEC 230.95(C)) and NEC 700.3 witness test for emergency systems.
- Issues closed without verification by the CxA.
- Training not recorded or delivered before operators are assigned.
- Cx engaged too late (no OPR/BOD, no Cx specs in bid documents).
- Phase rotation not verified at the ATS normal vs. emergency sources (motors run backward on generator).
- Battery and UPS tests skipped because the load bank is "on order"; IST then runs on untested runtime.
- 2-hour generator test at less than nameplate kW (less site derating), or building load counted without metering it.
- Recording generator data only every 15 min from start — the first 15 min need 5-min readings.
- Neutral-ground bonding wrong at the generator/ATS (3-pole vs. 4-pole ATS) → GFP nuisance trips or missed trips.
- Cx agent writing FPTs from the spec instead of the approved sequence of operations and submittals.
- Closed-transition ATS tested without the utility's interconnection approval (paralleling time limits).

## Output template
```markdown
# Electrical Commissioning Plan — [Project] — Rev [__]
**CxA:** [__] | **Owner:** [__] | **Delivery:** [__] | **Target energization:** [__]
## 1. Cx scope and systems list (L1–L5 per system)
## 2. Roles & responsibilities (RACI: Owner, A/E, GC, EC, vendors, CxA, testing agency)
## 3. Schedule integration (FWT, energization, FPT, IST, training, closeout)
## 4. Acceptance testing matrix (NETA ATS)
| Equipment | Tests | Acceptance criterion ref | Responsible | Witness |
## 5. Functional test scripts (index)
## 6. IST scenarios and success criteria
## 7. Issues log procedure & severity definitions
## 8. Turnover / documentation requirements
## 9. Training plan
```

## Standards referenced
ASHRAE Guideline 0-2019 (The Commissioning Process), ASHRAE/IES Standard 202, ASHRAE Guideline 1.1 (HVAC&R technical Cx — interface), ANSI/NETA ATS-2021, NFPA 70 (NEC) 110.16, 110.24, 110.26, 230.95(C), 408.4, Articles 700/701/702/708 (700.3 testing), NFPA 110-2022 (Chapter 7 — 7.13.4.1 cold-start test, 7.13.4.3 2-hour full-load test, 7.13.4.4 cycle crank, 7.13.4.5 safety indications; Chapter 8), NFPA 99 (healthcare), NFPA 70E, CSI MasterFormat 01 91 13 and 26 08 00, LEED v4.1 EA prerequisite Fundamental Commissioning, IEEE 450 and IEEE 1188 (battery capacity testing), ASHRAE/IES 90.1 (lighting control functional testing).

## Worked example
Hospital addition: 1,250 kW diesel generator, three ATSs (life safety, critical, equipment branches), NFPA 110 Level 1.
- L1: witness generator factory test (full load 2 h, transient steps). L3: NETA ATS on switchboard and ATSs; GFP test on 2,000 A main recorded.
- FPT ATS-LS: open normal source at 10:00:00.0; gen start 10:00:01.2, rated V/Hz at 10:00:07.8, transfer at 10:00:08.4 → 8.4 s ≤ 10 s → pass. Retransfer delay set 30 min (OPR) verified; cool-down 5 min verified.
- Load bank: 1,250 kW × 2 h; readings every 15 min stable at 1,248–1,252 kW, 480 V ± 1%, 60.0 Hz; 100% block load step dip 22% recovered within 4.1 s vs. mfr data 25%/5 s → pass.
- IST: utility failure with 620 kW building load + 400 kW load bank; all three branches restored within 9.6 s; EPMS alarms 14/15 received — issue #37 (ATS-EQ "not in auto" alarm missing), H severity, closed after retest 2 days later.

### Worked example 2 — UPS battery acceptance (data center module)
500 kW UPS, VRLA string of 240 cells, design runtime 10 min at 500 kW, end voltage 1.67 V/cell.
- Discharge at rated 500 kW (load bank on UPS output); temperature-corrected to 25 °C.
- String reached 1.67 V/cell × 240 = 400.8 V at 9 min 12 s → capacity = 9.2 / 10 = 92% of rated runtime.
- Many purchase specs accept ≥ 90% at acceptance (IEEE 1188 uses 80% as the replacement criterion); this project's spec requires 100% → issue #52, H severity.
- Cells: 3 cells below 1.75 V at 8 min while string average 1.79 V → replace those 3 cells, recharge 72 h, repeat discharge; retest 10 min 26 s (104%) → closed.
- Ohmic baseline recorded for all 240 cells after recharge for the maintenance program.
