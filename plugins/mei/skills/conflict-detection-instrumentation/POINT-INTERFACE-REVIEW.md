# Point and package interface review

**Trigger:** Reconcile an approved I/O list with package schedules, loop or termination drawings, controls narratives, or SCADA point exports. Use I/O-list drafting (`generalist-instrumentation`, IO-LIST.md) to create the baseline instead.

**Require:** named plant/package boundary; stable tag or approved alias crosswalk; source locators, revisions, and direction convention; named interface owners. Compare only the approved project scope.

1. Join by equipment and signal ID. Report unmapped IDs and aliases as unresolved; do not merge on a similar description.
2. Compare endpoint, direction, physical/network/derived classification, type, range and units, and terminal or tag mapping only where documented. Distinguish missing, conflicting, incomparable, and not applicable.
3. If an alarm, permissive, interlock or failure response appears in one source only, record the difference and refer it to the process/I&C owner. Do not infer the intended behavior, assign an address, change logic, or alter a live system.
4. Return one row per issue: signal ID, two source references/revisions, observed difference, operational or deliverable impact, owner, and evidence needed to close.

**Stop:** no authoritative tag mapping, incompatible source revisions, or a proposed change to an approved control or safety decision.
