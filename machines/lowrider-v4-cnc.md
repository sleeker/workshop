---
id: lowrider-v4-cnc
name: V1 Engineering LowRider v4 CNC
manufacturer: V1 Engineering
category: cnc-router
kinematics: gantry-full-sheet
envelope_mm:
  x: 1200
  y: 2400
  z: 80                    # Update to match exact spoilboard-to-collet Z clearance
recommended_sheet_margin_mm: 15
safe_nested_area_mm:
  x: 1170
  y: 2370
spindle:
  type: trim-router        # e.g. Makita RT0700C / RT0702C / RT0701C
  rpm_range: [10000, 30000]
  collets_mm: [3.175, 6.35] # 1/8" (3.175 mm) and 1/4" (6.35 mm); add 6.0 / 8.0 if owned
endmills_inventory:
  - id: upcut-6.35
    diameter_mm: 6.35
    imperial: "1/4 in"
    flutes: 1
    type: single-flute-upcut
    use: Through-cuts, pockets, and fast roughing in plywood/MDF/HDPE/acrylic
  - id: downcut-6.35
    diameter_mm: 6.35
    imperial: "1/4 in"
    flutes: 2
    type: two-flute-downcut
    use: Tearout-free top edges, shallow pockets, dados, and rabbets in plywood/veneer
  - id: compression-6.35
    diameter_mm: 6.35
    imperial: "1/4 in"
    flutes: 2
    type: compression
    use: Clean top-and-bottom full-depth profile cuts in veneered plywood/melamine
  - id: upcut-3.175
    diameter_mm: 3.175
    imperial: "1/8 in"
    flutes: 1
    type: single-flute-upcut
    use: Tight dogbones, small bolt slots, fine detail pockets, thin acrylic/plywood
  - id: vbit-90deg
    diameter_mm: 12.7
    angle_deg: 90
    type: v-bit
    use: Chamfers, engraving, lettering, and fold-miter grooves
supported_materials: [Plywood, MDF, Hardwood, Melamine, Cast-Acrylic, HDPE, Foam, Aluminum-light]
export_formats: [dxf, svg, stl, step]
---

# V1 Engineering LowRider v4 — Full-Sheet CNC Router (`1200 × 2400 mm`)

Large-format gantry CNC router capable of processing full metric **`1200 × 2400 mm`** sheets (cabinetry, shop furniture, workbenches, French cleat storage, templates, enclosures, and large structural panels).

> **Customization Note**: Verify `envelope_mm.z` (`80 mm` nominal), `collets_mm`, and `endmills_inventory` in the YAML frontmatter above against your exact spoilboard setup and bit tray.

## Machine Envelope & Workholding Limits

| Parameter | Value | Design & Nesting Impact |
| :--- | :--- | :--- |
| **Max Sheet / Cut Area (X × Y)** | `1200 × 2400 mm` | Handles full metric sheets (`1200 × 2400 mm`). Leave a **`15 mm` perimeter margin** (`1170 × 2370 mm` net area) when possible for screw/clamp clearance and factory edge trim. |
| **Nominal Z Clearance** | `~80 mm` | Must accommodate `material_thickness + tool_cut_length + safe_retract_z (5–10 mm)`. Keep LowRider Z compact for maximum rigidity. |
| **Standard Primary Bit** | `6.35 mm` (`1/4"`) | Default design bit for `12–25 mm` sheet goods. Switch to `3.175 mm` (`1/8"`) for thin stock (`<= 9 mm`) or tight joinery features. |
| **Nested Part Spacing** | `>= 20 mm` gap | Minimum spacing between adjacent parts on a sheet (`2 × tool_dia + ~7 mm` web) so holding tabs (`10 mm` wide × `3–4 mm` thick) hold securely without spoilboard flex. |

## Design Rules for CNC OpenSCAD Parts

1. **Envelope Verification**:
   - Import `include <../workshop/scad-libs/workshop.scad>` and call `assert_fits_lowrider_v4([dim_x, dim_y, thickness], "panel_name");` on every CNC panel or nested sheet layout.
2. **No Sharp Internal `90°` Corners (Dogbones & Fillets Required)**:
   - Round endmills leave an internal corner radius equal to `tool_dia / 2`.
   - Every internal pocket, mortise, or tab slot that receives a square-edged mating part **must** use **dogbone** or **T-bone** corner reliefs (`use <../workshop/scad-libs/cnc_helpers.scad>`) with diameter `>= tool_dia * 1.08` (`6.86 mm` for a `1/4"` bit; `3.43 mm` for a `1/8"` bit).
   - Non-mating internal cutouts must have corner fillets `>= tool_dia / 2` (`>= 3.2 mm` for `1/4"` bit).
3. **Parameterize Real Sheet Thickness (Never Hardcode Nominal Thickness)**:
   - Commercial `"18 mm"` plywood typically measures `17.2–17.7 mm`; `"12 mm"` plywood often measures `11.4–11.8 mm`.
   - Always expose `sheet_thickness = 18.0;` (plus `joint_clearance = 0.15;`) as top-level customizer variables in `.scad` files so measuring the physical sheet with calipers before CAM updates every dado, rabbet, and mortise width (`mortise_width = sheet_thickness + joint_clearance`).
4. **Minimum Feature & Slot Widths**:
   - Never design through-slots narrower than the target endmill. Prefer slot widths `>= tool_dia * 1.10` (`>= 7.0 mm` for `1/4"` endmills, `>= 3.5 mm` for `1/8"` endmills) to prevent chip packing and heat buildup, unless intentionally cutting a single-kerf dado with a measured bit.
5. **2D vs 2.5D vs 3D Export Strategy**:
   - **Through-cut flat panels**: Provide an `export_2d` toggle (see `sheet_panel_extrude()` in `scad-libs/cnc_helpers.scad` or OpenSCAD `projection(cut = false)`) to export clean 1:1 **`mm` `.dxf` or `.svg`** profiles directly into CAM.
   - **Stepped pockets / dados / rabbets (2.5D)**: Either export separate per-depth 2D `.dxf` layers (e.g., `panel_outline.dxf`, `panel_dados_6mm_deep.dxf`) clearly labeled with pocket depth in the filename, or export STEP/3D geometry alongside a dimensioned cut sheet.
   - **Contoured 3D carving**: Export high-resolution `.stl`.
6. **Hybrid 3D-Printer + CNC Workflows**:
   - Leverage both machines together: cut large structural panels on the **LowRider v4** (`1200 × 2400 mm`) and print custom corner brackets, drill guides, router templates, cable grommets, or drawer stops on the **Bambu Lab A1** (`256 × 256 × 256 mm`).
