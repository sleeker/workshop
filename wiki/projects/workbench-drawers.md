---
id: workbench-drawers
name: WorkbenchDrawers
status: in-progress
machines_used: [lowrider-v4-cnc, bambu-lab-a1]
services_used: []
suppliers_used: [bunnings]
skills_used: [woodworking, design, mechanical-work]
last_updated: 2026-12-02
---

# WorkbenchDrawers

Large standalone CNC-cut 10-drawer workshop workbench (`1700 × 900 × 900 mm`) built from `18 mm` birch/structural plywood throughout, featuring 2 side-by-side banks of 5 drawers, all-CNC plywood runners (zero metal slides), flat top with `20 mm` clamping overhang, 6 locking `100 mm` swivel casters, and 3D-printed PETG swivel drawer stops.

## Key Design Decisions & What Worked

- **Two Side-by-Side 5-Drawer Banks (`~803 mm` bay width)**: Keeps drawer widths around `798 mm` instead of spanning `1660 mm`, eliminating bottom sag under heavy tools while using a single `18 mm` plywood thickness throughout.
- **Asymmetric End-to-End Flip Runner Trick**: Placing 2 tabs asymmetrically at `140 mm` and `540 mm` along an `800 mm` plywood runner means flipping the exact same part end-to-end puts tabs at `260 mm` and `660 mm`. This lets all 20 runners share one DXF (`cnc_drawer_runner.dxf`) while locking cleanly into both faces of the shared `18 mm` center divider with `60 mm` wood webs between slots and zero overlap.
- **Built-In Anti-Tip Geometry**: Each drawer rides on flat-mounted `18 mm` runners (`22 mm` bearing ledge) with `4 mm` vertical clearance to the next runner above (and to the front top stretcher for the top drawer), preventing tipping when pulled out without extra anti-tip hardware.
- **Doubled `36 mm` Caster Base**: Adding three `840 × 140 × 18 mm` caster rails directly under the left, center, and right vertical walls doubles base thickness to `36 mm` for `M8` through-bolting 6 heavy-duty `100 mm` casters and transfers loads directly up into the vertical walls.
- **Full-Sheet LowRider v4 Fit**: Largest panel (`1700 × 900 mm` workbench top) fits comfortably inside the LowRider v4 safe sheet area (`1170 × 2370 mm`) with `6.35 mm` (`1/4"`) endmill toolpaths and `6.86 mm` dogbone corner reliefs.

## Lessons Learned & Gotchas

- **Verify OpenSCAD `rotate([0, 0, 90])` Mirror Direction Visually**: When orienting asymmetric 2D-extruded runners in 3D assemblies, always inspect rendered PNG views (`renders/assembled.png`) to confirm tab-vs-ledge direction on both outer walls and the center divider.
- **Measure Actual Ply Thickness Before Final CAM**: Commercial `18 mm` Bunnings plywood commonly measures `17.2–17.8 mm`. Update `sheet_thickness` in `cad/params.scad` and re-run `./scripts/export-cad.sh` before generating G-code.

## Measured Tolerances & Real-World Data

| Item / Material | Nominal | Measured / Working Value | Notes |
| :--- | :--- | :--- | :--- |
| Plywood Sheet Stock | `18.0 mm` | `18.0 mm` *(design baseline)* | Update `sheet_thickness` after caliper check |
| CNC Tab-in-Slot Clearance | `+0.20 mm` | `18.20 mm` slot width | Mallet/glue fit for `6.35 mm` endmill with `6.86 mm` dogbones |
| Drawer Side Radial Gap | `2.5 mm` / side | `5.0 mm` total | Prevents seasonal humidity binding on plywood runners |
| Drawer Top Anti-Tip Gap | `4.0 mm` | `4.0 mm` | Clearance to next runner / top stretcher above |
| 100 mm Locking Swivel Caster | `128 mm` height | `128 mm` *(design baseline)* | Parameterized via `caster_height` so total bench height stays `900 mm` |

## Propagated Workshop Updates

- Added this project page to [`wiki/README.md`](../README.md) and logged in [`wiki/log.md`](../log.md).
