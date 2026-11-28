---
id: bambu-lab-a1
name: Bambu Lab A1
manufacturer: Bambu Lab
category: fdm-3d-printer
kinematics: cartesian-bedslinger
envelope_mm:
  x: 256
  y: 256
  z: 256
nozzles_mm:
  installed: 0.4
  available: [0.4]        # Add 0.2, 0.6, 0.8 as acquired
max_hotend_temp_c: 300
max_bed_temp_c: 100
filament_diameter_mm: 1.75
ams_lite_installed: false  # Set to true if AMS Lite (4-color) is attached
supported_materials: [PLA, PETG, TPU, PVA]
avoid_materials: [ABS, ASA, PC, PA, CF-filled-without-hardened-nozzle]
export_formats: [stl, 3mf, step]
---

# Bambu Lab A1 — FDM 3D Printer

Open-frame high-speed Cartesian ("bed-slinger") FDM 3D printer used for functional brackets, shop jigs, enclosures, alignment templates, dust collection adapters, and custom hardware.

## Machine Envelope & Hardware Limits

| Parameter | Value | Design Impact |
| :--- | :--- | :--- |
| **Build Volume (X × Y × Z)** | `256 × 256 × 256 mm` | Single-piece prints must fit within `256 mm` per axis (or up to ~`340 mm` diagonally for thin parts rotated `45°` in XY). Split larger parts with dowel/dovetail/bolt joints. |
| **Installed Nozzle** | `0.4 mm` Stainless Steel | Default line width `0.42 mm`; standard layer height `0.20 mm` (range `0.08–0.28 mm`). |
| **Optional Nozzles** | `0.2 / 0.6 / 0.8 mm` | Only target non-`0.4 mm` line widths if explicitly requested; `0.4 mm` or `0.6 mm` hardened steel required for abrasive CF/GF filaments. |
| **Hotend / Bed Max Temp** | `300 °C` / `100 °C` | Standard plate is Textured PEI. |
| **Enclosure** | None (Open Frame) | Stick to **PLA, PETG, TPU**. Avoid warping-prone high-temp engineering plastics (**ABS, ASA, PC, Nylon/PA**). |

## Design Rules for OpenSCAD Parts

1. **Envelope Verification**:
   - Import `include <../workshop/scad-libs/workshop.scad>` and call `assert_fits_bambu_a1([dim_x, dim_y, dim_z], "part_name");` on every printable component.
2. **Wall Thickness & Layer Multiples**:
   - Minimum vertical wall thickness: `1.2 mm` (3 walls), `1.68–2.0 mm` (4–5 walls) for load-bearing shop jigs and brackets.
   - Design horizontal floor/roof thicknesses as multiples of `0.20 mm` (minimum `0.80–1.20 mm`, structural `1.60–2.40 mm`).
3. **Print Orientation & Bed-Slinger Stability**:
   - Orient parts so tensile/bending loads run **along XY perimeters**, never across Z layer lines.
   - Because the Y-axis moves the print bed, orient tall/slender parts with their **longest base footprint aligned with the Y-axis** to prevent wobble at high Z heights.
4. **Support-Free Geometry**:
   - Keep overhangs `<= 45°` from vertical (`<= 55°` for small chamfers). Prefer `45°` bottom chamfers over bottom fillets (`fillets` start at near-`90°` overhang on the bed and print poorly).
   - Keep flat unsupported bridges `<= 25 mm`. For upside-down counterbored bolt holes, enable `print_bridge = true` in `counterbore_hole()` (`0.20 mm` sacrificial single-layer bridge) instead of using slicer supports.
   - For horizontal bolt holes `>= 6 mm` diameter, add a teardrop top or slight vertical clearance (`+0.2 mm`) so top-arch sag does not bind bolts.
5. **Default Fit Clearances (PLA / PETG @ `0.4 mm` Nozzle)**:
   - **Press / Interference Fit** (bearings, dowels): `0.00 to +0.05 mm` radial (`+0.05 to +0.10 mm` on diameter)
   - **Snug / Sliding Location Fit**: `+0.15 mm` radial (`+0.30 mm` on diameter)
   - **Free / Hinge / Loose Clearance Fit**: `+0.25 to +0.30 mm` radial (`+0.50 to +0.60 mm` on diameter)
   - **Print-in-Place Moving Gap**: `>= 0.35 mm` gap
