---
id: f18-simrig
name: F18_simrig
status: in-progress
machines_used: [lowrider-v4-cnc, bambu-lab-a1]
services_used: []
suppliers_used: [bunnings, ple, msy]
skills_used: [woodworking, microcontroller-programming, soldering, wiring, design, desktop-publishing]
last_updated: 2026-12-24
---

# F18_simrig

Full-scale parametric **F/A-18C Hornet** flight simulator cockpit tub (`1060 × 1450 × 940 mm`) built from `12 mm` CNC-cut sheet goods on the **LowRider v4 CNC**, combined with **Bambu Lab A1** 3D-printed instrument bezels (DDI/AMPCD, UFC), modular `150 mm` DZUS console switch panels, and internal Arduino Mega/Nano electronics trays for DCS-BIOS integration.

## Key Design Decisions & What Worked

- **Single-Thickness `12 mm` Tab-and-Slot Shell**: Keeping every CNC structural panel on `12 mm` plywood/MDF (`sheet_thickness = 12.0`, `joint_clearance = 0.20`) with `6.35 mm` (`1/4"`) dogbone mortises simplifies nesting to **3 full `1200 × 2400 mm` sheets + 1 half-sheet (`1200 × 1200 mm`)** while maintaining high torsional rigidity via 8 internal console ribs.
- **Hybrid CNC Tub + 3D-Printed DZUS Switch Tiles**: Cutting a continuous `150 mm`-wide DZUS bay opening in each CNC console top deck lets `150 × 160 mm` 3D-printed switch panels drop in with `M4` rail screws—making iterative Arduino switch/encoder layouts fast and modular without re-cutting plywood.
- **Hollow Side Consoles as Arduino Wiring Bays**: Adding large service cutouts in the inner walls and cable pass-throughs in every transverse rib allows 4× `print_arduino_tray` brackets to mount cleanly inside the consoles with short, serviceable wire runs to each switch tile.
- **Angled MIP (`12°`) with Recessed Support Cheeks**: Profiling the rear edge of `cnc_mip_support_cheek` to match `mip_tilt_deg` prevents cheek poke-through and seats the MIP faceplate flush against the forward footwell structure.

## Lessons Learned & Gotchas

- **Coplanar 3D Print Walls vs. Base Plate**: In `print_arduino_tray`, placing side walls flush with the rounded outer perimeter of a `linear_extrude` base triggered an OpenSCAD non-manifold warning; insetting the walls by `1 mm` and overlapping `0.2 mm` vertically into the base resolved it cleanly.
- **Verify Cockpit Camera Orientation Early**: Rotating the assembled/exploded models by `+20°` around Z gives a pilot rear-3/4 view straight into the MIP rather than viewing the back of the instrument panel.

## Measured Tolerances & Real-World Data

| Item / Material | Nominal | Measured / Working Value | Notes |
| :--- | :--- | :--- | :--- |
| Structural Ply / MDF | `12.0 mm` | `12.0 mm` (parameterized) | Calibrate `sheet_thickness` with calipers before final CAM export |
| Tab-in-slot clearance | `+0.20 mm` | `12.20 mm` slot width | `6.35 mm` (`1/4"`) dogbone reliefs (`1.08×` oversize) |
| Toggle switch bore (`MTS-102`) | `12.0 mm` | `12.4 mm` | Comfortable clearance for `0.4 mm` nozzle PLA/PETG |
| Rotary encoder bore (`EC11`) | `7.0 mm` | `7.4 mm` | Standard `EC11` / potentiometer bushing fit |

## Propagated Workshop Updates

- Added `workshop/wiki/projects/f18-simrig.md` and indexed it in `workshop/wiki/README.md` and `workshop/wiki/log.md`.
