# I&C task: build or update an I/O list

Load with the I&C discipline file (instrumentation.md) for a new schedule or a scoped revision. Confirm the system boundary, target template, stable ID convention, and authorized P&IDs, instrument index, narrative, and package interface schedules.

1. Inventory source points per equipment package. Preserve each source revision and row, drawing callout or clause. Record which endpoint defines signal direction.
2. Draft one row per independently tracked point. Include equipment ID, signal ID, description, physical/network/derived classification, direction, source, destination, type and units/range where applicable, responsible party, source and status. Separate spare capacity from active points. Don't assign addresses, terminals, alarm limits or fail states unless supported and explicitly in scope.
3. Reconcile duplicate IDs, orphaned equipment references, conflicting directions, incompatible units and unmapped vendor signals. Distinguish missing data from not applicable. When editing an existing list, report additions, changes and proposed retirements by stable ID; do not silently delete or renumber records.
4. Return the draft list, source coverage, change log and open interface findings. Route mismatches with other deliverables to Conflict Detection and route proposed interface changes to the responsible engineer.
