# Fabrication Tolerances & Material Reference

Quick-reference lookup used by CAD scripts and AI agents when sizing joints, holes, and clearances for workshop builds.

## 1. FDM 3D Printing Clearances (Bambu Lab A1 — `0.4 mm` Nozzle)

| Fit Type | Radial Clearance (per side) | Diameter / Slot Increase | Typical Use Case |
| :--- | :--- | :--- | :--- |
| **Press / Interference** | `0.00 – 0.05 mm` | `+0.00 – 0.10 mm` | Steel dowels, bearings (`608`, `MR105`), permanent press pins |
| **Snug / Sliding Location** | `0.12 – 0.15 mm` | `+0.25 – 0.30 mm` | Removable lids, alignment jigs, sliding dovetails, bolt close-fit |
| **Standard Bolt Clearance** | `0.20 mm` | `+0.40 mm` | General M3–M8 assembly hardware |
| **Free / Loose / Hinge** | `0.25 – 0.30 mm` | `+0.50 – 0.60 mm` | Print-in-place hinges, rough wood-to-print interfaces |

### Standard Brass Heat-Set Inserts (Voron / CNC Kitchen Style)

| Thread | Recommended Tapered/Straight Hole Ø | Min Hole Depth | Recommended Boss OD |
| :--- | :--- | :--- | :--- |
| **M2** | `3.2 mm` | `4.0 mm` | `6.5 mm` |
| **M2.5** | `3.6 mm` | `4.5 mm` | `7.0 mm` |
| **M3** | `4.0 mm` *(for 4.6–5.0 mm OD inserts)* | `5.0 – 6.0 mm` | `8.0 mm` |
| **M4** | `5.6 mm` *(for 6.0–6.3 mm OD inserts)* | `6.5 – 8.0 mm` | `10.0 mm` |
| **M5** | `6.4 mm` *(for 7.0 mm OD inserts)* | `8.0 – 9.5 mm` | `11.5 mm` |

---

## 2. CNC Sheet Goods Clearances (LowRider v4 CNC)

> **Always measure physical sheets with digital calipers before final CAM export.** Nominal thicknesses vary significantly by mill and humidity.

| Material | Nominal Thickness | Typical Actual Range | Recommended Tab-in-Slot Clearance (`total`) | Notes |
| :--- | :--- | :--- | :--- | :--- |
| **Birch / Baltic Plywood** | `12 mm` | `11.4 – 12.0 mm` | `+0.10 to +0.20 mm` (glue fit) | Use downcut or compression bit to prevent veneer tearout |
| **Birch / Structural Plywood** | `18 mm` | `17.2 – 18.1 mm` | `+0.15 to +0.25 mm` (mallet/glue fit) | Always parameterize `sheet_thickness` in `.scad` |
| **MDF** | `12 mm` / `16 mm` / `18 mm` | Usually `±0.15 mm` of nominal | `+0.10 to +0.20 mm` | Very consistent thickness; heavy fine dust—ensure dust boot clearance |
| **Cast Acrylic** | `3 mm` / `6 mm` / `10 mm` | `±10%` casting tolerance | `+0.15 to +0.25 mm` | Single-flute O-flute upcut bit only; never use extruded acrylic without air blast |
| **HDPE / Starboard** | `6 mm` / `12.7 mm` / `19 mm` | `±0.2 mm` | `+0.10 mm` (press) / `+0.25 mm` (slip) | Single-flute upcut; great for shop jigs, router bases, zero-clearance plates |
