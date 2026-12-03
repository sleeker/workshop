---
id: hammer-v1
name: Hammerv1
status: in-progress
machines_used: [lowrider-v4-cnc]
services_used: []
suppliers_used: [bunnings]
skills_used: [cnc-routing, woodworking]
last_updated: 2026-12-03
---

# Hammerv1

Parametric 4-layer laminated **`18 mm` marine plywood woodworking mallet** (`300 × 135 × 72 mm`, `~700 g` solid / `~1.05 kg` optional dead-blow) designed for single-bit CNC fabrication on the V1 Engineering LowRider v4.

## Key Design Decisions & What Worked

- **4-Layer Laminated Architecture (`4 × 18 mm = 72 mm`)**: Two full-length inner core/handle layers (`36 mm` thick handle) sandwiched between two outer head cheeks (`135 × 80 mm`) give a well-proportioned `~700 g` cabinetmaking mallet with continuous grain through the neck.
- **Single-Bit (`6.35 mm` / `1/4"`) CNC Fabrication**: Sizing alignment dowels to **`8.0 mm`** (`8.2 mm` bored hole) and the hanging hole to **`10.0 mm`** keeps every feature `>= 1.10 × tool_dia`, allowing the entire nested sheet (`440 × 330 mm`) to be cut in one LowRider v4 job with zero bit changes.
- **Dowel-Pinned Glue-Up Registration**: Four `8 mm` through-dowels in the head corners and two in the handle prevent laminated plywood layers from skating on wet PVA glue during clamping and add mechanical shear strength.
- **Parametric Dead-Blow Option**: Toggle `enable_weight_pockets = true` in `cad/params.scad` to mill two `30 × 44 mm` cavities in the inner core layers for steel shot/BBs (`+~375 g` net mass).
- **Subtle `2°` Striking Face Cant**: Classic joiner's mallet face angle improves square contact on natural wrist swing while staying configurable (`face_angle_deg = 0` for straight faces).

## Lessons Learned & Gotchas

- Always ease the edges of marine plywood striking faces with sandpaper after glue-up so outer face veneers do not splinter on hard impacts.
- Use a `6–8 mm` roundover bit (or rasp/sandpaper) on the `36 × 32–38 mm` laminated handle for comfortable ergonomics.

## Measured Tolerances & Real-World Data

| Item / Material | Nominal | Measured / Working Value | Notes |
| :--- | :--- | :--- | :--- |
| Marine Plywood | `18.0 mm` | `18.0 mm` (design nominal — verify with calipers before CAM) | Parameterized via `sheet_thickness` |
| Hardwood Dowel Bore | `8.0 mm` | `8.2 mm` (`+0.2 mm` glue clearance) | Single-bit helical bore with `6.35 mm` (`1/4"`) endmill |

## Propagated Workshop Updates

- Added [hammer-v1.md](./hammer-v1.md) and indexed in [wiki/README.md](../README.md) and [wiki/log.md](../log.md).
