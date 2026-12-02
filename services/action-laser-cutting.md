---
id: action-laser-cutting
name: Action Laser Cutting
category: laser-cutting
location: Bayswater, Perth, WA, Australia
website: https://www.lasercut.net.au
envelope_mm:
  x: 3000
  y: 1500
supported_materials:
  - mild-steel
  - stainless-steel
  - aluminium
  - galvanised-steel
  - corten-steel
  - wear-plate
  - timber-mdf
  - plastics
export_formats:
  - dxf
  - dwg
---

# Action Laser Cutting

External CNC laser-cutting service in Bayswater (Perth, WA) used for precision flat sheet and plate cutting—especially metals that exceed the workshop's LowRider v4 CNC capabilities.

## Capabilities & Limits

| Parameter | Value | Design Impact |
| :--- | :--- | :--- |
| **Max Sheet Envelope** | `3000 × 1500 mm` | Maximum flat sheet/plate dimensions per part or nested sheet. |
| **Mild / Carbon Steel** | Up to `20 – 25 mm` | Structural brackets, mounting plates, frames, gussets, checker plate. |
| **Stainless Steel** | Up to `16 mm` | Corrosion-resistant brackets, panels, marine/outdoor parts. |
| **Aluminium** | Up to `6 mm` | Lightweight plates, enclosures, robot/machine chassis parts. |
| **Timber / MDF** | Up to `40 mm` | Non-metallic laser cutting when tight inner corners or fine detail are needed. |
| **Plastics & Non-Metallics** | Up to `16 mm` | Acrylic, rubber, melamine, and other laser-safe sheet plastics. |
| **Accepted File Formats** | `.dxf`, `.dwg` | Export 1:1 scale in millimeters (`mm`) on a single clean layer. |

> **Confirm material stock and exact thickness availability when quoting**, especially for tight slot-and-tab metal assemblies.

## Design & Ordering Rules

1. **Flat Sheet Cutting Only**: Action Laser Cutting specializes in 2D profile cutting. Account for secondary operations (folding/bending, tapping, countersinking, welding, or powder coating) separately—either in-house (`metal-working`) or via a partner service.
2. **Clean 2D Exports**:
   - Export `.dxf` at **1:1 scale (`1 unit = 1 mm`)** with closed polylines, no duplicate overlapping lines, and no dimension/annotation text inside the cut layer.
   - Include material grade, thickness (`mm`), and quantity in the filename or accompanying `BOM.md` / quote request (e.g., `motor_mount_3mm_al5052_qty2.dxf`).
3. **Minimum Hole Size**: As a general laser-cutting rule of thumb, keep cut hole diameters `>= 1.0 × material_thickness` (or mark small/tapped holes for in-house drilling and tapping).
4. **Sharp Inner Corners**: Unlike CNC routing, laser kerf is very small (~`0.1 – 0.3 mm`), so dogbone reliefs are generally not required for laser-cut slot-and-tab metal joints—just add appropriate tab clearance per material thickness.
