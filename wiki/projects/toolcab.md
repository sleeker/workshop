---
id: toolcab
name: toolcab
status: in-progress
machines_used:
  - lowrider-v4-cnc
services_used: []
suppliers_used:
  - bunnings
skills_used:
  - cnc-routing
  - woodworking
last_updated: 2026-12-26
---

# toolcab — 12-Slot Tactix Organiser Storage Cabinet

Parametric CNC-milled vertical organiser storage cabinet (`348 × 248 × 794 mm` external) built on the LowRider v4 CNC from a `16 mm` MDF carcass with `6 mm` thin dadoed plywood/MDF shelves and a `6 mm` rabbeted back panel. Designed to hold `12×` Bunnings **Tactix 310mm 22-Compartment Organiser Storage Boxes** (Bunnings I/N `2580701`, Tactix Model `320018`).

## Key Design Decisions & What Worked

- **Symmetric Flip-Identical Side Panels**: Spacing all `12` slots evenly (`58 mm` clear height + `6 mm` shelf) and centering the top/bottom finger joints makes Left and Right `16 mm` MDF side panels 100% identical CNC parts (flip one `180°` at assembly), eliminating handed-part errors.
- **`6 mm` Thin Shelves over `3 mm` Stock**: Using `6 mm` plywood/MDF for the thin dividers between boxes prevents shelf sag across the `316 mm` span when boxes are loaded with steel fasteners, and matches a `6.2 mm` wide dado cleanly milled with a `3.175 mm` (`1/8"`) endmill (`>= 1.10 × tool_dia`).
- **T-Bone Finger Joints on Carcass Corners**: Open edge finger slots (`tbone_edge_slot_2d`) on the side panels paired with hidden shoulder T-bone reliefs on the top/bottom tenons allow flush, self-squaring MDF assembly without edge-splitting screws.
- **Compact Bunnings Project-Panel Nesting**: Rotating the Top & Bottom panels `90°` nests the entire `16 mm` MDF carcass (`521 × 1167 mm`) onto a single Bunnings `1200 × 600 × 16 mm` MDF project panel.

## Lessons Learned & Gotchas

- **Verify Caliper Thickness Before CAM**: Measure both the `16 mm` MDF and `6 mm` plywood/MDF sheets with calipers and update `carcass_t`, `shelf_t`, and `back_t` in `cad/params.scad` before exporting DXFs so the `11` shelf dados and `6 mm` rear rabbet seat cleanly without splitting MDF.
- **2.5D Machining Sequence**: Always mill the `6.0 mm` deep shelf dados and rear rabbets (`3.175 mm` bit) before cutting the outer through-profiles (`6.35 mm` bit) so the panels remain rigidly held down during pocketing.

## Measured Tolerances & Real-World Data

| Item / Material | Nominal | Working / Spec Value | Notes |
| :--- | :--- | :--- | :--- |
| **Tactix 310mm 22-Compartment Organiser Box** (`I/N 2580701`, Model `320018`) | `310 × 240 × 50 mm` | `316 × 242 × 58 mm` slot | `+3 mm` per side & `+8 mm` vertical clearance for smooth sliding |
| **`16 mm` Standard MDF (Carcass)** | `16.0 mm` | `+0.15 mm` finger-slot clearance | Glue fit with `6.35 mm` (`1/4"`) T-bone reliefs |
| **`6 mm` Thin Plywood / MDF (Shelves & Back)** | `6.0 mm` | `6.20 mm` dado width (`6.0 mm` deep) | `0.25 mm` per-side bottoming clearance (`327.5 mm` shelf width) |

## Propagated Workshop Updates

- Verified Bunnings SKU recorded for Tactix 310mm 22-Compartment Organiser Storage Box (`I/N 2580701`, `310 × 240 × 50 mm`).
