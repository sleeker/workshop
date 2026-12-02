# Workshop Wiki Log

Chronological record of cross-project learnings added to the wiki and dynamic updates propagated to `machines/`, `workshop-skills/`, `services/`, `suppliers/`, and `materials/`.

<!--
Entry format:
## YYYY-MM-DD — <Project Name or Topic>
- **Source**: `<project-repo-name>`
- **Wiki Updates**: Added/updated `wiki/topics/...` or `wiki/projects/...`
- **Catalog Updates**: Updated `machines/...`, `workshop-skills/README.md`, `services/...`, `suppliers/...`, or `materials/reference-tolerances.md`
- **Key Takeaways**:
  - Concise reusable lesson or measured value (`mm` / `°`).
-->

## 2026-12-02 — Initialize Workshop Wiki
- **Source**: `workshop`
- **Wiki Updates**: Created `wiki/README.md`, `wiki/log.md`, `wiki/projects/_template.md`, and `wiki/topics/_template.md`.
- **Catalog Updates**: Added `workshop-skills/`, `services/` (Action Laser Cutting), and `suppliers/` (Bunnings, PLE, MSY).
- **Key Takeaways**:
  - Enabled living cross-project wiki updates and dynamic maintenance of skills, suppliers, services, and tools when `workshop` is used as a git submodule.

## 2026-12-02 — WorkbenchDrawers
- **Source**: `WorkbenchDrawers`
- **Wiki Updates**: Added `wiki/projects/workbench-drawers.md` and indexed it in `wiki/README.md`.
- **Catalog Updates**: None (used existing `lowrider-v4-cnc`, `bambu-lab-a1`, and `bunnings` entries).
- **Key Takeaways**:
  - Asymmetric end-to-end flip tabs (`140 mm` / `540 mm` on an `800 mm` runner) allow 20 identical 2D-cut plywood runners to lock into both faces of a shared `18 mm` center divider with zero slot overlap.
  - Doubling base plywood to `36 mm` with three `140 mm` caster rails under left, center, and right vertical walls supports 6× `100 mm` locking casters cleanly for a `1700 × 900 × 900 mm` rolling drawer bench.
