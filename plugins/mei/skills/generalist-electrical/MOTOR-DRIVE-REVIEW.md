# Motor and drive package review

**Trigger:** Draft or review an LV motor, starter, or VFD circuit/package.  
**Method reference:** `motors-drives` for sizing method, tables, checks and worked examples; `hvac-electrical` for MCA/MOCP equipment. Values there are candidates until matched to the project's adopted edition and the selected manufacturer data.  
**Mode:** Evidence review. Apply a calculation method only if the Electrical owner authorizes it and its governing source is verified.

**Require:** equipment tag; one-line and schedule revisions; motor nameplate and duty; supply configuration and fault basis; installation and motor-lead conditions; selected starter or drive data; required operating modes; governing edition and owner criteria. If any missing input prevents a finding, mark that check `not verified`.

| Check | Compare |
|---|---|
| Current basis | Record nameplate current, applicable code-table current, and selected drive input/output ratings separately. For each conductor, overload, protective device or disconnect check, record the basis that actually governs. Do not substitute one current basis for another. |
| Protection and ratings | Separate branch short-circuit/ground-fault protection from motor overload protection. Verify the selected drive's allowed upstream protective device and the conditions supporting the assembly rating. Compare available fault current with the applicable documented ratings. |
| Starting and operation | Check motor/load duty, starting or transfer mode, and relevant utility/generator constraints against an approved study or owner criterion. Do not infer voltage-dip acceptance from a generic percentage. |
| Installation and drive application | Check enclosure/environment, lead length, motor compatibility, cooling and any filter or derating requirements against selected equipment documentation; use the approved harmonic-study basis where required. |
| Controls interface | Record who owns start/stop, command source, speed reference, status/fault feedback, bypass and safety interface. Route behavior and signal reconciliation to I&C. Do not infer interlocks or change settings during review. |

**Return:** tag, item checked, source locator/revision, governing basis, observed value or gap, status, and owner action. Keep equipment data, design assumptions, and approved selections distinguishable. Use the existing Specifications or Submittal Review brain for contract wording or vendor compliance.

**Stop:** no verified edition or manufacturer basis for a material conclusion; disputed circuit/controls ownership; proposed changes to protective settings, operational logic, or safe operation. Escalate rather than applying example values.
