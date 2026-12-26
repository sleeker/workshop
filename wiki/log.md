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

## 2026-12-03 — Hammerv1
- **Source**: `Hammerv1`
- **Wiki Updates**: Added `wiki/projects/hammer-v1.md` and indexed it in `wiki/README.md`.
- **Catalog Updates**: None (used existing `lowrider-v4-cnc` and `bunnings` entries).
- **Key Takeaways**:
  - Using `8.0 mm` hardwood alignment dowels (`8.2 mm` bores) in laminated `18 mm` CNC plywood builds allows single-bit (`6.35 mm` / `1/4"`) fabrication with zero bit changes while preventing ply-stack slip during PVA glue-up.
  - A 4-layer `18 mm` marine plywood mallet (`135 × 80 × 72 mm` head, `300 mm` overall) nests cleanly inside a `440 × 330 mm` offcut and weighs `~700 g` solid (or `~1.05 kg` with optional internal steel-shot pockets).

## 2026-12-24 — F18_simrig
- **Source**: `F18_simrig`
- **Wiki Updates**: Added `wiki/projects/f18-simrig.md` and indexed it in `wiki/README.md`.
- **Catalog Updates**: None (used existing `lowrider-v4-cnc`, `bambu-lab-a1`, `bunnings`, `ple`, and `msy` entries).
- **Key Takeaways**:
  - A full-scale `1060 × 1450 × 940 mm` F/A-18C cockpit tub in `12 mm` ply/MDF with 8 internal ribs, contoured MIP, and canopy sill framing nests cleanly onto 3 full `1200 × 2400 mm` sheets + 1 half-sheet (`1200 × 1200 mm`) on the LowRider v4.
  - Pairing a CNC-cut `150 mm` DZUS console bay with modular `150 × 160 mm` 3D-printed switch tiles and internal `M3` heat-set Arduino trays allows rapid DCS-BIOS instrumentation iteration without re-cutting timber.

## 2026-12-26 — toolcab
- **Source**: `toolcab`
- **Wiki Updates**: Added `wiki/projects/toolcab.md` and indexed it in `wiki/README.md`.
- **Catalog Updates**: None (used existing `lowrider-v4-cnc` and `bunnings` entries; recorded Bunnings I/N `2580701` Tactix 310mm 22-Compartment box dimensions `310 × 240 × 50 mm`).
- **Key Takeaways**:
  - Bunnings Tactix 310mm 22-Compartment Organiser Storage Box (`I/N 2580701`, Model `320018`) measures `310 mm (W) × 240 mm (D) × 50 mm (H)`; a `316 × 242 × 58 mm` slot gives smooth clearance.
  - Using `6 mm` thin plywood/MDF shelves in `6.0 mm` deep × `6.2 mm` wide dados (cut with a `3.175 mm` / `1/8"` bit) avoids shelf sag across `316 mm` spans and respects LowRider v4 minimum slot-width rules (`>= 1.10 × tool_dia`).
  - Rotating Top & Bottom panels `90°` nests the entire `16 mm` MDF carcass (`521 × 1167 mm`) onto a single Bunnings `1200 × 600 × 16 mm` MDF project panel.
