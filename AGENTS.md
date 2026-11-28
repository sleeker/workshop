# Workshop Repository Guidelines

This repository (`workshop`) is the single source of truth for physical workshop machines, tooling, material tolerances, and shared OpenSCAD libraries.

## Core Conventions

1. **Units**: Always use **millimeters (`mm`)** and **degrees (`°`)** across all Markdown specs and OpenSCAD (`.scad`) libraries. Even imperial router bits (`1/4"`, `1/8"`) must list their exact metric equivalents (`6.35 mm`, `3.175 mm`) for OpenSCAD geometry.
2. **Machine Spec Files (`machines/*.md`)**:
   - Keep structured YAML frontmatter at the top of each machine file (`id`, `name`, `category`, `envelope_mm`, `formats`, etc.) so scripts and agents can parse key limits unambiguously.
   - Follow [machines/_template.md](./machines/_template.md) when adding new tools.
   - Whenever a machine's working envelope changes, update the matching constant in [scad-libs/workshop.scad](./scad-libs/workshop.scad).
3. **OpenSCAD Libraries (`scad-libs/*.scad`)**:
   - Files meant to expose **constants** (such as `workshop.scad` or tool diameters in `cnc_helpers.scad`) should be safe for `include <...>` without rendering stray top-level geometry.
   - Files exposing **modules/functions** (`fasteners.scad`, `cnc_helpers.scad`) must render nothing at top level when included, so both `use <...>` and `include <...>` remain clean.
   - Parameterize fit tolerances and sheet thicknesses rather than hardcoding nominal stock thickness.
4. **When Referenced from a Downstream Build Project**:
   - Treat `workshop/` as **reference hardware context** unless the user explicitly asks to update their tool inventory, machine specs, or shared `scad-libs/`.
   - Always check [machines/bambu-lab-a1.md](./machines/bambu-lab-a1.md), [machines/lowrider-v4-cnc.md](./machines/lowrider-v4-cnc.md), and [materials/reference-tolerances.md](./materials/reference-tolerances.md) before sizing parts, choosing fasteners, or writing OpenSCAD code.
