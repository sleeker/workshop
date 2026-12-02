---
name: workshop-cad
description: >-
  Design physical parts, OpenSCAD (.scad) models, STL/DXF exports, cut lists, and
  Bills of Materials (BOM.md) tailored to the workshop's Bambu Lab A1 (256x256x256 mm)
  and LowRider v4 CNC (1200x2400 mm). Activate when designing parts, jigs, enclosures,
  brackets, furniture, CNC sheet layouts, OpenSCAD code, or project BOMs.
---

# Workshop CAD, Export & BOM Workflow

Follow this procedure whenever designing hardware, writing OpenSCAD models, exporting manufacturing files, or compiling a `BOM.md` for this workshop.

## 1. Load Machine Constraints, Capabilities & Wiki First

Before choosing part dimensions, joinery, fabrication methods, or fasteners, read the relevant spec and knowledge files in the `workshop` repository:
- **3D Printed Parts**: [bambu-lab-a1.md](../../machines/bambu-lab-a1.md) (`256 × 256 × 256 mm`, `0.4 mm` nozzle, PLA/PETG/TPU, support-free orientation)
- **CNC Sheet / Milled Parts**: [lowrider-v4-cnc.md](../../machines/lowrider-v4-cnc.md) (`1200 × 2400 mm` sheet envelope, `6.35 mm` / `3.175 mm` endmills, dogbone reliefs)
- **Clearances & Stock Thickness**: [reference-tolerances.md](../../materials/reference-tolerances.md)
- **Skills, Services & Suppliers**: [workshop-skills/README.md](../../workshop-skills/README.md), [services/](../../services/), and [suppliers/](../../suppliers/)
- **Cross-Project Knowledge Base**: [wiki/README.md](../../wiki/README.md) (check relevant `wiki/topics/` and `wiki/projects/` pages for past lessons and measured values)

## 2. Write Parametric, Verified OpenSCAD Code

1. **Import Shared Workshop Libraries**:
   - `include <../workshop/scad-libs/workshop.scad>` — envelope constants & `assert_fits_bambu_a1()` / `assert_fits_lowrider_v4()`.
   - `use <../workshop/scad-libs/fasteners.scad>` — metric bolts, counterbores, hex nut traps, heat-set insert bosses, 2020 profiles.
   - `include <../workshop/scad-libs/cnc_helpers.scad>` — `ENDMILL_1_4_IN` / `ENDMILL_1_8_IN`, `dogbone_rect_2d()`, `tbone_edge_slot_2d()`, and `sheet_panel_extrude()`.
2. **Parameterize Physical Stock**:
   - Expose `sheet_thickness`, `joint_clearance`, `print_clearance`, and `export_2d` at the top of `.scad` files so caliper measurements update every joint cleanly.
3. **Assert Envelopes**:
   - Every printable module must call `assert_fits_bambu_a1([x, y, z], "part_name");`.
   - Every CNC panel or nested sheet layout must call `assert_fits_lowrider_v4([x, y, z], "panel_name");`.

## 3. Validate & Export Manufacturing Files

- Run OpenSCAD from the CLI to verify zero syntax errors or failed envelope assertions, and generate deliverables in the active build repo (never inside `workshop/`):
  - **3D Print Parts**: `exports/stl/<part_name>.stl`
  - **CNC 2D Through-Cut Profiles**: `exports/dxf/<panel_name>.dxf` (or `.svg`, 1 unit = `1 mm`, using `-D export_2d=true`)
  - **CNC 2.5D Stepped Pockets**: Separate per-depth `.dxf` files with pocket depth in the filename (e.g., `<panel>_pocket_6mm.dxf`)

## 4. Maintain `BOM.md` & Cut/Print Summary

Keep a structured `BOM.md` in the active build project containing:
1. **3D Printed Parts Table** — Part name, STL file link, quantity, recommended filament (PLA/PETG/TPU), layer height/walls/infill, and print orientation notes.
2. **CNC Cut List & Sheet Nesting** — Panel name, DXF/SVG file link, quantity, stock material & nominal thickness, overall `X × Y` dimensions, target endmill (`6.35 mm` vs `3.175 mm`), and sheet count (`1200 × 2400 mm`).
3. **Purchased Hardware & Fasteners** — Metric bolts, nuts, heat-set inserts, bearings, wood screws, extrusions, and finishes with quantities and preferred suppliers from [suppliers/](../../suppliers/).

## 5. Update the Workshop Wiki & Catalogs

At natural milestones or whenever a design conversation surfaces durable cross-project knowledge:
1. **Update the Wiki**: Record reusable lessons, measured stock/fit values, or project takeaways in `workshop/wiki/topics/` and/or `workshop/wiki/projects/<project-slug>.md`, update `workshop/wiki/README.md`, and append a dated entry to `workshop/wiki/log.md`.
2. **Propagate Inventory & Capability Changes**: Dynamically add or refine entries in `workshop/machines/`, `workshop/workshop-skills/README.md`, `workshop/services/`, `workshop/suppliers/`, or `workshop/materials/reference-tolerances.md` when new tools, skills, services, suppliers, or verified tolerances come up.
3. **Call Out Submodule Changes**: Let the user know which files inside `workshop/` were updated so they can commit and push them from the submodule branch.
