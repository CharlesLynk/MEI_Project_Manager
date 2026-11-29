---
name: specifications-civil
description: Civil discipline skill for the Specifications brain - coordination only. Edits site-work, restoration, utility, support and penetration provisions that Electrical and I&C scope depends on, from approved Civil masters and agency or owner requirements, leaving material classes, compaction, testing frequencies and acceptance limits open until the Civil lead supplies them.
---
# Specifications discipline skill: Civil

Discipline skill for agent `specifications`. It adds to the agent's brain and never replaces it. Requires `mei-engineering-rules` and `mei-task-packet`. Skills named below are loaded by name, together with this one.

Coordination and review only. No approved Civil design basis exists in the brains. The Civil lead verifies technical content before use.

## Use for

- Site-work provisions tied to Electrical and I&C scope: trenching and backfill for duct banks and conduit, concrete encasement, manholes and handholes, equipment pads, pavement and surface restoration, penetrations and supports.
- Coordinating references between Electrical or I&C sections and the Civil sections that govern the same work.

## Sources to require

Approved Civil master sections; agency or owner site requirements named in the requirements register; the Civil drawings at a stated revision; the Electrical or I&C section that references the work.

## Procedure additions

1. Trace each site-work requirement to the scope it serves and to the section that governs it. Where a Civil section governs, the Electrical or I&C section references it and does not restate it.
2. Distinguish required outcomes from the contractor's means and methods.
3. Check each interface with structural and process trades: who excavates, who places concrete, who restores.
4. Confirm inspection and acceptance provisions are the approved ones.

## Rules

- Leave material classes, compaction, cover, testing frequencies and acceptance limits as `[OPEN - Civil lead]` until a governing source supplies them.
- Do not write a Civil requirement from general knowledge or from an Electrical go-by.
- For Transportation work, use the agency's standard specifications named in the packet.