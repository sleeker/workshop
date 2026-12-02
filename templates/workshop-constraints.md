# Workshop Hardware, CAD Constraints & Living Wiki

This project builds physical parts using the hardware and knowledge base documented in `workshop/`. Write all project-specific CAD (`.scad`), manufacturing exports (`.stl`, `.dxf`, `.svg`), and `BOM.md` files into this build repository, while actively keeping `workshop/wiki/` and the `workshop/` catalogs up to date with reusable cross-project learnings.

## Mandatory Pre-Design Checks

1. **Read Workshop Specs & Wiki Before Writing CAD or Planning Builds**:
   - Read `workshop/machines/bambu-lab-a1.md`, `workshop/machines/lowrider-v4-cnc.md`, `workshop/materials/reference-tolerances.md`, and `workshop/wiki/README.md` (plus relevant `workshop/wiki/topics/` pages) before sizing parts or joints.
   - Check `workshop/workshop-skills/README.md`, `workshop/services/` (e.g., Action Laser Cutting for metal plate), and `workshop/suppliers/` (Bunnings, PLE, MSY) when choosing fabrication approaches and compiling `BOM.md`.
2. **Enforce Machine Envelopes**:
   - **Bambu Lab A1 (FDM)**: Max `256 × 256 × 256 mm`, `0.4 mm` nozzle, PLA/PETG/TPU only (no ABS/ASA/PC/PA open-frame). Call `assert_fits_bambu_a1([x, y, z], "name")` from `workshop/scad-libs/workshop.scad`.
   - **LowRider v4 CNC**: Max `1200 × 2400 mm` sheet (`1170 × 2370 mm` recommended net nesting area with `15 mm` edge margin, `~80 mm` Z). Call `assert_fits_lowrider_v4([x, y, z], "name")`.
3. **CNC & 3D Print Geometry Rules**:
   - Reuse `workshop/scad-libs/fasteners.scad` and `workshop/scad-libs/cnc_helpers.scad`.
   - All internal CNC joinery corners must include dogbone or T-bone reliefs (`>= 1.08 × endmill_dia`) for `6.35 mm` (`1/4"`) or `3.175 mm` (`1/8"`) bits.
   - Always parameterize `sheet_thickness` (never hardcode nominal `"18 mm"` plywood thickness).
4. **Deliverables Structure**:
   - Place parametric source files in `cad/`, generated print/cut artifacts in `exports/stl/` and `exports/dxf/`, and maintain an up-to-date `BOM.md` covering 3D prints, CNC sheet cuts, third-party fabricated parts, and off-the-shelf fasteners.

## Living Wiki & Dynamic Workshop Updates

5. **Capture Cross-Project Learnings from Conversations**:
   - Whenever a design or build conversation reveals reusable lessons, real-world measured dimensions/tolerances, proven joinery/wiring patterns, or verified supplier SKUs, distill them into `workshop/wiki/topics/` and/or `workshop/wiki/projects/<project-slug>.md`, update `workshop/wiki/README.md`, and append a dated entry to `workshop/wiki/log.md`.
6. **Dynamically Update Skills, Suppliers, Services & Tools**:
   - When the user mentions or adopts new tools/machines/bits/filaments, workshop skills, third-party services, or suppliers during a project conversation, update the corresponding files in `workshop/machines/`, `workshop/workshop-skills/README.md`, `workshop/services/`, `workshop/suppliers/`, or `workshop/materials/reference-tolerances.md` following their `_template.md` conventions.
   - Note any edits made inside the `workshop/` submodule at the end of the task so they can be committed on `workshop`'s branch and synced across other projects.
