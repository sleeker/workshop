---
id: indiginiousfort
name: indiginiousfort
status: in-progress
machines_used: [lowrider-v4-cnc]
services_used: []
suppliers_used: [bunnings]
skills_used: [cnc-routing, woodworking, finishing]
last_updated: 2026-12-31
---

# indiginiousfort

Parametric OpenSCAD rework of `toddlers-fort-v1` (`1600 × 1600 mm` footprint, `600 mm` deck height, `600 mm` upper toddler safety railing) under the MakerSpace workflow, replacing all external wall decking slats and lining the interior of the under-deck crawl-in tunnel with `18 mm` CNC-cut Marine Plywood featuring `90°` V-carved Indigenous-inspired geometric motifs matching `Indigenous Kitchen`.

## Key Design Decisions & What Worked

- **565 mm Panel Height for 2-Across Full-Sheet Nesting & Ground Clearance:** Sizing marine ply cladding to `565 mm` (on `600 mm` timber frames) provides `20 mm` bottom clearance off wet soil/grass and a `15 mm` top rail reveal, while allowing two `1420 × 565 mm` panels to nest side-by-side inside a `1200 × 2400 mm` LowRider v4 sheet (`15 + 565 + 24 + 565 + 15 = 1184 mm <= 1200 mm`). This cuts total marine ply stock from **9 sheets down to 5 sheets** (4 full sheets + 1 half-sheet).
- **81 mm Sandwich Wall Inside 90 mm Corner Posts:** Centering the `90 × 45 mm` timber framing inside the `90 × 90 mm` H4 corner posts allows `18 mm` exterior carved marine ply and `18 mm` interior tunnel carved marine ply (`18 + 45 + 18 = 81 mm <= 90 mm`) to fit completely between the posts with a `4.5 mm` reveal on each side and zero inside-corner mitering or collisions.
- **Single-Polygon Wavy V-Carve Ribbons:** Building `wavy_track_2d()` via a single OpenSCAD `polygon()` ribbon (instead of chained `hull()` circles) cuts render time to `~0.3 s` for a 15-panel full fort assembly and exports cleaner single-contour `.dxf` vectors for CAM V-carving.
- **Layered Foreground-Masking for Complex 2D V-Carve Murals:** For the interior tunnel side walls (`Panel 3 Int` Kimberley Boab Grove and `Panel 4 Int` full-length Rainbow Serpent), subtracting `offset(r = +5..16 mm)` silhouette masks of foreground trees/pods/serpent bodies from background earth-dot rows and wavy songlines prevents overlapping V-carve grooves while keeping DXF export under `~0.1 s` per sheet.

## Lessons Learned & Gotchas

- **Verify `rotate([90, 0, ...])` Panel Orientation Before Export:** When standing 2D XY panels (`Y = 0..ply_h`, `Z = 0..sheet_thickness`) upright onto a vertical wall, `rotate([90, 0, 180])` keeps `Y` pointing `+Z` (right-side up) with the carved `+Z` face pointing `+Y` (outward), while `rotate([90, 0, 0])` points the carved face `-Y` (inward into the tunnel).
- **Always V-Carve Before Profile Cut:** Run `cnc_sheet<N>_vcarve.dxf` (`90°` V-bit, `2.0 mm` deep) first while panels are rigidly held in the full sheet, then swap to the `6.35 mm` (`1/4"`) downcut/compression bit and re-zero Z only for `cnc_sheet<N>_profile.dxf`.

## Measured Tolerances & Real-World Data

| Item / Material | Nominal | Measured / Working Value | Notes |
| :--- | :--- | :--- | :--- |
| Marine Plywood (`sheet_thickness`) | `18.0 mm` | `17.2–18.1 mm` (caliper check before CAM) | Parameterized in `cad/params.scad` |
| V-Carve Groove Depth (`vcarve_depth`) | `2.0 mm` | `2.0 mm` | `90°` V-bit (`vbit-90deg`), two-tone ochre stain + cream infill |
| CNC Screw Pilot Holes (`pilot_dia`) | `3.5 mm` | `3.5 mm` | Pre-drilled for `10G × 45–50 mm` SS decking screws |

## Propagated Workshop Updates

- Added `wiki/projects/indiginiousfort.md`, indexed in `wiki/README.md`, and logged in `wiki/log.md`.
